<?php
/**
 * ContractRequestApprovalService
 *
 * Central authority for the two independent approval conditions attached to an
 * InternalApproval ContractRequest:
 *
 *   1. Legal Review            -> Review table  (Pending / Approved / Rejected / RevisionRequired)
 *   2. Admin / Manager Approval -> Approval table (Pending / Approved / Rejected)
 *
 * Either condition may be satisfied first. The linked Contract is already the
 * official contract record; when BOTH conditions pass it is finalized
 * (Status = Approved) exactly once. Conversion is serialized with row locks
 * and a conditional UPDATE so concurrent requests cannot double-approve or
 * duplicate history/notifications.
 */

class ContractRequestApprovalException extends RuntimeException
{
}

class ContractRequestApprovalService
{
    public const LEGAL_PENDING   = 'Pending';
    public const LEGAL_COMPLETED = 'Completed';
    public const LEGAL_REJECTED  = 'Rejected';
    public const LEGAL_REVISION  = 'RevisionRequired';

    public const ADMIN_PENDING  = 'Pending';
    public const ADMIN_APPROVED = 'Approved';
    public const ADMIN_REJECTED = 'Rejected';

    /**
     * Latest legal-review condition for a contract.
     */
    public static function legalCondition(int $contractId): array
    {
        $row = db_query(
            "SELECT r.*, COALESCE(s.FullName, a.Email) AS ReviewerName
             FROM Review r
             JOIN Account a ON a.AccountID = r.ReviewerAccountID
             LEFT JOIN Staff s ON s.AccountID = r.ReviewerAccountID
             WHERE r.ContractID = ?
             ORDER BY r.SubmittedAt DESC, r.ReviewID DESC LIMIT 1",
            [$contractId]
        )->fetch();

        $status = self::LEGAL_PENDING;
        if ($row) {
            $status = match ((string)$row['ReviewStatus']) {
                'Approved'         => self::LEGAL_COMPLETED,
                'Rejected'         => self::LEGAL_REJECTED,
                'RevisionRequired' => self::LEGAL_REVISION,
                default            => self::LEGAL_PENDING,
            };
        }

        return [
            'status'    => $status,
            'row'       => $row ?: null,
            'completed' => $status === self::LEGAL_COMPLETED,
            'pending'   => $status === self::LEGAL_PENDING,
        ];
    }

    /**
     * Latest Admin/Manager approval condition for a contract.
     */
    public static function approvalCondition(int $contractId): array
    {
        $row = db_query(
            "SELECT ap.*, COALESCE(s.FullName, a.Email) AS ApproverName
             FROM Approval ap
             JOIN Account a ON a.AccountID = ap.ApproverAccountID
             LEFT JOIN Staff s ON s.AccountID = ap.ApproverAccountID
             WHERE ap.ContractID = ?
             ORDER BY ap.SubmittedAt DESC, ap.ApprovalID DESC LIMIT 1",
            [$contractId]
        )->fetch();

        $status = self::ADMIN_PENDING;
        if ($row) {
            $status = match ((string)$row['ApprovalStatus']) {
                'Approved' => self::ADMIN_APPROVED,
                'Rejected' => self::ADMIN_REJECTED,
                default    => self::ADMIN_PENDING,
            };
        }

        return [
            'status'    => $status,
            'row'       => $row ?: null,
            'approved'  => $status === self::ADMIN_APPROVED,
            'pending'   => $status === self::ADMIN_PENDING,
        ];
    }

    public static function conditions(int $contractId): array
    {
        $legal = self::legalCondition($contractId);
        $admin = self::approvalCondition($contractId);

        return [
            'legal'          => $legal,
            'admin'          => $admin,
            'both_satisfied' => $legal['completed'] && $admin['approved'],
        ];
    }

    /**
     * True once the linked contract is an official contract
     * (already converted, or converted earlier in this workflow).
     */
    public static function isConvertedContract(array $contract): bool
    {
        return in_array((string)($contract['Status'] ?? ''), ['Approved', 'Active', 'Closed', 'Signed'], true);
    }

    /**
     * Complete (or reject) the legal review step.
     *
     * @return array{contract_id:int, converted:bool, awaiting:?string,
     *               contract_code:?string, request_id:?int, rejected:bool}
     */
    public static function completeLegalReview(int $reviewId, array $user, string $reviewStatus, string $comments): array
    {
        $allowed = ['Approved', 'Rejected', 'RevisionRequired'];
        if (!$reviewId || !in_array($reviewStatus, $allowed, true)) {
            throw new ContractRequestApprovalException(__('Invalid review action.'));
        }
        $comments = trim($comments);
        if ($reviewStatus !== 'Approved' && $comments === '') {
            throw new ContractRequestApprovalException(__('Comments are required when rejecting or requesting revision.'));
        }

        $db = get_db();
        $db->beginTransaction();
        try {
            $review = db_query(
                "SELECT r.*, c.Status AS ContractStatus, c.ContractCode, c.ContractTitle, c.OwnerStaffID
                 FROM Review r
                 JOIN Contract c ON c.ContractID = r.ContractID
                 WHERE r.ReviewID = ? AND r.ReviewStatus = 'Pending'
                 FOR UPDATE",
                [$reviewId]
            )->fetch();

            if (!$review) {
                throw new ContractRequestApprovalException(__('Review not found or already processed.'));
            }
            if (($user['role'] ?? '') !== 'admin'
                && (int)$review['ReviewerAccountID'] !== (int)$user['account_id']) {
                throw new ContractRequestApprovalException(__('You are not the assigned reviewer.'));
            }
            if ($review['ContractStatus'] !== 'PendingReview') {
                throw new ContractRequestApprovalException(__('This contract is not awaiting legal review.'));
            }

            $contractId = (int)$review['ContractID'];
            $oldStatus  = (string)$review['ContractStatus'];

            db_query(
                "UPDATE Review SET ReviewStatus = ?, Comments = ?, ReviewedAt = NOW() WHERE ReviewID = ?",
                [$reviewStatus, $comments !== '' ? $comments : null, $reviewId]
            );

            $outcome = [
                'contract_id'   => $contractId,
                'contract_code' => $review['ContractCode'],
                'converted'     => false,
                'rejected'      => false,
                'awaiting'      => null,
                'request_id'    => null,
            ];

            if ($reviewStatus === 'Approved') {
                $admin = self::approvalCondition($contractId);
                if ($admin['approved']) {
                    $conv = self::finalizeIfReady($contractId, (int)$user['account_id']);
                    $outcome = array_merge($outcome, $conv ?? []);
                } else {
                    db_query(
                        "UPDATE Contract SET Status = 'PendingApproval', UpdatedAt = NOW()
                         WHERE ContractID = ? AND Status = 'PendingReview'",
                        [$contractId]
                    );
                    record_status_change(
                        $contractId, (int)$user['account_id'], $oldStatus, 'PendingApproval',
                        'Legal review approved' . ($comments !== '' ? ': ' . $comments : '')
                    );

                    $approverId = self::ensurePendingApproval($contractId, (int)$review['RequestID'] ?: null);
                    self::notify(
                        array_filter([$approverId]),
                        $contractId,
                        self::requestIdForContract($contractId),
                        __('Contract ready for final approval'),
                        __('Contract :code has passed legal review and is awaiting Admin approval.', ['code' => $review['ContractCode']]),
                        'Info'
                    );
                    $outcome['awaiting'] = 'admin';
                }
            } else {
                db_query(
                    "UPDATE Contract SET Status = 'RevisionRequested', UpdatedAt = NOW() WHERE ContractID = ?",
                    [$contractId]
                );
                $reason = $reviewStatus === 'RevisionRequired' ? 'Revision required' : 'Rejected';
                record_status_change(
                    $contractId, (int)$user['account_id'], $oldStatus, 'RevisionRequested',
                    "$reason: $comments"
                );
                db_query(
                    "UPDATE Approval SET ApprovalStatus = 'Rejected', Comments = ?, ApprovedAt = NOW()
                     WHERE ContractID = ? AND ApprovalStatus = 'Pending'",
                    [__('Closed: legal review was not approved.'), $contractId]
                );
                self::notifyOwner($contractId, (string)$review['OwnerStaffID'],
                    __('Contract revision required'),
                    __('Contract :code: :reason — :comments', [
                        'code' => $review['ContractCode'], 'reason' => $reason, 'comments' => $comments,
                    ]),
                    'Warning'
                );
                $outcome['rejected'] = true;
            }

            $db->commit();
            audit('REVIEW_' . strtoupper($reviewStatus), 'Contract', $contractId,
                ['reviewId' => $reviewId, 'comments' => $comments]);
            return $outcome;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            if ($e instanceof ContractRequestApprovalException) {
                throw $e;
            }
            error_log('contract request legal review error: ' . $e->getMessage());
            throw new ContractRequestApprovalException(
                __('An error occurred: :error', ['error' => $e->getMessage()]), 0, $e
            );
        }
    }

    /**
     * Record the Admin / Manager approval decision (approvals queue).
     */
    public static function decideApproval(int $approvalId, array $user, string $action, string $comments, string $sections = ''): array
    {
        if (($user['role'] ?? '') !== 'admin') {
            throw new ContractRequestApprovalException(__('Only Managers/Admins can perform approval actions.'));
        }
        self::validateApprovalDecision($action, $comments);

        $db = get_db();
        $db->beginTransaction();
        try {
            $outcome = self::applyApprovalDecision($approvalId, $user, $action, $comments, $sections);
            $db->commit();
            self::auditApprovalDecision($action, $outcome, $approvalId, $comments, $sections);
            return $outcome;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            if ($e instanceof ContractRequestApprovalException) {
                throw $e;
            }
            error_log('contract request approval error: ' . $e->getMessage());
            throw new ContractRequestApprovalException(__('An error occurred. Please try again.'));
        }
    }

    /**
     * Admin decision made directly from the contract review page.
     * Creates the pending approval row when the workflow requires one, so a
     * contract submitted for review can always be decided from its detail page.
     */
    public static function decideContractApproval(int $contractId, array $user, string $action, string $comments, string $sections = ''): array
    {
        if (($user['role'] ?? '') !== 'admin') {
            throw new ContractRequestApprovalException(__('Only Managers/Admins can perform approval actions.'));
        }
        self::validateApprovalDecision($action, $comments);

        $db = get_db();
        $db->beginTransaction();
        try {
            $contract = db_query(
                "SELECT ContractID, ContractCode, Status FROM Contract WHERE ContractID = ? FOR UPDATE",
                [$contractId]
            )->fetch();
            if (!$contract) {
                throw new ContractRequestApprovalException(__('Contract not found.'));
            }
            if (!in_array((string)$contract['Status'], ['PendingReview', 'PendingApproval'], true)) {
                throw new ContractRequestApprovalException(__('This contract is not awaiting a decision.'));
            }

            $approvalId = (int) db_query(
                "SELECT ApprovalID FROM Approval
                 WHERE ContractID = ? AND ApprovalStatus = 'Pending'
                 ORDER BY SubmittedAt DESC, ApprovalID DESC LIMIT 1",
                [$contractId]
            )->fetchColumn();

            if (!$approvalId) {
                $alreadyApproved = db_query(
                    "SELECT 1 FROM Approval WHERE ContractID = ? AND ApprovalStatus = 'Approved' LIMIT 1",
                    [$contractId]
                )->fetchColumn();

                if ($alreadyApproved) {
                    $cond = self::conditions($contractId);
                    $db->commit();
                    return [
                        'contract_id'   => $contractId,
                        'contract_code' => $contract['ContractCode'],
                        'converted'     => false,
                        'already'       => true,
                        'rejected'      => false,
                        'revision'      => false,
                        'awaiting'      => $cond['legal']['completed'] ? null : 'legal',
                        'request_id'    => self::requestIdForContract($contractId),
                    ];
                }

                db_query(
                    "INSERT INTO Approval (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, SubmittedAt)
                     VALUES (?, ?, ?, 1, 'Pending', NOW())",
                    [$contractId, self::requestIdForContract($contractId), (int)$user['account_id']]
                );
                $approvalId = (int)$db->lastInsertId();
            }

            $outcome = self::applyApprovalDecision((int)$approvalId, $user, $action, $comments, $sections);
            $db->commit();
            self::auditApprovalDecision($action, $outcome, (int)$approvalId, $comments, $sections);
            return $outcome;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            if ($e instanceof ContractRequestApprovalException) {
                throw $e;
            }
            error_log('contract approval decision error: ' . $e->getMessage());
            throw new ContractRequestApprovalException(__('An error occurred. Please try again.'));
        }
    }

    private static function validateApprovalDecision(string $action, string $comments): void
    {
        if (!in_array($action, ['Approved', 'Rejected', 'RevisionRequired'], true)) {
            throw new ContractRequestApprovalException(__('Invalid approval action.'));
        }
        if ($action !== 'Approved' && trim($comments) === '') {
            throw new ContractRequestApprovalException(
                $action === 'RevisionRequired'
                    ? __('Feedback is required when requesting modifications.')
                    : __('Comments are required when rejecting.')
            );
        }
    }

    /**
     * Apply an approval decision. The caller owns the transaction.
     */
    private static function applyApprovalDecision(int $approvalId, array $user, string $action, string $comments, string $sections): array
    {
        if (!$approvalId) {
            throw new ContractRequestApprovalException(__('Invalid approval action.'));
        }
        $comments = trim($comments);
        $sections = trim($sections);

        $ap = db_query(
            "SELECT ap.*, c.Status AS ContractStatus, c.ContractCode, c.ContractTitle, c.OwnerStaffID
             FROM Approval ap
             JOIN Contract c ON c.ContractID = ap.ContractID
             WHERE ap.ApprovalID = ? AND ap.ApprovalStatus = 'Pending'
             FOR UPDATE",
            [$approvalId]
        )->fetch();

        if (!$ap) {
            throw new ContractRequestApprovalException(__('Approval record not found or already processed.'));
        }
        if (!in_array((string)$ap['ContractStatus'], ['PendingReview', 'PendingApproval'], true)) {
            throw new ContractRequestApprovalException(__('This contract is not awaiting approval.'));
        }

        $contractId   = (int)$ap['ContractID'];
        $oldStatus    = (string)$ap['ContractStatus'];
        $isRevision   = $action === 'RevisionRequired';
        $storedStatus = $isRevision ? 'Rejected' : $action;

        $storedComments = $comments;
        if ($isRevision && $sections !== '') {
            $storedComments = __('Sections: :sections', ['sections' => $sections]) . "\n" . $comments;
        }

        db_query(
            "UPDATE Approval SET ApprovalStatus = ?, Comments = ?, ApprovedAt = NOW() WHERE ApprovalID = ?",
            [$storedStatus, $storedComments !== '' ? $storedComments : null, $approvalId]
        );

        $outcome = [
            'contract_id'   => $contractId,
            'contract_code' => $ap['ContractCode'],
            'converted'     => false,
            'rejected'      => false,
            'revision'      => $isRevision,
            'awaiting'      => null,
            'request_id'    => null,
            'approval_id'   => $approvalId,
        ];

        if ($action === 'Approved') {
            $legal = self::legalCondition($contractId);
            if ($legal['completed']) {
                $conv = self::finalizeIfReady($contractId, (int)$user['account_id']);
                $outcome = array_merge($outcome, $conv ?? []);
            } else {
                // Approval first: the contract stays under legal review until
                // the Legal condition is satisfied.
                record_status_change(
                    $contractId, (int)$user['account_id'], $oldStatus, $oldStatus,
                    'Admin/Manager approval granted; awaiting legal review'
                    . ($comments !== '' ? ': ' . $comments : '')
                );
                $reviewerId = (int)($legal['row']['ReviewerAccountID'] ?? 0);
                self::notify(
                    array_filter([$reviewerId]),
                    $contractId,
                    self::requestIdForContract($contractId),
                    __('Contract awaiting legal review'),
                    __('Contract :code has been approved by Admin/management. Legal review is still pending.', ['code' => $ap['ContractCode']]),
                    'Info'
                );
                self::notifyOwner($contractId, (string)$ap['OwnerStaffID'],
                    __('Admin/Manager approval recorded'),
                    __('Contract :code was approved by management and is awaiting legal review.', ['code' => $ap['ContractCode']]),
                    'Info'
                );
                $outcome['awaiting'] = 'legal';
            }
        } else {
            db_query(
                "UPDATE Contract SET Status = 'RevisionRequested', UpdatedAt = NOW() WHERE ContractID = ?",
                [$contractId]
            );

            $reasonLabel = $isRevision
                ? __('Revision requested by Admin/Manager')
                : __('Approval rejected');
            record_status_change(
                $contractId, (int)$user['account_id'], $oldStatus, 'RevisionRequested',
                $reasonLabel
                . ($sections !== '' ? ' — ' . __('Sections: :sections', ['sections' => $sections]) : '')
                . ': ' . $comments
            );

            db_query(
                "UPDATE Review SET ReviewStatus = ?, Comments = ?, ReviewedAt = NOW()
                 WHERE ContractID = ? AND ReviewStatus = 'Pending'",
                [
                    $isRevision ? 'RevisionRequired' : 'Rejected',
                    $isRevision
                        ? __('Closed: Admin/Manager requested modifications.')
                        : __('Closed: Admin/Manager approval was rejected.'),
                    $contractId,
                ]
            );

            self::notifyOwner($contractId, (string)$ap['OwnerStaffID'],
                $isRevision ? __('Contract modifications requested') : __('Contract revision required'),
                __('Contract :code: :feedback', [
                    'code'     => $ap['ContractCode'],
                    'feedback' => ($sections !== '' ? __('Sections: :sections', ['sections' => $sections]) . ' — ' : '') . $comments,
                ]),
                'Warning'
            );
            $outcome['rejected'] = true;
        }

        return $outcome;
    }

    private static function auditApprovalDecision(string $action, array $outcome, int $approvalId, string $comments, string $sections): void
    {
        $auditAction = $action === 'RevisionRequired'
            ? 'APPROVAL_REVISIONREQUESTED'
            : 'APPROVAL_' . strtoupper($action);
        audit($auditAction, 'Contract', (int)$outcome['contract_id'], [
            'approvalId' => $approvalId,
            'comments'   => $comments,
            'sections'   => $sections,
            'converted'  => (bool)($outcome['converted'] ?? false),
        ]);
    }

    /**
     * Finalize the linked official contract exactly once.
     * Must be called inside an open transaction holding the contract row lock.
     *
     * @return array{converted:bool, already?:bool, contract_id:int, contract_code:?string, request_id:?int}
     */
    private static function finalizeIfReady(int $contractId, int $actorAccountId): ?array
    {
        $cond = self::conditions($contractId);
        if (!$cond['both_satisfied']) {
            return null;
        }

        $contract = db_query(
            "SELECT * FROM Contract WHERE ContractID = ? FOR UPDATE",
            [$contractId]
        )->fetch();
        if (!$contract) {
            return null;
        }

        if (self::isConvertedContract($contract)) {
            return [
                'converted'     => false,
                'already'       => true,
                'contract_id'   => $contractId,
                'contract_code' => $contract['ContractCode'],
                'request_id'    => self::requestIdForContract($contractId),
            ];
        }

        // Conditional transition: only one caller can win this UPDATE.
        $upd = db_query(
            "UPDATE Contract SET Status = 'Approved', UpdatedAt = NOW()
             WHERE ContractID = ? AND Status IN ('PendingReview', 'PendingApproval')",
            [$contractId]
        );
        if ($upd->rowCount() !== 1) {
            return [
                'converted'     => false,
                'already'       => true,
                'contract_id'   => $contractId,
                'contract_code' => $contract['ContractCode'],
                'request_id'    => self::requestIdForContract($contractId),
            ];
        }

        $requestId = self::requestIdForContract($contractId);
        record_status_change(
            $contractId, $actorAccountId, (string)$contract['Status'], 'Approved',
            'Converted to Official Contract: legal review and Admin/Manager approval both satisfied'
            . ($requestId ? ' (request #' . $requestId . ')' : '')
        );

        if ($requestId) {
            db_query(
                "UPDATE ContractRequest
                 SET Status = 'Completed', RespondedBy = ?, RespondedAt = NOW(), ResponseNote = ?
                 WHERE RequestID = ? AND Status = 'InProgress'",
                [$actorAccountId, 'Dual approval completed — converted to Official Contract', $requestId]
            );
        }

        $ownerAccount = db_query(
            "SELECT a.AccountID FROM Staff s JOIN Account a ON a.AccountID = s.AccountID WHERE s.StaffID = ?",
            [$contract['OwnerStaffID']]
        )->fetchColumn();
        $requester = $requestId
            ? db_query("SELECT RequestedBy FROM ContractRequest WHERE RequestID = ?", [$requestId])->fetchColumn()
            : null;

        self::notify(
            array_filter([(int)$ownerAccount, (int)$requester]),
            $contractId,
            $requestId ? (int)$requestId : null,
            __('Official contract finalized'),
            __('Contract :code is now the Official Contract. Legal review and Admin/Manager approval are complete.', ['code' => $contract['ContractCode']]),
            'Success'
        );

        audit('CONVERT_OFFICIAL_CONTRACT', 'Contract', $contractId, [
            'contractCode' => $contract['ContractCode'],
            'requestId'    => $requestId,
        ]);

        return [
            'converted'     => true,
            'contract_id'   => $contractId,
            'contract_code' => $contract['ContractCode'],
            'request_id'    => $requestId,
        ];
    }

    /**
     * Ensure a Pending Admin/Manager approval row exists for the contract.
     * Returns the approver account id (existing or newly assigned), or 0.
     */
    private static function ensurePendingApproval(int $contractId, ?int $requestId): int
    {
        $existing = db_query(
            "SELECT ApproverAccountID FROM Approval
             WHERE ContractID = ? AND ApprovalStatus = 'Pending'
             ORDER BY SubmittedAt DESC, ApprovalID DESC LIMIT 1",
            [$contractId]
        )->fetchColumn();
        if ($existing) {
            return (int)$existing;
        }
        $approved = db_query(
            "SELECT 1 FROM Approval WHERE ContractID = ? AND ApprovalStatus = 'Approved'",
            [$contractId]
        )->fetchColumn();
        if ($approved) {
            return 0;
        }

        $approverId = (int) db_query(
            "SELECT a.AccountID FROM Account a JOIN Role r ON r.RoleID = a.RoleID
             WHERE r.RoleName = 'Manager/Admin' AND a.Status = 'Active'
             ORDER BY a.AccountID ASC LIMIT 1"
        )->fetchColumn();
        if (!$approverId) {
            return 0;
        }

        db_query(
            "INSERT INTO Approval (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, SubmittedAt)
             VALUES (?, ?, ?, 1, 'Pending', NOW())",
            [$contractId, $requestId, $approverId]
        );
        return $approverId;
    }

    private static function requestIdForContract(int $contractId): ?int
    {
        $id = db_query(
            "SELECT RequestID FROM ContractRequest
             WHERE ContractID = ? AND RequestType = 'InternalApproval' AND Status = 'InProgress'
             ORDER BY RequestID DESC LIMIT 1",
            [$contractId]
        )->fetchColumn();
        return $id ? (int)$id : null;
    }

    private static function notifyOwner(int $contractId, string $ownerStaffId, string $title, string $message, string $type): void
    {
        $accountId = (int) db_query(
            "SELECT a.AccountID FROM Staff s JOIN Account a ON a.AccountID = s.AccountID WHERE s.StaffID = ?",
            [$ownerStaffId]
        )->fetchColumn();
        self::notify(array_filter([$accountId]), $contractId, self::requestIdForContract($contractId), $title, $message, $type);
    }

    private static function notify(array $accountIds, int $contractId, ?int $requestId, string $title, string $message, string $type): void
    {
        $accountIds = array_values(array_unique(array_map('intval', $accountIds)));
        foreach ($accountIds as $accountId) {
            if ($accountId <= 0) {
                continue;
            }
            db_query(
                "INSERT INTO Notification (AccountID, ContractID, RequestID, Title, Message, NotificationType, IsRead, CreatedAt)
                 VALUES (?, ?, ?, ?, ?, ?, 0, NOW())",
                [$accountId, $contractId, $requestId, $title, $message, $type]
            );
        }
    }
}
