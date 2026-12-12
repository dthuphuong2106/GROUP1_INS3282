<?php
/**
 * Document handling integration tests (Phase 5).
 *
 * Drives the running app over HTTP (multipart uploads + downloads) and checks
 * the database/disk. Uses a throw-away contract and unique test files, then
 * deletes everything it created. Login AuditLog rows are retained.
 *
 * Run:  php tests/document_handling_test.php
 * Env:  TEST_BASE_URL (default http://localhost/GROUP1_INS328201%20/vinamilk)
 */

require_once dirname(__DIR__) . '/includes/config.php';
require_once dirname(__DIR__) . '/includes/db.php';
require_once dirname(__DIR__) . '/includes/helpers.php';

$BASE = rtrim(getenv('TEST_BASE_URL') ?: 'http://localhost/GROUP1_INS328201%20/vinamilk', '/');
$db   = get_db();

$pass = 0; $fail = 0; $failures = [];
function check(string $label, bool $cond, string $detail = ''): void {
    global $pass, $fail, $failures;
    if ($cond) { $pass++; echo "  PASS  {$label}\n"; }
    else { $fail++; $failures[] = $label . ($detail !== '' ? " — {$detail}" : ''); echo "  FAIL  {$label}" . ($detail !== '' ? " — {$detail}" : '') . "\n"; }
}
function dbv(string $sql, array $p = []) { $v = db_query($sql, $p)->fetchColumn(); return $v === false ? null : $v; }
function dbrow(string $sql, array $p = []): ?array { $r = db_query($sql, $p)->fetch(); return $r === false ? null : $r; }

function open_jar(): array {
    $jar = tempnam(sys_get_temp_dir(), 'vnm_doc_');
    $ch  = curl_init();
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true, CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS => 8, CURLOPT_COOKIEJAR => $jar, CURLOPT_COOKIEFILE => $jar,
        CURLOPT_TIMEOUT => 120, CURLOPT_HEADER => false,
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
        curl_setopt($ch, CURLOPT_POSTFIELDS, $post); // array → multipart
    }
    $body = (string)curl_exec($ch);
    return [(int)curl_getinfo($ch, CURLINFO_HTTP_CODE), (string)curl_getinfo($ch, CURLINFO_EFFECTIVE_URL), $body,
            (string)curl_getinfo($ch, CURLINFO_CONTENT_TYPE)];
}
function csrf($ch, string $url): string {
    [, , $html] = http($ch, $url);
    return preg_match('/name="csrf_token" value="([^"]+)"/', $html, $m) ? $m[1] : '';
}
function no_php_error(string $body, string &$d): bool {
    foreach (['Fatal error', 'Parse error', 'Uncaught Error', 'Uncaught Exception', 'SQLSTATE',
              'Stack trace:', 'Call to a member function', 'Undefined variable'] as $n) {
        if (strpos($body, $n) !== false) { $d = "body contains '{$n}'"; return false; }
    }
    return true;
}
function login($ch, string $base, string $email): bool {
    $t = csrf($ch, $base . '/login.php');
    [$code, $eff, $body] = http($ch, $base . '/login.php', [
        'csrf_token' => $t, 'email' => $email, 'password' => 'password',
    ]);
    return $code === 200 && strpos($eff, '/login.php') === false && strpos($body, '/logout') !== false;
}
function upload($ch, string $base, int $contractId, array $fields, string $filePath, string $clientName): array {
    $token = csrf($ch, $base . '/pages/upload_document.php?contract_id=' . $contractId);
    $post = array_merge([
        'csrf_token' => $token, 'MAX_FILE_SIZE' => (string)(UPLOAD_MAX_MB * 1024 * 1024),
        'ContractID' => (string)$contractId, 'DocumentType' => 'Appendix',
        'ChangeSummary' => 'Audit upload test',
    ], $fields);
    $post['document_files[0]'] = new CURLFile($filePath, '', $clientName);
    return http($ch, $base . '/pages/upload_document.php', $post);
}

$marker = 'ZZDOC-' . date('YmdHis') . '-' . strtoupper(bin2hex(random_bytes(2)));
$ACCOUNTS = [
    'staff'   => ['id' => 157, 'email' => 'dm.con01@demo.vinamilk.example'],
    'partner' => ['id' => 166, 'email' => 'partner02@demo.partner.example'],
    'other'   => ['id' => 167, 'email' => 'partner03@demo.partner.example'],
];
$baseline = [];
foreach ($ACCOUNTS as $k => $a) {
    $baseline[$k] = dbrow("SELECT LastLoginAt, PreferredLanguage FROM Account WHERE AccountID=?", [$a['id']]);
}

// Throw-away contract owned by staff 157, counterparty 219.
$code = 'ZZD-' . date('His') . '-' . strtoupper(bin2hex(random_bytes(2)));
$db->prepare(
    "INSERT INTO Contract (ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID,
        OwnerStaffID, Summary, ContractValue, Currency, StartDate, EndDate, AutoRenewalAlert, Status)
     VALUES (?,?,1,2,219,'DM-CON-01',?,1000000,'VND',?,?,0,'Draft')"
)->execute([$code, "{$marker} document fixture", 'Audit document handling fixture.',
    date('Y-m-d'), date('Y-m-d', strtotime('+1 year'))]);
$cid = (int)$db->lastInsertId();

$tmpFiles = [];
$madeDocs = [];
function tmp_file(string $name, string $bytes): string {
    global $tmpFiles;
    $p = sys_get_temp_dir() . DIRECTORY_SEPARATOR . $name;
    file_put_contents($p, $bytes);
    $tmpFiles[] = $p;
    return $p;
}
$pdfBytes = "%PDF-1.4\n1 0 obj<</Type/Catalog/Pages 2 0 R>>endobj\n2 0 obj<</Type/Pages/Kids[3 0 R]/Count 1>>endobj\n3 0 obj<</Type/Page/Parent 2 0 R/MediaBox[0 0 200 200]>>endobj\ntrailer<</Root 1 0 R>>\n%%EOF\n";
$pdfPath = tmp_file('audit_valid.pdf', $pdfBytes);
$docxSrc = BASE_PATH . '/storage/documents/VM-2026-016_MainContract_20261211_182425_565dcc71.docx';
$docxPath = tmp_file('audit_valid.docx', is_file($docxSrc) ? (string)file_get_contents($docxSrc) : 'PK');
$badTxt  = tmp_file('audit_bad.txt', 'plain text, not an accepted document type');
$fakePdf = tmp_file('audit_fake.pdf', "<?php echo 'not a pdf'; ?>");
$pdfNamedPhp = tmp_file('audit_payload.php', $pdfBytes);
$oversize = tmp_file('audit_oversize.pdf', str_repeat('A', (UPLOAD_MAX_MB + 1) * 1024 * 1024 + 1024));

echo "Document handling integration tests\nBase: {$BASE}\nMarker: {$marker}\n\n";

[$staffCh, $staffJar]     = open_jar();
[$partnerCh, $partnerJar] = open_jar();
[$otherCh, $otherJar]     = open_jar();
check('login staff 157', login($staffCh, $BASE, $ACCOUNTS['staff']['email']));
check('login partner 166', login($partnerCh, $BASE, $ACCOUNTS['partner']['email']));
check('login partner 167', login($otherCh, $BASE, $ACCOUNTS['other']['email']));

try {
    // -----------------------------------------------------------
    echo "\n[1] Valid PDF with Vietnamese name → stored, downloaded, previewed\n";
    $namePdf = "{$marker} Hợp đồng phụ lục (bản nháp) 2026";
    [$http, $eff, $body, $ctype] = upload($staffCh, $BASE, $cid, [
        'DocumentName' => $namePdf, 'IsVisibleToPartner' => '1',
    ], $pdfPath, 'Hợp đồng phụ lục (bản nháp) 2026.pdf');
    $d = ''; check('upload returns 200 without PHP errors', $http === 200 && no_php_error($body, $d), "HTTP {$http} {$d}");
    $doc = dbrow("SELECT * FROM Document WHERE ContractID=? AND DocumentName=?", [$cid, $namePdf]);
    check('document row stored with the exact Vietnamese name', $doc !== null);
    if ($doc) {
        $madeDocs[] = (int)$doc['DocumentID'];
        check('document type/visibility', $doc['DocumentType'] === 'Appendix' && (int)$doc['IsVisibleToPartner'] === 1);
        $ver = dbrow("SELECT * FROM ContractVersion WHERE DocumentID=? ORDER BY VersionNumber DESC LIMIT 1", [(int)$doc['DocumentID']]);
        check('version 1 row created', $ver !== null && (int)$ver['VersionNumber'] === 1);
        if ($ver) {
            $abs = BASE_PATH . '/' . ltrim((string)$ver['FilePath'], '/');
            check('stored file exists on disk', is_file($abs), $abs);
            check('stored file size/hash match the upload',
                is_file($abs) && filesize($abs) === (int)$ver['FileSize'] && hash_file('sha256', $abs) === $ver['FileHash']);
            check('server-generated filename is ASCII-safe',
                !preg_match('/[^\x20-\x7E]/', basename((string)$ver['FilePath'])));
            check('server-generated filename starts with the contract code',
                str_starts_with(basename((string)$ver['FilePath']), $code . '_'));

            // Missing file → clean 404 (then restore).
            rename($abs, $abs . '.bak');
            [$h2, , $b2] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID']);
            check('missing file returns 404 with a clean message', $h2 === 404 && strpos($b2, 'File not found') !== false, "HTTP {$h2}");
            rename($abs . '.bak', $abs);

            // An existing file outside storage must still be blocked.
            $db->prepare("UPDATE ContractVersion SET FilePath='includes/config.php' WHERE DocumentID=?")
               ->execute([(int)$doc['DocumentID']]);
            [$h3, , $b3] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID']);
            $db->prepare("UPDATE ContractVersion SET FilePath=? WHERE DocumentID=?")
               ->execute([$ver['FilePath'], (int)$doc['DocumentID']]);
            check('path traversal outside storage is blocked (403)',
                $h3 === 403 && stripos($b3, 'traversal') !== false, "HTTP {$h3}");
        }

        [$h, , $raw, $type] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID']);
        check('staff download is a PDF attachment',
            $h === 200 && str_starts_with($raw, '%PDF')
            && stripos($type, 'application/pdf') !== false
            && (int)dbv("SELECT COUNT(*) FROM AuditLog WHERE EntityName='Document' AND EntityID=? AND Action='DOWNLOAD'", [(int)$doc['DocumentID']]) >= 1,
            "HTTP {$h} {$type}");
        [$h, , , $type] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID'] . '&preview=1');
        check('PDF preview is served inline', $h === 200 && stripos($type, 'application/pdf') !== false);
        [$h, , $raw] = http($partnerCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID']);
        check('owning partner can download the visible document', $h === 200 && str_starts_with($raw, '%PDF'), "HTTP {$h}");
        [$h, , $raw] = http($otherCh, $BASE . '/pages/download_document.php?doc=' . (int)$doc['DocumentID']);
        check('unrelated partner is denied (403)', $h === 403, "HTTP {$h}");
    }

    // -----------------------------------------------------------
    echo "\n[2] Partner-invisible document is denied to the partner\n";
    $nameHidden = "{$marker} Internal note hidden";
    [$http] = upload($staffCh, $BASE, $cid, ['DocumentName' => $nameHidden], $pdfPath, 'internal-note.pdf');
    $hidden = dbrow("SELECT * FROM Document WHERE ContractID=? AND DocumentName=?", [$cid, $nameHidden]);
    check('hidden document stored', $hidden !== null);
    if ($hidden) {
        $madeDocs[] = (int)$hidden['DocumentID'];
        check('visibility flag = 0', (int)$hidden['IsVisibleToPartner'] === 0);
        [$h] = http($partnerCh, $BASE . '/pages/download_document.php?doc=' . (int)$hidden['DocumentID']);
        check('partner denied on invisible document', $h === 403, "HTTP {$h}");
        [$h] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$hidden['DocumentID']);
        check('staff can still download it', $h === 200, "HTTP {$h}");
    }

    // -----------------------------------------------------------
    echo "\n[3] DOCX upload → stored and served as an attachment\n";
    $nameDocx = "{$marker} Phụ lục đặc biệt (bản 2)";
    [$http, , $body] = upload($staffCh, $BASE, $cid, [
        'DocumentName' => $nameDocx, 'DocumentType' => 'Other',
    ], $docxPath, 'Phụ lục đặc biệt (bản 2).docx');
    $d = ''; check('DOCX upload 200 without PHP errors', $http === 200 && no_php_error($body, $d), "HTTP {$http} {$d}");
    $docxDoc = dbrow("SELECT * FROM Document WHERE ContractID=? AND DocumentName=?", [$cid, $nameDocx]);
    check('DOCX document stored', $docxDoc !== null);
    if ($docxDoc) {
        $madeDocs[] = (int)$docxDoc['DocumentID'];
        $v = dbrow("SELECT * FROM ContractVersion WHERE DocumentID=?", [(int)$docxDoc['DocumentID']]);
        check('DOCX version stored with the source size',
            $v && (int)$v['FileSize'] === filesize($docxPath));
        [$h, , $raw, $type] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$docxDoc['DocumentID'] . '&preview=1');
        check('DOCX is always downloaded (never rendered inline)',
            $h === 200 && stripos($type, 'wordprocessingml') !== false && strlen($raw) === filesize($docxPath), "HTTP {$h} {$type}");
    }

    // -----------------------------------------------------------
    echo "\n[4] Rejected uploads create no rows/files\n";
    $docCount = (int)dbv("SELECT COUNT(*) FROM Document WHERE ContractID=?", [$cid]);
    $verCount = (int)dbv("SELECT COUNT(*) FROM ContractVersion v JOIN Document d ON d.DocumentID=v.DocumentID WHERE d.ContractID=?", [$cid]);
    $fileCount = count(glob(BASE_PATH . '/storage/documents/' . $code . '_*') ?: []);
    upload($staffCh, $BASE, $cid, ['DocumentName' => "{$marker} bad txt"], $badTxt, 'bad.txt');
    upload($staffCh, $BASE, $cid, ['DocumentName' => "{$marker} fake pdf"], $fakePdf, 'fake.pdf');
    upload($staffCh, $BASE, $cid, ['DocumentName' => "{$marker} php payload"], $pdfNamedPhp, 'payload.php');
    upload($staffCh, $BASE, $cid, ['DocumentName' => "{$marker} oversize"], $oversize, 'oversize.pdf');
    // Missing CSRF token.
    $post = [
        'ContractID' => (string)$cid, 'DocumentType' => 'Appendix',
        'DocumentName' => "{$marker} no csrf",
        'document_files[0]' => new CURLFile($pdfPath, '', 'valid.pdf'),
    ];
    http($staffCh, $BASE . '/pages/upload_document.php', $post);
    check('no rows created by rejected uploads',
        (int)dbv("SELECT COUNT(*) FROM Document WHERE ContractID=?", [$cid]) === $docCount
        && (int)dbv("SELECT COUNT(*) FROM ContractVersion v JOIN Document d ON d.DocumentID=v.DocumentID WHERE d.ContractID=?", [$cid]) === $verCount);
    check('no orphan files for rejected uploads',
        count(glob(BASE_PATH . '/storage/documents/' . $code . '_*') ?: []) === $fileCount);

    // -----------------------------------------------------------
    echo "\n[5] External users cannot upload\n";
    [$h, $eff] = http($partnerCh, $BASE . '/pages/upload_document.php?contract_id=' . $cid);
    check('external upload page redirects away', $h === 200 && strpos($eff, 'upload_document.php') === false, "HTTP {$h} {$eff}");
    check('external upload created no document', (int)dbv("SELECT COUNT(*) FROM Document WHERE ContractID=?", [$cid]) === $docCount);

    // -----------------------------------------------------------
    echo "\n[6] Corrupt PDF is stored and streamed byte-for-byte (no server parser)\n";
    $corruptBytes = "%PDF-1.4\nthis body is intentionally not a valid PDF\n%%EOF\n";
    $corruptPath  = tmp_file('audit_corrupt.pdf', $corruptBytes);
    $nameCorrupt  = "{$marker} Corrupt PDF";
    upload($staffCh, $BASE, $cid, ['DocumentName' => $nameCorrupt], $corruptPath, 'corrupt.pdf');
    $corruptDoc = dbrow("SELECT * FROM Document WHERE ContractID=? AND DocumentName=?", [$cid, $nameCorrupt]);
    check('corrupt PDF row stored (type check is MIME/extension based)', $corruptDoc !== null);
    if ($corruptDoc) {
        $madeDocs[] = (int)$corruptDoc['DocumentID'];
        [$h, , $raw] = http($staffCh, $BASE . '/pages/download_document.php?doc=' . (int)$corruptDoc['DocumentID']);
        check('corrupt PDF still downloads without PHP errors and content is unchanged',
            $h === 200 && $raw === $corruptBytes, "HTTP {$h}");
    }

} finally {
    echo "\nCleaning up test data…\n";
    try {
        if ($madeDocs) {
            $ids = implode(',', array_map('intval', $madeDocs));
            $files = [];
            foreach (db_query("SELECT FilePath FROM ContractVersion WHERE DocumentID IN ({$ids})")->fetchAll() as $r) {
                if (!empty($r['FilePath'])) { $files[] = BASE_PATH . '/' . ltrim((string)$r['FilePath'], '/'); }
            }
            $db->exec("DELETE FROM ContractVersion WHERE DocumentID IN ({$ids})");
            $db->exec("DELETE FROM Document WHERE DocumentID IN ({$ids})");
            $db->exec("DELETE FROM AuditLog WHERE EntityName='Document' AND EntityID IN ({$ids})");
            foreach ($files as $f) { if (is_file($f)) { @unlink($f); } }
        }
        // Any file the server managed to write for this fixture (defensive).
        foreach (glob(BASE_PATH . '/storage/documents/' . $code . '_*') ?: [] as $f) { @unlink($f); }
        $db->exec("DELETE FROM AuditLog WHERE EntityName='Contract' AND EntityID=" . (int)$cid);
        $db->exec("DELETE FROM Contract WHERE ContractID=" . (int)$cid);
        foreach ($tmpFiles as $f) { @unlink($f); }
        echo "Removed " . count($madeDocs) . " test document(s), their versions, files and the fixture contract.\n";
    } catch (Throwable $e) {
        echo "Cleanup warning: " . $e->getMessage() . "\n";
    }
    try {
        foreach ($baseline as $k => $row) {
            if (!$row) { continue; }
            $db->prepare("UPDATE Account SET LastLoginAt=?, PreferredLanguage=? WHERE AccountID=?")
               ->execute([$row['LastLoginAt'], $row['PreferredLanguage'], $ACCOUNTS[$k]['id']]);
        }
        echo "Restored LastLoginAt/PreferredLanguage for the 3 demo accounts.\n";
    } catch (Throwable $e) {
        echo "Restore warning: " . $e->getMessage() . "\n";
    }
    foreach ([$staffJar, $partnerJar, $otherJar] as $j) { @unlink($j); }
}

echo "\n=== Summary ===\nPassed: {$pass}   Failed: {$fail}\n";
if ($fail) { echo "Failures:\n"; foreach ($failures as $f) { echo "  - {$f}\n"; } }
echo "\nNote: login AuditLog rows for the three demo accounts are retained.\n";
exit($fail === 0 ? 0 : 1);
