<?php
/**
 * PartnerPortalController
 *
 * External partner portal — shows requests, contract summary, and records
 * the partner's independent decision on a ContractProposal.
 * Business rules live in ContractProposalWorkflowService.
 */

require_once __DIR__ . '/../Services/ContractProposalWorkflowService.php';

class PartnerPortalController
{
    public static function index()
    {
        require_login();
        $user = current_user();

        if ($user['role'] !== 'external') {
            redirect_with_flash(BASE_URL . '/index.php', 'danger', __('This page is for partner company users only.'));
        }

        // Resolve user's counterparty from Contact — ground-truth binding
        $my_contact = db_query(
            "SELECT c.ContactID, c.CounterpartyID, c.FullName, c.JobTitle, c.IsPrimary,
                    cp.CompanyName, cp.CounterpartyCode, cp.CounterpartyType,
                    cp.ApprovalStatus AS CompanyStatus, cp.LegalRepresentative
             FROM Contact c
             JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
             WHERE c.AccountID = ?
             LIMIT 1",
            [$user['account_id']]
        )->fetch();

        if (!$my_contact) {
            include __DIR__ . '/../../includes/layout_head.php';
            echo '<div class="alert alert-danger" style="margin:32px auto;max-width:540px;">'
               . icon_svg('alert-circle')
               . '<span>' . e(__('Your account is not linked to any partner company. Please contact the Vinamilk team.')) . '</span></div>';
            include __DIR__ . '/../../includes/layout_foot.php';
            exit;
        }

        $my_cp_id          = (int)$my_contact['CounterpartyID'];
        $proposals_enabled = db_table_exists('ContractProposal');

        // ----------------------------------------------------------------
        // Handle POST actions
        // ----------------------------------------------------------------
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger', __('Security token mismatch.'));
            }
            if (!$proposals_enabled) {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger',
                    __('The Contract Proposals feature is not yet available.'));
            }

            $post_action = trim($_POST['post_action'] ?? '');
            $prop_id     = (int)($_POST['proposal_id'] ?? 0);
            $note        = trim($_POST['review_note']  ?? '');
            $version     = (int)($_POST['request_version'] ?? 0);

            if (!$prop_id) {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger', __('Invalid request.'));
            }

            // Load proposal and verify it belongs to this user's company
            $prop = db_query(
                "SELECT p.*, ct.TypeName, d.DepartmentName,
                        s.FullName AS ProposerName,
                        sa.AccountID AS ProposerAccountID
                 FROM ContractProposal p
                 JOIN ContractType ct ON ct.ContractTypeID = p.ContractTypeID
                 JOIN Department d   ON d.DepartmentID    = p.DepartmentID
                 JOIN Staff s        ON s.StaffID         = p.ProposedByStaffID
                 JOIN Account sa     ON sa.AccountID      = s.AccountID
                 WHERE p.ProposalID = ?",
                [$prop_id]
            )->fetch();

            if (!$prop || (int)$prop['CounterpartyID'] !== $my_cp_id) {
                error_log(sprintf(
                    'Partner portal access denied: account=%d tried proposal=%d (cp=%d, allowed=%d)',
                    $user['account_id'], $prop_id, (int)($prop['CounterpartyID'] ?? 0), $my_cp_id
                ));
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger', __('Access denied.'));
            }

            if (!in_array($prop['Status'], ['PendingReview', 'Pending'], true)) {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger',
                    __('This proposal is no longer awaiting your review (current status: :status).', ['status' => $prop['Status']]));
            }

            $decision = match ($post_action) {
                'partner_approve' => ContractProposalWorkflowService::DECISION_APPROVED,
                'partner_revise'  => ContractProposalWorkflowService::DECISION_REVISION,
                'partner_reject'  => ContractProposalWorkflowService::DECISION_REJECTED,
                default           => '',
            };
            if ($decision === '') {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger', __('Unknown action.'));
            }
            if ($decision !== ContractProposalWorkflowService::DECISION_APPROVED && $note === '') {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger',
                    __('Please provide details explaining what revisions are needed.'));
            }

            try {
                $result = ContractProposalWorkflowService::recordDecision(
                    $prop_id, ContractProposalWorkflowService::PARTY_PARTNER,
                    $user, $decision, $note, $version
                );
            } catch (ContractProposalWorkflowException $e) {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger', $e->getMessage());
            } catch (Throwable $e) {
                error_log('partner proposal decision error: ' . $e->getMessage());
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'danger',
                    __('Your decision could not be recorded. Please try again.'));
            }

            if ($result['status'] === 'RevisionRequired') {
                redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'success',
                    __('Your decision was recorded. The request was returned to Vinamilk Staff for revision.'));
            }
            if (!empty($result['contract'])) {
                $c   = $result['contract'];
                $sig = $c['signature'] ?? [];
                redirect_with_flash(BASE_URL . '/pages/contract_detail.php?id=' . $c['contract_id'] . '#signature',
                    'success',
                    __('Both parties approved. Official contract :code was created automatically. Signing status: :signing.', [
                        'code'    => $c['contract_code'],
                        'signing' => $sig['label'] ?? __('pending'),
                    ]));
            }
            redirect_with_flash(BASE_URL . '/pages/partner_portal.php', 'success',
                __('Your approval was recorded. The request is still awaiting the Vinamilk Admin decision.'));
        }

        // Mark notifications as read
        db_query("UPDATE Notification SET IsRead = 1, ReadAt = NOW() WHERE AccountID = ? AND IsRead = 0",
            [$user['account_id']]);

        // ----------------------------------------------------------------
        // Load proposals for this company
        // ----------------------------------------------------------------
        $filter_pstatus    = trim($_GET['pstatus'] ?? '');
        $allowed_pstatuses = [
            'PendingReview', 'FullyApproved', 'RevisionRequired', 'ContractCreated', 'Withdrawn',
            'Pending', 'PartnerApproved', 'PartnerRejected', 'AdminApproved', 'AdminRejected',
        ];
        if (!in_array($filter_pstatus, $allowed_pstatuses)) $filter_pstatus = '';

        $all_proposals = [];
        $pending_count = 0;

        if ($proposals_enabled) {
            $prop_where  = ['p.CounterpartyID = ?'];
            $prop_params = [$my_cp_id];
            if ($filter_pstatus !== '') {
                $prop_where[]  = 'p.Status = ?';
                $prop_params[] = $filter_pstatus;
            }

            $all_proposals = db_query(
                "SELECT p.*, ct.TypeName, d.DepartmentName, s.FullName AS ProposerName
                 FROM ContractProposal p
                 JOIN ContractType ct ON ct.ContractTypeID = p.ContractTypeID
                 JOIN Department d   ON d.DepartmentID    = p.DepartmentID
                 JOIN Staff s        ON s.StaffID         = p.ProposedByStaffID
                 WHERE " . implode(' AND ', $prop_where) . "
                 ORDER BY CASE p.Status WHEN 'RevisionRequired' THEN 0
                                        WHEN 'PendingReview' THEN 1 ELSE 2 END,
                          p.UpdatedAt DESC",
                $prop_params
            )->fetchAll();

            $pending_count = count(array_filter(
                $all_proposals,
                fn($p) => $p['Status'] === 'PendingReview'
                       && ($p['PartnerDecision'] ?? 'Pending') === 'Pending'
            ));
        }

        // ----------------------------------------------------------------
        // Load contracts summary (up to 10)
        // ----------------------------------------------------------------
        $contracts_summary = db_query(
            "SELECT c.ContractID, c.ContractCode, c.ContractTitle, c.Status,
                    c.ContractValue, c.Currency, c.StartDate, c.EndDate, c.UpdatedAt,
                    ct.TypeName
             FROM Contract c
             JOIN ContractType ct ON ct.ContractTypeID = c.ContractTypeID
             WHERE c.CounterpartyID = ?
             ORDER BY c.UpdatedAt DESC LIMIT 10",
            [$my_cp_id]
        )->fetchAll();

        $contract_counts = db_query(
            "SELECT Status, COUNT(*) AS cnt FROM Contract WHERE CounterpartyID = ? GROUP BY Status",
            [$my_cp_id]
        )->fetchAll(PDO::FETCH_KEY_PAIR);

        $total_contracts   = array_sum($contract_counts);
        $active_contracts  = (int)($contract_counts['Active'] ?? 0)
                           + (int)($contract_counts['Signed'] ?? 0);
        $pending_contracts = (int)(($contract_counts['PendingReview'] ?? 0)
                                  + ($contract_counts['PendingApproval'] ?? 0));

        // ----------------------------------------------------------------
        // Proposal to act on (from ?review=ID)
        // ----------------------------------------------------------------
        $review_proposal = null;
        if ($proposals_enabled && isset($_GET['review'])) {
            $rev_id = (int)$_GET['review'];
            if ($rev_id) {
                $review_proposal = db_query(
                    "SELECT p.*, ct.TypeName, d.DepartmentName, s.FullName AS ProposerName,
                            dep_s.DepartmentName AS ProposerDept
                     FROM ContractProposal p
                     JOIN ContractType ct ON ct.ContractTypeID = p.ContractTypeID
                     JOIN Department d   ON d.DepartmentID    = p.DepartmentID
                     JOIN Staff s        ON s.StaffID         = p.ProposedByStaffID
                     JOIN Department dep_s ON dep_s.DepartmentID = s.DepartmentID
                     WHERE p.ProposalID = ? AND p.CounterpartyID = ?",
                    [$rev_id, $my_cp_id]
                )->fetch();
            }
        }

        require __DIR__ . '/../Views/partner_portal/index.php';
    }
}
