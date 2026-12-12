<?php
/**
 * ApprovalController
 *
 * Sections:
 *   1. Pending Counterparty Approvals  (Admin only)
 *   2. Pending Contract Proposals      (Admin decision pending, parallel review)
 *   3. Pending Legal Reviews           (Assigned reviewer OR Admin)
 *   4. Pending Approval decisions      (Admin only)
 */

require_once __DIR__ . '/../Services/ContractRequestApprovalService.php';

class ApprovalController
{
    public static function index()
    {
        require_login();
        $user = current_user();

        // Handle POST actions
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            if (!verify_csrf()) {
                redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('Security token mismatch.'));
            }

            $post_action = trim($_POST['post_action'] ?? '');

            if ($post_action === 'approve_counterparty' || $post_action === 'reject_counterparty') {
                self::handleCounterpartyApproval($post_action, $user);
            } elseif ($post_action === 'complete_review') {
                self::handleCompleteReview($user);
            } elseif ($post_action === 'decide_approval') {
                self::handleApprovalDecision($user);
            }
        }

        // ----------------------------------------------------------------
        // Load display data
        // ----------------------------------------------------------------

        // 1. Pending counterparties (admin)
        $pending_counterparties = ($user['role'] === 'admin')
            ? db_query("SELECT cp.*, s.FullName AS ProposerName FROM Counterparty cp
                        LEFT JOIN Staff s ON s.StaffID=cp.ProposedBy
                        WHERE cp.ApprovalStatus='Pending' ORDER BY cp.ProposedAt ASC")->fetchAll()
            : [];

        // 2. Pending proposals: parallel model — admin reviews independently of partner
        $pending_proposals = [];
        if ($user['role'] === 'admin' && db_table_exists('ContractProposal')) {
            $pending_proposals = db_query(
                "SELECT p.*, ct.TypeName, cp.CompanyName AS CounterpartyName,
                        d.DepartmentName, s.FullName AS ProposerName
                 FROM ContractProposal p
                 JOIN ContractType ct ON ct.ContractTypeID=p.ContractTypeID
                 JOIN Counterparty cp ON cp.CounterpartyID=p.CounterpartyID
                 JOIN Department d   ON d.DepartmentID=p.DepartmentID
                 JOIN Staff s        ON s.StaffID=p.ProposedByStaffID
                 WHERE p.Status='PendingReview' AND p.AdminDecision='Pending'
                 ORDER BY p.UpdatedAt ASC"
            )->fetchAll();
        }

        // 3. Pending reviews
        if ($user['role'] === 'admin') {
            $pending_reviews = db_query(
                "SELECT r.*, c.ContractCode, c.ContractTitle, c.Status AS ContractStatus,
                        COALESCE(s.FullName, a.Email) AS ReviewerName, cp.CompanyName AS CounterpartyName
                 FROM Review r
                 JOIN Contract c    ON c.ContractID=r.ContractID
                 JOIN Account a     ON a.AccountID=r.ReviewerAccountID
                 LEFT JOIN Staff s  ON s.AccountID=r.ReviewerAccountID
                 JOIN Counterparty cp ON cp.CounterpartyID=c.CounterpartyID
                 WHERE r.ReviewStatus='Pending' AND c.Status='PendingReview'
                 ORDER BY r.SubmittedAt ASC"
            )->fetchAll();
        } else {
            $pending_reviews = db_query(
                "SELECT r.*, c.ContractCode, c.ContractTitle, c.Status AS ContractStatus,
                        COALESCE(s.FullName, a.Email) AS ReviewerName, cp.CompanyName AS CounterpartyName
                 FROM Review r
                 JOIN Contract c    ON c.ContractID=r.ContractID
                 JOIN Account a     ON a.AccountID=r.ReviewerAccountID
                 LEFT JOIN Staff s  ON s.AccountID=r.ReviewerAccountID
                 JOIN Counterparty cp ON cp.CounterpartyID=c.CounterpartyID
                 WHERE r.ReviewStatus='Pending' AND c.Status='PendingReview'
                   AND r.ReviewerAccountID=? ORDER BY r.SubmittedAt ASC",
                [$user['account_id']]
            )->fetchAll();
        }

        // 4. Pending approvals and specific approval (admin)
        $pending_approvals = [];
        $act_approval      = null;

        if ($user['role'] === 'admin') {
            $act_id = (int)($_GET['act'] ?? 0);
            if (!$act_id && isset($_GET['contract_id'])) {
                $act_id = (int) db_query(
                    "SELECT ApprovalID FROM Approval ap
                     JOIN Contract c ON c.ContractID = ap.ContractID
                     WHERE ap.ContractID=? AND ap.ApprovalStatus='Pending'
                       AND c.Status IN ('PendingReview','PendingApproval')
                     ORDER BY ap.SubmittedAt DESC LIMIT 1",
                    [(int)$_GET['contract_id']]
                )->fetchColumn();
            }
            if ($act_id) {
                $act_approval = db_query(
                    "SELECT ap.*, c.ContractCode, c.ContractTitle, c.ContractValue, c.Currency,
                            c.StartDate, c.EndDate, cp.CompanyName AS CounterpartyName,
                            s.FullName AS OwnerName, ct.TypeName
                     FROM Approval ap
                     JOIN Contract c      ON c.ContractID=ap.ContractID
                     JOIN ContractType ct ON ct.ContractTypeID=c.ContractTypeID
                     JOIN Counterparty cp ON cp.CounterpartyID=c.CounterpartyID
                     JOIN Staff s         ON s.StaffID=c.OwnerStaffID
                     WHERE ap.ApprovalID=? AND ap.ApprovalStatus='Pending'
                       AND c.Status IN ('PendingReview','PendingApproval')",
                    [$act_id]
                )->fetch();
            }

            $pending_approvals = db_query(
                "SELECT ap.ApprovalID, ap.ContractID, ap.ApprovalLevel, ap.SubmittedAt,
                        c.ContractCode, c.ContractTitle, c.ContractValue, c.Currency,
                        cp.CompanyName AS CounterpartyName,
                        COALESCE(s.FullName, a.Email) AS ApproverName
                 FROM Approval ap
                 JOIN Contract c      ON c.ContractID=ap.ContractID
                 JOIN Counterparty cp ON cp.CounterpartyID=c.CounterpartyID
                 JOIN Account a       ON a.AccountID=ap.ApproverAccountID
                 LEFT JOIN Staff s    ON s.AccountID=ap.ApproverAccountID
                 WHERE ap.ApprovalStatus='Pending'
                   AND c.Status IN ('PendingReview','PendingApproval')
                 ORDER BY ap.SubmittedAt ASC"
            )->fetchAll();
        }

        // 5. Recent approval history
        $history = db_query(
            "SELECT ap.ApprovalID, ap.ApprovalStatus, ap.ApprovedAt, ap.Comments, ap.ContractID,
                    c.ContractCode, c.ContractTitle, COALESCE(s.FullName, a.Email) AS ApproverName
             FROM Approval ap
             JOIN Contract c   ON c.ContractID=ap.ContractID
             JOIN Account a    ON a.AccountID=ap.ApproverAccountID
             LEFT JOIN Staff s ON s.AccountID=ap.ApproverAccountID
             WHERE ap.ApprovalStatus != 'Pending'
             ORDER BY ap.ApprovedAt DESC LIMIT 20"
        )->fetchAll();

        $total_pending =
            count($pending_counterparties) +
            count($pending_proposals) +
            count($pending_reviews) +
            count($pending_approvals);

        require __DIR__ . '/../Views/approvals/index.php';
    }

    // ----------------------------------------------------------------
    private static function handleCounterpartyApproval(string $post_action, array $user): void
    {
        if ($user['role'] !== 'admin') {
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('Only admins can approve counterparties.'));
        }
        $cp_id  = (int)($_POST['counterparty_id'] ?? 0);
        $reason = trim($_POST['rejection_reason'] ?? '');
        $cp     = db_query("SELECT * FROM Counterparty WHERE CounterpartyID=? AND ApprovalStatus='Pending'", [$cp_id])->fetch();

        if (!$cp) {
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('Counterparty not found or already processed.'));
        }
        if ($post_action === 'reject_counterparty' && $reason === '') {
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('A rejection reason is required.'));
        }

        $db = get_db();
        $db->beginTransaction();
        try {
            if ($post_action === 'approve_counterparty') {
                db_query("UPDATE Counterparty SET ApprovalStatus='Active', DecidedBy=?, DecidedAt=NOW() WHERE CounterpartyID=?",
                    [$user['staff_id'], $cp_id]);
                db_query("UPDATE Account a JOIN Contact c ON c.AccountID=a.AccountID
                          SET a.Status='Active' WHERE c.CounterpartyID=? AND a.Status='Pending'", [$cp_id]);
                $db->commit();
                audit('APPROVE', 'Counterparty', $cp_id, ['company' => $cp['CompanyName']]);
                redirect_with_flash(BASE_URL . '/pages/approvals.php', 'success',
                    __('":name" approved and contact account activated.', ['name' => $cp['CompanyName']]));
            } else {
                db_query("UPDATE Counterparty SET ApprovalStatus='Rejected', RejectionReason=?, DecidedBy=?, DecidedAt=NOW() WHERE CounterpartyID=?",
                    [$reason, $user['staff_id'], $cp_id]);
                db_query("UPDATE Account a JOIN Contact c ON c.AccountID=a.AccountID
                          SET a.Status='Inactive' WHERE c.CounterpartyID=? AND a.Status='Pending'", [$cp_id]);
                $db->commit();
                audit('REJECT', 'Counterparty', $cp_id, ['reason' => $reason]);
                redirect_with_flash(BASE_URL . '/pages/approvals.php', 'success', __('":name" rejected.', ['name' => $cp['CompanyName']]));
            }
        } catch (Throwable $e) {
            $db->rollBack();
            error_log('counterparty approval error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('An error occurred. Please try again.'));
        }
    }

    // ----------------------------------------------------------------
    private static function handleCompleteReview(array $user): void
    {
        $review_id     = (int)($_POST['review_id']    ?? 0);
        $review_status = trim($_POST['review_status'] ?? '');
        $comments      = trim($_POST['comments']      ?? '');

        try {
            $outcome = ContractRequestApprovalService::completeLegalReview($review_id, $user, $review_status, $comments);
        } catch (ContractRequestApprovalException $e) {
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('review completion error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('An error occurred: :error', ['error' => $e->getMessage()]));
        }

        $target = BASE_URL . '/pages/contract_detail.php?id=' . $outcome['contract_id'];
        if (!empty($outcome['converted'])) {
            $msg = __('Review completed. Contract :code is now the Official Contract.', ['code' => $outcome['contract_code']]);
        } elseif (!empty($outcome['rejected'])) {
            $msg = __('Review completed: :status.', ['status' => t_label('status.' . $review_status, $review_status)]);
        } elseif (($outcome['awaiting'] ?? null) === 'admin') {
            $msg = __('Legal review approved. Awaiting Admin/Manager approval.');
        } else {
            $msg = __('Review completed: :status.', ['status' => t_label('status.' . $review_status, $review_status)]);
        }
        redirect_with_flash($target, 'success', $msg);
    }

    // ----------------------------------------------------------------
    private static function handleApprovalDecision(array $user): void
    {
        $approval_id     = (int)($_POST['approval_id']    ?? 0);
        $approval_action = trim($_POST['approval_action'] ?? '');
        $comments        = trim($_POST['comments']        ?? '');
        $sections        = trim($_POST['revision_sections'] ?? '');

        try {
            $outcome = ContractRequestApprovalService::decideApproval($approval_id, $user, $approval_action, $comments, $sections);
        } catch (ContractRequestApprovalException $e) {
            $back = $approval_id
                ? BASE_URL . '/pages/approvals.php?act=' . $approval_id
                : BASE_URL . '/pages/approvals.php';
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('Approval error: ' . $e->getMessage());
            redirect_with_flash(BASE_URL . '/pages/approvals.php', 'danger', __('An error occurred. Please try again.'));
        }

        $target = BASE_URL . '/pages/contract_detail.php?id=' . $outcome['contract_id'];
        if (!empty($outcome['converted'])) {
            $msg = __('Contract approved and finalized as the Official Contract: :code.', ['code' => $outcome['contract_code']]);
        } elseif (!empty($outcome['revision'])) {
            $msg = __('Modifications requested. The contract was returned to the owner for revision.');
        } elseif (!empty($outcome['rejected'])) {
            $msg = __('Contract has been rejected and returned for revision.');
        } elseif (($outcome['awaiting'] ?? null) === 'legal') {
            $msg = __('Admin/Manager approval recorded. Awaiting legal review.');
        } else {
            $msg = __('Approval recorded.');
        }
        redirect_with_flash($target, 'success', $msg);
    }
}
