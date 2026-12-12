-- ============================================================
-- VINAMILK CLM — Migration 007: Digital Signature Management (DEMO)
-- ------------------------------------------------------------
-- DEMO / SIMULATION ONLY. Nothing in this module creates a real
-- PKI signature, contacts a real CA, or stores private keys,
-- passwords or OTPs. Completed requests are labelled
-- "Signed (Demo)" and never change Contract.Status.
--
-- Non-destructive and idempotent: every statement is either
-- CREATE TABLE IF NOT EXISTS or INSERT IGNORE. There are no
-- DROP / TRUNCATE / DELETE statements.
--
-- Rollback (manual, only if the demo module must be removed):
--   DROP TABLE IF EXISTS DigitalSigningRecord;
--   DROP TABLE IF EXISTS DigitalSigningRequest;
--   DROP TABLE IF EXISTS DigitalSignatureCertificate;
--   DROP TABLE IF EXISTS DigitalSignatureProvider;
--   (No changes are made to Contract or to the existing
--    ContractSignature* tables, so no rollback is needed there.)
-- ============================================================

USE vinamilk_clm;

-- ------------------------------------------------------------
-- 1. Providers (demo CA providers)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS DigitalSignatureProvider (
    ProviderID      INT NOT NULL AUTO_INCREMENT,
    ProviderCode    VARCHAR(32)  NOT NULL,
    ProviderName    VARCHAR(120) NOT NULL,
    ProviderType    VARCHAR(60)  NOT NULL DEFAULT 'Remote CA (Demo)',
    EndpointURL     VARCHAR(255) NULL,
    Description     TEXT NULL,
    IsDemo          TINYINT(1) NOT NULL DEFAULT 1,
    Status          VARCHAR(16) NOT NULL DEFAULT 'Active',
    CreatedBy       INT NULL,
    CreatedAt       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                             ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_dsig_provider PRIMARY KEY (ProviderID),
    CONSTRAINT uq_dsig_provider_code UNIQUE (ProviderCode),
    CONSTRAINT fk_dsig_provider_creator FOREIGN KEY (CreatedBy)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. Certificates (demo certificates; no private keys stored)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS DigitalSignatureCertificate (
    CertificateID   INT NOT NULL AUTO_INCREMENT,
    ProviderID      INT NOT NULL,
    CertificateAlias VARCHAR(120) NOT NULL,
    SerialNumber    VARCHAR(120) NOT NULL,
    SubjectDN       VARCHAR(255) NOT NULL,
    IssuerDN        VARCHAR(255) NOT NULL,
    KeyAlgorithm    VARCHAR(24)  NOT NULL DEFAULT 'RSA',
    KeySize         INT          NOT NULL DEFAULT 2048,
    OwnerAccountID  INT NULL,
    ValidFrom       DATETIME NOT NULL,
    ValidTo         DATETIME NOT NULL,
    -- Stored lifecycle: Active | Inactive | Revoked.
    -- ExpiringSoon / Expired are derived from ValidTo at runtime.
    Status          VARCHAR(16) NOT NULL DEFAULT 'Active',
    RevokedAt       DATETIME NULL,
    RevocationReason VARCHAR(255) NULL,
    CreatedBy       INT NULL,
    CreatedAt       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                             ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_dsig_certificate PRIMARY KEY (CertificateID),
    CONSTRAINT uq_dsig_certificate_serial UNIQUE (SerialNumber),
    CONSTRAINT fk_dsig_cert_provider FOREIGN KEY (ProviderID)
        REFERENCES DigitalSignatureProvider (ProviderID) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_dsig_cert_owner FOREIGN KEY (OwnerAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_dsig_cert_creator FOREIGN KEY (CreatedBy)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,

    KEY idx_dsig_cert_status (Status, ValidTo),
    KEY idx_dsig_cert_provider (ProviderID)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. Signing requests
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS DigitalSigningRequest (
    RequestID        INT NOT NULL AUTO_INCREMENT,
    RequestCode      VARCHAR(32) NOT NULL,
    ContractID       INT NOT NULL,
    VersionID        INT NULL,
    DocumentID       INT NULL,
    SignerAccountID  INT NOT NULL,
    SignerParty      VARCHAR(16) NOT NULL DEFAULT 'internal',
    CertificateID    INT NULL,
    -- Pending | AwaitingConfirmation | Processing | Signed | Rejected | Failed | Cancelled
    Status           VARCHAR(24) NOT NULL DEFAULT 'Pending',
    HashAlgorithm    VARCHAR(16) NOT NULL DEFAULT 'SHA-256',
    DocumentHash     CHAR(64) NOT NULL,
    -- file | content (which source the document hash was computed from)
    HashSource       VARCHAR(24) NOT NULL DEFAULT 'file',
    -- '<ContractID>:<VersionID>:<SignerAccountID>' while the request is open
    -- or Signed; NULL otherwise. The UNIQUE index on this column is what
    -- prevents duplicate open/signed requests for the same version + signer
    -- while still allowing a retry after a rejection/failure/cancellation.
    ActiveRequestKey VARCHAR(80) NULL,
    FailureReason    TEXT NULL,
    DecisionNote     TEXT NULL,
    RequestedBy      INT NULL,
    ConfirmedAt      DATETIME NULL,
    CompletedAt      DATETIME NULL,
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                              ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_dsig_request PRIMARY KEY (RequestID),
    CONSTRAINT uq_dsig_request_code UNIQUE (RequestCode),
    CONSTRAINT uq_dsig_request_active UNIQUE (ActiveRequestKey),
    CONSTRAINT fk_dsig_request_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_dsig_request_version FOREIGN KEY (VersionID)
        REFERENCES ContractVersion (VersionID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_dsig_request_document FOREIGN KEY (DocumentID)
        REFERENCES Document (DocumentID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_dsig_request_signer FOREIGN KEY (SignerAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_dsig_request_cert FOREIGN KEY (CertificateID)
        REFERENCES DigitalSignatureCertificate (CertificateID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_dsig_request_by FOREIGN KEY (RequestedBy)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,

    KEY idx_dsig_request_status (Status, CreatedAt),
    KEY idx_dsig_request_contract (ContractID, VersionID),
    KEY idx_dsig_request_signer (SignerAccountID)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. Signing records (immutable once created)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS DigitalSigningRecord (
    RecordID         INT NOT NULL AUTO_INCREMENT,
    RequestID        INT NOT NULL,
    CertificateID    INT NULL,
    SignerAccountID  INT NOT NULL,
    SignerName       VARCHAR(200) NOT NULL,
    SignerTitle      VARCHAR(200) NULL,
    SignerRole       VARCHAR(24)  NULL,
    SignedAt         DATETIME NOT NULL,
    DocumentHash     CHAR(64) NOT NULL,
    -- Demo signature reference: SHA-256 of a simulated payload.
    -- This is NOT a cryptographic signature and proves nothing.
    SignatureValue   VARCHAR(128) NOT NULL,
    Algorithm        VARCHAR(24) NOT NULL DEFAULT 'SHA-256',
    ArtifactPath     VARCHAR(500) NOT NULL,
    ArtifactHash     CHAR(64) NOT NULL,
    VerificationStatus VARCHAR(32) NOT NULL DEFAULT 'Integrity Verified (Demo)',
    VerifiedAt       DATETIME NULL,
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_dsig_record PRIMARY KEY (RecordID),
    CONSTRAINT uq_dsig_record_request UNIQUE (RequestID),
    CONSTRAINT fk_dsig_record_request FOREIGN KEY (RequestID)
        REFERENCES DigitalSigningRequest (RequestID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_dsig_record_cert FOREIGN KEY (CertificateID)
        REFERENCES DigitalSignatureCertificate (CertificateID) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_dsig_record_signer FOREIGN KEY (SignerAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================
-- Demo seed data (safe to re-run; existing rows are kept as-is).
-- ============================================================
INSERT IGNORE INTO DigitalSignatureProvider
    (ProviderCode, ProviderName, ProviderType, EndpointURL, Description, IsDemo, Status)
VALUES
    ('VNPT_SMARTCA', 'VNPT SmartCA', 'Remote CA (Demo)',
     NULL,
     'Sample remote signing provider used for demonstration only. No live connection.',
     1, 'Active');

INSERT IGNORE INTO DigitalSignatureCertificate
    (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN,
     KeyAlgorithm, KeySize, ValidFrom, ValidTo, Status)
SELECT p.ProviderID, 'Vinamilk Demo Signer A (VNPT)', 'DEMO-VNPT-0001',
       'CN=Vinamilk Demo Signer A, O=Vinamilk, C=VN',
       'CN=VNPT Demo CA, O=VNPT, C=VN',
       'RSA', 2048, DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_ADD(NOW(), INTERVAL 300 DAY),
       'Active'
FROM DigitalSignatureProvider p
WHERE p.ProviderCode = 'VNPT_SMARTCA';

INSERT IGNORE INTO DigitalSignatureCertificate
    (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN,
     KeyAlgorithm, KeySize, ValidFrom, ValidTo, Status)
SELECT p.ProviderID, 'Vinamilk Demo Signer B (VNPT SmartCA)', 'DEMO-VNPT-0002',
       'CN=Vinamilk Demo Signer B, O=Vinamilk, C=VN',
       'CN=VNPT Demo CA, O=VNPT, C=VN',
       'RSA', 2048, DATE_SUB(NOW(), INTERVAL 340 DAY), DATE_ADD(NOW(), INTERVAL 20 DAY),
       'Active'
FROM DigitalSignatureProvider p
WHERE p.ProviderCode = 'VNPT_SMARTCA';

INSERT IGNORE INTO DigitalSignatureCertificate
    (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN,
     KeyAlgorithm, KeySize, ValidFrom, ValidTo, Status)
SELECT p.ProviderID, 'Expired Demo Certificate C (VNPT SmartCA)', 'DEMO-VNPT-0003',
       'CN=Vinamilk Demo Signer C, O=Vinamilk, C=VN',
       'CN=VNPT Demo CA, O=VNPT, C=VN',
       'RSA', 2048, DATE_SUB(NOW(), INTERVAL 400 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY),
       'Active'
FROM DigitalSignatureProvider p
WHERE p.ProviderCode = 'VNPT_SMARTCA';
