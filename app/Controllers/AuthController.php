<?php
/**
 * AuthController
 *
 * Handles login page display and authentication POST.
 * Replicates the exact logic from login.php.
 */
class AuthController
{
    private AuthModel $model;

    private const DEMO_ACCOUNTS = [
        'admin' => ['khoavd@vinamilk.com.vn', 'Manager/Admin'],
        'staff' => ['maitt@vinamilk.com.vn', 'Staff'],
        'user'  => ['an.nguyen@abclogistics.vn', 'External'],
    ];

    public function __construct()
    {
        $this->model = new AuthModel();
    }

    public function login(): void
    {
        session_start_safe();

        // ── Already logged in? Redirect to dashboard ───────────
        if (is_logged_in()) {
            header('Location: ' . BASE_URL . '/index.php');
            exit;
        }

        // One-click access is explicitly opt-in for a public demo deployment.
        $local = !getenv('RENDER') && in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true);
        $demoPassword = (string)getenv('DEMO_QUICK_LOGIN_PASSWORD');
        if ($local && $demoPassword === '') $demoPassword = 'password';
        $oneClick = $demoPassword !== '';
        $accounts = self::DEMO_ACCOUNTS;

        // ── POST: process login ─────────────────────────────────
        $error    = '';
        $email    = '';
        $remember = false;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $result = $this->handleLoginPost($demoPassword);
            $error    = $result['error'];
            $email    = $result['email'];
            $remember = $result['remember'];
            // If login succeeds, handleLoginPost() redirects and never returns
        }

        // ── Render login view ────────────────────────────────────
        require __DIR__ . '/../Views/auth/login.php';
    }

    /**
     * Handle POST login submission.
     * On success: redirects to index.php and never returns.
     * On failure: returns error details.
     *
     * @return array ['error' => string, 'email' => string, 'remember' => bool]
     */
    private function handleLoginPost(string $demoPassword): array
    {
        $email    = trim($_POST['email']    ?? '');
        $password =       $_POST['password'] ?? '';
        $remember = !empty($_POST['remember']);

        if (!verify_csrf()) {
            return [
                'error'    => __('Security token mismatch. Please refresh the page and try again.'),
                'email'    => $email,
                'remember' => $remember,
            ];
        }

        $quick = $_POST['quick_login'] ?? null;
        if ($quick !== null) {
            if (!is_string($quick) || !isset(self::DEMO_ACCOUNTS[$quick]) || $demoPassword === '') {
                return ['error' => __('Access denied.'), 'email' => '', 'remember' => false];
            }
            [$email, $expectedRole] = self::DEMO_ACCOUNTS[$quick];
            $password = $demoPassword;
        }

        if (!$email || !$password) {
            return [
                'error'    => __('Please enter your email address and password.'),
                'email'    => $email,
                'remember' => $remember,
            ];
        }

        $row = $this->model->findByEmail($email);

        if (!$row || (isset($expectedRole) && $row['RoleName'] !== $expectedRole)) {
            return [
                'error'    => __('Invalid email or password. Please try again.'),
                'email'    => $email,
                'remember' => $remember,
            ];
        }

        if ($row['Status'] !== 'Active') {
            return [
                'error'    => __('Your account is not active. Please contact the system administrator.'),
                'email'    => $email,
                'remember' => $remember,
            ];
        }

        if (!password_verify($password, $row['PasswordHash'])) {
            audit('LOGIN_FAILED', 'Account', null, ['email' => $email]);
            return [
                'error'    => __('Invalid email or password. Please try again.'),
                'email'    => $email,
                'remember' => $remember,
            ];
        }

        // ── Success: log in and redirect ──────────────────────
        login_user($row);
        $this->model->updateLastLogin($row['AccountID']);
        audit('LOGIN', 'Account', $row['AccountID'], ['role' => $row['RoleName']]);

        header('Location: ' . BASE_URL . '/index.php');
        exit;
    }
}
