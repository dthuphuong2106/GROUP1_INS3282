<?php
/**
 * ContractContentService
 *
 * Generates, stores, edits and renders the structured contract document.
 *
 *   generate()   Build the 18-article content from the DB (template) and
 *                persist it as a Draft.
 *   saveEdits()  Persist the staff's edits to the article bodies.
 *   finalize()   Render the draft PDF and store it as the current MainContract
 *                document version (so the existing signature workflow binds to
 *                it and its hash).
 *   renderPdf()  Render content (optionally with both signatures) to PDF bytes.
 *
 * The PDF a party confirms IS the generated contract document. The final
 * signed PDF is that same content rendered again with the two-column
 * signature section appended, so the signatures appear directly on the
 * contract rather than on a separate record.
 */

require_once __DIR__ . '/StaffAttachment.php';
require_once __DIR__ . '/ContractTemplateService.php';
require_once __DIR__ . '/UnicodePdf.php';
require_once dirname(__DIR__) . '/Models/ContractModel.php';
require_once dirname(__DIR__) . '/Models/DocumentModel.php';
require_once dirname(__DIR__) . '/Models/SignatureModel.php';

class ContractContentException extends RuntimeException
{
}

class ContractContentService
{
    // -------------------------------------------------------------
    // Read
    // -------------------------------------------------------------

    public static function getLatest(int $contractId): ?array
    {
        if (!db_table_exists('ContractContent')) {
            return null;
        }
        $row = db_query(
            "SELECT * FROM ContractContent WHERE ContractID = ? ORDER BY ContentID DESC LIMIT 1",
            [$contractId]
        )->fetch();
        return $row ? self::hydrate($row) : null;
    }

    public static function getDraft(int $contractId): ?array
    {
        if (!db_table_exists('ContractContent')) {
            return null;
        }
        $row = db_query(
            "SELECT * FROM ContractContent
             WHERE ContractID = ? AND Status = 'Draft' ORDER BY ContentID DESC LIMIT 1",
            [$contractId]
        )->fetch();
        return $row ? self::hydrate($row) : null;
    }

    public static function getByVersion(int $versionId): ?array
    {
        if ($versionId <= 0 || !db_table_exists('ContractContent')) {
            return null;
        }
        $row = db_query(
            "SELECT * FROM ContractContent
             WHERE VersionID = ? ORDER BY ContentID DESC LIMIT 1",
            [$versionId]
        )->fetch();
        return $row ? self::hydrate($row) : null;
    }

    /**
     * Public, cheap summary used by the detail page to decide what to show.
     */
    public static function summaryForContract(int $contractId): array
    {
        $out = [
            'exists'         => false,
            'status'         => null,
            'missing'        => [],
            'row'            => null,
            'matched_version'=> false,
        ];
        if (!db_table_exists('ContractContent')) {
            return $out;
        }
        $row = self::getLatest($contractId);
        if (!$row) {
            return $out;
        }
        $out['exists'] = true;
        $out['status'] = $row['Status'];
        $out['row']    = $row;
        $out['missing'] = $row['data']['missing'] ?? [];

        // Is the latest finalized content bound to the current MainContract version?
        $ver = SignatureModel::getMainContractVersion($contractId);
        $out['matched_version'] = $ver && !empty($ver['VersionID'])
            && (int)$row['VersionID'] === (int)$ver['VersionID']
            && $row['Status'] === 'Finalized';
        return $out;
    }

    private static function hydrate(array $row): array
    {
        $row['data'] = json_decode((string)$row['ContentJSON'], true);
        if (!is_array($row['data'])) {
            $row['data'] = ['sections' => [], 'meta' => [], 'party_a' => [], 'party_b' => [], 'terms' => [], 'missing' => []];
        }
        return $row;
    }

    // -------------------------------------------------------------
    // Generate / edit
    // -------------------------------------------------------------

    public static function generate(int $contractId, array $user): array
    {
        self::assertTable();
        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new ContractContentException('Contract not found.');
        }
        self::assertNotLocked($contractId);

        $content = ContractTemplateService::build($contract);
        $json    = json_encode($content, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        $hash    = hash('sha256', $json);
        $account = (int)($user['account_id'] ?? 0);

        $draft = self::getDraft($contractId);
        if ($draft) {
            db_query(
                "UPDATE ContractContent
                 SET ContentJSON = ?, ContentHash = ?, CreatedBy = ?, UpdatedAt = NOW()
                 WHERE ContentID = ?",
                [$json, $hash, $account, (int)$draft['ContentID']]
            );
            $contentId = (int)$draft['ContentID'];
        } else {
            db_query(
                "INSERT INTO ContractContent
                    (ContractID, VersionID, Status, ContentJSON, ContentHash, CreatedBy, CreatedAt, UpdatedAt)
                 VALUES (?, NULL, 'Draft', ?, ?, ?, NOW(), NOW())",
                [$contractId, $json, $hash, $account]
            );
            // Capture immediately: lastInsertId() resets after any later statement.
            $contentId = (int)get_db()->lastInsertId();
        }

        audit('CONTRACT_CONTENT_GENERATED', 'Contract', $contractId, [
            'contentId' => $contentId,
            'missing'   => count($content['missing']),
        ]);

        return ['ContentID' => $contentId, 'content' => $content];
    }

    /**
     * Persist edited article bodies.
     * @param array $postedSections map of section index => body text
     */
    public static function saveEdits(int $contractId, array $user, array $postedSections): array
    {
        self::assertTable();
        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new ContractContentException('Contract not found.');
        }
        self::assertNotLocked($contractId);

        $draft = self::getDraft($contractId);
        if (!$draft) {
            // No draft yet — generate a fresh one to edit.
            $gen = self::generate($contractId, $user);
            $draft = self::getDraft($contractId);
        }
        if (!$draft) {
            throw new ContractContentException('Could not create contract content to edit.');
        }

        $content = $draft['data'];
        $sections = $content['sections'] ?? [];
        foreach ($sections as $i => $sec) {
            if (isset($postedSections[$i])) {
                $content['sections'][$i]['body'] = self::sanitizeText((string)$postedSections[$i]);
            }
        }
        $content['meta']['edited_at'] = date('Y-m-d H:i:s');

        $json = json_encode($content, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        $hash = hash('sha256', $json);

        db_query(
            "UPDATE ContractContent
             SET ContentJSON = ?, ContentHash = ?, CreatedBy = ?, UpdatedAt = NOW()
             WHERE ContentID = ?",
            [$json, $hash, (int)($user['account_id'] ?? 0), (int)$draft['ContentID']]
        );

        audit('CONTRACT_CONTENT_EDITED', 'Contract', $contractId, ['contentId' => (int)$draft['ContentID']]);

        return ['ContentID' => (int)$draft['ContentID'], 'content' => $content];
    }

    private static function sanitizeText(string $s): string
    {
        // Content is rendered as plain text (never HTML); normalise line endings.
        $s = str_replace(["\r\n", "\r"], "\n", $s);
        return trim($s);
    }

    // -------------------------------------------------------------
    // Finalize -> ContractVersion
    // -------------------------------------------------------------

    /**
     * Render the draft content to a PDF and store it as the current
     * MainContract document version. Returns the created version id.
     */
    public static function finalize(int $contractId, array $user, array $files = []): array
    {
        self::assertTable();
        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            throw new ContractContentException('Contract not found.');
        }
        self::assertNotLocked($contractId);

        $draft = self::getDraft($contractId);
        if (!$draft) {
            $gen = self::generate($contractId, $user);
            $draft = self::getDraft($contractId);
        }
        if (!$draft) {
            throw new ContractContentException('No contract content to finalize.');
        }

        $content = $draft['data'];
        if (empty($content['sections'])) {
            throw new ContractContentException('Contract content has no articles to finalize.');
        }

        // Render the draft document (content + signature placeholder area).
        $bytes = self::renderPdf($content, [
            'signed'    => false,
            'footer'    => 'Bản hợp đồng',
            'code'      => $content['meta']['code'] ?? $contract['ContractCode'],
        ]);

        $uploadDir = rtrim(UPLOAD_DIR, DIRECTORY_SEPARATOR);
        if (!is_dir($uploadDir) && !@mkdir($uploadDir, 0755, true) && !is_dir($uploadDir)) {
            throw new ContractContentException('Cannot create document storage directory.');
        }
        $safeCode = preg_replace('/[^A-Za-z0-9\-]/', '', (string)$contract['ContractCode']);
        $fileName = ($safeCode ?: 'CONTRACT') . '_MainContract_' . date('Ymd_His') . '_' . bin2hex(random_bytes(4)) . '.pdf';
        $absPath  = $uploadDir . DIRECTORY_SEPARATOR . $fileName;
        $dbPath   = '/storage/documents/' . $fileName;

        $tmp = $absPath . '.tmp';
        if (@file_put_contents($tmp, $bytes, LOCK_EX) === false) {
            throw new ContractContentException('Cannot write contract document to storage.');
        }

        $db = get_db();
        $db->beginTransaction();
        try {
            if (!@rename($tmp, $absPath)) {
                throw new ContractContentException('Cannot finalize contract document in storage.');
            }
            $fileHash = hash_file('sha256', $absPath) ?: hash('sha256', $bytes);
            $size     = filesize($absPath) ?: strlen($bytes);

            // Locate or create the MainContract document.
            $docId = db_query(
                "SELECT DocumentID FROM Document
                 WHERE ContractID = ? AND DocumentType = 'MainContract'
                 ORDER BY DocumentID ASC LIMIT 1",
                [$contractId]
            )->fetchColumn();

            if (!$docId) {
                $docId = DocumentModel::insertDocument(
                    $contractId, 'MainContract',
                    'Hợp đồng chính (' . $contract['ContractCode'] . ')', 1
                );
            }
            $docId = (int)$docId;

            // New version supersedes the current one.
            $nextVer = (int)db_query(
                "SELECT COALESCE(MAX(VersionNumber), 0) + 1 FROM ContractVersion WHERE DocumentID = ?",
                [$docId]
            )->fetchColumn();

            db_query("UPDATE ContractVersion SET IsCurrent = 0 WHERE DocumentID = ?", [$docId]);

            db_query(
                "INSERT INTO ContractVersion
                    (DocumentID, VersionNumber, FilePath, FileSize, FileHash,
                     UploadedBy, ChangeSummary, IsCurrent, UploadedAt)
                 VALUES (?, ?, ?, ?, ?, ?, ?, 1, NOW())",
                [
                    $docId, $nextVer, $dbPath, $size, $fileHash,
                    (int)($user['account_id'] ?? 0),
                    'Generated from structured contract content',
                ]
            );
            $versionId = (int)get_db()->lastInsertId();

            // Partner must be able to view/download the document they sign.
            db_query("UPDATE Document SET IsVisibleToPartner = 1 WHERE DocumentID = ?", [$docId]);

            // Keep the EXACT JSON that was reviewed/authorized. Re-encoding the
            // decoded array can change numeric formatting ("1.0" → "1") and
            // would silently invalidate signing authorizations bound by hash.
            $contentJson = (string)($draft['ContentJSON'] ?? '');
            if ($contentJson === '') {
                $contentJson = json_encode($content, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
            }
            $contentHash = hash('sha256', $contentJson);
            db_query(
                "UPDATE ContractContent
                 SET Status = 'Finalized', VersionID = ?, ContentJSON = ?, ContentHash = ?,
                     FinalizedAt = NOW(), UpdatedAt = NOW()
                 WHERE ContentID = ?",
                [$versionId, $contentJson, $contentHash, (int)$draft['ContentID']]
            );

            StaffAttachment::save($files, null, null, $contractId);
            $db->commit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) {
                $db->rollBack();
            }
            if (is_file($absPath)) { @unlink($absPath); }
            if (is_file($tmp))     { @unlink($tmp); }
            throw $e;
        }

        audit('CONTRACT_CONTENT_FINALIZED', 'Contract', $contractId, [
            'versionId' => $versionId, 'documentId' => $docId, 'file' => $fileName,
        ]);

        return [
            'VersionID'    => $versionId,
            'DocumentID'   => $docId,
            'VersionNumber'=> $nextVer,
            'FilePath'     => $dbPath,
            'FileHash'     => $fileHash,
        ];
    }

    // -------------------------------------------------------------
    // Rendering
    // -------------------------------------------------------------

    /**
     * Render content to PDF bytes.
     * $opts:
     *   signed  => bool           include real signature details when true
     *   sig     => array|null      ContractSignature row (joined) for signer details
     *   footer  => string          footer label
     *   code    => string          document code for the footer
     */
    public static function renderPdf(array $content, array $opts = []): string
    {
        $blocks = self::toPdfBlocks($content, $opts);
        $pdf = new UnicodePdf();
        return $pdf->render($blocks, [
            'code'         => (string)($opts['code'] ?? ($content['meta']['code'] ?? '')),
            'title'        => 'Hợp đồng ' . (string)($content['meta']['code'] ?? ''),
            'footer_label' => (string)($opts['footer'] ?? 'Bản hợp đồng'),
        ]);
    }

    public static function toPdfBlocks(array $content, array $opts = []): array
    {
        $meta   = $content['meta']    ?? [];
        $a      = $content['party_a'] ?? [];
        $b      = $content['party_b'] ?? [];
        $signed = !empty($opts['signed']) && !empty($opts['sig']);
        $sig    = $opts['sig'] ?? null;

        $companyA = (string)($a['company'] ?? (defined('SIGNATURE_ORG_NAME') ? SIGNATURE_ORG_NAME : 'Vinamilk'));

        $blocks = [];
        $blocks[] = ['text' => mb_strtoupper($companyA), 'size' => 15, 'align' => 'center', 'gap' => 0];
        $blocks[] = ['text' => 'HỢP ĐỒNG', 'size' => 13, 'align' => 'center', 'gap' => 2];
        $blocks[] = ['text' => (string)($meta['title'] ?? ''), 'size' => 11.5, 'align' => 'center', 'gap' => 4];
        $blocks[] = ['text' => 'Số: ' . (string)($meta['code'] ?? ''), 'size' => 10, 'align' => 'center', 'gap' => 3];
        if (!empty($meta['generated_at'])) {
            $blocks[] = ['text' => 'Ngày lập: ' . fmt_date((string)$meta['generated_at']), 'size' => 9.5, 'align' => 'center', 'gap' => 2];
        }
        $blocks[] = ['text' => 'Loại hợp đồng: ' . (string)($meta['type'] ?? ''), 'size' => 9.5, 'align' => 'center', 'gap' => 2];

        $sections = $content['sections'] ?? [];
        foreach ($sections as $sec) {
            $n = (int)($sec['n'] ?? 0);
            $title = trim((string)($sec['title'] ?? ''));
            $blocks[] = [
                'text'  => 'ĐIỀU ' . $n . ($title !== '' ? '. ' . mb_strtoupper($title, 'UTF-8') : ''),
                'size'  => 11,
                'gap'   => 10,
            ];
            $body = trim((string)($sec['body'] ?? ''));
            if ($body !== '') {
                $blocks[] = ['text' => $body, 'size' => 10, 'gap' => 2, 'lead' => 1.5];
            }
        }

        // ---- Signature section (both parties, side by side) ----
        $blocks[] = ['text' => 'CHỮ KÝ CỦA CÁC BÊN', 'size' => 11.5, 'align' => 'center', 'gap' => 20];
        $blocks[] = self::signatureColumns($content, $signed, $sig);

        if ($signed) {
            $ref  = (string)($sig['SignatureReference'] ?? '');
            $hash = (string)($sig['DocumentHash'] ?? '');
            $blocks[] = [
                'text' => "Mã tham chiếu chữ ký: {$ref}\n"
                        . "Mã băm nội dung hợp đồng (SHA-256): {$hash}\n"
                        . "Hai bên đã xác nhận cùng một phiên bản hợp đồng. Chữ ký điện tử nội bộ "
                        . "(đồng thuận hai bên + mã băm SHA-256 + nhật ký chống sửa đổi). "
                        . "Đây KHÔNG phải chữ ký số PKI được cấp chứng thư số.",
                'size' => 8.5, 'gray' => 0.3, 'gap' => 10,
            ];
        } else {
            $blocks[] = [
                'text' => 'Bản hợp đồng này chưa được ký. Hai bên sẽ xác nhận cùng một phiên bản trước khi '
                        . 'chữ ký điện tử được tạo tự động.',
                'size' => 8.5, 'gray' => 0.35, 'gap' => 10,
            ];
        }

        return $blocks;
    }

    private static function signatureColumns(array $content, bool $signed, ?array $sig): array
    {
        $a = $content['party_a'] ?? [];
        $b = $content['party_b'] ?? [];

        $companyA = (string)($a['company'] ?? (defined('SIGNATURE_ORG_NAME') ? SIGNATURE_ORG_NAME : 'Vinamilk'));

        if ($signed) {
            $adminName  = (string)($sig['AdminName'] ?? '');
            $extName    = (string)($sig['ExternalName'] ?? ($b['rep_name'] ?? ''));
            $extTitle   = (string)($sig['ExternalTitle'] ?? ($b['rep_position'] ?? ''));
            $adminAt    = !empty($sig['AdminConfirmedAt']) ? fmt_datetime((string)$sig['AdminConfirmedAt']) : '';
            $extAt      = !empty($sig['ExternalConfirmedAt']) ? fmt_datetime((string)$sig['ExternalConfirmedAt']) : '';
            $ref        = (string)($sig['SignatureReference'] ?? '');

            $left = [
                'Công ty: ' . $companyA,
                'Đại diện: ' . ($adminName !== '' ? $adminName : '—'),
                'Chức vụ: Manager/Admin',
                'Ký lúc: ' . ($adminAt !== '' ? $adminAt : '—'),
                'Mã tham chiếu: ' . ($ref !== '' ? $ref : '—'),
                '(Chữ ký điện tử nội bộ)',
            ];
            $right = [
                'Công ty: ' . (string)($b['company'] ?? ''),
                'Đại diện: ' . ($extName !== '' ? $extName : ($b['rep_name'] ?? '—')),
                'Chức vụ: ' . ($extTitle !== '' ? $extTitle : ($b['rep_position'] ?? '—')),
                'Ký lúc: ' . ($extAt !== '' ? $extAt : '—'),
                'Mã tham chiếu: ' . ($ref !== '' ? $ref : '—'),
                '(Chữ ký điện tử nội bộ)',
            ];
        } else {
            $left = [
                'Công ty: ' . $companyA,
                'Đại diện: ______________________',
                'Chức vụ: ________________________',
                'Ký lúc: _________________________',
                '',
                '(Chưa ký điện tử)',
            ];
            $right = [
                'Công ty: ' . (string)($b['company'] ?? ''),
                'Đại diện: ______________________',
                'Chức vụ: ________________________',
                'Ký lúc: _________________________',
                '',
                '(Chưa ký điện tử)',
            ];
        }

        return [
            'type'    => 'columns',
            'gap'     => 14,
            'col_gap' => 28,
            'columns' => [
                ['title' => 'ĐẠI DIỆN BÊN A (VINAMILK)', 'lines' => $left],
                ['title' => 'ĐẠI DIỆN BÊN B (NHÀ CUNG CẤP/ĐỐI TÁC)', 'lines' => $right],
            ],
        ];
    }

    // -------------------------------------------------------------
    // Guards
    // -------------------------------------------------------------

    private static function assertTable(): void
    {
        if (!db_table_exists('ContractContent')) {
            throw new ContractContentException(
                'Contract content storage is not initialized. Run setup_content_tables.php first.'
            );
        }
    }

    private static function assertNotLocked(int $contractId): void
    {
        $status = db_query("SELECT Status FROM Contract WHERE ContractID = ?", [$contractId])->fetchColumn();
        if ($status === 'Signed') {
            throw new ContractContentException('This contract is signed and locked; the content cannot be changed.');
        }
        if (db_table_exists('ContractSignature')
            && SignatureModel::isContentLocked($contractId)) {
            throw new ContractContentException(
                'This contract is locked pending signature; content cannot be changed until the signing round ends.'
            );
        }
    }
}
