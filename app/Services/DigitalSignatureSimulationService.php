<?php
/**
 * DigitalSignatureSimulationService
 *
 * DEMO digital signing simulation. This service NEVER produces a real
 * cryptographic signature, never contacts a CA, and never stores private
 * keys, passwords or OTPs.
 *
 * Workflow (all state lives in the DigitalSigning* demo tables):
 *
 *   createRequest()            Pending       eligibility + SHA-256 snapshot
 *   sendForConfirmation()      AwaitingConfirmation (optional reminder step)
 *   confirmAndSimulate()       Processing -> Signed (Demo) | Failed
 *   rejectRequest()            Rejected      (no signature, reason required)
 *   cancelRequest()            Cancelled     (no signature)
 *   verifyRecord()             recompute hash and artifact integrity
 *
 * A request is signable by its assigned signer in both Pending and
 * AwaitingConfirmation: the manager's "send" step only notifies the signer,
 * it does not gate the signature. Every signature still re-checks that the
 * contract is Approved/Active, the certificate is usable, and the exact
 * document version hash still matches.
 *
 * Contract.Status is never touched. The existing ContractSignature workflow
 * is completely independent from this module.
 */

require_once __DIR__ . '/UnicodePdf.php';
require_once __DIR__ . '/ContractContentService.php';
require_once __DIR__ . '/ContractProposalWorkflowService.php';
require_once dirname(__DIR__) . '/Models/DigitalSignatureModel.php';
require_once dirname(__DIR__) . '/Models/ContractModel.php';

class DigitalSignatureException extends RuntimeException
{
}

class DigitalSignatureSimulationService
{
    public const DEMO_WATERMARK = 'DEMO – NOT LEGALLY VALID';

    public const VERIFY_OK      = 'Integrity Verified (Demo)';
    public const VERIFY_MODIFIED = 'Document Modified';
    public const VERIFY_FAILED  = 'Verification Failed';

    // -------------------------------------------------------------
    // Document hashing
    // -------------------------------------------------------------

    /**
     * SHA-256 of the exact contract version being signed.
     *
     * Preferred source: the uploaded MainContract file of that version.
     * Fallback: the canonical contract content JSON bound to the same
     * version (used when no file was uploaded).
     *
     * @return array{hash:string,source:string,path:?string}
     */
    public static function computeDocumentHash(int $contractId, int $versionId, ?string $source = null): array
    {
        $version = db_query(
            "SELECT v.VersionID, v.VersionNumber, v.FilePath, d.DocumentID, d.ContractID
             FROM ContractVersion v
             JOIN Document d ON d.DocumentID = v.DocumentID
             WHERE v.VersionID = ? AND d.ContractID = ? AND d.DocumentType = 'MainContract'",
            [$versionId, $contractId]
        )->fetch();
        if (!$version) {
            throw new DigitalSignatureException(
                'The selected contract version is not a MainContract version of this contract.'
            );
        }

        $abs = self::resolveStoragePath((string)$version['FilePath']);
        if ($source !== 'content' && $abs && is_file($abs) && is_readable($abs)) {
            $hash = hash_file('sha256', $abs);
            if ($hash !== false) {
                return ['hash' => $hash, 'source' => 'file', 'path' => $abs];
            }
        }

        $content = $source === 'file' ? null : ContractContentService::getByVersion($versionId);
        if ($content && (int)$content['ContractID'] === $contractId && (int)($content['VersionID'] ?? 0) === $versionId
            && !empty($content['data']['sections'])) {
            $canonical = (string)($content['ContentJSON'] ?? '');
            if ($canonical === '' && !empty($content['data'])) {
                $canonical = json_encode($content['data'], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
            }
            if ($canonical !== '') {
                return [
                    'hash'   => hash('sha256', $canonical),
                    'source' => 'content',
                    'path'   => null,
                ];
            }
        }

        throw new DigitalSignatureException(
            'No readable document file or finalized content is bound to this contract version. '
            . 'A SHA-256 snapshot cannot be computed, so the demo signing cannot start.'
        );
    }

    /**
     * Recompute the same hash the request was created with.
     * Returns null when the source is no longer available.
     */
    private static function recomputeRequestHash(array $request): ?string
    {
        try {
            $current = self::computeDocumentHash(
                (int)$request['ContractID'],
                (int)$request['VersionID'],
                $request['HashSource'] ?? null
            );
            return $current['hash'];
        } catch (Throwable) {
            return null;
        }
    }

    private static function resolveStoragePath(?string $relative): ?string
    {
        if (!$relative) {
            return null;
        }
        $relative = ltrim(str_replace('\\', '/', $relative), '/');
        if (strpos($relative, '..') !== false) {
            return null;
        }
        $abs = rtrim(BASE_PATH, '/\\') . DIRECTORY_SEPARATOR
             . str_replace('/', DIRECTORY_SEPARATOR, $relative);
        $storageBase = realpath(BASE_PATH . DIRECTORY_SEPARATOR . 'storage');
        $real = realpath($abs);
        if ($real === false || $storageBase === false || strpos($real, $storageBase) !== 0) {
            return null;
        }
        return $real;
    }

    // -------------------------------------------------------------
    // Certificate eligibility
    // -------------------------------------------------------------

    private static function assertUsableCertificate(int $certificateId, int $signerAccountId): array
    {
        $cert = DigitalSignatureModel::getCertificate($certificateId);
        if (!$cert) {
            throw new DigitalSignatureException('The selected certificate does not exist.');
        }
        if (($cert['ProviderStatus'] ?? '') !== 'Active') {
            throw new DigitalSignatureException(
                'The provider of this certificate is inactive. Signing is not allowed.'
            );
        }
        if (($cert['ProviderCode'] ?? '') !== DigitalSignatureModel::configuredProviderCode()) {
            throw new DigitalSignatureException(
                'Only VNPT SmartCA certificates can be used in this deployment.'
            );
        }
        $effective = $cert['EffectiveStatus'] ?? 'Inactive';
        if ($effective !== 'Active') {
            throw new DigitalSignatureException(
                'This certificate is not usable for signing (status: ' . $effective . '). '
                . 'Activate a valid certificate before signing.'
            );
        }
        if (!empty($cert['OwnerAccountID']) && (int)$cert['OwnerAccountID'] !== $signerAccountId) {
            throw new DigitalSignatureException(
                'This certificate is assigned to another signer and cannot be used for this request.'
            );
        }
        return $cert;
    }

    // -------------------------------------------------------------
    // Access helpers
    // -------------------------------------------------------------

    /** Internal users may manage requests; staff only for their own contracts. */
    public static function assertManageAccess(array $request, array $user): void
    {
        $role = $user['role'] ?? '';
        if ($role === 'admin') {
            return;
        }
        if ($role === 'staff' && (string)($user['staff_id'] ?? '') !== ''
            && (string)$request['OwnerStaffID'] === (string)$user['staff_id']) {
            return;
        }
        throw new DigitalSignatureException('You are not authorized to manage this signing request.');
    }

    // -------------------------------------------------------------
    // Create request
    // -------------------------------------------------------------

    /**
     * Create a demo signing request.
     *
     * @return int RequestID
     */
    public static function createRequest(
        int $contractId, int $signerAccountId, int $certificateId, array $user
    ): int {
        $role = $user['role'] ?? '';
        if (!in_array($role, ['admin', 'staff'], true)) {
            throw new DigitalSignatureException('Only Vinamilk staff or an administrator can create signing requests.');
        }

        $contract = DigitalSignatureModel::getContractContext($contractId);
        if (!$contract) {
            throw new DigitalSignatureException('Contract not found.');
        }
        if (!in_array($contract['Status'], ['Approved', 'Active'], true)) {
            throw new DigitalSignatureException(
                'Demo signing is available only for approved contracts (current status: '
                . $contract['Status'] . '). The approval workflow cannot be bypassed.'
            );
        }
        if (empty($contract['VersionID'])) {
            throw new DigitalSignatureException(
                'This contract has no current MainContract document version to sign.'
            );
        }
        if ($role === 'staff') {
            $owner = db_query(
                "SELECT OwnerStaffID FROM Contract WHERE ContractID = ?",
                [$contractId]
            )->fetchColumn();
            if ((string)$owner !== (string)($user['staff_id'] ?? '')) {
                throw new DigitalSignatureException(
                    'You can only create signing requests for contracts you own.'
                );
            }
        }

        $signer = DigitalSignatureModel::getAccount($signerAccountId);
        if (!$signer || ($signer['Status'] ?? '') !== 'Active') {
            throw new DigitalSignatureException('The selected signer is not an active account.');
        }
        $isExternalContact = !empty($signer['CounterpartyID']);
        if ($isExternalContact
            && (int)$signer['CounterpartyID'] !== (int)$contract['CounterpartyID']) {
            throw new DigitalSignatureException(
                'The selected external signer does not belong to this contract counterparty.'
            );
        }
        $signerParty = $isExternalContact ? 'external' : 'internal';

        $cert = self::assertUsableCertificate($certificateId, $signerAccountId);

        $versionId = (int)$contract['VersionID'];
        $hash = self::computeDocumentHash($contractId, $versionId);
        $activeKey = DigitalSignatureModel::activeRequestKey($contractId, $versionId, $signerAccountId);

        $db = get_db();
        $db->beginTransaction();
        try {
            // Generate a unique request code; retry a few times on a race, then
            // let the unique index produce the final failure.
            $requestId = 0;
            for ($attempt = 0; $attempt < 3; $attempt++) {
                $code = DigitalSignatureModel::nextRequestCode();
                try {
                    $requestId = DigitalSignatureModel::createRequest([
                        'RequestCode'      => $code,
                        'ContractID'       => $contractId,
                        'VersionID'        => $versionId,
                        'DocumentID'       => (int)$contract['DocumentID'],
                        'SignerAccountID'  => $signerAccountId,
                        'SignerParty'      => $signerParty,
                        'CertificateID'    => (int)$cert['CertificateID'],
                        'Status'           => 'Pending',
                        'DocumentHash'     => $hash['hash'],
                        'HashSource'       => $hash['source'],
                        'SigningDeadline'  => date('Y-m-d H:i:s', strtotime('+7 days')),
                        'ActiveRequestKey' => $activeKey,
                        'RequestedBy'      => (int)$user['account_id'],
                    ]);
                    break;
                } catch (PDOException $e) {
                    if ((string)$e->getCode() !== '23000') {
                        throw $e;
                    }
                    // Duplicate ActiveRequestKey first (same version+signer).
                    $dupActive = db_query(
                        "SELECT 1 FROM DigitalSigningRequest WHERE ActiveRequestKey = ? LIMIT 1",
                        [$activeKey]
                    )->fetchColumn();
                    if ($dupActive) {
                        throw new DigitalSignatureException(
                            'A signing request for this contract version and signer already exists '
                            . '(pending or signed). Use the existing request instead.'
                        );
                    }
                    // Otherwise a request-code race: retry.
                    if ($attempt === 2) {
                        throw $e;
                    }
                }
            }

            audit('SIGNING_REQUEST_CREATED', 'DigitalSigningRequest', $requestId, [
                'contractCode' => $contract['ContractCode'],
                'version'      => (int)$contract['VersionNumber'],
                'signer'       => $signer['Name'],
                'party'        => $signerParty,
                'certificate'  => $cert['SerialNumber'],
                'documentHash' => $hash['hash'],
                'hashSource'   => $hash['source'],
                'demo'         => true,
            ]);

            $db->commit();
            return $requestId;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    // -------------------------------------------------------------
    // Status transitions
    // -------------------------------------------------------------

    public static function sendForConfirmation(int $requestId, array $user): void
    {
        $request = DigitalSignatureModel::getRequest($requestId, true);
        if (!$request) {
            throw new DigitalSignatureException('Signing request not found.');
        }
        self::assertManageAccess($request, $user);
        if ($request['Status'] !== 'Pending') {
            throw new DigitalSignatureException('Only a pending request can be sent for confirmation.');
        }

        $db = get_db();
        $db->beginTransaction();
        try {
            DigitalSignatureModel::updateRequest($requestId, ['Status' => 'AwaitingConfirmation']);
            audit('SIGNING_REQUEST_SENT', 'DigitalSigningRequest', $requestId, [
                'requestCode' => $request['RequestCode'],
                'signer'      => $request['SignerName'],
            ]);
            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            throw $e;
        }
    }

    /**
     * The signer explicitly confirms, then the demo signature is simulated.
     *
     * @return array{signed:bool,status:string,reason?:string}
     */
    public static function confirmAndSimulate(int $requestId, array $user, bool $consent, ?string $note = null): array
    {
        if (!$consent) {
            throw new DigitalSignatureException(
                'You must explicitly confirm that you reviewed the exact document version before signing.'
            );
        }
        $db = get_db();
        $artifactAbs = null;
        $db->beginTransaction();
        try {
            $request = DigitalSignatureModel::getRequest($requestId, true);
            if (!$request) {
                throw new DigitalSignatureException('Signing request not found.');
            }
            if ((int)$request['SignerAccountID'] !== (int)($user['account_id'] ?? 0)) {
                throw new DigitalSignatureException('Only the designated signer can confirm this request.');
            }
            // A second open tab may submit a different valid token for the same request.
            if ($request['Status'] === 'Signed') {
                $record = DigitalSignatureModel::getRecordByRequest($requestId);
                if (!$record) throw new DigitalSignatureException('Signing record not found.');
                $check = self::verifyRecord((int)$record['RecordID'], $user, true);
                $db->commit();
                if ($check['status'] !== self::VERIFY_OK) {
                    throw new DigitalSignatureException($check['details']);
                }
                return ['signed' => true, 'status' => 'Signed', 'recordId' => $record['RecordID'],
                        'verification' => $check['status'], 'alreadySigned' => true];
            }
            if (!in_array($request['Status'], ['Pending', 'AwaitingConfirmation'], true)) {
                throw new DigitalSignatureException(
                    'This request is not awaiting your confirmation (status: ' . $request['Status'] . ').'
                );
            }
            // The approval workflow can never be bypassed: a request only becomes
            // signable while the contract is still Approved or Active.
            if (!in_array($request['ContractStatus'] ?? '', ['Approved', 'Active'], true)) {
                throw new DigitalSignatureException(
                    'The contract is not in a signable state (status: ' . ($request['ContractStatus'] ?? 'unknown') . ').'
                );
            }
        } catch (Throwable $e) {
            if ($db->inTransaction()) $db->rollBack();
            throw $e;
        }
        try {
            DigitalSignatureModel::updateRequest($requestId, [
                'Status'        => 'Processing',
                'ConfirmedAt'   => date('Y-m-d H:i:s'),
                'DecisionNote'  => $note ?: null,
            ]);

            $result = self::simulateLocked($request, $user, $note, $artifactAbs);

            audit('SIGNING_SIMULATED', 'DigitalSigningRequest', $requestId, [
                'requestCode'      => $request['RequestCode'],
                'contractCode'     => $request['ContractCode'],
                'signer'           => $request['SignerName'],
                'documentHash'     => $request['DocumentHash'],
                'recordId'         => $result['recordId'] ?? null,
                'verification'     => $result['verification'] ?? null,
                'demo'             => true,
            ]);

            $db->commit();
            return $result;
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            // Keep the request in Failed (committed separately) so the failure
            // is visible and a new request can be created.
            try {
                // A retry may have completed after rollback. Never overwrite it.
                $failed = db_query(
                    "UPDATE DigitalSigningRequest SET Status='Failed', FailureReason=?,
                        ActiveRequestKey=NULL, CompletedAt=NOW()
                     WHERE RequestID=? AND Status IN ('Pending','AwaitingConfirmation')",
                    [$e->getMessage(), $requestId]
                );
                if ($failed->rowCount() === 1) {
                    audit('SIGNING_FAILED', 'DigitalSigningRequest', $requestId, [
                        'requestCode' => $request['RequestCode'],
                        'error'       => $e->getMessage(),
                    ]);
                }
            } catch (Throwable) {
                // Non-fatal: the controller still shows the error.
            }
            if ($artifactAbs && is_file($artifactAbs)) {
                @unlink($artifactAbs);
            }
            return ['signed' => false, 'status' => 'Failed', 'reason' => $e->getMessage()];
        }
    }

    /**
     * Runs while the request row is locked and a transaction is open.
     */
    private static function simulateLocked(array $request, array $user, ?string $note, ?string &$artifactAbs): array
    {
        $cert = self::assertUsableCertificate(
            (int)$request['CertificateID'],
            (int)$request['SignerAccountID']
        );

        $currentHash = self::recomputeRequestHash($request);
        if ($currentHash === null) {
            throw new DigitalSignatureException(
                'The signed document version is no longer readable. Integrity cannot be guaranteed.'
            );
        }
        if (!hash_equals((string)$request['DocumentHash'], (string)$currentHash)) {
            throw new DigitalSignatureException(
                'The document was modified after the signing request was created. '
                . 'The computed SHA-256 no longer matches the stored hash; signing was refused.'
            );
        }

        $signedAt = date('Y-m-d H:i:s');
        $signatureValue = 'DEMO-' . strtoupper(hash('sha256', implode('|', [
            $request['RequestCode'],
            $request['ContractID'],
            $request['VersionID'],
            $request['DocumentHash'],
            $request['SignerAccountID'],
            $signedAt,
            bin2hex(random_bytes(8)),
        ])));

        [$relPath, $absPath] = self::generateArtifact($request, $cert, $signedAt, $signatureValue);
        $artifactAbs = $absPath;
        $artifactHash = hash_file('sha256', $absPath);
        if ($artifactHash === false) {
            throw new DigitalSignatureException('The demo artifact could not be hashed.');
        }

        $recordId = DigitalSignatureModel::createRecord([
            'RequestID'       => (int)$request['RequestID'],
            'CertificateID'   => (int)$cert['CertificateID'],
            'SignerAccountID' => (int)$request['SignerAccountID'],
            'SignerName'      => (string)$request['SignerName'],
            'SignerTitle'     => (string)($request['SignerTitle'] ?? ''),
            'SignerRole'      => (string)$request['SignerParty'],
            'SignedAt'        => $signedAt,
            'DocumentHash'    => (string)$request['DocumentHash'],
            'SignatureValue'  => $signatureValue,
            'ArtifactPath'    => $relPath,
            'ArtifactHash'    => $artifactHash,
            'VerificationStatus' => self::VERIFY_OK,
            'VerifiedAt'      => $signedAt,
        ]);

        $saved = DigitalSignatureModel::getRecord($recordId);
        $path = $saved ? self::artifactAbsolutePath($saved) : null;
        $actual = $path && is_file($path) ? hash_file('sha256', $path) : false;
        if (!$saved || $actual === false || !hash_equals($artifactHash, $actual)
            || !hash_equals($saved['ArtifactHash'], $actual)
            || !hash_equals($request['DocumentHash'], $saved['DocumentHash'])
            || !hash_equals($saved['DocumentHash'], self::recomputeRequestHash($request) ?? '')) {
            throw new DigitalSignatureException('Document or PDF verification failed. Signing was cancelled.');
        }

        DigitalSignatureModel::updateRequest((int)$request['RequestID'], [
            'Status'           => 'Signed',
            'CompletedAt'      => $signedAt,
            'ActiveRequestKey' => $request['ActiveRequestKey'],
            'FailureReason'    => null,
        ]);

        return [
            'signed'       => true,
            'status'       => 'Signed',
            'recordId'     => $recordId,
            'verification' => self::VERIFY_OK,
            'signedAt'     => $signedAt,
            'note'         => $note,
        ];
    }

    public static function rejectRequest(int $requestId, array $user, ?string $note = null): void
    {
        $request = DigitalSignatureModel::getRequest($requestId, true);
        if (!$request) {
            throw new DigitalSignatureException('Signing request not found.');
        }
        if ((int)$request['SignerAccountID'] !== (int)($user['account_id'] ?? 0)) {
            throw new DigitalSignatureException('Only the designated signer can reject this request.');
        }
        if (!in_array($request['Status'], ['Pending', 'AwaitingConfirmation'], true)) {
            throw new DigitalSignatureException('This request can no longer be rejected.');
        }
        $note = trim((string)$note);
        if ($note === '') {
            throw new DigitalSignatureException('A rejection reason is required.');
        }

        DigitalSignatureModel::updateRequest($requestId, [
            'Status'           => 'Rejected',
            'DecisionNote'     => $note,
            'CompletedAt'      => date('Y-m-d H:i:s'),
            'ActiveRequestKey' => null,
        ]);
        audit('SIGNING_REJECTED', 'DigitalSigningRequest', $requestId, [
            'requestCode' => $request['RequestCode'],
            'note'        => $note,
        ]);

        // Notify the people responsible for the contract that the signing was
        // declined, so the revision can be handled.
        $recipients = [(int)($request['RequestedBy'] ?? 0)];
        $owner = db_query(
            "SELECT AccountID FROM Staff WHERE StaffID = ?",
            [$request['OwnerStaffID'] ?? '']
        )->fetchColumn();
        if ($owner) {
            $recipients[] = (int)$owner;
        }
        $recipients = array_values(array_filter(
            array_unique($recipients),
            static fn(int $id): bool => $id > 0 && $id !== (int)$request['SignerAccountID']
        ));
        if (!empty($recipients)) {
            ContractProposalWorkflowService::notify(
                $recipients,
                (int)$request['ContractID'],
                'Signing request rejected: ' . $request['RequestCode'],
                $request['ContractCode'] . ': ' . $request['SignerName']
                . ' rejected the signing request. Reason: ' . $note,
                'Warning'
            );
        }
    }

    public static function cancelRequest(int $requestId, array $user, ?string $note = null): void
    {
        $request = DigitalSignatureModel::getRequest($requestId, true);
        if (!$request) {
            throw new DigitalSignatureException('Signing request not found.');
        }
        self::assertManageAccess($request, $user);
        if (!in_array($request['Status'], ['Pending', 'AwaitingConfirmation'], true)) {
            throw new DigitalSignatureException('Only pending requests can be cancelled.');
        }

        DigitalSignatureModel::updateRequest($requestId, [
            'Status'           => 'Cancelled',
            'DecisionNote'     => $note ?: null,
            'CompletedAt'      => date('Y-m-d H:i:s'),
            'ActiveRequestKey' => null,
        ]);
        audit('SIGNING_CANCELLED', 'DigitalSigningRequest', $requestId, [
            'requestCode' => $request['RequestCode'],
            'note'        => $note,
        ]);
    }

    // -------------------------------------------------------------
    // Demo artifact
    // -------------------------------------------------------------

    /**
     * Build the demo PDF (a summary, NOT a copy of the contract).
     *
     * @return array{0:string,1:string} [relative DB path, absolute path]
     */
    private static function generateArtifact(
        array $request, array $cert, string $signedAt, string $signatureValue
    ): array {
        $dir = rtrim(SIGNATURE_DIR, '/\\') . DIRECTORY_SEPARATOR . 'demo';
        if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
            throw new DigitalSignatureException('The demo signature storage directory could not be created.');
        }
        $safeCode = preg_replace('/[^A-Za-z0-9\-]/', '', (string)$request['RequestCode']);
        $fileName = 'DSR_' . $safeCode . '_demo_' . date('Ymd_His') . '_' . bin2hex(random_bytes(3)) . '.pdf';
        $absPath  = $dir . DIRECTORY_SEPARATOR . $fileName;
        $relPath  = '/storage/signatures/demo/' . $fileName;

        $blocks = [
            ['text' => 'VINAMILK', 'size' => 15, 'align' => 'center', 'gap' => 0],
            ['text' => 'DEMO DIGITAL SIGNING CERTIFICATE', 'size' => 12.5, 'align' => 'center', 'gap' => 2],
            ['text' => 'DEMO – NOT LEGALLY VALID', 'size' => 11, 'align' => 'center', 'gap' => 3, 'gray' => 0.25],
            ['text' => 'This document is a simulation artifact produced by a training/demo environment. '
                     . 'It is not a legally valid electronic signature, was not issued by a certificate '
                     . 'authority, and must not be used as proof of signing.', 'size' => 9, 'gap' => 10, 'gray' => 0.35],

            ['text' => 'SIGNING REQUEST', 'size' => 11, 'gap' => 12],
            ['text' => 'Request ID: ' . $request['RequestCode'], 'size' => 10, 'gap' => 2],
            ['text' => 'Request status: Signed (Demo)', 'size' => 10, 'gap' => 2],

            ['text' => 'CONTRACT', 'size' => 11, 'gap' => 12],
            ['text' => 'Contract code: ' . $request['ContractCode'], 'size' => 10, 'gap' => 2],
            ['text' => 'Contract title: ' . $request['ContractTitle'], 'size' => 10, 'gap' => 2],
            ['text' => 'Signed version: v' . (int)$request['VersionNumber'], 'size' => 10, 'gap' => 2],
            ['text' => 'Counterparty: ' . $request['CounterpartyName'], 'size' => 10, 'gap' => 2],

            ['text' => 'SIGNATURE INFORMATION', 'size' => 11, 'gap' => 12],
            ['text' => 'Signer: ' . $request['SignerName'], 'size' => 10, 'gap' => 2],
            ['text' => 'Signer party: ' . ($request['SignerParty'] === 'external' ? 'External (Counterparty)' : 'Internal (Vinamilk)'), 'size' => 10, 'gap' => 2],
            ['text' => 'Signing time: ' . $signedAt, 'size' => 10, 'gap' => 2],
            ['text' => 'Certificate alias: ' . $cert['CertificateAlias'] . ' (DEMO)', 'size' => 10, 'gap' => 2],
            ['text' => 'Certificate serial: ' . $cert['SerialNumber'], 'size' => 10, 'gap' => 2],
            ['text' => 'Provider: ' . ($cert['ProviderName'] ?? 'Demo provider') . ' (simulated, no live CA connection)', 'size' => 10, 'gap' => 2],

            ['text' => 'INTEGRITY', 'size' => 11, 'gap' => 12],
            ['text' => 'Hash algorithm: SHA-256', 'size' => 10, 'gap' => 2],
            ['text' => 'Document hash: ' . $request['DocumentHash'], 'size' => 9, 'gap' => 2, 'wrap' => true],
            ['text' => 'Simulated signature value: ' . $signatureValue, 'size' => 9, 'gap' => 2, 'wrap' => true],
            ['text' => 'Verification result at signing time: Integrity Verified (Demo)', 'size' => 10, 'gap' => 2],

            ['text' => 'The original contract document is stored separately and was not modified. '
                     . 'This artifact only records the simulated signing event.', 'size' => 9, 'gap' => 14, 'gray' => 0.35],
        ];

        $pdf = new UnicodePdf();
        $bytes = $pdf->render($blocks, [
            'code'         => $request['RequestCode'],
            'title'        => 'Demo digital signing certificate ' . $request['RequestCode'],
            'author'       => 'Vinamilk CLM (Demo)',
            'subject'      => 'Simulated digital signature - not legally valid',
            'footer_label' => 'DEMO – NOT LEGALLY VALID',
            'watermark'    => self::DEMO_WATERMARK,
            'watermark_gray' => 0.86,
        ]);

        if ($bytes === '' || file_put_contents($absPath, $bytes, LOCK_EX) !== strlen($bytes)
            || hash_file('sha256', $absPath) !== hash('sha256', $bytes)) {
            @unlink($absPath);
            throw new DigitalSignatureException('The demo artifact could not be written to storage.');
        }
        return [$relPath, $absPath];
    }

    public static function artifactAbsolutePath(array $record): ?string
    {
        return self::resolveStoragePath((string)($record['ArtifactPath'] ?? ''));
    }

    // -------------------------------------------------------------
    // Verification
    // -------------------------------------------------------------

    /**
     * Recompute document + artifact integrity for a signed record.
     *
     * @return array{status:string,documentMatches:bool,artifactMatches:bool,currentHash:?string,details:string}
     */
    public static function verifyRecord(int $recordId, array $user, bool $onlyChanges = false): array
    {
        $record = DigitalSignatureModel::getRecord($recordId);
        if (!$record) {
            throw new DigitalSignatureException('Signing record not found.');
        }
        $request = DigitalSignatureModel::getRequestForUser((int)$record['RequestID'], $user);
        if (!$request) {
            throw new DigitalSignatureException('You are not authorized to verify this record.');
        }

        $currentHash  = self::recomputeRequestHash($request);
        $docMatches   = $currentHash !== null
            && hash_equals((string)$request['DocumentHash'], (string)$record['DocumentHash'])
            && hash_equals((string)$record['DocumentHash'], (string)$currentHash);

        $artifactAbs  = self::artifactAbsolutePath($record);
        $artMatches   = false;
        if ($artifactAbs && is_file($artifactAbs)) {
            $fileHash = hash_file('sha256', $artifactAbs);
            $artMatches = $fileHash !== false
                && hash_equals((string)$record['ArtifactHash'], (string)$fileHash);
        }

        if ($currentHash === null) {
            $status  = self::VERIFY_FAILED;
            $details = 'The bound document version is no longer readable, so integrity cannot be confirmed.';
        } elseif (!$docMatches) {
            $status  = self::VERIFY_MODIFIED;
            $details = 'The document hash no longer matches. The source document was modified after signing.';
        } elseif (!$artMatches) {
            $status  = self::VERIFY_FAILED;
            $details = 'The demo artifact is missing or its hash does not match the stored value.';
        } else {
            $status  = self::VERIFY_OK;
            $details = 'The document and demo artifact hashes match the stored values. (Demo verification only.)';
        }

        if (!$onlyChanges || $status !== $record['VerificationStatus']) {
            DigitalSignatureModel::updateRecordVerification($recordId, $status);
            $record['VerificationStatus'] = $status;
            audit('SIGNING_VERIFIED', 'DigitalSigningRequest', (int)$request['RequestID'], [
                'recordId'    => $recordId,
                'status'      => $status,
                'documentHashStored'   => $record['DocumentHash'],
                'documentHashComputed' => $currentHash,
                'artifactMatches'      => $artMatches,
            ]);
            $record = DigitalSignatureModel::getRecord($recordId) ?? $record;
        }

        return [
            'status'           => $status,
            'documentMatches'  => $docMatches,
            'artifactMatches'  => $artMatches,
            'currentHash'      => $currentHash,
            'details'          => $details,
            'record'           => $record,
            'request'          => $request,
        ];
    }
}
