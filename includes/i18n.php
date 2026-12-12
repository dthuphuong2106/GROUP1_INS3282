<?php
/**
 * Internationalisation (i18n) layer.
 *
 * Design notes
 * ------------
 * - Translation keys are the English source strings themselves for most UI
 *   text (e.g. __('Sign out')).  Stable machine values that must not depend on
 *   English wording use explicit keys: status.Draft, role.admin, js.*, etc.
 * - Dictionaries live in app/Languages/{en,vi}.php. Each language file merges
 *   every partial found in app/Languages/{lang}/*.php so translation work can
 *   be split across modules without merge conflicts.
 * - Missing keys fall back to the key itself, so untranslated strings still
 *   render (in English) instead of showing a raw placeholder or error.
 * - Language selection precedence: session → cookie → 'en'.
 */

if (!defined('I18N_COOKIE_NAME')) {
    define('I18N_COOKIE_NAME', 'vnm_lang');
}

/**
 * Supported languages. Values are the native display names.
 *
 * @return array<string,string>
 */
function supported_languages(): array
{
    return [
        'en' => 'English',
        'vi' => 'Tiếng Việt',
    ];
}

/**
 * True when $code is one of the supported language codes.
 */
function is_supported_language($code): bool
{
    return is_string($code) && array_key_exists($code, supported_languages());
}

/**
 * Coerce an arbitrary value to a safe language code (defaults to English).
 */
function normalize_language($code): string
{
    return is_supported_language($code) ? $code : 'en';
}

/**
 * Boot the PHP session if it has not been started yet.
 * Prefers the shared helper from auth.php when it is already available.
 */
function i18n_boot_session(): void
{
    if (session_status() !== PHP_SESSION_NONE) {
        return;
    }

    if (function_exists('session_start_safe')) {
        session_start_safe();
        return;
    }

    session_name(defined('SESSION_NAME') ? SESSION_NAME : 'vmcdm_session');
    session_set_cookie_params([
        'lifetime' => defined('SESSION_LIFETIME') ? SESSION_LIFETIME : 7200,
        'path'     => '/',
        'secure'   => false,
        'httponly' => true,
        'samesite' => 'Lax',
    ]);
    session_start();
}

/**
 * Resolve the language active for the current request.
 */
function current_language(): string
{
    i18n_boot_session();

    if (!empty($_SESSION['lang'])) {
        return normalize_language($_SESSION['lang']);
    }
    if (!empty($_COOKIE[I18N_COOKIE_NAME])) {
        return normalize_language($_COOKIE[I18N_COOKIE_NAME]);
    }
    return 'en';
}

/**
 * Persist the language choice for this browser.
 */
function i18n_set_cookie(string $lang): void
{
    if (headers_sent()) {
        return;
    }
    setcookie(I18N_COOKIE_NAME, $lang, [
        'expires'  => time() + 31536000, // 1 year
        'path'     => '/',
        'secure'   => false,
        'httponly' => false,
        'samesite' => 'Lax',
    ]);
    $_COOKIE[I18N_COOKIE_NAME] = $lang;
}

/**
 * Load the merged translation map for a language (cached per request).
 *
 * @return array<string,string>
 */
function translation_map(?string $lang = null): array
{
    static $cache = [];

    $lang = normalize_language($lang ?? current_language());

    if (!isset($cache[$lang])) {
        $file = dirname(__DIR__) . '/app/Languages/' . $lang . '.php';
        $map  = is_file($file) ? require $file : [];
        if (!is_array($map)) {
            $map = [];
        }

        if ($lang !== 'en') {
            // English acts as the fallback base for untranslated keys.
            $map = array_replace(translation_map('en'), $map);
        }

        $cache[$lang] = $map;
    }

    return $cache[$lang];
}

/**
 * Translate a key with optional :param / {param} replacements.
 *
 * @param string $key    Translation key (often the English source string).
 * @param array  $params Replacement values, e.g. ['count' => 3].
 */
function __($key, array $params = []): string
{
    $map  = translation_map();
    $text = $map[$key] ?? null;

    if ($text === null) {
        $text = (string)$key; // English source fallback
    }

    if ($params) {
        $replace = [];
        foreach ($params as $name => $value) {
            $replace[':' . $name]  = (string)$value;
            $replace['{' . $name . '}'] = (string)$value;
        }
        $text = strtr($text, $replace);
    }

    return $text;
}

/**
 * Translate and HTML-escape, ready for direct output in views.
 */
function te($key, array $params = []): string
{
    $text = __($key, $params);
    if (function_exists('e')) {
        return e($text);
    }
    return htmlspecialchars($text, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

/**
 * All js.* strings for the active language, to be embedded in a page.
 *
 * @return array<string,string>
 */
function js_translations(): array
{
    $map = translation_map();
    $js  = [];
    foreach ($map as $key => $value) {
        if (is_string($key) && strncmp($key, 'js.', 3) === 0) {
            $js[$key] = $value;
        }
    }
    return $js;
}

/**
 * Store a language preference on the account, when the column is present.
 * Silently ignores failures so the app keeps working before migration 005.
 */
function persist_language_preference(int $accountId, string $lang): void
{
    if ($accountId <= 0 || !function_exists('db_query')) {
        return;
    }
    try {
        db_query(
            "UPDATE Account SET PreferredLanguage = ? WHERE AccountID = ?",
            [normalize_language($lang), $accountId]
        );
    } catch (Throwable) {
        // Column not migrated yet (or DB unavailable) — non-fatal.
    }
}

/**
 * Apply a new language choice to the session, cookie and (if logged in) DB.
 */
function set_language(string $lang, ?int $accountId = null): bool
{
    if (!is_supported_language($lang)) {
        return false;
    }

    i18n_boot_session();
    $_SESSION['lang'] = $lang;
    i18n_set_cookie($lang);

    if ($accountId === null && !empty($_SESSION['account_id'])) {
        $accountId = (int)$_SESSION['account_id'];
    }
    if ($accountId) {
        persist_language_preference((int)$accountId, $lang);
    }

    return true;
}

/**
 * Activate the stored profile preference for a freshly authenticated user.
 * An explicit cookie choice (made on the login screen) takes precedence and is
 * written back to the profile so it follows the user across devices.
 */
function apply_language_on_login(?string $dbPreference, int $accountId): void
{
    $cookieChoice = isset($_COOKIE[I18N_COOKIE_NAME]) ? $_COOKIE[I18N_COOKIE_NAME] : null;

    if (is_supported_language($cookieChoice)) {
        set_language($cookieChoice, $accountId);
        return;
    }

    $lang = is_supported_language($dbPreference) ? $dbPreference : 'en';
    set_language($lang, $accountId);
}
