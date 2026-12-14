<?php
/**
 * ContractController
 *
 * Contract listing and detail pages
 */

require_once __DIR__ . '/../Models/SignatureModel.php';
require_once __DIR__ . '/../Services/SignatureService.php';
require_once __DIR__ . '/../Services/ContractRequestApprovalService.php';
require_once __DIR__ . '/../Services/ContractContentService.php';
require_once __DIR__ . '/SignatureController.php';
require_once __DIR__ . '/ContractContentController.php';

class ContractController
{
    /**
     * Contract listing page
     */
    public static function index()
    {
        require_login();
        $user = current_user();

        // Filters
        $q             = trim($_GET['q']      ?? '');
        $filter_status = trim($_GET['status'] ?? '');
        $filter_type   = (int)($_GET['type']  ?? 0);
        $page          = max(1, (int)($_GET['page'] ?? 1));

        $allowed_statuses = ['Draft','PendingReview','PendingApproval','RevisionRequested','Approved','Active','Closed','Signed'];
        if (!in_array($filter_status, $allowed_statuses)) $filter_status = '';

        $filters = [
            'q' => $q,
            'status' => $filter_status,
            'type' => $filter_type,
        ];

        // Query contracts
        $result = ContractModel::getFiltered($user, $filters, $page, DEFAULT_PAGE_SIZE);
        $contracts = $result['rows'];

        // Get contract types for filter
        $contract_types = get_contract_types();

        // Display view
        require __DIR__ . '/../Views/contracts/index.php';
    }

    /**
     * Contract detail page
     */
    public static function show($contract_id)
    {
        require_login();
        $user = current_user();

        $id = (int)$contract_id;
        if (!$id) {
            redirect_with_flash(BASE_URL . '/pages/contracts.php', 'danger', __('No contract ID specified.'));
        }

        // Handle POST workflow actions
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            self::handleWorkflowActions($id, $user);
        }

        $contract = ContractModel::getById($id);
        if (!$contract) {
            redirect_with_flash(BASE_URL . '/pages/contracts.php', 'danger', __('Contract not found.'));
        }

        // Access control for external users
        if ($user['role'] === 'external') {
            $ext_cp_id = (int) db_query(
                "SELECT c.CounterpartyID FROM Contact c
                 JOIN Account a ON a.AccountID = c.AccountID
                 WHERE c.AccountID = ? AND a.Status = 'Active' LIMIT 1",
                [$user['account_id']]
            )->fetchColumn();

            if (!$ext_cp_id || (int)$ext_cp_id !== (int)$contract['CounterpartyID']) {
                error_log(sprintf(
                    'External access denied: account=%d tried contract=%d (cp=%d, allowed=%d)',
                    $user['account_id'], $id, $contract['CounterpartyID'], $ext_cp_id
                ));
                redirect_with_flash(BASE_URL . '/pages/contracts.php', 'danger', __('Access denied.'));
            }
        }

        // Load related data
        $documents = db_query("
            SELECT doc.*,
                   cv.VersionNumber, cv.FilePath, cv.FileSize, cv.UploadedAt,
                   COALESCE(s.FullName, a.Email) AS UploaderName
            FROM Document doc
            LEFT JOIN ContractVersion cv ON cv.DocumentID=doc.DocumentID AND cv.IsCurrent=1
            LEFT JOIN Account a ON a.AccountID=cv.UploadedBy
            LEFT JOIN Staff s   ON s.AccountID=cv.UploadedBy
            WHERE doc.ContractID=? ORDER BY doc.DocumentID
        ", [$id])->fetchAll();

        $history = db_query("
            SELECT sh.*, COALESCE(s.FullName, a.Email) AS ActorName
            FROM StatusHistory sh
            JOIN Account a ON a.AccountID=sh.ChangedBy
            LEFT JOIN Staff s ON s.AccountID=sh.ChangedBy
            WHERE sh.ContractID=? ORDER BY sh.ChangedAt ASC
        ", [$id])->fetchAll();

        $reviews = db_query("
            SELECT r.*, COALESCE(s.FullName, a.Email) AS ReviewerName
            FROM Review r
            JOIN Account a ON a.AccountID=r.ReviewerAccountID
            LEFT JOIN Staff s ON s.AccountID=r.ReviewerAccountID
            WHERE r.ContractID=? ORDER BY r.SubmittedAt DESC
        ", [$id])->fetchAll();

        $approvals = db_query("
            SELECT ap.*, COALESCE(s.FullName, a.Email) AS ApproverName
            FROM Approval ap
            JOIN Account a ON a.AccountID=ap.ApproverAccountID
            LEFT JOIN Staff s ON s.AccountID=ap.ApproverAccountID
            WHERE ap.ContractID=? ORDER BY ap.SubmittedAt DESC
        ", [$id])->fetchAll();

        // Determine action button visibility
        $owner_account_id = db_query(
            "SELECT AccountID FROM Staff WHERE StaffID=?",
            [$contract['OwnerStaffID']]
        )->fetchColumn();

        $is_owner = (int)$owner_account_id === (int)$user['account_id'];

        $my_pending_review = db_query(
            "SELECT ReviewID FROM Review WHERE ContractID=? AND ReviewerAccountID=? AND ReviewStatus='Pending'",
            [$id, $user['account_id']]
        )->fetch();

        $pending_approval = db_query(
            "SELECT ApprovalID FROM Approval WHERE ContractID=? AND ApprovalStatus='Pending'",
            [$id]
        )->fetch();

        // Admin decision state (approve / reject / request modifications)
        $approval_condition = ContractRequestApprovalService::approvalCondition($id);
        $legal_condition    = ContractRequestApprovalService::legalCondition($id);
        $show_admin_decision   = $user['role'] === 'admin'
            && in_array($contract['Status'], ['PendingReview', 'PendingApproval'], true);
        $admin_already_approved = $approval_condition['approved'];
        $admin_can_decide       = $show_admin_decision
            && ($approval_condition['pending'] || $approval_condition['row'] === null);

        $show_submit_for_review = ($is_owner || $user['role'] === 'admin')
                                  && in_array($contract['Status'], ['Draft', 'RevisionRequested']);
        $show_complete_review   = ($my_pending_review || $user['role'] === 'admin')
                                  && $contract['Status'] === 'PendingReview';
        $show_approve_link      = $user['role'] === 'admin'
                                  && in_array($contract['Status'], ['PendingReview', 'PendingApproval']);
        $show_set_active        = $user['role'] === 'admin' && $contract['Status'] === 'Approved';

        // ── Signature workflow state ──────────────────────────────
        $signature = db_table_exists('ContractSignature')
            ? SignatureModel::getLatestForContract($id)
            : null;
        $signature_events = $signature
            ? SignatureModel::getEvents((int)$signature['SignatureID'])
            : [];
        $signature_verify = $signature ? SignatureService::verify($signature) : null;

        $sig_locked       = SignatureModel::isContentLocked($id);
        $sig_workflow     = $signature['WorkflowStatus'] ?? null;
        $sig_version_now  = SignatureModel::getMainContractVersion($id);

        $show_initiate_signature = $user['role'] === 'admin'
            && in_array($contract['Status'], ['Approved', 'Active'], true)
            && !$sig_locked
            && $sig_workflow !== 'Signed'
            && $sig_version_now && !empty($sig_version_now['VersionID']);

        $is_matching_external = $user['role'] === 'external'
            && SignatureModel::externalAccountMatchesCounterparty(
                (int)$user['account_id'], (int)$contract['CounterpartyID']);

        $show_confirm_external = $is_matching_external
            && $sig_workflow === 'PendingExternal'
            && ($signature['ExternalStatus'] ?? '') === 'Pending';
        $show_reject_external  = $is_matching_external
            && in_array($sig_workflow, ['PendingExternal', 'PendingAuthorization'], true);

        $show_confirm_admin = $user['role'] === 'admin'
            && $sig_workflow === 'PendingAdmin'
            && ($signature['ExternalStatus'] ?? '') === 'Confirmed'
            && ($signature['AdminStatus'] ?? '') !== 'Confirmed';
        $show_reject_admin = $user['role'] === 'admin'
            && in_array($sig_workflow, ['PendingAuthorization', 'PendingExternal', 'PendingAdmin', 'BothConfirmed'], true);

        $show_finalize_retry = $user['role'] === 'admin' && $sig_workflow === 'BothConfirmed';
        $show_signed_download = $signature && $sig_workflow === 'Signed';

        // ── Structured contract content ───────────────────────────
        $content_summary  = ContractContentService::summaryForContract($id);
        // Legacy manual signing remains available only for contracts that have
        // no structured content; structured contracts always use the
        // authorization-driven automatic flow.
        $show_initiate_signature = $show_initiate_signature && !$content_summary['exists'];
        $can_edit_content = ($user['role'] === 'admin' || $is_owner)
            && $contract['Status'] !== 'Signed'
            && !$sig_locked;

        // ── Signing authorizations (explicit per-party consent) ────
        $signature_authorizations = db_table_exists('ContractSignatureAuthorization')
            ? SignatureModel::getAuthorizationsForContract($id)
            : [];
        $auth_by_party = ['admin' => null, 'external' => null];
        foreach ($signature_authorizations as $a) {
            $p = (string)($a['Party'] ?? '');
            if (isset($auth_by_party[$p]) && $auth_by_party[$p] === null && empty($a['RevokedAt'])) {
                $auth_by_party[$p] = $a;
            }
        }
        $content_hash_now = ($content_summary['exists'] && !empty($content_summary['row']['ContentJSON']))
            ? hash('sha256', (string)$content_summary['row']['ContentJSON'])
            : null;
        $auth_valid = function ($a) use ($content_hash_now): bool {
            return $a && $content_hash_now && !empty($a['ContentHash'])
                && hash_equals((string)$a['ContentHash'], $content_hash_now);
        };
        $external_auth_valid = $auth_valid($auth_by_party['external']);
        $admin_auth_valid    = $auth_valid($auth_by_party['admin']);

        $can_authorize = db_table_exists('ContractSignatureAuthorization')
            && in_array($contract['Status'], ['Approved', 'Active'], true)
            && $content_summary['exists']
            && !empty($content_summary['row']['data']['sections']);
        $show_authorize_external = $is_matching_external && $can_authorize && !$external_auth_valid;
        $show_authorize_admin    = $user['role'] === 'admin' && $can_authorize && !$admin_auth_valid;
        $show_start_auto = $user['role'] === 'admin'
            && $content_summary['status'] === 'Finalized'
            && !empty($content_summary['matched_version'])
            && in_array($contract['Status'], ['Approved', 'Active'], true)
            && $sig_workflow !== 'Signed';

        $page_title  = $contract['ContractCode'];
        $active_nav  = 'contracts';
        $breadcrumbs = [
            ['label' => __('Contracts'), 'url' => BASE_URL . '/pages/contracts.php'],
            ['label' => $contract['ContractCode']],
        ];

        require __DIR__ . '/../Views/contracts/show.php';
    }

    /**
     * Handle workflow POST actions for a contract
     */
    private static function handleWorkflowActions($id, $user)
    {
        if (!verify_signing_post(BASE_URL . '/pages/contract_detail.php?id=' . $id)) {
            redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger', __('Security token mismatch.'));
        }

        $post_action = trim($_POST['post_action'] ?? '');

        // Admin decision made directly from the contract review page.
        if ($post_action === 'admin_decision') {
            $decision = trim($_POST['decision'] ?? '');
            $comments = trim($_POST['comments'] ?? '');
            $sections = trim($_POST['revision_sections'] ?? '');

            try {
                $outcome = ContractRequestApprovalService::decideContractApproval(
                    $id, $user, $decision, $comments, $sections
                );
            } catch (ContractRequestApprovalException $e) {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger', $e->getMessage());
            } catch (Throwable $e) {
                error_log('admin decision error: ' . $e->getMessage());
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('An error occurred. Please try again.'));
            }

            $target = BASE_URL . '/pages/contract_detail.php?id=' . $id;
            if (!empty($outcome['converted'])) {
                $msg = __('Contract approved and finalized as the Official Contract: :code.', ['code' => $outcome['contract_code']]);
            } elseif (!empty($outcome['revision'])) {
                $msg = __('Modifications requested. The contract was returned to the owner for revision.');
            } elseif (!empty($outcome['rejected'])) {
                $msg = __('Contract rejected and returned for revision.');
            } elseif (($outcome['awaiting'] ?? null) === 'legal') {
                $msg = __('Admin/Manager approval recorded. Awaiting legal review.');
            } else {
                $msg = __('Decision recorded.');
            }
            redirect_with_flash($target, 'success', $msg);
        }

        // Signature workflow actions are delegated to their own controller.
        if (in_array($post_action, SignatureController::HANDLED_ACTIONS, true)) {
            SignatureController::handlePost($id, $user);
            exit;
        }

        // Structured contract content actions (generate / save / finalize).
        if (in_array($post_action, ContractContentController::HANDLED_ACTIONS, true)) {
            ContractContentController::handlePost($id, $user);
            exit;
        }

        // Staff: submit draft for review
        if ($post_action === 'submit_for_review') {
            $contract = db_query("SELECT * FROM Contract WHERE ContractID=?", [$id])->fetch();
            if (!$contract || !in_array($contract['Status'], ['Draft', 'RevisionRequested'])) {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('Contract cannot be submitted for review at this stage.'));
            }
            $owner_acc = db_query("SELECT AccountID FROM Staff WHERE StaffID=?", [$contract['OwnerStaffID']])->fetchColumn();
            if ($user['role'] !== 'admin' && (int)$owner_acc !== (int)$user['account_id']) {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger', __('Access denied.'));
            }
            if (!$contract['StartDate'] || !$contract['EndDate']) {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('Contract must have Start Date and End Date before it can be submitted for review.'));
            }
            if (!$contract['Summary']) {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('Contract must have a Summary before it can be submitted for review.'));
            }

            $db = get_db();
            $db->beginTransaction();
            try {
                $old_status = $contract['Status'];
                db_query("UPDATE Contract SET Status='PendingReview', UpdatedAt=NOW() WHERE ContractID=?", [$id]);
                record_status_change($id, $user['account_id'], $old_status, 'PendingReview', 'Submitted for legal review');

                $legal_reviewer = db_query(
                    "SELECT a.AccountID FROM Staff s
                     JOIN Account a ON a.AccountID=s.AccountID
                     JOIN Role r ON r.RoleID=a.RoleID
                     JOIN Department d ON d.DepartmentID=s.DepartmentID
                     WHERE d.DepartmentName='Legal' AND a.Status='Active'
                       AND r.RoleName IN ('Manager/Admin','Staff') AND s.StaffID!=?
                     ORDER BY r.RoleID DESC, s.StaffID ASC LIMIT 1",
                    [$contract['OwnerStaffID']]
                )->fetchColumn();

                if (!$legal_reviewer) {
                    $legal_reviewer = db_query(
                        "SELECT a.AccountID FROM Account a JOIN Role r ON r.RoleID=a.RoleID
                         WHERE r.RoleName='Manager/Admin' AND a.Status='Active' LIMIT 1"
                    )->fetchColumn();
                }

                $existing_req = db_query(
                    "SELECT RequestID FROM ContractRequest WHERE ContractID=? AND RequestType='InternalApproval' AND Status='InProgress'",
                    [$id]
                )->fetchColumn();
                if ($existing_req) {
                    $request_id = (int)$existing_req;
                } else {
                    db_query(
                        "INSERT INTO ContractRequest (ContractID, RequestedBy, RequestType, AssignedSide, Status, Description, RequestedAt)
                         VALUES (?,?,'InternalApproval','Internal','InProgress',?,NOW())",
                        [$id, $user['account_id'], 'Contract submitted for review and approval: ' . $contract['ContractTitle']]
                    );
                    $request_id = (int)$db->lastInsertId();
                }

                db_query("UPDATE Review SET ReviewStatus='Rejected', Comments='Superseded by resubmission', ReviewedAt=NOW()
                          WHERE ContractID=? AND ReviewStatus='Pending'", [$id]);

                if ($legal_reviewer) {
                    db_query("INSERT INTO Review (ContractID, RequestID, ReviewerAccountID, ReviewStatus, SubmittedAt) VALUES (?,?,?,'Pending',NOW())",
                        [$id, $request_id, $legal_reviewer]);
                    db_query("INSERT INTO Notification (AccountID, ContractID, RequestID, Title, Message, NotificationType, IsRead, CreatedAt)
                              VALUES (?,?,?,?,?,'Info',0,NOW())",
                        [$legal_reviewer, $id, $request_id, 'Contract submitted for legal review',
                         "Contract {$contract['ContractCode']} has been submitted for legal review."]);
                }

                // A fresh Admin/Manager condition starts with every submission so
                // either approval action may be completed first.
                db_query("UPDATE Approval SET ApprovalStatus='Rejected', Comments='Superseded by resubmission', ApprovedAt=NOW()
                          WHERE ContractID=? AND ApprovalStatus='Pending'", [$id]);
                $approver = db_query(
                    "SELECT a.AccountID FROM Account a JOIN Role r ON r.RoleID=a.RoleID
                     WHERE r.RoleName='Manager/Admin' AND a.Status='Active' ORDER BY a.AccountID ASC LIMIT 1"
                )->fetchColumn();
                if ($approver) {
                    db_query("INSERT INTO Approval (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, SubmittedAt)
                              VALUES (?,?,?,1,'Pending',NOW())",
                        [$id, $request_id, $approver]);
                    db_query("INSERT INTO Notification (AccountID, ContractID, RequestID, Title, Message, NotificationType, IsRead, CreatedAt)
                              VALUES (?,?,?,?,?,'Info',0,NOW())",
                        [$approver, $id, $request_id, 'Contract awaiting Admin/Manager approval',
                         "Contract {$contract['ContractCode']} has been submitted and requires your approval."]);
                }

                $db->commit();
                audit('SUBMIT_FOR_REVIEW', 'Contract', $id, ['from' => $old_status]);
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'success',
                    __('Contract submitted for legal review.'));
            } catch (Throwable $e) {
                $db->rollBack();
                error_log('submit_for_review error: ' . $e->getMessage());
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('An error occurred: :message', ['message' => $e->getMessage()]));
            }
        }

        // Admin: set contract Active
        elseif ($post_action === 'set_active') {
            if ($user['role'] !== 'admin') {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger', __('Access denied.'));
            }
            $contract = db_query("SELECT Status FROM Contract WHERE ContractID=?", [$id])->fetch();
            if (!$contract || $contract['Status'] !== 'Approved') {
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'danger',
                    __('Only Approved contracts can be set to Active.'));
            }
            db_query("UPDATE Contract SET Status='Active', UpdatedAt=NOW() WHERE ContractID=?", [$id]);
            record_status_change($id, $user['account_id'], 'Approved', 'Active', 'Manually activated by admin');
            audit('SET_ACTIVE', 'Contract', $id, []);
            redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $id, 'success', __('Contract set to Active.'));
        }
    }
}
