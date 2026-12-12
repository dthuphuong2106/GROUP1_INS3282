-- ============================================================
-- VINAMILK CLM — Migration 009: single digital signature provider
-- (VNPT SmartCA only, DEMO ENVIRONMENT)
-- ------------------------------------------------------------
-- The Digital Signature module now presents exactly one provider.
-- This migration is non-destructive:
--   * No DROP, TRUNCATE or DELETE.
--   * Legacy provider rows are kept (referenced by historical audit
--     records) but marked Inactive, so they can never be selected.
--   * Existing demo certificates/history are preserved; only their
--     provider reference and visible demo labels are normalised to
--     VNPT SmartCA.
--   * No private keys, credentials or real certificates are created.
--
-- Idempotent: safe to run multiple times (MariaDB 10.11).
-- ============================================================

USE vinamilk_clm;

-- ------------------------------------------------------------
-- 1. Ensure the VNPT SmartCA provider row exists
-- ------------------------------------------------------------
INSERT INTO digitalsignatureprovider
    (ProviderCode, ProviderName, ProviderType, EndpointURL, Description, IsDemo, Status)
SELECT 'VNPT_SMARTCA', 'VNPT SmartCA', 'Remote CA (Demo)', NULL,
       'Sample remote signing provider used for demonstration only. No live connection.',
       1, 'Active'
WHERE NOT EXISTS (
    SELECT 1 FROM digitalsignatureprovider WHERE ProviderCode = 'VNPT_SMARTCA'
);

-- ------------------------------------------------------------
-- 2. Verified public profile information (no addresses, phone
--    numbers, pricing, credentials or invented certifications)
-- ------------------------------------------------------------
UPDATE digitalsignatureprovider
SET ProviderOrganization = 'Vietnam Posts and Telecommunications Group (VNPT)',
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
    ProviderType         = 'Remote CA (Demo)',
    IsDemo               = 1,
    Status               = 'Active',
    EndpointURL          = NULL
WHERE ProviderCode = 'VNPT_SMARTCA';

-- ------------------------------------------------------------
-- 3. Retire every other provider row without deleting it.
--    The application resolves only ProviderCode = 'VNPT_SMARTCA'.
-- ------------------------------------------------------------
UPDATE digitalsignatureprovider
   SET Status = 'Inactive'
 WHERE ProviderCode <> 'VNPT_SMARTCA';

-- ------------------------------------------------------------
-- 4. Re-point existing demo certificates to VNPT SmartCA.
--    DigitalSigningRequest / DigitalSigningRecord reference the
--    certificate row, so signing history is preserved unchanged.
-- ------------------------------------------------------------
UPDATE digitalsignaturecertificate c
JOIN digitalsignatureprovider v ON v.ProviderCode = 'VNPT_SMARTCA'
   SET c.ProviderID = v.ProviderID
 WHERE c.ProviderID <> v.ProviderID;

-- ------------------------------------------------------------
-- 5. Normalise visible demo labels (fictional demo data only)
-- ------------------------------------------------------------
UPDATE digitalsignaturecertificate
   SET CertificateAlias = REPLACE(REPLACE(CertificateAlias, 'Viettel MySign', 'VNPT SmartCA'), 'FPT', 'VNPT SmartCA'),
       SubjectDN        = REPLACE(REPLACE(SubjectDN, 'Viettel', 'VNPT'), 'FPT', 'VNPT'),
       IssuerDN         = REPLACE(REPLACE(IssuerDN, 'Viettel', 'VNPT'), 'FPT', 'VNPT')
 WHERE CertificateAlias LIKE '%Viettel%' OR CertificateAlias LIKE '%FPT%'
    OR SubjectDN LIKE '%Viettel%' OR SubjectDN LIKE '%FPT%'
    OR IssuerDN LIKE '%Viettel%' OR IssuerDN LIKE '%FPT%';

-- Generic brand mention remaining in demo aliases (e.g. "Signer B (Viettel)").
UPDATE digitalsignaturecertificate
   SET CertificateAlias = REPLACE(CertificateAlias, 'Viettel', 'VNPT SmartCA')
 WHERE CertificateAlias LIKE '%Viettel%';

UPDATE digitalsignaturecertificate
   SET SerialNumber = REPLACE(REPLACE(SerialNumber, 'DEMO-VIETTEL', 'DEMO-VNPT'), 'DEMO-FPT', 'DEMO-VNPT')
 WHERE SerialNumber LIKE 'DEMO-VIETTEL%' OR SerialNumber LIKE 'DEMO-FPT%';
