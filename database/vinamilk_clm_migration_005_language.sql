-- ============================================================
-- VINAMILK CLM — Migration 005: user language preference
--
-- Adds Account.PreferredLanguage ('en' | 'vi', default 'en').
-- Safe and idempotent: running it twice changes nothing.
-- No data is dropped or reset.
-- ============================================================

USE vinamilk_clm;

SET @has_lang_col := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME   = 'Account'
      AND COLUMN_NAME  = 'PreferredLanguage'
);

SET @lang_sql := IF(@has_lang_col = 0,
    'ALTER TABLE Account ADD COLUMN PreferredLanguage VARCHAR(2) NOT NULL DEFAULT ''en'' AFTER Status',
    'DO 0'
);

PREPARE lang_stmt FROM @lang_sql;
EXECUTE lang_stmt;
DEALLOCATE PREPARE lang_stmt;

-- Safety: never leave an invalid value behind (only touches non en/vi rows).
UPDATE Account
SET PreferredLanguage = 'en'
WHERE PreferredLanguage NOT IN ('en', 'vi');
