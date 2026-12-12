<?php
/**
 * End-to-end workflow integration tests (Phases 4A–4E).
 *
 * Drives the RUNNING application over HTTP exactly like a browser session
 * (login form, CSRF tokens, real controllers) and verifies the database state
 * directly. Creates only throw-away records with a unique "ZZAUDIT" marker and
 * deletes them afterwards; login AuditLog rows are retained and reported.
 *
 * Run:  php tests/dual_approval_workflow_test.php
 * Env:  TEST_BASE_URL (default http://localhost/GROUP1_INS328201%20/vinamilk)
 */

require_once dirname(__DIR__) . '/includes/config.php';
require_once dirname(__DIR__) . '/includes/db.php';
require_once dirname(__DIR__) . '/includes/helpers.php';
require_once dirname(__DIR__) . '/app/Services/SignatureService.php';

// Start the CLI session before any output so i18n helpers (used while
// generating contract content) do not emit "headers already sent" warnings.
if (session_status() === PHP_SESSION_NONE) { @session_start(); }

$BASE = rtrim(getenv('TEST_BASE_URL') ?: 'http://localhost/GROUP1_INS328201%20/vinamilk', '/');
$db   = get_db();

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

// ---------------------------------------------------------------
// HTTP helpers
// ---------------------------------------------------------------
function open_jar(): array {
    $jar = tempnam(sys_get_temp_dir(), 'vnm_wf_');
    $ch  = curl_init();
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS      => 8,
        CURLOPT_COOKIEJAR      => $jar,
        CURLOPT_COOKIEFILE     => $jar,
        CURLOPT_TIMEOUT        => 60,
        CURLOPT_HEADER         => false,
    ]);
    return [$ch, $jar];
}
function http($ch, string $url, ?array $post = null): array {
    curl_setopt($ch, CURLOPT_URL, $url);
    if ($post === null) {
        curl_setopt($ch, CURLOPT_HTTPGET, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, null);
    } else {
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($post));
    }
    $body = (string)curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $eff  = (string)curl_getinfo($ch, CURLINFO_EFFECTIVE_URL);
    return [$code, $eff, $body];
}
function http_raw($ch, string $url): array {
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_HTTPGET, true);
    $body = (string)curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $type = (string)curl_getinfo($ch, CURLINFO_CONTENT_TYPE);
    return [$code, $type, $body];
}
function csrf($ch, string $url): string {
    [, , $html] = http($ch, $url);
    if (preg_match('/name="csrf_token" value="([^"]+)"/', $html, $m)) {
        return $m[1];
    }
    return '';
}
function no_php_error(string $body, string &$detail): bool {
    foreach (['Fatal error', 'Parse error', 'Uncaught Error', 'Uncaught Exception',
              'SQLSTATE', 'Stack trace:', 'Call to a member function', 'Undefined variable'] as $needle) {
        if (strpos($body, $needle) !== false) { $detail = "body contains '{$needle}'"; return false; }
    }
    return true;
}
function login($ch, string $base, string $email): bool {
    $token = csrf($ch, $base . '/login.php');
    [$code, $eff, $body] = http($ch, $base . '/login.php', [
        'csrf_token' => $token, 'email' => $email, 'password' => 'password',
    ]);
    return $code === 200 && strpos($eff, '/login.php') === false && strpos($body, '/logout') !== false;
}

// ---------------------------------------------------------------
// Fixtures (real demo accounts / data)
// ---------------------------------------------------------------
$ACCOUNT = [
    'admin'   => ['email' => 'dm.adm01@demo.vinamilk.example', 'id' => 151],
    'staff'   => ['email' => 'dm.con01@demo.vinamilk.example', 'id' => 157, 'staff' => 'DM-CON-01'],
    'partner' => ['email' => 'partner02@demo.partner.example',  'id' => 166],
    'legal'   => ['email' => 'dm.leg01@demo.vinamilk.example', 'id' => 153, 'staff' => 'DM-LEG-01'],
];
$CP    = 219;      // counterparty with active partner contact 166
$TYPE  = 1;        // HĐ Nhà cung cấp
$DEPT  = 2;        // Procurement
$OWNER = 'DM-CON-01';

$baseline = [];
foreach ($ACCOUNT as $k => $a) {
    $baseline[$k] = dbrow("SELECT LastLoginAt, PreferredLanguage FROM Account WHERE AccountID=?", [$a['id']]);
}

$marker     = 'ZZAUDIT-' . date('YmdHis') . '-' . strtoupper(bin2hex(random_bytes(2)));
$titleA     = "{$marker} A dual approval";
$titleB     = "{$marker} B rejection";
$titleC     = "{$marker} C revision";
$titleC2    = "{$marker} C revision (v2)";
$titleD     = "{$marker} D legal workflow";

$proposalIds = [];
$contractIds = [];
$requestIds  = [];
$proposalCodes = [];
$contractCodes = [];

function make_contract(string $title, string $owner = 'DM-CON-01', int $cp = 219): array {
    global $TYPE, $DEPT, $db, $contractIds, $contractCodes;
    $code = 'ZZT-' . date('His') . '-' . strtoupper(bin2hex(random_bytes(2)));
    $db->prepare(
        "INSERT INTO Contract
            (ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID,
             OwnerStaffID, Summary, ContractValue, Currency, StartDate, EndDate,
             AutoRenewalAlert, Status)
         VALUES (?,?,?,?,?,?,?,?,?,?,?,0,'Draft')"
    )->execute([
        $code, $title, $TYPE, $DEPT, $cp, $owner,
        'Integration fixture for the audit workflow test.', 150000000, 'VND',
        date('Y-m-d', strtotime('+7 days')), date('Y-m-d', strtotime('+1 year')),
    ]);
    $cid = (int)$db->lastInsertId();
    $contractIds[] = $cid; $contractCodes[] = $code;
    return ['id' => $cid, 'code' => $code];
}

function create_proposal($ch, array $fields): array {
    global $BASE;
    $token = csrf($ch, $BASE . '/pages/requests.php?tab=proposals');
    return http($ch, $BASE . '/pages/requests.php?tab=proposals', array_merge([
        'csrf_token' => $token,
        'post_action' => 'create_proposal',
        'ContractTypeID' => 1, 'DepartmentID' => 2, 'CounterpartyID' => 219,
        'EstimatedValue' => '250000000', 'Currency' => 'VND',
        'ProposedStartDate' => date('Y-m-d', strtotime('+10 days')),
        'ProposedEndDate'   => date('Y-m-d', strtotime('+1 year')),
    ], $fields));
}
function decide($ch, int $pid, int $version, string $decision, string $note = ''): array {
    global $BASE;
    $token = csrf($ch, $BASE . '/pages/proposal_detail.php?id=' . $pid);
    return http($ch, $BASE . '/pages/proposal_detail.php?id=' . $pid, [
        'csrf_token' => $token, 'post_action' => 'proposal_decision',
        'request_version' => $version, 'decision' => $decision, 'note' => $note,
    ]);
}
function contract_post($ch, int $cid, array $fields): array {
    global $BASE;
    $token = csrf($ch, $BASE . '/pages/contract_detail.php?id=' . $cid);
    return http($ch, $BASE . '/pages/contract_detail.php?id=' . $cid,
        array_merge(['csrf_token' => $token], $fields));
}

echo "End-to-end workflow integration tests\n";
echo "Base: {$BASE}\nMarker: {$marker}\n\n";

// Sessions
[$staffCh, $staffJar]     = open_jar();
[$adminCh, $adminJar]     = open_jar();
[$partnerCh, $partnerJar] = open_jar();
[$legalCh, $legalJar]     = open_jar();
check('login staff 157',   login($staffCh, $BASE, $ACCOUNT['staff']['email']));
check('login admin 151',   login($adminCh, $BASE, $ACCOUNT['admin']['email']));
check('login partner 166', login($partnerCh, $BASE, $ACCOUNT['partner']['email']));
check('login legal 153',   login($legalCh, $BASE, $ACCOUNT['legal']['email']));

try {
    // ===========================================================
    // Workflow A — create → independent approvals → official contract once → sign
    // ===========================================================
    echo "\n[A] Staff create → Admin + Partner approve → exactly one official contract\n";

    [$code, $eff, $body] = create_proposal($staffCh, [
        'ProposalTitle' => $titleA, 'Summary' => 'Framework supply agreement for audit test A.',
    ]);
    $d = ''; check('create proposal redirects without PHP errors', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");

    $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalTitle=?", [$titleA]);
    check('proposal row created', $p !== null);
    if ($p) {
        $proposalIds[] = (int)$p['ProposalID'];
        $proposalCodes[] = (string)$p['ProposalCode'];
        $pidA = (int)$p['ProposalID'];
        check('A: initial status PendingReview', $p['Status'] === 'PendingReview', $p['Status']);
        check('A: both decisions Pending', $p['AdminDecision'] === 'Pending' && $p['PartnerDecision'] === 'Pending');
        check('A: version = 1', (int)$p['RequestVersion'] === 1);
        check('A: Submitted event recorded',
            (int)dbv("SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='Submitted'", [$pidA]) === 1);
        check('A: admin notified', (int)dbv(
            "SELECT COUNT(*) FROM Notification WHERE AccountID=151 AND Title LIKE ?", ['%' . $p['ProposalCode'] . '%']) >= 1);
        check('A: partner notified', (int)dbv(
            "SELECT COUNT(*) FROM Notification WHERE AccountID=166 AND Title LIKE ?", ['%' . $p['ProposalCode'] . '%']) >= 1);

        // Admin approves first: request must stay open, no contract yet.
        [$code, $eff, $body] = decide($adminCh, $pidA, 1, 'Approved');
        $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalID=?", [$pidA]);
        check('A: admin approval HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        check('A: AdminDecision=Approved', $p['AdminDecision'] === 'Approved', $p['AdminDecision']);
        check('A: still PendingReview after admin-only approval', $p['Status'] === 'PendingReview', $p['Status']);
        check('A: no contract yet', empty($p['ContractID']));
        check('A: AdminApproved event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='AdminApproved'", [$pidA]) === 1);
        check('A: partner still has an open decision',
            $p['PartnerDecision'] === 'Pending');
        check('A: partner notified that admin approved', (int)dbv(
            "SELECT COUNT(*) FROM Notification WHERE AccountID=166 AND Title LIKE ?",
            ['Request approved by Admin%']) >= 1);

        // Partner approves: official contract must be created exactly once.
        [$code, $eff, $body] = decide($partnerCh, $pidA, 1, 'Approved');
        $d = ''; check('A: partner approval HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalID=?", [$pidA]);
        check('A: PartnerDecision=Approved', $p['PartnerDecision'] === 'Approved', $p['PartnerDecision']);
        check('A: status ContractCreated', $p['Status'] === 'ContractCreated', $p['Status']);
        check('A: ContractID linked', !empty($p['ContractID']));
        check('A: ContractCreatedAt set', !empty($p['ContractCreatedAt']));
        $contractIdA = (int)$p['ContractID'];
        if ($contractIdA) { $contractIds[] = $contractIdA; }
        $contract = dbrow("SELECT * FROM Contract WHERE ContractID=?", [$contractIdA]);
        $contractCodes[] = (string)($contract['ContractCode'] ?? '');
        check('A: official contract exists and is Approved',
            $contract !== null && $contract['Status'] === 'Approved', (string)($contract['Status'] ?? 'missing'));
        check('A: contract mirrors request data',
            $contract && $contract['ContractTitle'] === $titleA
            && (int)$contract['ContractTypeID'] === 1 && (int)$contract['DepartmentID'] === 2
            && (int)$contract['CounterpartyID'] === $CP && $contract['OwnerStaffID'] === $OWNER,
            json_encode($contract ? array_intersect_key($contract, array_flip(['ContractTitle','ContractTypeID','DepartmentID','CounterpartyID','OwnerStaffID'])) : null));
        check('A: exactly one OfficialContractCreated event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='OfficialContractCreated'", [$pidA]) === 1);
        check('A: PartnerApproved event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='PartnerApproved'", [$pidA]) === 1);
        check('A: OfficialContractFinalized event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='OfficialContractFinalized'", [$pidA]) === 1);
        check('A: SignatureInitiated event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='SignatureInitiated'", [$pidA]) === 1);

        $content = dbrow("SELECT * FROM ContractContent WHERE ContractID=? ORDER BY ContentID DESC LIMIT 1", [$contractIdA]);
        check('A: contract content finalized', $content && $content['Status'] === 'Finalized', (string)($content['Status'] ?? 'missing'));
        $doc = dbrow("SELECT * FROM Document WHERE ContractID=? AND DocumentType='MainContract'", [$contractIdA]);
        check('A: MainContract document stored', $doc !== null);
        $ver = $doc ? dbrow("SELECT * FROM ContractVersion WHERE DocumentID=? AND IsCurrent=1", [(int)$doc['DocumentID']]) : null;
        check('A: current document version exists', $ver !== null);
        if ($ver) {
            $f = BASE_PATH . '/' . ltrim((string)$ver['FilePath'], '/');
            check('A: finalized PDF file exists on disk', is_file($f), $f);
        }
        $sig = dbrow("SELECT * FROM ContractSignature WHERE ContractID=? ORDER BY SignatureID DESC LIMIT 1", [$contractIdA]);
        check('A: signing round opened (PendingAuthorization)',
            $sig && $sig['WorkflowStatus'] === 'PendingAuthorization', (string)($sig['WorkflowStatus'] ?? 'missing'));
        check('A: contract not signed yet', $contract['Status'] !== 'Signed');

        // Exactly-once: explicit re-run of the creation endpoint must not duplicate.
        $before = (int)dbv("SELECT COUNT(*) FROM Contract WHERE ContractCode=?", [$contract['ContractCode']]);
        [$code, $eff, $body] = http($adminCh, $BASE . '/pages/requests.php?tab=proposals', [
            'csrf_token' => csrf($adminCh, $BASE . '/pages/requests.php?tab=proposals'),
            'post_action' => 'create_official_contract', 'proposal_id' => $pidA,
        ]);
        check('A: duplicate creation returns 200 without PHP errors', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        check('A: duplicate creation produced no second contract',
            (int)dbv("SELECT COUNT(*) FROM Contract WHERE ContractCode=?", [$contract['ContractCode']]) === $before
            && (int)dbv("SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='OfficialContractCreated'", [$pidA]) === 1);
        // Repeated partner approval after completion must be rejected.
        [$code, $eff, $body] = decide($partnerCh, $pidA, 1, 'Approved');
        check('A: repeat partner approval cannot change state',
            dbv("SELECT ContractID FROM ContractProposal WHERE ProposalID=?", [$pidA]) == $contractIdA);
        check('A: no second OfficialContractCreated event after repeat',
            (int)dbv("SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='OfficialContractCreated'", [$pidA]) === 1);

        // E2E signature through the UI: external authorizes, admin authorizes → signed.
        $token = csrf($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA);
        [$code, $eff, $body] = http($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA, [
            'csrf_token' => $token, 'post_action' => 'signature_authorize',
            'consent' => '1', 'note' => 'Partner authorization (audit E2E).',
        ]);
        $d = ''; check('E: partner authorize HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $sig = dbrow("SELECT * FROM ContractSignature WHERE SignatureID=?", [(int)$sig['SignatureID']]);
        check('E: partner authorization recorded', $sig['ExternalStatus'] === 'Authorized', (string)$sig['ExternalStatus']);
        check('E: not signed on one authorization', $sig['WorkflowStatus'] !== 'Signed' && $contract['ContractCode'] !== '');

        $token = csrf($adminCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA);
        [$code, $eff, $body] = http($adminCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA, [
            'csrf_token' => $token, 'post_action' => 'signature_authorize',
            'consent' => '1', 'note' => 'Admin authorization (audit E2E).',
        ]);
        $d = ''; check('E: admin authorize HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $sig = dbrow("SELECT * FROM ContractSignature WHERE SignatureID=?", [(int)$sig['SignatureID']]);
        check('E: workflow Signed after both authorizations', $sig['WorkflowStatus'] === 'Signed', (string)$sig['WorkflowStatus']);
        check('E: contract status Signed',
            dbv("SELECT Status FROM Contract WHERE ContractID=?", [$contractIdA]) === 'Signed');
        check('E: signed PDF stored', !empty($sig['SignedFilePath']) && is_file(BASE_PATH . '/' . ltrim((string)$sig['SignedFilePath'], '/')));
        check('E: SignedAt set', !empty($sig['SignedAt']));
        $verify = SignatureService::verify($sig);
        check('E: content hash verifies', !empty($verify['content_match']));
        check('E: signed file hash verifies', !empty($verify['file_hash_match']));
        check('E: audit chain verifies', !empty($verify['chain_ok']));
        [$code, $type, $raw] = http_raw($partnerCh, $BASE . '/pages/signature_document.php?sig=' . (int)$sig['SignatureID'] . '&inline=1');
        check('E: signed PDF downloads to the partner', $code === 200 && str_starts_with($raw, '%PDF'), "HTTP {$code} {$type}");
        // Duplicate signing attempt must not create another signed record.
        $token = csrf($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA);
        http($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $contractIdA, [
            'csrf_token' => $token, 'post_action' => 'signature_authorize', 'consent' => '1',
        ]);
        check('E: duplicate authorization creates no extra signed round',
            (int)dbv("SELECT COUNT(*) FROM ContractSignature WHERE ContractID=? AND WorkflowStatus='Signed'", [$contractIdA]) === 1);
        check('E: contract remains Signed', dbv("SELECT Status FROM Contract WHERE ContractID=?", [$contractIdA]) === 'Signed');
    }

    // ===========================================================
    // Workflow B — rejection with reason
    // ===========================================================
    echo "\n[B] Admin rejects with a reason\n";
    [$code, $eff, $body] = create_proposal($staffCh, [
        'ProposalTitle' => $titleB, 'Summary' => 'Audit test B rejection scenario.',
    ]);
    $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalTitle=?", [$titleB]);
    check('B: proposal created', $p !== null);
    if ($p) {
        $pidB = (int)$p['ProposalID'];
        $proposalIds[] = $pidB; $proposalCodes[] = (string)$p['ProposalCode'];
        $reason = 'Price schedule is unacceptable; please renegotiate clause 4.';
        [$code, $eff, $body] = decide($adminCh, $pidB, 1, 'Rejected', $reason);
        $d = ''; check('B: rejection HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalID=?", [$pidB]);
        check('B: status RevisionRequired', $p['Status'] === 'RevisionRequired', $p['Status']);
        check('B: AdminDecision=Rejected', $p['AdminDecision'] === 'Rejected', $p['AdminDecision']);
        check('B: RevisionRequestedBy=admin', strtolower((string)$p['RevisionRequestedBy']) === 'admin', (string)$p['RevisionRequestedBy']);
        check('B: reason preserved', $p['RevisionNote'] === $reason, (string)$p['RevisionNote']);
        check('B: partner decision untouched', $p['PartnerDecision'] === 'Pending');
        check('B: AdminRejected event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='AdminRejected'", [$pidB]) === 1);
        check('B: proposer notified with the reason', (int)dbv(
            "SELECT COUNT(*) FROM Notification WHERE AccountID=157 AND Title LIKE ? AND Message LIKE ?",
            ['%' . $p['ProposalCode'] . '%', '%' . $reason . '%']) >= 1);
        check('B: no contract created', empty($p['ContractID']) && (int)dbv(
            "SELECT COUNT(*) FROM Contract WHERE ContractTitle=?", [$titleB]) === 0);
        check('B: partner notified of the return', (int)dbv(
            "SELECT COUNT(*) FROM Notification WHERE AccountID=166 AND Title LIKE ?", ['%' . $p['ProposalCode'] . '%']) >= 1);
    }

    // ===========================================================
    // Workflow C — modification → feedback → revise/resubmit → new version
    // ===========================================================
    echo "\n[C] Admin requests modification → staff resubmits as v2\n";
    create_proposal($staffCh, [
        'ProposalTitle' => $titleC, 'Summary' => 'Audit test C original summary.',
    ]);
    $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalTitle=?", [$titleC]);
    check('C: proposal created', $p !== null);
    if ($p) {
        $pidC = (int)$p['ProposalID'];
        $proposalIds[] = $pidC; $proposalCodes[] = (string)$p['ProposalCode'];
        $feedback = 'Please clarify the delivery schedule and add a service-level clause.';
        [$code, $eff, $body] = decide($adminCh, $pidC, 1, 'RevisionRequired', $feedback);
        $d = ''; check('C: revision request HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalID=?", [$pidC]);
        check('C: status RevisionRequired', $p['Status'] === 'RevisionRequired', $p['Status']);
        check('C: feedback stored', $p['RevisionNote'] === $feedback);
        check('C: AdminRevisionRequested event', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='AdminRevisionRequested'", [$pidC]) === 1);
        $notifBefore = (int)dbv("SELECT COUNT(*) FROM Notification WHERE AccountID=166 AND Title LIKE ?", ['%' . $p['ProposalCode'] . '%']);

        // Staff resubmits with changed title/summary as version 2.
        $token = csrf($staffCh, $BASE . '/pages/requests.php?tab=proposals&edit=' . $pidC);
        [$code, $eff, $body] = http($staffCh, $BASE . '/pages/requests.php?tab=proposals', [
            'csrf_token' => $token, 'post_action' => 'resubmit_proposal',
            'proposal_id' => $pidC, 'request_version' => 1,
            'ProposalTitle' => $titleC2, 'ContractTypeID' => $TYPE, 'DepartmentID' => $DEPT,
            'CounterpartyID' => $CP, 'Summary' => 'Revised summary with delivery schedule and SLA.',
            'EstimatedValue' => '275000000', 'Currency' => 'VND',
            'ProposedStartDate' => date('Y-m-d', strtotime('+10 days')),
            'ProposedEndDate'   => date('Y-m-d', strtotime('+1 year')),
        ]);
        $d = ''; check('C: resubmit HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $p = dbrow("SELECT * FROM ContractProposal WHERE ProposalID=?", [$pidC]);
        check('C: RequestVersion=2', (int)$p['RequestVersion'] === 2, (string)$p['RequestVersion']);
        check('C: status back to PendingReview', $p['Status'] === 'PendingReview', $p['Status']);
        check('C: both decisions reset', $p['AdminDecision'] === 'Pending' && $p['PartnerDecision'] === 'Pending');
        check('C: revision note cleared', $p['RevisionNote'] === null);
        check('C: revised title saved', $p['ProposalTitle'] === $titleC2);
        check('C: original revision event preserved', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='AdminRevisionRequested'", [$pidC]) === 1);
        check('C: Resubmitted event for v2', (int)dbv(
            "SELECT COUNT(*) FROM ContractProposalEvent WHERE ProposalID=? AND EventType='Resubmitted' AND RequestVersion=2", [$pidC]) === 1);
        check('C: admins and partner notified of resubmission',
            (int)dbv("SELECT COUNT(*) FROM Notification WHERE AccountID=166 AND Title LIKE ? AND Title LIKE ?",
                ['Request resubmitted for review%', '%' . $p['ProposalCode'] . '%']) >= 1
            && (int)dbv("SELECT COUNT(*) FROM Notification WHERE AccountID=151 AND Title LIKE ? AND Title LIKE ?",
                ['Request resubmitted for review%', '%' . $p['ProposalCode'] . '%']) >= 1);
        check('C: no contract created', empty($p['ContractID']));
    }

    // ===========================================================
    // Workflow D — Draft → staff submit → legal review → admin approval → official
    // ===========================================================
    echo "\n[D] Contract legal review + Admin approval ordering\n";
    $fixD = make_contract($titleD);
    $cidD = $fixD['id'];
    [$code, $eff, $body] = contract_post($staffCh, $cidD, ['post_action' => 'submit_for_review']);
    $d = ''; check('D: submit for review HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
    $c = dbrow("SELECT * FROM Contract WHERE ContractID=?", [$cidD]);
    check('D: contract status PendingReview', $c['Status'] === 'PendingReview', (string)$c['Status']);
    $req = dbrow("SELECT * FROM ContractRequest WHERE ContractID=? AND RequestType='InternalApproval' ORDER BY RequestID DESC LIMIT 1", [$cidD]);
    check('D: InternalApproval request opened', $req !== null && $req['Status'] === 'InProgress');
    if ($req) { $requestIds[] = (int)$req['RequestID']; }
    $review = dbrow("SELECT * FROM Review WHERE ContractID=? ORDER BY ReviewID DESC LIMIT 1", [$cidD]);
    check('D: legal review assigned Pending', $review !== null && $review['ReviewStatus'] === 'Pending');
    check('D: reviewer is Legal staff 153', $review && (int)$review['ReviewerAccountID'] === 153,
        (string)($review['ReviewerAccountID'] ?? 'missing'));
    check('D: reviewer notified', $review && (int)dbv(
        "SELECT COUNT(*) FROM Notification WHERE AccountID=153 AND ContractID=?", [$cidD]) >= 1);

    if ($review && $req) {
        [$code, $eff, $body] = http($legalCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID'], [
            'csrf_token' => csrf($legalCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID']),
            'post_action' => 'complete_legal_review',
            'review_id' => (int)$review['ReviewID'], 'review_status' => 'Approved', 'comments' => 'Legal terms acceptable.',
        ]);
        $d = ''; check('D: legal approval HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $c = dbrow("SELECT * FROM Contract WHERE ContractID=?", [$cidD]);
        check('D: legal approval alone does not finalize the contract',
            $c['Status'] === 'PendingApproval', (string)$c['Status']);
        $approval = dbrow("SELECT * FROM Approval WHERE ContractID=? AND ApprovalStatus='Pending' ORDER BY ApprovalID DESC LIMIT 1", [$cidD]);
        check('D: pending Admin approval created', $approval !== null);
        check('D: legal review recorded Approved',
            dbv("SELECT ReviewStatus FROM Review WHERE ReviewID=?", [(int)$review['ReviewID']]) === 'Approved');

        if ($approval) {
            [$code, $eff, $body] = http($adminCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID'], [
                'csrf_token' => csrf($adminCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID']),
                'post_action' => 'decide_approval',
                'approval_id' => (int)$approval['ApprovalID'],
                'approval_action' => 'Approved', 'comments' => 'Approved by Admin.',
            ]);
            $d = ''; check('D: admin approval HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
            $c = dbrow("SELECT * FROM Contract WHERE ContractID=?", [$cidD]);
            check('D: contract Approved after both conditions', $c['Status'] === 'Approved', (string)$c['Status']);
            check('D: approval recorded Approved',
                dbv("SELECT ApprovalStatus FROM Approval WHERE ApprovalID=?", [(int)$approval['ApprovalID']]) === 'Approved');
            check('D: approval timestamp set',
                !empty(dbv("SELECT ApprovedAt FROM Approval WHERE ApprovalID=?", [(int)$approval['ApprovalID']])));
            check('D: request Completed',
                dbv("SELECT Status FROM ContractRequest WHERE RequestID=?", [(int)$req['RequestID']]) === 'Completed');
            check('D: status history includes PendingReview → PendingApproval → Approved',
                (int)dbv("SELECT COUNT(*) FROM StatusHistory WHERE ContractID=? AND NewStatus='PendingReview'", [$cidD]) === 1
                && (int)dbv("SELECT COUNT(*) FROM StatusHistory WHERE ContractID=? AND NewStatus='PendingApproval'", [$cidD]) === 1
                && (int)dbv("SELECT COUNT(*) FROM StatusHistory WHERE ContractID=? AND NewStatus='Approved'", [$cidD]) === 1);
            check('D: conversion audit written exactly once', (int)dbv(
                "SELECT COUNT(*) FROM AuditLog WHERE EntityName='Contract' AND EntityID=? AND Action='CONVERT_OFFICIAL_CONTRACT'",
                [$cidD]) === 1);
            check('D: owner notified of conversion', (int)dbv(
                "SELECT COUNT(*) FROM Notification WHERE AccountID=157 AND ContractID=?", [$cidD]) >= 1);
            // Duplicate admin approval is refused and has no further effect.
            $token = csrf($adminCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID']);
            http($adminCh, $BASE . '/pages/request_detail.php?id=' . $req['RequestID'], [
                'csrf_token' => $token, 'post_action' => 'decide_approval',
                'approval_id' => (int)$approval['ApprovalID'], 'approval_action' => 'Approved',
            ]);
            check('D: duplicate approval cannot re-finalize',
                dbv("SELECT Status FROM Contract WHERE ContractID=?", [$cidD]) === 'Approved'
                && (int)dbv("SELECT COUNT(*) FROM AuditLog WHERE EntityName='Contract' AND EntityID=? AND Action='CONVERT_OFFICIAL_CONTRACT'", [$cidD]) === 1);
        }
    }

    // ===========================================================
    // Workflow E (negative) — external requests modification; nothing is signed
    // ===========================================================
    echo "\n[E2] External requests modification → not signed, contract returned\n";
    $fixE = make_contract("{$marker} E rejection fixture");
    $cidE = $fixE['id'];
    $adminUser = ['account_id' => 151, 'role' => 'admin', 'role_name' => 'Manager/Admin', 'name' => 'Admin'];
    ContractContentService::generate($cidE, $adminUser);
    ContractContentService::finalize($cidE, $adminUser);
    // Contract must be approved to start a signing round.
    db_query("UPDATE Contract SET Status='Approved' WHERE ContractID=?", [$cidE]);
    [$code, $eff, $body] = contract_post($adminCh, $cidE, ['post_action' => 'initiate_signature']);
    $d = ''; check('E2: initiate signature HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
    $sigE = dbrow("SELECT * FROM ContractSignature WHERE ContractID=? ORDER BY SignatureID DESC LIMIT 1", [$cidE]);
    check('E2: signature round pending external', $sigE && $sigE['WorkflowStatus'] === 'PendingExternal',
        (string)($sigE['WorkflowStatus'] ?? 'missing'));
    if ($sigE) {
        [$code, $eff, $body] = http($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $cidE, [
            'csrf_token' => csrf($partnerCh, $BASE . '/pages/contract_detail.php?id=' . $cidE),
            'post_action' => 'signature_reject', 'signature_id' => (int)$sigE['SignatureID'],
            'decision' => 'ModificationRequested', 'note' => 'Please revise the delivery clause.',
        ]);
        $d = ''; check('E2: rejection HTTP 200 no PHP error', $code === 200 && no_php_error($body, $d), "HTTP {$code} {$d}");
        $sigE = dbrow("SELECT * FROM ContractSignature WHERE SignatureID=?", [(int)$sigE['SignatureID']]);
        check('E2: workflow ModificationRequested', $sigE['WorkflowStatus'] === 'ModificationRequested',
            (string)$sigE['WorkflowStatus']);
        check('E2: contract returned for revision',
            dbv("SELECT Status FROM Contract WHERE ContractID=?", [$cidE]) === 'RevisionRequested');
        check('E2: no signed file produced', empty($sigE['SignedFilePath']) && empty($sigE['SignedAt']));
    }

} finally {
    // ===========================================================
    // Cleanup — only rows/files created by this test run
    // ===========================================================
    echo "\nCleaning up test data…\n";
    $in = function (array $xs): string {
        return implode(',', array_map('intval', $xs)) ?: '0';
    };
    try {
        if ($contractIds) {
            $cids = $in($contractIds);
            // Collect generated files before deleting rows.
            $files = [];
            foreach (db_query(
                "SELECT v.FilePath FROM ContractVersion v
                 JOIN Document d ON d.DocumentID = v.DocumentID
                 WHERE d.ContractID IN ({$cids})")->fetchAll() as $r) {
                if (!empty($r['FilePath'])) { $files[] = BASE_PATH . '/' . ltrim((string)$r['FilePath'], '/'); }
            }
            foreach (db_query("SELECT SignedFilePath FROM ContractSignature WHERE ContractID IN ({$cids})")->fetchAll() as $r) {
                if (!empty($r['SignedFilePath'])) { $files[] = BASE_PATH . '/' . ltrim((string)$r['SignedFilePath'], '/'); }
            }

            $db->exec("DELETE FROM Notification WHERE ContractID IN ({$cids})");
            foreach ($requestIds as $rid) {
                $db->exec("DELETE FROM Notification WHERE RequestID = " . (int)$rid);
            }
            $db->exec("DELETE FROM ContractSignatureEvent WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractSignatureAuthorization WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractSignature WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractContent WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM StatusHistory WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM Review WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM Approval WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractRequest WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractVersion WHERE DocumentID IN (SELECT DocumentID FROM Document WHERE ContractID IN ({$cids}))");
            $db->exec("DELETE FROM Document WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM ContractProposal WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM Contract WHERE ContractID IN ({$cids})");
            $db->exec("DELETE FROM AuditLog WHERE EntityName='Contract' AND EntityID IN ({$cids})");
            foreach ($files as $f) {
                if (is_file($f)) { @unlink($f); }
            }
            echo "Removed " . count($contractIds) . " test contract(s) and their documents.\n";
        }
        if ($proposalIds) {
            $pids = $in($proposalIds);
            $db->exec("DELETE FROM ContractProposalEvent WHERE ProposalID IN ({$pids})");
            // Proposal notifications for decisions have no ContractID/RequestID.
            foreach ($proposalCodes as $code) {
                $st = $db->prepare("DELETE FROM Notification WHERE ContractID IS NULL AND (Title LIKE ? OR Message LIKE ?)");
                $st->execute(['%' . $code . '%', '%' . $code . '%']);
            }
            $db->exec("DELETE FROM ContractProposal WHERE ProposalID IN ({$pids})");
            $db->exec("DELETE FROM AuditLog WHERE EntityName='ContractProposal' AND EntityID IN ({$pids})");
            echo "Removed " . count($proposalIds) . " test request(s).\n";
        }
        // Any orphan notification matching the unique marker.
        $st = $db->prepare("DELETE FROM Notification WHERE Title LIKE ? OR Message LIKE ?");
        $st->execute(['%' . $marker . '%', '%' . $marker . '%']);
    } catch (Throwable $e) {
        echo "Cleanup warning: " . $e->getMessage() . "\n";
    }

    // Restore login side effects on the demo accounts.
    try {
        foreach ($baseline as $k => $row) {
            if (!$row) { continue; }
            $db->prepare("UPDATE Account SET LastLoginAt=?, PreferredLanguage=? WHERE AccountID=?")
               ->execute([$row['LastLoginAt'], $row['PreferredLanguage'], $ACCOUNT[$k]['id']]);
        }
        echo "Restored LastLoginAt/PreferredLanguage for the 4 demo accounts.\n";
    } catch (Throwable $e) {
        echo "Restore warning: " . $e->getMessage() . "\n";
    }

    foreach ([$staffJar, $adminJar, $partnerJar, $legalJar] as $jar) { @unlink($jar); }
}

echo "\n=== Summary ===\n";
echo "Passed: {$pass}   Failed: {$fail}\n";
if ($fail) {
    echo "Failures:\n";
    foreach ($failures as $f) { echo "  - {$f}\n"; }
}
echo "\nNote: login AuditLog rows for the four demo accounts are retained (not deleted).\n";
exit($fail === 0 ? 0 : 1);
