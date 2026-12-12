-- ============================================================
-- VINAMILK CLM — Migration 003: Structured Contract Content
-- Safe to run more than once (CREATE TABLE IF NOT EXISTS).
--
-- Design notes
-- ------------
-- * Additive only. No existing table, column, constraint or row is
--   created, altered or removed by this migration.
-- * ContractContent stores the structured, re-renderable contract
--   document (18 numbered clauses, parties, values) as JSON so the
--   same source can be rendered to a draft PDF and, after signing,
--   to a final PDF with both signatures placed directly on it.
-- * VersionID links the content to the exact ContractVersion that
--   was generated from it, so a signing round binds content to the
--   version + file hash (any change produces a new version/hash).
-- * ContentHash is the SHA-256 of ContentJSON for quick comparison.
-- ============================================================

USE vinamilk_clm;

CREATE TABLE IF NOT EXISTS ContractContent (
    ContentID    INT NOT NULL AUTO_INCREMENT,
    ContractID   INT NOT NULL,
    VersionID    INT NULL,
    Status       VARCHAR(20) NOT NULL DEFAULT 'Draft',
    ContentJSON  LONGTEXT NOT NULL,
    ContentHash  CHAR(64) NULL,
    CreatedBy    INT NULL,
    FinalizedAt  DATETIME NULL,
    CreatedAt    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (ContentID),
    KEY idx_content_contract (ContractID),
    KEY idx_content_version (VersionID),
    CONSTRAINT fk_content_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
