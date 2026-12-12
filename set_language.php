<?php
/**
 * set_language.php — language switcher endpoint (POST only).
 *
 * Accepts: lang=en|vi, return=<relative path>, csrf_token
 * Stores the choice in the session, a long-lived cookie, and — when the user
 * is signed in — on their account (Account.PreferredLanguage).
 */
require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/includes/db.php';
require_once __DIR__ . '/includes/helpers.php';

session_start_safe();

/**
 * Reduce a candidate redirect value to a safe path relative to BASE_URL.
 * Rejects protocol-relative, absolute foreign URLs, backslashes and CR/LF.
 */
function i18n_safe_return(?string $value): string
{
    $fallback = 'index.php';
    $value = trim((string)$value);

    if ($value === '') {
        return $fallback;
    }

    if (preg_match('#^https?://#i', $value)) {
        $base = rtrim(BASE_URL, '/');
        if (str_starts_with($value, $base . '/')) {
            $value = substr($value, strlen($base) + 1);
        } elseif ($value === $base) {
            return $fallback;
        } else {
            return $fallback;
        }
    }

    $value = ltrim($value, '/');

    if ($value === '') {
        return $fallback;
    }
    if (str_starts_with($value, '/') || str_contains($value, '\\')) {
        return $fallback;
    }
    if (preg_match('#[\r\n]#', $value)) {
        return $fallback;
    }
    if (!preg_match('#^(?:index\.php|login\.php|pages/[A-Za-z0-9_\-/]+\.php)(?:\?[^\s]*)?$#', $value)) {
        return $fallback;
    }

    return $value;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . BASE_URL . '/index.php');
    exit;
}

$return = i18n_safe_return($_POST['return'] ?? ($_SERVER['HTTP_REFERER'] ?? ''));

if (!verify_csrf()) {
    http_response_code(400);
    header('Location: ' . BASE_URL . '/' . $return);
    exit;
}

$lang = (string)($_POST['lang'] ?? '');

if (!is_supported_language($lang)) {
    http_response_code(400);
    echo 'Unsupported language.';
    exit;
}

$accountId = is_logged_in() ? (int)($_SESSION['account_id'] ?? 0) : 0;
set_language($lang, $accountId ?: null);

$user = current_user();
audit('LANGUAGE_CHANGED', 'Account', $user['account_id'] ?: null, ['lang' => $lang]);

header('Location: ' . BASE_URL . '/' . $return);
exit;
