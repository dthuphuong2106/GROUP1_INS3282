<?php
/**
 * Vinamilk CLM — Enterprise Demonstration Dataset Seeder
 * =======================================================
 *
 * Populates the existing schema with a coherent, fictional demonstration
 * dataset: demo users, partners, contract proposals, official contracts,
 * documents (real PDF files), legal reviews, approvals, demo signing
 * requests/records, notifications, status history and audit logs.
 *
 * SAFETY
 *   • Never drops or truncates a table.
 *   • Never deletes or edits pre-existing rows.
 *   • Every generated row carries a deterministic demo marker
 *     ("DEMO-SEED …" / demo e-mail domain / VNM-DM-* code).
 *   • Idempotent: re-running fills only what is missing.
 *   • All writes inside transactions; files tracked in a manifest.
 *
 * USAGE (CLI only)
 *   php database/seed_demo_data.php --dry-run   show the plan, write nothing
 *   php database/seed_demo_data.php             seed (idempotent)
 *   php database/seed_demo_data.php --force     re-check/fill missing pieces
 *   php database/seed_demo_data.php --reset     remove ONLY demo data + files
 *
 * Everything created by this script is fiction and is labelled as
 * demonstration data. No real person, supplier, contract or signature.
 */

ini_set('display_errors', '1');
error_reporting(E_ALL);
ini_set('max_execution_time', '0');
ini_set('memory_limit', '1024M');

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('This seeder is a CLI command. Run: php database/seed_demo_data.php');
}

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/helpers.php';
require_once __DIR__ . '/../app/Services/UnicodePdf.php';
require_once __DIR__ . '/../app/Models/DigitalSignatureModel.php';
require_once __DIR__ . '/../app/Services/DigitalSignatureSimulationService.php';

session_start_safe();               // harmless in CLI; gives audit() a context
$_SERVER['REMOTE_ADDR'] = '127.0.0.1';

// ---------------------------------------------------------------------------
// Constants / state
// ---------------------------------------------------------------------------
const SEED_ANCHOR      = '2026-12-11';                 // deterministic "today"
const DEMO_STORAGE_REL = '/storage/demo_seed';
const DEMO_STORAGE_ABS = BASE_PATH . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'demo_seed';
const DEMO_MANIFEST    = DEMO_STORAGE_ABS . DIRECTORY_SEPARATOR . 'manifest.json';
const DEMO_EMAIL_DOMAIN_INTERNAL = '@demo.vinamilk.example';
const DEMO_EMAIL_DOMAIN_PARTNER  = '@demo.partner.example';

$GLOBALS['created_files'] = [];
$GLOBALS['context'] = [];

// ---------------------------------------------------------------------------
// Small helpers
// ---------------------------------------------------------------------------
function say(string $m): void { echo $m . PHP_EOL; }
function note(string $m): void { echo '   ' . $m . PHP_EOL; }
function fail(string $m): never { fwrite(STDERR, "ERROR: {$m}\n"); exit(1); }

function q(string $sql, array $params = []): PDOStatement { return db_query($sql, $params); }
function one(string $sql, array $params = []): mixed { return q($sql, $params)->fetchColumn(); }
function row(string $sql, array $params = []): ?array { $r = q($sql, $params)->fetch(); return $r ?: null; }
function rows(string $sql, array $params = []): array { return q($sql, $params)->fetchAll(); }

function anchor_date(): DateTimeImmutable { static $a = null; return $a ??= new DateTimeImmutable(SEED_ANCHOR); }
function day_offset(int $days): string { return anchor_date()->modify(($days >= 0 ? '+' : '') . $days . ' days')->format('Y-m-d'); }
function shift_date(string $date, int $days): string {
    return (new DateTimeImmutable($date))->modify(($days >= 0 ? '+' : '') . $days . ' days')->format('Y-m-d');
}
function ts(string $date, int $hour = 9, int $minute = 0): string {
    return $date . ' ' . sprintf('%02d:%02d:00', $hour, $minute);
}
function pick(array $arr, int $i): mixed { return $arr[$i % count($arr)]; }
function pad_key(string $prefix, int $n): string { return $prefix . str_pad((string)$n, 3, '0', STR_PAD_LEFT); }
function demo_title(string $text): string { return '[DEMO] ' . $text; }

function manifest_read(): array {
    if (!is_file(DEMO_MANIFEST)) return ['version' => 1, 'files' => []];
    $raw = file_get_contents(DEMO_MANIFEST);
    $data = json_decode((string)$raw, true);
    return is_array($data) ? $data + ['files' => []] : ['version' => 1, 'files' => []];
}

function manifest_write(array $files): void {
    if (!is_dir(DEMO_STORAGE_ABS)) {
        mkdir(DEMO_STORAGE_ABS, 0775, true);
    }
    $data = [
        'version'    => 1,
        'generated'  => date('c'),
        'anchor'     => SEED_ANCHOR,
        'files'      => array_values(array_unique($files)),
    ];
    file_put_contents(DEMO_MANIFEST, json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES));
}

function remember_file(string $abs): void {
    $GLOBALS['created_files'][] = $abs;
}

/** Existing seed rows had file paths but no files. Generate at the exact path. */
function ensure_seed_backfill_files(): array {
    $created = [];
    $rows = rows(
        "SELECT v.VersionID, v.FilePath, c.ContractCode, c.ContractTitle, c.Status,
                c.CounterpartyID, cp.CompanyName
         FROM ContractVersion v
         JOIN Document d ON d.DocumentID = v.DocumentID
         JOIN Contract c  ON c.ContractID = d.ContractID
         JOIN Counterparty cp ON cp.CounterpartyID = c.CounterpartyID
         WHERE v.FilePath IS NOT NULL AND v.FilePath <> ''
         ORDER BY v.VersionID"
    );
    foreach ($rows as $r) {
        $rel = ltrim((string)$r['FilePath'], '/');
        $abs = BASE_PATH . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $rel);
        if (is_file($abs)) continue;                     // never overwrite
        // Only backfill the repository's own demo seed paths.
        if (!str_starts_with($rel, 'storage/contracts/')) continue;
        demo_pdf_file($abs, [
            'kind'        => 'BACKFILL',
            'code'        => (string)$r['ContractCode'],
            'title'       => (string)$r['ContractTitle'],
            'counterparty'=> (string)$r['CompanyName'],
            'status'      => (string)$r['Status'],
            'version'     => 'Seed file v' . (string)$r['VersionID'],
            'note'        => 'Backfilled demonstration file for an existing sample contract record.',
        ]);
        remember_file($abs);
        $created[] = $abs;
    }
    return $created;
}

// ---------------------------------------------------------------------------
// PDF generation
// ---------------------------------------------------------------------------
function demo_pdf_file(string $absPath, array $info): void {
    $dir = dirname($absPath);
    if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
        throw new RuntimeException('Cannot create directory: ' . $dir);
    }
    $code  = $info['code'] ?? 'DEMO';
    $title = $info['title'] ?? 'Demonstration document';
    $kind  = $info['kind'] ?? 'CONTRACT';

    $blocks = [
        ['text' => 'VINAMILK — CONTRACT & DOCUMENT MANAGEMENT', 'size' => 10, 'align' => 'center', 'gap' => 0, 'gray' => 0.35],
        ['text' => 'DEMONSTRATION DATA — FICTIONAL RECORD', 'size' => 13, 'align' => 'center', 'gap' => 4],
        ['text' => 'This document is generated sample data for training and evaluation. '
                 . 'It is not a real Vinamilk record and has no legal effect.', 'size' => 9, 'align' => 'center', 'gap' => 3, 'gray' => 0.35],
        ['text' => strtoupper($kind) . ' — ' . $code, 'size' => 12, 'gap' => 14],
        ['text' => $title, 'size' => 11, 'gap' => 6, 'wrap' => true],
        ['text' => 'Counterparty: ' . ($info['counterparty'] ?? 'Fictional partner (Demo)'), 'size' => 10, 'gap' => 2],
        ['text' => 'Recorded status: ' . ($info['status'] ?? 'Demo'), 'size' => 10, 'gap' => 2],
        ['text' => 'Document reference: ' . ($info['version'] ?? 'v1'), 'size' => 10, 'gap' => 2],
        ['text' => 'Prepared: ' . ($info['date'] ?? SEED_ANCHOR), 'size' => 10, 'gap' => 10],

        ['text' => '1. PARTIES', 'size' => 10.5, 'gap' => 10],
        ['text' => 'This fictional agreement is presented by Vinamilk (demonstration environment) '
                 . 'and the counterparty named above. All names, codes, values and dates are invented.', 'size' => 9.5, 'gap' => 4, 'wrap' => true],

        ['text' => '2. SCOPE OF THE DEMONSTRATION', 'size' => 10.5, 'gap' => 10],
        ['text' => 'The document exists only to populate document lists, version histories, '
                 . 'partner visibility rules and download pages with realistic-looking records. '
                 . 'It must not be used as a template for actual commercial commitments.', 'size' => 9.5, 'gap' => 4, 'wrap' => true],

        ['text' => '3. DATA CLASSIFICATION', 'size' => 10.5, 'gap' => 10],
        ['text' => 'Classification: DEMONSTRATION. Personal information: none. '
                 . 'Supplier information: fictional. Signing credentials: none.', 'size' => 9.5, 'gap' => 4, 'wrap' => true],

        ['text' => ($info['note'] ?? 'Generated demo document.'), 'size' => 9, 'gap' => 15, 'gray' => 0.4],
        ['text' => 'DEMO — NOT LEGALLY VALID', 'size' => 9, 'align' => 'center', 'gap' => 10, 'gray' => 0.3],
    ];

    $pdf = new UnicodePdf();
    $bytes = $pdf->render($blocks, [
        'code'         => $code . ' — DEMO',
        'title'        => 'Demonstration document ' . $code,
        'author'       => 'Vinamilk CLM Demo Seeder',
        'subject'      => 'Fictional demonstration record',
        'footer_label' => 'DEMO – NOT LEGALLY VALID',
        'watermark'    => 'DEMO – NOT LEGALLY VALID',
        'watermark_gray' => 0.88,
    ]);
    if (file_put_contents($absPath, $bytes) === false) {
        throw new RuntimeException('Cannot write PDF: ' . $absPath);
    }
}

function create_demo_document_file(string $contractCode, string $docType, int $version, array $info): array {
    $folder = DEMO_STORAGE_ABS . DIRECTORY_SEPARATOR . 'contracts' . DIRECTORY_SEPARATOR . $contractCode;
    $name = $contractCode . '_' . $docType . '_v' . $version . '_DEMO.pdf';
    $abs = $folder . DIRECTORY_SEPARATOR . $name;
    if (!is_file($abs)) {
        demo_pdf_file($abs, $info + ['version' => 'v' . $version, 'kind' => strtoupper($docType)]);
        remember_file($abs);
    }
    $rel = DEMO_STORAGE_REL . '/contracts/' . $contractCode . '/' . $name;
    return ['abs' => $abs, 'rel' => $rel, 'size' => filesize($abs), 'hash' => hash_file('sha256', $abs)];
}

// ---------------------------------------------------------------------------
// Demo identities
// ---------------------------------------------------------------------------
function demo_departments(): array {
    return [
        'Legal'                       => 'Phòng Pháp chế',
        'Procurement'                 => 'Phòng Thu mua',
        'Logistics'                   => 'Phòng Logistics',
        'Finance & Accounting'        => 'Phòng Tài chính – Kế toán',
        'Marketing & Communications'  => 'Phòng Marketing & Truyền thông',
        'Quality Assurance'           => 'Phòng Đảm bảo Chất lượng',
        'IT & Digital'                => 'Phòng CNTT & Chuyển đổi số',
    ];
}

function demo_people(): array {
    return [
        ['key' => 'adm',  'email' => 'dm.adm01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 1, 'staff' => 'DM-ADM-01',
         'name' => 'Nguyễn Hữu Minh', 'dept' => 'Legal', 'position' => 'Quản trị viên Hệ thống Hợp đồng'],
        ['key' => 'mgr',  'email' => 'dm.mgr01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 1, 'staff' => 'DM-MGR-01',
         'name' => 'Trần Quốc Bảo', 'dept' => 'Procurement', 'position' => 'Trưởng phòng Quản trị Hợp đồng'],
        ['key' => 'leg1', 'email' => 'dm.leg01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-LEG-01',
         'name' => 'Phạm Thùy Dương', 'dept' => 'Legal', 'position' => 'Chuyên viên Pháp chế Cấp cao'],
        ['key' => 'leg2', 'email' => 'dm.leg02' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-LEG-02',
         'name' => 'Đỗ Minh Khôi', 'dept' => 'Legal', 'position' => 'Chuyên viên Pháp chế'],
        ['key' => 'prc1', 'email' => 'dm.prc01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-PRC-01',
         'name' => 'Lê Ngọc Hân', 'dept' => 'Procurement', 'position' => 'Chuyên viên Thu mua'],
        ['key' => 'prc2', 'email' => 'dm.prc02' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-PRC-02',
         'name' => 'Võ Anh Tuấn', 'dept' => 'Procurement', 'position' => 'Chuyên viên Thu mua Nguyên liệu'],
        ['key' => 'con1', 'email' => 'dm.con01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-CON-01',
         'name' => 'Bùi Thanh Hà', 'dept' => 'Procurement', 'position' => 'Chuyên viên Quản trị Hợp đồng'],
        ['key' => 'con2', 'email' => 'dm.con02' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-CON-02',
         'name' => 'Nguyễn Đức Thịnh', 'dept' => 'Procurement', 'position' => 'Điều phối viên Hợp đồng'],
        ['key' => 'log1', 'email' => 'dm.log01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-LOG-01',
         'name' => 'Trương Mỹ Linh', 'dept' => 'Logistics', 'position' => 'Chuyên viên Điều phối Vận tải'],
        ['key' => 'log2', 'email' => 'dm.log02' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-LOG-02',
         'name' => 'Hồ Văn Kiên', 'dept' => 'Logistics', 'position' => 'Chuyên viên Kho vận'],
        ['key' => 'fin1', 'email' => 'dm.fin01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-FIN-01',
         'name' => 'Cao Thị Ngọc', 'dept' => 'Finance & Accounting', 'position' => 'Kế toán Hợp đồng'],
        ['key' => 'mkt1', 'email' => 'dm.mkt01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-MKT-01',
         'name' => 'Đặng Quỳnh Trang', 'dept' => 'Marketing & Communications', 'position' => 'Chuyên viên Marketing'],
        ['key' => 'qa1',  'email' => 'dm.qa01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-QA-01',
         'name' => 'Phan Văn Lộc', 'dept' => 'Quality Assurance', 'position' => 'Chuyên viên Đảm bảo Chất lượng'],
        ['key' => 'it1',  'email' => 'dm.it01' . DEMO_EMAIL_DOMAIN_INTERNAL, 'role' => 2, 'staff' => 'DM-IT-01',
         'name' => 'Nguyễn Bảo Châu', 'dept' => 'IT & Digital', 'position' => 'Chuyên viên Hệ thống'],
    ];
}

function demo_partners(): array {
    return [
        ['email' => 'partner01' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Phạm Đức Long', 'title' => 'Giám đốc Điều hành', 'phone' => '0901000001'],
        ['email' => 'partner02' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Nguyễn Thị Hồng Vân', 'title' => 'Trưởng phòng Kinh doanh', 'phone' => '0901000002'],
        ['email' => 'partner03' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Trần Văn Sơn', 'title' => 'Giám đốc Tài chính', 'phone' => '0901000003'],
        ['email' => 'partner04' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Lê Thị Mai Anh', 'title' => 'Quản lý Hợp đồng', 'phone' => '0901000004'],
        ['email' => 'partner05' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Hoàng Minh Quân', 'title' => 'Giám đốc Vận hành', 'phone' => '0901000005'],
        ['email' => 'partner06' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Vũ Thị Thanh Nga', 'title' => 'Trưởng phòng Pháp chế', 'phone' => '0901000006'],
        ['email' => 'partner07' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Đinh Công Thành', 'title' => 'Giám đốc Kỹ thuật', 'phone' => '0901000007'],
        ['email' => 'partner08' . DEMO_EMAIL_DOMAIN_PARTNER, 'name' => 'Ngô Thị Bích Ngọc', 'title' => 'Quản lý Cung ứng', 'phone' => '0901000008'],
    ];
}

function demo_counterparties(): array {
    // id (1-based) => [CompanyName, Category, CounterpartyType, Province]
    return [
        1  => ['Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)', 'raw',  'Supplier',        'Lâm Đồng'],
        2  => ['Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)', 'raw',  'Supplier',        'Sóc Trăng'],
        3  => ['Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)', 'raw', 'Supplier',     'Gia Lai'],
        4  => ['Bao bì Sinh học Xanh Việt (Demo)', 'pack',          'Supplier',        'Bình Dương'],
        5  => ['Công ty TNHH Bao bì Giấy Tân Tiến (Demo)', 'pack',  'Supplier',        'Đồng Nai'],
        6  => ['Nhựa Kỹ thuật Sài Gòn Xanh (Demo)', 'pack',         'Supplier',        'TP. Hồ Chí Minh'],
        7  => ['Vận tải Lạnh Miền Nam Xanh (Demo)', 'logi',         'ServiceProvider', 'TP. Hồ Chí Minh'],
        8  => ['Logistics Đường biển Hải Phòng Xanh (Demo)', 'logi','ServiceProvider', 'Hải Phòng'],
        9  => ['Kho vận Thông minh Bình Dương (Demo)', 'logi',      'ServiceProvider', 'Bình Dương'],
        10 => ['Giao nhận Hàng không Tân Sơn Xanh (Demo)', 'logi',  'ServiceProvider', 'TP. Hồ Chí Minh'],
        11 => ['Thiết bị Chế biến Sữa Toàn Cầu (Demo)', 'equip',   'Supplier',        'Hà Nội'],
        12 => ['Cơ khí Chính xác Đà Nẵng Xanh (Demo)', 'equip',     'Supplier',        'Đà Nẵng'],
        13 => ['Thiết bị Làm lạnh Công nghiệp Việt (Demo)', 'equip','Supplier',        'Cần Thơ'],
        14 => ['Bảo trì Công nghiệp Thăng Long Xanh (Demo)', 'maint', 'ServiceProvider','Hà Nội'],
        15 => ['Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)', 'maint',  'ServiceProvider', 'Bình Dương'],
        16 => ['Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)', 'maint','ServiceProvider','Đồng Nai'],
        17 => ['Công nghệ Phần mềm Sao Mai (Demo)', 'tech',         'ServiceProvider', 'TP. Hồ Chí Minh'],
        18 => ['Giải pháp Dữ liệu Đám mây Việt (Demo)', 'tech',     'ServiceProvider', 'Hà Nội'],
        19 => ['Tự động hóa Nhà máy Số (Demo)', 'tech',             'ServiceProvider', 'Bắc Ninh'],
        20 => ['An ninh mạng Toàn Cầu Xanh (Demo)', 'tech',         'ServiceProvider', 'TP. Hồ Chí Minh'],
        21 => ['Truyền thông Thương hiệu Á Châu Xanh (Demo)', 'mkt','ServiceProvider', 'TP. Hồ Chí Minh'],
        22 => ['Quảng cáo Số Sáng Tạo Việt (Demo)', 'mkt',          'ServiceProvider', 'Hà Nội'],
        23 => ['Nghiên cứu Thị trường Nam Á (Demo)', 'mkt',         'ServiceProvider', 'TP. Hồ Chí Minh'],
        24 => ['Kho lạnh Thông minh Long An (Demo)', 'wh',          'ServiceProvider', 'Long An'],
        25 => ['Trung tâm Phân phối Miền Đông (Demo)', 'wh',        'ServiceProvider', 'Đồng Nai'],
        26 => ['Lưu kho Hàng khô Cần Thơ (Demo)', 'wh',             'ServiceProvider', 'Cần Thơ'],
        27 => ['Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)', 'qc','ServiceProvider', 'TP. Hồ Chí Minh'],
        28 => ['Phân tích Hóa lý Nguyên liệu Việt (Demo)', 'qc',    'ServiceProvider', 'Hà Nội'],
        29 => ['Chứng nhận Chất lượng Quốc tế Xanh (Demo)', 'qc',   'ServiceProvider', 'Hải Phòng'],
        30 => ['Dịch vụ Hành chính Doanh nghiệp Việt (Demo)', 'admin','ServiceProvider','Hà Nội'],
        31 => ['Tư vấn Nhân sự & Tiền lương (Demo)', 'admin',       'ServiceProvider', 'TP. Hồ Chí Minh'],
        32 => ['Phân phối Khu vực Đông Nam Bộ (Demo)', 'dist',      'Customer',        'Đồng Nai'],
        33 => ['Phân phối Kênh Hiện đại Miền Tây (Demo)', 'dist',   'Customer',        'Cần Thơ'],
        34 => ['Phân phối Kênh Truyền thống Miền Bắc (Demo)', 'dist','Customer',       'Hải Dương'],
    ];
}

function demo_contract_titles(): array {
    return [
        'raw' => [
            ['Raw Dairy Milk Supply Agreement', 'Hợp đồng Cung ứng Sữa tươi Nguyên liệu'],
            ['Organic Alfalfa & Feed Supply Agreement', 'Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ'],
            ['Fresh Milk Collection Agreement', 'Hợp đồng Thu gom Sữa tươi'],
            ['Seasonal Milk Volume Commitment', 'Hợp đồng Cam kết Sản lượng Sữa theo Mùa'],
        ],
        'pack' => [
            ['Primary Packaging Supply Agreement', 'Hợp đồng Cung ứng Bao bì Sơ cấp'],
            ['Aseptic Carton Packaging Agreement', 'Hợp đồng Cung ứng Bao bì Vô trùng'],
            ['PET Bottle Supply Agreement', 'Hợp đồng Cung ứng Chai PET'],
            ['Sustainable Packaging Development Agreement', 'Hợp đồng Phát triển Bao bì Bền vững'],
        ],
        'logi' => [
            ['Domestic Refrigerated Transport Agreement', 'Hợp đồng Vận tải Hàng lạnh Nội địa'],
            ['Regional Distribution Logistics Agreement', 'Hợp đồng Logistics Phân phối Khu vực'],
            ['Ocean Freight & Customs Clearance Agreement', 'Hợp đồng Vận tải Biển & Thông quan'],
            ['Warehouse-to-Plant Transfer Agreement', 'Hợp đồng Trung chuyển Kho – Nhà máy'],
        ],
        'equip' => [
            ['UHT Processing Equipment Purchase Agreement', 'Hợp đồng Mua sắm Thiết bị Chế biến UHT'],
            ['Industrial Refrigeration System Supply Agreement', 'Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp'],
            ['Filling Line Upgrade Agreement', 'Hợp đồng Nâng cấp Dây chuyền Chiết rót'],
        ],
        'maint' => [
            ['Preventive Maintenance Service Agreement', 'Hợp đồng Dịch vụ Bảo trì Phòng ngừa'],
            ['Boiler & Steam System Maintenance Agreement', 'Hợp đồng Bảo dưỡng Hệ thống Lò hơi'],
            ['Electrical Safety Inspection Agreement', 'Hợp đồng Kiểm tra An toàn Điện'],
        ],
        'tech' => [
            ['ERP Application Support Agreement', 'Hợp đồng Hỗ trợ Ứng dụng ERP'],
            ['Cloud Data Platform Service Agreement', 'Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây'],
            ['Factory Automation Integration Agreement', 'Hợp đồng Tích hợp Tự động hóa Nhà máy'],
            ['Cybersecurity Monitoring Agreement', 'Hợp đồng Giám sát An ninh mạng'],
        ],
        'mkt' => [
            ['Brand Communications Retainer Agreement', 'Hợp đồng Truyền thông Thương hiệu'],
            ['Digital Campaign Production Agreement', 'Hợp đồng Sản xuất Chiến dịch Số'],
            ['Market Research Services Agreement', 'Hợp đồng Dịch vụ Nghiên cứu Thị trường'],
        ],
        'wh' => [
            ['Cold Storage Capacity Agreement', 'Hợp đồng Thuê Kho lạnh'],
            ['Regional Distribution Centre Agreement', 'Hợp đồng Thuê Trung tâm Phân phối'],
            ['Dry Goods Storage Agreement', 'Hợp đồng Lưu kho Hàng khô'],
        ],
        'qc' => [
            ['Microbiological Testing Agreement', 'Hợp đồng Kiểm nghiệm Vi sinh'],
            ['Chemical & Physical Analysis Agreement', 'Hợp đồng Phân tích Hóa lý'],
            ['Product Certification Support Agreement', 'Hợp đồng Hỗ trợ Chứng nhận Sản phẩm'],
        ],
        'admin' => [
            ['Corporate Administrative Services Agreement', 'Hợp đồng Dịch vụ Hành chính Doanh nghiệp'],
            ['Payroll Processing Services Agreement', 'Hợp đồng Dịch vụ Xử lý Bảng lương'],
        ],
        'dist' => [
            ['Regional Distributor Agreement', 'Hợp đồng Phân phối Khu vực'],
            ['Modern Trade Distribution Agreement', 'Hợp đồng Phân phối Kênh Hiện đại'],
            ['General Trade Distribution Agreement', 'Hợp đồng Phân phối Kênh Truyền thống'],
        ],
    ];
}

function demo_category_map(): array {
    return [
        'raw'   => ['type' => 1, 'dept' => 'Procurement'],
        'pack'  => ['type' => 1, 'dept' => 'Procurement'],
        'logi'  => ['type' => 4, 'dept' => 'Logistics'],
        'equip' => ['type' => 1, 'dept' => 'Procurement'],
        'maint' => ['type' => 3, 'dept' => 'Procurement'],
        'tech'  => ['type' => 3, 'dept' => 'IT & Digital'],
        'mkt'   => ['type' => 3, 'dept' => 'Marketing & Communications'],
        'wh'    => ['type' => 3, 'dept' => 'Logistics'],
        'qc'    => ['type' => 3, 'dept' => 'Quality Assurance'],
        'admin' => ['type' => 3, 'dept' => 'Finance & Accounting'],
        'dist'  => ['type' => 2, 'dept' => 'Logistics'],
    ];
}

// ---------------------------------------------------------------------------
// Planning
// ---------------------------------------------------------------------------
function build_proposal_plans(): array {
    $partners = demo_partners();
    $cps      = demo_counterparties();
    $titles   = demo_contract_titles();
    $catmap   = demo_category_map();
    $people   = [];
    foreach (demo_people() as $p) { $people[$p['key']] = $p; }

    // statuses by index: 11 contract-created, 8 fully approved, 9 pending,
    // 7 revision required, 7 withdrawn = 42
    $statuses = array_merge(
        array_fill(0, 11, 'ContractCreated'),
        array_fill(0, 8, 'FullyApproved'),
        array_fill(0, 9, 'PendingReview'),
        array_fill(0, 7, 'RevisionRequired'),
        array_fill(0, 7, 'Withdrawn')
    );

    $ownersByDept = [
        'Legal' => ['leg1', 'leg2'],
        'Procurement' => ['prc1', 'prc2', 'con1', 'con2'],
        'Logistics' => ['log1', 'log2'],
        'Finance & Accounting' => ['fin1'],
        'Marketing & Communications' => ['mkt1'],
        'Quality Assurance' => ['qa1'],
        'IT & Digital' => ['it1'],
    ];

    $plans = [];
    foreach ($statuses as $i => $status) {
        $cp    = ($i % 8) + 1;                     // counterparties 1..8 have demo partner users
        $cat   = $cps[$cp][1];
        $map   = $catmap[$cat];
        $pair  = pick($titles[$cat], $i);
        $ownerKey = pick($ownersByDept[$map['dept']] ?? ['con1'], $i);
        $createdDaysAgo = 30 + ($i * 7) % 140;
        $created = day_offset(-$createdDaysAgo);
        $review1 = shift_date($created, 2 + $i % 4);
        $review2 = shift_date($created, 5 + $i % 5);

        $p = [
            'seed'      => 'P' . str_pad((string)($i + 1), 2, '0', STR_PAD_LEFT),
            'cp'        => $cp,
            'cat'       => $cat,
            'type'      => $map['type'],
            'dept'      => $map['dept'],
            'owner'     => $people[$ownerKey]['staff'],
            'owner_key' => $ownerKey,
            'title_en'  => $pair[0],
            'title_vi'  => $pair[1],
            'status'    => $status,
            'created'   => $created,
            'value'     => [1850000000, 4200000000, 7600000000, 12800000000, 23500000000, 48000000000, 92000000000][$i % 7],
            'currency'  => 'VND',
            'version'   => 1,
            'admin'     => 'Pending',
            'partner'   => 'Pending',
            'admin_note' => null,
            'partner_note' => null,
            'admin_at'  => null,
            'partner_at' => null,
            'admin_by'  => null,
            'partner_by' => null,
            'revision_by' => null,
            'revision_note' => null,
            'resubmitted_at' => null,
            'resubmitted_by' => null,
            'contract_created_at' => null,
        ];

        $partnerAcctKey = 'partner' . str_pad((string)$cp, 2, '0', STR_PAD_LEFT);

        if ($status === 'ContractCreated' || $status === 'FullyApproved') {
            $p['admin'] = 'Approved';
            $p['partner'] = 'Approved';
            $p['admin_by'] = 'adm';
            $p['partner_by'] = $partnerAcctKey;
            $p['admin_at'] = ts($review1, 10, 15);
            $p['partner_at'] = ts($review2, 14, 30);
            $p['admin_note'] = 'Demo review: request complies with procurement and legal guidelines.';
            $p['partner_note'] = 'Demo review: counterparty has reviewed and accepts the proposed terms.';
            if ($status === 'ContractCreated') {
                $p['contract_created_at'] = shift_date($review2, 4 + $i % 6);
            }
        } elseif ($status === 'PendingReview') {
            if ($i % 3 === 0) {
                $p['admin'] = 'Approved';
                $p['admin_by'] = 'adm';
                $p['admin_at'] = ts($review1, 11, 0);
                $p['admin_note'] = 'Demo review: Admin decision recorded; awaiting the counterparty review.';
            }
        } elseif ($status === 'RevisionRequired') {
            if ($i % 2 === 0) {
                // Counterparty returned the request for revision (still v1, awaiting staff resubmission).
                $p['revision_by'] = 'partner';
                $p['revision_note'] = 'Demo comment: please clarify the delivery schedule and penalty clause.';
                $p['admin'] = 'Approved';
                $p['admin_by'] = 'adm';
                $p['admin_at'] = ts($review1, 11, 0);
                $p['admin_note'] = 'Demo review: Admin decision recorded before the counterparty review.';
                $p['partner'] = 'RevisionRequired';
                $p['partner_by'] = $partnerAcctKey;
                $p['partner_at'] = ts($review2, 14, 30);
                $p['partner_note'] = $p['revision_note'];
            } else {
                $p['revision_by'] = 'admin';
                $p['revision_note'] = 'Demo comment: the estimated value requires an additional budget approval.';
                $p['admin'] = 'RevisionRequired';
                $p['admin_by'] = 'adm';
                $p['admin_at'] = ts($review1, 15, 10);
                $p['admin_note'] = $p['revision_note'];
                $p['partner'] = 'Approved';
                $p['partner_by'] = $partnerAcctKey;
                $p['partner_at'] = ts($review2, 10, 40);
            }
        }
        $plans[] = $p;
    }

    // Two full-chain proposals became the digitally signed showcase contracts.
    foreach ([1, 2] as $i) {
        $cp  = $i;
        $cat = $cps[$cp][1];
        $map = $catmap[$cat];
        $pair = pick($titles[$cat], $i);
        $ownerKey = pick($ownersByDept[$map['dept']] ?? ['con1'], $i);
        $created  = day_offset(-180 - $i * 9);
        $review1  = shift_date($created, 3);
        $review2  = shift_date($created, 8);
        $plans[] = [
            'seed' => 'P' . (42 + $i),
            'cp' => $cp, 'cat' => $cat, 'type' => $map['type'], 'dept' => $map['dept'],
            'owner' => $people[$ownerKey]['staff'], 'owner_key' => $ownerKey,
            'title_en' => $pair[0], 'title_vi' => $pair[1],
            'status' => 'ContractCreated', 'created' => $created,
            'value' => [0, 26500000000, 42000000000][$i], 'currency' => 'VND', 'version' => 1,
            'admin' => 'Approved', 'partner' => 'Approved',
            'admin_note' => 'Demo review: request complies with procurement and legal guidelines.',
            'partner_note' => 'Demo review: counterparty has reviewed and accepts the proposed terms.',
            'admin_at' => ts($review1, 10, 15), 'partner_at' => ts($review2, 14, 30),
            'admin_by' => 'adm',
            'partner_by' => 'partner' . str_pad((string)$cp, 2, '0', STR_PAD_LEFT),
            'revision_by' => null, 'revision_note' => null,
            'resubmitted_at' => null, 'resubmitted_by' => null,
            'contract_created_at' => day_offset(-170 - $i * 9),
            // Links this proposal to the corresponding signed showcase contract.
            'signed_link' => 'C' . str_pad((string)(11 + $i), 3, '0', STR_PAD_LEFT),
        ];
    }
    return $plans;
}

function build_contract_specs(array $proposalPlans): array {
    $cps     = demo_counterparties();
    $titles  = demo_contract_titles();
    $catmap  = demo_category_map();
    $people  = [];
    foreach (demo_people() as $p) { $people[$p['key']] = $p; }
    $specs = [];
    $n = 0;

    $ownersByDept = [
        'Legal' => ['leg1', 'leg2'],
        'Procurement' => ['prc1', 'prc2', 'con1', 'con2'],
        'Logistics' => ['log1', 'log2'],
        'Finance & Accounting' => ['fin1'],
        'Marketing & Communications' => ['mkt1'],
        'Quality Assurance' => ['qa1'],
        'IT & Digital' => ['it1'],
    ];

    $makeSpec = function (string $seed, int $cp, string $titleEn, string $titleVi, int $type, string $dept,
                          string $ownerStaff, string $status, string $created, string $start, string $end,
                          float $value, string $currency = 'VND', string $scenario = '') use (&$n): array {
        return [
            'seed' => $seed, 'cp' => $cp, 'title_en' => $titleEn, 'title_vi' => $titleVi,
            'type' => $type, 'dept' => $dept, 'owner' => $ownerStaff, 'status' => $status,
            'created' => $created, 'start' => $start, 'end' => $end,
            'value' => $value, 'currency' => $currency, 'scenario' => $scenario,
            'updated' => $created,
            'main_versions' => 1,
        ];
    };

    // 1) Proposal-origin contracts (11) --------------------------------
    $poIndex = 0;
    foreach ($proposalPlans as &$p) {
        if ($p['status'] !== 'ContractCreated') continue;
        if (!empty($p['signed_link'])) {
            // Showcase contract created separately with a full signing history.
            $p['contract_key'] = $p['signed_link'];
            continue;
        }
        $n++;
        $key = 'C' . str_pad((string)$n, 3, '0', STR_PAD_LEFT);
        $start = shift_date($p['contract_created_at'], 20);
        $end   = shift_date($start, $poIndex % 2 === 0 ? 730 : 1095);
        $status = $poIndex < 6 ? 'Active' : 'Approved';
        if ($status === 'Active' && strtotime($start) > strtotime(SEED_ANCHOR)) {
            $start = shift_date(SEED_ANCHOR, -60 - $poIndex * 10);
            $end   = shift_date($start, 730);
        }
        $p['contract_key'] = $key;
        $specs[] = $makeSpec(
            $key, $p['cp'], $p['title_en'], $p['title_vi'], $p['type'], $p['dept'],
            $p['owner'], $status, $p['contract_created_at'], $start, $end,
            (float)$p['value'], 'VND', 'proposal:' . $p['seed']
        );
        $poIndex++;
    }
    unset($p);

    // 2) Signing contract groups --------------------------------------
    for ($i = 1; $i <= 8; $i++) {
        $n++;
        $key = 'C' . str_pad((string)$n, 3, '0', STR_PAD_LEFT);
        $cp  = $i;
        $cat = $cps[$cp][1];
        $pair = pick($titles[$cat], $i);
        $map = $catmap[$cat];
        $ownerKey = pick($ownersByDept[$map['dept']] ?? ['con1'], $i);
        $expiring = in_array($i, [3, 6], true);
        $created = day_offset(-170 - $i * 9);
        $start   = shift_date($created, 25);
        $end     = $expiring ? day_offset(8 + $i) : day_offset(120 + $i * 40);
        $specs[] = $makeSpec(
            $key, $cp, $pair[0], $pair[1], $map['type'], $map['dept'], $people[$ownerKey]['staff'],
            'Active', ts($created, 9, 5), $start, $end,
            (float)[18000000000, 26500000000, 42000000000, 68000000000, 95000000000, 138000000000][$i % 6],
            'VND', 'signed:' . $i
        );
        if ($i <= 2) {
            $specs[count($specs) - 1]['proposal_link'] = 'P' . (42 + $i);
        }
    }

    // Pending signing (Approved), awaiting signing (Active), rejected, failed
    $groups = [
        ['PS', 4, 'Approved', 1, 4,  'pending'],
        ['AS', 4, 'Active',   5, 8,  'awaiting'],
        ['RJ', 1, 'Approved', 1, 1,  'rejected'],
        ['FL', 1, 'Active',   5, 5,  'failed'],
    ];
    foreach ($groups as [$prefix, $count, $status, $cpStart, $cpEnd, $scenario]) {
        for ($k = 0; $k < $count; $k++) {
            $n++;
            $key = 'C' . str_pad((string)$n, 3, '0', STR_PAD_LEFT);
            $cp  = $cpStart + ($k % max(1, $cpEnd - $cpStart + 1));
            $cat = $cps[$cp][1];
            $pair = pick($titles[$cat], $n);
            $map = $catmap[$cat];
            $ownerKey = pick($ownersByDept[$map['dept']] ?? ['con1'], $n);
            $created = day_offset(-40 - $n * 2);
            $start   = shift_date($created, 15);
            $end     = day_offset(150 + $n * 7);
            $specs[] = $makeSpec(
                $key, $cp, $pair[0], $pair[1], $map['type'], $map['dept'], $people[$ownerKey]['staff'],
                $status, ts($created, 10, 20), $start, $end,
                (float)[5500000000, 8800000000, 14200000000, 22500000000][$n % 4],
                'VND', $scenario
            );
        }
    }

    // 3) Remaining contracts ------------------------------------------
    $remainingStatuses = array_merge(
        array_fill(0, 15, 'Draft'),
        array_fill(0, 3, 'PendingReview'),
        array_fill(0, 9, 'PendingApproval'),
        array_fill(0, 6, 'RevisionRequested'),
        array_fill(0, 4, 'Approved'),
        array_fill(0, 10, 'Active'),
        array_fill(0, 2, 'Closed')
    );
    foreach ($remainingStatuses as $ri => $status) {
        $n++;
        $key = 'C' . str_pad((string)$n, 3, '0', STR_PAD_LEFT);
        $cp  = ($n * 7) % 34 + 1;
        $cat = $cps[$cp][1];
        $pair = pick($titles[$cat], $n);
        $map = $catmap[$cat];
        $ownerKey = pick($ownersByDept[$map['dept']] ?? ['con1'], $n);
        $createdDays = 10 + ($n * 13) % 420;
        $created = day_offset(-$createdDays);
        $start = shift_date($created, 12 + $n % 20);
        $end   = shift_date($start, 365 + ($n % 3) * 365);
        $value = (float)[680000000, 1450000000, 3200000000, 5800000000, 9400000000, 17600000000, 28400000000, 46500000000, 72000000000][$n % 9];
        $currency = ($n % 17 === 0) ? 'USD' : 'VND';
        if ($currency === 'USD') {
            $value = (float)[420000, 680000, 950000, 1250000][$n % 4];
        }

        if ($status === 'Draft') {
            $start = day_offset(20 + $n % 20);
            $end   = shift_date($start, 365);
        } elseif ($status === 'PendingReview') {
            // In-flight reviews are recent: submitted within the last ~3 weeks.
            $created = day_offset(-(9 + $n % 11));
            $start = day_offset(12 + $n % 15);
            $end   = shift_date($start, 365 + ($n % 2) * 365);
        } elseif ($status === 'PendingApproval') {
            $created = day_offset(-(16 + $n % 12));
            $start = day_offset(5 + $n % 10);
            $end   = shift_date($start, 730);
        } elseif ($status === 'RevisionRequested') {
            $created = day_offset(-(22 + $n % 18));
            $start = day_offset(8 + $n % 15);
            $end   = shift_date($start, 550);
        } elseif ($status === 'Approved') {
            $start = day_offset(3 + $n % 20);
            $end   = shift_date($start, 730);
        } elseif ($status === 'Active') {
            $start = shift_date($created, 8 + $n % 20);
            // several active contracts expire within 30 days (scenario E)
            $end = (($ri % 3 === 0) || $ri === 46) ? day_offset(6 + $n % 22) : day_offset(95 + $n * 6 % 500);
            if (strtotime($end) <= strtotime(SEED_ANCHOR)) { $end = day_offset(120); }
        } elseif ($status === 'Closed') {
            $created = day_offset(-520 - $n % 200);
            $start   = shift_date($created, 15);
            $end     = day_offset(-50 - $n % 120);
        }

        $specs[] = $makeSpec(
            $key, $cp, $pair[0], $pair[1], $map['type'], $map['dept'], $people[$ownerKey]['staff'],
            $status, ts($created, 8 + $n % 9, ($n * 7) % 60), $start, $end, $value, $currency
        );

        // A few revision histories on documents for active/signed contracts.
        if (in_array($status, ['Active', 'Approved'], true) && $ri % 4 === 0) {
            $specs[count($specs) - 1]['main_versions'] = 2;
        }
    }

    return $specs;
}

// ---------------------------------------------------------------------------
// "ensure" primitives (idempotent)
// ---------------------------------------------------------------------------
function ensure_department(string $name): int {
    $id = one("SELECT DepartmentID FROM Department WHERE DepartmentName = ?", [$name]);
    if ($id) return (int)$id;
    q("INSERT INTO Department (DepartmentName, Description) VALUES (?, ?)",
      [$name, 'Demonstration department created by the demo seeder.']);
    return (int)get_db()->lastInsertId();
}

function ensure_demo_account(array $person, string $passwordHash): int {
    $existing = one("SELECT AccountID FROM Account WHERE Email = ?", [$person['email']]);
    if ($existing) return (int)$existing;
    $created = day_offset(-320 + (int)(crc32($person['key']) % 90));
    q("INSERT INTO Account (RoleID, Email, PasswordHash, Status, PreferredLanguage, LastLoginAt, CreatedAt)
       VALUES (?, ?, ?, 'Active', 'en', ?, ?)",
      [$person['role'], $person['email'], $passwordHash, ts(day_offset(-1), 8, 30), ts($created, 9, 0)]);
    return (int)get_db()->lastInsertId();
}

function ensure_demo_staff(array $person, int $accountId, int $deptId): void {
    if (one("SELECT 1 FROM Staff WHERE StaffID = ?", [$person['staff']])) return;
    q("INSERT INTO Staff (StaffID, AccountID, DepartmentID, FullName, Position) VALUES (?, ?, ?, ?, ?)",
      [$person['staff'], $accountId, $deptId, $person['name'], $person['position']]);
}

function ensure_demo_counterparty(int $idx, array $cp): int {
    $code = 'VNM-DM-' . str_pad((string)$idx, 3, '0', STR_PAD_LEFT);
    $existing = one("SELECT CounterpartyID FROM Counterparty WHERE CounterpartyCode = ?", [$code]);
    if ($existing) return (int)$existing;

    $proposedAt = day_offset(-220 + ($idx * 3) % 160);
    $status = 'Active';
    if ($idx === 30) $status = 'Pending';
    if ($idx === 31) $status = 'Pending';
    if ($idx === 34) $status = 'Rejected';
    $decided = $status === 'Pending' ? null : ts(shift_date($proposedAt, 3), 11, 30);
    $reason  = $status === 'Rejected'
        ? 'Demo record: business license documentation incomplete.'
        : null;

    q("INSERT INTO Counterparty
        (CounterpartyCode, CompanyName, CounterpartyType, TaxCode, Address, Email, Phone,
         LegalRepresentative, BusinessLicense, ApprovalStatus, RejectionReason,
         ProposedBy, ProposedAt, DecidedBy, DecidedAt)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [
        $code, $cp[0], $cp[2], 'DMTAX' . str_pad((string)$idx, 8, '0', STR_PAD_LEFT),
        'Số ' . (10 + $idx) . ' Đường Đồng Khởi (địa chỉ hư cấu), ' . $cp[3],
        'cp' . str_pad((string)$idx, 2, '0', STR_PAD_LEFT) . '@demo.partner.example',
        '028' . str_pad((string)(38000000 + $idx), 8, '0', STR_PAD_LEFT),
        'Đại diện Hư cấu ' . $idx, 'DEMO-FICTIONAL-BL-' . str_pad((string)$idx, 4, '0', STR_PAD_LEFT),
        $status, $reason, 'DM-PRC-01', ts($proposedAt, 9, 15),
        $status === 'Pending' ? null : 'DM-ADM-01', $decided,
      ]
    );
    return (int)get_db()->lastInsertId();
}

function next_contract_code(): string {
    static $seq = null;
    if ($seq === null) {
        $latest = one("SELECT ContractCode FROM Contract WHERE ContractCode LIKE 'VM-2026-%' ORDER BY ContractCode DESC LIMIT 1");
        $seq = $latest ? ((int)substr((string)$latest, 8)) : 0;
    }
    do {
        $seq++;
        $code = 'VM-2026-' . str_pad((string)$seq, 3, '0', STR_PAD_LEFT);
    } while (one("SELECT 1 FROM Contract WHERE ContractCode = ?", [$code]));
    return $code;
}

function next_proposal_code(): string {
    static $seq = null;
    if ($seq === null) {
        $latest = one("SELECT ProposalCode FROM ContractProposal WHERE ProposalCode LIKE 'CP-2026-%' ORDER BY ProposalCode DESC LIMIT 1");
        $seq = $latest ? ((int)substr((string)$latest, 8)) : 0;
    }
    do {
        $seq++;
        $code = 'CP-2026-' . str_pad((string)$seq, 3, '0', STR_PAD_LEFT);
    } while (one("SELECT 1 FROM ContractProposal WHERE ProposalCode = ?", [$code]));
    return $code;
}

function ensure_demo_contract(array $spec, int $cpId, int $typeId, int $deptId, string $ownerStaff): array {
    $marker = '[DEMO-SEED ' . $spec['seed'] . ']';
    $existing = row(
        "SELECT ContractID, ContractCode FROM Contract WHERE Summary LIKE CONCAT(?, '%') LIMIT 1",
        [$marker]
    );
    if ($existing) {
        return ['id' => (int)$existing['ContractID'], 'code' => (string)$existing['ContractCode'], 'created' => false];
    }
    $code = next_contract_code();
    $title = $spec['title_en'] . ' (' . $spec['title_vi'] . ')';
    $summary = $marker . ' [DEMONSTRATION DATA] Fictional contract record generated for a training '
             . 'demonstration. All parties, values and dates are invented; this is not a real Vinamilk '
             . 'agreement and has no legal effect.';
    $updated = $spec['updated'] ?: $spec['created'];
    q("INSERT INTO Contract
        (ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID, OwnerStaffID,
         Summary, ContractValue, Currency, StartDate, EndDate, RenewalReviewDate, AutoRenewalAlert,
         Status, CreatedAt, UpdatedAt)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [
        $code, $title, $typeId, $deptId, $cpId, $ownerStaff, $summary,
        $spec['value'], $spec['currency'], $spec['start'], $spec['end'],
        (strtotime($spec['end']) > strtotime(SEED_ANCHOR)) ? shift_date($spec['end'], -30) : null,
        in_array($spec['status'], ['Active', 'Signed'], true) ? 1 : 0,
        $spec['status'], $spec['created'], $updated,
      ]
    );
    return ['id' => (int)get_db()->lastInsertId(), 'code' => $code, 'created' => true];
}

function ensure_review(int $contractId, ?int $requestId, int $reviewerId, string $status,
                       string $submittedAt, ?string $reviewedAt, string $comments): int {
    $marker = substr($comments, 0, strpos($comments, ']') + 1);
    $existing = one(
        "SELECT ReviewID FROM Review WHERE ContractID = ? AND Comments LIKE CONCAT(?, '%') LIMIT 1",
        [$contractId, $marker]
    );
    if ($existing) return (int)$existing;
    q("INSERT INTO Review (ContractID, RequestID, ReviewerAccountID, ReviewStatus, Comments, SubmittedAt, ReviewedAt)
       VALUES (?, ?, ?, ?, ?, ?, ?)",
      [$contractId, $requestId, $reviewerId, $status, $comments, $submittedAt, $reviewedAt]);
    return (int)get_db()->lastInsertId();
}

function ensure_approval(int $contractId, ?int $requestId, int $approverId, int $level, string $status,
                         string $submittedAt, ?string $approvedAt, string $comments): int {
    $marker = substr($comments, 0, strpos($comments, ']') + 1);
    $existing = one(
        "SELECT ApprovalID FROM Approval WHERE ContractID = ? AND Comments LIKE CONCAT(?, '%') LIMIT 1",
        [$contractId, $marker]
    );
    if ($existing) return (int)$existing;
    q("INSERT INTO Approval
        (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, Comments,
         SubmittedAt, ApprovedAt, SignatureStatus, SignatureHash)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, NULL, NULL)",
      [$contractId, $requestId, $approverId, $level, $status, $comments, $submittedAt, $approvedAt]);
    return (int)get_db()->lastInsertId();
}

function ensure_change_request(int $contractId, int $requestedBy, string $type, string $side,
                               string $status, string $description, string $requestedAt,
                               ?int $respondedBy, ?string $respondedAt, ?string $responseNote): int {
    $marker = substr($description, 0, strpos($description, ']') + 1);
    $existing = one(
        "SELECT RequestID FROM ContractRequest WHERE ContractID = ? AND Description LIKE CONCAT(?, '%') LIMIT 1",
        [$contractId, $marker]
    );
    if ($existing) return (int)$existing;
    q("INSERT INTO ContractRequest
        (ContractID, RequestedBy, RequestType, AssignedSide, Status, Description,
         RequestedAt, ResponseNote, RespondedBy, RespondedAt)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [$contractId, $requestedBy, $type, $side, $status, $description,
       $requestedAt, $responseNote, $respondedBy, $respondedAt]);
    return (int)get_db()->lastInsertId();
}

function ensure_status_history(int $contractId, int $changedBy, ?string $old, string $new,
                               string $reason, string $changedAt): void {
    $marker = substr($reason, 0, strpos($reason, ']') + 1);
    if (one("SELECT 1 FROM StatusHistory WHERE ContractID = ? AND ChangeReason LIKE CONCAT(?, '%') LIMIT 1",
            [$contractId, $marker])) {
        return;
    }
    q("INSERT INTO StatusHistory (ContractID, ChangedBy, OldStatus, NewStatus, ChangeReason, ChangedAt)
       VALUES (?, ?, ?, ?, ?, ?)",
      [$contractId, $changedBy, $old, $new, $reason, $changedAt]);
}

function ensure_notification(int $accountId, ?int $contractId, ?int $requestId, ?int $cpId,
                             string $title, string $message, string $type, bool $isRead,
                             string $createdAt): void {
    if (one("SELECT 1 FROM Notification WHERE AccountID = ? AND Title = ? LIMIT 1", [$accountId, $title])) {
        return;
    }
    $readAt = $isRead ? ts(shift_date(substr($createdAt, 0, 10), 1), 10, 0) : null;
    q("INSERT INTO Notification
        (AccountID, ContractID, RequestID, CounterpartyID, Title, Message, NotificationType, IsRead, CreatedAt, ReadAt)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      [$accountId, $contractId, $requestId, $cpId, $title, $message, $type, $isRead ? 1 : 0, $createdAt, $readAt]);
}

// ---------------------------------------------------------------------------
// Core seeding (single transaction)
// ---------------------------------------------------------------------------
function seed_demo_core(): array {
    $db = get_db();
    $passwordHash = password_hash('password', PASSWORD_BCRYPT);

    // -- Departments --------------------------------------------------
    $deptIds = [];
    foreach (demo_departments() as $name => $viName) {
        $deptIds[$name] = ensure_department($name);
    }

    // -- Demo internal users -----------------------------------------
    $people = [];
    foreach (demo_people() as $p) {
        $accountId = ensure_demo_account($p, $passwordHash);
        ensure_demo_staff($p, $accountId, $deptIds[$p['dept']]);
        $people[$p['key']] = $p + ['account_id' => $accountId, 'dept_id' => $deptIds[$p['dept']]];
    }
    $staffAccount = [];
    foreach ($people as $p) { $staffAccount[$p['staff']] = $p['account_id']; }

    // -- Demo counterparties -----------------------------------------
    $cpIds = [];
    foreach (demo_counterparties() as $idx => $cp) {
        $cpIds[$idx] = ensure_demo_counterparty($idx, $cp);
    }

    // -- Demo external partner users (counterparties 1..8) -----------
    $partners = [];
    foreach (demo_partners() as $i => $pt) {
        $cpIdx = $i + 1;
        $accountId = one("SELECT AccountID FROM Account WHERE Email = ?", [$pt['email']]);
        if (!$accountId) {
            q("INSERT INTO Account (RoleID, Email, PasswordHash, Status, PreferredLanguage, LastLoginAt, CreatedAt)
               VALUES (3, ?, ?, 'Active', 'en', ?, ?)",
              [$pt['email'], $passwordHash, ts(day_offset(-1), 9, 15), ts(day_offset(-300 + $i * 5), 9, 0)]);
            $accountId = (int)get_db()->lastInsertId();
        }
        $accountId = (int)$accountId;
        if (!one("SELECT 1 FROM Contact WHERE AccountID = ?", [$accountId])) {
            q("INSERT INTO Contact (AccountID, CounterpartyID, FullName, JobTitle, Phone, IsPrimary)
               VALUES (?, ?, ?, ?, ?, 1)",
              [$accountId, $cpIds[$cpIdx], $pt['name'], $pt['title'], $pt['phone']]);
        }
        $partners[$cpIdx] = [
            'account_id' => $accountId,
            'email'      => $pt['email'],
            'name'       => $pt['name'],
            'title'      => $pt['title'],
            'role'       => 'external',
            'staff_id'   => '',
            'cp'         => $cpIdx,
        ];
    }

    // -- Demo certificates -------------------------------------------
    $adminId = $people['adm']['account_id'];
    $certPlan = [
        ['key' => 'p1', 'provider' => 1, 'owner' => $partners[1]['account_id'], 'alias' => 'VNPT SmartCA – Demo Partner 01', 'from' => -240, 'to' => 820, 'status' => 'Active'],
        ['key' => 'p2', 'provider' => 1, 'owner' => $partners[2]['account_id'], 'alias' => 'VNPT SmartCA – Demo Partner 02', 'from' => -210, 'to' => 760, 'status' => 'Active'],
        ['key' => 'p3', 'provider' => 1, 'owner' => $partners[3]['account_id'], 'alias' => 'VNPT SmartCA – Demo Partner 03', 'from' => -180, 'to' => 700, 'status' => 'Active'],
        ['key' => 'p4', 'provider' => 1, 'owner' => $partners[4]['account_id'], 'alias' => 'VNPT SmartCA – Demo Partner 04', 'from' => -160, 'to' => 680, 'status' => 'Active'],
        ['key' => 'adm', 'provider' => 1, 'owner' => $people['adm']['account_id'], 'alias' => 'VNPT SmartCA – Demo Admin', 'from' => -300, 'to' => 900, 'status' => 'Active'],
        ['key' => 'mgr', 'provider' => 1, 'owner' => $people['mgr']['account_id'], 'alias' => 'VNPT SmartCA – Demo Manager', 'from' => -290, 'to' => 880, 'status' => 'Active'],
        ['key' => 'shared', 'provider' => 1, 'owner' => null, 'alias' => 'VNPT SmartCA – Demo Shared Signer', 'from' => -150, 'to' => 600, 'status' => 'Active'],
        ['key' => 'expired', 'provider' => 1, 'owner' => null, 'alias' => 'VNPT SmartCA – Demo Expired Certificate', 'from' => -900, 'to' => -180, 'status' => 'Active'],
        ['key' => 'revoked', 'provider' => 1, 'owner' => null, 'alias' => 'VNPT SmartCA – Demo Certificate to Revoke', 'from' => -120, 'to' => 500, 'status' => 'Active'],
    ];
    $certIds = [];
    foreach ($certPlan as $ci => $c) {
        $serial = 'DEMO-SEED-' . str_pad((string)($ci + 1), 4, '0', STR_PAD_LEFT);
        $existing = one("SELECT CertificateID FROM DigitalSignatureCertificate WHERE SerialNumber = ?", [$serial]);
        if (!$existing) {
            q("INSERT INTO DigitalSignatureCertificate
                (ProviderID, CertificateAlias, SerialNumber, SubjectDN, IssuerDN, KeyAlgorithm, KeySize,
                 OwnerAccountID, ValidFrom, ValidTo, Status, CreatedBy, CreatedAt, UpdatedAt)
               VALUES (?, ?, ?, ?, ?, 'RSA', 2048, ?, ?, ?, ?, ?, ?, ?)",
              [
                $c['provider'], $c['alias'], $serial,
                'CN=' . $c['alias'] . ', O=Vinamilk Demo, OU=Fictional Counterparty, C=VN',
                'CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN',
                $c['owner'], ts(day_offset($c['from']), 8, 0), ts(day_offset($c['to']), 18, 0),
                $c['status'], $adminId, ts(day_offset($c['from']), 8, 5), ts(day_offset($c['from']), 8, 5),
              ]);
            $existing = (int)get_db()->lastInsertId();
        }
        $certIds[$c['key']] = (int)$existing;
    }

    // -- Contract proposals ------------------------------------------
    $proposalPlans = build_proposal_plans();
    $proposalCtx = [];
    foreach ($proposalPlans as $idx => $p) {
        $marker = '[DEMO-SEED ' . $p['seed'] . ']';
        $existing = row("SELECT ProposalID, ProposalCode FROM ContractProposal WHERE Summary LIKE CONCAT(?, '%') LIMIT 1", [$marker]);
        if ($existing) {
            $proposalId = (int)$existing['ProposalID'];
            $code = (string)$existing['ProposalCode'];
        } else {
            $code = next_proposal_code();
            $start = shift_date($p['created'], 25);
            $end   = shift_date($start, 730 + ($idx % 2) * 365);
            $summary = $marker . ' [DEMONSTRATION DATA] Fictional contract request. All details are invented.';

            $adminAt   = $p['admin_at'] ?? null;
            $partnerAt = $p['partner_at'] ?? null;
            $adminBy   = $p['admin_by'] ? $people[$p['admin_by']]['account_id'] : null;
            $partnerBy = $p['partner_by'] ? $partners[$p['cp']]['account_id'] : null;

            q("INSERT INTO ContractProposal
                (ProposalCode, ProposalTitle, ContractTypeID, DepartmentID, CounterpartyID, ProposedByStaffID,
                 Summary, EstimatedValue, Currency, ProposedStartDate, ProposedEndDate, Status,
                 PartnerReviewNote, PartnerReviewedBy, PartnerReviewedAt,
                 AdminReviewNote, AdminReviewedBy, AdminReviewedAt,
                 ContractID, CreatedAt, UpdatedAt, PartnerDecision, AdminDecision, RequestVersion,
                 RevisionRequestedBy, RevisionNote, ResubmittedAt, ResubmittedBy,
                 ContractCreatedAt, ContractCreationNote)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NULL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
              [
                $code, $p['title_en'] . ' (' . $p['title_vi'] . ')', $p['type'], $deptIds[$p['dept']],
                $cpIds[$p['cp']], $p['owner'], $summary, $p['value'], $p['currency'],
                $start, $end, $p['status'],
                $p['partner_note'], $partnerBy, $partnerAt,
                $p['admin_note'], $adminBy, $adminAt,
                ts($p['created'], 9, 10),
                ts($p['resubmitted_at'] ?? $p['contract_created_at'] ?? shift_date($p['created'], 12), 16, 0),
                $p['partner'], $p['admin'], $p['version'],
                $p['revision_by'], $p['revision_note'],
                $p['resubmitted_at'],
                $p['resubmitted_by'] ? $staffAccount[$p['owner']] : null,
                $p['contract_created_at'] ? ts($p['contract_created_at'], 10, 30) : null,
                $p['contract_created_at'] ? 'Demo conversion: both reviewers approved the request.' : null,
              ]);
            $proposalId = (int)get_db()->lastInsertId();
        }
        $proposalCtx[$p['seed']] = ['id' => $proposalId, 'code' => $code, 'plan' => $p];

        // Event history (idempotent per proposal + event + version).
        $eventCandidates = [
            ['Submitted', null, $staffAccount[$p['owner']], 'Request submitted for independent Admin and External review.', shift_date($p['created'], 0)],
        ];
        if ($p['admin_by']) {
            $eventType = $p['admin'] === 'RevisionRequired' ? 'AdminRevisionRequested' : 'AdminApproved';
            $eventCandidates[] = [$eventType, 'Admin', $people['adm']['account_id'],
                $p['admin_note'] ?: 'Admin decision recorded.', substr($p['admin_at'], 0, 10)];
        }
        if ($p['partner_by']) {
            $eventType = $p['partner'] === 'RevisionRequired' ? 'PartnerRevisionRequested' : 'PartnerApproved';
            $eventCandidates[] = [$eventType, 'Partner', $partners[$p['cp']]['account_id'],
                $p['partner_note'] ?: 'Counterparty decision recorded.', substr($p['partner_at'], 0, 10)];
        }
        if ($p['revision_by']) {
            $eventCandidates[] = [$p['revision_by'] === 'partner' ? 'PartnerRevisionRequested' : 'AdminRevisionRequested',
                $p['revision_by'] === 'partner' ? 'Partner' : 'Admin',
                $p['revision_by'] === 'partner' ? $partners[$p['cp']]['account_id'] : $people['adm']['account_id'],
                $p['revision_note'], substr($p['resubmitted_at'] ?: $p['created'], 0, 10)];
        }
        if ($p['resubmitted_at']) {
            $eventCandidates[] = ['Resubmitted', null, $staffAccount[$p['owner']],
                'Request corrected and resubmitted; both decisions reset to Pending.', substr($p['resubmitted_at'], 0, 10)];
        }
        if ($p['status'] === 'Withdrawn') {
            $eventCandidates[] = ['Withdrawn', null, $staffAccount[$p['owner']],
                'Request withdrawn by the proposing staff member.', shift_date($p['created'], 14)];
        }
        if ($p['contract_created_at']) {
            $eventCandidates[] = ['ContractCreated', null, $people['adm']['account_id'],
                'Official contract created after both parties approved.', $p['contract_created_at']];
        }
        foreach ($eventCandidates as $ei => $ev) {
            [$etype, $party, $actor, $noteText, $evDate] = $ev;
            $exists = one(
                "SELECT 1 FROM ContractProposalEvent WHERE ProposalID = ? AND EventType = ? AND RequestVersion = ? LIMIT 1",
                [$proposalId, $etype, $p['version']]
            );
            if ($exists) continue;
            q("INSERT INTO ContractProposalEvent
                (ProposalID, RequestVersion, EventType, Party, ActorAccountID, Note, Details, CreatedAt)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
              [$proposalId, $p['version'], $etype, $party, $actor, $noteText,
               json_encode(['demo' => true, 'seed' => $p['seed']], JSON_UNESCAPED_UNICODE),
               ts(shift_date($evDate, 0), 10 + $ei % 6, ($ei * 11) % 60)]);
        }

        // Keep proposal's decision notes consistent for resubmitted revisions.
        if ($p['revision_by'] === 'partner' && $p['resubmitted_at']) {
            q("UPDATE ContractProposal SET PartnerReviewNote = ?, PartnerDecision = 'Pending', AdminDecision = 'Pending'
               WHERE ProposalID = ? AND PartnerReviewNote IS NULL", [$p['revision_note'], $proposalId]);
        }
    }

    // -- Contracts ----------------------------------------------------
    $specs = build_contract_specs($proposalPlans);
    $contractCtx = [];
    foreach ($specs as $spec) {
        $cpId = $cpIds[$spec['cp']];
        $res  = ensure_demo_contract($spec, $cpId, $spec['type'], $deptIds[$spec['dept']], $spec['owner']);
        $contractCtx[$spec['seed']] = [
            'id'    => $res['id'],
            'code'  => $res['code'],
            'spec'  => $spec,
            'cp'    => $spec['cp'],
            'cp_id' => $cpId,
            'owner' => $spec['owner'],
        ];
    }

    // Link proposal-origin proposals to their contracts.
    $proposalContractMap = [];
    foreach ($specs as $spec) {
        if (str_starts_with((string)($spec['scenario'] ?? ''), 'proposal:')) {
            $proposalContractMap[substr($spec['scenario'], 9)] = $spec['seed'];
        }
        if (!empty($spec['proposal_link'])) {
            $proposalContractMap[$spec['proposal_link']] = $spec['seed'];
        }
    }
    foreach ($proposalCtx as $seed => $pc) {
        if (isset($proposalContractMap[$seed], $contractCtx[$proposalContractMap[$seed]])) {
            $cid = $contractCtx[$proposalContractMap[$seed]]['id'];
            q("UPDATE ContractProposal SET ContractID = ? WHERE ProposalID = ? AND ContractID IS NULL",
              [$cid, $pc['id']]);
        }
    }

    // -- Documents + versions + PDF files ----------------------------
    $docCount = 0;
    $verCount = 0;
    $supplementary = [
        'Appendix'       => 'Appendix A – Commercial Terms',
        'CargoInsurance' => 'Cargo & Liability Insurance Certificate',
        'FoodSafetyCert' => 'Food Safety Management Certificate',
        'BankGuarantee'  => 'Bank Guarantee Confirmation',
        'Other'          => 'Compliance & Reporting Schedule',
    ];
    foreach ($contractCtx as $seed => $ctx) {
        $spec = $ctx['spec'];
        $code = $ctx['code'];
        $cid  = $ctx['id'];
        $title = $spec['title_en'];
        $cpName = demo_counterparties()[$spec['cp']][0];
        $visible = in_array($spec['status'], ['Approved', 'Active', 'Signed', 'Closed'], true) ? 1 : 0;
        $uploadAcct = $staffAccount[$spec['owner']] ?? $adminId;

        // Main contract document
        $mainName = demo_title($code . ' – Main Agreement');
        $docId = one("SELECT DocumentID FROM Document WHERE ContractID = ? AND DocumentName = ?", [$cid, $mainName]);
        if (!$docId) {
            q("INSERT INTO Document (ContractID, DocumentType, DocumentName, IsVisibleToPartner, CreatedAt)
               VALUES (?, 'MainContract', ?, ?, ?)",
              [$cid, $mainName, $visible, ts(shift_date($spec['created'], 6), 11, 0)]);
            $docId = (int)get_db()->lastInsertId();
            $docCount++;
        }
        $docId = (int)$docId;

        $versions = (int)($spec['main_versions'] ?? 1);
        for ($v = 1; $v <= $versions; $v++) {
            $exists = one("SELECT VersionID FROM ContractVersion WHERE DocumentID = ? AND VersionNumber = ?", [$docId, $v]);
            if ($exists) { $verCount++; continue; }
            $vDate = shift_date($spec['created'], 6 + ($v - 1) * 9);
            $info = [
                'code' => $code, 'title' => $title, 'counterparty' => $cpName,
                'status' => $spec['status'], 'date' => $vDate,
                'note' => $v === 1 ? 'Initial demonstration draft.' : 'Demonstration revision after negotiation.',
            ];
            $file = create_demo_document_file($code, 'MainContract', $v, $info);
            q("INSERT INTO ContractVersion
                (DocumentID, VersionNumber, FilePath, FileSize, FileHash, UploadedBy, ChangeSummary, IsCurrent, UploadedAt)
               VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
              [$docId, $v, $file['rel'], $file['size'], $file['hash'], $uploadAcct,
               $v === 1 ? 'Demo initial version.' : 'Demo revised version.',
               $v === $versions ? 1 : 0, ts($vDate, 12, 0)]);
            $verCount++;
        }

        // Supplementary documents for contracts that reached approval.
        $extraDocs = 0;
        if (in_array($spec['status'], ['Approved', 'Active', 'Signed', 'Closed'], true)) {
            $extraDocs = 1;
            if (in_array($spec['status'], ['Active', 'Signed'], true)) {
                // Executed contracts carry a fuller document pack.
                $extraDocs = 2;
            }
        } elseif ($spec['status'] === 'PendingApproval') {
            $extraDocs = 1;
        }
        $docTypes = array_keys($supplementary);
        for ($d = 0; $d < $extraDocs; $d++) {
            $type = $docTypes[($ctx['id'] + $d) % count($docTypes)];
            $label = $supplementary[$type];
            $docName = demo_title($code . ' – ' . $label);
            $existsDoc = one("SELECT DocumentID FROM Document WHERE ContractID = ? AND DocumentName = ?", [$cid, $docName]);
            if ($existsDoc) { continue; }
            $docVisible = ($type === 'Other') ? 0 : $visible;
            $dDate = shift_date($spec['created'], 14 + $d * 6);
            q("INSERT INTO Document (ContractID, DocumentType, DocumentName, IsVisibleToPartner, CreatedAt)
               VALUES (?, ?, ?, ?, ?)",
              [$cid, $type, $docName, $docVisible, ts($dDate, 15, 0)]);
            $newDocId = (int)get_db()->lastInsertId();
            $docCount++;
            $info = [
                'code' => $code, 'title' => $label, 'counterparty' => $cpName,
                'status' => $spec['status'], 'date' => $dDate,
                'note' => 'Supporting demonstration document.',
            ];
            $file = create_demo_document_file($code, $type, 1, $info);
            q("INSERT INTO ContractVersion
                (DocumentID, VersionNumber, FilePath, FileSize, FileHash, UploadedBy, ChangeSummary, IsCurrent, UploadedAt)
               VALUES (?, 1, ?, ?, ?, ?, 'Demo supporting document.', 1, ?)",
              [$newDocId, $file['rel'], $file['size'], $file['hash'], $uploadAcct, ts($dDate, 15, 30)]);
            $verCount++;
        }
    }

    // -- Backfill files referenced by the repository's own seed rows --
    $backfilled = ensure_seed_backfill_files();

    // -- Workflow: change requests + legal reviews + approvals --------
    $byStatus = [];
    foreach ($contractCtx as $seed => $ctx) {
        $byStatus[$ctx['spec']['status']][] = $seed;
    }
    $pendingApproval = $byStatus['PendingApproval'] ?? [];
    $revisionContracts = $byStatus['RevisionRequested'] ?? [];
    $approvedish = array_merge(
        array_slice($byStatus['Approved'] ?? [], 0, 7),
        array_slice($byStatus['Active'] ?? [], 0, 6)
    );

    $legal1 = $people['leg1']['account_id'];
    $legal2 = $people['leg2']['account_id'];
    $adminAcct = $people['adm']['account_id'];
    $mgrAcct = $people['mgr']['account_id'];

    $workflow = [
        'PendingReview'     => $byStatus['PendingReview'] ?? [],
        'PendingApproval'   => $pendingApproval,
        'RevisionRequested' => $revisionContracts,
        'Approved'          => $approvedish,
    ];

    $reviewCount = 0;
    $approvalCount = 0;
    foreach ($workflow as $mode => $seeds) {
        foreach ($seeds as $wi => $seed) {
            $ctx  = $contractCtx[$seed];
            $cid  = $ctx['id'];
            $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
            $reqMarker = '[DEMO-SEED ' . $seed . ' CR-IA]';
            $reqStatus = $mode === 'Approved' ? 'Completed' : 'InProgress';
            $reqId = ensure_change_request(
                $cid, $ownerAcct, 'InternalApproval', 'Internal', $reqStatus,
                $reqMarker . ' [DEMO] Internal approval workflow for a demonstration contract.',
                ts(shift_date($ctx['spec']['created'], 5), 9, 30),
                $mode === 'Approved' ? $adminAcct : null,
                $mode === 'Approved' ? ts(shift_date($ctx['spec']['created'], 22), 16, 0) : null,
                $mode === 'Approved' ? 'Demo workflow completed: legal review and manager approval satisfied.' : null
            );

            $reviewer = ($wi % 2 === 0) ? $legal1 : $legal2;
            if ($mode === 'Approved') {
                ensure_review($cid, $reqId, $reviewer, 'Approved',
                    ts(shift_date($ctx['spec']['created'], 6), 10, 0),
                    ts(shift_date($ctx['spec']['created'], 9), 14, 30),
                    '[DEMO-SEED ' . $seed . ' RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.');
                $reviewCount++;

                // Four-level demo approval history, all approved.
                for ($lvl = 1; $lvl <= 4; $lvl++) {
                    ensure_approval($cid, $reqId, ($lvl % 2 === 0 ? $mgrAcct : $adminAcct), $lvl, 'Approved',
                        ts(shift_date($ctx['spec']['created'], 9 + $lvl * 2), 11, 0),
                        ts(shift_date($ctx['spec']['created'], 10 + $lvl * 2), 15, 0),
                        '[DEMO-SEED ' . $seed . ' AP-' . $lvl . '] Approval level ' . $lvl
                        . ' recorded in the demonstration workflow.');
                    $approvalCount++;
                }
            } elseif ($mode === 'PendingReview') {
                // Submission opens both conditions at once in the real workflow.
                ensure_review($cid, $reqId, $reviewer, 'Pending',
                    ts(shift_date($ctx['spec']['created'], 5), 9, 30),
                    null,
                    '[DEMO-SEED ' . $seed . ' RV-1] Submitted for legal review; awaiting the reviewer decision.');
                $reviewCount++;

                ensure_approval($cid, $reqId, $mgrAcct, 1, 'Pending',
                    ts(shift_date($ctx['spec']['created'], 5), 9, 30),
                    null,
                    '[DEMO-SEED ' . $seed . ' AP-1] Awaiting manager approval (opened together with the legal review).');
                $approvalCount++;
            } elseif ($mode === 'PendingApproval') {
                ensure_review($cid, $reqId, $reviewer, 'Approved',
                    ts(shift_date($ctx['spec']['created'], 6), 10, 0),
                    ts(shift_date($ctx['spec']['created'], 9), 14, 0),
                    '[DEMO-SEED ' . $seed . ' RV-1] Legal review approved. Awaiting the manager approval level.');
                $reviewCount++;

                ensure_approval($cid, $reqId, $mgrAcct, 1, 'Approved',
                    ts(shift_date($ctx['spec']['created'], 10), 9, 0),
                    ts(shift_date($ctx['spec']['created'], 11), 10, 0),
                    '[DEMO-SEED ' . $seed . ' AP-1] Budget owner approved the demonstration request.');
                ensure_approval($cid, $reqId, $adminAcct, 2, 'Approved',
                    ts(shift_date($ctx['spec']['created'], 12), 9, 0),
                    ts(shift_date($ctx['spec']['created'], 13), 10, 0),
                    '[DEMO-SEED ' . $seed . ' AP-2] Department director approved the demonstration request.');
                ensure_approval($cid, $reqId, $adminAcct, 3, 'Pending',
                    ts(shift_date($ctx['spec']['created'], 14), 9, 0),
                    null,
                    '[DEMO-SEED ' . $seed . ' AP-3] Awaiting final manager approval.');
                $approvalCount += 3;
            } else {
                $isRejectedReview = ($wi % 3 === 1);
                $reviewStatus = $isRejectedReview ? 'Rejected' : 'RevisionRequired';
                $reviewNote = $isRejectedReview
                    ? 'Demo review: the liability cap is not acceptable; request rejected.'
                    : 'Demo review: please clarify the termination and penalty clauses.';
                ensure_review($cid, $reqId, $reviewer, $reviewStatus,
                    ts(shift_date($ctx['spec']['created'], 6), 10, 0),
                    ts(shift_date($ctx['spec']['created'], 8), 16, 0),
                    '[DEMO-SEED ' . $seed . ' RV-' . ($isRejectedReview ? 'RJ' : 'RV') . '] ' . $reviewNote);
                $reviewCount++;

                ensure_approval($cid, $reqId, $mgrAcct, 1, 'Approved',
                    ts(shift_date($ctx['spec']['created'], 10), 9, 0),
                    ts(shift_date($ctx['spec']['created'], 11), 10, 0),
                    '[DEMO-SEED ' . $seed . ' AP-1] Preliminary manager approval recorded.');
                ensure_approval($cid, $reqId, $adminAcct, 2, 'Rejected',
                    ts(shift_date($ctx['spec']['created'], 12), 9, 0),
                    ts(shift_date($ctx['spec']['created'], 13), 10, 0),
                    '[DEMO-SEED ' . $seed . ' AP-2] Final approval withheld pending the revision requested by Legal.');
                $approvalCount += 2;

                if ($wi < 2) {
                    // Older approved cycle, superseded by the revision.
                    ensure_review($cid, $reqId, $reviewer, 'Approved',
                        ts(shift_date($ctx['spec']['created'], 2), 9, 0),
                        ts(shift_date($ctx['spec']['created'], 4), 11, 0),
                        '[DEMO-SEED ' . $seed . ' RV-0] Earlier demo review, superseded by a later revision request.');
                    $reviewCount++;
                }
            }
        }
    }

    // Additional operational change requests on live contracts.
    $changeTypes = ['Supplement', 'Revision', 'ExternalReview'];
    $changeSeeds = array_slice(array_merge($byStatus['Active'] ?? [], $byStatus['Approved'] ?? [], $byStatus['Signed'] ?? []), 0, 12);
    foreach ($changeSeeds as $ci => $seed) {
        $ctx = $contractCtx[$seed];
        $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $status = ['Pending', 'InProgress', 'Completed', 'Cancelled'][$ci % 4];
        $type = $changeTypes[$ci % 3];
        $side = ($ci % 2 === 0) ? 'Counterparty' : 'Internal';
        ensure_change_request(
            $ctx['id'], $ownerAcct, $type, $side, $status,
            '[DEMO-SEED ' . $seed . ' CR-' . ($ci + 1) . '] [DEMO] ' . $type . ' change request created for the demonstration.',
            ts(shift_date($ctx['spec']['start'], 20 + $ci * 4), 10, 0),
            $status === 'Completed' ? $adminAcct : null,
            $status === 'Completed' ? ts(shift_date($ctx['spec']['start'], 26 + $ci * 4), 15, 0) : null,
            $status === 'Completed' ? 'Demo completion: supporting documents received.' : null
        );
    }

    // -- Contract status history -------------------------------------
    $historyCount = 0;
    foreach ($contractCtx as $seed => $ctx) {
        $spec = $ctx['spec'];
        $ownerAcct = $staffAccount[$spec['owner']] ?? $adminAcct;
        $seq = match ($spec['status']) {
            'Draft'             => [null, 'Draft'],
            'PendingReview'     => [null, 'Draft', 'PendingReview'],
            'PendingApproval'   => [null, 'Draft', 'PendingReview', 'PendingApproval'],
            'RevisionRequested' => [null, 'Draft', 'PendingReview', 'PendingApproval', 'RevisionRequested'],
            'Approved'          => [null, 'Draft', 'PendingReview', 'PendingApproval', 'Approved'],
            'Active'            => [null, 'Draft', 'PendingReview', 'PendingApproval', 'Approved', 'Active'],
            'Signed'            => [null, 'Draft', 'PendingReview', 'PendingApproval', 'Approved', 'Active'],
            'Closed'            => [null, 'Draft', 'PendingReview', 'PendingApproval', 'Approved', 'Active', 'Closed'],
            default             => [null, 'Draft'],
        };
        $created = $spec['created'];
        for ($si = 1; $si < count($seq); $si++) {
            $old = $seq[$si - 1];
            $new = $seq[$si];
            $date = shift_date($created, 2 + $si * 3);
            if (strtotime($date) > strtotime(SEED_ANCHOR)) $date = SEED_ANCHOR;
            $actor = in_array($new, ['Approved', 'Active', 'Closed', 'Signed'], true) ? $adminAcct : $ownerAcct;
            ensure_status_history(
                $ctx['id'], $actor, $old, $new,
                '[DEMO-SEED ' . $seed . ' SH-' . $si . '] Demo status transition recorded by the seeder.',
                ts($date, 9 + $si % 8, ($si * 13) % 60)
            );
            $historyCount++;
            q("UPDATE Contract SET UpdatedAt = ? WHERE ContractID = ? AND UpdatedAt < ?",
              [ts($date, 9 + $si % 8, ($si * 13) % 60), $ctx['id'], ts($date, 9 + $si % 8, ($si * 13) % 60)]);
        }
    }

    // -- Notifications (90) ------------------------------------------
    $notifCount = 0;
    $notify = function (int $account, ?int $cid, ?int $reqId, ?int $cpId, string $title,
                        string $message, string $type, bool $read, string $createdAt) use (&$notifCount): void {
        ensure_notification($account, $cid, $reqId, $cpId, $title, $message, $type, $read, $createdAt);
        $notifCount++;
    };

    // Pending manager approval: admin + owner.
    foreach ($pendingApproval as $i => $seed) {
        $ctx = $contractCtx[$seed];
        $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $when = ts(shift_date($ctx['spec']['created'], 14), 9, 0);
        $read = ($i % 2 === 1);
        $notify($adminAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Manager approval required: ' . $ctx['code']),
            'The demonstration contract "' . $ctx['spec']['title_en'] . '" completed legal review and is awaiting final manager approval.',
            'Warning', $read, $when);
        $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Your contract is awaiting manager approval: ' . $ctx['code']),
            'Legal review is complete. The contract remains in Pending Approval for demonstration purposes.',
            'Info', !$read, $when);
    }

    // Revision requested: owner + admin.
    foreach ($revisionContracts as $i => $seed) {
        $ctx = $contractCtx[$seed];
        $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $when = ts(shift_date($ctx['spec']['created'], 9), 14, 0);
        $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Revision requested: ' . $ctx['code']),
            'Legal review returned the demonstration contract for revision. Update the request and resubmit.',
            'Warning', ($i % 2 === 0), $when);
        $notify($adminAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Revision history: ' . $ctx['code']),
            'A demonstration contract has a pending revision request; the workflow history is available on the contract page.',
            'Info', ($i % 2 === 1), $when);
    }

    // Expiring contracts: owner + admin.
    $expiringSeeds = [];
    foreach ($contractCtx as $seed => $ctx) {
        $end = $ctx['spec']['end'];
        if (in_array($ctx['spec']['status'], ['Active', 'Signed'], true)
            && strtotime($end) >= strtotime(SEED_ANCHOR)
            && strtotime($end) <= strtotime(shift_date(SEED_ANCHOR, 30))) {
            $expiringSeeds[] = $seed;
        }
    }
    foreach (array_slice($expiringSeeds, 0, 6) as $i => $seed) {
        $ctx = $contractCtx[$seed];
        $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $when = ts(day_offset(-3), 8, 0);
        $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Contract expiring soon: ' . $ctx['code']),
            'Demonstration contract "' . $ctx['spec']['title_en'] . '" expires on ' . $ctx['spec']['end'] . '.',
            'Warning', $i % 2 === 0, $when);
        $notify($adminAcct, $ctx['id'], null, $ctx['cp_id'],
            demo_title('Expiry review required: ' . $ctx['code']),
            'This demonstration contract is within the 30-day expiry window and needs a renewal decision.',
            'Info', $i % 2 === 1, $when);
    }

    // Proposal decision updates (6).
    $propSeeds = array_slice(array_keys($proposalCtx), 0, 6);
    foreach ($propSeeds as $i => $seed) {
        $pc = $proposalCtx[$seed];
        $ownerAcct = $staffAccount[$pc['plan']['owner']] ?? $adminAcct;
        $notify($ownerAcct, null, null, $cpIds[$pc['plan']['cp']],
            demo_title('Proposal update: ' . $pc['code']),
            'Your demonstration contract request "' . $pc['plan']['title_en'] . '" has a new review decision.',
            'Info', $i % 2 === 0, ts(shift_date($pc['plan']['created'], 7), 11, 0));
    }

    // Counterparty approvals / rejection (8).
    $cpNotifyTargets = [30, 31, 34, 1, 2, 3, 4, 5];
    foreach ($cpNotifyTargets as $i => $cpIdx) {
        $acct = $partners[$cpIdx]['account_id'] ?? null;
        if (!$acct) continue;
        $isRejected = ($cpIdx === 34);
        $notify($acct, null, null, $cpIds[$cpIdx],
            demo_title(($isRejected ? 'Partner profile rejected' : 'Partner profile approved') . ': '
                . 'VNM-DM-' . str_pad((string)$cpIdx, 3, '0', STR_PAD_LEFT)),
            $isRejected
                ? 'The demonstration partner profile was rejected because the fictional licence data was incomplete.'
                : 'The demonstration partner profile was reviewed and approved for use in sample contracts.',
            $isRejected ? 'Warning' : 'Success', $i % 2 === 0, ts(day_offset(-20 + $i * 3), 10, 0));
    }

    // Signing notifications (34). Signer accounts are known from the plan.
    $signingNotify = 0;
    foreach ($contractCtx as $seed => $ctx) {
        $scenario = $ctx['spec']['scenario'] ?? '';
        if ($scenario === '') continue;
        $ownerAcct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $partner = $partners[$ctx['cp']] ?? null;
        if (!$partner) continue;
        $signerAcct = $partner['account_id'];
        $when = ts(shift_date($ctx['spec']['start'], 40), 10, 0);

        if (str_starts_with($scenario, 'signed:')) {
            $notify($signerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Signing completed (demo): ' . $ctx['code']),
                'The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.',
                'Success', ($signingNotify % 2 === 0), $when);
            $signingNotify++;
        } elseif ($scenario === 'pending') {
            $notify($signerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Signing request pending: ' . $ctx['code']),
                'A demonstration signing request is waiting to be sent for confirmation.',
                'Info', false, $when);
            $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Demo signing request created: ' . $ctx['code']),
                'A simulated signing request was created for this contract. No real signature is produced.',
                'Info', true, $when);
            $signingNotify += 2;
        } elseif ($scenario === 'awaiting') {
            $notify($signerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Awaiting your confirmation (demo): ' . $ctx['code']),
                'Please review the document version and confirm the simulated signing request.',
                'Warning', false, $when);
            $signingNotify++;
        } elseif ($scenario === 'rejected') {
            $notify($signerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Signing request rejected (demo): ' . $ctx['code']),
                'The designated signer rejected the demonstration signing request. No signature was produced.',
                'Warning', true, $when);
            $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Signer rejected the demo request: ' . $ctx['code']),
                'The external signer rejected the simulated signing request.',
                'Info', false, $when);
            $signingNotify += 2;
        } elseif ($scenario === 'failed') {
            $notify($ownerAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Demo signing failed: ' . $ctx['code']),
                'The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.',
                'Warning', false, $when);
            $notify($adminAcct, $ctx['id'], null, $ctx['cp_id'],
                demo_title('Signing failure recorded: ' . $ctx['code']),
                'A failed demonstration signing attempt is recorded for review.',
                'Info', true, $when);
            $signingNotify += 2;
        }
    }

    // -- Supplementary audit records ---------------------------------
    $auditCount = 0;
    $auditRows = [];
    $addAudit = function (int $accountId, string $action, string $entity, ?int $entityId,
                          array $details, string $at) use (&$auditRows): void {
        $details['demo'] = true;
        $auditRows[] = [$accountId, $action, $entity, $entityId, json_encode($details, JSON_UNESCAPED_UNICODE), $at];
    };

    $seeds = array_keys($contractCtx);
    $propSeedList = array_keys($proposalCtx);
    for ($i = 0; $i < 2; $i++) {
        $seed = $seeds[$i];
        $ctx = $contractCtx[$seed];
        $acct = $staffAccount[$ctx['spec']['owner']] ?? $adminAcct;
        $addAudit($acct, $i % 2 === 0 ? 'CREATE' : 'SUBMIT_REVIEW', 'Contract', $ctx['id'],
            ['seed_key' => 'AUD-C-' . $i, 'contractCode' => $ctx['code'], 'status' => $ctx['spec']['status']],
            ts(shift_date($ctx['spec']['created'], 1 + $i % 4), 9 + $i % 7, 15));
    }
    for ($i = 0; $i < 2; $i++) {
        $seed = $propSeedList[$i];
        $pc = $proposalCtx[$seed];
        $acct = ($i % 2 === 0) ? $people['adm']['account_id'] : $partners[$pc['plan']['cp']]['account_id'];
        $addAudit($acct, 'PROPOSAL_DECISION', 'ContractProposal', $pc['id'],
            ['seed_key' => 'AUD-P-' . $i, 'proposalCode' => $pc['code'], 'decision' => $pc['plan']['status']],
            ts(shift_date($pc['plan']['created'], 5 + $i % 4), 10 + $i % 6, 20));
    }
    $docRows = rows("SELECT d.DocumentID, d.ContractID, d.DocumentName, c.ContractCode, c.OwnerStaffID
                     FROM Document d JOIN Contract c ON c.ContractID = d.ContractID
                     WHERE d.DocumentName LIKE '[DEMO]%' ORDER BY d.DocumentID LIMIT 5");
    foreach ($docRows as $i => $doc) {
        $acct = $staffAccount[$doc['OwnerStaffID']] ?? $adminAcct;
        $addAudit($acct, 'UPLOAD_VERSION', 'Document', (int)$doc['DocumentID'],
            ['seed_key' => 'AUD-D-' . $i, 'contractCode' => $doc['ContractCode'], 'document' => $doc['DocumentName']],
            ts(day_offset(-30 + $i * 2), 14, 10));
    }
    for ($i = 0; $i < 8; $i++) {
        $seed = $seeds[$i];
        $ctx = $contractCtx[$seed];
        $addAudit(($i % 2 === 0) ? $legal1 : $mgrAcct,
            $i % 2 === 0 ? 'REVIEW_APPROVED' : 'APPROVAL_APPROVED', 'Contract', $ctx['id'],
            ['seed_key' => 'AUD-W-' . $i, 'contractCode' => $ctx['code']],
            ts(shift_date($ctx['spec']['created'], 9 + $i % 5), 11 + $i % 6, 25));
    }
    $cpDemo = rows("SELECT CounterpartyID, CounterpartyCode, CompanyName, ApprovalStatus FROM Counterparty
                    WHERE CounterpartyCode LIKE 'VNM-DM-%' ORDER BY CounterpartyID LIMIT 6");
    foreach ($cpDemo as $i => $cp) {
        $addAudit($adminAcct, $cp['ApprovalStatus'] === 'Rejected' ? 'REJECT_COUNTERPARTY' : 'APPROVE_COUNTERPARTY',
            'Counterparty', (int)$cp['CounterpartyID'],
            ['seed_key' => 'AUD-CP-' . $i, 'code' => $cp['CounterpartyCode'], 'name' => $cp['CompanyName']],
            ts(day_offset(-40 + $i * 4), 10, 30));
    }
    foreach (array_slice($expiringSeeds, 0, 5) as $i => $seed) {
        $ctx = $contractCtx[$seed];
        $addAudit($adminAcct, 'EXPIRY_ALERT', 'Contract', $ctx['id'],
            ['seed_key' => 'AUD-X-' . $i, 'contractCode' => $ctx['code'], 'endDate' => $ctx['spec']['end']],
            ts(day_offset(-2 - $i), 8, 5));
    }
    foreach (array_slice($seeds, 0, 5) as $i => $seed) {
        $ctx = $contractCtx[$seed];
        $addAudit($adminAcct, 'SET_ACTIVE', 'Contract', $ctx['id'],
            ['seed_key' => 'AUD-A-' . $i, 'contractCode' => $ctx['code']],
            ts(shift_date($ctx['spec']['start'], 0), 9, 45));
    }
    usort($auditRows, fn($a, $b) => strcmp($a[5], $b[5]));
    foreach ($auditRows as $ar) {
        $seedKey = null;
        $d = json_decode($ar[4], true);
        $seedKey = $d['seed_key'] ?? null;
        if ($seedKey && one("SELECT 1 FROM AuditLog WHERE Details LIKE ? LIMIT 1", ['%"seed_key":"' . $seedKey . '"%'])) {
            continue;
        }
        q("INSERT INTO AuditLog (AccountID, Action, EntityName, EntityID, Details, IPAddress, CreatedAt)
           VALUES (?, ?, ?, ?, ?, '127.0.0.1', ?)",
          [$ar[0], $ar[1], $ar[2], $ar[3], $ar[4], $ar[5]]);
        $auditCount++;
    }

    // -- Demo accounts: recent logins ---------------------------------
    $demoAccountIds = array_column($people, 'account_id');
    foreach ($partners as $p) { $demoAccountIds[] = $p['account_id']; }
    if ($demoAccountIds) {
        $in = implode(',', array_fill(0, count($demoAccountIds), '?'));
        q("UPDATE Account SET LastLoginAt = ? WHERE AccountID IN ($in)",
          array_merge([ts(day_offset(-1), 8, 45)], $demoAccountIds));
    }

    return [
        'people'       => $people,
        'partners'     => $partners,
        'cp'           => $cpIds,
        'proposals'    => $proposalCtx,
        'contracts'    => $contractCtx,
        'certs'        => $certIds,
        'expiring'     => $expiringSeeds,
        'counts'       => [
            'documents' => $docCount, 'versions' => $verCount,
            'reviews' => $reviewCount, 'approvals' => $approvalCount,
            'history' => $historyCount, 'notifications' => $notifCount,
            'audit' => $auditCount, 'backfilled_files' => count($backfilled),
        ],
    ];
}

// ---------------------------------------------------------------------------
// Demo signing workflow (uses the real simulation service)
// ---------------------------------------------------------------------------
function cli_user(array $u, string $role, string $staffId = ''): array {
    return [
        'id'          => (int)($u['account_id'] ?? 0),
        'account_id'  => (int)($u['account_id'] ?? 0),
        'staff_id'    => $staffId,
        'name'        => (string)($u['name'] ?? $u['email'] ?? 'Demo user'),
        'email'       => (string)($u['email'] ?? ''),
        'role'        => $role,
        'role_name'   => $role === 'admin' ? 'Manager/Admin' : ($role === 'staff' ? 'Staff' : 'External'),
        'dept'        => '',
        'position'    => (string)($u['position'] ?? $u['title'] ?? ''),
        'initials'    => 'DM',
        'is_internal' => $role !== 'external',
    ];
}

function act_as(array $user): void {
    $_SESSION['user_id']       = $user['id'];
    $_SESSION['account_id']    = $user['account_id'];
    $_SESSION['staff_id']      = $user['staff_id'];
    $_SESSION['user_name']     = $user['name'];
    $_SESSION['user_email']    = $user['email'];
    $_SESSION['user_role']     = $user['role'];
    $_SESSION['user_role_name']= $user['role_name'];
    $_SESSION['user_dept']     = $user['dept'];
    $_SESSION['user_position'] = $user['position'];
    $_SESSION['user_initials'] = $user['initials'];
    $_SESSION['is_internal']   = $user['is_internal'];
}

function backdate_signing_audit(int $requestId, string $createdAt, ?string $sentAt, ?string $completedAt): void {
    $rows = rows(
        "SELECT AuditLogID, Action, Details FROM AuditLog
         WHERE EntityName = 'DigitalSigningRequest' AND EntityID = ?",
        [$requestId]
    );
    foreach ($rows as $r) {
        $at = match ((string)$r['Action']) {
            'SIGNING_REQUEST_CREATED' => $createdAt,
            'SIGNING_REQUEST_SENT'    => $sentAt ?? $createdAt,
            default                   => $completedAt ?? $sentAt ?? $createdAt,
        };
        $details = json_decode((string)($r['Details'] ?? 'null'), true);
        if (!is_array($details)) $details = [];
        $details['demo'] = true;
        q("UPDATE AuditLog SET CreatedAt = ?, Details = ? WHERE AuditLogID = ?",
          [$at, json_encode($details, JSON_UNESCAPED_UNICODE), (int)$r['AuditLogID']]);
    }
}

function rewrite_signing_artifact(int $requestId, string $signedAt): void {
    $record = row("SELECT * FROM DigitalSigningRecord WHERE RequestID = ?", [$requestId]);
    if (!$record) return;
    $request = DigitalSignatureModel::getRequest($requestId);
    if (!$request) return;
    $cert = DigitalSignatureModel::getCertificate((int)$record['CertificateID']);
    if (!$cert) return;

    $rel = ltrim((string)$record['ArtifactPath'], '/');
    if ($rel === '' || str_contains($rel, '..')) return;
    $abs = BASE_PATH . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $rel);
    $dir = dirname($abs);
    if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) return;

    $blocks = [
        ['text' => 'VINAMILK', 'size' => 15, 'align' => 'center', 'gap' => 0],
        ['text' => 'DEMO DIGITAL SIGNING CERTIFICATE', 'size' => 12.5, 'align' => 'center', 'gap' => 2],
        ['text' => 'DEMO – NOT LEGALLY VALID', 'size' => 11, 'align' => 'center', 'gap' => 3, 'gray' => 0.25],
        ['text' => 'This document is a simulation artifact produced by a training/demo environment. '
                 . 'It is not a legally valid electronic signature and must not be used as proof of signing.',
         'size' => 9, 'gap' => 10, 'gray' => 0.35],
        ['text' => 'SIGNING REQUEST', 'size' => 11, 'gap' => 12],
        ['text' => 'Request ID: ' . $request['RequestCode'], 'size' => 10, 'gap' => 2],
        ['text' => 'Request status: Signed (Demo)', 'size' => 10, 'gap' => 2],
        ['text' => 'CONTRACT', 'size' => 11, 'gap' => 12],
        ['text' => 'Contract code: ' . $request['ContractCode'], 'size' => 10, 'gap' => 2],
        ['text' => 'Contract title: ' . $request['ContractTitle'], 'size' => 10, 'gap' => 2],
        ['text' => 'Signed version: v' . (int)$request['VersionNumber'], 'size' => 10, 'gap' => 2],
        ['text' => 'Counterparty: ' . $request['CounterpartyName'], 'size' => 10, 'gap' => 2],
        ['text' => 'SIGNATURE INFORMATION', 'size' => 11, 'gap' => 12],
        ['text' => 'Signer: ' . $request['SignerName'], 'size' => 10, 'gap' => 2],
        ['text' => 'Signer party: ' . ($request['SignerParty'] === 'external' ? 'External (Counterparty)' : 'Internal (Vinamilk)'), 'size' => 10, 'gap' => 2],
        ['text' => 'Signing time: ' . $signedAt, 'size' => 10, 'gap' => 2],
        ['text' => 'Certificate alias: ' . $cert['CertificateAlias'] . ' (DEMO)', 'size' => 10, 'gap' => 2],
        ['text' => 'Certificate serial: ' . $cert['SerialNumber'], 'size' => 10, 'gap' => 2],
        ['text' => 'Provider: ' . ($cert['ProviderName'] ?? 'Demo provider') . ' (simulated, no live CA connection)', 'size' => 10, 'gap' => 2],
        ['text' => 'INTEGRITY', 'size' => 11, 'gap' => 12],
        ['text' => 'Hash algorithm: SHA-256', 'size' => 10, 'gap' => 2],
        ['text' => 'Document hash: ' . $request['DocumentHash'], 'size' => 9, 'gap' => 2, 'wrap' => true],
        ['text' => 'Simulated signature value: ' . $record['SignatureValue'], 'size' => 9, 'gap' => 2, 'wrap' => true],
        ['text' => 'Verification result at signing time: Integrity Verified (Demo)', 'size' => 10, 'gap' => 2],
        ['text' => 'The original contract document is stored separately and was not modified.', 'size' => 9, 'gap' => 14, 'gray' => 0.35],
    ];
    $pdf = new UnicodePdf();
    $bytes = $pdf->render($blocks, [
        'code'         => $request['RequestCode'],
        'title'        => 'Demo digital signing certificate ' . $request['RequestCode'],
        'author'       => 'Vinamilk CLM (Demo)',
        'subject'      => 'Simulated digital signature - not legally valid',
        'footer_label' => 'DEMO – NOT LEGALLY VALID',
        'watermark'    => DigitalSignatureSimulationService::DEMO_WATERMARK,
        'watermark_gray' => 0.86,
    ]);
    if (file_put_contents($abs, $bytes) !== false) {
        $newHash = hash_file('sha256', $abs);
        if ($newHash !== false) {
            q("UPDATE DigitalSigningRecord SET ArtifactHash = ? WHERE RecordID = ?", [$newHash, (int)$record['RecordID']]);
        }
        remember_file($abs);
    }
}

function backdate_signing_request(int $requestId, string $createdAt, ?string $sentAt, ?string $completedAt): void {
    q("UPDATE DigitalSigningRequest
          SET CreatedAt = ?, UpdatedAt = ?, ConfirmedAt = ?, CompletedAt = ?
        WHERE RequestID = ?",
      [$createdAt, $completedAt ?? $sentAt ?? $createdAt,
       $completedAt !== null ? ts(substr($completedAt, 0, 10), 10, 30) : null,
       $completedAt, $requestId]);

    $record = row("SELECT RecordID FROM DigitalSigningRecord WHERE RequestID = ?", [$requestId]);
    if ($record && $completedAt !== null) {
        q("UPDATE DigitalSigningRecord SET SignedAt = ?, VerifiedAt = ? WHERE RecordID = ?",
          [$completedAt, $completedAt, (int)$record['RecordID']]);
        rewrite_signing_artifact($requestId, $completedAt);
    }
    backdate_signing_audit($requestId, $createdAt, $sentAt, $completedAt);
}

function seed_demo_signing(array $ctx): array {
    $contracts = $ctx['contracts'];
    $partners  = $ctx['partners'];
    $certs     = $ctx['certs'];
    $people    = $ctx['people'];
    $adminId   = $people['adm']['account_id'];
    $mgrId     = $people['mgr']['account_id'];

    $adminUser = cli_user($people['adm'], 'admin', $people['adm']['staff']);
    $mgrUser   = cli_user($people['mgr'], 'admin', $people['mgr']['staff']);
    $adminArray = ['account_id' => $adminId, 'staff_id' => $people['adm']['staff'], 'role' => 'admin',
                   'id' => $adminId, 'name' => $people['adm']['name'], 'email' => $people['adm']['email']];

    $partnerUser = function (int $cp) use ($partners): array {
        $p = $partners[$cp];
        return cli_user($p, 'external', '');
    };
    $partnerCert = [1 => 'p1', 2 => 'p2', 3 => 'p3', 4 => 'p4', 5 => 'shared', 6 => 'shared', 7 => 'shared', 8 => 'shared'];

    $plan = [];
    foreach ($contracts as $seed => $ctxC) {
        $scenario = $ctxC['spec']['scenario'] ?? '';
        if (!str_starts_with($scenario, 'signed:')) continue;
        $n = (int)substr($scenario, 7);
        $cp = $ctxC['cp'];
        $signers = [['kind' => 'external', 'acct' => $partners[$cp]['account_id'], 'cert' => $partnerCert[$cp]]];
        if ($n <= 4) {
            $signers[] = ['kind' => 'admin', 'acct' => $adminId, 'cert' => 'adm'];
            $signers[] = ['kind' => 'manager', 'acct' => $mgrId, 'cert' => 'mgr'];
        } elseif ($n <= 6) {
            $signers[] = ['kind' => 'admin', 'acct' => $adminId, 'cert' => 'adm'];
        }
        foreach ($signers as $si => $s) {
            $plan[] = [
                'seed' => $seed, 'mode' => 'signed', 'cp' => $cp,
                'signer' => $s['acct'], 'kind' => $s['kind'], 'cert' => $s['cert'],
                'order' => count($plan),
            ];
        }
    }
    foreach ($contracts as $seed => $ctxC) {
        $scenario = $ctxC['spec']['scenario'] ?? '';
        if (!in_array($scenario, ['pending', 'awaiting', 'rejected', 'failed'], true)) continue;
        $cp = $ctxC['cp'];
        $certKey = $scenario === 'failed' ? 'revoked' : $partnerCert[$cp];
        $plan[] = [
            'seed' => $seed, 'mode' => $scenario, 'cp' => $cp,
            'signer' => $partners[$cp]['account_id'], 'kind' => 'external',
            'cert' => $certKey, 'order' => count($plan),
        ];
    }

    $result = ['requests' => 0, 'signed' => 0, 'records' => 0, 'rejected' => 0, 'failed' => 0,
               'pending' => 0, 'awaiting' => 0, 'skipped' => 0, 'errors' => []];
    $signedDates = [];

    foreach ($plan as $item) {
        $seed = $item['seed'];
        $contractId = $contracts[$seed]['id'];
        $signerId = (int)$item['signer'];
        $certId = $certs[$item['cert']] ?? null;
        if (!$certId) { $result['errors'][] = "Missing demo certificate for {$seed}"; continue; }

        $existing = row(
            "SELECT RequestID, Status FROM DigitalSigningRequest WHERE ContractID = ? AND SignerAccountID = ? LIMIT 1",
            [$contractId, $signerId]
        );
        if ($existing) { $result['skipped']++; continue; }

        $idx = (int)$item['order'];
        switch ($item['mode']) {
            case 'pending':
                $created = day_offset(-(2 + $idx % 4));
                $sent = null; $completed = null;
                break;
            case 'awaiting':
                $created = day_offset(-(4 + $idx % 3));
                $sent = shift_date($created, 1); $completed = null;
                break;
            case 'rejected':
                $created = day_offset(-(26 + $idx % 5));
                $sent = shift_date($created, 1);
                $completed = shift_date($created, 5);
                break;
            case 'failed':
                $created = day_offset(-(38 + $idx % 4));
                $sent = shift_date($created, 1);
                $completed = shift_date($created, 6);
                break;
            default: // signed
                $completed = day_offset(-(20 + $idx * 9));
                $created = shift_date($completed, -4);
                $sent = shift_date($created, 1);
        }

        try {
            // Create as the demo administrator (requested-by field).
            act_as($adminUser);
            $requestId = DigitalSignatureSimulationService::createRequest($contractId, $signerId, (int)$certId, $adminArray);
            $result['requests']++;

            if ($item['mode'] === 'pending') {
                backdate_signing_request($requestId, ts($created, 9, 15), null, null);
                $result['pending']++;
                continue;
            }

            act_as($adminUser);
            DigitalSignatureSimulationService::sendForConfirmation($requestId, $adminArray);

            if ($item['mode'] === 'awaiting') {
                backdate_signing_request($requestId, ts($created, 9, 15), ts($sent, 10, 20), null);
                $result['awaiting']++;
                continue;
            }

            $signerUser = $item['kind'] === 'external'
                ? $partnerUser($item['cp'])
                : ($item['kind'] === 'manager' ? $mgrUser : $adminUser);
            $signerArr = [
                'account_id' => $signerId,
                'staff_id'   => $item['kind'] === 'external' ? '' : ($item['kind'] === 'manager' ? $people['mgr']['staff'] : $people['adm']['staff']),
                'role'       => $item['kind'] === 'external' ? 'external' : 'admin',
            ];

            if ($item['mode'] === 'signed') {
                act_as($signerUser);
                $res = DigitalSignatureSimulationService::confirmAndSimulate($requestId, $signerArr, true,
                    'Demo: signer reviewed the exact document version and consented to the simulated signing.');
                if (($res['signed'] ?? false) === true) {
                    $completedAt = ts($completed, 14, 30);
                    backdate_signing_request($requestId, ts($created, 9, 15), ts($sent, 10, 20), $completedAt);
                    $result['signed']++;
                    $result['records']++;
                    $signedDates[$seed] = $completedAt;
                } else {
                    $result['errors'][] = "{$seed}: simulated signing failed: " . ($res['reason'] ?? 'unknown');
                }
            } elseif ($item['mode'] === 'rejected') {
                act_as($signerUser);
                DigitalSignatureSimulationService::rejectRequest($requestId, $signerArr,
                    'Demo: the counterparty declined the simulated signing request.');
                backdate_signing_request($requestId, ts($created, 9, 15), ts($sent, 10, 20), ts($completed, 11, 0));
                $result['rejected']++;
            } elseif ($item['mode'] === 'failed') {
                // Revoke the dedicated demo certificate after the request was
                // created, so confirmation fails the simulation honestly.
                q("UPDATE DigitalSignatureCertificate
                      SET Status = 'Revoked', RevokedAt = ?, RevocationReason = 'Demo scenario: certificate revoked before confirmation.'
                    WHERE CertificateID = ?",
                  [ts(shift_date($completed, -1), 9, 0), (int)$certId]);
                act_as($signerUser);
                $res = DigitalSignatureSimulationService::confirmAndSimulate($requestId, $signerArr, true,
                    'Demo: confirmation attempted with a revoked certificate.');
                backdate_signing_request($requestId, ts($created, 9, 15), ts($sent, 10, 20), ts($completed, 12, 0));
                $result['failed']++;
                if (($res['status'] ?? '') !== 'Failed') {
                    $result['errors'][] = "{$seed}: expected a Failed signing state.";
                }
            }
        } catch (Throwable $e) {
            $result['errors'][] = "{$seed}: " . $e->getMessage();
        }
    }

    // Finalise signed contracts (Status = Signed) once a completed record exists.
    $finalised = 0;
    foreach ($signedDates as $seed => $at) {
        $ctxC = $contracts[$seed];
        $cid = $ctxC['id'];
        $hasRecord = one(
            "SELECT 1 FROM DigitalSigningRecord r JOIN DigitalSigningRequest q ON q.RequestID = r.RequestID
             WHERE q.ContractID = ? LIMIT 1", [$cid]
        );
        if (!$hasRecord) continue;

        $marker = '[DEMO-SEED ' . $seed . ' SH-SIGNED]';
        if (!one("SELECT 1 FROM StatusHistory WHERE ContractID = ? AND ChangeReason LIKE CONCAT(?, '%')", [$cid, $marker])) {
            q("INSERT INTO StatusHistory (ContractID, ChangedBy, OldStatus, NewStatus, ChangeReason, ChangedAt)
               VALUES (?, ?, 'Active', 'Signed', ?, ?)",
              [$cid, $adminId, $marker . ' Demo signing workflow completed (not legally valid).', $at]);
        }
        q("UPDATE Contract SET Status = 'Signed', UpdatedAt = ? WHERE ContractID = ?", [$at, $cid]);

        $seedKey = 'AUD-SIGN-' . $seed;
        if (!one("SELECT 1 FROM AuditLog WHERE Details LIKE ? LIMIT 1", ['%"seed_key":"' . $seedKey . '"%'])) {
            q("INSERT INTO AuditLog (AccountID, Action, EntityName, EntityID, Details, IPAddress, CreatedAt)
               VALUES (?, 'SIGNING_COMPLETED', 'Contract', ?, ?, '127.0.0.1', ?)",
              [$adminId, $cid, json_encode([
                  'seed_key' => $seedKey, 'demo' => true, 'contractCode' => $ctxC['code'],
                  'note' => 'All signatures are simulated demo records and are not legally valid.',
              ], JSON_UNESCAPED_UNICODE), $at]);
        }
        $finalised++;
    }
    $result['finalised_contracts'] = $finalised;
    return $result;
}

// ---------------------------------------------------------------------------
// Reset demo data only
// ---------------------------------------------------------------------------
function in_clause(array $items): string {
    return implode(',', array_fill(0, max(1, count($items)), '?'));
}

function reset_demo_data(): array {
    $db = get_db();
    $deleted = [];
    $exec = function (string $sql, array $params, string $label) use (&$deleted): void {
        $stmt = q($sql, $params);
        $n = $stmt->rowCount();
        if ($n > 0) $deleted[$label] = ($deleted[$label] ?? 0) + $n;
    };

    $demoAccounts = rows("SELECT AccountID FROM Account
                          WHERE Email LIKE '%@demo.vinamilk.example' OR Email LIKE '%@demo.partner.example'");
    $accountIds = array_map(fn($r) => (int)$r['AccountID'], $demoAccounts);
    $demoContracts = rows("SELECT ContractID FROM Contract
                           WHERE Summary LIKE '[DEMO-SEED %' OR CounterpartyID IN
                             (SELECT CounterpartyID FROM Counterparty WHERE CounterpartyCode LIKE 'VNM-DM-%')");
    $contractIds = array_map(fn($r) => (int)$r['ContractID'], $demoContracts);
    $demoProposals = rows("SELECT ProposalID FROM ContractProposal WHERE Summary LIKE '[DEMO-SEED %'");
    $proposalIds = array_map(fn($r) => (int)$r['ProposalID'], $demoProposals);
    $demoRequests = $contractIds
        ? rows("SELECT RequestID FROM DigitalSigningRequest WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds)
        : [];
    $requestIds = array_map(fn($r) => (int)$r['RequestID'], $demoRequests);
    $demoDocs = $contractIds
        ? rows("SELECT DocumentID FROM Document WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds)
        : [];
    $docIds = array_map(fn($r) => (int)$r['DocumentID'], $demoDocs);

    $db->beginTransaction();
    try {
        if ($requestIds) {
            $exec("DELETE FROM DigitalSigningRecord WHERE RequestID IN (" . in_clause($requestIds) . ")", $requestIds, 'signing_records');
            $exec("DELETE FROM DigitalSigningRequest WHERE RequestID IN (" . in_clause($requestIds) . ")", $requestIds, 'signing_requests');
        }
        if ($contractIds) {
            $exec("DELETE FROM DigitalSigningRequest WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'signing_requests');
        }
        $exec("DELETE FROM DigitalSignatureCertificate WHERE SerialNumber LIKE 'DEMO-SEED-%'", [], 'certificates');

        if ($accountIds) {
            $exec("DELETE FROM Notification WHERE AccountID IN (" . in_clause($accountIds) . ")", $accountIds, 'notifications');
        }
        if ($contractIds) {
            $exec("DELETE FROM Notification WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'notifications');
            $exec("DELETE FROM Review WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'reviews');
            $exec("DELETE FROM Approval WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'approvals');
            $exec("DELETE FROM ContractRequest WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'change_requests');
            $exec("DELETE FROM StatusHistory WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'status_history');
            if ($docIds) {
                $exec("DELETE FROM ContractVersion WHERE DocumentID IN (" . in_clause($docIds) . ")", $docIds, 'versions');
            }
            $exec("DELETE FROM Document WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'documents');
        }
        if ($proposalIds) {
            $exec("DELETE FROM ContractProposalEvent WHERE ProposalID IN (" . in_clause($proposalIds) . ")", $proposalIds, 'proposal_events');
            $exec("DELETE FROM ContractProposal WHERE ProposalID IN (" . in_clause($proposalIds) . ")", $proposalIds, 'proposals');
        }
        // Audit rows created by this seeder (demo actors / demo signing requests).
        if ($accountIds) {
            $exec("DELETE FROM AuditLog WHERE AccountID IN (" . in_clause($accountIds) . ")", $accountIds, 'audit');
        }
        if ($requestIds) {
            $exec("DELETE FROM AuditLog WHERE EntityName = 'DigitalSigningRequest' AND EntityID IN ("
                  . in_clause($requestIds) . ")", $requestIds, 'audit');
        }
        $exec("DELETE FROM AuditLog WHERE Action = 'DEMO_SEED_COMPLETED' AND EntityName = 'DemoSeed'", [], 'audit');

        if ($contractIds) {
            $exec("DELETE FROM Contract WHERE ContractID IN (" . in_clause($contractIds) . ")", $contractIds, 'contracts');
        }
        if ($accountIds) {
            $exec("DELETE FROM Contact WHERE AccountID IN (" . in_clause($accountIds) . ")", $accountIds, 'contacts');
        }
        // Counterparty.ProposedBy references Staff, so counterparties must go first.
        $exec("DELETE FROM Counterparty WHERE CounterpartyCode LIKE 'VNM-DM-%'", [], 'counterparties');
        $exec("DELETE FROM Staff WHERE StaffID LIKE 'DM-%'", [], 'staff');
        if ($accountIds) {
            $exec("DELETE FROM Account WHERE AccountID IN (" . in_clause($accountIds) . ")", $accountIds, 'accounts');
        }

        // Remove the demo departments only when nothing references them.
        foreach (array_keys(demo_departments()) as $name) {
            $deptId = one("SELECT DepartmentID FROM Department WHERE DepartmentName = ?", [$name]);
            if (!$deptId) continue;
            $used = one("SELECT (SELECT COUNT(*) FROM Staff WHERE DepartmentID = ?)
                              + (SELECT COUNT(*) FROM Contract WHERE DepartmentID = ?)
                              + (SELECT COUNT(*) FROM ContractProposal WHERE DepartmentID = ?)", [$deptId, $deptId, $deptId]);
            if ((int)$used === 0) {
                $exec("DELETE FROM Department WHERE DepartmentID = ?", [$deptId], 'departments');
            }
        }

        $db->commit();
    } catch (Throwable $e) {
        if ($db->inTransaction()) $db->rollBack();
        throw $e;
    }

    // Files: manifest first, then the dedicated demo tree.
    $manifest = manifest_read();
    $filesDeleted = 0;
    foreach (($manifest['files'] ?? []) as $abs) {
        if (is_string($abs) && is_file($abs)) {
            @unlink($abs);
            $filesDeleted++;
        }
    }
    $tree = DEMO_STORAGE_ABS . DIRECTORY_SEPARATOR . 'contracts';
    if (is_dir($tree)) {
        $it = new RecursiveIteratorIterator(
            new RecursiveDirectoryIterator($tree, FilesystemIterator::SKIP_DOTS),
            RecursiveIteratorIterator::CHILD_FIRST
        );
        foreach ($it as $f) {
            if ($f->isDir()) @rmdir($f->getPathname()); else @unlink($f->getPathname());
        }
        @rmdir($tree);
    }
    if (is_file(DEMO_MANIFEST)) @unlink(DEMO_MANIFEST);

    return $deleted + ['files' => $filesDeleted];
}

// ---------------------------------------------------------------------------
// Backup
// ---------------------------------------------------------------------------
function backup_database(): ?string {
    $dir = DEMO_STORAGE_ABS . DIRECTORY_SEPARATOR . 'backups';
    if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
        say('WARNING: cannot create backup directory; continuing without a backup.');
        return null;
    }
    $file = $dir . DIRECTORY_SEPARATOR . 'vinamilk_clm_pre_demo_' . date('Ymd_His') . '.sql';
    $candidates = ['C:/xampp_new/mysql/bin/mysqldump.exe', 'mysqldump'];
    $dump = null;
    foreach ($candidates as $c) {
        if ($c === 'mysqldump' || is_file($c)) { $dump = $c; break; }
    }
    $cmd = escapeshellarg($dump)
         . ' --single-transaction --skip-lock-tables --default-character-set=utf8mb4'
         . ' -h' . escapeshellarg(DB_HOST) . ' -P' . escapeshellarg((string)DB_PORT)
         . ' -u' . escapeshellarg(DB_USER)
         . (DB_PASS !== '' ? ' -p' . escapeshellarg(DB_PASS) : '')
         . ' ' . escapeshellarg(DB_NAME)
         . ' > ' . escapeshellarg($file) . ' 2>&1';
    $out = [];
    $code = 0;
    @exec($cmd, $out, $code);
    if ($code !== 0 || !is_file($file) || filesize($file) < 1024) {
        say('WARNING: database backup failed (mysqldump exit ' . $code . '). Continuing anyway.');
        if (is_file($file)) @unlink($file);
        return null;
    }
    say('Database backup: ' . $file . ' (' . number_format(filesize($file)) . ' bytes)');
    return $file;
}

// ---------------------------------------------------------------------------
// Marker
// ---------------------------------------------------------------------------
function seed_marker_exists(): bool {
    return (bool)one("SELECT 1 FROM AuditLog WHERE Action = 'DEMO_SEED_COMPLETED' AND EntityName = 'DemoSeed' LIMIT 1");
}

function write_seed_marker(array $ctx, array $core, array $signing): void {
    if (seed_marker_exists()) return;
    $adminId = $ctx['people']['adm']['account_id'];
    q("INSERT INTO AuditLog (AccountID, Action, EntityName, EntityID, Details, IPAddress, CreatedAt)
       VALUES (?, 'DEMO_SEED_COMPLETED', 'DemoSeed', NULL, ?, '127.0.0.1', NOW())",
      [$adminId, json_encode([
          'demo' => true,
          'seed_version' => 1,
          'anchor' => SEED_ANCHOR,
          'core' => $core,
          'signing' => $signing,
          'note' => 'All seeded records are fictional demonstration data.',
      ], JSON_UNESCAPED_UNICODE)]);
}

// ---------------------------------------------------------------------------
// Plan summary (dry-run)
// ---------------------------------------------------------------------------
function print_plan_summary(): void {
    $proposals = build_proposal_plans();
    $specs = build_contract_specs($proposals);
    $mainDocs = count($specs);
    $extra = 0;
    foreach ($specs as $s) {
        if (in_array($s['status'], ['Approved', 'Active', 'Signed', 'Closed'], true)) $extra++;
        if (in_array($s['status'], ['Active', 'Signed'], true)) $extra++;
        if ($s['status'] === 'PendingApproval') $extra++;
    }
    say('PLANNED NEW DEMO DATA');
    say('  departments ............ +4 (total 7 with existing)');
    say('  internal demo users .... 14 (2 admin/manager + 12 staff)');
    say('  external partner users . 8');
    say('  counterparties ......... 34 (total 47 with existing)');
    say('  contract proposals ..... ' . count($proposals));
    say('  official contracts ..... ' . count($specs));
    say('  documents .............. ~' . ($mainDocs + $extra) . ' (+ versions and real PDF files)');
    say('  legal reviews .......... 33');
    say('  approval records ....... 94');
    say('  change requests ........ 43 (31 internal-approval + 12 operational)');
    say('  demo certificates ...... 9');
    say('  signing requests ....... 28 (18 completed, 4 pending, 4 awaiting, 1 rejected, 1 failed)');
    say('  signing records ........ 18');
    say('  notifications .......... 90');
    say('  supplementary audit .... 36 (+ workflow audit rows)');
    say('');
    say('All records are fictional and labelled as demonstration data.');
}

// ---------------------------------------------------------------------------
// CLI entry point
// ---------------------------------------------------------------------------
$args    = array_slice($argv, 1);
$dryRun  = in_array('--dry-run', $args, true);
$reset   = in_array('--reset', $args, true);
$force   = in_array('--force', $args, true);

say('=== Vinamilk CLM — Enterprise Demonstration Dataset Seeder ===');
say('Database : ' . DB_NAME . ' @ ' . DB_HOST . ':' . DB_PORT);
say('Anchor   : ' . SEED_ANCHOR . ' (deterministic demo timeline)');
say('');

try {
    $db = get_db();
    $currentDb = (string)$db->query('SELECT DATABASE()')->fetchColumn();
    if ($currentDb !== DB_NAME) {
        fail("Connected database '{$currentDb}' does not match expected '" . DB_NAME . "'.");
    }
} catch (Throwable $e) {
    fail('Database connection failed: ' . $e->getMessage());
}

if ($dryRun) {
    print_plan_summary();
    say('CURRENT ROW COUNTS');
    foreach ([
        'Account' => 'Account', 'Staff' => 'Staff', 'Counterparty' => 'Counterparty',
        'Contract' => 'Contract', 'ContractProposal' => 'ContractProposal',
        'ContractRequest' => 'ContractRequest', 'Document' => 'Document',
        'ContractVersion' => 'ContractVersion', 'Review' => 'Review', 'Approval' => 'Approval',
        'Notification' => 'Notification', 'AuditLog' => 'AuditLog',
        'DigitalSignatureCertificate' => 'DigitalSignatureCertificate',
        'DigitalSigningRequest' => 'DigitalSigningRequest', 'DigitalSigningRecord' => 'DigitalSigningRecord',
    ] as $label => $table) {
        printf("  %-30s %d\n", $label, (int)one("SELECT COUNT(*) FROM {$table}"));
    }
    say('');
    say('DRY RUN — no changes were written.');
    exit(0);
}

if ($reset) {
    say('RESET: removing demonstration data only (existing records are untouched).');
    backup_database();
    try {
        $deleted = reset_demo_data();
    } catch (Throwable $e) {
        fail('Reset failed: ' . $e->getMessage());
    }
    say('');
    if (!$deleted) {
        say('Nothing to remove — the demo dataset is not present.');
    } else {
        foreach ($deleted as $label => $count) {
            printf("  %-24s %d\n", $label, $count);
        }
    }
    say('');
    say('Demo reset complete. Pre-existing data was not modified.');
    exit(0);
}

if (seed_marker_exists() && !$force) {
    say('The demonstration dataset is already present (marker found).');
    say('Use --force to fill missing pieces or --reset to remove it.');
    exit(0);
}

say('STEP 1 — Backup');
backup_database();

say('');
say('STEP 2 — Core dataset (single transaction)');
$db = get_db();
$db->beginTransaction();
$ctx = null;
try {
    $ctx = seed_demo_core();
    $db->commit();
} catch (Throwable $e) {
    if ($db->inTransaction()) $db->rollBack();
    foreach ($GLOBALS['created_files'] as $f) {
        if (is_file($f)) @unlink($f);
    }
    fail('Core seeding failed and was rolled back: ' . $e->getMessage());
}

$cc = $ctx['counts'];
say('  • documents created/verified .... ' . $cc['documents']);
say('  • versions ...................... ' . $cc['versions']);
say('  • legal reviews ................. ' . $cc['reviews']);
say('  • approval records .............. ' . $cc['approvals']);
say('  • status-history rows ........... ' . $cc['history']);
say('  • notifications ................. ' . $cc['notifications']);
say('  • supplementary audit rows ...... ' . $cc['audit']);
say('  • backfilled seed PDF files ..... ' . $cc['backfilled_files']);

say('');
say('STEP 3 — Demo signing workflow (simulation service)');
try {
    $sig = seed_demo_signing($ctx);
} catch (Throwable $e) {
    $sig = ['requests' => 0, 'signed' => 0, 'records' => 0, 'rejected' => 0, 'failed' => 0,
            'pending' => 0, 'awaiting' => 0, 'skipped' => 0, 'finalised_contracts' => 0,
            'errors' => [$e->getMessage()]];
}
say('  • requests created .............. ' . $sig['requests']);
say('  • completed (Signed, demo) ...... ' . $sig['signed']);
say('  • records ....................... ' . $sig['records']);
say('  • pending / awaiting ............ ' . $sig['pending'] . ' / ' . $sig['awaiting']);
say('  • rejected / failed ............. ' . $sig['rejected'] . ' / ' . $sig['failed']);
say('  • contracts finalised as Signed . ' . $sig['finalised_contracts']);
if (!empty($sig['skipped'])) {
    say('  • already present (skipped) ..... ' . $sig['skipped']);
}

$files = array_merge(manifest_read()['files'] ?? [], $GLOBALS['created_files']);
manifest_write($files);
say('  • files tracked in manifest ..... ' . count(array_unique($files)));

if (!empty($sig['errors'])) {
    say('');
    say('WARNING — signing phase reported ' . count($sig['errors']) . ' issue(s):');
    foreach ($sig['errors'] as $err) { say('  ! ' . $err); }
    say('The seed marker was NOT written; re-run with --force after fixing the cause.');
    session_write_close();
    exit(2);
}

write_seed_marker($ctx, $cc, $sig);

say('');
say('FINAL COUNTS');
$demoScope = [
    'Demo internal accounts'  => "SELECT COUNT(*) FROM Account WHERE Email LIKE '%@demo.vinamilk.example'",
    'Demo partner accounts'   => "SELECT COUNT(*) FROM Account WHERE Email LIKE '%@demo.partner.example'",
    'Demo staff'              => "SELECT COUNT(*) FROM Staff WHERE StaffID LIKE 'DM-%'",
    'Demo counterparties'     => "SELECT COUNT(*) FROM Counterparty WHERE CounterpartyCode LIKE 'VNM-DM-%'",
    'Demo proposals'          => "SELECT COUNT(*) FROM ContractProposal WHERE Summary LIKE '[DEMO-SEED %'",
    'Demo contracts'          => "SELECT COUNT(*) FROM Contract WHERE Summary LIKE '[DEMO-SEED %'",
    'Demo contracts Signed'   => "SELECT COUNT(*) FROM Contract WHERE Summary LIKE '[DEMO-SEED %' AND Status = 'Signed'",
    'Demo documents'          => "SELECT COUNT(*) FROM Document WHERE DocumentName LIKE '[DEMO]%'",
    'Demo signing requests'   => "SELECT COUNT(*) FROM DigitalSigningRequest WHERE RequestCode LIKE 'DSR-%' AND ContractID IN (SELECT ContractID FROM Contract WHERE Summary LIKE '[DEMO-SEED %')",
    'Demo signing records'    => "SELECT COUNT(*) FROM DigitalSigningRecord WHERE RequestID IN (SELECT RequestID FROM DigitalSigningRequest WHERE ContractID IN (SELECT ContractID FROM Contract WHERE Summary LIKE '[DEMO-SEED %'))",
    'Demo certificates'       => "SELECT COUNT(*) FROM DigitalSignatureCertificate WHERE SerialNumber LIKE 'DEMO-SEED-%'",
];
foreach ($demoScope as $label => $sql) {
    printf("  %-26s %d\n", $label, (int)one($sql));
}
say('');
say('TOTALS (existing + demo)');
foreach ([
    'accounts' => 'Account', 'counterparties' => 'Counterparty', 'contracts' => 'Contract',
    'proposals' => 'ContractProposal', 'change requests' => 'ContractRequest',
    'documents' => 'Document', 'versions' => 'ContractVersion', 'reviews' => 'Review',
    'approvals' => 'Approval', 'notifications' => 'Notification', 'audit rows' => 'AuditLog',
    'signing requests' => 'DigitalSigningRequest', 'signing records' => 'DigitalSigningRecord',
] as $label => $table) {
    printf("  %-22s %d\n", $label, (int)one("SELECT COUNT(*) FROM {$table}"));
}

say('');
say('DEMO LOGIN CREDENTIALS (all use password: password)');
say('  Admin         dm.adm01@demo.vinamilk.example');
say('  Manager       dm.mgr01@demo.vinamilk.example');
say('  Legal review  dm.leg01@demo.vinamilk.example');
say('  Procurement   dm.prc01@demo.vinamilk.example');
say('  Logistics     dm.log01@demo.vinamilk.example');
say('  External      partner01@demo.partner.example  (and partner02..08)');
say('');
say('All seeded records are fictional demonstration data. No real signatures.');
say('Reset later with: php database/seed_demo_data.php --reset');
session_write_close();
exit(0);
