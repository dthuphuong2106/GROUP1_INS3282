<?php
/**
 * AIContractAnalysisModel
 * Handles database operations for AI contract analysis and summaries
 */

class AIContractAnalysisModel
{
    private static ?bool $versionColExists = null;

    /**
     * Check (and lazily add if missing) VersionID column on ai_contract_summary.
     */
    private static function hasVersionColumn(): bool
    {
        if (self::$versionColExists !== null) {
            return self::$versionColExists;
        }
        try {
            $exists = (bool) db_query(
                "SELECT COUNT(*) FROM information_schema.COLUMNS
                 WHERE TABLE_SCHEMA = DATABASE()
                   AND TABLE_NAME = 'ai_contract_summary'
                   AND COLUMN_NAME = 'VersionID'"
            )->fetchColumn();

            if (!$exists) {
                get_db()->exec(
                    "ALTER TABLE ai_contract_summary
                     ADD COLUMN VersionID INT NULL AFTER DocumentID,
                     ADD INDEX idx_ai_contract_summary_lookup (ContractID, VersionID, SummaryType, CreatedAt)"
                );
                $exists = true;
            }
            self::$versionColExists = $exists;
        } catch (Throwable) {
            self::$versionColExists = false;
        }
        return self::$versionColExists;
    }

    /**
     * Save contract summary or review result (supports VersionID caching).
     */
    public static function saveSummary(
        int $contractId,
        int $accountId,
        array $content,
        string $summaryType = 'full',
        ?int $documentId = null,
        ?string $modelUsed = null,
        ?int $tokensUsed = null,
        ?float $processingTime = null,
        ?int $versionId = null,
        ?string $docSignature = null
    ): int {
        $payload = $content;
        if ($docSignature !== null || $versionId !== null) {
            $payload['_meta'] = [
                'version_id'    => $versionId,
                'doc_signature' => $docSignature,
                'cached_at'     => date('Y-m-d H:i:s'),
            ];
        }

        if (self::hasVersionColumn()) {
            db_query(
                "INSERT INTO ai_contract_summary
                 (ContractID, AccountID, DocumentID, VersionID, SummaryType, Content, ModelUsed,
                  TokensUsed, ProcessingTime, CreatedAt)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())",
                [
                    $contractId,
                    $accountId,
                    $documentId,
                    $versionId,
                    $summaryType,
                    json_encode($payload, JSON_UNESCAPED_UNICODE),
                    $modelUsed,
                    $tokensUsed,
                    $processingTime
                ]
            );
        } else {
            db_query(
                "INSERT INTO ai_contract_summary
                 (ContractID, AccountID, DocumentID, SummaryType, Content, ModelUsed,
                  TokensUsed, ProcessingTime, CreatedAt)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())",
                [
                    $contractId,
                    $accountId,
                    $documentId,
                    $summaryType,
                    json_encode($payload, JSON_UNESCAPED_UNICODE),
                    $modelUsed,
                    $tokensUsed,
                    $processingTime
                ]
            );
        }
        return (int) get_db()->lastInsertId();
    }

    /**
     * Retrieve cached summary/review by ContractID, VersionID, and SummaryType.
     * Validates optional $docSignature so adding/updating an appendix invalidates stale cache.
     */
    public static function getCachedByVersion(
        int $contractId,
        ?int $versionId,
        string $summaryType,
        ?string $docSignature = null
    ): ?array {
        try {
            if (self::hasVersionColumn()) {
                if ($versionId !== null) {
                    $row = db_query(
                        "SELECT SummaryID, Content, ModelUsed, TokensUsed, ProcessingTime, CreatedAt, VersionID
                         FROM ai_contract_summary
                         WHERE ContractID = ? AND VersionID = ? AND SummaryType = ?
                         ORDER BY CreatedAt DESC, SummaryID DESC
                         LIMIT 1",
                        [$contractId, $versionId, $summaryType]
                    )->fetch();
                } else {
                    $row = db_query(
                        "SELECT SummaryID, Content, ModelUsed, TokensUsed, ProcessingTime, CreatedAt, VersionID
                         FROM ai_contract_summary
                         WHERE ContractID = ? AND VersionID IS NULL AND SummaryType = ?
                         ORDER BY CreatedAt DESC, SummaryID DESC
                         LIMIT 1",
                        [$contractId, $summaryType]
                    )->fetch();
                }
            } else {
                $row = db_query(
                    "SELECT SummaryID, Content, ModelUsed, TokensUsed, ProcessingTime, CreatedAt
                     FROM ai_contract_summary
                     WHERE ContractID = ? AND SummaryType = ?
                     ORDER BY CreatedAt DESC, SummaryID DESC
                     LIMIT 1",
                    [$contractId, $summaryType]
                )->fetch();
            }

            if (!$row || empty($row['Content'])) {
                return null;
            }

            $decoded = json_decode($row['Content'], true);
            if (!is_array($decoded)) {
                return null;
            }

            $meta = $decoded['_meta'] ?? [];
            if ($docSignature !== null && ($meta['doc_signature'] ?? null) !== $docSignature) {
                return null;
            }
            if ($versionId !== null && !isset($row['VersionID']) && ($meta['version_id'] ?? null) !== $versionId) {
                return null;
            }

            unset($decoded['_meta']);

            return [
                'summary_id'      => (int)$row['SummaryID'],
                'data'            => $decoded,
                'model'           => $row['ModelUsed'] ?? '',
                'tokens_used'     => $row['TokensUsed'] !== null ? (int)$row['TokensUsed'] : 0,
                'processing_time' => $row['ProcessingTime'] !== null ? (float)$row['ProcessingTime'] : 0.0,
                'cached_at'       => $row['CreatedAt'] ?? null,
            ];
        } catch (Throwable) {
            return null;
        }
    }
    
    /**
     * Get summaries for a contract
     */
    public static function getContractSummaries(int $contractId, ?int $accountId = null): array
    {
        $sql = "SELECT s.*, a.Email, COALESCE(st.FullName, a.Email) AS UserName 
                FROM ai_contract_summary s
                JOIN Account a ON a.AccountID = s.AccountID
                LEFT JOIN Staff st ON st.AccountID = s.AccountID
                WHERE s.ContractID = ?";
        
        $params = [$contractId];
        
        if ($accountId !== null) {
            $sql .= " AND s.AccountID = ?";
            $params[] = $accountId;
        }
        
        $sql .= " ORDER BY s.CreatedAt DESC";
        
        $summaries = db_query($sql, $params)->fetchAll();
        
        // Decode JSON content
        foreach ($summaries as &$summary) {
            if (!empty($summary['Content'])) {
                $summary['Content'] = json_decode($summary['Content'], true);
            }
        }
        
        return $summaries;
    }
    
    /**
     * Get specific summary
     */
    public static function getSummary(int $summaryId, ?int $accountId = null): ?array
    {
        $sql = "SELECT s.*, a.Email, COALESCE(st.FullName, a.Email) AS UserName 
                FROM ai_contract_summary s
                JOIN Account a ON a.AccountID = s.AccountID
                LEFT JOIN Staff st ON st.AccountID = s.AccountID
                WHERE s.SummaryID = ?";
        
        $params = [$summaryId];
        
        if ($accountId !== null) {
            $sql .= " AND s.AccountID = ?";
            $params[] = $accountId;
        }
        
        $summary = db_query($sql, $params)->fetch();
        
        if ($summary && !empty($summary['Content'])) {
            $summary['Content'] = json_decode($summary['Content'], true);
        }
        
        return $summary ?: null;
    }
    
    /**
     * Save document analysis metadata
     */
    public static function saveDocumentAnalysis(
        int $documentId,
        int $versionId,
        int $accountId,
        string $filePath,
        ?string $textExtracted = null,
        ?int $pageCount = null,
        ?int $wordCount = null,
        string $status = 'pending',
        ?string $errorMessage = null
    ): int {
        $textHash = $textExtracted ? hash('sha256', $textExtracted) : null;
        
        $stmt = db_query(
            "INSERT INTO ai_document_analysis 
             (DocumentID, VersionID, AccountID, FilePath, TextExtracted, TextHash, 
              PageCount, WordCount, ExtractionStatus, ErrorMessage, ExtractedAt, CreatedAt) 
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())",
            [
                $documentId,
                $versionId,
                $accountId,
                $filePath,
                $textExtracted,
                $textHash,
                $pageCount,
                $wordCount,
                $status,
                $errorMessage
            ]
        );
        return (int) get_db()->lastInsertId();
    }
    
    /**
     * Update document analysis status
     */
    public static function updateDocumentAnalysisStatus(
        int $analysisId,
        string $status,
        ?string $textExtracted = null,
        ?int $pageCount = null,
        ?int $wordCount = null,
        ?string $errorMessage = null
    ): bool {
        $updates = ["ExtractionStatus = ?"];
        $params = [$status];
        
        if ($textExtracted !== null) {
            $updates[] = "TextExtracted = ?";
            $updates[] = "TextHash = ?";
            $updates[] = "ExtractedAt = NOW()";
            $params[] = $textExtracted;
            $params[] = hash('sha256', $textExtracted);
        }
        
        if ($pageCount !== null) {
            $updates[] = "PageCount = ?";
            $params[] = $pageCount;
        }
        
        if ($wordCount !== null) {
            $updates[] = "WordCount = ?";
            $params[] = $wordCount;
        }
        
        if ($errorMessage !== null) {
            $updates[] = "ErrorMessage = ?";
            $params[] = $errorMessage;
        }
        
        $params[] = $analysisId;
        
        $sql = "UPDATE ai_document_analysis SET " . implode(', ', $updates) . " WHERE AnalysisID = ?";
        $stmt = db_query($sql, $params);
        
        return $stmt->rowCount() > 0;
    }
    
    /**
     * Get document analysis by document ID
     */
    public static function getDocumentAnalysis(int $documentId, int $versionId): ?array
    {
        $analysis = db_query(
            "SELECT * FROM ai_document_analysis 
             WHERE DocumentID = ? AND VersionID = ? 
             ORDER BY CreatedAt DESC LIMIT 1",
            [$documentId, $versionId]
        )->fetch();
        
        return $analysis ?: null;
    }
    
    /**
     * Check if document has been analyzed recently (within 24 hours)
     */
    public static function hasRecentAnalysis(int $documentId, int $versionId, int $hours = 24): bool
    {
        $result = db_query(
            "SELECT 1 FROM ai_document_analysis 
             WHERE DocumentID = ? AND VersionID = ? 
               AND ExtractionStatus = 'success'
               AND ExtractedAt > DATE_SUB(NOW(), INTERVAL ? HOUR)
             LIMIT 1",
            [$documentId, $versionId, $hours]
        )->fetchColumn();
        
        return (bool) $result;
    }
    
    /**
     * Get AI system configuration
     */
    public static function getAIConfig(string $key = null)
    {
        if ($key) {
            return db_query(
                "SELECT ConfigValue, ConfigType FROM ai_system_config WHERE ConfigKey = ?",
                [$key]
            )->fetch();
        } else {
            return db_query(
                "SELECT ConfigKey, ConfigValue, ConfigType FROM ai_system_config ORDER BY ConfigKey"
            )->fetchAll();
        }
    }
    
    /**
     * Update AI system configuration
     */
    public static function updateAIConfig(string $key, $value, string $type = 'string', ?int $updatedBy = null): bool
    {
        // Check if exists
        $exists = db_query(
            "SELECT 1 FROM ai_system_config WHERE ConfigKey = ?",
            [$key]
        )->fetchColumn();
        
        if ($exists) {
            $stmt = db_query(
                "UPDATE ai_system_config 
                 SET ConfigValue = ?, ConfigType = ?, UpdatedBy = ?, UpdatedAt = NOW() 
                 WHERE ConfigKey = ?",
                [$value, $type, $updatedBy, $key]
            );
        } else {
            $stmt = db_query(
                "INSERT INTO ai_system_config 
                 (ConfigKey, ConfigValue, ConfigType, UpdatedBy, CreatedAt, UpdatedAt) 
                 VALUES (?, ?, ?, ?, NOW(), NOW())",
                [$key, $value, $type, $updatedBy]
            );
        }
        
        return $stmt->rowCount() > 0;
    }
}
?>