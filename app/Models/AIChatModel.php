<?php
/**
 * AIChatModel
 * Handles database operations for AI chat conversations and messages
 */

class AIChatModel
{
    /**
     * Create a new conversation
     */
    public static function createConversation(int $accountId, string $title = 'New Conversation'): int
    {
        $stmt = db_query(
            "INSERT INTO ai_chat_conversation (AccountID, Title, CreatedAt, UpdatedAt) 
             VALUES (?, ?, NOW(), NOW())",
            [$accountId, $title]
        );
        return (int) get_db()->lastInsertId();
    }

    /**
     * Get user's conversations
     */
    public static function getUserConversations(int $accountId, bool $activeOnly = true): array
    {
        $sql = "SELECT * FROM ai_chat_conversation WHERE AccountID = ?";
        $params = [$accountId];
        
        if ($activeOnly) {
            $sql .= " AND IsActive = TRUE";
        }
        
        $sql .= " ORDER BY UpdatedAt DESC";
        
        return db_query($sql, $params)->fetchAll();
    }

    /**
     * Get conversation with messages
     */
    public static function getConversationWithMessages(int $conversationId, int $accountId): ?array
    {
        // Verify conversation belongs to user
        $conversation = db_query(
            "SELECT * FROM ai_chat_conversation 
             WHERE ConversationID = ? AND AccountID = ?",
            [$conversationId, $accountId]
        )->fetch();
        
        if (!$conversation) {
            return null;
        }
        
        // Get messages
        $messages = db_query(
            "SELECT * FROM ai_chat_message 
             WHERE ConversationID = ? 
             ORDER BY CreatedAt ASC, MessageID ASC",
            [$conversationId]
        )->fetchAll();
        
        $conversation['messages'] = $messages;
        return $conversation;
    }

    /**
     * Add a message to conversation
     */
    public static function addMessage(
        int $conversationId, 
        string $senderType, 
        string $content, 
        ?string $roleContext = null,
        ?array $metadata = null
    ): int {
        $stmt = db_query(
            "INSERT INTO ai_chat_message 
             (ConversationID, SenderType, Content, RoleContext, Metadata, CreatedAt) 
             VALUES (?, ?, ?, ?, ?, NOW())",
            [
                $conversationId, 
                $senderType, 
                $content, 
                $roleContext,
                $metadata ? json_encode($metadata, JSON_UNESCAPED_UNICODE) : null
            ]
        );
        
        // Capture the inserted id BEFORE the next statement: on this driver
        // lastInsertId() is reset to 0 by any subsequent non-INSERT statement.
        $messageId = (int) get_db()->lastInsertId();

        // Update conversation timestamp
        db_query(
            "UPDATE ai_chat_conversation SET UpdatedAt = NOW() WHERE ConversationID = ?",
            [$conversationId]
        );

        return $messageId;
    }

    /**
     * Update conversation title
     */
    public static function updateConversationTitle(int $conversationId, int $accountId, string $title): bool
    {
        $stmt = db_query(
            "UPDATE ai_chat_conversation 
             SET Title = ?, UpdatedAt = NOW() 
             WHERE ConversationID = ? AND AccountID = ?",
            [$title, $conversationId, $accountId]
        );
        return $stmt->rowCount() > 0;
    }

    /**
     * Archive/delete conversation
     */
    public static function archiveConversation(int $conversationId, int $accountId): bool
    {
        $stmt = db_query(
            "UPDATE ai_chat_conversation 
             SET IsActive = FALSE, UpdatedAt = NOW() 
             WHERE ConversationID = ? AND AccountID = ?",
            [$conversationId, $accountId]
        );
        return $stmt->rowCount() > 0;
    }

    /**
     * Clear conversation messages
     */
    public static function clearConversationMessages(int $conversationId, int $accountId): bool
    {
        // Verify conversation belongs to user
        $conversation = db_query(
            "SELECT 1 FROM ai_chat_conversation 
             WHERE ConversationID = ? AND AccountID = ?",
            [$conversationId, $accountId]
        )->fetch();
        
        if (!$conversation) {
            return false;
        }
        
        // Delete messages
        db_query(
            "DELETE FROM ai_chat_message WHERE ConversationID = ?",
            [$conversationId]
        );
        
        // Update conversation timestamp
        db_query(
            "UPDATE ai_chat_conversation SET UpdatedAt = NOW() WHERE ConversationID = ?",
            [$conversationId]
        );
        
        return true;
    }

    /**
     * Get recent conversations for sidebar/quick access
     */
    public static function getRecentConversations(int $accountId, int $limit = 5): array
    {
        return db_query(
            "SELECT ConversationID, Title, UpdatedAt 
             FROM ai_chat_conversation 
             WHERE AccountID = ? AND IsActive = TRUE 
             ORDER BY UpdatedAt DESC 
             LIMIT ?",
            [$accountId, $limit]
        )->fetchAll();
    }
}
?>