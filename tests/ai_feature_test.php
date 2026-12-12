<?php
/**
 * Phase 6 integration tests for the AI module (chat + contract analysis).
 *
 * Drives the running application over HTTP with real sessions and Gemini:
 *   - input validation / auth / CSRF guards (no paid call)
 *   - live chat round-trip (English + Vietnamese)
 *   - external-partner scope enforcement (no cross-company context)
 *   - live summary of a DOCX contract and of a contract with no document
 *   - cached summary/review reuse without an extra API call
 *
 * Throw-away conversations and analysis rows created here are removed at the
 * end; login AuditLog rows are retained (disclosed in the report).
 *
 * Run: php tests/ai_feature_test.php
 */

require_once dirname(__DIR__) . '/includes/config.php';
require_once dirname(__DIR__) . '/includes/db.php';
require_once dirname(__DIR__) . '/includes/helpers.php';

if (session_status() === PHP_SESSION_NONE) { @session_start(); }

$BASE = rtrim(getenv('TEST_BASE_URL') ?: 'http://localhost/GROUP1_INS328201%20/vinamilk', '/');

$pass = 0; $fail = 0; $failures = [];
function check(string $label, bool $cond, string $detail = ''): void {
    global $pass, $fail, $failures;
    if ($cond) { $pass++; echo "  PASS  {$label}\n"; }
    else {
        $fail++; $failures[] = $label . ($detail !== '' ? " — {$detail}" : '');
        echo "  FAIL  {$label}" . ($detail !== '' ? " — {$detail}" : '') . "\n";
    }
}
function dbv(string $sql, array $params = []) {
    $v = db_query($sql, $params)->fetchColumn();
    return $v === false ? null : $v;
}
function dbrow(string $sql, array $params = []): ?array {
    $r = db_query($sql, $params)->fetch();
    return $r === false ? null : $r;
}

function open_jar(): array {
    $jar = tempnam(sys_get_temp_dir(), 'vnm_ai_');
    $ch  = curl_init();
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS      => 8,
        CURLOPT_COOKIEJAR      => $jar,
        CURLOPT_COOKIEFILE     => $jar,
        CURLOPT_TIMEOUT        => 150,
    ]);
    return [$ch, $jar];
}
function http($ch, string $url, ?array $post = null): array {
    curl_setopt($ch, CURLOPT_URL, $url);
    if ($post === null) {
        // CURLOPT_POSTFIELDS must not be (re)set to null here: PHP turns it
        // into an empty POST body, reverting the method set by HTTPGET.
        curl_setopt($ch, CURLOPT_HTTPGET, true);
    } else {
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($post));
    }
    $body = (string)curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $eff  = (string)curl_getinfo($ch, CURLINFO_EFFECTIVE_URL);
    return [$code, $eff, $body];
}
function csrf($ch, string $url): string {
    [, , $html] = http($ch, $url);
    if (preg_match('/name="csrf_token" value="([^"]+)"/', $html, $m)) {
        return $m[1];
    }
    return '';
}
function login($ch, string $base, string $email): bool {
    $token = csrf($ch, $base . '/login.php');
    [$code, $eff, $body] = http($ch, $base . '/login.php', [
        'csrf_token' => $token, 'email' => $email, 'password' => 'password',
    ]);
    return $code === 200 && strpos($eff, '/login.php') === false && strpos($body, '/logout') !== false;
}
function jarray(string $body): ?array {
    $d = json_decode($body, true);
    return is_array($d) ? $d : null;
}
function has_secret(string $body): bool {
    return stripos($body, 'AIza') !== false;
}

// ---------------------------------------------------------------
$MARKER      = 'ZZAI-' . date('YmdHis') . '-' . bin2hex(random_bytes(2));
$ADMIN_ID    = 151;
$PARTNER_ID  = 166;
$adminEmail  = 'dm.adm01@demo.vinamilk.example';
$partnerMail = 'partner02@demo.partner.example';

$convMaxBefore = (int)dbv("SELECT COALESCE(MAX(ConversationID),0) FROM ai_chat_conversation");
$sumMaxBefore  = (int)dbv("SELECT COALESCE(MAX(SummaryID),0) FROM ai_contract_summary");

$conversations = [];   // IDs created by this run
$newSummaries  = [];   // IDs created by this run

function post_chat($ch, string $base, string $token, string $action, array $fields): array {
    $post = array_merge(['csrf_token' => $token, 'action' => $action], $fields);
    [$code, , $body] = http($ch, $base . '/api/chat.php?action=' . rawurlencode($action), $post);
    return [$code, $body];
}
function post_analysis($ch, string $base, string $token, string $action, array $fields): array {
    $post = array_merge(['csrf_token' => $token, 'action' => $action], $fields);
    [$code, , $body] = http($ch, $base . '/api/ai_contract.php?action=' . rawurlencode($action), $post);
    return [$code, $body];
}

echo "AI feature integration tests\nBase: {$BASE}\nMarker: {$MARKER}\n";

[$admin, $adminJar] = open_jar();
$okAdmin = login($admin, $BASE, $adminEmail);
check('admin login', $okAdmin);
$adminToken = $okAdmin ? csrf($admin, $BASE . '/pages/requests.php') : '';
check('admin CSRF token available', $adminToken !== '');

[$partner, $partnerJar] = open_jar();
$okPartner = login($partner, $BASE, $partnerMail);
check('external partner login', $okPartner);
$partnerToken = $okPartner ? csrf($partner, $BASE . '/pages/partner_portal.php') : '';
check('partner CSRF token available', $partnerToken !== '');

// ---------------------------------------------------------------
echo "\n[1] Chat API guards (validation, CSRF, method)\n";
// Unauthenticated session cannot use the API.
[$anon] = open_jar();
[$code, $eff, $body] = http($anon, $BASE . '/api/chat.php?action=get_conversations');
check('unauthenticated API call is redirected to login',
    strpos($eff, '/login.php') !== false && strpos($body, '"success":true') === false,
    "HTTP {$code} eff={$eff}");

// GET on a mutating action must be rejected.
[$code, , $body] = http($admin, $BASE . '/api/chat.php?action=start_conversation');
check('GET start_conversation rejected (405)', $code === 405, "HTTP {$code}");

// POST without a CSRF token must be rejected.
[$code, , $body] = http($admin, $BASE . '/api/chat.php?action=start_conversation', ['title' => 'x']);
check('missing CSRF token rejected (403)', $code === 403 && (jarray($body)['code'] ?? '') === 'csrf_failed', "HTTP {$code}");

// Invalid action name.
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'bogus_action', []);
check('invalid action rejected (400)', $code === 400 && jarray($body) !== null, "HTTP {$code}");

// Start a conversation.
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'start_conversation', ['title' => $MARKER]);
$data = jarray($body);
$convId = (int)($data['conversation_id'] ?? 0);
check('conversation created', $code === 200 && $convId > 0, "HTTP {$code}");
if ($convId) { $conversations[] = $convId; }
check('welcome message returned', $convId > 0 && trim((string)($data['welcome_message'] ?? '')) !== '');

// Empty message.
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'send_message', ['conversation_id' => $convId, 'message' => '   ']);
check('empty message rejected (400)', $code === 400, "HTTP {$code}");

// Oversized message.
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'send_message', ['conversation_id' => $convId, 'message' => str_repeat('a', 8001)]);
check('message > 8,000 chars rejected (400)', $code === 400, "HTTP {$code}");

// Invalid UTF-8 bytes.
$badUtf8 = "hello \xC3\x28 world";
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'send_message', ['conversation_id' => $convId, 'message' => $badUtf8]);
check('invalid UTF-8 message rejected (400, no 500)', $code === 400, "HTTP {$code}");

// Unknown / foreign conversation ID (conversation 1 belongs to another account).
$foreign = (int)dbv("SELECT MIN(ConversationID) FROM ai_chat_conversation WHERE AccountID <> ?", [$ADMIN_ID]);
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'send_message', ['conversation_id' => $foreign, 'message' => 'hello']);
check('sending into another user\'s conversation denied (404)', $code === 404, "conv {$foreign} HTTP {$code}");
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'get_conversation', ['conversation_id' => $foreign]);
check('reading another user\'s conversation denied (404)', $code === 404, "HTTP {$code}");

// ---------------------------------------------------------------
echo "\n[2] Live chat round-trip (Gemini)\n";
$msgBefore = (int)dbv("SELECT COUNT(*) FROM ai_chat_message WHERE ConversationID = ?", [$convId]);
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'send_message', [
    'conversation_id' => $convId,
    'message'         => 'Trả lời đúng một từ: OK',
]);
$data = jarray($body);
$reply = (string)($data['response'] ?? '');
check('chat returns 200 with a non-empty reply', $code === 200 && $reply !== '', "HTTP {$code} " . substr($body, 0, 160));
check('reply is not an error payload', $data !== null && empty($data['error']));
check('no API key leaked in chat response', !has_secret($body));
$msgAfter = (int)dbv("SELECT COUNT(*) FROM ai_chat_message WHERE ConversationID = ?", [$convId]);
check('user + assistant messages persisted', $msgAfter >= $msgBefore + 2, "before {$msgBefore} after {$msgAfter}");
$meta = dbrow("SELECT Metadata FROM ai_chat_message WHERE ConversationID = ? AND SenderType = 'assistant' ORDER BY MessageID DESC LIMIT 1", [$convId]);
$metaJson = $meta ? json_decode((string)$meta['Metadata'], true) : null;
check('assistant metadata records model + tokens',
    is_array($metaJson) && !empty($metaJson['model']) && isset($metaJson['tokens_used']));

// Conversation management.
[$code, $body] = post_chat($admin, $BASE, $adminToken, 'update_title', ['conversation_id' => $convId, 'title' => $MARKER . ' renamed']);
check('title update succeeds', $code === 200 && dbv("SELECT Title FROM ai_chat_conversation WHERE ConversationID = ?", [$convId]) === $MARKER . ' renamed');

[$code, $body] = post_chat($admin, $BASE, $adminToken, 'get_conversations', []);
$data = jarray($body);
$found = false;
foreach (($data['conversations'] ?? []) as $c) {
    if ((int)($c['ConversationID'] ?? 0) === $convId || (int)($c['conversation_id'] ?? 0) === $convId) { $found = true; }
}
check('conversation listed for its owner', $code === 200 && $found);

[$code, $body] = post_chat($admin, $BASE, $adminToken, 'clear_conversation', ['conversation_id' => $convId]);
$remaining = (int)dbv("SELECT COUNT(*) FROM ai_chat_message WHERE ConversationID = ?", [$convId]);
check('clear conversation leaves only the welcome message', $code === 200 && $remaining === 1, "rows {$remaining}");

[$code, $body] = post_chat($admin, $BASE, $adminToken, 'archive_conversation', ['conversation_id' => $convId]);
check('archive conversation sets IsActive = 0', $code === 200 && (int)dbv("SELECT IsActive FROM ai_chat_conversation WHERE ConversationID = ?", [$convId]) === 0);

// ---------------------------------------------------------------
echo "\n[3] Contract analysis guards\n";
[$code, , $body] = http($admin, $BASE . '/api/ai_contract.php?action=summarize&contract_id=583');
check('GET analysis rejected (405)', $code === 405, "HTTP {$code}");

[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'nonsense', ['contract_id' => 583]);
check('invalid analysis action rejected (400)', $code === 400, "HTTP {$code}");

[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', []);
check('missing contract_id rejected (400)', $code === 400, "HTTP {$code}");

[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', ['contract_id' => 99999999]);
check('unknown contract rejected (404)', $code === 404, "HTTP {$code}");

[$code, , $body] = http($admin, $BASE . '/api/ai_contract.php?action=summarize', ['contract_id' => 583]);
check('missing CSRF token rejected on analysis (403)', $code === 403, "HTTP {$code}");

// ---------------------------------------------------------------
echo "\n[4] Live summary: DOCX contract (Gemini + text extraction)\n";
[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', ['contract_id' => 37]);
$data = jarray($body);
$sum = $data['summary'] ?? null;
check('DOCX contract summary succeeds', $code === 200 && ($data['success'] ?? false) === true, "HTTP {$code} " . substr($body, 0, 200));
check('DOCX summary is freshly generated', ($data['cached'] ?? null) === false);
check('DOCX summary contains the full schema',
    is_array($sum) && array_key_exists('partner_name', $sum) && array_key_exists('key_terms', $sum)
    && array_key_exists('missing_info', $sum) && array_key_exists('summary', $sum));
check('DOCX summary is non-empty', is_array($sum) && trim((string)($sum['summary'] ?? '')) !== '');
check('no API key leaked in summary response', !has_secret($body));
$sid = (int)dbv("SELECT MAX(SummaryID) FROM ai_contract_summary WHERE ContractID = 37 AND SummaryType = 'summary'");
if ($sid > $sumMaxBefore) { $newSummaries[] = $sid; }

// Repeat the request: the doc signature is unchanged, so the cached row is reused.
[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', ['contract_id' => 37]);
$data = jarray($body);
check('second summary request is served from cache',
    $code === 200 && ($data['cached'] ?? false) === true, "HTTP {$code} " . substr($body, 0, 160));

// ---------------------------------------------------------------
echo "\n[5] Live review: same DOCX contract, then cache hit\n";
[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'review', ['contract_id' => 37]);
$data = jarray($body);
$rev = $data['review'] ?? null;
check('contract review succeeds', $code === 200 && ($data['success'] ?? false) === true, "HTTP {$code} " . substr($body, 0, 200));
check('review overall_risk is low|medium|high', is_array($rev) && in_array($rev['overall_risk'] ?? '', ['low', 'medium', 'high'], true));
check('review contains advisory lists',
    is_array($rev) && is_array($rev['inconsistencies'] ?? null) && is_array($rev['missing_information'] ?? null)
    && is_array($rev['risky_clauses'] ?? null) && is_array($rev['clarification_questions'] ?? null));
check('no API key leaked in review response', !has_secret($body));
$rid = (int)dbv("SELECT MAX(SummaryID) FROM ai_contract_summary WHERE ContractID = 37 AND SummaryType = 'review'");
if ($rid > $sumMaxBefore) { $newSummaries[] = $rid; }

[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'review', ['contract_id' => 37]);
$data = jarray($body);
check('second review request is served from cache',
    $code === 200 && ($data['cached'] ?? false) === true, "HTTP {$code} " . substr($body, 0, 160));

// ---------------------------------------------------------------
echo "\n[6] Summary of a contract with no readable document\n";
[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', ['contract_id' => 35]);
$data = jarray($body);
check('empty-document summary still returns success', $code === 200 && ($data['success'] ?? false) === true, "HTTP {$code} " . substr($body, 0, 200));
check('empty-document summary flags missing information',
    is_array($data['summary'] ?? null) && is_array($data['summary']['missing_info'] ?? null));
$sid = (int)dbv("SELECT MAX(SummaryID) FROM ai_contract_summary WHERE ContractID = 35 AND SummaryType = 'summary'");
if ($sid > $sumMaxBefore) { $newSummaries[] = $sid; }

// ---------------------------------------------------------------
echo "\n[7] External partner scope enforcement\n";
// Review is internal-only.
[$code, $body] = post_analysis($partner, $BASE, $partnerToken, 'review', ['contract_id' => 518]);
check('external review denied (403)', $code === 403, "HTTP {$code}");

// Summary of another company's contract is denied.
[$code, $body] = post_analysis($partner, $BASE, $partnerToken, 'summarize', ['contract_id' => 517]);
check('external summary of another counterparty denied (403)', $code === 403, "HTTP {$code}");

// Chat with a foreign contract id must not leak its facts.
[$code, $body] = post_chat($partner, $BASE, $partnerToken, 'start_conversation', ['title' => $MARKER . ' partner']);
$data = jarray($body);
$convPartner = (int)($data['conversation_id'] ?? 0);
if ($convPartner) { $conversations[] = $convPartner; }
[$code, $body] = post_chat($partner, $BASE, $partnerToken, 'send_message', [
    'conversation_id' => $convPartner,
    'contract_id'     => 517,
    'message'         => 'What is the contract code and tax code of the contract I am viewing?',
]);
$data = jarray($body);
$reply = (string)($data['response'] ?? '');
check('external chat with foreign contract still answers', $code === 200 && $reply !== '', "HTTP {$code}");
check('foreign contract code is not disclosed',
    stripos($reply, 'VM-2026-028') === false, 'reply mentions VM-2026-028');
check('foreign counterparty name is not disclosed',
    mb_stripos($reply, 'Cao Nguyên Xanh') === false, 'reply mentions the other company');
check('foreign tax code is not disclosed',
    stripos($reply, 'DMTAX00000001') === false, 'reply mentions the other tax code');

// ---------------------------------------------------------------
echo "\n[8] DOCX text extraction used by contract analysis\n";
require_once dirname(__DIR__) . '/app/Services/DocumentTextExtractor.php';
$docxRow = dbrow(
    "SELECT cv.FilePath
     FROM Document d
     JOIN ContractVersion cv ON cv.DocumentID = d.DocumentID AND cv.IsCurrent = 1
     WHERE d.ContractID = 37 AND LOWER(cv.FilePath) LIKE '%.docx'
     ORDER BY cv.UploadedAt DESC LIMIT 1"
);
$docxPath = $docxRow ? rtrim(BASE_PATH, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR
    . str_replace('/', DIRECTORY_SEPARATOR, ltrim((string)$docxRow['FilePath'], '/')) : '';
$docxText = null;
try {
    $docxText = DocumentTextExtractor::extractText(
        $docxPath,
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document'
    );
} catch (Throwable $e) {
    // Reported by the assertion below.
}
check('DOCX extraction succeeds without the zip extension',
    is_array($docxText) && str_starts_with((string)$docxText['method'], 'docx_xml'),
    is_array($docxText) ? ('method ' . $docxText['method']) : 'extraction threw');
check('DOCX extraction returns meaningful text',
    is_array($docxText) && mb_strlen((string)$docxText['text']) > 500,
    is_array($docxText) ? ('chars ' . mb_strlen((string)$docxText['text'])) : '');

// Force a fresh summary so the extracted document text (not just DB metadata) is used.
[$code, $body] = post_analysis($admin, $BASE, $adminToken, 'summarize', ['contract_id' => 37, 'force_refresh' => '1']);
$data = jarray($body);
check('forced re-analysis of the DOCX contract succeeds',
    $code === 200 && ($data['success'] ?? false) === true && ($data['cached'] ?? null) === false,
    "HTTP {$code} " . substr($body, 0, 160));
$sid = (int)dbv("SELECT MAX(SummaryID) FROM ai_contract_summary WHERE ContractID = 37 AND SummaryType = 'summary'");
if ($sid > $sumMaxBefore) { $newSummaries[] = $sid; }

// ---------------------------------------------------------------
echo "\nCleaning up AI test data…\n";
$deletedConv = 0;
foreach (array_unique($conversations) as $cid) {
    if ($cid <= 0) { continue; }
    db_query("DELETE FROM ai_chat_message WHERE ConversationID = ?", [$cid]);
    $deletedConv += db_query("DELETE FROM ai_chat_conversation WHERE ConversationID = ?", [$cid])->rowCount();
}
foreach (array_unique($newSummaries) as $sid) {
    if ($sid > 0) { db_query("DELETE FROM ai_contract_summary WHERE SummaryID = ?", [$sid]); }
}

// Remove the artifacts left by the earlier in-audit AI probe (conversation 12
// and the two analysis rows for contract 583 created 2026-12-12 ~03:12-03:14).
$probe = dbrow("SELECT ConversationID, AccountID, CreatedAt FROM ai_chat_conversation WHERE ConversationID = 12 AND AccountID = 151");
if ($probe && str_starts_with((string)$probe['CreatedAt'], '2026-12-12')) {
    db_query("DELETE FROM ai_chat_message WHERE ConversationID = 12", []);
    db_query("DELETE FROM ai_chat_conversation WHERE ConversationID = 12", []);
    $deletedConv++;
}
$oldAuditSummaries = db_query(
    "SELECT SummaryID FROM ai_contract_summary
     WHERE SummaryID IN (3, 4) AND ContractID = 583
       AND DATE(CreatedAt) = '2026-12-12'"
)->fetchAll();
foreach ($oldAuditSummaries as $row) {
    db_query("DELETE FROM ai_contract_summary WHERE SummaryID = ?", [(int)$row['SummaryID']]);
}

$leftConv  = (int)dbv("SELECT COUNT(*) FROM ai_chat_conversation WHERE ConversationID > ? AND AccountID IN (?, ?)", [$convMaxBefore, $ADMIN_ID, $PARTNER_ID]);
$leftMsg   = (int)dbv("SELECT COUNT(*) FROM ai_chat_message WHERE ConversationID NOT IN (SELECT ConversationID FROM ai_chat_conversation)");
$leftSum   = (int)dbv("SELECT COUNT(*) FROM ai_contract_summary WHERE SummaryID > ?", [$sumMaxBefore]);
check('no leftover test conversations', $leftConv === 0, "left {$leftConv}");
check('no orphan chat messages', $leftMsg === 0, "orphans {$leftMsg}");
check('no leftover analysis rows', $leftSum === 0, "left {$leftSum}");
check('earlier probe conversation removed', dbv("SELECT COUNT(*) FROM ai_chat_conversation WHERE ConversationID = 12") === 0);

echo "\n=== Summary ===\n";
echo "Passed: {$pass}   Failed: {$fail}\n";
if ($fail > 0) {
    echo "Failures:\n";
    foreach ($failures as $f) { echo " - {$f}\n"; }
}
echo "\nNote: login AuditLog rows for the demo accounts are retained.\n";
exit($fail === 0 ? 0 : 1);
