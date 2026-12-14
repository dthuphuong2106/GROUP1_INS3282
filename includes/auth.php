<?php
/**
 * Authentication & Session helpers
 * Adapted for vinamilk_clm schema:
 *   Account (AccountID, RoleID, Email, PasswordHash, Status)
 *   Staff   (StaffID, AccountID, DepartmentID, FullName, Position)
 *   Role    (RoleID, RoleName)
 *   Department (DepartmentID, DepartmentName)
 */
require_once __DIR__ . '/config.php';

function session_start_safe(): void {
    if (session_status() === PHP_SESSION_NONE) {
        session_name(SESSION_NAME);
        session_set_cookie_params([
            'lifetime' => SESSION_LIFETIME,
            'path'     => '/',
            'secure'   => false,
            'httponly' => true,
            'samesite' => 'Lax',
        ]);
        session_start();
    }
}

function is_logged_in(): bool {
    session_start_safe();
    return isset($_SESSION['user_id']) && !empty($_SESSION['user_id']);
}

function require_login(): void {
    if (!is_logged_in()) {
        header('Location: ' . BASE_URL . '/login.php');
        exit;
    }
}

function require_role(string ...$roles): void {
    require_login();
    $user_role = $_SESSION['user_role'] ?? '';
    if (!in_array($user_role, $roles, true)) {
        http_response_code(403);
        include __DIR__ . '/../pages/403.php';
        exit;
    }
}

function current_user(): array {
    session_start_safe();
    return [
        'id'        => $_SESSION['user_id']       ?? 0,
        'account_id'=> $_SESSION['account_id']    ?? 0,
        'staff_id'  => $_SESSION['staff_id']      ?? '',
        'name'      => $_SESSION['user_name']      ?? '',
        'email'     => $_SESSION['user_email']     ?? '',
        'role'      => $_SESSION['user_role']      ?? '',
        'role_name' => $_SESSION['user_role_name'] ?? '',
        'dept'      => $_SESSION['user_dept']      ?? '',
        'position'  => $_SESSION['user_position']  ?? '',
        'initials'  => $_SESSION['user_initials']  ?? 'U',
        'is_internal' => $_SESSION['is_internal']  ?? false,
    ];
}

/**
 * Populate the session from a joined Account+Staff+Role+Department row.
 * The query that produces $row is in login.php.
 *
 * Role semantics:
 *   RoleName = 'Manager/Admin'  → internal, can approve
 *   RoleName = 'Staff'          → internal, creates contracts
 *   RoleName = 'External'       → counterparty portal user (read-only in this app)
 */
function login_user(array $row): void {
    session_start_safe();
    session_regenerate_id(true);
    unset($_SESSION[CSRF_TOKEN_NAME], $_SESSION['csrf_forms'], $_SESSION['csrf_used'],
          $_SESSION['sign_forms'], $_SESSION['last_signing_post']);

    $role_name = $row['RoleName'] ?? '';

    // Normalised role key used throughout the app for permission checks
    $role_key = match($role_name) {
        'Manager/Admin' => 'admin',
        'Staff'         => 'staff',
        'External'      => 'external',
        default         => 'staff',
    };

    // Build initials from FullName (Staff) or from email prefix (External/no staff)
    $full_name = $row['FullName'] ?? '';
    if ($full_name) {
        $parts = explode(' ', $full_name);
        $initials = mb_strtoupper(
            mb_substr($parts[0], 0, 1) . mb_substr(end($parts), 0, 1)
        );
    } else {
        $initials = mb_strtoupper(mb_substr($row['Email'] ?? 'U', 0, 2));
    }

    $_SESSION['user_id']       = $row['AccountID'];   // primary key used everywhere
    $_SESSION['account_id']    = $row['AccountID'];
    $_SESSION['staff_id']      = $row['StaffID'] ?? '';
    $_SESSION['user_name']     = $full_name ?: ($row['Email'] ?? '');
    $_SESSION['user_email']    = $row['Email'] ?? '';
    $_SESSION['user_role']     = $role_key;
    $_SESSION['user_role_name']= $role_name;
    $_SESSION['user_dept']     = $row['DepartmentName'] ?? '';
    $_SESSION['user_position'] = $row['Position'] ?? '';
    $_SESSION['user_initials'] = $initials;
    $_SESSION['is_internal']   = in_array($role_key, ['admin', 'staff']);

    // Apply the user's saved language (an explicit guest choice wins and is
    // written back to the profile so it follows them across devices).
    apply_language_on_login($row['PreferredLanguage'] ?? null, (int)$row['AccountID']);
}

function logout_user(): void {
    session_start_safe();
    $_SESSION = [];
    session_destroy();
}

// ---------------------------------------------------------------
// CSRF helpers
// ---------------------------------------------------------------
function csrf_token(): string {
    session_start_safe();
    if (empty($_SESSION[CSRF_TOKEN_NAME])) {
        $_SESSION[CSRF_TOKEN_NAME] = bin2hex(random_bytes(32));
    }
    return $_SESSION[CSRF_TOKEN_NAME];
}

// Each HTML form gets an independent one-use token. The API token stays
// stable for this session, even after another tab submits a form.
function csrf_field(): string {
    session_start_safe();
    $token = bin2hex(random_bytes(32));
    $_SESSION['csrf_forms'][$token] = $_SESSION['account_id'] ?? 0;
    if (count($_SESSION['csrf_forms']) > 1024) {
        $_SESSION['csrf_forms'] = array_slice($_SESSION['csrf_forms'], -768, null, true);
    }
    return '<input type="hidden" name="' . CSRF_TOKEN_NAME . '" value="' . $token . '">';
}

function verify_csrf(): bool {
    $token = $_POST[CSRF_TOKEN_NAME] ?? ($_SERVER['HTTP_X_CSRF_TOKEN'] ?? '');
    if (!is_string($token) || $token === '') return false;

    $actor = $_SESSION['account_id'] ?? 0;
    if (isset($_SESSION['csrf_forms'][$token]) && $_SESSION['csrf_forms'][$token] === $actor) {
        unset($_SESSION['csrf_forms'][$token]);
        // Remember only digests, never credentials, form values or uploaded bytes.
        $digest = csrf_submission_digest($actor);
        $_SESSION['csrf_used'][$token] = [$digest, time()];
        $_SESSION['csrf_used'] = array_slice($_SESSION['csrf_used'], -32, null, true);
        return true;
    }
    if (isset($_SESSION['csrf_used'][$token])) {
        [$digest, $when] = $_SESSION['csrf_used'][$token];
        $url = $_SERVER['REQUEST_URI'] ?? '';
        // A duplicate POST may arrive after a successful commit. Read the
        // current page without running the action or asserting success.
        if (time() - $when < 90 && hash_equals($digest, csrf_submission_digest($actor))
            && preg_match('~^/[a-zA-Z0-9_./-]+[.]php(?:[?][^[:cntrl:]]*)?$~D', $url)
            && !str_starts_with($url, '//')) {
            header('Location: ' . $url, true, 303);
            exit;
        }
        return false;
    }
    // AJAX clients send the session token, including in multipart bodies.
    return isset($_SESSION[CSRF_TOKEN_NAME]) && hash_equals($_SESSION[CSRF_TOKEN_NAME], $token);
}

function csrf_submission_digest(int $actor): string {
    $files = [];
    foreach ($_FILES as $key => $file) {
        $files[$key] = [$file['name'] ?? null, $file['size'] ?? null, $file['error'] ?? null];
    }
    return hash('sha256', serialize([$actor, $_SERVER['REQUEST_URI'] ?? '', $_POST, $files]));
}

// Signing forms additionally bind the action, destination and target record.
function signing_field(string $action, string $back, int $target = 0): string {
    session_start_safe();
    $nonce = bin2hex(random_bytes(32));
    $forms = array_slice($_SESSION['sign_forms'] ?? [], -63, null, true);
    $forms[$nonce] = [$_SESSION['account_id'], $action, $back, $target, time()];
    $_SESSION['sign_forms'] = $forms;
    return '<input type="hidden" name="sign_nonce" value="' . $nonce . '">';
}

// A second identical submission can arrive after the first consumed its token.
// Redirect only to a read-only GET. Never execute the action again or report
// success on the basis of this receipt. Other invalid tokens still fail.
function verify_signing_post(string $back): bool {
    $action = $_POST['post_action'] ?? '';
    if (array_key_exists('sign_nonce', $_POST)) {
        $key = $_POST['sign_nonce'];
        if (!is_string($key) || !isset($_SESSION['sign_forms'][$key])) return false;
        $form = $_SESSION['sign_forms'][$key];
        [$actor, $expected, $url, $target, $issued] = $form;
        $field = $action === 'request_confirm' ? 'request_id' : 'signature_id';
        if ($actor !== ($_SESSION['account_id'] ?? null) || $action !== $expected
            || $back !== $url || time() - $issued > 1800
            || ($_POST[$field] ?? '0') !== (string)$target) return false;
        $digest = hash('sha256', serialize($_POST));
        if (isset($form[5])) {
            if (!hash_equals($form[5], $digest)) return false;
            header('Location: ' . $back, true, 303);
            exit;
        }
        $_SESSION['sign_forms'][$key][5] = $digest;
        return true;
    }
    if (!is_string($action) || (!str_starts_with($action, 'signature_')
        && !in_array($action, ['initiate_signature', 'request_confirm'], true))) {
        return verify_csrf();
    }
    $fingerprint = hash('sha256', serialize([$_SESSION['account_id'] ?? null, $back, $_POST, $_SERVER['HTTP_X_CSRF_TOKEN'] ?? '']));
    [$previous, $when] = $_SESSION['last_signing_post'] ?? ['', 0];
    if (verify_csrf() && !hash_equals($previous, $fingerprint)) {
        // Legacy signing forms used the session token as a single-use value.
        unset($_SESSION[CSRF_TOKEN_NAME]);
        $_SESSION['last_signing_post'] = [$fingerprint, time()];
        return true;
    }
    if (time() - $when < 90 && hash_equals($previous, $fingerprint)) {
        header('Location: ' . $back, true, 303);
        exit;
    }
    return false;
}
