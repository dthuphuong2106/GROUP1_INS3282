<?php
/**
 * RequestController
 *
 * Handles both tabs:
 *   Tab 1 — Contract Proposals (ContractProposal table)
 *   Tab 2 — Workflow Requests  (ContractRequest table)
 *
 * Proposal review is PARALLEL: Admin and External decide independently.
 * Business rules live in ContractProposalWorkflowService.
 */

require_once __DIR__ . '/../Services/ContractProposalWorkflowService.php';
require_once __DIR__ . '/../Services/ContractRequestApprovalService.php';

class RequestController
{
    public static function index()
    {
        require_login();
        $user = current_user();

        if ($user['role'] === 'external') {
            redirect_with_flash(BASE_URL . '/index.php', 'danger', __('Access Denied'));
        }

        $proposals_enabled = RequestModel::tableExists('ContractProposal');

        $errors   = [];
        $old      = [];
        $show_form = isset($_GET['new']) && $user['role'] === 'staff';
        $edit_proposal = null;

        // Staff correcting a request that was returned for revision.
        if (!$show_form && isset($_GET['edit']) && $user['role'] === 'staff') {
            $edit_proposal = db_query(
                "SELECT * FROM ContractProposal
                 WHERE ProposalID = ? AND ProposedByStaffID = ? AND Status = 'RevisionRequired'
                   AND ContractID IS NULL",
                [(int)$_GET['edit'], $user['staff_id']]
            )->fetch() ?: null;
            if ($edit_proposal) {
                $show_form = true;
                $old = $edit_proposal;
            }
        }

        // ----------------------------------------------------------------
        // Handle POST actions
        // ----------------------------------------------------------------
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                $show_form = $show_form || $user['role'] === 'staff';
                // Only restore text for the original login. Never perform an action on failed CSRF.
                $context = $_POST['draft_context'] ?? null;
                $action = $_POST['post_action'] ?? null;
                if ($user['role'] === 'staff' && is_string($context)
                    && hash_equals(hash_hmac('sha256', 'proposal-draft', csrf_token()), $context)
                    && (($action === 'create_proposal' && !$edit_proposal)
                        || ($action === 'resubmit_proposal' && $edit_proposal
                            && (int)($_POST['proposal_id'] ?? 0) === (int)$edit_proposal['ProposalID']
                            && (int)($_POST['request_version'] ?? 0) === (int)$edit_proposal['RequestVersion']))) {
                    foreach (['ProposalTitle','ContractTypeID','DepartmentID','CounterpartyID',
                              'Summary','EstimatedValue','Currency','ProposedStartDate','ProposedEndDate'] as $key) {
                        if (is_string($_POST[$key] ?? null)) $old[$key] = $_POST[$key];
                    }
                    $errors[] = current_language() === 'vi'
                        ? 'Chưa gửi lại. Hãy kiểm tra danh sách yêu cầu trước khi gửi và chọn lại tệp nếu cần.'
                        : 'Not resubmitted. Check the request list before submitting again and reselect any files.';
                } else {
                    $errors[] = __('Security token mismatch. Please refresh and try again.');
                }
            } elseif (!$proposals_enabled) {
                redirect_with_flash(BASE_URL . '/pages/requests.php', 'danger',
                    __('The Contract Proposals feature requires a database migration. Please ask your admin to run vinamilk_clm_migration_001.sql in phpMyAdmin.'));
            } else {
                $post_action = trim($_POST['post_action'] ?? '');

                // Admin decision (independent from the external decision)
                if (in_array($post_action, ['admin_approve', 'admin_reject', 'admin_revision'], true)
                    || $post_action === 'proposal_decision') {
                    self::handleAdminDecision($post_action, $user);

                // Staff: withdraw proposal
                } elseif ($post_action === 'withdraw') {
                    self::handleWithdraw($user);

                // Staff: create new proposal
                } elseif ($post_action === 'create_proposal') {
                    if ($user['role'] !== 'staff') {
                        redirect_with_flash(BASE_URL . '/pages/requests.php', 'danger', __('Only staff can create proposals.'));
                    }
                    [$errors, $old, $show_form] = self::handleCreateProposal($user);

                // Staff: edit + resubmit a returned proposal
                } elseif ($post_action === 'resubmit_proposal') {
                    self::handleResubmit($user);

                // Retry / legacy: create the official contract from a fully approved request
                } elseif ($post_action === 'create_official_contract') {
                    self::handleCreateOfficialContract($user);
                }
            }
        }

        // ----------------------------------------------------------------
        // Load display data
        // ----------------------------------------------------------------
        $tab = trim($_GET['tab'] ?? 'proposals');

        // Tab 1: Proposals
        $proposals          = [];
        $pending_admin      = 0;
        $prop_status_filter = trim($_GET['pstatus'] ?? '');
        $prop_allowed = [
            'PendingReview', 'FullyApproved', 'RevisionRequired', 'ContractCreated', 'Withdrawn',
            // legacy states kept so old records remain filterable
            'Pending', 'PartnerApproved', 'PartnerRejected', 'AdminApproved', 'AdminRejected',
        ];
        if (!in_array($prop_status_filter, $prop_allowed)) $prop_status_filter = '';

        if ($proposals_enabled) {
            $pw = ['1=1'];
            $pp = [];
            if ($user['role'] === 'staff') { $pw[] = 'p.ProposedByStaffID = ?'; $pp[] = $user['staff_id']; }
            if ($prop_status_filter)       { $pw[] = 'p.Status = ?';             $pp[] = $prop_status_filter; }

            $proposals = db_query(
                "SELECT p.*, ct.TypeName, cp.CompanyName AS CounterpartyName, cp.CounterpartyCode,
                        d.DepartmentName, s.FullName AS ProposerName
                 FROM ContractProposal p
                 JOIN ContractType ct ON ct.ContractTypeID = p.ContractTypeID
                 JOIN Counterparty cp ON cp.CounterpartyID = p.CounterpartyID
                 JOIN Department d   ON d.DepartmentID    = p.DepartmentID
                 JOIN Staff s        ON s.StaffID         = p.ProposedByStaffID
                 WHERE " . implode(' AND ', $pw) . "
                 ORDER BY CASE p.Status WHEN 'RevisionRequired' THEN 0
                                        WHEN 'PendingReview' THEN 1 ELSE 2 END,
                          p.UpdatedAt DESC",
                $pp
            )->fetchAll();

            if ($user['role'] === 'admin') {
                $pending_admin = (int) db_query(
                    "SELECT COUNT(*) FROM ContractProposal
                     WHERE Status = 'PendingReview' AND AdminDecision = 'Pending'"
                )->fetchColumn();
            }
        }

        // Tab 2: Workflow Requests
        $req_q    = trim($_GET['q']      ?? '');
        $req_st   = trim($_GET['status'] ?? '');
        $req_type = trim($_GET['type']   ?? '');
        $req_page = max(1, (int)($_GET['page'] ?? 1));
        $req_allowed_st   = ['Pending','InProgress','Completed','Cancelled'];
        $req_allowed_type = ['Revision','Supplement','ExternalReview','InternalApproval'];
        if (!in_array($req_st,   $req_allowed_st))   $req_st   = '';
        if (!in_array($req_type, $req_allowed_type)) $req_type = '';

        $rw = ['1=1'];
        $rp = [];
        if ($req_q)    { $rw[] = '(c.ContractTitle LIKE ? OR c.ContractCode LIKE ?)'; $rp[] = "%$req_q%"; $rp[] = "%$req_q%"; }
        if ($req_st)   { $rw[] = 'cr.Status = ?';      $rp[] = $req_st; }
        if ($req_type) { $rw[] = 'cr.RequestType = ?'; $rp[] = $req_type; }

        $req_result = paginate(
            "SELECT cr.*, c.ContractCode, c.ContractTitle, c.Status AS ContractStatus,
                    COALESCE(s.FullName, a.Email) AS RequesterName
             FROM ContractRequest cr
             JOIN Contract c ON c.ContractID = cr.ContractID
             JOIN Account a  ON a.AccountID  = cr.RequestedBy
             LEFT JOIN Staff s ON s.AccountID = cr.RequestedBy
             WHERE " . implode(' AND ', $rw) . "
             ORDER BY cr.RequestedAt DESC",
            $rp, $req_page, DEFAULT_PAGE_SIZE
        );

        // Form data for new proposal form
        $contract_types = get_contract_types();
        $departments    = get_departments();
        $counterparties = get_counterparties();

        require __DIR__ . '/../Views/requests/index.php';
    }

    // ----------------------------------------------------------------
    // Admin decision (independent from the external decision)
    // ----------------------------------------------------------------
    private static function handleAdminDecision(string $post_action, array $user): void
    {
        if ($user['role'] !== 'admin') {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('Only a Manager/Admin can submit the Admin decision.'));
        }

        $prop_id = (int)($_POST['proposal_id'] ?? 0);
        $note    = trim($_POST['admin_note'] ?? ($_POST['review_note'] ?? ''));
        $version = (int)($_POST['request_version'] ?? 0);

        $decision = match ($post_action) {
            'admin_approve'  => ContractProposalWorkflowService::DECISION_APPROVED,
            'admin_reject'   => ContractProposalWorkflowService::DECISION_REJECTED,
            'admin_revision' => ContractProposalWorkflowService::DECISION_REVISION,
            default          => trim($_POST['decision'] ?? ''),
        };

        try {
            $result = ContractProposalWorkflowService::recordDecision(
                $prop_id, ContractProposalWorkflowService::PARTY_ADMIN,
                $user, $decision, $note, $version
            );
        } catch (ContractProposalWorkflowException $e) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('admin proposal decision error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('The decision could not be recorded. Please try again.'));
        }

        if ($result['status'] === 'RevisionRequired') {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'warning',
                __('Your decision was recorded. The request was returned to Staff for revision.'));
        }
        if (!empty($result['contract'])) {
            $c = $result['contract'];
            $sig = $c['signature'] ?? [];
            $msg = __('Both parties approved. Official contract :code was created automatically. ', ['code' => $c['contract_code']])
                 . ($sig['state'] === 'Signed' ? __('It was signed automatically.')
                    : __('Signing status: :status.', ['status' => $sig['label'] ?? __('pending')]));
            redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $c['contract_id']
                . '#signature', 'success', $msg);
        }
        redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'success',
            __('Admin approval recorded. The request is still awaiting the external decision.'));
    }

    // ----------------------------------------------------------------
    // Staff: withdraw a proposal
    // ----------------------------------------------------------------
    private static function handleWithdraw(array $user): void
    {
        $prop_id = (int)($_POST['proposal_id'] ?? 0);
        try {
            ContractProposalWorkflowService::withdraw($prop_id, $user);
        } catch (ContractProposalWorkflowException $e) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('proposal withdraw error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('The request could not be withdrawn. Please try again.'));
        }
        redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'success',
            __('The contract request was withdrawn.'));
    }

    // ----------------------------------------------------------------
    // Staff: edit + resubmit a request returned for revision
    // ----------------------------------------------------------------
    private static function handleResubmit(array $user): void
    {
        $prop_id = (int)($_POST['proposal_id'] ?? 0);
        $version = (int)($_POST['request_version'] ?? 0);
        $data = [
            'ProposalTitle'     => trim($_POST['ProposalTitle']     ?? ''),
            'ContractTypeID'    => (int)($_POST['ContractTypeID']   ?? 0),
            'DepartmentID'      => (int)($_POST['DepartmentID']     ?? 0),
            'CounterpartyID'    => (int)($_POST['CounterpartyID']   ?? 0),
            'Summary'           => trim($_POST['Summary']           ?? ''),
            'EstimatedValue'    => trim($_POST['EstimatedValue']    ?? ''),
            'Currency'          => trim($_POST['Currency']          ?? 'VND'),
            'ProposedStartDate' => trim($_POST['ProposedStartDate'] ?? ''),
            'ProposedEndDate'   => trim($_POST['ProposedEndDate']   ?? ''),
        ];

        try {
            $result = ContractProposalWorkflowService::resubmit($prop_id, $user, $data, $version, StaffAttachment::prepare($user));
        } catch (AttachmentError|ContractProposalWorkflowException $e) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals&edit=' . $prop_id,
                'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('proposal resubmit error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals&edit=' . $prop_id,
                'danger', __('The request could not be resubmitted. Please try again.'));
        }

        redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'success',
            __('Request resubmitted as version v:version. Both decisions were reset to Pending and the Admins/partner were notified.',
                ['version' => $result['version']]));
    }

    // ----------------------------------------------------------------
    // Create the Official Contract (retry / legacy fully-approved row)
    // ----------------------------------------------------------------
    private static function handleCreateOfficialContract(array $user): void
    {
        $prop_id = (int)($_POST['proposal_id'] ?? 0);
        $prop = db_query("SELECT * FROM ContractProposal WHERE ProposalID = ?", [$prop_id])->fetch();
        if (!$prop) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('Contract request not found.'));
        }
        $isProposer = ($user['role'] === 'staff'
            && (string)$prop['ProposedByStaffID'] === (string)($user['staff_id'] ?? ''));
        if ($user['role'] !== 'admin' && !$isProposer) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('You are not authorized to create the official contract for this request.'));
        }

        try {
            $result = ContractProposalWorkflowService::createOfficialContract($prop_id, $user, StaffAttachment::prepare($user));
        } catch (AttachmentError|ContractProposalWorkflowException $e) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('official contract creation error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('The official contract could not be created. Please try again.'));
        }

        $sig = $result['signature'] ?? [];
        $msg = ($result['created']
                ? __('Official contract :code created. ', ['code' => $result['contract_code']])
                : __('Official contract :code already exists. ', ['code' => $result['contract_code']]))
             . __('Signature status: :status.', ['status' => $sig['label'] ?? __('pending')]);
        redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $result['contract_id']
            . '#signature', 'success', $msg);
    }

    // ----------------------------------------------------------------
    // Staff: create new proposal — returns [$errors, $old, $show_form]
    // ----------------------------------------------------------------
    private static function handleCreateProposal(array $user): array
    {
        $show_form = true;
        $old = [
            'ProposalTitle'     => trim($_POST['ProposalTitle']     ?? ''),
            'ContractTypeID'    => (int)($_POST['ContractTypeID']   ?? 0),
            'DepartmentID'      => (int)($_POST['DepartmentID']     ?? 0),
            'CounterpartyID'    => (int)($_POST['CounterpartyID']   ?? 0),
            'Summary'           => trim($_POST['Summary']           ?? ''),
            'EstimatedValue'    => trim($_POST['EstimatedValue']    ?? ''),
            'Currency'          => trim($_POST['Currency']          ?? 'VND'),
            'ProposedStartDate' => trim($_POST['ProposedStartDate'] ?? ''),
            'ProposedEndDate'   => trim($_POST['ProposedEndDate']   ?? ''),
        ];
        $errors = [];

        try {
            ContractProposalWorkflowService::validateRequestData($old);
            $files = StaffAttachment::prepare($user);
        } catch (AttachmentError|ContractProposalWorkflowException $e) {
            $errors[] = $e->getMessage();
        }

        if (empty($errors)) {
            $code = generate_proposal_code();
            $db   = get_db();
            $db->beginTransaction();
            try {
                db_query(
                    "INSERT INTO ContractProposal
                         (ProposalCode, ProposalTitle, ContractTypeID, DepartmentID,
                          CounterpartyID, ProposedByStaffID, Summary, EstimatedValue,
                          Currency, ProposedStartDate, ProposedEndDate,
                          Status, PartnerDecision, AdminDecision, RequestVersion)
                     VALUES (?,?,?,?,?,?,?,?,?,?,?,'PendingReview','Pending','Pending',1)",
                    [
                        $code, $old['ProposalTitle'], $old['ContractTypeID'],
                        $old['DepartmentID'], $old['CounterpartyID'], $user['staff_id'],
                        $old['Summary'], $old['EstimatedValue'], $old['Currency'],
                        $old['ProposedStartDate'] ?: null, $old['ProposedEndDate'] ?: null,
                    ]
                );
                $prop_id = (int)$db->lastInsertId();
                StaffAttachment::save($files, $prop_id, 1);
                $db->commit();

                ContractProposalWorkflowService::onSubmitted(
                    $prop_id, 1, (int)$user['account_id'], (int)$old['CounterpartyID'],
                    $code, $old['ProposalTitle']
                );
                audit('CREATE', 'ContractProposal', $prop_id, ['code' => $code]);
                redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'success',
                    __('Request ":title" (:code) submitted. Admin and the partner were notified and can review it independently.',
                        ['title' => $old['ProposalTitle'], 'code' => $code]));
            } catch (Throwable $e) {
                if ($db->inTransaction()) { $db->rollBack(); }
                error_log('create_proposal error: ' . $e->getMessage());
                $errors[] = __('An error occurred: :error', ['error' => $e->getMessage()]);
            }
        }
        return [$errors, $old, $show_form];
    }

    // ----------------------------------------------------------------
    // Create new contract form + POST handler (Staff only)
    // Accessed via pages/create_request.php
    // ----------------------------------------------------------------
    public static function create()
    {
        require_login();
        $user = current_user();

        if ($user['role'] === 'external') {
            redirect_with_flash(BASE_URL . '/index.php', 'danger', __('You do not have permission to create contracts.'));
        }
        if ($user['role'] === 'admin') {
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger',
                __('Admins review and approve contracts — contract creation is a Staff function.'));
        }

        $page_title  = __('Create New Contract');
        $active_nav  = 'contracts';
        $breadcrumbs = [
            ['label' => __('Contracts'), 'url' => BASE_URL . '/pages/contracts.php'],
            ['label' => __('Create New Contract')],
        ];

        $contract_types = get_contract_types();
        $departments    = get_departments();
        $counterparties = get_counterparties();
        $internal_staff = get_internal_staff();

        $errors = [];
        $old    = [];

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                $errors[] = __('Security token mismatch. Please refresh and try again.');
            } else {
                $old = [
                    'ContractTitle'     => trim($_POST['ContractTitle']     ?? ''),
                    'ContractTypeID'    => (int)($_POST['ContractTypeID']   ?? 0),
                    'DepartmentID'      => (int)($_POST['DepartmentID']     ?? 0),
                    'CounterpartyID'    => (int)($_POST['CounterpartyID']   ?? 0),
                    'OwnerStaffID'      => trim($_POST['OwnerStaffID']      ?? ''),
                    'ContractValue'     => trim($_POST['ContractValue']     ?? ''),
                    'Currency'          => trim($_POST['Currency']          ?? 'VND'),
                    'StartDate'         => trim($_POST['StartDate']         ?? ''),
                    'EndDate'           => trim($_POST['EndDate']           ?? ''),
                    'RenewalReviewDate' => trim($_POST['RenewalReviewDate'] ?? ''),
                    'AutoRenewalAlert'  => isset($_POST['AutoRenewalAlert']) ? 1 : 0,
                    'Summary'           => trim($_POST['Summary']           ?? ''),
                ];
                $action   = trim($_POST['action_type'] ?? 'submit');
                $is_draft = ($action === 'draft');

                if ($old['ContractTitle'] === '') $errors['ContractTitle']  = __('js.contract.titleRequired');
                if (!$old['ContractTypeID'])      $errors['ContractTypeID'] = __('js.contract.typeRequired');
                if (!$old['DepartmentID'])        $errors['DepartmentID']   = __('js.contract.departmentRequired');
                if (!$old['CounterpartyID'])      $errors['CounterpartyID'] = __('js.contract.counterpartyRequired');
                if ($old['OwnerStaffID'] === '')  $errors['OwnerStaffID']   = __('js.contract.ownerRequired');

                if (!$is_draft) {
                    if ($old['StartDate'] === '') $errors['StartDate'] = __('js.contract.startRequired');
                    if ($old['EndDate']   === '') $errors['EndDate']   = __('js.contract.endRequired');
                    if ($old['Summary']   === '') $errors['Summary']   = __('js.contract.summaryRequired');
                    if (!isset($errors['StartDate'], $errors['EndDate']) && $old['StartDate'] && $old['EndDate']) {
                        if (strtotime($old['EndDate']) < strtotime($old['StartDate'])) {
                            $errors['EndDate'] = __('js.contract.endBeforeStart');
                        }
                    }
                }

                if ($old['CounterpartyID'] && !isset($errors['CounterpartyID'])) {
                    if (!db_query("SELECT 1 FROM Counterparty WHERE CounterpartyID=? AND ApprovalStatus='Active'",
                            [$old['CounterpartyID']])->fetchColumn()) {
                        $errors['CounterpartyID'] = __('Selected counterparty is not active.');
                    }
                }

                $contract_value = null;
                if ($old['ContractValue'] !== '') {
                    if (!is_numeric($old['ContractValue']) || (float)$old['ContractValue'] < 0) {
                        $errors['ContractValue'] = __('js.contract.valueInvalid');
                    } else {
                        $contract_value = (float)$old['ContractValue'];
                    }
                }

                if (empty($errors)) {
                    try {
                        $files = StaffAttachment::prepare($user);
                    } catch (AttachmentError $e) {
                        $errors[] = $e->getMessage();
                    }
                }
                if (empty($errors)) {
                    $status     = $is_draft ? 'Draft' : 'PendingReview';
                    $start_date = $old['StartDate'] ?: null;
                    $end_date   = $old['EndDate']   ?: null;
                    if ($is_draft && !$start_date) $start_date = date('Y-m-d');
                    if ($is_draft && !$end_date)   $end_date   = date('Y-m-d', strtotime('+1 year'));

                    $max_attempts = 3;
                    $attempt = 0;
                    $saved   = false;

                    while (!$saved && $attempt < $max_attempts) {
                        $attempt++;
                        $contract_code = generate_contract_code();
                        $db = get_db();
                        $db->beginTransaction();
                        try {
                            $db->prepare("
                                INSERT INTO Contract
                                    (ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID,
                                     OwnerStaffID, Summary, ContractValue, Currency, StartDate, EndDate,
                                     RenewalReviewDate, AutoRenewalAlert, Status)
                                VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)
                            ")->execute([
                                $contract_code, $old['ContractTitle'], $old['ContractTypeID'],
                                $old['DepartmentID'], $old['CounterpartyID'], $old['OwnerStaffID'],
                                $old['Summary'] ?: null, $contract_value, $old['Currency'],
                                $start_date, $end_date, $old['RenewalReviewDate'] ?: null,
                                $old['AutoRenewalAlert'], $status,
                            ]);
                            $contract_id = (int)$db->lastInsertId();
                            StaffAttachment::save($files, null, null, $contract_id);
                            record_status_change($contract_id, $user['account_id'], null, $status,
                                $is_draft ? 'Contract created as Draft' : 'Contract submitted for legal review');

                            if (!$is_draft) {
                                db_query("INSERT INTO ContractRequest (ContractID, RequestedBy, RequestType, AssignedSide, Status, Description, RequestedAt) VALUES (?,?,'InternalApproval','Internal','InProgress',?,NOW())",
                                    [$contract_id, $user['account_id'], 'Contract submitted for review: ' . $old['ContractTitle']]);
                                $request_id = (int)$db->lastInsertId();

                                $legal_reviewer = db_query(
                                    "SELECT a.AccountID FROM Staff s
                                     JOIN Account a ON a.AccountID=s.AccountID
                                     JOIN Role r ON r.RoleID=a.RoleID
                                     JOIN Department d ON d.DepartmentID=s.DepartmentID
                                     WHERE d.DepartmentName='Legal' AND a.Status='Active'
                                       AND r.RoleName IN ('Manager/Admin','Staff') AND s.StaffID!=?
                                     ORDER BY r.RoleID DESC, s.StaffID ASC LIMIT 1",
                                    [$old['OwnerStaffID']]
                                )->fetchColumn();
                                if (!$legal_reviewer) {
                                    $legal_reviewer = db_query(
                                        "SELECT a.AccountID FROM Account a JOIN Role r ON r.RoleID=a.RoleID
                                         WHERE r.RoleName='Manager/Admin' AND a.Status='Active' LIMIT 1"
                                    )->fetchColumn();
                                }
                                if ($legal_reviewer) {
                                    db_query("INSERT INTO Review (ContractID, RequestID, ReviewerAccountID, ReviewStatus, SubmittedAt) VALUES (?,?,?,'Pending',NOW())",
                                        [$contract_id, $request_id, $legal_reviewer]);
                                    db_query("INSERT INTO Notification (AccountID, ContractID, RequestID, Title, Message, NotificationType, IsRead, CreatedAt) VALUES (?,?,?,?,?,'Info',0,NOW())",
                                        [$legal_reviewer, $contract_id, $request_id, 'New contract for legal review',
                                         "Contract $contract_code has been submitted for legal review."]);
                                }

                                $approver = db_query(
                                    "SELECT a.AccountID FROM Account a JOIN Role r ON r.RoleID=a.RoleID
                                     WHERE r.RoleName='Manager/Admin' AND a.Status='Active' ORDER BY a.AccountID ASC LIMIT 1"
                                )->fetchColumn();
                                if ($approver) {
                                    db_query("INSERT INTO Approval (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, SubmittedAt) VALUES (?,?,?,1,'Pending',NOW())",
                                        [$contract_id, $request_id, $approver]);
                                    db_query("INSERT INTO Notification (AccountID, ContractID, RequestID, Title, Message, NotificationType, IsRead, CreatedAt) VALUES (?,?,?,?,?,'Info',0,NOW())",
                                        [$approver, $contract_id, $request_id, 'Contract awaiting Admin/Manager approval',
                                         "Contract $contract_code has been submitted and requires your approval."]);
                                }
                            }

                            $db->commit();
                            $saved = true;
                            audit('CREATE', 'Contract', $contract_id, ['contractCode' => $contract_code, 'status' => $status]);
                            redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $contract_id, 'success',
                                $is_draft
                                    ? __('Draft saved. Code: :code', ['code' => $contract_code])
                                    : __('Contract submitted for review. Code: :code', ['code' => $contract_code]));
                        } catch (Throwable $e) {
                            $db->rollBack();
                            if ($e->getCode() === '23000' && $attempt < $max_attempts) continue;
                            error_log('create_contract error: ' . $e->getMessage());
                            $errors[] = __('An unexpected error occurred: :error', ['error' => $e->getMessage()]);
                            break;
                        }
                    }
                    if (!$saved && empty($errors)) {
                        $errors[] = __('Could not generate a unique contract code. Please try again.');
                    }
                }
            }
        } else {
            $old['OwnerStaffID']     = $user['staff_id'];
            $old['Currency']         = 'VND';
            $old['AutoRenewalAlert'] = 1;
            $old['DepartmentID']     = '';
            if ($user['dept'] ?? false) {
                $dept_row = db_query("SELECT DepartmentID FROM Department WHERE DepartmentName=? LIMIT 1",
                    [$user['dept']])->fetch();
                if ($dept_row) $old['DepartmentID'] = $dept_row['DepartmentID'];
            }
        }

        require __DIR__ . '/../Views/requests/create.php';
    }

    // ----------------------------------------------------------------
    // Contract Request Detail — dual legal-review + Admin approval
    // ----------------------------------------------------------------
    public static function showDetail($request_id)
    {
        require_login();
        $user = current_user();

        $id = (int)$request_id;
        if (!$id) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=workflow', 'danger', __('No request ID specified.'));
        }

        $back = BASE_URL . '/pages/request_detail.php?id=' . $id;

        $request = db_query(
            "SELECT cr.*, c.ContractCode, c.ContractTitle, c.Status AS ContractStatus,
                    c.ContractValue, c.Currency, c.StartDate, c.EndDate, c.Summary,
                    c.OwnerStaffID, c.DepartmentID, c.CounterpartyID, c.ContractTypeID, c.UpdatedAt,
                    ct.TypeName, cp.CompanyName AS CounterpartyName, d.DepartmentName,
                    os.FullName AS OwnerName,
                    COALESCE(rs.FullName, ra.Email) AS RequesterName
             FROM ContractRequest cr
             JOIN Contract c        ON c.ContractID = cr.ContractID
             JOIN ContractType ct   ON ct.ContractTypeID = c.ContractTypeID
             JOIN Counterparty cp   ON cp.CounterpartyID = c.CounterpartyID
             JOIN Department d      ON d.DepartmentID = c.DepartmentID
             JOIN Staff os          ON os.StaffID = c.OwnerStaffID
             JOIN Account ra        ON ra.AccountID = cr.RequestedBy
             LEFT JOIN Staff rs     ON rs.AccountID = cr.RequestedBy
             WHERE cr.RequestID = ?",
            [$id]
        )->fetch();
        if (!$request) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=workflow', 'danger', __('Contract request not found.'));
        }

        $contractId = (int)$request['ContractID'];

        // An External user may read only requests addressed to their company.
        $isExternal = $user['role'] === 'external';
        if ($isExternal && !ContractProposalWorkflowService::isPartnerContact(
                (int)$user['account_id'], (int)$request['CounterpartyID'])) {
            redirect_with_flash(BASE_URL . '/index.php', 'danger', __('Access Denied'));
        }

        $isAdmin      = $user['role'] === 'admin';
        $isRequester  = (int)$request['RequestedBy'] === (int)$user['account_id'];
        $ownerAccount = (int) db_query("SELECT AccountID FROM Staff WHERE StaffID = ?", [$request['OwnerStaffID']])->fetchColumn();
        $isOwner      = $ownerAccount === (int)$user['account_id'];
        // Internal users may view any request (like Contract Detail); only the
        // assigned reviewer can review, and only Admins can decide approvals.
        $isReviewer   = (bool) db_query(
            "SELECT 1 FROM Review WHERE ContractID = ? AND ReviewerAccountID = ? AND ReviewStatus = 'Pending' LIMIT 1",
            [$contractId, $user['account_id']]
        )->fetchColumn();

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                redirect_with_flash($back, 'danger', __('Security token mismatch.'));
            }
            $post_action = trim($_POST['post_action'] ?? '');
            try {
                if ($post_action === 'complete_legal_review') {
                    $outcome = ContractRequestApprovalService::completeLegalReview(
                        (int)($_POST['review_id'] ?? 0),
                        $user,
                        trim($_POST['review_status'] ?? ''),
                        trim($_POST['comments'] ?? '')
                    );
                    if (!empty($outcome['converted'])) {
                        $msg = __('Review completed. Contract :code is now the Official Contract.', ['code' => $outcome['contract_code']]);
                    } elseif (!empty($outcome['rejected'])) {
                        $reviewed = trim($_POST['review_status'] ?? '');
                        $msg = __('Review completed: :status.', ['status' => t_label('status.' . $reviewed, $reviewed)]);
                    } elseif (($outcome['awaiting'] ?? null) === 'admin') {
                        $msg = __('Legal review approved. Awaiting Admin/Manager approval.');
                    } else {
                        $msg = __('Review completed.');
                    }
                    redirect_with_flash($back, 'success', $msg);
                } elseif ($post_action === 'decide_approval') {
                    $outcome = ContractRequestApprovalService::decideApproval(
                        (int)($_POST['approval_id'] ?? 0),
                        $user,
                        trim($_POST['approval_action'] ?? ''),
                        trim($_POST['comments'] ?? '')
                    );
                    if (!empty($outcome['converted'])) {
                        $msg = __('Contract approved and finalized as the Official Contract: :code.', ['code' => $outcome['contract_code']]);
                    } elseif (!empty($outcome['rejected'])) {
                        $msg = __('Contract has been rejected and returned for revision.');
                    } elseif (($outcome['awaiting'] ?? null) === 'legal') {
                        $msg = __('Admin/Manager approval recorded. Awaiting legal review.');
                    } else {
                        $msg = __('Approval recorded.');
                    }
                    redirect_with_flash($back, 'success', $msg);
                }
            } catch (ContractRequestApprovalException $e) {
                redirect_with_flash($back, 'danger', $e->getMessage());
            } catch (Throwable $e) {
                error_log('request detail action error: ' . $e->getMessage());
                redirect_with_flash($back, 'danger', __('An error occurred. Please try again.'));
            }
        }

        $conditions = ContractRequestApprovalService::conditions($contractId);
        // Only an InternalApproval request is "converted" by the dual-condition
        // workflow. Other request types may point at a contract that is already
        // Active/Signed, which must not be presented as a conversion.
        $isInternalApproval = ($request['RequestType'] ?? '') === 'InternalApproval';
        $converted  = $isInternalApproval
            && ContractRequestApprovalService::isConvertedContract(['Status' => $request['ContractStatus']]);

        $reviews = db_query(
            "SELECT r.*, COALESCE(s.FullName, a.Email) AS ReviewerName
             FROM Review r
             JOIN Account a ON a.AccountID = r.ReviewerAccountID
             LEFT JOIN Staff s ON s.AccountID = r.ReviewerAccountID
             WHERE r.ContractID = ? ORDER BY r.SubmittedAt DESC",
            [$contractId]
        )->fetchAll();

        $approvals = db_query(
            "SELECT ap.*, COALESCE(s.FullName, a.Email) AS ApproverName
             FROM Approval ap
             JOIN Account a ON a.AccountID = ap.ApproverAccountID
             LEFT JOIN Staff s ON s.AccountID = ap.ApproverAccountID
             WHERE ap.ContractID = ? ORDER BY ap.SubmittedAt DESC",
            [$contractId]
        )->fetchAll();

        $history = db_query(
            "SELECT sh.*, COALESCE(s.FullName, a.Email) AS ActorName
             FROM StatusHistory sh
             JOIN Account a ON a.AccountID = sh.ChangedBy
             LEFT JOIN Staff s ON s.AccountID = sh.ChangedBy
             WHERE sh.ContractID = ? ORDER BY sh.ChangedAt ASC",
            [$contractId]
        )->fetchAll();

        $pending_review = db_query(
            "SELECT r.*, COALESCE(s.FullName, a.Email) AS ReviewerName
             FROM Review r
             JOIN Account a ON a.AccountID = r.ReviewerAccountID
             LEFT JOIN Staff s ON s.AccountID = r.ReviewerAccountID
             WHERE r.ContractID = ? AND r.ReviewStatus = 'Pending'
             ORDER BY r.SubmittedAt DESC LIMIT 1",
            [$contractId]
        )->fetch();

        $pending_approval = db_query(
            "SELECT ap.*, COALESCE(s.FullName, a.Email) AS ApproverName
             FROM Approval ap
             JOIN Account a ON a.AccountID = ap.ApproverAccountID
             LEFT JOIN Staff s ON s.AccountID = ap.ApproverAccountID
             WHERE ap.ContractID = ? AND ap.ApprovalStatus = 'Pending'
             ORDER BY ap.SubmittedAt DESC LIMIT 1",
            [$contractId]
        )->fetch();

        // Contract files + structured content, so a reviewer can read the
        // actual document before deciding. External users only see files
        // explicitly shared with the partner.
        $documents = db_query(
            "SELECT doc.*, cv.VersionNumber, cv.FilePath, cv.FileSize, cv.UploadedAt,
                    COALESCE(s.FullName, a.Email) AS UploaderName
             FROM Document doc
             LEFT JOIN ContractVersion cv ON cv.DocumentID = doc.DocumentID AND cv.IsCurrent = 1
             LEFT JOIN Account a ON a.AccountID = cv.UploadedBy
             LEFT JOIN Staff s   ON s.AccountID = cv.UploadedBy
             WHERE doc.ContractID = ?
             ORDER BY doc.DocumentID",
            [$contractId]
        )->fetchAll();
        if ($isExternal) {
            $documents = array_values(array_filter(
                $documents,
                static fn(array $doc): bool => !empty($doc['IsVisibleToPartner'])
            ));
        }

        $content_summary = class_exists('ContractContentService')
            ? ContractContentService::summaryForContract($contractId)
            : ['exists' => false, 'row' => null, 'status' => null, 'missing' => [], 'matched_version' => false];
        $content_final = ($content_summary['status'] ?? null) === 'Finalized';
        $can_see_content = !$isExternal || $content_final
            || in_array((string)$request['ContractStatus'], ['Approved', 'Active', 'Signed'], true);

        // Self-review is never allowed for the requester/owner; admins may act.
        $can_review = $isInternalApproval && !$converted && $pending_review
            && ($isAdmin || ((int)$pending_review['ReviewerAccountID'] === (int)$user['account_id']))
            && (!$isRequester && !$isOwner || $isAdmin);
        $can_approve = $isInternalApproval && !$converted && $isAdmin && $pending_approval;

        $page_title  = __('Contract Request #:id', ['id' => $id]);
        $active_nav  = 'requests';
        $breadcrumbs = [
            ['label' => __('Requests'), 'url' => BASE_URL . '/pages/requests.php?tab=workflow'],
            ['label' => sprintf('#%d · %s', $id, $request['ContractCode'])],
        ];

        require __DIR__ . '/../Views/requests/show.php';
    }

    // ----------------------------------------------------------------
    // Proposal detail (ContractProposal)
    //
    // Reviewers must be able to open and read a request BEFORE deciding.
    // Admin sees every proposal; Staff only their own; an External user
    // only proposals addressed to their counterparty.
    // ----------------------------------------------------------------
    public static function showProposal($proposal_id)
    {
        require_login();
        $user = current_user();

        $id = (int)$proposal_id;
        if (!$id) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('No request ID specified.'));
        }

        $back = BASE_URL . '/pages/proposal_detail.php?id=' . $id;

        $proposal = db_query(
            "SELECT p.*, ct.TypeName, d.DepartmentName,
                    cp.CompanyName AS CounterpartyName, cp.CounterpartyCode,
                    cp.Email AS CounterpartyEmail, cp.Phone AS CounterpartyPhone,
                    cp.LegalRepresentative, cp.Address AS CounterpartyAddress,
                    s.FullName AS ProposerName, pd.DepartmentName AS ProposerDepartment,
                    COALESCE(asa.FullName, aa.Email) AS AdminReviewerName,
                    COALESCE(ps.FullName, pa.Email) AS PartnerReviewerName
             FROM ContractProposal p
             JOIN ContractType ct ON ct.ContractTypeID = p.ContractTypeID
             JOIN Department d    ON d.DepartmentID = p.DepartmentID
             JOIN Counterparty cp ON cp.CounterpartyID = p.CounterpartyID
             JOIN Staff s         ON s.StaffID = p.ProposedByStaffID
             JOIN Department pd   ON pd.DepartmentID = s.DepartmentID
             LEFT JOIN Account aa ON aa.AccountID = p.AdminReviewedBy
             LEFT JOIN Staff asa  ON asa.AccountID = p.AdminReviewedBy
             LEFT JOIN Account pa ON pa.AccountID = p.PartnerReviewedBy
             LEFT JOIN Staff ps   ON ps.AccountID = p.PartnerReviewedBy
             WHERE p.ProposalID = ?",
            [$id]
        )->fetch();
        if (!$proposal) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('Contract request not found.'));
        }

        $isAdmin    = $user['role'] === 'admin';
        $isProposer = $user['role'] === 'staff'
            && (string)$proposal['ProposedByStaffID'] === (string)($user['staff_id'] ?? '');
        $isPartner  = $user['role'] === 'external'
            && ContractProposalWorkflowService::isPartnerContact(
                (int)$user['account_id'], (int)$proposal['CounterpartyID']);

        if (!$isAdmin && !$isProposer && !$isPartner) {
            redirect_with_flash(BASE_URL . '/pages/requests.php?tab=proposals', 'danger',
                __('Access denied.'));
        }

        if (isset($_GET['attachment'])) {
            if (!empty($proposal['ContractID']) || !db_table_exists('StaffAttachment')) {
                http_response_code(404);
                exit;
            }
            StaffAttachment::download((int)$_GET['attachment'], null, $id, (int)$proposal['RequestVersion']);
        }

        $list_url = $isPartner
            ? BASE_URL . '/pages/partner_portal.php'
            : BASE_URL . '/pages/requests.php?tab=proposals';

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                redirect_with_flash($back, 'danger', __('Security token mismatch.'));
            }
            if (trim($_POST['post_action'] ?? '') !== 'proposal_decision') {
                redirect_with_flash($back, 'danger', __('Unknown action.'));
            }
            if (!$isAdmin && !$isPartner) {
                redirect_with_flash($back, 'danger', __('You are not authorized to review this request.'));
            }

            try {
                $result = ContractProposalWorkflowService::recordDecision(
                    $id,
                    $isAdmin ? ContractProposalWorkflowService::PARTY_ADMIN
                             : ContractProposalWorkflowService::PARTY_PARTNER,
                    $user,
                    trim($_POST['decision'] ?? ''),
                    trim($_POST['note'] ?? ''),
                    (int)($_POST['request_version'] ?? 0)
                );
            } catch (ContractProposalWorkflowException $e) {
                redirect_with_flash($back, 'danger', $e->getMessage());
            } catch (Throwable $e) {
                error_log('proposal detail decision error: ' . $e->getMessage());
                redirect_with_flash($back, 'danger',
                    __('The decision could not be recorded. Please try again.'));
            }

            if (!empty($result['contract'])) {
                $c   = $result['contract'];
                $sig = $c['signature'] ?? [];
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $c['contract_id'] . '#signature',
                    'success',
                    __('Both parties approved. Official contract :code was created automatically. Signing status: :status.', [
                        'code'   => $c['contract_code'],
                        'status' => $sig['label'] ?? __('pending'),
                    ]));
            }
            if (($result['status'] ?? '') === 'RevisionRequired') {
                redirect_with_flash($back, 'warning',
                    __('Your decision was recorded. The request was returned to Staff for revision.'));
            }
            redirect_with_flash($back, 'success',
                __('Your approval was recorded. The request is still awaiting the other party\'s decision.'));
        }

        $events = db_query(
            "SELECT e.*, COALESCE(s.FullName, a.Email) AS ActorName
             FROM ContractProposalEvent e
             LEFT JOIN Account a ON a.AccountID = e.ActorAccountID
             LEFT JOIN Staff s   ON s.AccountID = e.ActorAccountID
             WHERE e.ProposalID = ? ORDER BY e.CreatedAt ASC, e.EventID ASC",
            [$id]
        )->fetchAll();

        $contract        = null;
        $documents       = [];
        $content_summary = [
            'exists' => false, 'row' => null, 'status' => null,
            'missing' => [], 'matched_version' => false,
        ];
        $signature = ContractProposalWorkflowService::signatureState(null);

        if (!empty($proposal['ContractID'])) {
            $contract = db_query(
                "SELECT c.*, ct.TypeName, cp.CompanyName AS CounterpartyName,
                        d.DepartmentName, os.FullName AS OwnerName
                 FROM Contract c
                 JOIN ContractType ct ON ct.ContractTypeID = c.ContractTypeID
                 JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                 JOIN Department d    ON d.DepartmentID = c.DepartmentID
                 JOIN Staff os        ON os.StaffID = c.OwnerStaffID
                 WHERE c.ContractID = ?",
                [(int)$proposal['ContractID']]
            )->fetch() ?: null;

            if ($contract) {
                $documents = db_query(
                    "SELECT doc.*, cv.VersionNumber, cv.FilePath, cv.FileSize,
                            COALESCE(s.FullName, a.Email) AS UploaderName
                     FROM Document doc
                     LEFT JOIN ContractVersion cv ON cv.DocumentID = doc.DocumentID AND cv.IsCurrent = 1
                     LEFT JOIN Account a ON a.AccountID = cv.UploadedBy
                     LEFT JOIN Staff s   ON s.AccountID = cv.UploadedBy
                     WHERE doc.ContractID = ? ORDER BY doc.DocumentID",
                    [(int)$proposal['ContractID']]
                )->fetchAll();

                if ($isPartner) {
                    $documents = array_values(array_filter(
                        $documents,
                        static fn(array $doc): bool => !empty($doc['IsVisibleToPartner'])
                    ));
                }

                if (class_exists('ContractContentService')) {
                    $content_summary = ContractContentService::summaryForContract((int)$proposal['ContractID']);
                }
                $signature = ContractProposalWorkflowService::signatureState((int)$proposal['ContractID']);
            }
        }

        // Which side, if any, may decide right now?
        $can_decide = null;
        if ($proposal['Status'] === 'PendingReview') {
            if ($isAdmin && ($proposal['AdminDecision'] ?? 'Pending') === 'Pending') {
                $can_decide = 'Admin';
            } elseif ($isPartner && ($proposal['PartnerDecision'] ?? 'Pending') === 'Pending') {
                $can_decide = 'Partner';
            }
        }

        $page_title  = __('Contract Request :code', ['code' => $proposal['ProposalCode']]);
        $active_nav  = 'requests';
        $breadcrumbs = [
            ['label' => __('Requests'), 'url' => $list_url],
            ['label' => $proposal['ProposalCode']],
        ];

        require __DIR__ . '/../Views/requests/proposal_show.php';
    }
}
