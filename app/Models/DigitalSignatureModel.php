<?php
/**
 * DigitalSignatureModel
 *
 * Data access for the DEMO digital signature module:
 *   DigitalSignatureProvider     — sample CA providers
 *   DigitalSignatureCertificate  — demo certificates (no private keys)
 *   DigitalSigningRequest        — one request per contract version + signer
 *   DigitalSigningRecord         — immutable record of a completed demo signing
 *
 * This module is fully separate from the existing ContractSignature workflow.
 * It never writes to Contract.Status or ContractSignature*.
 */

class DigitalSignatureModel
{
    /** Statuses that hold the ActiveRequestKey (block a duplicate request). */
    public const ACTIVE_REQUEST_KEY_STATES = ['Pending', 'AwaitingConfirmation', 'Processing', 'Signed'];

    /** Effective certificate statuses (ExpiringSoon/Expired are derived). */
    public const CERT_STATUSES = ['Active', 'ExpiringSoon', 'Expired', 'Revoked', 'Inactive', 'PendingActivation'];

    /** SQL expression computing the effective certificate status. */
    public static function certStatusExpr(string $alias = 'c'): string
    {
        return "
        CASE
            WHEN {$alias}.Status = 'Revoked'           THEN 'Revoked'
            WHEN {$alias}.Status = 'PendingActivation' THEN 'PendingActivation'
            WHEN {$alias}.Status = 'Inactive'          THEN 'Inactive'
            WHEN {$alias}.ValidTo <= NOW()             THEN 'Expired'
            WHEN {$alias}.ValidFrom > NOW()            THEN 'Inactive'
            WHEN {$alias}.ValidTo <= DATE_ADD(NOW(), INTERVAL 30 DAY) THEN 'ExpiringSoon'
            ELSE 'Active'
        END";
    }

    public static function activeRequestKey(int $contractId, int $versionId, int $signerAccountId): string
    {
        return $contractId . ':' . $versionId . ':' . $signerAccountId;
    }

    // =============================================================
    // Row-scope helpers
    // =============================================================

    /**
     * JOIN + WHERE limiting signing requests to what $user may see.
     * Admin: everything. Staff: contracts they own. External: own requests.
     *
     * @return array{0:string,1:string,2:array}
     */
    public static function requestScope(array $user): array
    {
        if (($user['role'] ?? '') === 'admin') {
            return ['', '1=1', []];
        }
        if (($user['role'] ?? '') === 'staff') {
            $staffId = (string)($user['staff_id'] ?? '');
            if ($staffId === '') {
                return ['', '0=1', []];
            }
            return [
                ' JOIN Contract sc ON sc.ContractID = r.ContractID ',
                'sc.OwnerStaffID = ?',
                [$staffId],
            ];
        }
        return ['', 'r.SignerAccountID = ?', [(int)($user['account_id'] ?? 0)]];
    }

    // =============================================================
    // Providers
    // =============================================================

    /**
     * The deployment uses exactly one provider. Legacy provider rows are
     * kept for historical references but are never selectable.
     */
    public static function configuredProviderCode(): string
    {
        return defined('DSIG_PROVIDER_CODE') ? DSIG_PROVIDER_CODE : 'VNPT_SMARTCA';
    }

    public static function getConfiguredProvider(): ?array
    {
        $row = db_query(
            "SELECT * FROM DigitalSignatureProvider WHERE ProviderCode = ?",
            [self::configuredProviderCode()]
        )->fetch();
        return $row ?: null;
    }

    public static function getConfiguredProviderId(): int
    {
        $provider = self::getConfiguredProvider();
        return $provider ? (int)$provider['ProviderID'] : 0;
    }

    public static function getProviders(bool $withCounts = true): array
    {
        if ($withCounts) {
            $statusExpr = self::certStatusExpr('c');
            return db_query(
                "SELECT p.*,
                        (SELECT COUNT(*) FROM DigitalSignatureCertificate c
                          WHERE c.ProviderID = p.ProviderID) AS CertificateCount,
                        (SELECT COUNT(*) FROM DigitalSignatureCertificate c
                          WHERE c.ProviderID = p.ProviderID
                            AND ($statusExpr) = 'Active') AS ActiveCertificateCount,
                        (SELECT COUNT(*) FROM DigitalSigningRecord rec
                          JOIN DigitalSignatureCertificate c2 ON c2.CertificateID = rec.CertificateID
                          WHERE c2.ProviderID = p.ProviderID) AS SignedRecordCount
                 FROM DigitalSignatureProvider p
                 WHERE p.ProviderCode = ?
                 ORDER BY p.ProviderID",
                [self::configuredProviderCode()]
            )->fetchAll();
        }
        return db_query(
            "SELECT * FROM DigitalSignatureProvider WHERE ProviderCode = ? ORDER BY ProviderID",
            [self::configuredProviderCode()]
        )->fetchAll();
    }

    /** Full provider profile + linked demo records (detail page). */
    public static function getProviderProfile(int $providerId): ?array
    {
        $provider = self::getProvider($providerId);
        if (!$provider || $provider['ProviderCode'] !== self::configuredProviderCode()) {
            return null;
        }
        $statusExpr = self::certStatusExpr('c');

        $certStats = db_query(
            "SELECT COUNT(*) AS Total,
                    COALESCE(SUM(($statusExpr) = 'Active'),0) AS Active,
                    COALESCE(SUM(($statusExpr) = 'ExpiringSoon'),0) AS ExpiringSoon,
                    COALESCE(SUM(($statusExpr) = 'Expired'),0) AS Expired,
                    COALESCE(SUM(($statusExpr) = 'PendingActivation'),0) AS PendingActivation
             FROM DigitalSignatureCertificate c
             WHERE c.ProviderID = ?",
            [$providerId]
        )->fetch();

        $reqStats = db_query(
            "SELECT COUNT(*) AS Requests,
                    COALESCE(SUM(rq.Status = 'Signed'),0) AS Signed
             FROM DigitalSigningRequest rq
             JOIN DigitalSignatureCertificate c ON c.CertificateID = rq.CertificateID
             WHERE c.ProviderID = ?",
            [$providerId]
        )->fetch();

        $provider['CertTotal']           = (int)($certStats['Total'] ?? 0);
        $provider['CertActive']          = (int)($certStats['Active'] ?? 0);
        $provider['CertExpiringSoon']    = (int)($certStats['ExpiringSoon'] ?? 0);
        $provider['CertExpired']         = (int)($certStats['Expired'] ?? 0);
        $provider['CertPendingActivation'] = (int)($certStats['PendingActivation'] ?? 0);
        $provider['RequestCount']        = (int)($reqStats['Requests'] ?? 0);
        $provider['SignedCount']         = (int)($reqStats['Signed'] ?? 0);
        return $provider;
    }

    public static function getProviderCertificates(int $providerId, int $limit = 8): array
    {
        return db_query(
            "SELECT c.*, " . self::certStatusExpr() . " AS EffectiveStatus,
                    COALESCE(st.FullName, a.Email) AS OwnerName
             FROM DigitalSignatureCertificate c
             LEFT JOIN Account a ON a.AccountID = c.OwnerAccountID
             LEFT JOIN Staff st  ON st.AccountID = c.OwnerAccountID
             WHERE c.ProviderID = ?
             ORDER BY c.ValidTo ASC, c.CertificateID DESC
             LIMIT " . (int)$limit,
            [$providerId]
        )->fetchAll();
    }

    public static function getProviderAuditTrail(int $providerId, int $limit = 20): array
    {
        return db_query(
            "SELECT al.*, COALESCE(st.FullName, a.Email) AS ActorName
             FROM AuditLog al
             LEFT JOIN Account a ON a.AccountID = al.AccountID
             LEFT JOIN Staff st ON st.AccountID = al.AccountID
             WHERE al.EntityName = 'DigitalSignatureProvider' AND al.EntityID = ?
             ORDER BY al.AuditLogID DESC
             LIMIT " . (int)$limit,
            [$providerId]
        )->fetchAll();
    }

    public static function updateProviderDemo(int $providerId, ?string $notes): void
    {
        db_query(
            "UPDATE DigitalSignatureProvider SET DemoNotes = ? WHERE ProviderID = ?",
            [$notes !== '' ? $notes : null, $providerId]
        );
    }

    public static function recordProviderTest(int $providerId, string $result): void
    {
        db_query(
            "UPDATE DigitalSignatureProvider
             SET DemoLastTestAt = NOW(), DemoLastTestResult = ?
             WHERE ProviderID = ?",
            [$result, $providerId]
        );
    }

    public static function getActiveProviders(): array
    {
        return db_query(
            "SELECT * FROM DigitalSignatureProvider
             WHERE Status = 'Active' AND ProviderCode = ?
             ORDER BY ProviderName",
            [self::configuredProviderCode()]
        )->fetchAll();
    }

    public static function getProvider(int $providerId): ?array
    {
        $row = db_query("SELECT * FROM DigitalSignatureProvider WHERE ProviderID = ?", [$providerId])->fetch();
        return $row ?: null;
    }

    // =============================================================
    // Certificates
    // =============================================================

    /**
     * @return array{rows:array,total:int,pages:int,current:int,per_page:int}
     */
    public static function getCertificatesFiltered(array $filters, int $page, int $perPage): array
    {
        $where  = ['1=1'];
        $params = [];

        if (!empty($filters['q'])) {
            $where[]  = '(c.CertificateAlias LIKE ? OR c.SerialNumber LIKE ? OR c.SubjectDN LIKE ?)';
            $like     = '%' . $filters['q'] . '%';
            $params[] = $like;
            $params[] = $like;
            $params[] = $like;
        }
        // Certificates are always scoped to the single configured provider.
        $configuredProviderId = self::getConfiguredProviderId();
        if ($configuredProviderId > 0) {
            $where[]  = 'c.ProviderID = ?';
            $params[] = $configuredProviderId;
        }
        if (!empty($filters['status']) && in_array($filters['status'], self::CERT_STATUSES, true)) {
            $where[]  = self::certStatusExpr() . ' = ?';
            $params[] = $filters['status'];
        }

        $sql = "SELECT c.*, p.ProviderName, p.Status AS ProviderStatus,
                       " . self::certStatusExpr() . " AS EffectiveStatus,
                       COALESCE(st.FullName, a.Email) AS OwnerName
                FROM DigitalSignatureCertificate c
                JOIN DigitalSignatureProvider p ON p.ProviderID = c.ProviderID
                LEFT JOIN Account a ON a.AccountID = c.OwnerAccountID
                LEFT JOIN Staff st  ON st.AccountID = c.OwnerAccountID
                WHERE " . implode(' AND ', $where) . "
                ORDER BY c.ValidTo ASC, c.CertificateID DESC";

        return paginate($sql, $params, $page, $perPage);
    }

    public static function getCertificate(int $id): ?array
    {
        $row = db_query(
            "SELECT c.*, p.ProviderName, p.ProviderCode, p.Status AS ProviderStatus,
                    " . self::certStatusExpr() . " AS EffectiveStatus
             FROM DigitalSignatureCertificate c
             JOIN DigitalSignatureProvider p ON p.ProviderID = c.ProviderID
             WHERE c.CertificateID = ?",
            [$id]
        )->fetch();
        return $row ?: null;
    }

    /** Certificates that may be used to sign right now. */
    public static function getUsableCertificates(): array
    {
        return db_query(
            "SELECT c.*, p.ProviderName,
                    " . self::certStatusExpr() . " AS EffectiveStatus
             FROM DigitalSignatureCertificate c
             JOIN DigitalSignatureProvider p ON p.ProviderID = c.ProviderID
             WHERE p.Status = 'Active' AND p.ProviderCode = ?
             HAVING EffectiveStatus = 'Active'
             ORDER BY c.CertificateAlias",
            [self::configuredProviderCode()]
        )->fetchAll();
    }

    public static function createCertificate(array $d): int
    {
        db_query(
            "INSERT INTO DigitalSignatureCertificate
                (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN,
                 KeyAlgorithm, KeySize, OwnerAccountID, ValidFrom, ValidTo, Status,
                 OrganizationName, TaxID, CertificateType, SigningPurpose, CreatedBy)
             VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
            [
                $d['ProviderID'], $d['CertificateAlias'], $d['SerialNumber'],
                $d['SubjectDN'], $d['IssuerDN'],
                $d['KeyAlgorithm'] ?: 'RSA', (int)($d['KeySize'] ?: 2048),
                $d['OwnerAccountID'] ?: null,
                $d['ValidFrom'], $d['ValidTo'],
                $d['Status'] ?? 'Active',
                $d['OrganizationName'] ?: null,
                $d['TaxID'] ?: null,
                $d['CertificateType'] ?: 'Organization (Demo)',
                $d['SigningPurpose'] ?: null,
                $d['CreatedBy'] ?? null,
            ]
        );
        return (int)get_db()->lastInsertId();
    }

    public static function updateCertificate(int $id, array $d): void
    {
        db_query(
            "UPDATE DigitalSignatureCertificate
             SET ProviderID = ?, CertificateAlias = ?, SerialNumber = ?, SubjectDN = ?, IssuerDN = ?,
                 KeyAlgorithm = ?, KeySize = ?, OwnerAccountID = ?, ValidFrom = ?, ValidTo = ?, Status = ?,
                 OrganizationName = ?, TaxID = ?, CertificateType = ?, SigningPurpose = ?
             WHERE CertificateID = ?",
            [
                $d['ProviderID'], $d['CertificateAlias'], $d['SerialNumber'],
                $d['SubjectDN'], $d['IssuerDN'],
                $d['KeyAlgorithm'] ?: 'RSA', (int)($d['KeySize'] ?: 2048),
                $d['OwnerAccountID'] ?: null,
                $d['ValidFrom'], $d['ValidTo'],
                $d['Status'] ?? 'Active',
                $d['OrganizationName'] ?: null,
                $d['TaxID'] ?: null,
                $d['CertificateType'] ?: 'Organization (Demo)',
                $d['SigningPurpose'] ?: null,
                $id,
            ]
        );
    }

    public static function setCertificateStatus(int $id, string $status): void
    {
        db_query(
            "UPDATE DigitalSignatureCertificate SET Status = ? WHERE CertificateID = ?",
            [$status, $id]
        );
    }

    public static function revokeCertificate(int $id, string $reason): void
    {
        db_query(
            "UPDATE DigitalSignatureCertificate
             SET Status = 'Revoked', RevokedAt = NOW(), RevocationReason = ?
             WHERE CertificateID = ? AND Status <> 'Revoked'",
            [$reason !== '' ? $reason : null, $id]
        );
    }

    public static function getExpiringCertificates(int $days = 30, int $limit = 8): array    {
        return db_query(
            "SELECT c.*, p.ProviderName, " . self::certStatusExpr() . " AS EffectiveStatus
             FROM DigitalSignatureCertificate c
             JOIN DigitalSignatureProvider p ON p.ProviderID = c.ProviderID
             WHERE c.Status = 'Active'
               AND p.ProviderCode = ?
               AND c.ValidTo > NOW()
               AND c.ValidTo <= DATE_ADD(NOW(), INTERVAL ? DAY)
             ORDER BY c.ValidTo ASC
             LIMIT " . (int)$limit,
            [self::configuredProviderCode(), $days]
        )->fetchAll();
    }

    /** Internal staff/admin accounts usable as certificate owners or signers. */
    public static function getInternalSignerAccounts(): array
    {
        return db_query(
            "SELECT a.AccountID, COALESCE(s.FullName, a.Email) AS Name,
                    r.RoleName, s.Position
             FROM Account a
             JOIN Role r ON r.RoleID = a.RoleID
             LEFT JOIN Staff s ON s.AccountID = a.AccountID
             WHERE a.Status = 'Active' AND r.RoleName IN ('Manager/Admin','Staff')
             ORDER BY s.FullName, a.Email"
        )->fetchAll();
    }

    // =============================================================
    // Contracts / signers available for a new request
    // =============================================================

    /**
     * Contracts the user may start a demo signing request for.
     * Only approved contracts (Approved/Active) with a current MainContract
     * version qualify — demo signing never bypasses the approval workflow.
     */
    public static function getEligibleContracts(array $user): array
    {
        $where  = ["c.Status IN ('Approved','Active')"];
        $params = [];

        if (($user['role'] ?? '') === 'staff') {
            $where[]  = 'c.OwnerStaffID = ?';
            $params[] = (string)($user['staff_id'] ?? '');
        } elseif (($user['role'] ?? '') !== 'admin') {
            return [];
        }

        $sql = "SELECT c.ContractID, c.ContractCode, c.ContractTitle, c.Status,
                       c.CounterpartyID, cp.CompanyName AS CounterpartyName,
                       d.DocumentID, v.VersionID, v.VersionNumber, v.FilePath
                FROM Contract c
                JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                JOIN Document d ON d.ContractID = c.ContractID AND d.DocumentType = 'MainContract'
                JOIN ContractVersion v ON v.DocumentID = d.DocumentID AND v.IsCurrent = 1
                WHERE " . implode(' AND ', $where) . "
                ORDER BY c.UpdatedAt DESC";
        return db_query($sql, $params)->fetchAll();
    }

    /**
     * Signer options for a contract: internal Staff/Admin accounts plus the
     * active contact accounts of that contract's counterparty.
     */
    public static function getSignerCandidates(int $contractId): array
    {
        $contract = db_query(
            "SELECT CounterpartyID FROM Contract WHERE ContractID = ?",
            [$contractId]
        )->fetch();
        if (!$contract) {
            return [];
        }

        $internal = db_query(
            "SELECT a.AccountID, COALESCE(s.FullName, a.Email) AS Name,
                    s.Position AS Title, 'internal' AS Party
             FROM Account a
             JOIN Role r ON r.RoleID = a.RoleID
             LEFT JOIN Staff s ON s.AccountID = a.AccountID
             WHERE a.Status = 'Active' AND r.RoleName IN ('Manager/Admin','Staff')
             ORDER BY s.FullName, a.Email"
        )->fetchAll();

        $external = db_query(
            "SELECT a.AccountID, COALESCE(ct.FullName, a.Email) AS Name,
                    ct.JobTitle AS Title, 'external' AS Party
             FROM Contact ct
             JOIN Account a ON a.AccountID = ct.AccountID
             WHERE ct.CounterpartyID = ? AND a.Status = 'Active'
             ORDER BY ct.IsPrimary DESC, ct.ContactID ASC",
            [(int)$contract['CounterpartyID']]
        )->fetchAll();

        return array_merge($internal, $external);
    }

    public static function getContractContext(int $contractId): ?array
    {
        $row = db_query(
            "SELECT c.ContractID, c.ContractCode, c.ContractTitle, c.Status, c.CounterpartyID,
                    cp.CompanyName AS CounterpartyName,
                    d.DocumentID, v.VersionID, v.VersionNumber, v.FilePath, v.FileHash
             FROM Contract c
             JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
             LEFT JOIN Document d ON d.ContractID = c.ContractID AND d.DocumentType = 'MainContract'
             LEFT JOIN ContractVersion v ON v.DocumentID = d.DocumentID AND v.IsCurrent = 1
             WHERE c.ContractID = ?",
            [$contractId]
        )->fetch();
        return $row ?: null;
    }

    public static function getAccount(int $accountId): ?array
    {
        $row = db_query(
            "SELECT a.AccountID, a.Email, a.Status, r.RoleName,
                    COALESCE(st.FullName, ct.FullName, a.Email) AS Name,
                    st.Position, ct.JobTitle,
                    ct.CounterpartyID
             FROM Account a
             JOIN Role r ON r.RoleID = a.RoleID
             LEFT JOIN Staff st ON st.AccountID = a.AccountID
             LEFT JOIN Contact ct ON ct.AccountID = a.AccountID
             WHERE a.AccountID = ?",
            [$accountId]
        )->fetch();
        return $row ?: null;
    }

    // =============================================================
    // Signing requests
    // =============================================================

    public static function getRequest(int $requestId, bool $forUpdate = false): ?array
    {
        $sql = "SELECT r.*,
                       c.ContractCode, c.ContractTitle, c.Status AS ContractStatus,
                       c.CounterpartyID, c.OwnerStaffID,
                       cp.CompanyName AS CounterpartyName,
                       v.VersionNumber, v.FilePath AS VersionFilePath, v.FileHash AS VersionFileHash,
                       cert.CertificateAlias, cert.SerialNumber, cert.ValidFrom AS CertValidFrom,
                       cert.ValidTo AS CertValidTo, cert.Status AS CertStatus,
                       " . self::certStatusExpr('cert') . " AS CertEffectiveStatus,
                       prov.ProviderID, prov.ProviderName, prov.Status AS ProviderStatus,
                       prov.ProviderOrganization, prov.OfficialWebsite, prov.IntegrationStatus, prov.LogoKey,
                       signer.Email AS SignerEmail,
                       COALESCE(sst.FullName, sct.FullName, signer.Email) AS SignerName,
                       COALESCE(sst.Position, sct.JobTitle, '') AS SignerTitle,
                       requester.Email AS RequesterEmail,
                       COALESCE(rst.FullName, requester.Email) AS RequesterName
                FROM DigitalSigningRequest r
                JOIN Contract c ON c.ContractID = r.ContractID
                JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                LEFT JOIN ContractVersion v ON v.VersionID = r.VersionID
                LEFT JOIN DigitalSignatureCertificate cert ON cert.CertificateID = r.CertificateID
                LEFT JOIN DigitalSignatureProvider prov ON prov.ProviderID = cert.ProviderID
                JOIN Account signer ON signer.AccountID = r.SignerAccountID
                LEFT JOIN Staff sst ON sst.AccountID = r.SignerAccountID
                LEFT JOIN Contact sct ON sct.AccountID = r.SignerAccountID
                LEFT JOIN Account requester ON requester.AccountID = r.RequestedBy
                LEFT JOIN Staff rst ON rst.AccountID = r.RequestedBy
                WHERE r.RequestID = ?" . ($forUpdate ? ' FOR UPDATE' : '');
        $row = db_query($sql, [$requestId])->fetch();
        return $row ?: null;
    }

    /**
     * Request row scoped to the user's access (or null when not allowed).
     */
    public static function getRequestForUser(int $requestId, array $user): ?array
    {
        [$scopeJoin, $scopeWhere, $scopeParams] = self::requestScope($user);
        $row = db_query(
            "SELECT r.RequestID FROM DigitalSigningRequest r
             $scopeJoin
             WHERE r.RequestID = ? AND " . $scopeWhere,
            array_merge([$requestId], $scopeParams)
        )->fetch();
        if (!$row) {
            return null;
        }
        return self::getRequest($requestId);
    }

    public static function createRequest(array $d): int
    {
        db_query(
            "INSERT INTO DigitalSigningRequest
                (RequestCode, ContractID, VersionID, DocumentID, SignerAccountID, SignerParty,
                 CertificateID, Status, HashAlgorithm, DocumentHash, HashSource,
                 SigningDeadline, ActiveRequestKey, RequestedBy, CreatedAt, UpdatedAt)
             VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,NOW(),NOW())",
            [
                $d['RequestCode'], $d['ContractID'], $d['VersionID'], $d['DocumentID'],
                $d['SignerAccountID'], $d['SignerParty'], $d['CertificateID'],
                $d['Status'], 'SHA-256', $d['DocumentHash'], $d['HashSource'],
                $d['SigningDeadline'] ?? date('Y-m-d H:i:s', strtotime('+7 days')),
                $d['ActiveRequestKey'], $d['RequestedBy'],
            ]
        );
        return (int)get_db()->lastInsertId();
    }

    /** Generate the next DSR-YYYY-NNNNN code (unique index is the final guard). */
    public static function nextRequestCode(): string
    {
        $prefix = 'DSR-' . date('Y') . '-';
        $max = db_query(
            "SELECT RequestCode FROM DigitalSigningRequest
             WHERE RequestCode LIKE ? ORDER BY RequestCode DESC LIMIT 1",
            [$prefix . '%']
        )->fetchColumn();
        $n = 1;
        if ($max) {
            $n = (int)substr((string)$max, strlen($prefix)) + 1;
        }
        return $prefix . str_pad((string)$n, 5, '0', STR_PAD_LEFT);
    }

    public static function updateRequest(int $requestId, array $fields): void
    {
        $allowed = [
            'Status', 'CertificateID', 'FailureReason', 'DecisionNote',
            'ConfirmedAt', 'CompletedAt', 'ActiveRequestKey',
        ];
        $sets = [];
        $params = [];
        foreach ($fields as $k => $v) {
            if (!in_array($k, $allowed, true)) {
                throw new InvalidArgumentException("Field not updatable: {$k}");
            }
            $sets[] = "{$k} = ?";
            $params[] = $v;
        }
        if (!$sets) {
            return;
        }
        $params[] = $requestId;
        db_query(
            "UPDATE DigitalSigningRequest SET " . implode(', ', $sets) . ", UpdatedAt = NOW()
             WHERE RequestID = ?",
            $params
        );
    }

    /**
     * @return array{rows:array,total:int,pages:int,current:int,per_page:int}
     */
    public static function getRequestsFiltered(array $user, array $filters, int $page, int $perPage): array
    {
        [$scopeJoin, $scopeWhere, $scopeParams] = self::requestScope($user);
        $where  = [$scopeWhere];
        $params = $scopeParams;

        if (!empty($filters['q'])) {
            $where[]  = '(r.RequestCode LIKE ? OR c.ContractCode LIKE ? OR c.ContractTitle LIKE ?)';
            $like     = '%' . $filters['q'] . '%';
            $params[] = $like;
            $params[] = $like;
            $params[] = $like;
        }
        if (!empty($filters['status']) && in_array($filters['status'], self::requestStatuses(), true)) {
            $where[]  = 'r.Status = ?';
            $params[] = $filters['status'];
        }
        if (!empty($filters['contract'])) {
            $where[]  = 'r.ContractID = ?';
            $params[] = (int)$filters['contract'];
        }

        $sql = "SELECT r.*, c.ContractCode, c.ContractTitle, cp.CompanyName AS CounterpartyName,
                       v.VersionNumber,
                       cert.CertificateAlias,
                       prov.ProviderID, prov.ProviderName, prov.LogoKey, prov.IntegrationStatus,
                       COALESCE(sst.FullName, sct.FullName, signer.Email) AS SignerName,
                       COALESCE(sst.Position, sct.JobTitle) AS SignerTitle,
                       rec.RecordID, rec.VerificationStatus
                FROM DigitalSigningRequest r
                JOIN Contract c ON c.ContractID = r.ContractID
                JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                LEFT JOIN ContractVersion v ON v.VersionID = r.VersionID
                LEFT JOIN DigitalSignatureCertificate cert ON cert.CertificateID = r.CertificateID
                LEFT JOIN DigitalSignatureProvider prov ON prov.ProviderID = cert.ProviderID
                JOIN Account signer ON signer.AccountID = r.SignerAccountID
                LEFT JOIN Staff sst ON sst.AccountID = r.SignerAccountID
                LEFT JOIN Contact sct ON sct.AccountID = r.SignerAccountID
                LEFT JOIN DigitalSigningRecord rec ON rec.RequestID = r.RequestID
                $scopeJoin
                WHERE " . implode(' AND ', $where) . "
                ORDER BY r.CreatedAt DESC, r.RequestID DESC";

        return paginate($sql, $params, $page, $perPage);
    }

    /** Signed requests (for the immutable history view). */
    public static function getHistoryFiltered(array $user, array $filters, int $page, int $perPage): array
    {
        [$scopeJoin, $scopeWhere, $scopeParams] = self::requestScope($user);
        $where  = [$scopeWhere, "r.Status = 'Signed'"];
        $params = $scopeParams;

        if (!empty($filters['q'])) {
            $where[]  = '(r.RequestCode LIKE ? OR c.ContractCode LIKE ? OR rec.SignerName LIKE ?)';
            $like     = '%' . $filters['q'] . '%';
            $params[] = $like;
            $params[] = $like;
            $params[] = $like;
        }
        if (!empty($filters['from'])) {
            $where[]  = 'rec.SignedAt >= ?';
            $params[] = $filters['from'] . ' 00:00:00';
        }
        if (!empty($filters['to'])) {
            $where[]  = 'rec.SignedAt <= ?';
            $params[] = $filters['to'] . ' 23:59:59';
        }

        $sql = "SELECT rec.RecordID, rec.RequestID, rec.SignedAt, rec.SignerName, rec.SignerTitle,
                       rec.DocumentHash, rec.SignatureValue, rec.VerificationStatus, rec.VerifiedAt,
                       r.RequestCode, r.ContractID, r.VersionID, r.CertificateID,
                       c.ContractCode, c.ContractTitle, cp.CompanyName AS CounterpartyName,
                       v.VersionNumber, cert.CertificateAlias, prov.ProviderName
                FROM DigitalSigningRecord rec
                JOIN DigitalSigningRequest r ON r.RequestID = rec.RequestID
                JOIN Contract c ON c.ContractID = r.ContractID
                JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                LEFT JOIN ContractVersion v ON v.VersionID = r.VersionID
                LEFT JOIN DigitalSignatureCertificate cert ON cert.CertificateID = rec.CertificateID
                LEFT JOIN DigitalSignatureProvider prov ON prov.ProviderID = cert.ProviderID
                $scopeJoin
                WHERE " . implode(' AND ', $where) . "
                ORDER BY rec.SignedAt DESC, rec.RecordID DESC";

        return paginate($sql, $params, $page, $perPage);
    }

    public static function getRecordByRequest(int $requestId): ?array
    {
        $row = db_query("SELECT * FROM DigitalSigningRecord WHERE RequestID = ?", [$requestId])->fetch();
        return $row ?: null;
    }

    public static function getRecord(int $recordId): ?array
    {
        $row = db_query("SELECT * FROM DigitalSigningRecord WHERE RecordID = ?", [$recordId])->fetch();
        return $row ?: null;
    }

    public static function createRecord(array $d): int
    {
        db_query(
            "INSERT INTO DigitalSigningRecord
                (RequestID, CertificateID, SignerAccountID, SignerName, SignerTitle, SignerRole,
                 SignedAt, DocumentHash, SignatureValue, Algorithm, ArtifactPath, ArtifactHash,
                 VerificationStatus, VerifiedAt, CreatedAt)
             VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,NOW())",
            [
                $d['RequestID'], $d['CertificateID'], $d['SignerAccountID'],
                $d['SignerName'], $d['SignerTitle'] ?: null, $d['SignerRole'] ?: null,
                $d['SignedAt'], $d['DocumentHash'], $d['SignatureValue'], 'SHA-256',
                $d['ArtifactPath'], $d['ArtifactHash'],
                $d['VerificationStatus'] ?? 'Integrity Verified (Demo)',
                $d['VerifiedAt'] ?? $d['SignedAt'],
            ]
        );
        return (int)get_db()->lastInsertId();
    }

    public static function updateRecordVerification(int $recordId, string $status): void
    {
        db_query(
            "UPDATE DigitalSigningRecord SET VerificationStatus = ?, VerifiedAt = NOW() WHERE RecordID = ?",
            [$status, $recordId]
        );
    }

    // =============================================================
    // Dashboard aggregates
    // =============================================================

    public static function getKpis(array $user): array
    {
        [$scopeJoin, $scopeWhere, $params] = self::requestScope($user);
        $row = db_query(
            "SELECT COUNT(*) AS TotalRequests,
                    COALESCE(SUM(r.Status IN ('Pending','AwaitingConfirmation')),0) AS Awaiting,
                    COALESCE(SUM(r.Status = 'Processing'),0) AS Processing,
                    COALESCE(SUM(r.Status IN ('Pending','AwaitingConfirmation','Processing')),0) AS Pending,
                    COALESCE(SUM(r.Status = 'Signed'),0) AS Signed,
                    COALESCE(SUM(r.Status IN ('Rejected','Failed','Cancelled')),0) AS Unsuccessful
             FROM DigitalSigningRequest r
             $scopeJoin
             WHERE $scopeWhere",
            $params
        )->fetch();

        $providerCount = (int) db_query(
            "SELECT COUNT(*) FROM DigitalSignatureProvider WHERE ProviderCode = ?",
            [self::configuredProviderCode()]
        )->fetchColumn();

        $configuredProviderId = self::getConfiguredProviderId();
        $rowC = db_query(
            "SELECT COUNT(*) AS CertTotal,
                    COALESCE(SUM(EffectiveStatus = 'Active'),0) AS CertActive,
                    COALESCE(SUM(EffectiveStatus = 'ExpiringSoon'),0) AS CertExpiring,
                    COALESCE(SUM(EffectiveStatus = 'PendingActivation'),0) AS CertPending
             FROM (
                SELECT " . self::certStatusExpr() . " AS EffectiveStatus
                FROM DigitalSignatureCertificate c
                WHERE c.ProviderID = ?
             ) x",
            [$configuredProviderId]
        )->fetch();

        return [
            'TotalProviders' => $providerCount,
            'TotalRequests' => (int)$row['TotalRequests'],
            'Awaiting'      => (int)$row['Awaiting'],
            'Processing'    => (int)$row['Processing'],
            'Pending'       => (int)$row['Pending'],
            'Signed'        => (int)$row['Signed'],
            'Unsuccessful'  => (int)$row['Unsuccessful'],
            'CertTotal'     => (int)$rowC['CertTotal'],
            'CertActive'    => (int)$rowC['CertActive'],
            'CertExpiring'  => (int)$rowC['CertExpiring'],
            'CertPending'   => (int)$rowC['CertPending'],
        ];
    }

    /**
     * Position of a request within the signing sequence of one contract
     * version (ordered by creation time). Used on the request detail page.
     *
     * @return array{position:int,total:int}
     */
    public static function getRequestSequenceInfo(int $contractId, ?int $versionId, int $requestId): array
    {
        $rows = db_query(
            "SELECT RequestID FROM DigitalSigningRequest
             WHERE ContractID = ? AND VersionID <=> ?
             ORDER BY CreatedAt ASC, RequestID ASC",
            [$contractId, $versionId]
        )->fetchAll(PDO::FETCH_COLUMN);
        $total = count($rows);
        $pos = 0;
        foreach ($rows as $i => $id) {
            if ((int)$id === $requestId) {
                $pos = $i + 1;
                break;
            }
        }
        return ['position' => $pos, 'total' => max($total, 1)];
    }

    /**
     * Last $days days of signing activity (signed vs unsuccessful).
     *
     * @return array{dates:string[], signed:int[], unsuccessful:int[]}
     */
    public static function getActivitySeries(array $user, int $days = 30): array
    {
        [$scopeJoin, $scopeWhere, $params] = self::requestScope($user);

        $signed = db_query(
            "SELECT DATE(rec.SignedAt) AS d, COUNT(*) AS n
             FROM DigitalSigningRecord rec
             JOIN DigitalSigningRequest r ON r.RequestID = rec.RequestID
             $scopeJoin
             WHERE $scopeWhere AND rec.SignedAt >= DATE_SUB(CURDATE(), INTERVAL ? DAY)
             GROUP BY DATE(rec.SignedAt)",
            array_merge($params, [$days])
        )->fetchAll();

        $unsuccessful = db_query(
            "SELECT DATE(r.UpdatedAt) AS d, COUNT(*) AS n
             FROM DigitalSigningRequest r
             $scopeJoin
             WHERE $scopeWhere AND r.Status IN ('Rejected','Failed','Cancelled')
               AND r.UpdatedAt >= DATE_SUB(CURDATE(), INTERVAL ? DAY)
             GROUP BY DATE(r.UpdatedAt)",
            array_merge($params, [$days])
        )->fetchAll();

        $signedMap = [];
        foreach ($signed as $r) {
            $signedMap[(string)$r['d']] = (int)$r['n'];
        }
        $unsMap = [];
        foreach ($unsuccessful as $r) {
            $unsMap[(string)$r['d']] = (int)$r['n'];
        }

        $dates = $signedSeries = $unsSeries = [];
        for ($i = $days; $i >= 0; $i--) {
            $d = date('Y-m-d', strtotime("-{$i} day"));
            $dates[]       = $d;
            $signedSeries[] = $signedMap[$d] ?? 0;
            $unsSeries[]    = $unsMap[$d] ?? 0;
        }
        return ['dates' => $dates, 'signed' => $signedSeries, 'unsuccessful' => $unsSeries];
    }

    public static function getRecentRequests(array $user, int $limit = 6): array
    {
        [$scopeJoin, $scopeWhere, $params] = self::requestScope($user);
        return db_query(
            "SELECT r.*, c.ContractCode, c.ContractTitle,
                    COALESCE(sst.FullName, sct.FullName, signer.Email) AS SignerName,
                    prov.ProviderName, prov.LogoKey
             FROM DigitalSigningRequest r
             JOIN Contract c ON c.ContractID = r.ContractID
             JOIN Account signer ON signer.AccountID = r.SignerAccountID
             LEFT JOIN Staff sst ON sst.AccountID = r.SignerAccountID
             LEFT JOIN Contact sct ON sct.AccountID = r.SignerAccountID
             LEFT JOIN DigitalSignatureCertificate cert ON cert.CertificateID = r.CertificateID
             LEFT JOIN DigitalSignatureProvider prov ON prov.ProviderID = cert.ProviderID
             $scopeJoin
             WHERE $scopeWhere
             ORDER BY r.CreatedAt DESC, r.RequestID DESC
             LIMIT " . (int)$limit,
            $params
        )->fetchAll();
    }

    /** Status counts for the overview status mix. */
    public static function getStatusCounts(array $user): array
    {
        [$scopeJoin, $scopeWhere, $params] = self::requestScope($user);
        $rows = db_query(
            "SELECT r.Status, COUNT(*) AS n
             FROM DigitalSigningRequest r
             $scopeJoin
             WHERE $scopeWhere
             GROUP BY r.Status",
            $params
        )->fetchAll();
        $out = [];
        foreach (self::requestStatuses() as $s) {
            $out[$s] = 0;
        }
        foreach ($rows as $r) {
            $out[(string)$r['Status']] = (int)$r['n'];
        }
        return $out;
    }

    /** Activity log for a request (from the shared AuditLog table). */
    public static function getRequestAuditTrail(int $requestId, int $limit = 30): array
    {
        return db_query(
            "SELECT al.*, COALESCE(st.FullName, a.Email) AS ActorName
             FROM AuditLog al
             LEFT JOIN Account a ON a.AccountID = al.AccountID
             LEFT JOIN Staff st ON st.AccountID = al.AccountID
             WHERE al.EntityName = 'DigitalSigningRequest' AND al.EntityID = ?
             ORDER BY al.AuditLogID DESC
             LIMIT " . (int)$limit,
            [$requestId]
        )->fetchAll();
    }

    public static function requestStatuses(): array
    {
        return ['Pending', 'AwaitingConfirmation', 'Processing', 'Signed', 'Rejected', 'Failed', 'Cancelled'];
    }
}
