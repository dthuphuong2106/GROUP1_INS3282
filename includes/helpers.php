<?php
/**
 * Shared utility / helper functions
 * Adapted for vinamilk_clm schema.
 */

function e(?string $s): string {
    return htmlspecialchars($s ?? '', ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function money(float|int|null $amount, string $currency = 'VND'): string {
    if ($amount === null) return '—';
    if ($currency === 'VND') {
        return number_format($amount, 0, '.', ',') . ' ₫';
    }
    return number_format($amount, 2, '.', ',') . ' ' . strtoupper($currency);
}

function fmt_date(?string $d): string {
    if (!$d) return '—';
    try {
        $fmt = (function_exists('current_language') && current_language() === 'vi')
            ? 'd/m/Y' : 'd M Y';
        return (new DateTime($d))->format($fmt);
    }
    catch (Exception) { return $d; }
}

function fmt_datetime(?string $d): string {
    if (!$d) return '—';
    try {
        $fmt = (function_exists('current_language') && current_language() === 'vi')
            ? 'd/m/Y H:i' : 'd M Y, H:i';
        return (new DateTime($d))->format($fmt);
    }
    catch (Exception) { return $d; }
}

/**
 * Resolve a translation key, falling back to a literal when undefined.
 */
function t_label(string $key, string $fallback): string {
    if (!function_exists('translation_map')) return $fallback;
    $map = translation_map();
    return isset($map[$key]) ? __($key) : $fallback;
}

/**
 * Status badge — maps Contract.Status and Review/Approval statuses
 * from the vinamilk_clm schema.
 */
function status_badge(string $status): string {
    // DB status values never change; only the visible label is translated.
    $classes = [
        'Draft'                 => 'badge-draft',
        'PendingReview'         => 'badge-review',
        'PendingApproval'       => 'badge-pending',
        'RevisionRequested'     => 'badge-cancelled',
        'Approved'              => 'badge-approved',
        'Active'                => 'badge-active',
        'Closed'                => 'badge-draft',
        'Signed'                => 'badge-signed',
        // Signature workflow statuses
        'PendingAuthorization'  => 'badge-pending',
        'PendingExternal'       => 'badge-pending',
        'PendingAdmin'          => 'badge-review',
        'BothConfirmed'         => 'badge-review',
        'ModificationRequested' => 'badge-rejected',
        // Review / Approval statuses
        'Pending'               => 'badge-pending',
        'InProgress'            => 'badge-review',
        'Completed'             => 'badge-approved',
        'Cancelled'             => 'badge-cancelled',
        'Rejected'              => 'badge-rejected',
        'RevisionRequired'      => 'badge-cancelled',
        'FullyApproved'         => 'badge-approved',
        'ContractCreated'       => 'badge-active',
        'Withdrawn'             => 'badge-draft',
        // Counterparty statuses
        'Suspended'             => 'badge-rejected',
    ];
    $class = $classes[$status] ?? 'badge-draft';
    $label = t_label('status.' . $status, $status);
    return '<span class="badge ' . $class . '">' . e($label) . '</span>';
}

/**
 * Return a user-facing label for a ContractType TypeName (already a plain string in the DB).
 */
function contract_type_label(string $type): string {
    return $type; // TypeName is already readable in vinamilk_clm
}

/**
 * Return a display label for the normalised role key used in the session.
 */
function role_label(string $role): string {
    $key = 'role.' . $role;
    if (function_exists('translation_map') && isset(translation_map()[$key])) {
        return __($key);
    }
    return match($role) {
        'admin'    => 'Manager / Admin',
        'staff'    => 'Staff',
        'external' => 'External (Partner)',
        default    => ucfirst($role),
    };
}

/**
 * Generate a unique ContractCode.
 * Format: VM-YYYY-NNN  (matches the existing VM-2026-001 pattern)
 *
 * Root cause of the previous duplicate-key bug:
 *   The old implementation used COUNT(*) to determine the next
 *   sequence number.  COUNT only tells you how many rows exist, NOT
 *   what the highest existing suffix is.  If the seed data already
 *   contains VM-2026-006 and there are 9 total contracts, COUNT+1=10
 *   generates VM-2026-010 — but VM-2026-006 was already allocated
 *   to an earlier contract.  On other calls the count could produce
 *   a number that matches an already-existing code, causing the
 *   1062 Duplicate entry error.
 *
 * Fix:
 *   1. Extract the MAX numeric suffix from existing codes for the year.
 *   2. Try MAX+1, MAX+2, … until a code that does not yet exist is found.
 *   3. Wrap the final INSERT in a transaction; if a concurrent process
 *      races us and takes the same code first, the outer catch block
 *      in create_request.php retries the whole transaction (the unique
 *      constraint on ContractCode is the ultimate safety net).
 */
function generate_contract_code(): string {
    $year   = date('Y');
    $prefix = 'VM-' . $year . '-';

    // Find the highest numeric suffix already used this year.
    // REGEXP_SUBSTR requires MySQL 8.0+; fall back to a PHP-side approach.
    $existing = db_query(
        "SELECT ContractCode FROM Contract
         WHERE ContractCode LIKE ?
         ORDER BY ContractCode DESC",
        [$prefix . '%']
    )->fetchAll(PDO::FETCH_COLUMN);

    $max_num = 0;
    foreach ($existing as $code) {
        $suffix = substr($code, strlen($prefix));
        if (is_numeric($suffix)) {
            $max_num = max($max_num, (int)$suffix);
        }
    }

    // Walk forward from MAX+1 until we find a code that does not exist.
    $next = $max_num + 1;
    do {
        $candidate = $prefix . str_pad($next, 3, '0', STR_PAD_LEFT);
        $taken     = db_query(
            "SELECT 1 FROM Contract WHERE ContractCode = ?",
            [$candidate]
        )->fetchColumn();
        if (!$taken) {
            return $candidate;
        }
        $next++;
    } while ($next <= 9999); // hard upper bound to prevent infinite loops

    // Fallback (should never be reached in practice)
    return $prefix . str_pad($next, 3, '0', STR_PAD_LEFT);
}

/**
 * Log an audit entry to AuditLog table.
 * AuditLog schema: AccountID, Action, EntityName, EntityID, Details (JSON), IPAddress
 */
function audit(string $action, string $entity_name, ?int $entity_id, ?array $details = null): void {
    try {
        $user = current_user();
        db_query(
            "INSERT INTO AuditLog (AccountID, Action, EntityName, EntityID, Details, IPAddress)
             VALUES (?, ?, ?, ?, ?, ?)",
            [
                $user['account_id'] ?: null,
                $action,
                $entity_name,
                $entity_id,
                $details !== null ? json_encode($details, JSON_UNESCAPED_UNICODE) : null,
                $_SERVER['REMOTE_ADDR'] ?? '',
            ]
        );
    } catch (Throwable) {
        // Non-fatal
    }
}

/**
 * Redirect with a one-time flash message.
 */
function redirect_with_flash(string $url, string $type, string $message): never {
    session_start_safe();
    $_SESSION['flash'] = ['type' => $type, 'message' => $message];
    header('Location: ' . $url);
    exit;
}

function consume_flash(): ?array {
    session_start_safe();
    if (isset($_SESSION['flash'])) {
        $flash = $_SESSION['flash'];
        unset($_SESSION['flash']);
        return $flash;
    }
    return null;
}

/**
 * Return JSON response and exit.
 */
function json_response(array $data, int $status = 200): never {
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

/**
 * Paginate a query — returns ['rows', 'total', 'pages', 'current', 'per_page']
 */
function paginate(string $sql, array $params, int $page, int $per_page): array {
    $count_sql = 'SELECT COUNT(*) FROM (' . $sql . ') AS _pagination_count';
    $total     = (int) db_query($count_sql, $params)->fetchColumn();
    $pages     = max(1, (int) ceil($total / $per_page));
    $page      = max(1, min($page, $pages));
    $offset    = ($page - 1) * $per_page;
    $rows      = db_query($sql . ' LIMIT ' . (int)$per_page . ' OFFSET ' . (int)$offset, $params)->fetchAll();
    return [
        'rows'    => $rows,
        'total'   => $total,
        'pages'   => $pages,
        'current' => $page,
        'per_page'=> $per_page,
    ];
}

/**
 * Fetch all active ContractTypes for form selects.
 */
function get_contract_types(): array {
    return db_query(
        "SELECT ContractTypeID, TypeName FROM ContractType WHERE IsActive = 1 ORDER BY ContractTypeID"
    )->fetchAll();
}

/**
 * Fetch all Departments for form selects.
 */
function get_departments(): array {
    return db_query(
        "SELECT DepartmentID, DepartmentName FROM Department ORDER BY DepartmentName"
    )->fetchAll();
}

/**
 * Fetch all approved Counterparties for form selects.
 */
function get_counterparties(): array {
    return db_query(
        "SELECT CounterpartyID, CounterpartyCode, CompanyName FROM Counterparty
         WHERE ApprovalStatus = 'Active' ORDER BY CompanyName"
    )->fetchAll();
}

/**
 * Fetch internal staff (Staff role) for owner dropdowns.
 */
function get_internal_staff(): array {
    return db_query(
        "SELECT s.StaffID, s.FullName, s.Position, d.DepartmentName
         FROM Staff s
         JOIN Account a ON a.AccountID = s.AccountID
         JOIN Role r ON r.RoleID = a.RoleID
         JOIN Department d ON d.DepartmentID = s.DepartmentID
         WHERE a.Status = 'Active' AND r.RoleName IN ('Manager/Admin','Staff')
         ORDER BY s.FullName"
    )->fetchAll();
}

/**
 * Record a StatusHistory entry for a contract.
 */
function record_status_change(
    int $contract_id, int $account_id,
    ?string $old_status, string $new_status, ?string $reason = null
): void {
    try {
        db_query(
            "INSERT INTO StatusHistory (ContractID, ChangedBy, OldStatus, NewStatus, ChangeReason)
             VALUES (?, ?, ?, ?, ?)",
            [$contract_id, $account_id, $old_status, $new_status, $reason]
        );
    } catch (Throwable) {
        // Non-fatal
    }
}

/**
 * Check whether a table exists in the current database.
 * Used to gracefully degrade when the migration hasn't been run yet.
 */
function db_table_exists(string $table): bool {
    try {
        // Compare case-insensitively: on Windows/MySQL (lower_case_table_names=1)
        // information_schema reports table names in lowercase, so an exact-match
        // check would wrongly report an existing camelCase table as missing.
        $row = db_query(
            "SELECT COUNT(*) FROM information_schema.TABLES
             WHERE TABLE_SCHEMA = DATABASE() AND LOWER(TABLE_NAME) = LOWER(?)",
            [$table]
        )->fetchColumn();
        return (int)$row > 0;
    } catch (Throwable) {
        return false;
    }
}

/**
 * Status badge for ContractProposal.Status values.
 * Defined here (not in individual pages) so it's available everywhere.
 */
function proposal_badge(string $status): string {
    // status => [translation key, css class]
    $map = [
        // Parallel review model
        'PendingReview'   => ['status.PendingReview',    'badge-pending'],
        'FullyApproved'   => ['status.FullyApproved',    'badge-approved'],
        'RevisionRequired'=> ['status.RevisionRequired', 'badge-cancelled'],
        'ContractCreated' => ['status.ContractCreated',  'badge-active'],
        'Withdrawn'       => ['status.Withdrawn',        'badge-draft'],
        // Legacy values kept for older records
        'Pending'         => ['status.PendingReview',    'badge-pending'],
        'PartnerApproved' => ['status.PartnerApproved',  'badge-review'],
        'PartnerRejected' => ['status.RevisionRequired', 'badge-cancelled'],
        'AdminApproved'   => ['status.AdminApproved',    'badge-approved'],
        'AdminRejected'   => ['status.Rejected',         'badge-rejected'],
    ];
    [$key, $class] = $map[$status] ?? [null, 'badge-draft'];
    $label = $key !== null ? t_label($key, $status) : $status;
    return '<span class="badge ' . $class . '">' . e($label) . '</span>';
}

/**
 * Badge for one party's independent review decision.
 * $decision ∈ Pending | Approved | Rejected | RevisionRequired
 */
function party_decision_badge(?string $decision): string {
    $map = [
        'Pending'          => ['status.Pending',          'badge-pending'],
        'Approved'         => ['status.Approved',         'badge-approved'],
        'Rejected'         => ['status.Rejected',         'badge-rejected'],
        'RevisionRequired' => ['status.RevisionRequired', 'badge-cancelled'],
    ];
    $value = $decision ?? 'Pending';
    [$key, $class] = $map[$value] ?? [null, 'badge-draft'];
    $label = $key !== null ? t_label($key, $value) : $value;
    return '<span class="badge ' . $class . '">' . e($label) . '</span>';
}

/**
 * Generate a unique ContractProposal code. Format: CP-YYYY-NNN
 */
function generate_proposal_code(): string {
    $year  = date('Y');
    $count = (int) db_query(
        "SELECT COUNT(*) FROM ContractProposal WHERE YEAR(CreatedAt) = ?",
        [$year]
    )->fetchColumn();
    $code = 'CP-' . $year . '-' . str_pad($count + 1, 3, '0', STR_PAD_LEFT);
    while (db_query("SELECT 1 FROM ContractProposal WHERE ProposalCode = ?", [$code])->fetchColumn()) {
        $count++;
        $code = 'CP-' . $year . '-' . str_pad($count + 1, 3, '0', STR_PAD_LEFT);
    }
    return $code;
}

/**
 * Badge for a demo digital signing request status.
 * Signed is always displayed as "Signed (Demo)" — never as a legal signature.
 */
function dsig_request_badge(string $status): string {
    $map = [
        'Pending'              => ['badge-pending',  'status.Pending'],
        'AwaitingConfirmation' => ['badge-review',   'status.AwaitingConfirmation'],
        'Processing'           => ['badge-review',   'status.Processing'],
        'Signed'               => ['badge-signed',   'Signed (Demo)'],
        'Rejected'             => ['badge-rejected', 'status.Rejected'],
        'Failed'               => ['badge-rejected', 'status.Failed'],
        'Cancelled'            => ['badge-cancelled','status.Cancelled'],
    ];
    [$class, $key] = $map[$status] ?? ['badge-draft', null];
    $label = $key !== null ? t_label($key, $status) : $status;
    return '<span class="badge ' . $class . '">' . e($label) . '</span>';
}

/** Badge for a demo certificate effective status. */
function dsig_cert_badge(string $status): string {
    $map = [
        'Active'            => ['badge-active',    'Active'],
        'ExpiringSoon'      => ['badge-pending',   'Expiring Soon'],
        'Expired'           => ['badge-rejected',  'Expired'],
        'Revoked'           => ['badge-rejected',  'Revoked'],
        'Inactive'          => ['badge-draft',     'Inactive'],
        'PendingActivation' => ['badge-review',    'Pending Activation'],
    ];
    [$class, $label] = $map[$status] ?? ['badge-draft', $status];
    return '<span class="badge ' . $class . '">' . e(__($label)) . '</span>';
}

/**
 * Badge for a provider integration status. Only the four states agreed
 * for this demo module exist; "Live Integration" is never shown unless a
 * real integration has actually been implemented and verified.
 */
function dsig_integration_badge(string $status): string {
    $map = [
        'Demo Only'              => ['sig-int-demo', 'Demo Only'],
        'Not Connected'          => ['sig-int-off',  'Not Connected'],
        'Configuration Required' => ['sig-int-warn', 'Configuration Required'],
        'Live Integration'       => ['badge-approved', 'Live Integration'],
    ];
    [$class, $label] = $map[$status] ?? ['sig-int-demo', 'Demo Only'];
    return '<span class="sig-int-badge ' . $class . '">' . e(__($label)) . '</span>';
}

/**
 * Neutral provider wordmark tile. Official logo files are intentionally not
 * embedded (reproducing them inaccurately is not acceptable), so the module
 * uses a plain wordmark tile next to the provider's official name.
 */
function dsig_provider_mark(array $provider, string $size = 'md'): string {
    $key = strtolower((string)($provider['LogoKey'] ?? ''));
    $initials = [
        'vnpt' => 'VNPT',
    ][$key] ?? strtoupper(mb_substr((string)($provider['ProviderName'] ?? 'P'), 0, 2));
    $name = (string)($provider['ProviderName'] ?? $provider['ProviderOrganization'] ?? 'Provider');
    return '<span class="sig-mark sig-mark-' . e($key ?: 'default') . ' sig-mark-' . e($size) . '"'
        . ' role="img" aria-label="' . e($name) . ' wordmark" title="' . e($name) . '">'
        . e($initials) . '</span>';
}

/** Badge for a certificate verification result. */
function dsig_verify_badge(string $status): string {
    $map = [
        'Integrity Verified (Demo)' => 'badge-approved',
        'Document Modified'         => 'badge-rejected',
        'Verification Failed'       => 'badge-rejected',
    ];
    $class = $map[$status] ?? 'badge-draft';
    return '<span class="badge ' . $class . '">' . e(__($status)) . '</span>';
}

/** Truncate a SHA-256 hash for table display. */
function dsig_short_hash(?string $hash, int $len = 16): string {
    $hash = (string)$hash;
    if ($hash === '') {
        return '—';
    }
    return strlen($hash) > $len ? substr($hash, 0, $len) . '…' : $hash;
}
