<?php
/**
 * SignatureModel
 *
 * Data access for the digital signature workflow:
 *   ContractSignature       — one signing round for one contract version
 *   ContractSignatureEvent  — append-only, hash-chained audit trail
 */

class SignatureModel
{
    /** Workflow states that hold the contract content locked. */
    public const ACTIVE_STATES = ['PendingAuthorization', 'PendingExternal', 'PendingAdmin', 'BothConfirmed', 'Signing'];

    private const BASE_SELECT = "
        SELECT s.*,
               c.ContractCode, c.ContractTitle, c.ContractValue, c.Currency,
               c.StartDate, c.EndDate, c.Summary, c.Status AS ContractStatus,
               c.CounterpartyID, c.OwnerStaffID, c.ContractTypeID, c.DepartmentID,
               ct.TypeName, d.DepartmentName,
               cp.CompanyName AS CounterpartyName, cp.CounterpartyCode,
               cp.LegalRepresentative, cp.Email AS CounterpartyEmail,
               doc.DocumentName,
               cv.VersionNumber AS SigningVersionNumber, cv.FilePath AS SigningFilePath,
               COALESCE(xs.FullName, xc.FullName, xa.Email) AS ExternalName,
               xc.JobTitle AS ExternalTitle, xa.Email AS ExternalEmail,
               ast.FullName AS AdminName, aa.Email AS AdminEmail
        FROM ContractSignature s
        JOIN Contract c            ON c.ContractID = s.ContractID
        JOIN ContractType ct       ON ct.ContractTypeID = c.ContractTypeID
        JOIN Department d          ON d.DepartmentID = c.DepartmentID
        JOIN Counterparty cp       ON cp.CounterpartyID = c.CounterpartyID
        LEFT JOIN Document doc     ON doc.DocumentID = s.DocumentID
        LEFT JOIN ContractVersion cv ON cv.VersionID = s.VersionID
        LEFT JOIN Account xa       ON xa.AccountID = s.ExternalAccountID
        LEFT JOIN Staff xs         ON xs.AccountID = s.ExternalAccountID
        LEFT JOIN Contact xc       ON xc.AccountID = s.ExternalAccountID
        LEFT JOIN Account aa       ON aa.AccountID = s.AdminAccountID
        LEFT JOIN Staff ast        ON ast.AccountID = s.AdminAccountID
    ";

    public static function getById(int $signatureId, bool $forUpdate = false): ?array
    {
        $sql = self::BASE_SELECT . " WHERE s.SignatureID = ?" . ($forUpdate ? ' FOR UPDATE' : '');
        $row = db_query($sql, [$signatureId])->fetch();
        return $row ?: null;
    }

    public static function getLatestForContract(int $contractId): ?array
    {
        $row = db_query(
            self::BASE_SELECT . " WHERE s.ContractID = ? ORDER BY s.SignatureID DESC LIMIT 1",
            [$contractId]
        )->fetch();
        return $row ?: null;
    }

    /** @return array<int,array> */
    public static function getEvents(int $signatureId): array
    {
        return db_query(
            "SELECT e.*, COALESCE(st.FullName, ct.FullName, a.Email) AS ActorName
             FROM ContractSignatureEvent e
             LEFT JOIN Account a  ON a.AccountID = e.ActorAccountID
             LEFT JOIN Staff   st ON st.AccountID = e.ActorAccountID
             LEFT JOIN Contact ct ON ct.AccountID = e.ActorAccountID
             WHERE e.SignatureID = ?
             ORDER BY e.EventID ASC",
            [$signatureId]
        )->fetchAll();
    }

    /**
     * The current MainContract document and its current version.
     */
    public static function getMainContractVersion(int $contractId): ?array
    {
        $row = db_query(
            "SELECT d.DocumentID, d.DocumentName, d.IsVisibleToPartner,
                    v.VersionID, v.VersionNumber, v.FilePath, v.FileHash, v.UploadedAt
             FROM Document d
             LEFT JOIN ContractVersion v
                    ON v.DocumentID = d.DocumentID AND v.IsCurrent = 1
             WHERE d.ContractID = ? AND d.DocumentType = 'MainContract'
             ORDER BY d.DocumentID ASC
             LIMIT 1",
            [$contractId]
        )->fetch();
        return $row ?: null;
    }

    public static function getCounterparty(int $counterpartyId): ?array
    {
        $row = db_query(
            "SELECT CounterpartyID, CounterpartyCode, CompanyName, LegalRepresentative, Email
             FROM Counterparty WHERE CounterpartyID = ?",
            [$counterpartyId]
        )->fetch();
        return $row ?: null;
    }

    /** @return array<int,array{AccountID:int,Name:string}> */
    public static function getActiveContactAccounts(int $counterpartyId): array
    {
        return db_query(
            "SELECT a.AccountID, COALESCE(ct.FullName, a.Email) AS Name, ct.FullName, ct.JobTitle
             FROM Contact ct
             JOIN Account a ON a.AccountID = ct.AccountID
             WHERE ct.CounterpartyID = ? AND a.Status = 'Active'
             ORDER BY ct.IsPrimary DESC, ct.ContactID ASC",
            [$counterpartyId]
        )->fetchAll();
    }

    public static function getPrimaryContactAccount(int $counterpartyId): ?int
    {
        $id = db_query(
            "SELECT ct.AccountID
             FROM Contact ct
             JOIN Account a ON a.AccountID = ct.AccountID
             WHERE ct.CounterpartyID = ? AND a.Status = 'Active'
             ORDER BY ct.IsPrimary DESC, ct.ContactID ASC
             LIMIT 1",
            [$counterpartyId]
        )->fetchColumn();
        return $id ? (int)$id : null;
    }

    public static function externalAccountMatchesCounterparty(int $accountId, int $counterpartyId): bool
    {
        return (bool) db_query(
            "SELECT 1 FROM Contact WHERE AccountID = ? AND CounterpartyID = ? LIMIT 1",
            [$accountId, $counterpartyId]
        )->fetchColumn();
    }

    /** @return int[] active Manager/Admin account ids */
    public static function getActiveAdminAccounts(): array
    {
        return array_map('intval', db_query(
            "SELECT a.AccountID FROM Account a
             JOIN Role r ON r.RoleID = a.RoleID
             WHERE r.RoleName = 'Manager/Admin' AND a.Status = 'Active'"
        )->fetchAll(PDO::FETCH_COLUMN));
    }

    public static function isContentLocked(int $contractId): bool
    {
        if (!db_table_exists('ContractSignature')) {
            return false;
        }
        $ph = implode(',', array_fill(0, count(self::ACTIVE_STATES), '?'));
        $params = array_merge([$contractId], self::ACTIVE_STATES);
        return (bool) db_query(
            "SELECT 1 FROM ContractSignature
             WHERE ContractID = ? AND WorkflowStatus IN ($ph) LIMIT 1",
            $params
        )->fetchColumn();
    }

    public static function hasActiveSignature(int $contractId): bool
    {
        return self::isContentLocked($contractId);
    }

    public static function hasSignedVersion(int $contractId, int $versionId): bool
    {
        if (!db_table_exists('ContractSignature')) {
            return false;
        }
        return (bool) db_query(
            "SELECT 1 FROM ContractSignature
             WHERE ContractID = ? AND VersionID = ? AND WorkflowStatus = 'Signed' LIMIT 1",
            [$contractId, $versionId]
        )->fetchColumn();
    }

    // -------------------------------------------------------------
    // Writes
    // -------------------------------------------------------------

    /**
     * Value of the UNIQUE SignedVersionKey column.
     *
     * Format (identical to the original generated-column expression):
     *   "<ContractID>:<VersionID>"
     *
     * Only Signed rounds carry a value; every other state stores NULL so the
     * UNIQUE index permits multiple open/rejected rounds while still refusing
     * a second Signed row for the same contract version. The database no
     * longer derives this value (MariaDB error 1901), so every write goes
     * through this helper.
     */
    public static function signedVersionKey(int $contractId, ?int $versionId): string
    {
        if ($contractId <= 0) {
            throw new InvalidArgumentException(
                'A valid ContractID is required to generate SignedVersionKey.'
            );
        }
        if ($versionId === null || $versionId <= 0) {
            throw new InvalidArgumentException(
                'A valid contract VersionID is required to generate SignedVersionKey.'
            );
        }
        return $contractId . ':' . $versionId;
    }

    public static function createSignature(array $d): int
    {
        $contractId = (int)($d['ContractID'] ?? 0);
        if ($contractId <= 0) {
            throw new InvalidArgumentException('ContractID is required to create a signature record.');
        }
        $status = (string)($d['WorkflowStatus'] ?? 'PendingExternal');
        $versionId = isset($d['VersionID']) ? (int)$d['VersionID'] : null;
        $signedVersionKey = $status === 'Signed'
            ? self::signedVersionKey($contractId, $versionId)
            : null;

        db_query(
            "INSERT INTO ContractSignature
                (ContractID, DocumentID, VersionID, ContractVersionNumber, WorkflowStatus,
                 ExternalAccountID, ExternalStatus, AdminStatus, DocumentHash,
                 Provider, InitiatedBy, SignedVersionKey, InitiatedAt, CreatedAt, UpdatedAt)
             VALUES (?,?,?,?,?,?,?,?,?,?,?,?,NOW(),NOW(),NOW())",
            [
                $contractId,
                $d['DocumentID'] ?? null,
                $versionId,
                $d['ContractVersionNumber'] ?? null,
                $status,
                $d['ExternalAccountID'] ?? null,
                $d['ExternalStatus'] ?? 'Pending',
                $d['AdminStatus'] ?? 'Pending',
                $d['DocumentHash'],
                $d['Provider'] ?? 'internal',
                $d['InitiatedBy'] ?? null,
                $signedVersionKey,
            ]
        );
        return (int)get_db()->lastInsertId();
    }

    private const UPDATABLE = [
        'ExternalAccountID', 'ExternalStatus', 'ExternalConfirmedAt', 'ExternalNote',
        'AdminAccountID', 'AdminStatus', 'AdminConfirmedAt', 'AdminNote',
        'WorkflowStatus', 'SignatureReference', 'Provider', 'ProviderStatus',
        'SignedFilePath', 'SignedFileHash', 'SignedAt', 'CompletedAt', 'FailureReason',
        'SignedVersionKey',
    ];

    public static function updateSignature(int $signatureId, array $fields): void
    {
        // SignedVersionKey is always derived here, never trusted from callers.
        unset($fields['SignedVersionKey']);
        if (array_key_exists('WorkflowStatus', $fields)) {
            if ((string)$fields['WorkflowStatus'] === 'Signed') {
                $row = db_query(
                    "SELECT ContractID, VersionID FROM ContractSignature WHERE SignatureID = ?",
                    [$signatureId]
                )->fetch();
                if (!$row) {
                    throw new InvalidArgumentException(
                        "Signature record not found: {$signatureId}"
                    );
                }
                $fields['SignedVersionKey'] = self::signedVersionKey(
                    (int)$row['ContractID'],
                    $row['VersionID'] !== null ? (int)$row['VersionID'] : null
                );
            } else {
                // Leaving (or never reaching) the Signed state clears the key.
                $fields['SignedVersionKey'] = null;
            }
        }

        $sets = [];
        $params = [];
        foreach ($fields as $k => $v) {
            if (!in_array($k, self::UPDATABLE, true)) {
                throw new InvalidArgumentException("Field not updatable: {$k}");
            }
            $sets[] = "{$k} = ?";
            $params[] = $v;
        }
        if (!$sets) return;
        $params[] = $signatureId;
        db_query(
            "UPDATE ContractSignature SET " . implode(', ', $sets) . ", UpdatedAt = NOW()
             WHERE SignatureID = ?",
            $params
        );
    }

    /**
     * Append an event to the hash-chained audit trail.
     * Caller must supply the already-computed $eventHash.
     */
    public static function insertEvent(
        int $signatureId, int $contractId, string $eventType,
        ?int $actorAccountId, ?string $actorRole, ?string $description,
        ?string $detailsJson, ?string $prevHash, string $eventHash, string $createdAt
    ): void {
        db_query(
            "INSERT INTO ContractSignatureEvent
                (SignatureID, ContractID, EventType, ActorAccountID, ActorRole,
                 Description, Details, PrevHash, EventHash, CreatedAt)
             VALUES (?,?,?,?,?,?,?,?,?,?)",
            [
                $signatureId, $contractId, $eventType, $actorAccountId, $actorRole,
                $description, $detailsJson, $prevHash, $eventHash, $createdAt,
            ]
        );
    }

    public static function lastEventHash(int $signatureId): ?string
    {
        $hash = db_query(
            "SELECT EventHash FROM ContractSignatureEvent
             WHERE SignatureID = ? ORDER BY EventID DESC LIMIT 1",
            [$signatureId]
        )->fetchColumn();
        return $hash ?: null;
    }

    /** @return array<int,array> raw event rows for chain verification */
    public static function getRawEvents(int $signatureId): array
    {
        return db_query(
            "SELECT EventID, SignatureID, ContractID, EventType, ActorAccountID, ActorRole,
                    Description, Details, PrevHash, EventHash, CreatedAt
             FROM ContractSignatureEvent WHERE SignatureID = ? ORDER BY EventID ASC",
            [$signatureId]
        )->fetchAll();
    }

    // -------------------------------------------------------------
    // Signing authorizations (explicit per-party consent)
    // -------------------------------------------------------------

    public static function saveAuthorization(array $d): void
    {
        db_query(
            "INSERT INTO ContractSignatureAuthorization
                (ContractID, ContentID, Party, AccountID, SignerName, SignerTitle,
                 ConsentText, ContentHash, AuthorizedAt, RevokedAt)
             VALUES (?,?,?,?,?,?,?,?,NOW(),NULL)
             ON DUPLICATE KEY UPDATE
                ContentID   = VALUES(ContentID),
                AccountID   = VALUES(AccountID),
                SignerName  = VALUES(SignerName),
                SignerTitle = VALUES(SignerTitle),
                ConsentText = VALUES(ConsentText),
                AuthorizedAt = NOW(),
                RevokedAt   = NULL",
            [
                $d['ContractID'],
                $d['ContentID'] ?? null,
                $d['Party'],
                $d['AccountID'] ?? null,
                $d['SignerName'],
                $d['SignerTitle'] ?? null,
                $d['ConsentText'],
                $d['ContentHash'],
            ]
        );
    }

    /** Newest non-revoked authorization for a party. */
    public static function getActiveAuthorization(int $contractId, string $party): ?array
    {
        $row = db_query(
            "SELECT * FROM ContractSignatureAuthorization
             WHERE ContractID = ? AND Party = ? AND RevokedAt IS NULL
             ORDER BY AuthorizationID DESC LIMIT 1",
            [$contractId, $party]
        )->fetch();
        return $row ?: null;
    }

    /** @return array<int,array> newest first (includes revoked rows for history) */
    public static function getAuthorizationsForContract(int $contractId): array
    {
        return db_query(
            "SELECT * FROM ContractSignatureAuthorization
             WHERE ContractID = ? ORDER BY AuthorizationID DESC",
            [$contractId]
        )->fetchAll();
    }

    public static function revokeAuthorizations(int $contractId): void
    {
        db_query(
            "UPDATE ContractSignatureAuthorization SET RevokedAt = NOW()
             WHERE ContractID = ? AND RevokedAt IS NULL",
            [$contractId]
        );
    }

    /** Resolve an account display name + role label for PDF/text output. */
    public static function getAccountIdentity(int $accountId): array
    {
        $row = db_query(
            "SELECT a.AccountID, a.Email, r.RoleName,
                    COALESCE(st.FullName, ct.FullName, a.Email) AS Name,
                    st.Position, ct.JobTitle, ct.FullName AS ContactName
             FROM Account a
             JOIN Role r        ON r.RoleID = a.RoleID
             LEFT JOIN Staff st ON st.AccountID = a.AccountID
             LEFT JOIN Contact ct ON ct.AccountID = a.AccountID
             WHERE a.AccountID = ?",
            [$accountId]
        )->fetch();
        return $row ?: ['AccountID' => $accountId, 'Name' => 'Unknown', 'RoleName' => '', 'Email' => ''];
    }
}
