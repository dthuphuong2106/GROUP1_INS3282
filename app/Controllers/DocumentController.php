<?php
/**
 * DocumentController
 *
 * Handles document downloads and uploads
 */

class DocumentController
{
    /**
     * Download document with access control
     */
    public static function download()
    {
        require_login();
        $user = current_user();

        $doc_id = (int)($_GET['doc'] ?? 0);
        if (!$doc_id) {
            http_response_code(400);
            exit(__('Invalid document ID.'));
        }

        // Load document
        $doc = DocumentModel::getDocumentWithContract($doc_id);
        if (!$doc) {
            http_response_code(404);
            exit(__('Document not found.'));
        }

        // Access control
        if ($user['role'] === 'external') {
            // Must belong to their counterparty AND be partner-visible
            if (!$doc['IsVisibleToPartner']) {
                http_response_code(403);
                exit(__('Access denied.'));
            }
            if (!DocumentModel::externalUserHasAccess($user['account_id'], $doc['CounterpartyID'])) {
                http_response_code(403);
                exit(__('Access denied.'));
            }
        }

        if (str_starts_with((string)$doc['FilePath'], 'attachment:')) {
            require_once __DIR__ . '/../Services/StaffAttachment.php';
            StaffAttachment::download((int)substr($doc['FilePath'], 11), $doc_id);
        }

        // Resolve physical path
        if (!$doc['FilePath']) {
            http_response_code(404);
            exit(__('No file attached to this document version.'));
        }

        $relative = ltrim($doc['FilePath'], '/');
        $abs_path = rtrim(BASE_PATH, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR
                   . str_replace('/', DIRECTORY_SEPARATOR, $relative);

        // Security: path traversal check. A missing file must report 404,
        // not 403 — realpath() fails for both cases, so distinguish them
        // before applying the containment test.
        $storage_base = realpath(BASE_PATH . DIRECTORY_SEPARATOR . 'storage');
        $real_abs     = realpath($abs_path);

        if (!$storage_base) {
            http_response_code(403);
            exit(__('Access denied: path traversal blocked.'));
        }
        if ($real_abs === false) {
            http_response_code(404);
            exit(__('File not found on disk. It may have been moved or deleted.'));
        }
        if (strpos($real_abs, $storage_base) !== 0) {
            http_response_code(403);
            exit(__('Access denied: path traversal blocked.'));
        }

        if (!is_file($real_abs) || !is_readable($real_abs)) {
            http_response_code(404);
            exit(__('File not found on disk. It may have been moved or deleted.'));
        }

        // Stream file
        self::streamFile($real_abs, $doc);
    }

    /**
     * Stream file to browser
     */
    private static function streamFile($abs_path, $doc)
    {
        $ext        = strtolower(pathinfo($abs_path, PATHINFO_EXTENSION));
        $mime_map   = [
            'pdf'  => 'application/pdf',
            'doc'  => 'application/msword',
            'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
            'xls'  => 'application/vnd.ms-excel',
            'xlsx' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
            'png'  => 'image/png',
            'jpg'  => 'image/jpeg',
            'jpeg' => 'image/jpeg',
        ];
        $mime       = $mime_map[$ext] ?? 'application/octet-stream';
        $safe_name  = preg_replace('/[^\w\-\.]/', '_', $doc['DocumentName']);
        if (!preg_match('/\.' . preg_quote($ext, '/') . '$/i', $safe_name)) {
            $safe_name .= '.' . $ext;
        }
        $file_size  = filesize($abs_path);

        // Audit the access
        audit('DOWNLOAD', 'Document', $doc['DocumentID'], [
            'contractCode' => $doc['ContractCode'],
            'fileName'     => basename($abs_path),
            'preview'      => isset($_GET['preview']),
        ]);

        // PDFs and images can be shown inline in the browser for review;
        // Office documents are always served as downloads.
        $inline = isset($_GET['preview'])
            && in_array($ext, ['pdf', 'png', 'jpg', 'jpeg'], true);

        header('Content-Type: ' . $mime);
        header('Content-Disposition: ' . ($inline ? 'inline' : 'attachment') . '; filename="' . $safe_name . '"');
        header('Content-Length: ' . $file_size);
        header('Cache-Control: private, no-cache, no-store, must-revalidate');
        header('Pragma: no-cache');
        header('Expires: 0');
        header('X-Content-Type-Options: nosniff');

        // Clear any output buffer
        while (ob_get_level()) { ob_end_clean(); }

        readfile($abs_path);
        exit;
    }

    /**
     * Upload document form and handler
     */
    public static function upload()
    {
        require_login();
        $user = current_user();

        if ($user['role'] === 'external') {
            redirect_with_flash(BASE_URL . '/index.php', 'danger', __('You do not have permission to upload documents.'));
        }

        $errors = [];
        $old    = [];

        // Pre-fill contract_id from query string
        $prefill_contract_id = (int)($_GET['contract_id'] ?? 0);

        // Load available contracts
        $available_contracts = DocumentModel::getAvailableContracts();

        $doc_types = [
            'MainContract'   => __('Main Contract'),
            'Appendix'       => __('Appendix'),
            'CargoInsurance' => __('Cargo Insurance'),
            'FoodSafetyCert' => __('Food Safety Cert'),
            'BankGuarantee'  => __('Bank Guarantee'),
            'Other'          => __('Other'),
        ];

        // Handle POST
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            [$errors, $old] = self::handleUploadPost($user, $doc_types);
        }

        // Pre-fill defaults
        if (empty($old)) {
            $old['ContractID']         = $prefill_contract_id;
            $old['DocumentType']       = 'MainContract';
            $old['IsVisibleToPartner'] = 0;
        }

        $upload_results = self::$multiUploadResults;

        // Display view
        require __DIR__ . '/../Views/documents/upload.php';
    }

    /**
     * Handle upload POST request — supports one or many files.
     */
    private static function handleUploadPost($user, $doc_types)
    {
        $errors = [];
        $old    = [];

        if (!verify_csrf()) {
            $errors[] = __('Security token mismatch. Please refresh and try again.');
            return [$errors, $old];
        }

        $old = [
            'ContractID'         => (int)($_POST['ContractID']         ?? 0),
            'DocumentType'       => trim($_POST['DocumentType']         ?? ''),
            'DocumentName'       => trim($_POST['DocumentName']         ?? ''),
            'IsVisibleToPartner' => isset($_POST['IsVisibleToPartner']) ? 1 : 0,
            'ChangeSummary'      => trim($_POST['ChangeSummary']        ?? ''),
        ];

        // ── Shared field validation ───────────────────────────────
        $contract = null;
        if (!$old['ContractID']) {
            $errors['ContractID'] = __('Please select a contract.');
        } else {
            $contract = DocumentModel::getContractById($old['ContractID']);
            if (!$contract) $errors['ContractID'] = __('Selected contract does not exist.');
        }

        // Content lock: a signed or in-progress signing contract is immutable.
        if ($contract && empty($errors['ContractID'])) {
            $lock_reason = self::contractMutationLock((int)$contract['ContractID']);
            if ($lock_reason !== null) {
                $errors['ContractID'] = $lock_reason;
            }
        }

        if (!array_key_exists($old['DocumentType'], $doc_types)) {
            $errors['DocumentType'] = __('Please select a document type.');
        }

        // DocumentName is required only for a single-file upload.
        // For multi-file uploads the name is derived from each filename.
        // We detect "multi" after normalising the $_FILES array below.

        // ── Normalise $_FILES['document_files'] into a flat list ──
        // PHP gives us:  $_FILES['document_files']['name'][0..n]
        // We want:       [ ['name'=>…,'tmp_name'=>…,'error'=>…,'size'=>…,'type'=>…], … ]
        $raw = $_FILES['document_files'] ?? null;
        $file_list = [];

        if ($raw && is_array($raw['name'])) {
            $count = count($raw['name']);
            for ($i = 0; $i < $count; $i++) {
                $file_list[] = [
                    'name'     => $raw['name'][$i],
                    'tmp_name' => $raw['tmp_name'][$i],
                    'error'    => $raw['error'][$i],
                    'size'     => $raw['size'][$i],
                    'type'     => $raw['type'][$i],
                ];
            }
        } elseif ($raw && !is_array($raw['name'])) {
            // Safety: single-file scalar (shouldn't happen with [] name, but guard it)
            $file_list[] = $raw;
        }

        // Filter out "no file chosen" slots (browser sends error=4 for empty slots)
        $file_list = array_values(array_filter($file_list, function ($f) {
            return $f['error'] !== UPLOAD_ERR_NO_FILE;
        }));

        $is_multi = count($file_list) > 1;

        // For single upload, DocumentName is required and must be filled manually.
        // For multi upload it is optional (auto-derived per file).
        if (!$is_multi && $old['DocumentName'] === '') {
            $errors['DocumentName'] = __('Document name is required.');
        } elseif (mb_strlen($old['DocumentName']) > 200) {
            $errors['DocumentName'] = __('Document name must be 200 characters or fewer.');
        }

        if (empty($file_list)) {
            $errors['document_files'] = __('Please choose at least one file to upload.');
        }

        if (count($file_list) > 10) {
            $errors['document_files'] = __('You may upload at most 10 files at once.');
        }

        // Stop here if shared fields failed
        if (!empty($errors)) {
            return [$errors, $old];
        }

        // ── Per-file processing ───────────────────────────────────
        $upload_results = [];
        $success_count  = 0;

        foreach ($file_list as $uploaded_file) {
            // Derive per-file document name
            $file_doc_name = $is_multi
                ? pathinfo($uploaded_file['name'], PATHINFO_FILENAME) // strip extension
                : $old['DocumentName'];
            $file_doc_name = mb_strimwidth(trim($file_doc_name), 0, 200, '');
            if ($file_doc_name === '') {
                $file_doc_name = pathinfo($uploaded_file['name'], PATHINFO_FILENAME);
            }

            // Validate this file
            [$file_errors, $upload_dir, $unique_name, $db_path] =
                self::validateAndPrepareFile($uploaded_file, $contract, $old);

            if (!empty($file_errors)) {
                $upload_results[] = [
                    'ok'    => false,
                    'name'  => $uploaded_file['name'],
                    'error' => implode(' ', $file_errors),
                ];
                continue;
            }

            // Save
            try {
                self::saveUploadedDocument(
                    $uploaded_file, $upload_dir, $unique_name, $db_path,
                    array_merge($old, ['DocumentName' => $file_doc_name]),
                    $contract, $user,
                    !$is_multi  // redirect on success only for single-file uploads
                );
                $upload_results[] = [
                    'ok'   => true,
                    'name' => $file_doc_name,
                ];
                $success_count++;
            } catch (Throwable $e) {
                $upload_results[] = [
                    'ok'    => false,
                    'name'  => $uploaded_file['name'],
                    'error' => __('Server error: :message', ['message' => $e->getMessage()]),
                ];
            }
        }

        // ── Decide what to do after processing ───────────────────
        if (!$is_multi) {
            // Single-file: saveUploadedDocument already redirected on success.
            // If we reach here there was an error — surface it.
            if (!empty($upload_results) && !$upload_results[0]['ok']) {
                $errors['document_files'] = $upload_results[0]['error'];
            }
            return [$errors, $old];
        }

        // Multi-file: stay on page and show per-file results.
        $fail_count = count($upload_results) - $success_count;

        if ($success_count > 0 && $fail_count === 0) {
            // All succeeded
            redirect_with_flash(
                BASE_URL . '/pages/contract_detail.php?id=' . $old['ContractID'],
                'success',
                __($success_count > 1 ? ':count documents uploaded successfully.' : ':count document uploaded successfully.', ['count' => $success_count])
            );
        }

        // Partial or total failure — stay on page with per-file results
        // Pass results through to the view via a controller-level variable.
        // We set a request-scoped global that upload() will pass to the view.
        self::$multiUploadResults = $upload_results;

        if ($success_count === 0) {
            $errors[] = __('All uploads failed. See details below.');
        } else {
            $errors[] = __(':ok file(s) uploaded. :fail failed — see details below.', ['ok' => $success_count, 'fail' => $fail_count]);
        }

        return [$errors, $old];
    }

    /** Holds per-file results for multi-upload partial results display */
    private static $multiUploadResults = [];

    /**
     * Validate uploaded file
     */
    private static function validateAndPrepareFile($uploaded_file, $contract, $old)
    {
        $errors = [];
        $upload_dir = null;
        $unique_name = null;
        $db_path = null;

        if (empty($uploaded_file) || $uploaded_file['error'] === UPLOAD_ERR_NO_FILE) {
            $errors['document_file'] = __('Please choose a file to upload.');
            return [$errors, $upload_dir, $unique_name, $db_path];
        }

        if ($uploaded_file['error'] !== UPLOAD_ERR_OK) {
            $upload_errors = [
                UPLOAD_ERR_INI_SIZE   => __('File exceeds the server upload limit.'),
                UPLOAD_ERR_FORM_SIZE  => __('File exceeds the form upload limit.'),
                UPLOAD_ERR_PARTIAL    => __('File was only partially uploaded.'),
                UPLOAD_ERR_NO_TMP_DIR => __('Server temporary directory is missing.'),
                UPLOAD_ERR_CANT_WRITE => __('Server failed to write the file.'),
                UPLOAD_ERR_EXTENSION  => __('A PHP extension blocked the upload.'),
            ];
            $errors['document_file'] = $upload_errors[$uploaded_file['error']]
                ?? __('Upload failed (error code :code).', ['code' => $uploaded_file['error']]);
            return [$errors, $upload_dir, $unique_name, $db_path];
        }

        // Size check
        $max_bytes = UPLOAD_MAX_MB * 1024 * 1024;
        if ($uploaded_file['size'] > $max_bytes) {
            $errors['document_file'] = __('File is too large. Maximum allowed size is :size MB.', ['size' => UPLOAD_MAX_MB]);
            return [$errors, $upload_dir, $unique_name, $db_path];
        }

        // MIME type check
        $finfo = new finfo(FILEINFO_MIME_TYPE);
        $mime  = $finfo->file($uploaded_file['tmp_name']);
        $ext   = strtolower(pathinfo($uploaded_file['name'], PATHINFO_EXTENSION));

        if (!in_array($mime, UPLOAD_ALLOWED, true) || !in_array($ext, UPLOAD_EXT_ALLOWED, true)) {
            $errors['document_file'] = __('File type not allowed. Accepted types: PDF, Word (doc/docx), Excel (xls/xlsx), PNG, JPG.');
            return [$errors, $upload_dir, $unique_name, $db_path];
        }

        // Prepare upload directory
        $upload_dir = dirname(dirname(__DIR__)) . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'documents';

        if (!is_dir($upload_dir)) {
            if (!mkdir($upload_dir, 0755, true)) {
                $errors['document_file'] = __('Upload directory could not be created. Contact the system administrator.');
                return [$errors, $upload_dir, $unique_name, $db_path];
            }
        }

        // Write probe test
        $probe = $upload_dir . DIRECTORY_SEPARATOR . '.write_probe_' . uniqid() . '.tmp';
        $probe_ok = @file_put_contents($probe, '1');
        if ($probe_ok === false) {
            $errors['document_file'] = __('Upload directory is not writable. Contact the system administrator.');
            return [$errors, $upload_dir, $unique_name, $db_path];
        }
        @unlink($probe);

        // Build unique filename
        $safe_contract = preg_replace('/[^A-Za-z0-9\-]/', '', $contract['ContractCode']);
        $safe_type     = preg_replace('/[^A-Za-z0-9]/', '', $old['DocumentType']);
        $safe_ext      = strtolower(pathinfo($uploaded_file['name'], PATHINFO_EXTENSION));
        $unique_name   = $safe_contract . '_' . $safe_type . '_'
                       . date('Ymd_His') . '_' . bin2hex(random_bytes(4))
                       . '.' . $safe_ext;

        $db_path = '/storage/documents/' . $unique_name;

        return [$errors, $upload_dir, $unique_name, $db_path];
    }

    /**
     * Save one uploaded file to database and disk.
     * For single-file uploads ($redirect=true) it redirects on success.
     * For multi-file loops ($redirect=false) it returns quietly on success
     * and throws on failure.
     */
    private static function saveUploadedDocument(
        $uploaded_file, $upload_dir, $unique_name, $db_path,
        $old, $contract, $user, bool $redirect = true
    ) {
        $dest_path = $upload_dir . DIRECTORY_SEPARATOR . $unique_name;

        $db = get_db();
        $db->beginTransaction();
        try {
            if (!move_uploaded_file($uploaded_file['tmp_name'], $dest_path)) {
                throw new RuntimeException('move_uploaded_file() failed. Check directory permissions.');
            }

            $document_id = DocumentModel::insertDocument(
                $old['ContractID'],
                $old['DocumentType'],
                $old['DocumentName'],
                $old['IsVisibleToPartner']
            );

            $file_hash = hash_file('sha256', $dest_path) ?: null;
            DocumentModel::insertVersion(
                $document_id,
                1,
                $db_path,
                (int)$uploaded_file['size'],
                $file_hash,
                $user['account_id'],
                $old['ChangeSummary'] ?: null
            );

            $db->commit();

            audit('UPLOAD', 'Document', $document_id, [
                'contractCode' => $contract['ContractCode'],
                'documentName' => $old['DocumentName'],
                'fileName'     => $unique_name,
                'size'         => $uploaded_file['size'],
            ]);

            if ($redirect) {
                redirect_with_flash(
                    BASE_URL . '/pages/contract_detail.php?id=' . $old['ContractID'],
                    'success',
                    __('Document ":name" uploaded successfully.', ['name' => $old['DocumentName']])
                );
            }

        } catch (Throwable $e) {
            $db->rollBack();
            if (file_exists($dest_path)) @unlink($dest_path);
            error_log('upload_document error: ' . $e->getMessage());
            throw $e;
        }
    }

    /**
     * Document listing page
     */
    public static function index()
    {
        require_login();
        $user = current_user();

        // Filters
        $q            = trim($_GET['q']    ?? '');
        $filter_type  = trim($_GET['type'] ?? '');
        $filter_cid   = (int)($_GET['contract'] ?? 0);
        $page         = max(1, (int)($_GET['page'] ?? 1));

        $doc_type_map = [
            'MainContract'   => __('Main Contract'),
            'Appendix'       => __('Appendix'),
            'CargoInsurance' => __('Cargo Insurance'),
            'FoodSafetyCert' => __('Food Safety Cert'),
            'BankGuarantee'  => __('Bank Guarantee'),
            'Other'          => __('Other'),
        ];

        $allowed_types = array_keys($doc_type_map);
        if (!in_array($filter_type, $allowed_types, true)) $filter_type = '';

        // Build filters array
        $filters = [
            'q' => $q,
            'type' => $filter_type,
            'contract' => $filter_cid,
        ];

        // Query documents
        $result = DocumentModel::getDocumentsFiltered($user, $filters, $page, DEFAULT_PAGE_SIZE);
        $documents = $result['rows'];

        // Type counts
        $type_counts = DocumentModel::getTypeCounts($user);

        // Display view
        require __DIR__ . '/../Views/documents/index.php';
    }

    /**
     * Returns a reason string when the contract's documents must not change,
     * or null when mutation is allowed.
     */
    private static function contractMutationLock(int $contractId): ?string
    {
        $status = db_query("SELECT Status FROM Contract WHERE ContractID = ?", [$contractId])->fetchColumn();
        if ($status === 'Signed') {
            return __('This contract is signed and locked; documents cannot be modified.');
        }
        if (db_table_exists('ContractSignature')) {
            $active = db_query(
                "SELECT 1 FROM ContractSignature
                 WHERE ContractID = ?
                   AND WorkflowStatus IN ('PendingAuthorization','PendingExternal','PendingAdmin','BothConfirmed','Signing')
                 LIMIT 1",
                [$contractId]
            )->fetchColumn();
            if ($active) {
                return __('This contract is locked pending signature; uploads are disabled until the signing round ends.');
            }
        }
        return null;
    }
}
