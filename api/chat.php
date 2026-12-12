<?php
/**
 * AI Chat API Endpoint
 * Routes: /api/chat.php?action=...
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Controllers/AIChatController.php';

// Set CORS headers for API access
header('Access-Control-Allow-Origin: ' . BASE_URL);
header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// Set JSON content type
header('Content-Type: application/json; charset=utf-8');

// Never let PHP warnings/notices corrupt the JSON body (they are still logged).
ini_set('display_errors', '0');
// Gemini calls can legitimately take longer than PHP's default 30s limit.
if (function_exists('set_time_limit')) { @set_time_limit(180); }

// State-changing chat actions must use POST (blocks GET-driven mutations).
$reqAction = $_GET['action'] ?? $_POST['action'] ?? '';
if ($reqAction !== '' && $_SERVER['REQUEST_METHOD'] !== 'POST'
    && in_array($reqAction, ['start_conversation', 'send_message', 'update_title', 'clear_conversation', 'archive_conversation'], true)) {
    json_response(['error' => __('This action requires POST.')], 405);
}

// CSRF: this endpoint is called by same-origin JS which sends X-CSRF-Token.
// Tokens are not consumed here so the same page session can make many calls.
session_start_safe();
if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    $csrf = $_POST[CSRF_TOKEN_NAME] ?? ($_SERVER['HTTP_X_CSRF_TOKEN'] ?? '');
    if (empty($_SESSION[CSRF_TOKEN_NAME]) || !is_string($csrf) || !hash_equals($_SESSION[CSRF_TOKEN_NAME], $csrf)) {
        json_response(['error' => __('Invalid or missing CSRF token. Please refresh the page.'), 'code' => 'csrf_failed'], 403);
    }
}

try {
    // Handle the API request
    AIChatController::handleRequest();
} catch (Throwable $e) {
    error_log('AI chat API error: ' . $e->getMessage());
    json_response(['error' => __('AI service error. Please try again.'), 'code' => 'ai_error'], 500);
}
?>