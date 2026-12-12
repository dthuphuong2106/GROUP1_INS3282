-- ============================================================
-- VINAMILK CLM — Migration 002: Digital Signature Workflow
-- Safe to run more than once (CREATE TABLE IF NOT EXISTS).
-- The Contract.Status CHECK extension is applied conditionally at the
-- end of this file with MariaDB-safe dynamic SQL (MariaDB has no
-- "DROP CONSTRAINT IF EXISTS" syntax). setup_signature_tables.php
-- applies the same extension and skips it when already present.
--
-- Design notes
-- ------------
-- * ContractSignature holds ONE signing round for ONE finalized
--   contract version. Both confirmations are bound to the same
--   VersionID + SHA-256 content hash, which is what guarantees
--   that both parties signed exactly the same document.
-- * ContractSignatureEvent is an append-only, hash-chained audit
--   trail. Each row's EventHash = SHA-256(prevHash + payload), so
--   tampering with or deleting history breaks the chain and is
--   detectable via SignatureService::verifyEventChain().
-- * SignedVersionKey is a regular column maintained by the backend
--   (SignatureModel::signedVersionKey) with a UNIQUE index so the
--   database itself refuses a second Signed row for the same
--   contract version (see requirement: signing cannot complete
--   twice for the same version). It is NOT a generated column:
--   MariaDB refuses a GENERATED ALWAYS AS expression that reads
--   ContractID / VersionID because both are part of foreign keys
--   with cascading actions (error 1901). The value format is
--   '<ContractID>:<VersionID>' while WorkflowStatus = 'Signed',
--   NULL for every other state.
-- ============================================================

USE vinamilk_clm;

CREATE TABLE IF NOT EXISTS ContractSignature (
    SignatureID            INT NOT NULL AUTO_INCREMENT,
    ContractID             INT NOT NULL,
    DocumentID             INT NULL,
    VersionID              INT NULL,
    ContractVersionNumber  INT NULL,
    WorkflowStatus         VARCHAR(24) NOT NULL DEFAULT 'PendingExternal',

    ExternalAccountID      INT NULL,
    ExternalStatus         VARCHAR(24) NOT NULL DEFAULT 'Pending',
    ExternalConfirmedAt    DATETIME NULL,
    ExternalNote           TEXT NULL,

    AdminAccountID         INT NULL,
    AdminStatus            VARCHAR(24) NOT NULL DEFAULT 'Pending',
    AdminConfirmedAt       DATETIME NULL,
    AdminNote              TEXT NULL,

    DocumentHash           CHAR(64) NOT NULL,
    SignatureReference     VARCHAR(64) NULL,
    Provider               VARCHAR(32) NOT NULL DEFAULT 'internal',
    ProviderStatus         VARCHAR(32) NULL,

    SignedFilePath         VARCHAR(500) NULL,
    SignedFileHash         CHAR(64) NULL,
    SignedAt               DATETIME NULL,

    InitiatedBy            INT NULL,
    InitiatedAt            DATETIME NULL,
    CompletedAt            DATETIME NULL,
    FailureReason          TEXT NULL,

    CreatedAt              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                                    ON UPDATE CURRENT_TIMESTAMP,

    -- Regular column (not GENERATED): written explicitly by the backend.
    -- Format: '<ContractID>:<VersionID>' for Signed rounds, NULL otherwise.
    SignedVersionKey       VARCHAR(40) NULL,

    CONSTRAINT pk_contractsignature PRIMARY KEY (SignatureID),
    CONSTRAINT uq_signature_signed_version UNIQUE (SignedVersionKey),

    CONSTRAINT fk_signature_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_signature_document FOREIGN KEY (DocumentID)
        REFERENCES Document (DocumentID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_signature_version FOREIGN KEY (VersionID)
        REFERENCES ContractVersion (VersionID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_signature_external FOREIGN KEY (ExternalAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_signature_admin FOREIGN KEY (AdminAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_signature_initiator FOREIGN KEY (InitiatedBy)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,

    KEY idx_signature_contract (ContractID, WorkflowStatus),
    KEY idx_signature_version  (VersionID)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS ContractSignatureEvent (
    EventID         BIGINT NOT NULL AUTO_INCREMENT,
    SignatureID     INT NOT NULL,
    ContractID      INT NOT NULL,
    EventType       VARCHAR(48) NOT NULL,
    ActorAccountID  INT NULL,
    ActorRole       VARCHAR(20) NULL,
    Description     VARCHAR(500) NULL,
    Details         JSON NULL,
    PrevHash        CHAR(64) NULL,
    EventHash       CHAR(64) NOT NULL,
    CreatedAt       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_signature_event PRIMARY KEY (EventID),
    CONSTRAINT fk_sigevent_signature FOREIGN KEY (SignatureID)
        REFERENCES ContractSignature (SignatureID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_sigevent_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_sigevent_actor FOREIGN KEY (ActorAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,

    KEY idx_sigevent_signature (SignatureID, EventID)
) ENGINE=InnoDB;


-- ============================================================
-- ContractSignatureAuthorization
-- ------------------------------------------------------------
-- Explicit, per-party consent to apply an electronic signature.
-- One row per (contract, party, content hash). The hash binds the
-- authorization to the exact contract content the party reviewed,
-- so editing / regenerating the content silently invalidates it
-- (the stored hash no longer matches). This is what allows the
-- system to sign AUTOMATICALLY once the official contract is
-- finalized, without asking either party to click "sign" again.
-- Safe to run more than once.
-- ============================================================

CREATE TABLE IF NOT EXISTS ContractSignatureAuthorization (
    AuthorizationID  INT NOT NULL AUTO_INCREMENT,
    ContractID       INT NOT NULL,
    ContentID        INT NULL,
    Party            VARCHAR(16) NOT NULL,          -- 'admin' | 'external'
    AccountID        INT NULL,
    SignerName       VARCHAR(200) NOT NULL,
    SignerTitle      VARCHAR(200) NULL,
    ConsentText      VARCHAR(500) NOT NULL,
    ContentHash      CHAR(64) NOT NULL,
    AuthorizedAt     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    RevokedAt        DATETIME NULL,

    CONSTRAINT pk_contractsig_auth PRIMARY KEY (AuthorizationID),
    CONSTRAINT uq_sig_auth_party_hash UNIQUE (ContractID, Party, ContentHash),
    CONSTRAINT fk_sig_auth_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_sig_auth_account FOREIGN KEY (AccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,

    KEY idx_sig_auth_contract (ContractID, Party)
) ENGINE=InnoDB;

-- ============================================================
-- Contract.Status must accept the new terminal 'Signed' state.
-- Conditional + idempotent: adds the constraint when missing and
-- rebuilds it only when 'Signed' is absent. DROP + ADD happen in a
-- single ALTER so a failure leaves the existing constraint intact.
-- ============================================================

SET @ck_has_signed := (
    SELECT COUNT(*) FROM information_schema.CHECK_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE()
      AND TABLE_NAME = 'Contract'
      AND CONSTRAINT_NAME = 'ck_contract_status'
      AND CHECK_CLAUSE LIKE '%Signed%'
);

SET @ck_exists := (
    SELECT COUNT(*) FROM information_schema.CHECK_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE()
      AND TABLE_NAME = 'Contract'
      AND CONSTRAINT_NAME = 'ck_contract_status'
);

SET @ck_sql := IF(@ck_has_signed > 0,
    'DO 0',
    IF(@ck_exists > 0,
        'ALTER TABLE Contract DROP CONSTRAINT ck_contract_status, ADD CONSTRAINT ck_contract_status CHECK (Status IN (''Draft'',''PendingReview'',''PendingApproval'',''RevisionRequested'',''Approved'',''Active'',''Closed'',''Signed''))',
        'ALTER TABLE Contract ADD CONSTRAINT ck_contract_status CHECK (Status IN (''Draft'',''PendingReview'',''PendingApproval'',''RevisionRequested'',''Approved'',''Active'',''Closed'',''Signed''))'
    )
);

PREPARE ck_stmt FROM @ck_sql;
EXECUTE ck_stmt;
DEALLOCATE PREPARE ck_stmt;
