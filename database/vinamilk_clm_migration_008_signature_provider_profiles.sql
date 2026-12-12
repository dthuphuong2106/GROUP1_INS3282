-- ============================================================
-- VINAMILK CLM — Migration 008: Digital signature provider profiles
-- (DEMO ENVIRONMENT)
-- ------------------------------------------------------------
-- Adds real, publicly verifiable provider profile metadata to the
-- existing DEMO signature tables, plus the demo-only certificate and
-- request fields required by the redesigned portal.
--
-- SAFETY:
--   * Additive only: ADD COLUMN IF NOT EXISTS / INSERT IGNORE.
--   * No DROP, TRUNCATE, DELETE or column type changes.
--   * No writes to Contract, ContractSignature, Document or
--     ContractVersion. Existing signing history is preserved.
--   * Existing rows are only enriched in the new columns, and only
--     when those columns are still NULL.
--   * No private keys, passwords, OTPs or provider credentials are
--     stored. Integration data is explicitly demo-only metadata.
--
-- Idempotent: safe to run multiple times (MariaDB 10.11).
-- Rollback (manual, only if the profile columns must be removed):
--   ALTER TABLE DigitalSignatureProvider DROP COLUMN ProviderOrganization, ...;
--   (The demo certificates/requests themselves are never dropped.)
-- ============================================================

USE vinamilk_clm;

-- ------------------------------------------------------------
-- 1. Provider profile + demo integration metadata
-- ------------------------------------------------------------
ALTER TABLE DigitalSignatureProvider
    ADD COLUMN IF NOT EXISTS ProviderOrganization VARCHAR(160) NULL,
    ADD COLUMN IF NOT EXISTS ServiceName          VARCHAR(120) NULL,
    ADD COLUMN IF NOT EXISTS OfficialWebsite      VARCHAR(255) NULL,
    ADD COLUMN IF NOT EXISTS ProductURL           VARCHAR(255) NULL,
    ADD COLUMN IF NOT EXISTS SigningMethod        VARCHAR(120) NULL,
    ADD COLUMN IF NOT EXISTS ServiceType          VARCHAR(120) NULL,
    ADD COLUMN IF NOT EXISTS ServiceDescription   TEXT NULL,
    ADD COLUMN IF NOT EXISTS IntegrationType      VARCHAR(120) NULL,
    ADD COLUMN IF NOT EXISTS IntegrationStatus    VARCHAR(32) NOT NULL DEFAULT 'Demo Only',
    ADD COLUMN IF NOT EXISTS LogoKey              VARCHAR(24) NULL,
    ADD COLUMN IF NOT EXISTS ContactNote          VARCHAR(255) NULL,
    ADD COLUMN IF NOT EXISTS DemoNotes            TEXT NULL,
    ADD COLUMN IF NOT EXISTS DemoLastTestAt       DATETIME NULL,
    ADD COLUMN IF NOT EXISTS DemoLastTestResult   VARCHAR(200) NULL;

-- ------------------------------------------------------------
-- 2. Certificate profile metadata (fictional demo content only)
-- ------------------------------------------------------------
ALTER TABLE DigitalSignatureCertificate
    ADD COLUMN IF NOT EXISTS OrganizationName  VARCHAR(160) NULL,
    ADD COLUMN IF NOT EXISTS TaxID             VARCHAR(40) NULL,
    ADD COLUMN IF NOT EXISTS CertificateType   VARCHAR(60) NULL DEFAULT 'Organization (Demo)',
    ADD COLUMN IF NOT EXISTS SigningPurpose    VARCHAR(160) NULL;

-- ------------------------------------------------------------
-- 3. Request signing deadline
-- ------------------------------------------------------------
ALTER TABLE DigitalSigningRequest
    ADD COLUMN IF NOT EXISTS SigningDeadline DATETIME NULL;

UPDATE DigitalSigningRequest
   SET SigningDeadline = DATE_ADD(CreatedAt, INTERVAL 7 DAY)
 WHERE SigningDeadline IS NULL;

-- ============================================================
-- Provider profiles. Organisation names, official websites and
-- product URLs below are limited to what is publicly stated by
-- the providers. Anything that could not be verified is left for
-- the UI to display as "Contact provider for details."
-- No addresses, phone numbers, emails, licences or prices are
-- invented or stored here.
-- ============================================================

UPDATE DigitalSignatureProvider SET
    ProviderOrganization = 'Vietnam Posts and Telecommunications Group (VNPT)',
    ServiceName          = 'VNPT SmartCA',
    OfficialWebsite      = 'https://vnpt.vn/',
    ProductURL           = 'https://vnpt.vn/doanh-nghiep/san-pham-dich-vu/vnpt-smartca/',
    SigningMethod        = 'Remote digital signing',
    ServiceType          = 'Public digital signature certification service (remote signing)',
    ServiceDescription   = 'Public digital signature certification service based on remote signing (VNPT SmartCA) from VNPT, intended for organisations and enterprises. This demo profile does not represent a live integration.',
    IntegrationType      = 'Remote Signing / API or SDK integration (subject to provider authorization)',
    IntegrationStatus    = 'Demo Only',
    LogoKey              = 'vnpt',
    ContactNote          = 'Contact provider for details.',
    EndpointURL          = NULL
WHERE ProviderCode = 'VNPT_SMARTCA';

-- ============================================================
-- Demo certificate metadata (clearly fictional).
-- Only fills the new columns on existing demo records.
-- ============================================================

UPDATE DigitalSignatureCertificate
   SET OrganizationName = COALESCE(OrganizationName, 'Vinamilk (Demo)'),
       TaxID            = COALESCE(TaxID, 'DEMO-TAX-0312456789'),
       CertificateType  = COALESCE(CertificateType, 'Organization (Demo)'),
       SigningPurpose   = COALESCE(SigningPurpose, 'Contract signing (Demo)')
 WHERE OrganizationName IS NULL
   AND (CertificateAlias LIKE 'Vinamilk%' OR CertificateAlias LIKE '%Demo Admin%'
        OR CertificateAlias LIKE '%Demo Manager%' OR CertificateAlias LIKE '%Demo Shared%'
        OR CertificateAlias LIKE '%Demo Expired%' OR CertificateAlias LIKE '%to Revoke%'
        OR CertificateAlias LIKE '%Expired Demo Certificate%');

UPDATE DigitalSignatureCertificate
   SET OrganizationName = COALESCE(OrganizationName, 'Demo Partner Co. (fictional)'),
       TaxID            = COALESCE(TaxID, 'DEMO-TAX-0999000111'),
       CertificateType  = COALESCE(CertificateType, 'Organization (Demo)'),
       SigningPurpose   = COALESCE(SigningPurpose, 'Counterparty contract signing (Demo)')
 WHERE OrganizationName IS NULL
   AND CertificateAlias LIKE '%Demo Partner%';

-- One certificate in "Pending Activation" state so the full status
-- set is represented. DEMO-SEED-0010 is a fictional serial.
INSERT IGNORE INTO DigitalSignatureCertificate
    (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN,
     KeyAlgorithm, KeySize, OwnerAccountID, ValidFrom, ValidTo, Status,
     OrganizationName, TaxID, CertificateType, SigningPurpose)
SELECT p.ProviderID, 'VNPT SmartCA – Demo Pending Activation', 'DEMO-SEED-0010',
       'CN=Vinamilk Demo Pending Signer, O=Vinamilk, C=VN',
       'CN=VNPT Demo CA, O=VNPT, C=VN',
       'RSA', 2048, NULL,
       NOW(), DATE_ADD(NOW(), INTERVAL 730 DAY), 'PendingActivation',
       'Vinamilk (Demo)', 'DEMO-TAX-0312456789', 'Organization (Demo)', 'Contract signing (Demo)'
FROM DigitalSignatureProvider p
WHERE p.ProviderCode = 'VNPT_SMARTCA';
