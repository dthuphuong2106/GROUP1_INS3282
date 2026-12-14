<?php
/**
 * AIChatController
 * Handles AI chat API requests via Google Gemini (AIService).
 */

require_once __DIR__ . '/../Models/AIChatModel.php';
require_once __DIR__ . '/../Models/SignatureModel.php';
require_once __DIR__ . '/../Services/AIService.php';

class AIChatController
{
    /**
     * Read input parameter from POST, JSON body, or GET.
     */
    private static function getInput(): array
    {
        static $jsonBody = null;
        if ($jsonBody === null) {
            $raw = file_get_contents('php://input');
            $decoded = $raw ? json_decode($raw, true) : null;
            $jsonBody = is_array($decoded) ? $decoded : [];
        }
        return array_merge($_GET, $jsonBody, $_POST);
    }

    /**
     * Handle API requests
     */
    public static function handleRequest(): void
    {
        session_start_safe();
        require_login();

        $user   = current_user();
        $input  = self::getInput();
        $action = $input['action'] ?? '';

        switch ($action) {
            case 'start_conversation':
                self::handleStartConversation($user, $input);
                break;
            case 'send_message':
                self::handleSendMessage($user, $input);
                break;
            case 'get_conversations':
                self::handleGetConversations($user, $input);
                break;
            case 'get_conversation':
                self::handleGetConversation($user, $input);
                break;
            case 'update_title':
                self::handleUpdateTitle($user, $input);
                break;
            case 'clear_conversation':
                self::handleClearConversation($user, $input);
                break;
            case 'archive_conversation':
                self::handleArchiveConversation($user, $input);
                break;
            default:
                json_response(['error' => __('Invalid action')], 400);
        }
    }

    /**
     * Resolve external user's CounterpartyID and CompanyName from Contact table.
     */
    private static function getExternalPartnerInfo(int $accountId): ?array
    {
        try {
            $row = db_query(
                "SELECT c.CounterpartyID, cp.CompanyName, cp.CounterpartyCode
                 FROM Contact c
                 JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                 WHERE c.AccountID = ?
                 LIMIT 1",
                [$accountId]
            )->fetch();
            return $row ?: null;
        } catch (Throwable) {
            return null;
        }
    }

    /**
     * Load authorized contract + ContractRequest context when contract_id is passed.
     * For external users, enforces CounterpartyID ownership via Contact table.
     */
    private static function loadContractContext(int $contractId, array $user, ?int $externalCpId): array
    {
        if ($contractId <= 0) {
            return ['context' => null, 'unauthorized' => false];
        }

        try {
            $contract = db_query(
                "SELECT c.ContractID, c.ContractCode, c.ContractTitle, c.Status,
                        c.ContractValue, c.Currency, c.StartDate, c.EndDate,
                        c.RenewalReviewDate, c.Summary, c.CounterpartyID,
                        ct.TypeName AS ContractType,
                        cp.CompanyName AS CounterpartyName,
                        cp.CounterpartyType,
                        d.DepartmentName,
                        s.FullName AS OwnerName
                 FROM Contract c
                 LEFT JOIN ContractType ct ON ct.ContractTypeID = c.ContractTypeID
                 LEFT JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
                 LEFT JOIN Department d ON d.DepartmentID = c.DepartmentID
                 LEFT JOIN Staff s ON s.StaffID = c.OwnerStaffID
                 WHERE c.ContractID = ?
                 LIMIT 1",
                [$contractId]
            )->fetch();

            if (!$contract) {
                return ['context' => null, 'unauthorized' => false];
            }

            if ($user['role'] === 'external') {
                if (!$externalCpId || (int)$contract['CounterpartyID'] !== $externalCpId) {
                    return ['context' => null, 'unauthorized' => true];
                }
            }

            // Load ContractRequest records (filter to Counterparty side for external users)
            $requests = [];
            try {
                $reqSql = "SELECT RequestID, RequestType, AssignedSide, Status, Description,
                                  RequestedAt, ResponseNote, RespondedAt
                           FROM ContractRequest
                           WHERE ContractID = ?";
                $reqParams = [$contractId];
                if ($user['role'] === 'external') {
                    $reqSql .= " AND AssignedSide = 'Counterparty'";
                }
                $reqSql .= " ORDER BY RequestedAt DESC LIMIT 10";
                $requests = db_query($reqSql, $reqParams)->fetchAll();
            } catch (Throwable) {
                $requests = [];
            }

            // Load documents summary (respect IsVisibleToPartner for external users)
            $docs = [];
            try {
                $docSql = "SELECT d.DocumentName, d.DocumentType, d.IsVisibleToPartner,
                                  cv.VersionNumber, cv.UploadedAt
                           FROM Document d
                           LEFT JOIN ContractVersion cv ON cv.DocumentID = d.DocumentID AND cv.IsCurrent = 1
                           WHERE d.ContractID = ?";
                if ($user['role'] === 'external') {
                    $docSql .= " AND d.IsVisibleToPartner = 1";
                }
                $docSql .= " ORDER BY d.DocumentID DESC LIMIT 10";
                $docs = db_query($docSql, [$contractId])->fetchAll();
            } catch (Throwable) {
                $docs = [];
            }

            // Digital signature state (same source of truth as the detail page).
            $signature = null;
            try {
                if (db_table_exists('ContractSignature')) {
                    $sigRow = SignatureModel::getLatestForContract($contractId);
                    if ($sigRow) {
                        $signature = [
                            'WorkflowStatus' => $sigRow['WorkflowStatus'],
                            'SignedAt'       => $sigRow['SignedAt'],
                            'Reference'      => $sigRow['SignatureReference'],
                            'Mode'           => SIGNATURE_PROVIDER_CONFIGURED
                                ? 'external provider: ' . SIGNATURE_PROVIDER
                                : 'internal electronic signature (explicit mutual authorization + SHA-256; not legal PKI)',
                        ];
                    }
                }
            } catch (Throwable) {
                $signature = null;
            }

            $context = [
                'ContractID'       => (int)$contract['ContractID'],
                'ContractCode'     => $contract['ContractCode'],
                'ContractTitle'    => $contract['ContractTitle'],
                'ContractType'     => $contract['ContractType'],
                'Status'           => $contract['Status'],
                'Counterparty'     => $contract['CounterpartyName'],
                'CounterpartyType' => $contract['CounterpartyType'],
                'Department'       => $contract['DepartmentName'],
                'Owner'            => $contract['OwnerName'],
                'StartDate'        => $contract['StartDate'],
                'EndDate'          => $contract['EndDate'],
                'ContractValue'    => $contract['ContractValue'] !== null
                    ? ($contract['ContractValue'] . ' ' . ($contract['Currency'] ?? 'VND'))
                    : null,
                'Summary'          => $contract['Summary'],
                'ContractRequests' => $requests,
                'Documents'        => $docs,
            ];
            if ($signature !== null) {
                $context['Signature'] = $signature;
            }

            // External partners must not receive internal staff/department/internal-note data.
            if ($user['role'] === 'external') {
                unset($context['Department'], $context['Owner'], $context['Summary']);
            }

            // Include latest review feedback for internal roles
            if ($user['role'] !== 'external') {
                try {
                    $reviews = db_query(
                        "SELECT ReviewStatus, Comments, SubmittedAt, ReviewedAt
                         FROM Review
                         WHERE ContractID = ?
                         ORDER BY SubmittedAt DESC
                         LIMIT 5",
                        [$contractId]
                    )->fetchAll();
                    if ($reviews) {
                        $context['RecentReviews'] = $reviews;
                    }
                } catch (Throwable) {
                    // Non-fatal
                }
            }

            return ['context' => $context, 'unauthorized' => false];
        } catch (Throwable) {
            return ['context' => null, 'unauthorized' => false];
        }
    }

    /**
     * Start a new conversation
     */
    private static function handleStartConversation(array $user, array $input): void
    {
        if (!AIService::isAvailable()) {
            json_response([
                'error' => __('AI service is not configured. Please add GEMINI_API_KEY to the .env file.'),
                'code'  => 'ai_unavailable',
            ], 503);
        }

        $title = trim((string)($input['title'] ?? 'New Conversation')) ?: 'New Conversation';

        try {
            $conversationId = AIChatModel::createConversation($user['account_id'], $title);

            $welcomeMessage = self::getWelcomeMessage($user);
            AIChatModel::addMessage(
                $conversationId,
                'assistant',
                $welcomeMessage,
                $user['role']
            );

            json_response([
                'success'         => true,
                'conversation_id' => $conversationId,
                'title'           => $title,
                'welcome_message' => $welcomeMessage,
            ]);
        } catch (Throwable $e) {
            error_log('AI conversation create error: ' . $e->getMessage());
            json_response(['error' => __('Failed to create conversation. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Send a message and get Gemini AI response
     */
    private static function handleSendMessage(array $user, array $input): void
    {
        if (!AIService::isAvailable()) {
            json_response([
                'error' => __('AI service is not configured. Please add GEMINI_API_KEY to the .env file.'),
                'code'  => 'ai_unavailable',
            ], 503);
        }

        $conversationId = (int)($input['conversation_id'] ?? 0);
        $contractId     = (int)($input['contract_id'] ?? 0);
        $message        = trim((string)($input['message'] ?? ''));

        if (!$conversationId) {
            json_response(['error' => __('Conversation ID required')], 400);
        }

        if ($message === '') {
            json_response(['error' => __('Message cannot be empty')], 400);
        }

        if (!mb_check_encoding($message, 'UTF-8')) {
            json_response(['error' => __('Message contains invalid characters. Please re-enter your message.')], 400);
        }

        if (mb_strlen($message, 'UTF-8') > 8000) {
            json_response(['error' => __('Message is too long. Please limit messages to 8,000 characters.')], 400);
        }

        // Verify conversation belongs to user
        $conversation = AIChatModel::getConversationWithMessages($conversationId, $user['account_id']);
        if (!$conversation) {
            json_response(['error' => __('Conversation not found or access denied')], 404);
        }

        try {
            // Save user message
            AIChatModel::addMessage(
                $conversationId,
                'user',
                $message,
                $user['role']
            );

            // Resolve user organization / partner context
            $partnerInfo  = ($user['role'] === 'external') ? self::getExternalPartnerInfo((int)$user['account_id']) : null;
            $externalCpId = $partnerInfo ? (int)$partnerInfo['CounterpartyID'] : null;

            // Load live contract context if contract_id was sent
            $ctxResult = self::loadContractContext($contractId, $user, $externalCpId);

            $systemPrompt = AIService::getRoleBasedSystemPrompt(
                $user['role'],
                [
                    'name'                            => $user['name'],
                    'dept'                            => $user['dept'],
                    'company'                         => $partnerInfo['CompanyName'] ?? '',
                    'unauthorized_contract_requested' => $ctxResult['unauthorized'],
                ],
                $ctxResult['context']
            );

            // Build message history for Gemini (limit to recent 20 turns for token efficiency)
            $historyMessages = array_slice($conversation['messages'] ?? [], -20);
            $aiMessages      = [];

            foreach ($historyMessages as $msg) {
                $role = ($msg['SenderType'] === 'user') ? 'user' : 'assistant';
                $aiMessages[] = ['role' => $role, 'content' => $msg['Content']];
            }
            $aiMessages[] = ['role' => 'user', 'content' => $message];

            $aiResponse = AIService::chatCompletion($aiMessages, [
                'system_prompt' => $systemPrompt,
                'question' => $message,
            ]);

            $assistantMsgId = AIChatModel::addMessage(
                $conversationId,
                'assistant',
                $aiResponse['response'],
                $user['role'],
                [
                    'model'           => $aiResponse['model'],
                    'tokens_used'     => $aiResponse['tokens_used'],
                    'processing_time' => $aiResponse['processing_time'],
                    'contract_id'     => $contractId ?: null,
                ]
            );

            json_response([
                'success'         => true,
                'response'        => $aiResponse['response'],
                'conversation_id' => $conversationId,
                'message_id'      => $assistantMsgId,
                'model'           => $aiResponse['model'],
            ]);
        } catch (Throwable $e) {
            error_log('Gemini AI chat error: ' . $e->getMessage());
            json_response(['error' => __('The AI service could not complete this request. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Get user's conversations
     */
    private static function handleGetConversations(array $user, array $input): void
    {
        $activeOnly = ($input['active_only'] ?? 'true') === 'true';

        try {
            $conversations = AIChatModel::getUserConversations($user['account_id'], $activeOnly);
            json_response([
                'success'       => true,
                'conversations' => $conversations,
            ]);
        } catch (Exception $e) {
            error_log('AI get conversations error: ' . $e->getMessage());
            json_response(['error' => __('Failed to load conversations. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Get specific conversation with messages
     */
    private static function handleGetConversation(array $user, array $input): void
    {
        $conversationId = (int)($input['conversation_id'] ?? 0);

        if (!$conversationId) {
            json_response(['error' => __('Conversation ID required')], 400);
        }

        try {
            $conversation = AIChatModel::getConversationWithMessages($conversationId, $user['account_id']);

            if (!$conversation) {
                json_response(['error' => __('Conversation not found or access denied')], 404);
            }

            json_response([
                'success'      => true,
                'conversation' => $conversation,
            ]);
        } catch (Exception $e) {
            error_log('AI get conversation error: ' . $e->getMessage());
            json_response(['error' => __('Failed to load the conversation. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Update conversation title
     */
    private static function handleUpdateTitle(array $user, array $input): void
    {
        $conversationId = (int)($input['conversation_id'] ?? 0);
        $title          = trim((string)($input['title'] ?? ''));

        if (!$conversationId) {
            json_response(['error' => __('Conversation ID required')], 400);
        }

        if ($title === '') {
            json_response(['error' => __('Title cannot be empty')], 400);
        }

        try {
            $success = AIChatModel::updateConversationTitle($conversationId, $user['account_id'], $title);

            if ($success) {
                json_response(['success' => true, 'title' => $title]);
            } else {
                json_response(['error' => __('Failed to update title or access denied')], 400);
            }
        } catch (Exception $e) {
            error_log('AI update title error: ' . $e->getMessage());
            json_response(['error' => __('Failed to update the conversation title. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Clear conversation messages
     */
    private static function handleClearConversation(array $user, array $input): void
    {
        $conversationId = (int)($input['conversation_id'] ?? 0);

        if (!$conversationId) {
            json_response(['error' => __('Conversation ID required')], 400);
        }

        try {
            $success = AIChatModel::clearConversationMessages($conversationId, $user['account_id']);

            if ($success) {
                $welcomeMessage = self::getWelcomeMessage($user);
                AIChatModel::addMessage(
                    $conversationId,
                    'assistant',
                    $welcomeMessage,
                    $user['role']
                );

                json_response(['success' => true, 'welcome_message' => $welcomeMessage]);
            } else {
                json_response(['error' => __('Failed to clear conversation or access denied')], 400);
            }
        } catch (Exception $e) {
            error_log('AI clear conversation error: ' . $e->getMessage());
            json_response(['error' => __('Failed to clear the conversation. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Archive conversation
     */
    private static function handleArchiveConversation(array $user, array $input): void
    {
        $conversationId = (int)($input['conversation_id'] ?? 0);

        if (!$conversationId) {
            json_response(['error' => __('Conversation ID required')], 400);
        }

        try {
            $success = AIChatModel::archiveConversation($conversationId, $user['account_id']);

            if ($success) {
                json_response(['success' => true]);
            } else {
                json_response(['error' => __('Failed to archive conversation or access denied')], 400);
            }
        } catch (Exception $e) {
            error_log('AI archive conversation error: ' . $e->getMessage());
            json_response(['error' => __('Failed to archive the conversation. Please try again.'), 'code' => 'ai_error'], 500);
        }
    }

    /**
     * Get role-specific welcome message
     */
    private static function getWelcomeMessage(array $user): string
    {
        $greeting = __('Hello :name! ', ['name' => $user['name'] ?: __('there')]);

        switch ($user['role']) {
            case 'admin':
                return $greeting . __("I'm your Vinamilk CLM AI Assistant (Gemini). I can help with contract approvals, workflow guidance, expiration & risk insights, or legal reference questions in Vietnamese or English. How can I assist you today?");

            case 'staff':
                $dept = $user['dept'] ? __(' from the :dept department', ['dept' => $user['dept']]) : "";
                return $greeting . __("I'm your Vinamilk CLM AI Assistant:dept. I can help you create ContractRequests/proposals, understand contract statuses, check documents, or answer legal reference questions in Vietnamese or English. What would you like help with?", ['dept' => $dept]);

            case 'external':
                return $greeting . __("I'm your AI Assistant for the Vinamilk Partner Portal. I can help explain your company's contracts, guide you on reviewing proposals or responding to document requests, and answer questions in Vietnamese or English. How can I help you today?");

            default:
                return $greeting . __("I'm your AI Assistant for the Vinamilk Contract Management System. How can I help you today?");
        }
    }
}
