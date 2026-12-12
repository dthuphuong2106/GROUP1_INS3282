<?php
/**
 * Database Connection — PDO singleton
 */
require_once __DIR__ . '/config.php';

function get_db(): PDO {
    static $pdo = null;
    if ($pdo !== null) {
        return $pdo;
    }
    $dsn = sprintf(
        'mysql:host=%s;port=%s;dbname=%s;charset=%s',
        DB_HOST, DB_PORT, DB_NAME, DB_CHARSET
    );
    $options = [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ];
    if (getenv('RENDER') && (!getenv('DB_HOST') || !getenv('DB_USER') || DB_PASS === '')) {
        error_log('Missing Render database credentials');
        http_response_code(503);
        die(render_db_error());
    }
    if (DB_SSL_CA !== '') {
        if (!is_readable(DB_SSL_CA)) {
            error_log('Database CA bundle unavailable');
            http_response_code(503);
            die(render_db_error());
        }
        $options[PDO::MYSQL_ATTR_SSL_CA] = DB_SSL_CA;
        $options[PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT] = true;
    }
    try {
        $pdo = new PDO($dsn, DB_USER, DB_PASS, $options);
    } catch (PDOException $e) {
        error_log('Database connection failed, SQLSTATE ' . $e->getCode());
        if (DEV_MODE) {
            error_log('DB connection failed: ' . $e->getMessage());
        }
        // Render a clean error instead of a raw PHP exception
        http_response_code(503);
        die(render_db_error());
    }
    return $pdo;
}

function render_db_error(): string {
    return '<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Database Unavailable — Vinamilk CDM</title>
<style>
*{box-sizing:border-box}
body{font-family:Inter,-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif;
  background:#f4f6fa;color:#0b1a2b;display:flex;align-items:center;justify-content:center;
  min-height:100vh;margin:0;padding:24px;-webkit-font-smoothing:antialiased}
.box{background:#fff;border:1px solid #e6ebf2;border-radius:14px;
  box-shadow:0 20px 48px -12px rgba(15,39,66,.18);padding:44px 40px;max-width:460px;width:100%;text-align:center}
.brand{display:inline-flex;align-items:center;justify-content:center;width:52px;height:52px;border-radius:14px;
  background:linear-gradient(135deg,#1761a8,#0f2742);color:#fff;font-weight:800;font-size:22px;margin-bottom:20px}
h1{font-size:18px;font-weight:700;color:#0f2742;margin:0 0 10px}
p{color:#54637a;font-size:13.5px;line-height:1.65;margin:0}
p strong{color:#0b1a2b;font-weight:600}
.tip{margin-top:18px;padding-top:16px;border-top:1px solid #e6ebf2;font-size:12px;color:#7c8aa0}
</style>
</head><body><div class="box">
<div class="brand">V</div>
<h1>Database Unavailable</h1>
<p>The application cannot connect to the database. Please try again later.</p>
<p class="tip">The connection will be retried automatically on your next request.</p>
</div></body></html>';
}

/**
 * Convenience: run a query with bound params, return statement.
 */
function db_query(string $sql, array $params = []): PDOStatement {
    $stmt = get_db()->prepare($sql);
    $stmt->execute($params);
    return $stmt;
}
