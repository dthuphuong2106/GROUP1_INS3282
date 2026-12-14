<?php
/**
 * SignatureService
 *
 * Business logic for the two-party e-signature workflow.
 *
 *   initiate()        Manager/Admin sends a finalized contract for signing.
 *   confirmExternal() External counterparty confirms (explicit consent).
 *   confirmAdmin()    Manager/Admin confirms (explicit consent) then finalizes.
 *   reject()          Either party rejects / requests modification (no signing).
 *   finalize()        Generates the signed PDF once BOTH parties confirmed the
 *                     same version. Can be retried after a failure.
 *   verify()          Recomputes the content hash, file hash and event chain.
 *
 * Integrity model
 * ---------------
 * Both confirmations are bound to the exact same VersionID and the same
 * SHA-256 content hash (DocumentHash) calculated from the canonical contract
 * snapshot + current MainContract document version. If the content changes
 * before completion the confirmation is invalidated and signing is refused.
 *
 * Cryptographic note
 * ------------------
 * This is an *internal electronic signature* (SHA-256 integrity + consent +
 * hash-chained audit trail). It is NOT a legally-qualified PKI signature.
 * When SIGNATURE_PROVIDER is not configured the generated documents state
 * this explicitly. Never present it otherwise.
 */

require_once __DIR__ . '/UnicodePdf.php';
require_once __DIR__ . '/ContractContentService.php';
require_once dirname(__DIR__) . '/Models/SignatureModel.php';
require_once dirname(__DIR__) . '/Models/ContractModel.php';

class SignatureException extends RuntimeException
{
}

class SignatureService
{
    public const PROVIDER_INTERNAL = 'internal';

    /** Exact consent wording stored with every authorization. */
    public const CONSENT_TEXT = 'I have read the contract content above and I explicitly authorize '
        . 'Vinamilk to apply my electronic signature to this exact version.';

    /** Workflow states that belong to an open (not yet decided) signing round. */
    private const OPEN_ROUND_STATES = ['PendingAuthorization', 'PendingExternal', 'PendingAdmin', 'BothConfirmed'];

    // -------------------------------------------------------------
    // Content hash
    // -------------------------------------------------------------

    /**
     * Canonical SHA-256 over the contract snapshot + bound document version.
     * Any change to a signed field or to the current version changes the hash.
     */
    public static function computeContentHash(array $contract, array $version): string
    {
        $canonical = [
            'ContractID'       => (int)$contract['ContractID'],
            'ContractCode'     => (string)$contract['ContractCode'],
            'ContractTitle'    => (string)$contract['ContractTitle'],
            'ContractTypeID'   => (int)$contract['ContractTypeID'],
            'TypeName'         => (string)($contract['TypeName'] ?? ''),
            'DepartmentID'     => (int)$contract['DepartmentID'],
            'DepartmentName'   => (string)($contract['DepartmentName'] ?? ''),
            'CounterpartyID'   => (int)$contract['CounterpartyID'],
            'CounterpartyName' => (string)($contract['CounterpartyName'] ?? ''),
            'OwnerStaffID'     => (string)$contract['OwnerStaffID'],
            'OwnerName'        => (string)($contract['OwnerName'] ?? ''),
            'Summary'          => (string)($contract['Summary'] ?? ''),
            'ContractValue'    => $contract['ContractValue'] === null ? null : (string)$contract['ContractValue'],
            'Currency'         => $contract['Currency'] === null ? null : (string)$contract['Currency'],
            'StartDate'        => $contract['StartDate'] === null ? null : (string)$contract['StartDate'],
            'EndDate'          => $contract['EndDate'] === null ? null : (string)$contract['EndDate'],
            'DocumentID'       => (int)$version['DocumentID'],
            'DocumentName'     => (string)($version['DocumentName'] ?? ''),
            'VersionID'        => (int)$version['VersionID'],
            'VersionNumber'    => (int)$version['VersionNumber'],
            'FilePath'         => (string)($version['FilePath'] ?? ''),
            'FileHash'         => (string)($version['FileHash'] ?? ''),
        ];

        return hash(
            'sha256',
            json_encode($canonical, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES)
        );
    }

    private static function loadContext(int $contractId): array
    {
        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new SignatureException('Contract not found.');
        }
        $version = SignatureModel::getMainContractVersion($contractId);
        if (!$version || empty($version['VersionID'])) {
            throw new SignatureException(
                'This contract has no finalized Main Contract document version to sign.'
            );
        }
        $counterparty = SignatureModel::getCounterparty((int)$contract['CounterpartyID']);
        return [
            'contract'     => $contract,
            'version'      => $version,
            'counterparty' => $counterparty,
        ];
    }

    // -------------------------------------------------------------
    // Automatic signing (authorization-driven)
    // -------------------------------------------------------------

    /**
     * Hash of the contract content a party reviewed. Tied to ContractContent
     * (not the document file) so an authorization can be captured before the
     * official contract is finalized and still validate afterwards.
     */
    private static function contractContentHash(array $content): string
    {
        return hash('sha256', (string)($content['ContentJSON'] ?? ''));
    }

    /**
     * Explicit signing authorization captured by one party.
     *
     * The authorization is bound to the current content hash. If either party
     * later changes the content, the stored hash no longer matches and the
     * authorization is ignored (never silently reused for different content).
     *
     * @return array{authorized:string, signed:bool, signature?:array, reason?:string}
     */
    public static function authorizeSigning(int $contractId, array $user, bool $consent, ?string $note = null): array
    {
        if (!$consent) {
            throw new SignatureException('You must explicitly consent before authorizing electronic signing.');
        }
        if (!db_table_exists('ContractSignatureAuthorization')) {
            throw new SignatureException(
                'Signing authorization storage is not installed. Run setup_signature_tables.php first.');
        }
        $role = self::normalizeRole($user);
        if (!in_array($role, ['admin', 'external'], true)) {
            throw new SignatureException('Only the counterparty contact or a Vinamilk Manager/Admin can authorize signing.');
        }

        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new SignatureException('Contract not found.');
        }
        if ($contract['Status'] === 'Signed') {
            throw new SignatureException('This contract has already been signed.');
        }
        if (!in_array($contract['Status'], ['Approved', 'Active'], true)) {
            throw new SignatureException(
                'Signing authorization is available only after the contract is approved '
                . '(current status: ' . $contract['Status'] . ').'
            );
        }

        $content = ContractContentService::getLatest($contractId);
        if (!$content || empty($content['data']['sections'])) {
            throw new SignatureException('The contract content has not been generated yet.');
        }
        $contentHash = self::contractContentHash($content);

        $accountId = (int)$user['account_id'];
        if ($role === 'external'
            && !SignatureModel::externalAccountMatchesCounterparty($accountId, (int)$contract['CounterpartyID'])) {
            throw new SignatureException('You are not authorized to sign this contract.');
        }

        $account = SignatureModel::getAccountIdentity($accountId);
        $signerName  = (string)($account['Name'] ?? $user['name'] ?? 'Unknown');
        $signerTitle = $role === 'admin'
            ? 'Manager/Admin'
            : (string)($account['JobTitle'] ?? ($account['Position'] ?? ''));

        $db = get_db();
        $db->beginTransaction();
        try {
            SignatureModel::saveAuthorization([
                'ContractID'  => $contractId,
                'ContentID'   => (int)($content['ContentID'] ?? 0) ?: null,
                'Party'       => $role,
                'AccountID'   => $accountId,
                'SignerName'  => $signerName,
                'SignerTitle' => $signerTitle !== '' ? $signerTitle : null,
                'ConsentText' => self::CONSENT_TEXT,
                'ContentHash' => $contentHash,
            ]);

            // If an official (finalized) round is already open, mirror the
            // authorization onto it; automatic signing runs below.
            $sig = SignatureModel::getLatestForContract($contractId);
            if ($sig && in_array($sig['WorkflowStatus'], self::OPEN_ROUND_STATES, true)
                && (int)($sig['VersionID'] ?? 0) > 0) {
                $ctx = self::loadContext($contractId);
                $drift = self::detectContentDrift($sig, $ctx);
                if ($drift !== null) {
                    self::invalidateIfDrifted($sig, $ctx, $role, $accountId, $drift);
                    $db->commit();
                    throw new SignatureException(
                        'The contract content changed after it was prepared for signing. '
                        . 'Your authorization was not applied; please review the current content again.'
                    );
                }
                $now = date('Y-m-d H:i:s');
                $fields = $role === 'external'
                    ? ['ExternalAccountID' => $accountId, 'ExternalStatus' => 'Authorized',
                       'ExternalConfirmedAt' => $now, 'ExternalNote' => $note ?: null]
                    : ['AdminAccountID' => $accountId, 'AdminStatus' => 'Authorized',
                       'AdminConfirmedAt' => $now, 'AdminNote' => $note ?: null];
                SignatureModel::updateSignature((int)$sig['SignatureID'], $fields);

                self::appendEvent(
                    (int)$sig['SignatureID'], $contractId, 'AUTHORIZATION_GIVEN',
                    $accountId, $role,
                    ($role === 'external' ? 'Counterparty' : 'Vinamilk') . ' authorized electronic signing of the reviewed version.',
                    ['ContentHash' => $contentHash, 'VersionID' => (int)$sig['VersionID'], 'Note' => $note]
                );
            }

            // Notify the other party that an authorization was recorded.
            $title = 'Signing authorization recorded: ' . $contract['ContractCode'];
            $msg   = $signerName . ' authorized electronic signing of "' . $contract['ContractTitle'] . '".';
            $recipients = [];
            if ($role === 'external') {
                foreach (SignatureModel::getActiveAdminAccounts() as $adminId) {
                    $recipients[] = $adminId;
                }
            } elseif (!empty($contract['CounterpartyID'])) {
                foreach (SignatureModel::getActiveContactAccounts((int)$contract['CounterpartyID']) as $c) {
                    $recipients[] = (int)$c['AccountID'];
                }
            }
            $ownerId = self::ownerAccountId($contractId);
            if ($ownerId) {
                $recipients[] = $ownerId;
            }
            foreach (array_unique($recipients) as $rid) {
                if ($rid !== $accountId) {
                    self::notify($rid, $contractId, $title, $msg, 'Info');
                }
            }

            self::insertAudit($accountId, 'SIGNATURE_AUTHORIZATION_GIVEN', $contractId, [
                'Party' => $role, 'ContentHash' => $contentHash,
                'ContentID' => (int)($content['ContentID'] ?? 0),
            ]);

            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }

        // Automatically attempt signing; succeeds silently if the other party
        // has not authorized yet (caller shows the pending state).
        $sig = SignatureModel::getLatestForContract($contractId);
        if (!$sig) {
            return ['authorized' => $role, 'signed' => false,
                    'reason' => 'Authorization recorded. Automatic signing starts when the official contract is finalized.'];
        }

        $result = self::attemptAutoSign((int)$sig['SignatureID'], $user);
        $result['authorized'] = $role;
        return $result;
    }

    /**
     * Create (or reuse) the signing round for a finalized official contract and
     * attempt automatic signing. Called when "Create Official Contract" runs.
     *
     * Never signs unless BOTH parties have a valid authorization whose content
     * hash matches the finalized content. Returns a state describing what is
     * pending/blocked instead of pretending success.
     */
    public static function startAutomaticSigning(int $contractId, array $user): array
    {
        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new SignatureException('Contract not found.');
        }

        $content = ContractContentService::getLatest($contractId);
        if (!$content || $content['Status'] !== 'Finalized') {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'The official contract has not been finalized yet.'];
        }

        $version = SignatureModel::getMainContractVersion($contractId);
        if (!$version || empty($version['VersionID'])
            || (int)$content['VersionID'] !== (int)$version['VersionID']) {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'The finalized content is not bound to the current Main Contract version.'];
        }

        $existing = SignatureModel::getLatestForContract($contractId);
        if ($contract['Status'] === 'Signed' || ($existing && $existing['WorkflowStatus'] === 'Signed')) {
            return self::existingSigningResult($existing);
        }

        if (!in_array($contract['Status'], ['Approved', 'Active'], true)) {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'The contract must be approved before automatic signing '
                              . '(current status: ' . $contract['Status'] . ').'];
        }

        if (SIGNATURE_PROVIDER_CONFIGURED && !class_exists('SignatureProvider')) {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'Signature provider "' . SIGNATURE_PROVIDER . '" is configured but no provider '
                              . 'integration is installed. Signing is blocked; internal e-signature is not used '
                              . 'while an external provider is selected.'];
        }

        if ($existing && in_array($existing['WorkflowStatus'], self::OPEN_ROUND_STATES, true)) {
            if ((int)$existing['VersionID'] !== (int)$version['VersionID']) {
                return ['signed' => false, 'blocked' => true,
                        'reason' => 'A signing round for a previous document version is still open. '
                                  . 'It must be resolved before this version can be signed.'];
            }
            return self::attemptAutoSign((int)$existing['SignatureID'], $user);
        }

        $docHash      = self::computeContentHash($contract, $version);
        $externalId   = SignatureModel::getPrimaryContactAccount((int)$contract['CounterpartyID']);

        $db = get_db();
        $sigId = 0;
        $db->beginTransaction();
        try {
            $sigId = SignatureModel::createSignature([
                'ContractID'            => $contractId,
                'DocumentID'            => (int)$version['DocumentID'],
                'VersionID'             => (int)$version['VersionID'],
                'ContractVersionNumber' => (int)$version['VersionNumber'],
                'WorkflowStatus'        => 'PendingAuthorization',
                'ExternalAccountID'     => $externalId,
                'ExternalStatus'        => 'Pending',
                'AdminStatus'           => 'Pending',
                'DocumentHash'          => $docHash,
                'Provider'              => SIGNATURE_PROVIDER_CONFIGURED ? SIGNATURE_PROVIDER : self::PROVIDER_INTERNAL,
                'InitiatedBy'           => (int)($user['account_id'] ?? 0),
            ]);

            self::appendEvent(
                $sigId, $contractId, 'AUTOMATIC_SIGNING_STARTED',
                (int)($user['account_id'] ?? 0), 'system',
                'Official contract version v' . $version['VersionNumber']
                . ' finalized. Automatic signing started; both parties must have authorized this version.',
                ['VersionID' => (int)$version['VersionID'], 'DocumentHash' => $docHash]
            );

            $title = 'Signing authorization requested: ' . $contract['ContractCode'];
            $msg   = 'The official contract "' . $contract['ContractTitle'] . '" (version v'
                   . $version['VersionNumber'] . ') has been finalized. If you have not yet authorized '
                   . 'electronic signing of this content, please review and authorize it. '
                   . 'The contract will be signed automatically once both parties have authorized.';
            $recipients = SignatureModel::getActiveContactAccounts((int)$contract['CounterpartyID']);
            $ids = [];
            foreach ($recipients as $c) {
                $ids[] = (int)$c['AccountID'];
            }
            $ids = array_merge($ids, SignatureModel::getActiveAdminAccounts());
            $ownerId = self::ownerAccountId($contractId);
            if ($ownerId) {
                $ids[] = $ownerId;
            }
            foreach (array_unique($ids) as $rid) {
                self::notify($rid, $contractId, $title, $msg, 'Info');
            }

            self::insertAudit(
                (int)($user['account_id'] ?? 0), 'AUTOMATIC_SIGNING_STARTED', $contractId,
                ['SignatureID' => $sigId, 'VersionID' => (int)$version['VersionID'], 'DocumentHash' => $docHash]
            );

            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }

        return self::attemptAutoSign($sigId, $user);
    }

    /**
     * Sign automatically IF both parties have a valid authorization bound to the
     * finalized content. This is the only path that can mark a contract Signed
     * without a manual signing click.
     */
    public static function attemptAutoSign(int $signatureId, ?array $user = null): array
    {
        $sig = SignatureModel::getById($signatureId);
        if (!$sig) {
            throw new SignatureException('Signature request not found.');
        }
        if ($sig['WorkflowStatus'] === 'Signed') {
            return self::existingSigningResult($sig);
        }
        if (!in_array($sig['WorkflowStatus'], self::OPEN_ROUND_STATES, true)) {
            return ['signed' => false, 'status' => $sig['WorkflowStatus'],
                    'reason' => 'The signing round is no longer open.'];
        }

        $contractId = (int)$sig['ContractID'];
        if (!db_table_exists('ContractSignatureAuthorization')) {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'Signing authorization storage is not installed. Run setup_signature_tables.php.'];
        }
        $ctx = self::loadContext($contractId);
        if (($drift = self::detectContentDrift($sig, $ctx)) !== null) {
            $db = get_db();
            $db->beginTransaction();
            try {
                self::invalidateIfDrifted($sig, $ctx, 'system', null, $drift);
                $db->commit();
            } catch (Throwable $e) {
                if ($db->inTransaction()) { $db->rollBack(); }
            }
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'The contract content changed (' . $drift . '). Signing was cancelled.'];
        }

        $content = ContractContentService::getByVersion((int)$sig['VersionID']);
        if (!$content || $content['Status'] !== 'Finalized') {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'The official contract content for this version is not finalized.'];
        }
        $contentHash = self::contractContentHash($content);

        $auth = [
            'external' => SignatureModel::getActiveAuthorization($contractId, 'external'),
            'admin'    => SignatureModel::getActiveAuthorization($contractId, 'admin'),
        ];
        foreach ($auth as $party => $a) {
            if (!$a
                || !hash_equals((string)$a['ContentHash'], $contentHash)) {
                return [
                    'signed'   => false,
                    'status'   => 'PendingAuthorization',
                    'waiting'  => $party,
                    'reason'   => 'Waiting for a valid signing authorization from '
                                . ($party === 'external' ? 'the counterparty' : 'Vinamilk')
                                . ' for this exact content.',
                ];
            }
        }

        if (SIGNATURE_PROVIDER_CONFIGURED && !class_exists('SignatureProvider')) {
            return ['signed' => false, 'blocked' => true,
                    'reason' => 'Signature provider "' . SIGNATURE_PROVIDER . '" is configured but no provider '
                              . 'integration is installed. Automatic signing is blocked.'];
        }

        // Both authorizations are valid for the finalized content — run signing.
        $wasAlreadyConfirmed = $sig['WorkflowStatus'] === 'BothConfirmed';
        SignatureModel::updateSignature($signatureId, [
            'WorkflowStatus'     => 'BothConfirmed',
            'ExternalAccountID'  => (int)$auth['external']['AccountID'],
            'ExternalStatus'     => 'Confirmed',
            'ExternalConfirmedAt'=> $auth['external']['AuthorizedAt'],
            'AdminAccountID'     => (int)$auth['admin']['AccountID'],
            'AdminStatus'        => 'Confirmed',
            'AdminConfirmedAt'   => $auth['admin']['AuthorizedAt'],
            'FailureReason'      => null,
        ]);

        if (!$wasAlreadyConfirmed) {
            self::appendEvent(
                $signatureId, $contractId, 'BOTH_PARTIES_AUTHORIZED', null, 'system',
                'Both parties authorized the same finalized contract content. Automatic signing started.',
                ['ContentHash' => $contentHash, 'VersionID' => (int)$sig['VersionID']]
            );
        }

        try {
            $signed = self::finalize($signatureId, $user);
            return ['signed' => true, 'signature' => $signed];
        } catch (Throwable $e) {
            return ['signed' => false, 'blocked' => true, 'reason' => $e->getMessage()];
        }
    }

    /**
     * Invalidate all signing authorizations because the content was edited.
     * Never touches a signed contract; open rounds are marked for revision.
     */
    public static function invalidateAuthorizationsForContract(int $contractId, array $user, string $reason): void
    {
        try {
            $had = (bool) db_query(
                "SELECT 1 FROM ContractSignatureAuthorization
                 WHERE ContractID = ? AND RevokedAt IS NULL LIMIT 1",
                [$contractId]
            )->fetchColumn();
            if (!$had) {
                return;
            }

            $sig = SignatureModel::getLatestForContract($contractId);
            $db = get_db();
            $db->beginTransaction();
            try {
                SignatureModel::revokeAuthorizations($contractId);

                if ($sig && in_array($sig['WorkflowStatus'], ['PendingAuthorization', 'PendingExternal', 'PendingAdmin'], true)) {
                    SignatureModel::updateSignature((int)$sig['SignatureID'], [
                        'WorkflowStatus' => 'ModificationRequested',
                        'FailureReason'  => 'Content changed: ' . $reason,
                    ]);
                    self::appendEvent(
                        (int)$sig['SignatureID'], $contractId, 'CONTENT_CHANGED',
                        (int)($user['account_id'] ?? 0), self::normalizeRole($user),
                        'Signing authorization invalidated because the contract content changed.',
                        ['Reason' => $reason]
                    );
                }

                $title = 'Signing authorization invalidated: ' . ($sig['ContractCode'] ?? ('Contract #' . $contractId));
                $recipients = [];
                if (!empty($sig['ExternalAccountID'])) {
                    $recipients[] = (int)$sig['ExternalAccountID'];
                }
                $recipients = array_merge($recipients, SignatureModel::getActiveAdminAccounts());
                $ownerId = self::ownerAccountId($contractId);
                if ($ownerId) {
                    $recipients[] = $ownerId;
                }
                foreach (array_unique($recipients) as $rid) {
                    self::notify(
                        $rid, $contractId, $title,
                        'The contract content was changed, so the previous signing authorization is no longer valid. '
                        . 'Please review the current content and authorize it again.',
                        'Warning'
                    );
                }

                self::insertAudit(
                    (int)($user['account_id'] ?? 0), 'SIGNATURE_AUTHORIZATIONS_INVALIDATED', $contractId,
                    ['Reason' => $reason]
                );

                $db->commit();
            } catch (Throwable $e) {
                if ($db->inTransaction()) { $db->rollBack(); }
                throw $e;
            }
        } catch (Throwable $e) {
            // Authorization invalidation must never corrupt the content save.
            error_log('Authorizations invalidation failed: ' . $e->getMessage());
        }
    }

    // -------------------------------------------------------------
    // Initiate
    // -------------------------------------------------------------

    /**
     * Manager/Admin sends a finalized contract for signature and locks the
     * content. Returns the new signature row id.
     */
    public static function initiate(int $contractId, array $user): int
    {
        self::assertRole($user, ['admin'], 'Only Manager/Admin can send a contract for signature.');

        $db = get_db();
        $db->beginTransaction();
        try {
            // Serialize concurrent signing rounds for the same contract.
            $locked = db_query(
                "SELECT * FROM Contract WHERE ContractID = ? FOR UPDATE",
                [$contractId]
            )->fetch();
            if (!$locked) {
                throw new SignatureException('Contract not found.');
            }
            if (!in_array($locked['Status'], ['Approved', 'Active'], true)) {
                throw new SignatureException(
                    'Only an approved/finalized contract can be sent for signature '
                    . '(current status: ' . $locked['Status'] . ').'
                );
            }

            $ctx     = self::loadContext($contractId);
            $version = $ctx['version'];

            if (SignatureModel::isContentLocked($contractId)) {
                throw new SignatureException('This contract already has a signing round in progress.');
            }
            if (SignatureModel::hasSignedVersion($contractId, (int)$version['VersionID'])) {
                throw new SignatureException('This contract version has already been signed.');
            }

            $externalAccountId = SignatureModel::getPrimaryContactAccount((int)$ctx['contract']['CounterpartyID']);
            if ($externalAccountId === null) {
                throw new SignatureException(
                    'The counterparty has no active portal contact to confirm the contract.'
                );
            }

            $docHash = self::computeContentHash($ctx['contract'], $version);

            $signatureId = SignatureModel::createSignature([
                'ContractID'            => $contractId,
                'DocumentID'            => (int)$version['DocumentID'],
                'VersionID'             => (int)$version['VersionID'],
                'ContractVersionNumber' => (int)$version['VersionNumber'],
                'WorkflowStatus'        => 'PendingExternal',
                'ExternalAccountID'     => $externalAccountId,
                'ExternalStatus'        => 'Pending',
                'AdminStatus'           => 'Pending',
                'DocumentHash'          => $docHash,
                'Provider'              => SIGNATURE_PROVIDER_CONFIGURED ? SIGNATURE_PROVIDER : self::PROVIDER_INTERNAL,
                'InitiatedBy'           => (int)$user['account_id'],
            ]);

            self::appendEvent(
                $signatureId, $contractId, 'SENT_FOR_SIGNATURE',
                (int)$user['account_id'], 'admin',
                'Contract version v' . $version['VersionNumber'] . ' sent for signature.',
                ['VersionID' => (int)$version['VersionID'], 'DocumentHash' => $docHash]
            );

            // Notify every active external contact of the counterparty.
            $contacts = SignatureModel::getActiveContactAccounts((int)$ctx['contract']['CounterpartyID']);
            foreach ($contacts as $c) {
                self::notify(
                    (int)$c['AccountID'], $contractId,
                    'Signature requested: ' . $ctx['contract']['ContractCode'],
                    'Vinamilk has sent "' . $ctx['contract']['ContractTitle']
                    . '" (version v' . $version['VersionNumber'] . ') to you for electronic signature. '
                    . 'Please review the document and confirm or reject it.',
                    'Info'
                );
            }

            self::insertAudit(
                (int)$user['account_id'], 'SIGNATURE_INITIATED', $contractId,
                ['SignatureID' => $signatureId, 'VersionID' => (int)$version['VersionID'], 'DocumentHash' => $docHash]
            );

            $db->commit();
            return $signatureId;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    // -------------------------------------------------------------
    // External confirmation
    // -------------------------------------------------------------

    /**
     * The counterparty confirms the contract version. Requires explicit consent.
     * On content mismatch the confirmation is refused and the round is
     * invalidated as a modification request.
     */
    public static function confirmExternal(int $signatureId, array $user, bool $consent, ?string $note = null): array
    {
        if (!$consent) {
            throw new SignatureException('You must explicitly consent before confirming the contract.');
        }
        self::assertRole($user, ['external'], 'Only the counterparty contact can confirm on behalf of the external party.');

        $db = get_db();
        $db->beginTransaction();
        try {
            $sig = SignatureModel::getById($signatureId, true);
            if (!$sig) {
                throw new SignatureException('Signature request not found.');
            }

            $accountId = (int)$user['account_id'];
            if (!SignatureModel::externalAccountMatchesCounterparty($accountId, (int)$sig['CounterpartyID'])) {
                throw new SignatureException('You are not authorized to sign this contract.');
            }
            if ($sig['WorkflowStatus'] === 'Signed' && (int)$sig['ExternalAccountID'] === $accountId) {
                if (!self::existingSigningResult($sig)['signed']) {
                    throw new SignatureException('Signature verification failed.');
                }
                $db->commit();
                return $sig;
            }
            if ($sig['ContractStatus'] === 'Signed') {
                throw new SignatureException('This contract has already been signed.');
            }
            if ($sig['WorkflowStatus'] !== 'PendingExternal' || $sig['ExternalStatus'] !== 'Pending') {
                throw new SignatureException('This contract is not awaiting your confirmation.');
            }

            $ctx = self::loadContext((int)$sig['ContractID']);
            $drift = self::detectContentDrift($sig, $ctx);
            if ($drift !== null) {
                self::invalidateIfDrifted($sig, $ctx, 'external', $accountId, $drift);
                $db->commit();
                throw new SignatureException(
                    'The contract content changed after it was sent for signature. '
                    . 'Your confirmation was not recorded and the contract was returned for revision.'
                );
            }

            SignatureModel::updateSignature($signatureId, [
                'ExternalAccountID'  => $accountId,
                'ExternalStatus'     => 'Confirmed',
                'ExternalConfirmedAt'=> date('Y-m-d H:i:s'),
                'ExternalNote'       => $note !== null && $note !== '' ? $note : null,
                'WorkflowStatus'     => 'PendingAdmin',
            ]);

            self::appendEvent(
                $signatureId, (int)$sig['ContractID'], 'EXTERNAL_CONFIRMED',
                $accountId, 'external',
                'External party confirmed contract version v' . $sig['ContractVersionNumber'] . '.',
                ['DocumentHash' => $sig['DocumentHash'], 'VersionID' => (int)$sig['VersionID'], 'Note' => $note]
            );

            // Notify Manager/Admin reviewers.
            $title = 'External party confirmed: ' . $sig['ContractCode'];
            $msg   = $sig['ExternalName'] . ' confirmed "' . $sig['ContractTitle']
                   . '". Your confirmation is required to complete the signature.';
            foreach (SignatureModel::getActiveAdminAccounts() as $adminId) {
                self::notify($adminId, (int)$sig['ContractID'], $title, $msg, 'Info');
            }

            self::insertAudit($accountId, 'SIGNATURE_EXTERNAL_CONFIRMED', (int)$sig['ContractID'], [
                'SignatureID' => $signatureId, 'VersionID' => (int)$sig['VersionID'], 'DocumentHash' => $sig['DocumentHash'],
            ]);

            $db->commit();
            return ['signed' => false, 'workflow_status' => 'PendingAdmin'];
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    // -------------------------------------------------------------
    // Admin confirmation + finalize
    // -------------------------------------------------------------

    /**
     * Manager/Admin confirms the same version. When both parties have
     * confirmed, the signed PDF is generated automatically.
     */
    public static function confirmAdmin(int $signatureId, array $user, bool $consent, ?string $note = null): array
    {
        if (!$consent) {
            throw new SignatureException('You must explicitly consent before confirming the contract.');
        }
        self::assertRole($user, ['admin'], 'Only Manager/Admin can confirm on behalf of Vinamilk.');

        $db   = get_db();
        $signed = false;
        $db->beginTransaction();
        try {
            $sig = SignatureModel::getById($signatureId, true);
            if (!$sig) {
                throw new SignatureException('Signature request not found.');
            }

            $accountId = (int)$user['account_id'];

            if ($sig['WorkflowStatus'] === 'Signed' && (int)$sig['AdminAccountID'] === $accountId) {
                if (!self::existingSigningResult($sig)['signed']) {
                    throw new SignatureException('Signature verification failed.');
                }
                $db->commit();
                return $sig;
            }
            if ($sig['ContractStatus'] === 'Signed' || $sig['WorkflowStatus'] === 'Signed') {
                throw new SignatureException('This contract has already been signed.');
            }
            // Admin can only confirm AFTER the external party (same-version rule).
            if ($sig['WorkflowStatus'] !== 'PendingAdmin' || $sig['ExternalStatus'] !== 'Confirmed') {
                throw new SignatureException(
                    'The external party has not confirmed yet. Both parties must confirm the same version before signing.'
                );
            }
            if ($sig['AdminStatus'] === 'Confirmed') {
                throw new SignatureException('You have already confirmed this contract.');
            }

            $ctx = self::loadContext((int)$sig['ContractID']);
            $drift = self::detectContentDrift($sig, $ctx);
            if ($drift !== null) {
                self::invalidateIfDrifted($sig, $ctx, 'admin', $accountId, $drift);
                $db->commit();
                throw new SignatureException(
                    'The contract content changed after the external party confirmed. '
                    . 'Signing was refused and the contract was returned for revision.'
                );
            }

            SignatureModel::updateSignature($signatureId, [
                'AdminAccountID'  => $accountId,
                'AdminStatus'     => 'Confirmed',
                'AdminConfirmedAt'=> date('Y-m-d H:i:s'),
                'AdminNote'       => $note !== null && $note !== '' ? $note : null,
                'WorkflowStatus'  => 'BothConfirmed',
            ]);

            self::appendEvent(
                $signatureId, (int)$sig['ContractID'], 'ADMIN_CONFIRMED',
                $accountId, 'admin',
                'Vinamilk (Manager/Admin) confirmed contract version v' . $sig['ContractVersionNumber'] . '.',
                ['DocumentHash' => $sig['DocumentHash'], 'VersionID' => (int)$sig['VersionID'], 'Note' => $note]
            );

            self::insertAudit($accountId, 'SIGNATURE_ADMIN_CONFIRMED', (int)$sig['ContractID'], [
                'SignatureID' => $signatureId, 'VersionID' => (int)$sig['VersionID'],
            ]);

            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }

        // Both confirmations are persisted. Generate the signed document in its
        // own transaction so a failure never leaves a partial "Signed" state and
        // can be retried without re-confirming.
        $sig = self::finalize($signatureId, $user);
        return ['signed' => true, 'signature' => $sig];
    }

    /**
     * Generate the signed PDF for a BothConfirmed round.
     * Safe to retry if a previous attempt failed.
     */
    public static function finalize(int $signatureId, ?array $user = null): array
    {
        $db = get_db();
        $db->beginTransaction();
        try {
            $sig = SignatureModel::getById($signatureId, true);
            if (!$sig) {
                throw new SignatureException('Signature request not found.');
            }
            if ($sig['WorkflowStatus'] === 'Signed') {
                if (!self::existingSigningResult($sig)['signed']) {
                    throw new SignatureException('Signature verification failed.');
                }
                $db->commit();
                return $sig;
            }
            if ($sig['WorkflowStatus'] !== 'BothConfirmed'
                || $sig['ExternalStatus'] !== 'Confirmed'
                || $sig['AdminStatus'] !== 'Confirmed') {
                throw new SignatureException(
                    'Signing requires both parties to have confirmed the same contract version.'
                );
            }

            $ctx = self::loadContext((int)$sig['ContractID']);
            $drift = self::detectContentDrift($sig, $ctx);
            if ($drift !== null) {
                self::invalidateIfDrifted($sig, $ctx, 'system', null, $drift);
                $db->commit();
                throw new SignatureException(
                    'Contract content changed before signing could complete. The signature was cancelled and the contract returned for revision.'
                );
            }

            // Failure-injection hook used to verify no false "Signed" state (test #8).
            if (getenv('SIGNATURE_TEST_FAIL') === '1') {
                throw new SignatureException('Injected signing failure (SIGNATURE_TEST_FAIL=1).');
            }

            $now   = date('Y-m-d H:i:s');
            $ref   = 'SIG-' . date('Ymd') . '-' . strtoupper(bin2hex(random_bytes(6)));
            // Make the reference/signing time visible on the signature block of
            // the PDF that is rendered before the DB row is updated.
            $sig['SignatureReference'] = $ref;
            $sig['SignedAt']           = $now;
            $bytes = self::buildSignedPdf($sig, $ctx, $ref, $now);
            $hash  = hash('sha256', $bytes);
            $rel   = self::writeSignedFile($sig, $ref, $bytes);

            SignatureModel::updateSignature($signatureId, [
                'WorkflowStatus'     => 'Signed',
                'SignatureReference' => $ref,
                'Provider'           => SIGNATURE_PROVIDER_CONFIGURED ? SIGNATURE_PROVIDER : self::PROVIDER_INTERNAL,
                'ProviderStatus'     => SIGNATURE_PROVIDER_CONFIGURED ? 'completed' : 'internal-verified',
                'SignedFilePath'     => $rel,
                'SignedFileHash'     => $hash,
                'SignedAt'           => $now,
                'CompletedAt'        => $now,
                'FailureReason'      => null,
            ]);

            // Contract becomes Signed (terminal state for this version).
            db_query("UPDATE Contract SET Status = 'Signed' WHERE ContractID = ?", [(int)$sig['ContractID']]);
            record_status_change(
                (int)$sig['ContractID'],
                (int)($user['account_id'] ?? $sig['AdminAccountID'] ?? 0),
                $sig['ContractStatus'],
                'Signed',
                'Signed electronically — both parties confirmed version v' . $sig['ContractVersionNumber']
                . ' (' . $ref . ').'
            );

            self::appendEvent(
                $signatureId, (int)$sig['ContractID'], 'SIGNING_COMPLETED',
                isset($user['account_id']) ? (int)$user['account_id'] : null, 'system',
                'Contract signed electronically. Reference ' . $ref . '.',
                [
                    'SignatureReference' => $ref,
                    'DocumentHash'       => $sig['DocumentHash'],
                    'SignedFileHash'     => $hash,
                    'VersionID'          => (int)$sig['VersionID'],
                ]
            );

            $title = 'Contract signed: ' . $sig['ContractCode'];
            $msg   = 'The contract "' . $sig['ContractTitle'] . '" was signed automatically after both '
                   . 'parties authorized the same finalized version. Reference ' . $ref . '.';
            $recipients = [];
            if (!empty($sig['ExternalAccountID'])) {
                $recipients[] = (int)$sig['ExternalAccountID'];
            }
            foreach (SignatureModel::getActiveAdminAccounts() as $adminId) {
                $recipients[] = $adminId;
            }
            $ownerId = self::ownerAccountId((int)$sig['ContractID']);
            if ($ownerId) {
                $recipients[] = $ownerId;
            }
            foreach (array_unique($recipients) as $rid) {
                self::notify($rid, (int)$sig['ContractID'], $title, $msg, 'Success');
            }

            self::insertAudit(
                isset($user['account_id']) ? (int)$user['account_id'] : (int)($sig['AdminAccountID'] ?? 0),
                'SIGNATURE_COMPLETED', (int)$sig['ContractID'],
                ['SignatureID' => $signatureId, 'Reference' => $ref, 'SignedFileHash' => $hash]
            );

            $saved = SignatureModel::getById($signatureId);
            if (!$saved || $saved['WorkflowStatus'] !== 'Signed') {
                throw new SignatureException('Signing status could not be confirmed.');
            }
            $verification = self::verify($saved);
            if (!$verification['content_match'] || !$verification['file_hash_match'] || !$verification['chain_ok']) {
                throw new SignatureException('Signature verification failed. Signing was rolled back.');
            }
            $db->commit();
            return $saved;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
                if (isset($rel)) @unlink(BASE_PATH . '/' . $rel);
            }
            // A duplicate SignedVersionKey means another record already signed
            // this exact contract version; the UNIQUE index is the final guard.
            $duplicateSignedVersion = $e instanceof PDOException
                && (int)($e->errorInfo[1] ?? 0) === 1062;
            // Record the failure for observability without breaking the "not signed" guarantee.
            try {
                $still = SignatureModel::getById($signatureId);
                if ($still && $still['WorkflowStatus'] !== 'Signed') {
                    self::appendEvent(
                        $signatureId, (int)$still['ContractID'], 'SIGNING_FAILED',
                        isset($user['account_id']) ? (int)$user['account_id'] : null, 'system',
                        'Signing attempt failed: ' . $e->getMessage(),
                        ['Error' => $e->getMessage()]
                    );
                    SignatureModel::updateSignature($signatureId, ['FailureReason' => $e->getMessage()]);

                    $recipients = [];
                    if (!empty($still['ExternalAccountID'])) {
                        $recipients[] = (int)$still['ExternalAccountID'];
                    }
                    $recipients = array_merge($recipients, SignatureModel::getActiveAdminAccounts());
                    $ownerId = self::ownerAccountId((int)$still['ContractID']);
                    if ($ownerId) {
                        $recipients[] = $ownerId;
                    }
                    foreach (array_unique($recipients) as $rid) {
                        self::notify(
                            $rid, (int)$still['ContractID'],
                            'Signing incomplete: ' . $still['ContractCode'],
                            'Both parties confirmed, but the signed document could not be generated automatically. '
                            . 'Vinamilk can retry the signing. No contract was marked as signed.',
                            'Warning'
                        );
                    }
                }
            } catch (Throwable) {
                // best effort only
            }
            if ($duplicateSignedVersion) {
                throw new SignatureException(
                    'This contract version has already been signed by another record.',
                    0,
                    $e
                );
            }
            throw $e;
        }
    }

    // -------------------------------------------------------------
    // Rejection / modification request
    // -------------------------------------------------------------

    /**
     * A party rejects or requests modification. No signing occurs.
     * @param string $decision 'Rejected' | 'ModificationRequested'
     */
    public static function reject(int $signatureId, array $user, string $decision, ?string $note = null): array
    {
        if (!in_array($decision, ['Rejected', 'ModificationRequested'], true)) {
            throw new SignatureException('Invalid rejection decision.');
        }
        if ($decision === 'ModificationRequested' && ($note === null || trim($note) === '')) {
            throw new SignatureException('Please describe the requested modification.');
        }

        $role = self::normalizeRole($user);
        if (!in_array($role, ['admin', 'external'], true)) {
            throw new SignatureException('You are not authorized to act on this signature request.');
        }

        $db = get_db();
        $db->beginTransaction();
        try {
            $sig = SignatureModel::getById($signatureId, true);
            if (!$sig) {
                throw new SignatureException('Signature request not found.');
            }
            $accountId = (int)$user['account_id'];

            if ($sig['WorkflowStatus'] === 'Signed' || $sig['ContractStatus'] === 'Signed') {
                throw new SignatureException('This contract is already signed and cannot be rejected.');
            }

            $party = null;
            if ($role === 'external') {
                if (!SignatureModel::externalAccountMatchesCounterparty($accountId, (int)$sig['CounterpartyID'])) {
                    throw new SignatureException('You are not authorized to sign this contract.');
                }
                if (!in_array($sig['WorkflowStatus'], ['PendingExternal', 'PendingAuthorization'], true)) {
                    throw new SignatureException('This contract is not awaiting your decision.');
                }
                $party = 'external';
            } else { // admin
                if (!in_array($sig['WorkflowStatus'], ['PendingExternal', 'PendingAdmin', 'PendingAuthorization', 'BothConfirmed'], true)) {
                    throw new SignatureException('This signing request is no longer open for rejection.');
                }
                $party = 'admin';
            }

            $fields = ['WorkflowStatus' => $decision, 'FailureReason' => $note];
            if ($party === 'external') {
                $fields['ExternalAccountID'] = $accountId;
                $fields['ExternalStatus']    = $decision;
                $fields['ExternalNote']      = $note;
            } else {
                $fields['AdminAccountID'] = $accountId;
                $fields['AdminStatus']    = $decision;
                $fields['AdminNote']      = $note;
            }
            SignatureModel::updateSignature($signatureId, $fields);
            SignatureModel::revokeAuthorizations((int)$sig['ContractID']);

            // Contract returns to the existing revision flow.
            db_query("UPDATE Contract SET Status = 'RevisionRequested' WHERE ContractID = ?", [(int)$sig['ContractID']]);
            record_status_change(
                (int)$sig['ContractID'], $accountId, $sig['ContractStatus'], 'RevisionRequested',
                ucfirst($party) . ' party ' . ($decision === 'Rejected' ? 'rejected' : 'requested modification of')
                . ' contract version v' . $sig['ContractVersionNumber'] . '.'
                . ($note ? ' Note: ' . $note : '')
            );

            self::appendEvent(
                $signatureId, (int)$sig['ContractID'], 'PARTY_REJECTED',
                $accountId, $party,
                ($party === 'external' ? 'External party' : 'Vinamilk') . ' '
                . ($decision === 'Rejected' ? 'rejected the contract.' : 'requested modification.'),
                ['Decision' => $decision, 'Note' => $note, 'VersionID' => (int)$sig['VersionID']]
            );

            // Notify the other party + owner + admins.
            $title = ($decision === 'Rejected' ? 'Signature rejected: ' : 'Modification requested: ') . $sig['ContractCode'];
            $msg   = ($party === 'external' ? 'The external party' : 'Vinamilk')
                   . ($decision === 'Rejected' ? ' rejected ' : ' requested changes to ')
                   . '"' . $sig['ContractTitle'] . '".'
                   . ($note ? ' Note: ' . $note : '');
            $recipients = [];
            if ($party === 'external') {
                foreach (SignatureModel::getActiveAdminAccounts() as $adminId) {
                    $recipients[] = $adminId;
                }
            } elseif (!empty($sig['ExternalAccountID'])) {
                $recipients[] = (int)$sig['ExternalAccountID'];
            }
            $ownerId = self::ownerAccountId((int)$sig['ContractID']);
            if ($ownerId) {
                $recipients[] = $ownerId;
            }
            foreach (array_unique($recipients) as $rid) {
                self::notify($rid, (int)$sig['ContractID'], $title, $msg, 'Warning');
            }

            self::insertAudit($accountId, 'SIGNATURE_' . strtoupper($decision), (int)$sig['ContractID'], [
                'SignatureID' => $signatureId, 'Party' => $party, 'Note' => $note,
            ]);

            $db->commit();
            return ['workflow_status' => $decision];
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    // -------------------------------------------------------------
    // Verification
    // -------------------------------------------------------------

    private static function existingSigningResult(?array $sig): array
    {
        if ($sig && $sig['WorkflowStatus'] === 'Signed') {
            $checks = self::verify($sig);
            if ($checks['content_match'] && $checks['file_hash_match'] && $checks['chain_ok']) {
                return ['signed' => true, 'signature' => $sig];
            }
        }
        return ['signed' => false, 'blocked' => true, 'reason' => 'Signature verification failed.'];
    }

    /**
     * Recompute everything an auditor needs to trust a signature record.
     */
    public static function verify(array $sig): array
    {
        $result = [
            'content_match'     => false,
            'version_match'     => false,
            'expected_hash'     => (string)($sig['DocumentHash'] ?? ''),
            'current_hash'      => null,
            'file_exists'       => false,
            'file_hash_match'   => false,
            'stored_file_hash'  => (string)($sig['SignedFileHash'] ?? ''),
            'actual_file_hash'  => null,
            'chain_ok'          => self::verifyEventChain((int)$sig['SignatureID']),
            'provider'          => $sig['Provider'] ?? self::PROVIDER_INTERNAL,
            'provider_configured' => SIGNATURE_PROVIDER_CONFIGURED,
            'is_signed'         => ($sig['WorkflowStatus'] ?? '') === 'Signed',
        ];

        // Version + content hash must still match the live contract.
        try {
            $ctx = self::loadContext((int)$sig['ContractID']);
            $result['version_match'] = (int)$ctx['version']['VersionID'] === (int)$sig['VersionID'];
            $result['current_hash']  = self::computeContentHash($ctx['contract'], $ctx['version']);
            $result['content_match'] = hash_equals(
                (string)$sig['DocumentHash'],
                $result['current_hash']
            ) && $result['version_match'];
        } catch (Throwable $e) {
            $result['content_error'] = $e->getMessage();
        }

        // Signed file integrity.
        $path = self::resolveSignedPath($sig);
        if ($path !== null && is_file($path)) {
            $result['file_exists']     = true;
            $result['actual_file_hash'] = hash_file('sha256', $path);
            $result['file_hash_match']  = !empty($sig['SignedFileHash'])
                && hash_equals((string)$sig['SignedFileHash'], (string)$result['actual_file_hash']);
        }

        return $result;
    }

    /**
     * Recompute the hash chain. Any tampered/removed/inserted event breaks it.
     */
    public static function verifyEventChain(int $signatureId): bool
    {
        $events = SignatureModel::getRawEvents($signatureId);
        if (!$events) {
            return false;
        }
        $prev = null;
        foreach ($events as $ev) {
            if ((string)($ev['PrevHash'] ?? '') !== (string)($prev ?? '')) {
                return false;
            }
            $fields = [
                (int)$ev['SignatureID'],
                (int)$ev['ContractID'],
                (string)$ev['EventType'],
                $ev['ActorAccountID'] !== null ? (int)$ev['ActorAccountID'] : null,
                $ev['ActorRole'] !== null ? (string)$ev['ActorRole'] : null,
                $ev['Description'] !== null ? (string)$ev['Description'] : null,
                $ev['Details'] !== null ? (string)$ev['Details'] : null,
                (string)$ev['CreatedAt'],
                $prev
            ];
            // Older records used the original JSON key order.
            if (!hash_equals(self::computeEventHash(...$fields), (string)$ev['EventHash'])
                && !hash_equals(self::computeEventHash(...[...$fields, true]), (string)$ev['EventHash'])) {
                return false;
            }
            $prev = (string)$ev['EventHash'];
        }
        return true;
    }

    // -------------------------------------------------------------
    // Internals — events / notifications / audit
    // -------------------------------------------------------------

    /**
     * Canonical JSON for hashing. MariaDB's JSON type may reformat stored
     * JSON on read, so we decode+re-encode before hashing on both sides.
     */
    private static function canonDetails(?string $json): string
    {
        if ($json === null || $json === '') {
            return '';
        }
        $decoded = json_decode($json, true);
        if ($decoded === null && json_last_error() !== JSON_ERROR_NONE) {
            return $json;
        }
        // TiDB can reorder JSON object keys. Preserve list order.
        return json_encode(is_array($decoded) ? self::sortEventKeys($decoded) : $decoded, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    }

    private static function sortEventKeys(array $values): array
    {
        if (!array_is_list($values)) ksort($values, SORT_STRING);
        foreach ($values as $key => $value) {
            if (is_array($value)) $values[$key] = self::sortEventKeys($value);
        }
        return $values;
    }

    private static function computeEventHash(
        int $signatureId, int $contractId, string $eventType,
        ?int $actorAccountId, ?string $actorRole, ?string $description,
        ?string $detailsJson, string $createdAt, ?string $prevHash, bool $legacy = false
    ): string {
        return hash('sha256', implode('|', [
            $prevHash ?? '',
            $signatureId,
            $contractId,
            $eventType,
            $actorAccountId ?? '',
            $actorRole ?? '',
            $description ?? '',
            $legacy && $detailsJson !== null && $detailsJson !== ''
                ? json_encode(json_decode($detailsJson, true, 512, JSON_THROW_ON_ERROR), JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES)
                : self::canonDetails($detailsJson),
            $createdAt,
        ]));
    }

    private static function appendEvent(
        int $signatureId, int $contractId, string $eventType,
        ?int $actorAccountId, ?string $actorRole, string $description, ?array $details
    ): void {
        $prev      = SignatureModel::lastEventHash($signatureId);
        $createdAt = date('Y-m-d H:i:s');
        $detailsJson = $details === null
            ? null
            : json_encode($details, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        $hash = self::computeEventHash(
            $signatureId, $contractId, $eventType,
            $actorAccountId, $actorRole, $description, $detailsJson, $createdAt, $prev
        );
        SignatureModel::insertEvent(
            $signatureId, $contractId, $eventType,
            $actorAccountId, $actorRole, $description, $detailsJson, $prev, $hash, $createdAt
        );
    }

    private static function notify(int $accountId, int $contractId, string $title, string $message, string $type): void
    {
        try {
            db_query(
                "INSERT INTO Notification (AccountID, ContractID, Title, Message, NotificationType, IsRead, CreatedAt)
                 VALUES (?,?,?,?,?,0,NOW())",
                [$accountId, $contractId, $title, $message, $type]
            );
        } catch (Throwable $e) {
            // Notifications must never break the workflow.
        }
    }

    private static function insertAudit(int $accountId, string $action, int $entityId, ?array $details): void
    {
        try {
            db_query(
                "INSERT INTO AuditLog (AccountID, Action, EntityName, EntityID, Details, IPAddress)
                 VALUES (?,?,?,?,?,?)",
                [
                    $accountId ?: null,
                    $action,
                    'Contract',
                    $entityId,
                    $details !== null ? json_encode($details, JSON_UNESCAPED_UNICODE) : null,
                    $_SERVER['REMOTE_ADDR'] ?? 'cli',
                ]
            );
        } catch (Throwable $e) {
            // non-fatal
        }
    }

    private static function ownerAccountId(int $contractId): ?int
    {
        $id = db_query(
            "SELECT s.AccountID FROM Contract c JOIN Staff s ON s.StaffID = c.OwnerStaffID
             WHERE c.ContractID = ?",
            [$contractId]
        )->fetchColumn();
        return $id ? (int)$id : null;
    }

    // -------------------------------------------------------------
    // Internals — drift detection / invalidation
    // -------------------------------------------------------------

    /**
     * Returns a human-readable description when the current contract content
     * no longer matches what the signature is bound to, else null.
     */
    private static function detectContentDrift(array $sig, array $ctx): ?string
    {
        $currentVersionId = (int)($ctx['version']['VersionID'] ?? 0);
        if ($currentVersionId !== (int)$sig['VersionID']) {
            return 'document version changed from v' . ($sig['ContractVersionNumber'] ?? '?')
                 . ' (VersionID ' . $sig['VersionID'] . ') to VersionID ' . $currentVersionId;
        }
        $currentHash = self::computeContentHash($ctx['contract'], $ctx['version']);
        if (!hash_equals((string)$sig['DocumentHash'], $currentHash)) {
            return 'contract content hash changed';
        }
        return null;
    }

    private static function invalidateIfDrifted(
        array $sig, array $ctx, string $actorSide, ?int $actorAccountId, string $reason
    ): void {
        SignatureModel::updateSignature((int)$sig['SignatureID'], [
            'WorkflowStatus' => 'ModificationRequested',
            'FailureReason'  => 'Content changed: ' . $reason,
            'ExternalStatus' => $sig['ExternalStatus'] === 'Confirmed' ? 'Invalidated' : $sig['ExternalStatus'],
        ]);

        db_query("UPDATE Contract SET Status = 'RevisionRequested' WHERE ContractID = ?", [(int)$sig['ContractID']]);
        record_status_change(
            (int)$sig['ContractID'], (int)($actorAccountId ?? 0), $sig['ContractStatus'], 'RevisionRequested',
            'Signature cancelled because the contract content changed before both parties confirmed the same version (' . $reason . ').'
        );

        self::appendEvent(
            (int)$sig['SignatureID'], (int)$sig['ContractID'], 'CONTENT_CHANGED',
            $actorAccountId, $actorSide,
            'Signing cancelled — ' . $reason . '.',
            ['Reason' => $reason, 'BoundVersionID' => (int)$sig['VersionID'],
             'BoundHash' => $sig['DocumentHash']]
        );

        $ownerId = self::ownerAccountId((int)$sig['ContractID']);
        $recipients = [];
        if (!empty($sig['ExternalAccountID'])) {
            $recipients[] = (int)$sig['ExternalAccountID'];
        }
        if (!empty($sig['AdminAccountID'])) {
            $recipients[] = (int)$sig['AdminAccountID'];
        }
        $recipients = array_merge($recipients, SignatureModel::getActiveAdminAccounts());
        if ($ownerId) {
            $recipients[] = $ownerId;
        }
        foreach (array_unique($recipients) as $rid) {
            self::notify(
                $rid, (int)$sig['ContractID'],
                'Signature cancelled — content changed: ' . $sig['ContractCode'],
                'The contract content changed after it was sent for signature, so the previous '
                . 'confirmation is no longer valid. The contract has been returned for revision.',
                'Warning'
            );
        }
    }

    // -------------------------------------------------------------
    // Internals — signed PDF
    // -------------------------------------------------------------

    private static function resolveSignedPath(array $sig): ?string
    {
        if (empty($sig['SignedFilePath'])) {
            return null;
        }
        $rel = str_replace(['/', '\\'], DIRECTORY_SEPARATOR, (string)$sig['SignedFilePath']);
        return BASE_PATH . DIRECTORY_SEPARATOR . ltrim($rel, DIRECTORY_SEPARATOR);
    }

    public static function signedFilePath(array $sig): ?string
    {
        $path = self::resolveSignedPath($sig);
        return ($path && is_file($path)) ? $path : null;
    }

    private static function writeSignedFile(array $sig, string $ref, string $bytes): string
    {
        if (!is_dir(SIGNATURE_DIR)) {
            if (!@mkdir(SIGNATURE_DIR, 0750, true) && !is_dir(SIGNATURE_DIR)) {
                throw new SignatureException('Cannot create signature storage directory.');
            }
        }
        $fileName = 'sig-' . (int)$sig['ContractID'] . '-v' . (int)$sig['VersionID']
                  . '-' . strtolower(preg_replace('/[^A-Za-z0-9-]/', '', $ref)) . '.pdf';
        $abs = SIGNATURE_DIR . DIRECTORY_SEPARATOR . $fileName;
        $tmp = $abs . '.tmp';

        if ($bytes === '' || @file_put_contents($tmp, $bytes, LOCK_EX) !== strlen($bytes)) {
            @unlink($tmp);
            throw new SignatureException('Cannot write signed document to storage.');
        }
        if (!@rename($tmp, $abs)) {
            @unlink($tmp);
            throw new SignatureException('Cannot finalize signed document in storage.');
        }
        return 'storage/signatures/' . $fileName;
    }

    private static function buildSignedPdf(array $sig, array $ctx, string $ref, string $signedAt): string
    {
        $c  = $ctx['contract'];

        // If the signed version was generated from structured contract content,
        // render the ACTUAL contract document with both parties' signature
        // sections placed directly on it. A rendering failure is a signing
        // failure (it propagates) — the contract must not be marked Signed.
        $contentRow = ContractContentService::getByVersion((int)($sig['VersionID'] ?? 0));
        if ($contentRow && !empty($contentRow['data']['sections'])) {
            return ContractContentService::renderPdf($contentRow['data'], [
                'signed' => true,
                'sig'    => $sig,
                'footer' => 'Đã ký điện tử',
                'code'   => (string)($c['ContractCode'] ?? ''),
            ]);
        }

        // Legacy fallback: a contract that was signed from an uploaded document
        // (no structured content) gets the signed-record summary document.
        $cp = $ctx['counterparty'] ?? [];
        $providerNote = SIGNATURE_PROVIDER_CONFIGURED
            ? 'Signature provider: ' . SIGNATURE_PROVIDER . '.'
            : 'Internal electronic signature (SHA-256 integrity + recorded mutual consent). '
              . 'This is NOT a legally-qualified PKI/digital signature; no signature-provider '
              . 'certificate is configured for this deployment.';

        $value = $c['ContractValue'] !== null
            ? number_format((float)$c['ContractValue'], 0, ',', '.') . ' ' . ($c['Currency'] ?? '')
            : '—';

        $blocks = [
            ['text' => strtoupper(SIGNATURE_ORG_NAME), 'size' => 15, 'align' => 'center', 'gap' => 0],
            ['text' => 'ELECTRONICALLY SIGNED CONTRACT / HỢP ĐỒNG KÝ ĐIỆN TỬ', 'size' => 11, 'align' => 'center', 'gap' => 4],
            ['text' => 'Signature reference: ' . $ref, 'size' => 9.5, 'align' => 'center', 'gap' => 2],
            ['text' => 'Signed at: ' . $signedAt, 'size' => 9.5, 'align' => 'center', 'gap' => 2],
            ['text' => 'Contract: ' . $c['ContractCode'] . ' — ' . $c['ContractTitle'], 'size' => 12, 'gap' => 16],

            ['text' => 'CONTRACT DETAILS', 'size' => 10.5, 'gap' => 8],
            ['text' =>
                "Contract code: {$c['ContractCode']}\n"
                . "Type: {$c['TypeName']}\n"
                . "Department: {$c['DepartmentName']}\n"
                . "Owner: {$c['OwnerName']} ({$c['OwnerStaffID']})\n"
                . "Contract value: {$value}\n"
                . "Effective period: " . ($c['StartDate'] ?? '—') . ' to ' . ($c['EndDate'] ?? '—'),
             'size' => 10, 'gap' => 4],
            ['text' => 'Summary: ' . ($c['Summary'] !== null && $c['Summary'] !== '' ? $c['Summary'] : '—'), 'size' => 10, 'gap' => 6],

            ['text' => 'PARTIES', 'size' => 10.5, 'gap' => 12],
            ['text' =>
                'Party A (Vinamilk): ' . SIGNATURE_ORG_NAME . ' — ' . SIGNATURE_ORG_DEPT . "\n"
                . 'Confirmed by: ' . ($sig['AdminName'] ?: '—') . ' (Manager/Admin) at ' . ($sig['AdminConfirmedAt'] ?: '—') . "\n\n"
                . 'Party B (Counterparty): ' . ($cp['CompanyName'] ?? $sig['CounterpartyName'])
                . ($cp['CounterpartyCode'] ? ' (' . $cp['CounterpartyCode'] . ')' : '') . "\n"
                . 'Legal representative: ' . ($cp['LegalRepresentative'] ?? '—') . "\n"
                . 'Confirmed by: ' . ($sig['ExternalName'] ?: '—') . ' at ' . ($sig['ExternalConfirmedAt'] ?: '—'),
             'size' => 10, 'gap' => 4],

            ['text' => 'BOUND DOCUMENT VERSION', 'size' => 10.5, 'gap' => 12],
            ['text' =>
                'Document: ' . ($sig['DocumentName'] ?? 'Main Contract') . "\n"
                . 'Version: v' . $sig['ContractVersionNumber'] . ' (VersionID ' . $sig['VersionID'] . ')' . "\n"
                . 'Document content hash (SHA-256): ' . $sig['DocumentHash'],
             'size' => 9.5, 'gap' => 4],

            ['text' => 'Both parties confirmed the SAME version above. The signature is valid only '
                . 'while the contract content hash matches; any later change invalidates it.', 'size' => 9.5, 'gap' => 10],

            ['text' => 'INTEGRITY & PROVIDER', 'size' => 10.5, 'gap' => 12],
            ['text' =>
                'Content hash (SHA-256): ' . $sig['DocumentHash'] . "\n"
                . 'Signed file hash (SHA-256): calculated on completion and stored with the record.' . "\n"
                . $providerNote,
             'size' => 9, 'gray' => 0.2, 'gap' => 4],

            ['text' => 'This document is generated by the Vinamilk Contract & Document Lifecycle Management '
                . 'system as the immutable signed record. The original contract document is preserved '
                . 'separately for audit and was not modified.', 'size' => 8.5, 'gray' => 0.35, 'gap' => 14],
        ];

        $pdf = new UnicodePdf();
        return $pdf->render($blocks, [
            'code'  => $c['ContractCode'],
            'title' => 'Signed contract ' . $c['ContractCode'],
        ]);
    }

    // -------------------------------------------------------------
    // Role helpers
    // -------------------------------------------------------------

    private static function normalizeRole(array $user): string
    {
        $role = (string)($user['role'] ?? '');
        if ($role !== '') {
            return $role;
        }
        return match ($user['role_name'] ?? '') {
            'Manager/Admin' => 'admin',
            'External'      => 'external',
            'Staff'         => 'staff',
            default         => 'staff',
        };
    }

    private static function assertRole(array $user, array $allowed, string $message): void
    {
        if (!in_array(self::normalizeRole($user), $allowed, true)) {
            throw new SignatureException($message);
        }
    }
}
