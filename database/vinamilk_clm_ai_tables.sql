-- ============================================================
-- VINAMILK CLM - AI FEATURES TABLES
-- ============================================================
-- These tables support the AI Chatbox and AI Contract Summary features
-- Run this after the main schema (vinamilk_clm_schema.sql)
-- ============================================================

USE vinamilk_clm;

-- ============================================================
-- Table: ai_chat_conversation
-- Stores chat conversation sessions
-- ============================================================
CREATE TABLE IF NOT EXISTS ai_chat_conversation (
    ConversationID    INT NOT NULL AUTO_INCREMENT,
    AccountID        INT NOT NULL,
    Title            VARCHAR(200) NOT NULL DEFAULT 'New Conversation',
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    IsActive         BOOLEAN NOT NULL DEFAULT TRUE,
    
    CONSTRAINT pk_ai_chat_conversation PRIMARY KEY (ConversationID),
    CONSTRAINT fk_ai_chat_conversation_account FOREIGN KEY (AccountID)
        REFERENCES Account (AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    
    INDEX idx_ai_chat_conversation_account (AccountID, UpdatedAt),
    INDEX idx_ai_chat_conversation_active (AccountID, IsActive)
) ENGINE=InnoDB;

-- ============================================================
-- Table: ai_chat_message
-- Stores individual chat messages
-- ============================================================
CREATE TABLE IF NOT EXISTS ai_chat_message (
    MessageID        INT NOT NULL AUTO_INCREMENT,
    ConversationID   INT NOT NULL,
    SenderType       ENUM('user', 'assistant') NOT NULL,
    Content          TEXT NOT NULL,
    RoleContext      VARCHAR(50) NULL, -- User's role at time of message (admin/staff/external)
    Metadata         JSON NULL, -- Additional metadata like tokens, model used, etc.
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_ai_chat_message PRIMARY KEY (MessageID),
    CONSTRAINT fk_ai_chat_message_conversation FOREIGN KEY (ConversationID)
        REFERENCES ai_chat_conversation (ConversationID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    
    INDEX idx_ai_chat_message_conversation (ConversationID, CreatedAt),
    INDEX idx_ai_chat_message_sender (ConversationID, SenderType)
) ENGINE=InnoDB;

-- ============================================================
-- Table: ai_contract_summary
-- Stores AI-generated contract summaries
-- ============================================================
CREATE TABLE IF NOT EXISTS ai_contract_summary (
    SummaryID        INT NOT NULL AUTO_INCREMENT,
    ContractID       INT NOT NULL,
    AccountID        INT NOT NULL,
    DocumentID       INT NULL, -- Optional: specific document analyzed
    VersionID        INT NULL, -- Optional: ContractVersion.VersionID for version-based caching
    SummaryType      VARCHAR(50) NOT NULL DEFAULT 'full', -- full, summary, review
    Content          JSON NOT NULL, -- Structured JSON with different sections
    ModelUsed        VARCHAR(50) NULL, -- AI model used (e.g., gemini-3.5-flash-lite)
    TokensUsed       INT NULL,
    ProcessingTime   FLOAT NULL, -- seconds
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_ai_contract_summary PRIMARY KEY (SummaryID),
    CONSTRAINT fk_ai_contract_summary_contract FOREIGN KEY (ContractID)
        REFERENCES Contract (ContractID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ai_contract_summary_account FOREIGN KEY (AccountID)
        REFERENCES Account (AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ai_contract_summary_document FOREIGN KEY (DocumentID)
        REFERENCES Document (DocumentID)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT fk_ai_contract_summary_version FOREIGN KEY (VersionID)
        REFERENCES ContractVersion (VersionID)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    
    INDEX idx_ai_contract_summary_contract (ContractID, CreatedAt),
    INDEX idx_ai_contract_summary_account (AccountID, CreatedAt),
    INDEX idx_ai_contract_summary_document (DocumentID),
    INDEX idx_ai_contract_summary_lookup (ContractID, VersionID, SummaryType, CreatedAt)
) ENGINE=InnoDB;

-- ============================================================
-- Table: ai_document_analysis
-- Stores document text extraction and analysis metadata
-- ============================================================
CREATE TABLE IF NOT EXISTS ai_document_analysis (
    AnalysisID       INT NOT NULL AUTO_INCREMENT,
    DocumentID       INT NOT NULL,
    VersionID        INT NOT NULL,
    AccountID        INT NOT NULL,
    FilePath         VARCHAR(500) NOT NULL,
    TextExtracted    LONGTEXT NULL, -- Full extracted text (can be large)
    TextHash         CHAR(64) NULL, -- SHA-256 hash of extracted text
    PageCount        INT NULL,
    WordCount        INT NULL,
    ExtractionStatus ENUM('pending', 'success', 'failed') NOT NULL DEFAULT 'pending',
    ErrorMessage     TEXT NULL,
    ExtractedAt      DATETIME NULL,
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_ai_document_analysis PRIMARY KEY (AnalysisID),
    CONSTRAINT fk_ai_document_analysis_document FOREIGN KEY (DocumentID)
        REFERENCES Document (DocumentID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ai_document_analysis_version FOREIGN KEY (VersionID)
        REFERENCES ContractVersion (VersionID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ai_document_analysis_account FOREIGN KEY (AccountID)
        REFERENCES Account (AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    
    INDEX idx_ai_document_analysis_document (DocumentID, CreatedAt),
    INDEX idx_ai_document_analysis_status (ExtractionStatus, CreatedAt),
    INDEX idx_ai_document_analysis_hash (TextHash)
) ENGINE=InnoDB;

-- ============================================================
-- Table: ai_system_config
-- Stores AI system configuration (API keys, settings)
-- ============================================================
CREATE TABLE IF NOT EXISTS ai_system_config (
    ConfigID         INT NOT NULL AUTO_INCREMENT,
    ConfigKey        VARCHAR(100) NOT NULL,
    ConfigValue      TEXT NULL,
    ConfigType       VARCHAR(50) NOT NULL DEFAULT 'string', -- string, json, boolean, integer
    IsEncrypted      BOOLEAN NOT NULL DEFAULT FALSE,
    Description      VARCHAR(255) NULL,
    UpdatedBy        INT NULL,
    UpdatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CreatedAt        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_ai_system_config PRIMARY KEY (ConfigID),
    CONSTRAINT uq_ai_system_config_key UNIQUE (ConfigKey),
    CONSTRAINT fk_ai_system_config_updatedby FOREIGN KEY (UpdatedBy)
        REFERENCES Account (AccountID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- ============================================================
-- Insert default AI configuration
-- ============================================================
INSERT IGNORE INTO ai_system_config (ConfigKey, ConfigValue, ConfigType, Description) VALUES
('ai_provider', 'google', 'string', 'AI provider: google (Gemini)'),
('ai_model_chat', 'gemini-3.5-flash-lite', 'string', 'Model for chat conversations'),
('ai_model_analysis', 'gemini-3.5-flash-lite', 'string', 'Model for document analysis'),
('max_tokens_chat', '2048', 'integer', 'Maximum tokens for chat responses'),
('max_tokens_analysis', '4096', 'integer', 'Maximum tokens for document analysis'),
('temperature_chat', '0.5', 'string', 'Temperature for chat (0-1)'),
('temperature_analysis', '0.2', 'string', 'Temperature for analysis (0-1)'),
('enable_ai_features', 'true', 'boolean', 'Enable/disable AI features globally');

-- ============================================================
-- END OF AI TABLES
-- ============================================================