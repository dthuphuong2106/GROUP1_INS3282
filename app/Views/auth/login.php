<?php
/**
 * View: Login page
 *
 * Expected variables from AuthController::login():
 *   $error    string
 *   $email    string
 *   $remember bool
 *   $is_dev   bool
 *
 * This is a completely self-contained view (no layout_head/layout_foot).
 */
?>
<!DOCTYPE html>
<html lang="<?= e(current_language()) ?>">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= te('Sign In') ?> — Vinamilk CLM</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<?= BASE_URL ?>/assets/css/app.css">

</head>
<body class="lp-body">

<div class="lp-wrap">
<div class="lp-card">

  <!-- ══════════════════════════════════
       LEFT PANEL
       ══════════════════════════════════ -->
  <div class="lp-left">

    <!-- Top badge -->
    <div class="lp-badge" style="position:relative;z-index:1;">
      <span class="lp-badge-dot"></span>
      <?= te('Contract Lifecycle') ?>
    </div>

    <!-- Brand scene: contract sheet, approval seal and floating modules.
         Vector composition inspired by the rounded, layered brand language. -->
    <svg class="lp-art" viewBox="0 0 360 300" width="330" height="275"
         xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false">
      <defs>
        <linearGradient id="vmDoc" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#dcecff"/>
        </linearGradient>
        <linearGradient id="vmSheet" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0" stop-color="#8fd0ff" stop-opacity=".38"/>
          <stop offset="1" stop-color="#2f83c9" stop-opacity=".18"/>
        </linearGradient>
        <linearGradient id="vmSeal" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#41dd99"/><stop offset="1" stop-color="#12a05f"/>
        </linearGradient>
        <linearGradient id="vmBlue" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#2f9bff"/><stop offset="1" stop-color="#0d63b8"/>
        </linearGradient>
        <linearGradient id="vmGold" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#ffd964"/><stop offset="1" stop-color="#f0a71c"/>
        </linearGradient>
        <linearGradient id="vmCoral" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#ffa184"/><stop offset="1" stop-color="#ef5a36"/>
        </linearGradient>
        <linearGradient id="vmSky" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#8fd0ff"/><stop offset="1" stop-color="#2f83c9"/>
        </linearGradient>
      </defs>

      <!-- orbit rings -->
      <circle cx="272" cy="66" r="88" fill="none" stroke="#fff" stroke-opacity=".12"/>
      <circle cx="316" cy="188" r="52" fill="none" stroke="#fff" stroke-opacity=".09"/>

      <!-- back sheet -->
      <g transform="rotate(8 150 160)">
        <rect x="82" y="52" width="146" height="190" rx="20"
              fill="url(#vmSheet)" stroke="#fff" stroke-opacity=".22"/>
      </g>

      <!-- contract sheet -->
      <g transform="rotate(-6 172 158)">
        <rect x="96" y="60" width="152" height="196" rx="20"
              fill="url(#vmDoc)" stroke="#fff" stroke-opacity=".65" stroke-width="1.5"/>
        <rect x="118" y="84" width="58" height="10" rx="5" fill="url(#vmBlue)"/>
        <rect x="118" y="108" width="102" height="10" rx="5" fill="#c3d9f0"/>
        <rect x="118" y="126" width="76" height="8" rx="4" fill="#dbe9f8"/>
        <rect x="118" y="148" width="108" height="1.5" fill="#e2edf9"/>
        <g fill="#dceafa">
          <circle cx="125" cy="168" r="6"/><circle cx="125" cy="190" r="6"/><circle cx="125" cy="212" r="6"/>
        </g>
        <g fill="#7cc4ff">
          <rect x="138" y="164.5" width="88" height="7" rx="3.5"/>
          <rect x="138" y="186.5" width="70" height="7" rx="3.5"/>
          <rect x="138" y="208.5" width="80" height="7" rx="3.5"/>
        </g>
        <rect x="118" y="232" width="44" height="8" rx="4" fill="#eaf2fb"/>
      </g>

      <!-- approval seal -->
      <circle cx="238" cy="230" r="41" fill="none" stroke="#fff" stroke-opacity=".3" stroke-width="1.5"/>
      <circle cx="238" cy="230" r="31" fill="url(#vmSeal)"/>
      <path d="M224 231l10 11 20-24" fill="none" stroke="#fff" stroke-width="6.5"
            stroke-linecap="round" stroke-linejoin="round"/>

      <!-- floating modules -->
      <g transform="translate(52 40) rotate(-14)">
        <rect width="54" height="54" rx="15" fill="url(#vmGold)"/>
        <rect x="5" y="5" width="44" height="20" rx="10" fill="#fff" fill-opacity=".24"/>
      </g>
      <g transform="translate(36 216) rotate(14)">
        <rect width="40" height="40" rx="11" fill="url(#vmCoral)"/>
        <rect x="4" y="4" width="32" height="14" rx="7" fill="#fff" fill-opacity=".22"/>
      </g>
      <g transform="translate(292 118) rotate(18)">
        <rect width="34" height="34" rx="9" fill="url(#vmSky)"/>
        <rect x="3.5" y="3.5" width="27" height="12" rx="6" fill="#fff" fill-opacity=".24"/>
      </g>
      <g transform="translate(276 46) rotate(-10)">
        <rect width="20" height="20" rx="6" fill="url(#vmGold)"/>
      </g>

      <!-- sparkles -->
      <path d="M0-10 3 0 10 3 3 6 0 16-3 6-10 3-3 0Z"
            transform="translate(62 146)" fill="#fff" fill-opacity=".85"/>
      <path d="M0-10 3 0 10 3 3 6 0 16-3 6-10 3-3 0Z"
            transform="translate(318 214) scale(.6)" fill="#fff" fill-opacity=".7"/>
      <path d="M0-10 3 0 10 3 3 6 0 16-3 6-10 3-3 0Z"
            transform="translate(150 34) scale(.7)" fill="#ffd964" fill-opacity=".9"/>
    </svg>

    <!-- Main copy -->
    <div class="lp-left-body" style="position:relative;z-index:1;">
      <h2><?= __('Manage Contracts.<br>Simplified.') ?></h2>
      <p><?= te('Manage contract requests, documents and approvals in one place.') ?></p>
    </div>

    <!-- Footer labels -->
    <div class="lp-left-footer" style="position:relative;z-index:1;">
      <div class="lp-left-footer-item">
        <svg viewBox="0 0 24 24" fill="none" stroke-width="2">
          <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
        </svg>
        <?= te('Enterprise Security') ?>
      </div>
      <div class="lp-left-footer-sep"></div>
      <div class="lp-left-footer-item">
        <svg viewBox="0 0 24 24" fill="none" stroke-width="2">
          <rect x="2" y="7" width="20" height="14" rx="2"/>
          <path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/>
        </svg>
        Vinamilk CLM System
      </div>
    </div>

  </div><!-- /lp-left -->

  <!-- ══════════════════════════════════
       RIGHT PANEL
       ══════════════════════════════════ -->
  <div class="lp-right">

    <!-- Brand + role -->
    <div class="lp-right-top">
      <div class="lp-brand">
        <img class="lp-brand-logo" src="<?= BASE_URL ?>/assets/img/brand/vinamilk-logo.png"
             alt="Vinamilk" width="46" height="46">
        <div class="lp-brand-caption">
          <strong>Vinamilk</strong>
          <span><?= te('Contract Management System') ?></span>
        </div>
      </div>
      <div class="lp-top-actions">
        <div class="lp-role-pill">
          <span class="lp-role-pill-dot"></span>
          <?= te('Secure Login') ?>
        </div>
        <form class="lp-lang" method="post" action="<?= BASE_URL ?>/set_language.php"
              aria-label="<?= te('Language') ?>">
          <?= csrf_field() ?>
          <input type="hidden" name="return" value="/login.php">
          <?php $login_lang = current_language(); ?>
          <?php foreach (supported_languages() as $code => $label): ?>
            <?php $on = $login_lang === $code; ?>
            <button type="submit" name="lang" value="<?= e($code) ?>"
                    class="lp-lang-btn<?= $on ? ' active' : '' ?>"
                    title="<?= e($label) ?>" aria-label="<?= e($label) ?>"
                    <?= $on ? 'aria-current="true"' : '' ?>><?= e(strtoupper($code)) ?></button>
          <?php endforeach; ?>
        </form>
      </div>
    </div>

    <!-- Heading -->
    <h1 class="lp-heading"><?= te('Welcome Back') ?></h1>
    <p class="lp-subheading"><?= te('Sign in to your account') ?></p>

    <!-- Error -->
    <?php if ($error): ?>
    <div class="lp-alert">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"/>
        <line x1="12" y1="8" x2="12" y2="12"/>
        <line x1="12" y1="16" x2="12.01" y2="16"/>
      </svg>
      <span><?= e($error) ?></span>
    </div>
    <?php endif; ?>

    <!-- Login form -->
    <form id="loginForm" method="POST" action="<?= BASE_URL ?>/login.php" novalidate>
      <?= csrf_field() ?>

      <div class="lp-field">
        <label class="lp-label" for="email"><?= te('Email Address') ?></label>
        <div class="lp-input-wrap">
          <input type="email" id="email" name="email"
                 class="lp-input<?= $error ? ' is-err' : '' ?>"
                 value="<?= e($email) ?>"
                 placeholder="abc@vinamilk.com"
                 autocomplete="email"
                 required>
        </div>
      </div>

      <div class="lp-field">
        <label class="lp-label" for="password"><?= te('Password') ?></label>
        <div class="lp-input-wrap">
          <input type="password" id="password" name="password"
                 class="lp-input<?= $error ? ' is-err' : '' ?>"
                 placeholder="••••••••••••"
                 autocomplete="current-password"
                 required>
          <button type="button" class="lp-eye" id="togglePw" aria-label="<?= te('Show/hide password') ?>">
            <!-- eye-open icon (default) -->
            <svg id="eyeOpen" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
              <circle cx="12" cy="12" r="3"/>
            </svg>
            <!-- eye-closed icon (hidden by default) -->
            <svg id="eyeOff" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                 style="display:none;">
              <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>
              <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>
              <line x1="1" y1="1" x2="23" y2="23"/>
            </svg>
          </button>
        </div>
      </div>

      <div class="lp-meta">
        <label class="lp-remember">
          <input type="checkbox" name="remember" value="1" <?= $remember ? 'checked' : '' ?>>
          <?= te('Remember me') ?>
        </label>
        <a href="#" class="lp-forgot"
           data-lp-title="<?= te('Forgot Password?') ?>"
           data-lp-msg="<?= te('Password resets are handled by your system administrator. Please contact them with the email address registered to your account.') ?>"><?= te('Forgot Password?') ?></a>
      </div>

      <button type="submit" class="lp-btn">
        <?= te('Sign In') ?>
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
          <line x1="5" y1="12" x2="19" y2="12"/>
          <polyline points="12 5 19 12 12 19"/>
        </svg>
      </button>

    </form>

    <!-- ════════════════════════════════
         QUICK LOGIN  (dev / localhost only)
         ════════════════════════════════ -->
    <?php if ($is_dev): ?>
    <div class="lp-quick">
      <div class="lp-quick-header">
        <div class="lp-quick-line"></div>
        <div class="lp-quick-title"><?= te('Quick Login') ?></div>
        <div class="lp-quick-line"></div>
      </div>

      <div class="lp-dev-tag">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="10" height="10">
          <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
        </svg>
        <?= te('Development Only') ?>
      </div>

      <!--
        These forms POST the real credentials to the normal handler.
        No authentication is bypassed — password_verify() still runs.
        Accounts from seed data (password = "password"):
          Admin : khoavd@vinamilk.com.vn    (RoleName = Manager/Admin)
          Staff : maitt@vinamilk.com.vn     (RoleName = Staff)
          User  : an.nguyen@abclogistics.vn (RoleName = External)
      -->
      <div class="lp-quick-grid">

        <!-- Admin -->
        <form method="POST" action="<?= BASE_URL ?>/login.php">
          <?= csrf_field() ?>
          <input type="hidden" name="email"    value="khoavd@vinamilk.com.vn">
          <input type="hidden" name="password" value="password">
          <button type="submit" class="lp-quick-card">
            <div class="lp-quick-avatar lp-qa-admin">A</div>
            <div class="lp-quick-role"><?= te('Admin') ?></div>
            <div class="lp-quick-hint">khoavd@vinamilk</div>
          </button>
        </form>

        <!-- Staff -->
        <form method="POST" action="<?= BASE_URL ?>/login.php">
          <?= csrf_field() ?>
          <input type="hidden" name="email"    value="maitt@vinamilk.com.vn">
          <input type="hidden" name="password" value="password">
          <button type="submit" class="lp-quick-card">
            <div class="lp-quick-avatar lp-qa-staff">S</div>
            <div class="lp-quick-role"><?= te('Staff') ?></div>
            <div class="lp-quick-hint">maitt@vinamilk</div>
          </button>
        </form>

        <!-- User / External partner -->
        <form method="POST" action="<?= BASE_URL ?>/login.php">
          <?= csrf_field() ?>
          <input type="hidden" name="email"    value="an.nguyen@abclogistics.vn">
          <input type="hidden" name="password" value="password">
          <button type="submit" class="lp-quick-card">
            <div class="lp-quick-avatar lp-qa-user">U</div>
            <div class="lp-quick-role"><?= te('User / Partner') ?></div>
            <div class="lp-quick-hint">abclogistics.vn</div>
          </button>
        </form>

      </div>
    </div>
    <?php endif; /* $is_dev */ ?>

    <!-- Footer links -->
    <div class="lp-footer">
      <div class="lp-footer-copy">© <?= date('Y') ?> Vinamilk CLM System</div>
      <div class="lp-footer-links">
        <a href="#" data-lp-title="<?= te('Privacy Policy') ?>"
           data-lp-msg="<?= te('This system stores account, contract and document data to support the contract lifecycle. Contact your administrator for the full privacy policy.') ?>"><?= te('Privacy Policy') ?></a>
        <a href="#" data-lp-title="<?= te('Terms of Service') ?>"
           data-lp-msg="<?= te('Access to this system is limited to authorized Vinamilk staff and partners. Contact your administrator for the full terms of service.') ?>"><?= te('Terms of Service') ?></a>
      </div>
    </div>

    <div id="lpInfoModal" class="modal-overlay" style="display:none;" role="dialog" aria-modal="true" aria-labelledby="lpInfoTitle">
      <div class="modal-card" style="position:relative;max-width:460px;">
        <button type="button" class="modal-close" data-lp-close aria-label="<?= te('Close') ?>">&times;</button>
        <div class="modal-header">
          <div class="modal-title" id="lpInfoTitle"></div>
        </div>
        <div class="modal-body">
          <p class="modal-sub" id="lpInfoMsg" style="margin:0;"></p>
        </div>
        <div class="modal-actions">
          <button type="button" class="btn btn-secondary" data-lp-close><?= te('Close') ?></button>
        </div>
      </div>
    </div>

  </div><!-- /lp-right -->

</div><!-- /lp-card -->
</div><!-- /lp-wrap -->

<script>
/* Password toggle */
(function () {
  const btn    = document.getElementById('togglePw');
  const input  = document.getElementById('password');
  const eyeOn  = document.getElementById('eyeOpen');
  const eyeOff = document.getElementById('eyeOff');
  if (!btn || !input) return;
  btn.addEventListener('click', function () {
    const visible = input.type === 'text';
    input.type       = visible ? 'password' : 'text';
    eyeOn.style.display  = visible ? '' : 'none';
    eyeOff.style.display = visible ? 'none' : '';
  });
})();

/* Footer / help dialogs */
(function () {
  const modal = document.getElementById('lpInfoModal');
  if (!modal) return;
  const titleEl = document.getElementById('lpInfoTitle');
  const msgEl   = document.getElementById('lpInfoMsg');
  function close() { modal.style.display = 'none'; }
  document.querySelectorAll('[data-lp-title]').forEach(function (link) {
    link.addEventListener('click', function (ev) {
      ev.preventDefault();
      titleEl.textContent = link.dataset.lpTitle || '';
      msgEl.textContent   = link.dataset.lpMsg || '';
      modal.style.display = 'flex';
    });
  });
  modal.querySelectorAll('[data-lp-close]').forEach(function (b) {
    b.addEventListener('click', close);
  });
  modal.addEventListener('click', function (ev) { if (ev.target === modal) close(); });
  document.addEventListener('keydown', function (ev) { if (ev.key === 'Escape') close(); });
})();
</script>

</body>
</html>
