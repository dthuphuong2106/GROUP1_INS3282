<?php
/**
 * ContractProposalWorkflowService
 *
 * Parallel, two-party approval of a pre-contract request (ContractProposal)
 * plus automatic creation of the Official Contract and initiation of the
 * existing digital-signature workflow.
 *
 * Flow
 * ----
 *   Staff submits a request  -> Status 'PendingReview', both decisions 'Pending'.
 *   Admin and External decide independently (no ordered gate):
 *       Approved           -> that party's decision = Approved
 *       Rejected/Revision  -> Status 'RevisionRequired' (returned to Staff)
 *   Both Approved         -> Status 'FullyApproved' -> exactly one Official
 *                            Contract is created -> structured content is
 *                            finalized -> signing round is initiated.
 *   Staff resubmits       -> RequestVersion + 1, both decisions reset to
 *                            'Pending', Status 'PendingReview'. Decisions made
 *                            on an older version are refused.
 *
 * Every decision/resubmission/creation is appended to ContractProposalEvent.
 * Decisions are guarded by a row lock (SELECT ... FOR UPDATE), an expected
 * RequestVersion and a conditional UPDATE so duplicate or stale submissions
 * cannot win a race.
 */

require_once dirname(__DIR__) . '/Models/SignatureModel.php';
require_once dirname(__DIR__) . '/Services/ContractContentService.php';
require_once dirname(__DIR__) . '/Services/SignatureService.php';

class ContractProposalWorkflowException extends RuntimeException
{
}

class ContractProposalWorkflowService
{
    public const PARTY_ADMIN   = 'admin';
    public const PARTY_PARTNER = 'partner';

    public const DECISION_PENDING  = 'Pending';
    public const DECISION_APPROVED = 'Approved';
    public const DECISION_REJECTED = 'Rejected';
    public const DECISION_REVISION = 'RevisionRequired';

    private const DECISIONS = [
        self::DECISION_APPROVED,
        self::DECISION_REJECTED,
        self::DECISION_REVISION,
    ];

    // -------------------------------------------------------------
    // Reads
    // -------------------------------------------------------------

    public static function get(int $proposalId, bool $forUpdate = false): ?array
    {
        $row = db_query(
            "SELECT * FROM ContractProposal WHERE ProposalID = ?" . ($forUpdate ? ' FOR UPDATE' : ''),
            [$proposalId]
        )->fetch();
        return $row ?: null;
    }

    /** True when the account belongs to an Active contact of the counterparty. */
    public static function isPartnerContact(int $accountId, int $counterpartyId): bool
    {
        return (bool) db_query(
            "SELECT 1 FROM Contact c
             JOIN Account a ON a.AccountID = c.AccountID
             WHERE c.AccountID = ? AND c.CounterpartyID = ? AND a.Status = 'Active'
             LIMIT 1",
            [$accountId, $counterpartyId]
        )->fetchColumn();
    }

    /** @return int[] */
    public static function activeAdminIds(): array
    {
        return SignatureModel::getActiveAdminAccounts();
    }

    /** @return int[] */
    public static function activePartnerIds(int $counterpartyId): array
    {
        return array_map(
            static fn(array $c): int => (int)$c['AccountID'],
            SignatureModel::getActiveContactAccounts($counterpartyId)
        );
    }

    public static function proposerAccountId(string $staffId): ?int
    {
        $id = db_query("SELECT AccountID FROM Staff WHERE StaffID = ?", [$staffId])->fetchColumn();
        return $id ? (int)$id : null;
    }

    // -------------------------------------------------------------
    // Notifications / history
    // -------------------------------------------------------------

    /** @param int[] $accountIds */
    public static function notify(array $accountIds, ?int $contractId, string $title, string $message, string $type = 'Info'): void
    {
        foreach (array_unique(array_map('intval', $accountIds)) as $accountId) {
            if ($accountId <= 0) {
                continue;
            }
            db_query(
                "INSERT INTO Notification
                    (AccountID, ContractID, Title, Message, NotificationType, IsRead, CreatedAt)
                 VALUES (?, ?, ?, ?, ?, 0, NOW())",
                [$accountId, $contractId, $title, $message, $type]
            );
        }
    }

    public static function event(
        int $proposalId, int $version, string $eventType,
        ?string $party, ?int $actorAccountId, ?string $note, ?array $details = null
    ): void {
        db_query(
            "INSERT INTO ContractProposalEvent
                (ProposalID, RequestVersion, EventType, Party, ActorAccountID, Note, Details, CreatedAt)
             VALUES (?, ?, ?, ?, ?, ?, ?, NOW())",
            [
                $proposalId, $version, $eventType, $party, $actorAccountId, $note,
                $details !== null ? json_encode($details, JSON_UNESCAPED_UNICODE) : null,
            ]
        );
    }

    /** Submission notifications + history for a newly created request. */
    public static function onSubmitted(
        int $proposalId, int $version, int $actorAccountId,
        int $counterpartyId, string $code, string $title
    ): void {
        self::event($proposalId, $version, 'Submitted', null, $actorAccountId,
            'Request submitted for independent Admin and External review.', ['code' => $code]);

        $recipients = array_merge(
            self::activeAdminIds(),
            self::activePartnerIds($counterpartyId)
        );
        $recipients = array_diff($recipients, [$actorAccountId]);

        self::notify(
            $recipients, null,
            'New contract request for review: ' . $code,
            'Vinamilk submitted the contract request "' . $title . '". Admin and external reviews run '
            . 'independently — you can review and decide now; no party has to wait for the other.',
            'Info'
        );
    }

    // -------------------------------------------------------------
    // Decisions
    // -------------------------------------------------------------

    /**
     * Record one party's decision. Admin and External decisions are
     * independent; the request leaves 'PendingReview' only when a decision
     * returns it for revision or when both parties approve.
     *
     * @return array{status:string, reviewed_by:string, contract?:array}
     */
    public static function recordDecision(
        int $proposalId, string $party, array $user,
        string $decision, ?string $note, int $expectedVersion
    ): array {
        if (!in_array($party, [self::PARTY_ADMIN, self::PARTY_PARTNER], true)) {
            throw new ContractProposalWorkflowException('Unknown reviewer side.');
        }
        if (!in_array($decision, self::DECISIONS, true)) {
            throw new ContractProposalWorkflowException('Invalid decision.');
        }
        $note = trim((string)$note);
        if ($decision !== self::DECISION_APPROVED && $note === '') {
            throw new ContractProposalWorkflowException(
                'A comment is required when rejecting or requesting revision.');
        }

        $accountId = (int)($user['account_id'] ?? 0);
        $db = get_db();
        $db->beginTransaction();
        try {
            $p = self::get($proposalId, true);
            if (!$p) {
                throw new ContractProposalWorkflowException('Contract request not found.');
            }

            if ($party === self::PARTY_ADMIN) {
                if (($user['role'] ?? '') !== 'admin') {
                    throw new ContractProposalWorkflowException('Only a Manager/Admin can submit the Admin decision.');
                }
            } else {
                if (($user['role'] ?? '') !== 'external') {
                    throw new ContractProposalWorkflowException('Only the counterparty user can submit the External decision.');
                }
                if (!self::isPartnerContact($accountId, (int)$p['CounterpartyID'])) {
                    throw new ContractProposalWorkflowException('You are not authorized to review this request.');
                }
            }

            if ($p['Status'] !== 'PendingReview') {
                throw new ContractProposalWorkflowException(
                    'This request is no longer awaiting review (status: ' . $p['Status'] . ').');
            }
            if ($expectedVersion <= 0 || (int)$p['RequestVersion'] !== $expectedVersion) {
                throw new ContractProposalWorkflowException(
                    'This request was updated after you loaded it (current version: v'
                    . (int)$p['RequestVersion'] . '). Reload and review the latest version.');
            }

            $decisionCol = $party === self::PARTY_ADMIN ? 'AdminDecision' : 'PartnerDecision';
            if (($p[$decisionCol] ?? self::DECISION_PENDING) !== self::DECISION_PENDING) {
                throw new ContractProposalWorkflowException('Your decision has already been recorded for this version.');
            }

            $version = (int)$p['RequestVersion'];
            $code    = (string)$p['ProposalCode'];
            $title   = (string)$p['ProposalTitle'];
            $proposerId = self::proposerAccountId((string)$p['ProposedByStaffID']);

            if ($decision !== self::DECISION_APPROVED) {
                [$setSql, $params] = self::partyDecisionSql(
                    $party, $decision, $accountId, $note, 'RevisionRequired'
                );
                self::execConditionalDecision($setSql, $params, $proposalId, $party, $version);
                db_query(
                    "UPDATE ContractProposal
                     SET RevisionRequestedBy = ?, RevisionNote = ?, UpdatedAt = NOW()
                     WHERE ProposalID = ?",
                    [$party, $note, $proposalId]
                );

                $eventType = $party === self::PARTY_ADMIN
                    ? ($decision === self::DECISION_REJECTED ? 'AdminRejected' : 'AdminRevisionRequested')
                    : ($decision === self::DECISION_REJECTED ? 'PartnerRejected' : 'PartnerRevisionRequested');
                self::event($proposalId, $version, $eventType, $party, $accountId, $note);

                $who = $party === self::PARTY_ADMIN ? 'Vinamilk Admin' : 'the counterparty';
                if ($proposerId) {
                    self::notify(
                        [$proposerId], null,
                        'Request returned for revision: ' . $code,
                        $who . ' returned the request "' . $title . '" for revision. Comment: ' . $note
                        . ' Edit the request and resubmit; both decisions will reset to Pending.',
                        'Warning'
                    );
                }
                $others = $party === self::PARTY_ADMIN
                    ? self::activePartnerIds((int)$p['CounterpartyID'])
                    : self::activeAdminIds();
                self::notify(
                    array_diff($others, [$accountId]), null,
                    'Request returned for revision: ' . $code,
                    $who . ' returned the request "' . $title . '" for revision. Comment: ' . $note,
                    'Info'
                );

                if (function_exists('audit')) {
                    audit('PROPOSAL_DECISION', 'ContractProposal', $proposalId,
                        ['party' => $party, 'decision' => $decision, 'version' => $version]);
                }

                $db->commit();
                return ['status' => 'RevisionRequired', 'reviewed_by' => $party];
            }

            // Approved -------------------------------------------------
            [$setSql, $params] = self::partyDecisionSql(
                $party, self::DECISION_APPROVED, $accountId, $note ?: null, 'PendingReview'
            );
            self::execConditionalDecision($setSql, $params, $proposalId, $party, $version);

            $p2 = self::get($proposalId);
            $both = ($p2['AdminDecision'] ?? '') === self::DECISION_APPROVED
                 && ($p2['PartnerDecision'] ?? '') === self::DECISION_APPROVED;

            if ($both) {
                db_query(
                    "UPDATE ContractProposal SET Status = 'FullyApproved', UpdatedAt = NOW()
                     WHERE ProposalID = ? AND Status = 'PendingReview'",
                    [$proposalId]
                );
            }

            self::event(
                $proposalId, $version,
                $party === self::PARTY_ADMIN ? 'AdminApproved' : 'PartnerApproved',
                $party, $accountId, $note ?: null, ['both_approved' => $both]
            );

            if (!$both) {
                // Tell the other side this party approved; nothing is blocked.
                $others = $party === self::PARTY_ADMIN
                    ? self::activePartnerIds((int)$p['CounterpartyID'])
                    : self::activeAdminIds();
                $who = $party === self::PARTY_ADMIN ? 'Vinamilk Admin' : 'the counterparty';
                self::notify(
                    array_diff($others, [$accountId]), null,
                    'Request approved by ' . ($party === self::PARTY_ADMIN ? 'Admin' : 'counterparty') . ': ' . $code,
                    $who . ' approved the request "' . $title . '". Your independent review is still open.',
                    'Info'
                );
            }

            if (function_exists('audit')) {
                audit('PROPOSAL_DECISION', 'ContractProposal', $proposalId,
                    ['party' => $party, 'decision' => 'Approved', 'version' => $version, 'both' => $both]);
            }

            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }

        if ($both) {
            $result = self::createOfficialContract($proposalId, $user);
            return ['status' => 'FullyApproved', 'reviewed_by' => $party, 'contract' => $result];
        }
        return ['status' => 'PendingReview', 'reviewed_by' => $party];
    }

    /**
     * Build the conditional UPDATE for one party's decision. The WHERE clause
     * includes Status, the party's own Pending flag and RequestVersion so a
     * stale or duplicated submission changes exactly zero rows.
     */
    private static function partyDecisionSql(
        string $party, string $decision, int $accountId, ?string $note, string $newStatus
    ): array {
        if ($party === self::PARTY_ADMIN) {
            return [
                "UPDATE ContractProposal
                    SET AdminDecision = ?, AdminReviewedBy = ?, AdminReviewedAt = NOW(),
                        AdminReviewNote = ?, Status = ?, UpdatedAt = NOW()
                  WHERE ProposalID = ? AND Status = 'PendingReview'
                    AND AdminDecision = 'Pending' AND RequestVersion = ?",
                [$decision, $accountId, $note, $newStatus],
            ];
        }
        return [
            "UPDATE ContractProposal
                SET PartnerDecision = ?, PartnerReviewedBy = ?, PartnerReviewedAt = NOW(),
                    PartnerReviewNote = ?, Status = ?, UpdatedAt = NOW()
              WHERE ProposalID = ? AND Status = 'PendingReview'
                AND PartnerDecision = 'Pending' AND RequestVersion = ?",
            [$decision, $accountId, $note, $newStatus],
        ];
    }

    private static function execConditionalDecision(
        string $setSql, array $params, int $proposalId, string $party, int $version
    ): void {
        $params[] = $proposalId;
        $params[] = $version;
        $n = db_query($setSql, $params)->rowCount();
        if ($n !== 1) {
            throw new ContractProposalWorkflowException(
                'Your decision could not be recorded — the request changed or was already decided. Reload and try again.');
        }
    }

    // -------------------------------------------------------------
    // Resubmission / withdraw
    // -------------------------------------------------------------

    /**
     * Staff corrects and resubmits a request returned for revision.
     * Both decisions reset to Pending and RequestVersion is incremented.
     */
    public static function resubmit(int $proposalId, array $user, array $data, int $expectedVersion, array $files = []): array
    {
        if (($user['role'] ?? '') !== 'staff') {
            throw new ContractProposalWorkflowException('Only the requesting staff member can resubmit this request.');
        }
        self::validateRequestData($data);

        $accountId = (int)($user['account_id'] ?? 0);
        $db = get_db();
        $db->beginTransaction();
        try {
            $p = self::get($proposalId, true);
            if (!$p) {
                throw new ContractProposalWorkflowException('Contract request not found.');
            }
            if ((string)$p['ProposedByStaffID'] !== (string)($user['staff_id'] ?? '')) {
                throw new ContractProposalWorkflowException('Only the staff member who submitted this request can edit and resubmit it.');
            }
            if ($p['Status'] !== 'RevisionRequired') {
                throw new ContractProposalWorkflowException('Only a request returned for revision can be resubmitted.');
            }
            if (!empty($p['ContractID'])) {
                throw new ContractProposalWorkflowException('This request already has an official contract.');
            }
            if ($expectedVersion <= 0 || (int)$p['RequestVersion'] !== $expectedVersion) {
                throw new ContractProposalWorkflowException('This request was updated after you loaded it. Reload and try again.');
            }

            $newVersion = $expectedVersion + 1;
            $n = db_query(
                "UPDATE ContractProposal
                    SET ProposalTitle = ?, ContractTypeID = ?, DepartmentID = ?, CounterpartyID = ?,
                        Summary = ?, EstimatedValue = ?, Currency = ?,
                        ProposedStartDate = ?, ProposedEndDate = ?,
                        Status = 'PendingReview',
                        PartnerDecision = 'Pending', AdminDecision = 'Pending',
                        PartnerReviewNote = NULL, PartnerReviewedBy = NULL, PartnerReviewedAt = NULL,
                        AdminReviewNote = NULL, AdminReviewedBy = NULL, AdminReviewedAt = NULL,
                        RevisionRequestedBy = NULL, RevisionNote = NULL,
                        ResubmittedAt = NOW(), ResubmittedBy = ?,
                        RequestVersion = RequestVersion + 1, UpdatedAt = NOW()
                  WHERE ProposalID = ? AND Status = 'RevisionRequired' AND RequestVersion = ?",
                [
                    $data['ProposalTitle'], $data['ContractTypeID'], $data['DepartmentID'],
                    $data['CounterpartyID'], $data['Summary'], $data['EstimatedValue'],
                    $data['Currency'], $data['ProposedStartDate'], $data['ProposedEndDate'],
                    $accountId, $proposalId, $expectedVersion,
                ]
            )->rowCount();
            if ($n !== 1) {
                throw new ContractProposalWorkflowException('The request changed before it could be resubmitted. Reload and try again.');
            }

            self::event(
                $proposalId, $newVersion, 'Resubmitted', null, $accountId,
                'Request corrected and resubmitted as version v' . $newVersion . '. Both decisions reset to Pending.',
                ['previous_version' => $expectedVersion]
            );

            $recipients = array_merge(
                self::activeAdminIds(),
                self::activePartnerIds((int)$data['CounterpartyID'])
            );
            self::notify(
                array_diff($recipients, [$accountId]), null,
                'Request resubmitted for review: ' . (string)$p['ProposalCode'],
                'Vinamilk resubmitted the request "' . $data['ProposalTitle'] . '" (version v'
                . $newVersion . '). Both review decisions were reset; please review the updated version.',
                'Info'
            );

            if (function_exists('audit')) {
                audit('PROPOSAL_RESUBMITTED', 'ContractProposal', $proposalId,
                    ['version' => $newVersion, 'previous' => $expectedVersion]);
            }

            StaffAttachment::save($files, $proposalId, $newVersion);
            $db->commit();
            return ['version' => $newVersion, 'status' => 'PendingReview'];
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    public static function withdraw(int $proposalId, array $user): void
    {
        $accountId = (int)($user['account_id'] ?? 0);
        $db = get_db();
        $db->beginTransaction();
        try {
            $p = self::get($proposalId, true);
            if (!$p) {
                throw new ContractProposalWorkflowException('Contract request not found.');
            }
            if (($user['role'] ?? '') !== 'admin') {
                if (($user['role'] ?? '') !== 'staff'
                    || (string)$p['ProposedByStaffID'] !== (string)($user['staff_id'] ?? '')) {
                    throw new ContractProposalWorkflowException('You are not authorized to withdraw this request.');
                }
            }
            if ($p['Status'] !== 'PendingReview' || !empty($p['ContractID'])) {
                throw new ContractProposalWorkflowException('This request can no longer be withdrawn.');
            }

            $n = db_query(
                "UPDATE ContractProposal SET Status = 'Withdrawn', UpdatedAt = NOW()
                  WHERE ProposalID = ? AND Status = 'PendingReview' AND RequestVersion = ?",
                [$proposalId, (int)$p['RequestVersion']]
            )->rowCount();
            if ($n !== 1) {
                throw new ContractProposalWorkflowException('The request changed before it could be withdrawn. Reload and try again.');
            }

            self::event($proposalId, (int)$p['RequestVersion'], 'Withdrawn', null, $accountId,
                'Request withdrawn.', null);

            $recipients = array_merge(
                self::activeAdminIds(),
                self::activePartnerIds((int)$p['CounterpartyID'])
            );
            self::notify(
                array_diff($recipients, [$accountId]), null,
                'Request withdrawn: ' . (string)$p['ProposalCode'],
                'The contract request "' . (string)$p['ProposalTitle'] . '" was withdrawn by Vinamilk.',
                'Info'
            );

            if (function_exists('audit')) {
                audit('PROPOSAL_WITHDRAWN', 'ContractProposal', $proposalId, []);
            }

            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    /** Shared server-side validation for create/resubmit. */
    public static function validateRequestData(array &$data): void
    {
        $data['ProposalTitle'] = trim((string)($data['ProposalTitle'] ?? ''));
        $data['Summary']       = trim((string)($data['Summary'] ?? ''));
        $data['Currency']      = trim((string)($data['Currency'] ?? 'VND'));
        $data['ContractTypeID'] = (int)($data['ContractTypeID'] ?? 0);
        $data['DepartmentID']   = (int)($data['DepartmentID'] ?? 0);
        $data['CounterpartyID'] = (int)($data['CounterpartyID'] ?? 0);
        $data['ProposedStartDate'] = trim((string)($data['ProposedStartDate'] ?? '')) ?: null;
        $data['ProposedEndDate']   = trim((string)($data['ProposedEndDate'] ?? '')) ?: null;

        $errors = [];
        if ($data['ProposalTitle'] === '')  $errors[] = 'Proposal title is required.';
        if (!$data['ContractTypeID'])       $errors[] = 'Please select a contract type.';
        if (!$data['DepartmentID'])         $errors[] = 'Please select a department.';
        if (!$data['CounterpartyID'])       $errors[] = 'Please select a counterparty.';
        if ($data['Summary'] === '')        $errors[] = 'Business purpose is required.';
        if (!in_array($data['Currency'], ['VND', 'USD'], true)) $errors[] = 'Invalid currency.';

        $value = null;
        $raw = trim((string)($data['EstimatedValue'] ?? ''));
        if ($raw !== '') {
            if (!is_numeric($raw) || (float)$raw < 0) {
                $errors[] = 'Estimated value must be a non-negative number.';
            } else {
                $value = (float)$raw;
            }
        }
        $data['EstimatedValue'] = $value;

        if ($data['ProposedStartDate'] && $data['ProposedEndDate']
            && strtotime($data['ProposedEndDate']) < strtotime($data['ProposedStartDate'])) {
            $errors[] = 'End date must be on or after start date.';
        }
        if ($data['CounterpartyID'] && !db_query(
                "SELECT 1 FROM Counterparty WHERE CounterpartyID = ? AND ApprovalStatus = 'Active'",
                [$data['CounterpartyID']])->fetchColumn()) {
            $errors[] = 'Selected counterparty is not active.';
        }

        if ($errors) {
            throw new ContractProposalWorkflowException(implode(' ', $errors));
        }
    }

    // -------------------------------------------------------------
    // Official contract creation (exactly once) + signature initiation
    // -------------------------------------------------------------

    /**
     * Create the Official Contract from a fully approved request exactly once,
     * finalize its structured content and initiate the signature workflow.
     *
     * Safe to call repeatedly: the proposal row is locked, an existing
     * ContractID short-circuits, and the conditional status update prevents a
     * second contract even under simultaneous approvals.
     *
     * @return array{signed:bool, contract_id:int, contract_code:string,
     *               created:bool, signature:array}
     */
    public static function createOfficialContract(int $proposalId, array $user, array $files = []): array
    {
        $db = get_db();
        $created     = false;
        $contractId  = 0;
        $contractCode = '';
        $proposal    = null;

        $db->beginTransaction();
        try {
            $p = self::get($proposalId, true);
            if (!$p) {
                throw new ContractProposalWorkflowException('Contract request not found.');
            }
            $proposal = $p;

            if (!empty($p['ContractID'])) {
                $contractId = (int)$p['ContractID'];
                $contractCode = (string)db_query(
                    "SELECT ContractCode FROM Contract WHERE ContractID = ?", [$contractId]
                )->fetchColumn();
                $db->commit();
            } else {
                if (($p['AdminDecision'] ?? '') !== self::DECISION_APPROVED
                    || ($p['PartnerDecision'] ?? '') !== self::DECISION_APPROVED) {
                    throw new ContractProposalWorkflowException(
                        'The official contract can only be created after BOTH parties approved.');
                }
                if (!in_array($p['Status'], ['FullyApproved', 'ContractCreated'], true)) {
                    throw new ContractProposalWorkflowException('This request is not fully approved.');
                }

                $status = (string)db_query(
                    "SELECT Status FROM ContractProposal WHERE ProposalID = ? FOR UPDATE", [$proposalId]
                )->fetchColumn();
                if ($status === 'ContractCreated') {
                    $existing = (int)db_query(
                        "SELECT ContractID FROM ContractProposal WHERE ProposalID = ?", [$proposalId]
                    )->fetchColumn();
                    if ($existing > 0) {
                        $contractId = $existing;
                        $db->commit();
                    }
                }

                if ($contractId === 0) {
                    $start = $p['ProposedStartDate'] ?: date('Y-m-d');
                    $end   = $p['ProposedEndDate']   ?: date('Y-m-d', strtotime('+1 year'));

                    $attempts = 0;
                    while (true) {
                        $attempts++;
                        $code = generate_contract_code();
                        try {
                            db_query(
                                "INSERT INTO Contract
                                    (ContractCode, ContractTitle, ContractTypeID, DepartmentID,
                                     CounterpartyID, OwnerStaffID, Summary, ContractValue, Currency,
                                     StartDate, EndDate, AutoRenewalAlert, Status)
                                 VALUES (?,?,?,?,?,?,?,?,?,?,?,0,'Approved')",
                                [
                                    $code, $p['ProposalTitle'], (int)$p['ContractTypeID'],
                                    (int)$p['DepartmentID'], (int)$p['CounterpartyID'],
                                    $p['ProposedByStaffID'], $p['Summary'],
                                    $p['EstimatedValue'], $p['Currency'], $start, $end,
                                ]
                            );
                            $contractId   = (int)$db->lastInsertId();
                            $contractCode = $code;
                            break;
                        } catch (PDOException $e) {
                            if ((string)$e->getCode() === '23000' && $attempts < 5) {
                                continue;
                            }
                            throw $e;
                        }
                    }

                    $actorId = (int)($user['account_id'] ?? 0) ?: null;
                    if (function_exists('record_status_change')) {
                        record_status_change(
                            $contractId, $actorId, null, 'Approved',
                            'Official contract auto-created from fully approved request '
                            . $p['ProposalCode'] . ' (v' . (int)$p['RequestVersion'] . ')'
                        );
                    }

                    $n = db_query(
                        "UPDATE ContractProposal
                            SET ContractID = ?, Status = 'ContractCreated',
                                ContractCreatedAt = NOW(), ContractCreationNote = NULL, UpdatedAt = NOW()
                          WHERE ProposalID = ? AND ContractID IS NULL
                            AND Status IN ('FullyApproved','ContractCreated')",
                        [$contractId, $proposalId]
                    )->rowCount();
                    if ($n !== 1) {
                        throw new ContractProposalWorkflowException(
                            'The official contract could not be linked exactly once. No contract was created.');
                    }

                    self::event(
                        $proposalId, (int)$p['RequestVersion'], 'OfficialContractCreated',
                        null, $actorId, 'Official contract ' . $contractCode . ' created automatically.',
                        ['contractId' => $contractId, 'contractCode' => $contractCode]
                    );

                    if (function_exists('audit')) {
                        audit('PROPOSAL_FULLY_APPROVED', 'ContractProposal', $proposalId, [
                            'contractId' => $contractId, 'contractCode' => $contractCode,
                            'version' => (int)$p['RequestVersion'],
                        ]);
                    }

                    StaffAttachment::carry($proposalId, (int)$p['RequestVersion'], $contractId);
                    StaffAttachment::save($files, null, null, $contractId);
                    $created = true;
                    $db->commit();
                }
            }
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            if ($proposal !== null) {
                self::recordCreationFailure($proposalId, $e->getMessage());
            }
            throw $e;
        }

        // Post-commit: finalize the document and initiate signing. Failures
        // here never mark the contract Signed and never delete the contract.
        $signature = self::initiateSigningForContract($proposalId, (int)$proposal['RequestVersion'], $contractId, $user, $created);

        return [
            'created'       => $created,
            'contract_id'   => $contractId,
            'contract_code' => $contractCode,
            'signed'        => ($signature['state'] ?? '') === 'Signed',
            'signature'     => $signature,
        ];
    }

    private static function recordCreationFailure(int $proposalId, string $reason): void
    {
        try {
            db_query(
                "UPDATE ContractProposal SET ContractCreationNote = ?, UpdatedAt = NOW() WHERE ProposalID = ?",
                ['Official contract creation failed: ' . $reason, $proposalId]
            );
            self::event($proposalId, 0, 'ContractCreationFailed', null, null, $reason);
        } catch (Throwable) {
            // Non-fatal: the caller still receives the original exception.
        }
    }

    /**
     * Generate + finalize the structured contract content and start the
     * signature round. Never signs unless the existing SignatureService can
     * verify two valid authorizations for the finalized version.
     */
    private static function initiateSigningForContract(
        int $proposalId, int $version, int $contractId, array $user, bool $created
    ): array {
        if ($contractId <= 0) {
            return ['state' => 'Pending', 'label' => 'Signature pending', 'detail' => 'No official contract.'];
        }

        $actorId = (int)($user['account_id'] ?? 0) ?: null;
        try {
            $content = db_table_exists('ContractContent')
                ? ContractContentService::getLatest($contractId)
                : null;

            if (!$content || $content['Status'] !== 'Finalized') {
                ContractContentService::generate($contractId, $user);
                $final = ContractContentService::finalize($contractId, $user);
                self::event(
                    $proposalId, $version, 'OfficialContractFinalized', null, $actorId,
                    'Official contract document finalized (version v' . (int)($final['VersionNumber'] ?? 0) . ').',
                    ['contractId' => $contractId, 'versionId' => (int)($final['VersionID'] ?? 0)]
                );
            }

            $result = SignatureService::startAutomaticSigning($contractId, $user);

            if (!empty($result['signed'])) {
                $signature = [
                    'state' => 'Signed', 'label' => 'Signed',
                    'detail' => 'Both parties had valid authorizations; the contract was signed automatically.',
                ];
            } elseif (!empty($result['blocked'])) {
                $signature = [
                    'state' => 'ConfigurationRequired', 'label' => 'Signature configuration required',
                    'detail' => (string)($result['reason'] ?? 'Signing is blocked.'),
                ];
            } else {
                $signature = [
                    'state' => 'InProgress', 'label' => 'Signature pending',
                    'detail' => (string)($result['reason'] ?? 'Awaiting signing authorizations from both parties.'),
                ];
            }

            self::event(
                $proposalId, $version, 'SignatureInitiated', null, $actorId,
                $signature['detail'], ['contractId' => $contractId, 'state' => $signature['state']]
            );

            if ($created) {
                self::notifyAfterCreation($proposalId, $contractId, $signature);
            }
        } catch (Throwable $e) {
            error_log('Official contract signature initiation failed (proposal ' . $proposalId . '): ' . $e->getMessage());
            $signature = [
                'state' => 'Pending', 'label' => 'Signature pending — setup required',
                'detail' => $e->getMessage(),
            ];
            try {
                db_query(
                    "UPDATE ContractProposal SET ContractCreationNote = ?, UpdatedAt = NOW() WHERE ProposalID = ?",
                    ['Official contract created. Signature initiation pending: ' . $e->getMessage(), $proposalId]
                );
                self::event($proposalId, $version, 'SignatureInitFailed', null, $actorId, $e->getMessage());
            } catch (Throwable) {}
        }

        $signature['contract_id'] = $contractId;
        $signature['url'] = BASE_URL . '/pages/contract_detail.php?id=' . $contractId . '#signature';
        return $signature;
    }

    private static function notifyAfterCreation(int $proposalId, int $contractId, array $signature): void
    {
        $p = self::get($proposalId);
        if (!$p) {
            return;
        }
        $recipients = [];
        $proposer = self::proposerAccountId((string)$p['ProposedByStaffID']);
        if ($proposer) {
            $recipients[] = $proposer;
        }
        $recipients = array_merge(
            $recipients,
            self::activeAdminIds(),
            self::activePartnerIds((int)$p['CounterpartyID'])
        );

        $sigLine = match ($signature['state'] ?? '') {
            'Signed'                => 'The contract was signed automatically.',
            'ConfigurationRequired' => 'Signing requires configuration before it can complete.',
            default                 => 'The signing workflow has been initiated; both parties must review and authorize the same version.',
        };

        self::notify(
            $recipients, $contractId,
            'Request fully approved — contract created: ' . (string)$p['ProposalCode'],
            'Both parties approved the request "' . (string)$p['ProposalTitle'] . '". The official contract '
            . (string)db_query("SELECT ContractCode FROM Contract WHERE ContractID = ?", [$contractId])->fetchColumn()
            . ' was created automatically and needs no further approval. ' . $sigLine,
            'Success'
        );
    }

    // -------------------------------------------------------------
    // UI helper: signature progress for a contract
    // -------------------------------------------------------------

    /** @var array<int,array> */
    private static array $sigCache = [];

    public static function signatureState(?int $contractId): array
    {
        if (!$contractId) {
            return ['state' => 'None', 'label' => 'No official contract yet',
                    'class' => 'badge-draft', 'url' => null, 'detail' => ''];
        }
        if (isset(self::$sigCache[$contractId])) {
            return self::$sigCache[$contractId];
        }

        $url = BASE_URL . '/pages/contract_detail.php?id=' . $contractId . '#signature';
        $providerBlocked = SIGNATURE_PROVIDER_CONFIGURED && !class_exists('SignatureProvider');
        $sig = db_table_exists('ContractSignature')
            ? SignatureModel::getLatestForContract($contractId)
            : null;

        if ($sig) {
            $wf = (string)$sig['WorkflowStatus'];
            $map = [
                'Signed'                => ['Signed', 'badge-signed'],
                'PendingAuthorization'  => ['Awaiting signing authorization', 'badge-pending'],
                'PendingExternal'       => ['Awaiting counterparty signature', 'badge-pending'],
                'PendingAdmin'          => ['Awaiting Vinamilk signature', 'badge-review'],
                'BothConfirmed'         => ['Signing in progress', 'badge-review'],
                'Signing'               => ['Signing in progress', 'badge-review'],
                'Rejected'              => ['Signing rejected', 'badge-rejected'],
                'ModificationRequested' => ['Modification requested', 'badge-rejected'],
            ];
            [$label, $class] = $map[$wf] ?? [$wf, 'badge-draft'];
            $state = match ($wf) {
                'Signed'               => 'Signed',
                'Rejected', 'ModificationRequested' => 'Returned',
                default                => 'InProgress',
            };
            $out = [
                'state' => $state, 'label' => $label, 'class' => $class, 'url' => $url,
                'detail' => (string)($sig['FailureReason'] ?? ''),
                'workflow' => $wf,
                'admin_status' => (string)($sig['AdminStatus'] ?? ''),
                'external_status' => (string)($sig['ExternalStatus'] ?? ''),
                'signature' => $sig,
            ];
        } else {
            $content = db_table_exists('ContractContent')
                ? ContractContentService::getLatest($contractId) : null;
            if ($providerBlocked) {
                $out = ['state' => 'ConfigurationRequired',
                        'label' => 'Signature configuration required', 'class' => 'badge-cancelled',
                        'url' => $url,
                        'detail' => 'A signature provider is configured but no provider integration is installed. '
                                  . 'The contract is NOT signed.'];
            } elseif ($content && $content['Status'] === 'Finalized') {
                $out = ['state' => 'Pending', 'label' => 'Signature pending', 'class' => 'badge-pending',
                        'url' => $url, 'detail' => 'The signing round has not started yet.'];
            } else {
                $out = ['state' => 'AwaitingDocument', 'label' => 'Document finalization pending',
                        'class' => 'badge-pending', 'url' => $url,
                        'detail' => 'The official contract document has not been finalized yet.'];
            }
            $out['workflow'] = null;
            $out['signature'] = null;
        }

        self::$sigCache[$contractId] = $out;
        return $out;
    }
}
