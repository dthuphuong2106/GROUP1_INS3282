<?php
/**
 * Application Configuration
 * Vinamilk Contract & Document Lifecycle Management System
 */

// ---------------------------------------------------------------
// Load .env file (simple key=value parser, no extra libraries)
// Searches in order:
//   1. vinamilk/.env          (dirname(__DIR__) = project root)
//   2. parent directory/.env  (one level above, where the user may place it)
// ---------------------------------------------------------------
(function () {
    $candidates = [
        dirname(__DIR__) . DIRECTORY_SEPARATOR . '.env',                // vinamilk/.env
        dirname(dirname(__DIR__)) . DIRECTORY_SEPARATOR . '.env',       // GROUP1_INS328201 (1)/.env
    ];
    $envFile = null;
    foreach ($candidates as $candidate) {
        if (file_exists($candidate)) { $envFile = $candidate; break; }
    }
    if ($envFile === null) return;

    foreach (file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) as $line) {
        $line = trim($line);
        if ($line === '' || $line[0] === '#') continue;
        if (strpos($line, '=') === false) continue;
        [$key, $val] = array_map('trim', explode('=', $line, 2));
        $val = trim($val, '"\'');   // strip optional surrounding quotes
        $val = trim($val);          // strip any accidental leading/trailing spaces
        if ($key !== '' && $val !== '' && !getenv($key)) {
            putenv("$key=$val");
        }
    }
})();

// ---------------------------------------------------------------
// Environment
// ---------------------------------------------------------------
define('APP_NAME',    'Vinamilk CDM');
define('APP_TITLE',   'Contract & Document Management');
define('APP_VERSION', '1.0.0');
define('BASE_PATH',   dirname(__DIR__));

// ---------------------------------------------------------------
// Base URL
// ---------------------------------------------------------------
// Every generated link (contracts, documents, signature pages, …) is built
// from BASE_URL. Resolve it from the current request so the application keeps
// working when it is served from a different host, port or folder name (for
// example a copy of the project, a renamed folder, or a teammate's machine).
//
//   1. APP_BASE_URL environment variable, when set (see .env.example).
//   2. The scheme/host/folder of the request that is being served.
//   3. A safe default for CLI scripts, which have no HTTP request.
(function () {
    $override = getenv('APP_BASE_URL') ?: getenv('RENDER_EXTERNAL_URL');
    if (is_string($override) && trim($override) !== '') {
        define('BASE_URL', rtrim(trim($override), '/'));
        return;
    }

    $host = $_SERVER['HTTP_HOST'] ?? '';
    if ($host === '') {
        // CLI (seeders, migrations): no request context available.
        define('BASE_URL', 'http://localhost/GROUP1_INS328201/vinamilk');
        return;
    }

    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
          || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https');
    $scheme = $https ? 'https' : 'http';

    // SCRIPT_NAME is e.g. /GROUP1_INS328201/vinamilk/pages/contracts.php.
    $script = str_replace('\\', '/', $_SERVER['SCRIPT_NAME'] ?? '/index.php');
    $dir    = rtrim(str_replace('\\', '/', dirname($script)), '/');
    foreach (['/pages', '/api'] as $sub) {
        if ($dir === $sub || str_ends_with($dir, $sub)) {
            $dir = substr($dir, 0, -strlen($sub));
            break;
        }
    }

    // SCRIPT_NAME is decoded, so a folder containing a space must be
    // re-encoded before it is used in generated URLs.
    $dir = str_replace(' ', '%20', $dir);

    define('BASE_URL', $scheme . '://' . $host . $dir);
})();

// ---------------------------------------------------------------
// Database
// ---------------------------------------------------------------
// Use the local XAMPP defaults only outside Render.
define('DB_HOST', getenv('DB_HOST') ?: '127.0.0.1');
define('DB_PORT', getenv('DB_PORT') ?: (getenv('RENDER') ? '4000' : '3306'));
define('DB_NAME', getenv('DB_NAME') ?: 'vinamilk_clm');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASSWORD') !== false ? getenv('DB_PASSWORD') : (string)getenv('DB_PASS'));
define('DB_SSL_CA', getenv('DB_SSL_CA') ?: (
    getenv('RENDER') || str_ends_with(strtolower(DB_HOST), '.tidbcloud.com')
        ? '/etc/ssl/certs/ca-certificates.crt' : ''
));
define('DB_CHARSET', 'utf8mb4');

// ---------------------------------------------------------------
// File Upload
// ---------------------------------------------------------------
// Store outside public web root when possible; falls back to storage/ dir
define('UPLOAD_DIR',      BASE_PATH . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'documents');
define('UPLOAD_MAX_MB',   10);
define('UPLOAD_ALLOWED',  ['application/pdf', 'application/msword',
                            'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
                            'application/vnd.ms-excel',
                            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
                            'image/png', 'image/jpeg']);
define('UPLOAD_EXT_ALLOWED', ['pdf','doc','docx','xls','xlsx','png','jpg','jpeg']);

// ---------------------------------------------------------------
// Session
// ---------------------------------------------------------------
define('SESSION_NAME',    'vmcdm_session');
define('SESSION_LIFETIME', 7200);  // 2 hours

// ---------------------------------------------------------------
// Security
// ---------------------------------------------------------------
define('CSRF_TOKEN_NAME', 'csrf_token');

// ---------------------------------------------------------------
// Pagination
// ---------------------------------------------------------------
define('DEFAULT_PAGE_SIZE', 15);

// ---------------------------------------------------------------
// Error display (off unless APP_DEBUG explicitly enables it)
// ---------------------------------------------------------------
define('DEV_MODE', filter_var(getenv('APP_DEBUG') ?: '0', FILTER_VALIDATE_BOOLEAN));

ini_set('log_errors', '1');
ini_set('display_errors', DEV_MODE ? '1' : '0');
ini_set('display_startup_errors', DEV_MODE ? '1' : '0');
error_reporting(E_ALL);
// ---------------------------------------------------------------
// Gemini AI Configuration
// ---------------------------------------------------------------
define('GEMINI_API_KEY', getenv('GEMINI_API_KEY') ?: '');
define('GEMINI_MODEL',   getenv('GEMINI_MODEL')   ?: 'gemini-3.5-flash-lite');

// ---------------------------------------------------------------
// Digital Signature Configuration
// ---------------------------------------------------------------
// Signed PDFs are stored under storage/ (web-inaccessible).
define('SIGNATURE_DIR', BASE_PATH . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'signatures');

// External PKI / e-signature provider.
//   'none'    → internal electronic signature only. The system still runs the
//               full confirmation workflow, generates a signed PDF and records
//               SHA-256 integrity metadata, but this is NOT a qualified
//               (legally-recognised) digital signature.
//   'viettel' / 'vina' / ... → integration point for a real provider; a
//               SignatureProvider implementation must be supplied before this
//               is trusted legally.
define('SIGNATURE_PROVIDER', getenv('SIGNATURE_PROVIDER') ?: 'none');
define('SIGNATURE_PROVIDER_CONFIGURED', SIGNATURE_PROVIDER !== 'none');

// Digital Signature demo module: VNPT SmartCA is the sole configured provider.
// The UI never offers a provider choice; the corresponding
// DigitalSignatureProvider row is resolved by this code.
define('DSIG_PROVIDER_CODE', 'VNPT_SMARTCA');

define('SIGNATURE_ORG_NAME', 'Vinamilk');
define('SIGNATURE_ORG_DEPT', 'Contract & Document Management');

// TrueType font embedded into the signed PDF so Vietnamese renders correctly.
define('SIGNATURE_FONT_PATH', getenv('SIGNATURE_FONT_PATH') ?: 'C:/Windows/Fonts/arial.ttf');

// ---------------------------------------------------------------
// Internationalisation
// ---------------------------------------------------------------
require_once __DIR__ . '/i18n.php';
