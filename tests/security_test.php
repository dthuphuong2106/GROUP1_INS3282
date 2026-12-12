<?php
/**
 * Phase 7 security tests.
 *
 * Exercises the running application over HTTP:
 *   [1] sensitive files / internal tooling blocked, security headers
 *   [2] login CSRF, session-ID regeneration, cookie flags, DEV_MODE, error leakage
 *   [3] role-based access control (settings / reports / contracts)
 *   [4] IDOR on documents and signing artifacts
 *   [5] stored XSS escaping (throw-away proposal, removed afterwards)
 *   [6] SQL injection and reflected XSS probes
 *
 * Test rows created here are removed at the end. Successful document/signing
 * downloads append AuditLog rows; those are retained (demo accounts only) and
 * disclosed in the audit report.
 *
 * Run: php tests/security_test.php
 */

require_once dirname(__DIR__) . '/includes/config.php';
require_once dirname(__DIR__) . '/includes/db.php';
require_once dirname(__DIR__) . '/includes/helpers.php';

$BASE = rtrim(getenv('TEST_BASE_URL') ?: 'http://localhost/GROUP1_INS328201/vinamilk', '/');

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

function open_jar(): array {
    $jar = tempnam(sys_get_temp_dir(), 'vnm_sec_');
    $ch  = curl_init();
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS      => 8,
        CURLOPT_COOKIEJAR      => $jar,
        CURLOPT_COOKIEFILE     => $jar,
        CURLOPT_TIMEOUT        => 60,
    ]);
    return [$ch, $jar];
}

/** Returns [code, effectiveUrl, headers(lowercased string), body]. */
function http_full($ch, string $url, ?array $post = null): array {
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_HEADER, true);
    if ($post === null) {
        curl_setopt($ch, CURLOPT_HTTPGET, true);
    } else {
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($post));
    }
    $raw  = (string)curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $eff  = (string)curl_getinfo($ch, CURLINFO_EFFECTIVE_URL);
    $hsz  = (int)curl_getinfo($ch, CURLINFO_HEADER_SIZE);
    $headers = strtolower(substr($raw, 0, $hsz));
    $body    = substr($raw, $hsz);
    curl_setopt($ch, CURLOPT_HEADER, false);
    return [$code, $eff, $headers, $body];
}
function http($ch, string $url, ?array $post = null): array {
    [$code, $eff, , $body] = http_full($ch, $url, $post);
    return [$code, $eff, $body];
}
function csrf($ch, string $url): string {
    [, , $html] = http($ch, $url);
    return preg_match('/name="csrf_token" value="([^"]+)"/', $html, $m) ? $m[1] : '';
}
function login($ch, string $base, string $email): bool {
    $token = csrf($ch, $base . '/login.php');
    [$code, $eff, $body] = http($ch, $base . '/login.php', [
        'csrf_token' => $token, 'email' => $email, 'password' => 'password',
    ]);
    return $code === 200 && strpos($eff, '/login.php') === false && strpos($body, '/logout') !== false;
}
function session_id_from_handle($ch): string {
    foreach ((array)curl_getinfo($ch, CURLINFO_COOKIELIST) as $line) {
        $parts = preg_split('/\s+/', (string)$line);
        if (count($parts) >= 7 && $parts[5] === SESSION_NAME) {
            return (string)$parts[6];
        }
    }
    return '';
}
function no_php_error(string $body): bool {
    foreach (['Fatal error', 'Parse error', 'Warning:', 'Notice:', 'Stack trace:', 'SQLSTATE'] as $needle) {
        if (stripos($body, $needle) !== false) return false;
    }
    return true;
}

$ADMIN_MAIL   = 'dm.adm01@demo.vinamilk.example';
$STAFF_MAIL   = 'dm.con01@demo.vinamilk.example';
$PARTNER_MAIL = 'partner02@demo.partner.example';   // AccountID 166 -> Counterparty 219

// Fixtures (see demo seed data).
$OWN_CONTRACT      = 518;   // owned by counterparty 219 (partner 166)
$FOREIGN_CONTRACT  = 517;   // counterparty 218
$OWN_DOC           = 1032;  // contract 518, visible
$HIDDEN_DOC        = 1034;  // contract 518, IsVisibleToPartner = 0
$FOREIGN_DOC       = 1029;  // contract 517, visible to its own partner only
$OWN_SIGN_RECORD   = 112;   // request 172, signer 166
$FOREIGN_SIGN_REC = 109;    // request 169, signer 165

$proposalId = 0;
$proposalCode = 'ZZSEC' . date('ymdHis');

echo "Security tests\nBase: {$BASE}\n\n";

// ---------------------------------------------------------------
echo "[1] Sensitive files and headers\n";
// ---------------------------------------------------------------
function status_of(string $url): int {
    $ch = curl_init($url);
    curl_setopt_array($ch, [CURLOPT_RETURNTRANSFER => true, CURLOPT_TIMEOUT => 30, CURLOPT_FOLLOWLOCATION => false]);
    curl_exec($ch);
    $c = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    return $c;
}
$root = 'http://localhost/GROUP1_INS328201';
$forbidden = [
    '/.git/config'                          => 'Git metadata',
    '/.git/HEAD'                            => 'Git HEAD',
    '/README.md'                            => 'repository README',
    '/vinamilk/.env'                        => '.env (API keys)',
    '/vinamilk/.env.example'                => '.env.example',
    '/vinamilk/tests/security_test.php'     => 'test runner (web)',
    '/vinamilk/tests/ai_feature_test.php'   => 'AI test runner (web)',
    '/vinamilk/includes/config.php'         => 'includes/ PHP',
    '/vinamilk/database/schema.sql'         => 'SQL schema',
    '/vinamilk/setup_ai_tables.php'         => 'setup script',
    '/vinamilk/test_db.php'                 => 'db test script',
    '/vinamilk/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf' => 'storage file',
    '/vinamilk_contract_and_document_lifecycle_management_system/pages/contract_detail.php'   => 'stale duplicate tree',
];
foreach ($forbidden as $path => $label) {
    $code = status_of($root . $path);
    check("Blocked: {$label}", in_array($code, [403, 404], true), "HTTP {$code}");
}

[$anon, $anonJar] = open_jar();
[$code, , $headers, $body] = http_full($anon, $BASE . '/login.php');
check('Login page reachable', $code === 200);
check('Header X-Content-Type-Options: nosniff', strpos($headers, 'x-content-type-options: nosniff') !== false);
check('Header X-Frame-Options: SAMEORIGIN', strpos($headers, 'x-frame-options: sameorigin') !== false);
check('Header Referrer-Policy set', strpos($headers, 'referrer-policy:') !== false);
check('No PHP errors on login page', no_php_error($body));

// ---------------------------------------------------------------
echo "\n[2] Login security\n";
// ---------------------------------------------------------------
[$victim, $victimJar] = open_jar();
$token = csrf($victim, $BASE . '/login.php');
check('CSRF token issued on login form', $token !== '');
$sidBefore = session_id_from_handle($victim);
[$code, $eff, , $body] = http_full($victim, $BASE . '/login.php', [
    'email' => $ADMIN_MAIL, 'password' => 'password',
]);
check('Login WITHOUT CSRF token rejected', $code === 200
    && strpos($eff, '/login.php') !== false
    && stripos($body, 'Security token mismatch') !== false);
check('Rejected login not authenticated', strpos($body, '/logout') === false);

[$code, $eff, $loginHeaders, $body] = http_full($victim, $BASE . '/login.php', [
    'csrf_token' => $token, 'email' => $ADMIN_MAIL, 'password' => 'password',
]);
check('Login WITH CSRF token succeeds', $code === 200
    && strpos($eff, '/login.php') === false
    && strpos($body, '/logout') !== false);
$sidAfterLogin = session_id_from_handle($victim);
check('Session ID rotated on login', $sidBefore !== '' && $sidAfterLogin !== '' && $sidAfterLogin !== $sidBefore);
check('Session cookie HttpOnly', strpos($loginHeaders, 'httponly') !== false);
check('Session cookie SameSite=Lax', stripos($loginHeaders, 'samesite=lax') !== false);

check('DEV_MODE disabled without APP_DEBUG', DEV_MODE === false);

// Error leakage on a malformed-but-typed request.
[$code, , $body] = http($victim, $BASE . '/pages/contracts.php?q=' . rawurlencode("' OR 1=1 --") . '&type=999');
check('No PHP/SQL errors leaked on contracts page', $code === 200 && no_php_error($body));

// ---------------------------------------------------------------
echo "\n[3] Role-based access control\n";
// ---------------------------------------------------------------
[$staff, $staffJar] = open_jar();
check('staff login', login($staff, $BASE, $STAFF_MAIL));
[$code, , , $body] = http_full($staff, $BASE . '/pages/settings.php');
check('Staff denied settings page (403)', $code === 403);

[$partner, $partnerJar] = open_jar();
check('external partner login', login($partner, $BASE, $PARTNER_MAIL));
[$code, , , $body] = http_full($partner, $BASE . '/pages/settings.php');
check('External denied settings page (403)', $code === 403);

[$code, $eff, $body] = http($partner, $BASE . '/pages/reports.php');
check('External redirected away from reports', $code === 200 && strpos($eff, '/reports.php') === false);
check('Reports data not rendered to external', stripos($body, 'Top Counterparties') === false);

[$code, $eff, $body] = http($partner, $BASE . '/pages/contract_detail.php?id=' . $FOREIGN_CONTRACT);
check('External cannot open foreign contract', strpos($eff, '/contracts.php') !== false
    && strpos($body, 'VM-2026-028') === false && no_php_error($body));

[$code, $eff, $body] = http($partner, $BASE . '/pages/contract_detail.php?id=' . $OWN_CONTRACT);
check('External can open own contract', $code === 200 && strpos($body, 'VM-2026-029') !== false);

[$code, $eff, $body] = http($partner, $BASE . '/pages/proposal_detail.php?id=304');
check('External cannot read unrelated proposal', stripos($body, 'CP-2026-044') === false && no_php_error($body));

// ---------------------------------------------------------------
echo "\n[4] IDOR: documents and signing artifacts\n";
// ---------------------------------------------------------------
[$code, , $body] = http($partner, $BASE . '/pages/download_document.php?doc=' . $OWN_DOC);
check('Partner downloads own visible document (PDF)', $code === 200 && strncmp($body, '%PDF', 4) === 0);

[$code, , $body] = http($partner, $BASE . '/pages/download_document.php?doc=' . $HIDDEN_DOC);
check('Partner denied own hidden document (403)', $code === 403);

[$code, , $body] = http($partner, $BASE . '/pages/download_document.php?doc=' . $FOREIGN_DOC);
check('Partner denied foreign document (403)', $code === 403);

[$code, , $body] = http($victim, $BASE . '/pages/download_document.php?doc=' . $FOREIGN_DOC);
check('Admin can download any document', $code === 200 && strncmp($body, '%PDF', 4) === 0);

[$code, , $body] = http($partner, $BASE . '/pages/signature_artifact.php?record=' . $OWN_SIGN_RECORD);
check('Partner downloads own signing artifact (PDF)', $code === 200 && strncmp($body, '%PDF', 4) === 0);

[$code, , $body] = http($partner, $BASE . '/pages/signature_artifact.php?record=' . $FOREIGN_SIGN_REC);
check('Partner denied foreign signing artifact (403)', $code === 403);

[$code, , $body] = http($victim, $BASE . '/pages/signature_artifact.php?record=' . $FOREIGN_SIGN_REC);
check('Admin can download signing artifact', $code === 200 && strncmp($body, '%PDF', 4) === 0);

[$code, $eff] = http($anon, $BASE . '/pages/signature_artifact.php?record=' . $OWN_SIGN_RECORD);
check('Anonymous signing artifact request redirects to login', strpos($eff, '/login.php') !== false);

// ---------------------------------------------------------------
echo "\n[5] Stored XSS\n";
// ---------------------------------------------------------------
$payload = '<img src=x onerror=alert(1)><script>alert("xss")</script>';
try {
    db_query(
        "INSERT INTO ContractProposal
            (ProposalCode, ProposalTitle, ContractTypeID, DepartmentID, CounterpartyID,
             ProposedByStaffID, Summary, Currency, Status, PartnerDecision, AdminDecision, RequestVersion)
         VALUES (?,?,?,?,?,?,?,?,?,?,?,?)",
        [$proposalCode, $payload, 1, 2, 219, 'DM-CON-01', 'security test row', 'VND',
         'PendingReview', 'Pending', 'Pending', 1]
    );
    $proposalId = (int)db_query("SELECT ProposalID FROM ContractProposal WHERE ProposalCode = ?", [$proposalCode])->fetchColumn();
    check('Test proposal inserted for XSS check', $proposalId > 0);

    [$code, , $body] = http($victim, $BASE . '/pages/requests.php?tab=proposals');
    check('Proposals list renders', $code === 200 && no_php_error($body));
    check('Stored XSS escaped in list (no raw <script>)', strpos($body, '<script>alert("xss")</script>') === false);
    check('Stored XSS escaped in list (entities present)', strpos($body, '&lt;img src=x onerror=alert(1)&gt;') !== false);

    [$code, , $body] = http($victim, $BASE . '/pages/proposal_detail.php?id=' . $proposalId);
    check('Proposal detail renders', $code === 200 && no_php_error($body));
    check('Stored XSS escaped in detail', strpos($body, '<img src=x onerror=alert(1)>') === false
        && strpos($body, '&lt;img src=x onerror=alert(1)&gt;') !== false);
} finally {
    if ($proposalId > 0) {
        db_query("DELETE FROM ContractProposal WHERE ProposalID = ? AND ProposalCode = ?", [$proposalId, $proposalCode]);
    }
}
check('Test proposal removed', !dbv("SELECT ProposalID FROM ContractProposal WHERE ProposalCode = ?", [$proposalCode]));

// ---------------------------------------------------------------
echo "\n[6] SQL injection / reflected XSS\n";
// ---------------------------------------------------------------
[$code, , $body] = http($victim, $BASE . '/pages/contracts.php?q=' . rawurlencode("' OR 1=1 --"));
check('SQLi probe: no error and no accidental full listing', $code === 200
    && no_php_error($body) && strpos($body, 'VM-2026-028') === false);

[$code, , $body] = http($victim, $BASE . '/pages/requests.php?tab=requests&q=' . rawurlencode("' UNION SELECT 1,2,3,4,5,6,7 --"));
check('SQLi probe (UNION) rejected without hash leakage', $code === 200 && no_php_error($body)
    && strpos($body, '$2y$') === false);

[$code, , $body] = http($victim, $BASE . '/pages/contracts.php?q=' . rawurlencode('<script>alert(1)</script>'));
check('Reflected XSS escaped', $code === 200
    && strpos($body, '<script>alert(1)</script>') === false
    && strpos($body, '&lt;script&gt;alert(1)&lt;/script&gt;') !== false);

[$code, , $body] = http($partner, $BASE . '/pages/download_document.php?doc=' . $OWN_DOC . rawurlencode(" OR 1=1"));
check('Numeric cast blocks doc ID injection', $code === 200 && strncmp($body, '%PDF', 4) === 0);

// ---------------------------------------------------------------
echo "\n----------------------------------------\n";
echo "PASS {$pass} / FAIL {$fail}\n";
if ($fail) {
    echo "Failures:\n";
    foreach ($failures as $f) echo "  - {$f}\n";
}
exit($fail === 0 ? 0 : 1);
