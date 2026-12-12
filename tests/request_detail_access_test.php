<?php
/**
 * Contract Request detail — HTTP regression test (read-only).
 *
 * Guards the behaviour restored in the request-detail fix:
 *   - Admin, the proposing staff member and the counterparty contact can open
 *     Contract Proposals and Contract Requests from the lists and read the
 *     detail pages (content, documents, review sections).
 *   - Documents preview/download as PDF and contract content streams.
 *   - Other staff / other counterparties are denied (redirect + flash).
 *   - Detail links keep their documented shape (?id=…#) and entry points exist.
 *
 * The test only performs GETs; each run does log in through the real login
 * form, so Login audit rows and Account.LastLoginAt are written for the demo
 * accounts it uses.
 *
 * Run:  php tests/request_detail_access_test.php
 * Env:  TEST_BASE_URL (default http://localhost/GROUP1_INS328201/vinamilk)
 */

$BASE = rtrim(getenv('TEST_BASE_URL') ?: 'http://localhost/GROUP1_INS328201/vinamilk', '/');

$pass = 0; $fail = 0; $failures = [];
function check(string $label, bool $cond, string $detail = ''): void {
    global $pass, $fail, $failures;
    if ($cond) { $pass++; echo "  PASS  {$label}\n"; }
    else { $fail++; $failures[] = $label . ($detail !== '' ? " — {$detail}" : ''); echo "  FAIL  {$label}" . ($detail !== '' ? " — {$detail}" : '') . "\n"; }
}

function open_jar(): array {
    $jar = tempnam(sys_get_temp_dir(), 'vnm_jar_');
    $ch  = curl_init();
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS      => 5,
        CURLOPT_COOKIEJAR      => $jar,
        CURLOPT_COOKIEFILE     => $jar,
        CURLOPT_TIMEOUT        => 30,
        CURLOPT_HEADER         => false,
    ]);
    return [$ch, $jar];
}

function fetch($ch, string $url, ?array $post = null): array {
    curl_setopt($ch, CURLOPT_URL, $url);
    if ($post !== null) {
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($post));
    } else {
        curl_setopt($ch, CURLOPT_HTTPGET, true);
    }
    $body = (string)curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $eff  = (string)curl_getinfo($ch, CURLINFO_EFFECTIVE_URL);
    $type = (string)curl_getinfo($ch, CURLINFO_CONTENT_TYPE);
    if ($body === '' && curl_errno($ch)) {
        return [0, $eff, 'CURL: ' . curl_error($ch), $type];
    }
    return [$code, $eff, $body, $type];
}

function login($ch, string $base, string $email): bool {
    [, , $html] = fetch($ch, $base . '/login.php');
    $token = '';
    if (preg_match('/name="csrf_token" value="([^"]+)"/', $html, $m)) { $token = $m[1]; }
    $post = ['email' => $email, 'password' => 'password'];
    if ($token !== '') { $post['csrf_token'] = $token; }
    [$code, $eff, $body] = fetch($ch, $base . '/login.php', $post);
    return $code === 200 && strpos($eff, '/login.php') === false && strpos($body, '/logout') !== false;
}

function no_php_error(string $body, string &$detail): bool {
    foreach (['Fatal error', 'Parse error', 'Warning: ', 'Uncaught Error', 'SQLSTATE'] as $needle) {
        if (strpos($body, $needle) !== false) { $detail = "body contains '{$needle}'"; return false; }
    }
    return true;
}

function denied(string $eff, string $body): bool {
    if (strpos($eff, 'proposal_detail.php') !== false || strpos($eff, 'request_detail.php') !== false) return false;
    return stripos($body, 'Access denied') !== false || stripos($body, 'Access Denied') !== false;
}

echo "Contract Request detail access regression test\n";
echo "Base: {$BASE}\n\n";

// ---------------------------------------------------------------
// Static shape of the detail entry points and views.
// ---------------------------------------------------------------
echo "[static]\n";
$root = dirname(__DIR__);
check('pages/proposal_detail.php exists', is_file($root . '/pages/proposal_detail.php'));
check('pages/request_detail.php exists', is_file($root . '/pages/request_detail.php'));
check('views/requests/proposal_show.php exists', is_file($root . '/app/Views/requests/proposal_show.php'));
check('views/requests/show.php exists', is_file($root . '/app/Views/requests/show.php'));
check('proposal_detail entry calls showProposal(?id)',
    is_file($root . '/pages/proposal_detail.php')
    && strpos((string)file_get_contents($root . '/pages/proposal_detail.php'), 'showProposal') !== false
    && strpos((string)file_get_contents($root . '/pages/proposal_detail.php'), "\$_GET['id']") !== false);
check('request_detail entry calls showDetail(?id)',
    is_file($root . '/pages/request_detail.php')
    && strpos((string)file_get_contents($root . '/pages/request_detail.php'), 'showDetail') !== false
    && strpos((string)file_get_contents($root . '/pages/request_detail.php'), "\$_GET['id']") !== false);
$ctrl = (string)file_get_contents($root . '/app/Controllers/RequestController.php');
check('showDetail keeps counterparty access check', strpos($ctrl, 'isPartnerContact') !== false);
check('showProposal keeps proposer access check', strpos($ctrl, 'ProposedByStaffID') !== false);

// ---------------------------------------------------------------
// Admin
// ---------------------------------------------------------------
echo "\n[admin dm.adm01]\n";
[$ch, $jarAdmin] = open_jar();
check('login', login($ch, $BASE, 'dm.adm01@demo.vinamilk.example'));

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/requests.php?tab=proposals');
$d = ''; check('proposals list 200 without PHP errors', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
check('proposals list links to proposal_detail.php?id=', strpos($body, 'proposal_detail.php?id=') !== false);

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/requests.php?tab=workflow');
$d = ''; check('workflow list 200 without PHP errors', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
check('workflow list links to request_detail.php?id=', strpos($body, 'request_detail.php?id=') !== false);

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/proposal_detail.php?id=286');
$d = ''; check('proposal 286 opens for admin', $code === 200 && strpos($eff, 'proposal_detail.php?id=286') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('proposal 286 title rendered', strpos($body, 'CP-2026-026') !== false);

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/request_detail.php?id=305');
$d = ''; check('request 305 opens for admin', $code === 200 && strpos($eff, 'request_detail.php?id=305') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('request 305 number rendered', strpos($body, '#305') !== false);

[$code, , $body, $type] = fetch($ch, $BASE . '/pages/download_document.php?doc=1029&preview=1');
check('document 1029 preview streams PDF', $code === 200 && stripos($type, 'application/pdf') === 0 && strpos($body, '%PDF') === 0, "HTTP {$code} {$type}");
[$code, , $body, $type] = fetch($ch, $BASE . '/pages/download_document.php?doc=1029');
check('document 1029 download streams PDF', $code === 200 && stripos($type, 'application/pdf') === 0 && strpos($body, '%PDF') === 0, "HTTP {$code} {$type}");

[$code, , $body, $type] = fetch($ch, $BASE . '/pages/contract_content.php?contract=583&action=preview');
check('contract 583 structured content streams PDF', $code === 200 && stripos($type, 'application/pdf') === 0 && strpos($body, '%PDF') === 0, "HTTP {$code} {$type}");

// ---------------------------------------------------------------
// Staff — proposer may read, other staff may not.
// ---------------------------------------------------------------
echo "\n[staff dm.prc01 — proposer of 286]\n";
[$ch, $jarStaff] = open_jar();
check('login', login($ch, $BASE, 'dm.prc01@demo.vinamilk.example'));
[$code, $eff, $body] = fetch($ch, $BASE . '/pages/proposal_detail.php?id=286');
$d = ''; check('proposal 286 opens for proposer', $code === 200 && strpos($eff, 'proposal_detail.php?id=286') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('proposal 286 title rendered', strpos($body, 'CP-2026-026') !== false);

echo "\n[staff dm.prc02 — not the proposer]\n";
[$ch, $jarStaff2] = open_jar();
check('login', login($ch, $BASE, 'dm.prc02@demo.vinamilk.example'));
[$code, $eff, $body] = fetch($ch, $BASE . '/pages/proposal_detail.php?id=286');
check('proposal 286 denied to other staff', denied($eff, $body), "HTTP {$code} {$eff}");

// ---------------------------------------------------------------
// External — counterparty contact may read, another partner may not.
// ---------------------------------------------------------------
echo "\n[external partner01 — contact of counterparty 218]\n";
[$ch, $jarExt] = open_jar();
check('login', login($ch, $BASE, 'partner01@demo.partner.example'));

$code = 0; $eff = ''; $body = '';
foreach (['/pages/partner_portal.php'] as $portal) {
    [$code, $eff, $body] = fetch($ch, $BASE . $portal);
}
$d = ''; check('partner portal 200 without PHP errors', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
check('partner portal links to proposal_detail.php?id=', strpos($body, 'proposal_detail.php?id=') !== false);

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/proposal_detail.php?id=286');
$d = ''; check('proposal 286 opens for partner contact', $code === 200 && strpos($eff, 'proposal_detail.php?id=286') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('proposal 286 title rendered', strpos($body, 'CP-2026-026') !== false);

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/request_detail.php?id=305');
$d = ''; check('request 305 opens for partner contact', $code === 200 && strpos($eff, 'request_detail.php?id=305') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('request 305 number rendered', strpos($body, '#305') !== false);

[$code, , $body, $type] = fetch($ch, $BASE . '/pages/download_document.php?doc=1029&preview=1');
check('document 1029 preview streams PDF', $code === 200 && stripos($type, 'application/pdf') === 0 && strpos($body, '%PDF') === 0, "HTTP {$code} {$type}");

echo "\n[external partner02 — different counterparty]\n";
[$ch, $jarExt2] = open_jar();
check('login', login($ch, $BASE, 'partner02@demo.partner.example'));

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/proposal_detail.php?id=286');
check('proposal 286 denied to other partner', denied($eff, $body), "HTTP {$code} {$eff}");

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/request_detail.php?id=305');
check('request 305 denied to other partner', denied($eff, $body), "HTTP {$code} {$eff}");

[$code, $eff, $body] = fetch($ch, $BASE . '/pages/request_detail.php?id=306');
$d = ''; check('request 306 (own contract) opens for partner', $code === 200 && strpos($eff, 'request_detail.php?id=306') !== false && no_php_error($body, $d), "HTTP {$code} {$eff} {$d}");
check('request 306 number rendered', strpos($body, '#306') !== false);

foreach ([$jarAdmin, $jarStaff, $jarStaff2, $jarExt, $jarExt2] as $jar) { @unlink($jar); }

// ---------------------------------------------------------------
echo "\nResult: {$pass} passed, {$fail} failed.\n";
if ($fail > 0) {
    echo "Failures:\n";
    foreach ($failures as $f) { echo "  - {$f}\n"; }
    exit(1);
}
exit(0);
