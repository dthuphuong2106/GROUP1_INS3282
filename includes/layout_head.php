<?php
/**
 * HTML <head> + sidebar + topnav opening
 * Set $page_title, $active_nav (and optionally $breadcrumbs) before including.
 */
require_once __DIR__ . '/auth.php';
require_login();
$user = current_user();
$flash = consume_flash();
$active_lang = current_language();
$page_title  = $page_title  ?? __('Dashboard');
$active_nav  = $active_nav  ?? 'dashboard';
$breadcrumbs = $breadcrumbs ?? [];

// Current URL relative to BASE_URL, used to return after switching language.
$lang_return = $_SERVER['REQUEST_URI'] ?? '/index.php';
$base_url_path = rtrim((string)parse_url(BASE_URL, PHP_URL_PATH), '/');
if ($base_url_path !== '' && str_starts_with($lang_return, $base_url_path)) {
    $lang_return = substr($lang_return, strlen($base_url_path));
}
$lang_return = '/' . ltrim($lang_return, '/');
?>
<!DOCTYPE html>
<html lang="<?= e($active_lang) ?>">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= e($page_title) ?> — Vinamilk CDM</title>
  <meta name="robots" content="noindex,nofollow">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<?= BASE_URL ?>/assets/css/app.css">
  <?php foreach ((array)($extra_css ?? []) as $cssFile): ?>
  <link rel="stylesheet" href="<?= BASE_URL ?>/assets/css/<?= e($cssFile) ?>">
  <?php endforeach; ?>
  <!-- Chart.js (bundled, no build step) -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
</head>
<body>
<div class="app-shell">

  <!-- ====================================================
       Sidebar
       ==================================================== -->
  <aside class="sidebar" id="appSidebar">
    <div class="sidebar-header">
      <div class="sidebar-logo">
        <div class="sidebar-logo-icon">
          <img src="<?= BASE_URL ?>/assets/img/brand/vinamilk-logo.png"
               alt="Vinamilk" width="40" height="40" class="sidebar-logo-img">
        </div>
        <div class="sidebar-logo-text">
          <strong>Vinamilk</strong>
          <span><?= te('Contract Management System') ?></span>
        </div>
      </div>
    </div>

    <nav class="sidebar-nav">

      <?php if ($user['role'] === 'external'): ?>
      <!-- ================================================
           EXTERNAL (PARTNER) SIDEBAR
           ================================================ -->
      <?php
      // Compute pending proposal count for this partner's sidebar badge.
      // Uses a distinct variable name (_sidebar_) to avoid clobbering any
      // $ext_pending_proposals array already set by the calling page (index.php).
      $sidebar_ext_pending_proposals = 0;
      try {
          $sidebar_ext_cp_id = (int) db_query(
              "SELECT CounterpartyID FROM Contact WHERE AccountID = ? LIMIT 1",
              [$user['account_id']]
          )->fetchColumn();
          if ($sidebar_ext_cp_id && db_table_exists('ContractProposal')) {
              $sidebar_ext_pending_proposals = (int) db_query(
                  "SELECT COUNT(*) FROM ContractProposal
                   WHERE CounterpartyID = ? AND Status IN ('PendingReview','Pending') AND PartnerDecision = 'Pending'",
                  [$sidebar_ext_cp_id]
              )->fetchColumn();
          }
      } catch (Throwable) {}
      ?>

      <div class="nav-section">
        <a href="<?= BASE_URL ?>/index.php"
           class="nav-item <?= $active_nav === 'dashboard' ? 'active' : '' ?>"
           title="<?= te('Dashboard') ?>">
          <?= icon_svg('layout-dashboard') ?>
          <span class="nav-label"><?= te('Dashboard') ?></span>
        </a>
      </div>

      <div class="nav-section">
        <div class="nav-section-label"><?= te('My Company') ?></div>
        <a href="<?= BASE_URL ?>/pages/partner_portal.php"
           class="nav-item <?= $active_nav === 'partner_portal' ? 'active' : '' ?>"
           title="<?= te('Contract Proposals') ?>">
          <?= icon_svg('file-plus') ?>
          <span class="nav-label"><?= te('Contract Proposals') ?></span>
          <?php if ($sidebar_ext_pending_proposals > 0): ?>
          <span class="nav-badge"><?= $sidebar_ext_pending_proposals ?></span>
          <?php endif; ?>
        </a>
        <a href="<?= BASE_URL ?>/pages/contracts.php"
           class="nav-item <?= $active_nav === 'contracts' ? 'active' : '' ?>"
           title="<?= te('Our Contracts') ?>">
          <?= icon_svg('file-text') ?>
          <span class="nav-label"><?= te('Our Contracts') ?></span>
        </a>
        <a href="<?= BASE_URL ?>/pages/documents.php"
           class="nav-item <?= $active_nav === 'documents' ? 'active' : '' ?>"
           title="<?= te('Documents') ?>">
          <?= icon_svg('folder') ?>
          <span class="nav-label"><?= te('Documents') ?></span>
        </a>
        <a href="<?= BASE_URL ?>/pages/digital_signature.php"
           class="nav-item <?= $active_nav === 'signature' ? 'active' : '' ?>"
           title="<?= te('Digital Signature') ?>">
          <?= icon_svg('pen-tool') ?>
          <span class="nav-label"><?= te('Digital Signature') ?></span>
        </a>
      </div>

      <?php else: ?>
      <!-- ================================================
           INTERNAL (STAFF / ADMIN) SIDEBAR
           ================================================ -->
      <div class="nav-section">
        <a href="<?= BASE_URL ?>/index.php"
           class="nav-item <?= $active_nav === 'dashboard' ? 'active' : '' ?>"
           title="<?= te('Dashboard') ?>">
          <?= icon_svg('layout-dashboard') ?>
          <span class="nav-label"><?= te('Dashboard') ?></span>
        </a>
      </div>

      <div class="nav-section">
        <div class="nav-section-label"><?= te('Contracts') ?></div>
        <a href="<?= BASE_URL ?>/pages/contracts.php"
           class="nav-item <?= $active_nav === 'contracts' ? 'active' : '' ?>"
           title="<?= te('Contracts') ?>">
          <?= icon_svg('file-text') ?>
          <span class="nav-label"><?= te('Contracts') ?></span>
        </a>
        <a href="<?= BASE_URL ?>/pages/documents.php"
           class="nav-item <?= $active_nav === 'documents' ? 'active' : '' ?>"
           title="<?= te('Documents') ?>">
          <?= icon_svg('folder') ?>
          <span class="nav-label"><?= te('Documents') ?></span>
        </a>
        <?php
        $sidebar_pending_cp = 0;
        try {
            if ($user['role'] === 'admin') {
                $sidebar_pending_cp = (int) db_query(
                    "SELECT COUNT(*) FROM Counterparty WHERE ApprovalStatus = 'Pending'"
                )->fetchColumn();
            }
        } catch (Throwable) {}
        ?>
        <a href="<?= BASE_URL ?>/pages/counterparties.php"
           class="nav-item <?= $active_nav === 'counterparties' ? 'active' : '' ?>"
           title="<?= te('Counterparties') ?>">
          <?= icon_svg('users') ?>
          <span class="nav-label"><?= te('Counterparties') ?></span>
          <?php if ($sidebar_pending_cp > 0): ?>
          <span class="nav-badge"><?= $sidebar_pending_cp ?></span>
          <?php endif; ?>
        </a>
      </div>

      <div class="nav-section">
        <div class="nav-section-label"><?= te('Workflow') ?></div>
        <?php
        $sidebar_pending_proposals = 0;
        $sidebar_pending_reviews   = 0;
        try {
            if ($user['role'] === 'admin') {
                $sidebar_pending_reviews = (int) db_query(
                    "SELECT COUNT(*) FROM Approval WHERE ApprovalStatus = 'Pending'"
                )->fetchColumn();
                $sidebar_pending_reviews += (int) db_query(
                    "SELECT COUNT(*) FROM Review WHERE ReviewStatus = 'Pending'"
                )->fetchColumn();
                $sidebar_pending_reviews += (int) db_query(
                    "SELECT COUNT(*) FROM Counterparty WHERE ApprovalStatus = 'Pending'"
                )->fetchColumn();
                $sidebar_pending_reviews += (int) db_query(
                    "SELECT COUNT(*) FROM ContractProposal WHERE Status = 'PendingReview' AND AdminDecision = 'Pending'"
                )->fetchColumn();
            } elseif ($user['role'] === 'staff' && $user['staff_id']) {
                $sidebar_pending_proposals = (int) db_query(
                    "SELECT COUNT(*) FROM ContractProposal
                     WHERE ProposedByStaffID = ? AND Status IN ('PendingReview','Pending','PartnerApproved','RevisionRequired')",
                    [$user['staff_id']]
                )->fetchColumn();
                $sidebar_pending_reviews = (int) db_query(
                    "SELECT COUNT(*) FROM Review
                     WHERE ReviewerAccountID = ? AND ReviewStatus = 'Pending'",
                    [$user['account_id']]
                )->fetchColumn();
            }
        } catch (Throwable) {}
        ?>
        <?php if ($user['role'] === 'staff'): ?>
        <a href="<?= BASE_URL ?>/pages/requests.php"
           class="nav-item <?= $active_nav === 'requests' ? 'active' : '' ?>"
           title="<?= te('Contract Requests') ?>">
          <?= icon_svg('file-plus') ?>
          <span class="nav-label"><?= te('Contract Requests') ?></span>
          <?php if ($sidebar_pending_proposals > 0): ?>
          <span class="nav-badge"><?= $sidebar_pending_proposals ?></span>
          <?php endif; ?>
        </a>
        <?php endif; ?>
        <a href="<?= BASE_URL ?>/pages/approvals.php"
           class="nav-item <?= $active_nav === 'approvals' ? 'active' : '' ?>"
           title="<?= te('Approvals & Reviews') ?>">
          <?= icon_svg('check-circle') ?>
          <span class="nav-label"><?= te('Approvals & Reviews') ?></span>
          <?php if ($sidebar_pending_reviews > 0): ?>
          <span class="nav-badge nav-badge-danger"><?= $sidebar_pending_reviews ?></span>
          <?php endif; ?>
        </a>
        <a href="<?= BASE_URL ?>/pages/reports.php"
           class="nav-item <?= $active_nav === 'reports' ? 'active' : '' ?>"
           title="<?= te('Reports') ?>">
          <?= icon_svg('bar-chart') ?>
          <span class="nav-label"><?= te('Reports') ?></span>
        </a>
        <a href="<?= BASE_URL ?>/pages/digital_signature.php"
           class="nav-item <?= $active_nav === 'signature' ? 'active' : '' ?>"
           title="<?= te('Digital Signature') ?>">
          <?= icon_svg('pen-tool') ?>
          <span class="nav-label"><?= te('Digital Signature') ?></span>
        </a>
      </div>

      <?php if ($user['role'] === 'admin'): ?>
      <div class="nav-section">
        <div class="nav-section-label"><?= te('Administration') ?></div>
        <a href="<?= BASE_URL ?>/pages/settings.php"
           class="nav-item <?= $active_nav === 'settings' ? 'active' : '' ?>"
           title="<?= te('Settings') ?>">
          <?= icon_svg('settings') ?>
          <span class="nav-label"><?= te('Settings') ?></span>
        </a>
      </div>
      <?php endif; ?>

      <?php endif; /* end role switch */ ?>

    </nav>

    <div class="sidebar-footer">
      <div class="sidebar-user">
        <div class="avatar avatar-img" title="<?= e($user['name']) ?>">
          <img src="<?= e(avatar_url($user['name'], $user['role'])) ?>" alt="" width="30" height="30">
        </div>
        <div class="sidebar-user-info">
          <div class="sidebar-user-name"><?= e($user['name']) ?></div>
          <div class="sidebar-user-role">
            <?= e(role_label($user['role'])) ?>
            <?php if ($user['dept']): ?> · <?= e($user['dept']) ?><?php endif; ?>
          </div>
        </div>
      </div>
      <a href="<?= BASE_URL ?>/logout.php" class="sidebar-signout" title="<?= te('Sign out of your account') ?>">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
          <polyline points="16 17 21 12 16 7"/>
          <line x1="21" y1="12" x2="9" y2="12"/>
        </svg>
        <span class="nav-label"><?= te('Sign out') ?></span>
      </a>
    </div>
  </aside>

  <!-- ====================================================
       Main wrapper
       ==================================================== -->
  <div class="main-wrapper">

    <!-- Top navigation -->
    <header class="topnav">
      <button class="icon-btn topnav-collapse-btn" id="sidebarCollapse" type="button"
              aria-pressed="false"
              data-label-collapse="<?= te('Collapse sidebar') ?>"
              data-label-expand="<?= te('Expand sidebar') ?>"
              aria-label="<?= te('Collapse sidebar') ?>" title="<?= te('Collapse sidebar') ?>">
        <?= icon_svg('panel-left') ?>
      </button>

      <button class="icon-btn" id="sidebarToggle" style="display:none" aria-label="<?= te('Toggle menu') ?>">
        <?= icon_svg('menu') ?>
      </button>

      <div class="topnav-title<?= $breadcrumbs ? ' has-breadcrumb' : '' ?>">
        <?php if ($breadcrumbs): ?>
          <div class="breadcrumb">
            <span class="breadcrumb-item"><a href="<?= BASE_URL ?>"><?= te('Home') ?></a></span>
            <?php foreach ($breadcrumbs as $i => $crumb): ?>
              <span class="breadcrumb-sep">›</span>
              <?php if ($i < count($breadcrumbs) - 1): ?>
                <span class="breadcrumb-item"><a href="<?= e($crumb['url'] ?? '#') ?>"><?= e($crumb['label']) ?></a></span>
              <?php else: ?>
                <span class="breadcrumb-item current"><?= e($crumb['label']) ?></span>
              <?php endif; ?>
            <?php endforeach; ?>
          </div>
        <?php else: ?>
          <?= e($page_title) ?>
        <?php endif; ?>
      </div>

      <!-- Global search -->
      <div class="topnav-search">
        <svg class="topnav-search-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" placeholder="<?= te('Search contracts, counterparties…') ?>"
               id="globalSearch" autocomplete="off">
      </div>

      <form class="lang-switch" method="post" action="<?= BASE_URL ?>/set_language.php"
            aria-label="<?= te('Language') ?>">
        <?= csrf_field() ?>
        <input type="hidden" name="return" value="<?= e($lang_return) ?>">
        <svg class="lang-switch-globe" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
          <circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/>
          <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
        </svg>
        <?php foreach (supported_languages() as $code => $label): ?>
          <?php $is_active = $active_lang === $code; ?>
          <button type="submit" name="lang" value="<?= e($code) ?>"
                  class="lang-switch-btn<?= $is_active ? ' active' : '' ?>"
                  title="<?= e($label) ?>" aria-label="<?= e($label) ?>"
                  <?= $is_active ? 'aria-current="true"' : '' ?>><?= e(strtoupper($code)) ?></button>
        <?php endforeach; ?>
      </form>

      <!-- Notification bell — unread count from Notification table -->
      <?php
      $unread_count = 0;
      try {
          $unread_count = (int) db_query(
              "SELECT COUNT(*) FROM Notification WHERE AccountID = ? AND IsRead = 0",
              [$user['account_id']]
          )->fetchColumn();
      } catch (Throwable) {}
      ?>
      <a href="<?= BASE_URL ?>/pages/notifications.php"
         class="icon-btn" aria-label="<?= te('Notifications') ?>"><?= icon_svg('bell') ?>
        <?php if ($unread_count > 0): ?>
        <span class="notif-dot"></span>
        <?php endif; ?>
      </a>

      <!-- User menu dropdown -->
      <div class="user-menu" id="userMenuWrap">
        <button class="user-menu-trigger" id="userMenuTrigger"
                aria-haspopup="true" aria-expanded="false" type="button">
          <div class="avatar sm avatar-img">
            <img src="<?= e(avatar_url($user['name'], $user['role'])) ?>" alt="" width="28" height="28">
          </div>
          <div class="user-menu-info">
            <div class="user-menu-name"><?= e($user['name']) ?></div>
            <div class="user-menu-role"><?= e(role_label($user['role'])) ?></div>
          </div>
          <span class="user-menu-caret">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M6 9l6 6 6-6"/>
            </svg>
          </span>
        </button>
        <div class="user-dropdown" id="userDropdown" role="menu">
          <div class="user-dropdown-header">
            <div class="user-dropdown-name"><?= e($user['name']) ?></div>
            <div class="user-dropdown-email"><?= e($user['email']) ?></div>
            <?php if ($user['dept']): ?>
            <div class="user-dropdown-dept"><?= e($user['dept']) ?><?php if ($user['position']): ?> · <?= e($user['position']) ?><?php endif; ?></div>
            <?php endif; ?>
          </div>
          <a href="<?= BASE_URL ?>/logout.php" class="user-dropdown-item danger" role="menuitem">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
              <polyline points="16 17 21 12 16 7"/>
              <line x1="21" y1="12" x2="9" y2="12"/>
            </svg>
            <?= te('Sign out') ?>
          </a>
        </div>
      </div>
    </header>
    <?php if ($flash): ?>
    <div class="flash-wrap">
      <div class="alert alert-<?= e($flash['type']) ?>" id="flashAlert">
        <?= $flash['type'] === 'success' ? icon_svg('check-circle') : icon_svg('alert-circle') ?>
        <span><?= e($flash['message']) ?></span>
        <button class="alert-dismiss" onclick="this.parentElement.remove()" aria-label="<?= te('Dismiss') ?>">✕</button>
      </div>
    </div>
    <?php endif; ?>

    <!-- Page content -->
    <main class="page-content">
<?php

/**
 * Deterministic avatar illustration (default/fallback art).
 * Seeds by display name so the same person keeps the same face.
 */
function avatar_url(string $seed, string $role = ''): string {
    $banks = [
        'admin'    => ['avatar-admin-1.jpg', 'avatar-admin-2.jpg'],
        'staff'    => ['avatar-staff-1.jpg', 'avatar-staff-2.jpg', 'avatar-staff-3.jpg'],
        'external' => ['avatar-external-1.jpg', 'avatar-external-2.jpg'],
    ];
    $key  = $role === 'Manager/Admin' ? 'admin' : ($role === 'External' ? 'external' : $role);
    $bank = $banks[$key] ?? array_merge($banks['admin'], $banks['staff'], $banks['external']);
    $idx  = crc32(mb_strtolower(trim($seed) !== '' ? trim($seed) : 'user')) % count($bank);
    return BASE_URL . '/assets/img/avatars/' . $bank[$idx];
}

/**
 * Compact dashboard hero illustration: layered contract sheet, approval
 * seal and floating rounded modules — the brand's vector motif.
 */
function vinamilk_welcome_scene(): string {
    return <<<'SVG'
<svg class="welcome-scene" viewBox="0 0 150 96" width="132" height="84"
     xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false">
  <defs>
    <linearGradient id="wsDoc" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#dcecff"/>
    </linearGradient>
    <linearGradient id="wsSeal" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#41dd99"/><stop offset="1" stop-color="#12a05f"/>
    </linearGradient>
    <linearGradient id="wsBlue" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#2f9bff"/><stop offset="1" stop-color="#0d63b8"/>
    </linearGradient>
    <linearGradient id="wsGold" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#ffd964"/><stop offset="1" stop-color="#f0a71c"/>
    </linearGradient>
    <linearGradient id="wsCoral" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#ffa184"/><stop offset="1" stop-color="#ef5a36"/>
    </linearGradient>
    <linearGradient id="wsSky" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#8fd0ff"/><stop offset="1" stop-color="#2f83c9"/>
    </linearGradient>
  </defs>

  <circle cx="112" cy="16" r="27" fill="none" stroke="#fff" stroke-opacity=".16"/>

  <g transform="rotate(-8 62 48)">
    <rect x="36" y="14" width="52" height="66" rx="10"
          fill="url(#wsDoc)" stroke="#fff" stroke-opacity=".6"/>
    <rect x="44" y="22" width="20" height="5" rx="2.5" fill="url(#wsBlue)"/>
    <rect x="44" y="33" width="36" height="4" rx="2" fill="#c9dcf1"/>
    <rect x="44" y="41" width="28" height="3.5" rx="1.75" fill="#dceafa"/>
    <rect x="44" y="50" width="32" height="3.5" rx="1.75" fill="#dceafa"/>
    <rect x="44" y="59" width="24" height="3.5" rx="1.75" fill="#dceafa"/>
  </g>

  <g class="ws-float-slow">
    <g transform="translate(9 34) rotate(-12)">
      <rect width="23" height="23" rx="7" fill="url(#wsGold)"/>
      <rect x="2.5" y="2.5" width="18" height="8" rx="4" fill="#fff" fill-opacity=".26"/>
    </g>
  </g>
  <g transform="translate(12 70) rotate(12)">
    <rect width="17" height="17" rx="5" fill="url(#wsCoral)"/>
  </g>
  <g class="ws-float-slow">
    <g transform="translate(126 52) rotate(14)">
      <rect width="17" height="17" rx="5" fill="url(#wsSky)"/>
    </g>
  </g>

  <circle cx="82" cy="70" r="14" fill="url(#wsSeal)" stroke="#fff" stroke-opacity=".35" stroke-width="1.5"/>
  <path d="M76 70l4 5 8-10" fill="none" stroke="#fff" stroke-width="3"
        stroke-linecap="round" stroke-linejoin="round"/>

  <path d="M0-5 1.5 0 5 1.5 1.5 3 0 8-1.5 3-5 1.5-1.5 0Z"
        transform="translate(130 28)" fill="#fff" fill-opacity=".85"/>
  <path d="M0-5 1.5 0 5 1.5 1.5 3 0 8-1.5 3-5 1.5-1.5 0Z"
        transform="translate(15 15) scale(.8)" fill="#ffd964" fill-opacity=".9"/>
</svg>
SVG;
}

/**
 * Inline SVG icon helper
 */
function icon_svg(string $name): string {
    $icons = [
        'briefcase'       => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/></svg>',
        'layout-dashboard'=> '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="9"/><rect x="14" y="3" width="7" height="5"/><rect x="14" y="12" width="7" height="9"/><rect x="3" y="16" width="7" height="5"/></svg>',
        'file-plus'       => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="12" y1="18" x2="12" y2="12"/><line x1="9" y1="15" x2="15" y2="15"/></svg>',
        'file-text'       => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>',
        'folder'          => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg>',
        'check-circle'    => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>',
        'bar-chart'       => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>',
        'settings'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14M4.93 4.93a10 10 0 0 0 0 14.14"/><path d="M12 2v2M12 20v2M4.22 4.22l1.42 1.42M18.36 18.36l1.42 1.42M2 12h2M20 12h2M4.22 19.78l1.42-1.42M18.36 5.64l1.42-1.42"/></svg>',
        'log-out'         => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>',
        'bell'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>',
        'menu'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="18" x2="21" y2="18"/></svg>',
        'panel-left'      => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="18" rx="2"/><line x1="9" y1="3" x2="9" y2="21"/></svg>',
        'plus'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>',
        'eye'             => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>',
        'edit'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>',
        'alert-circle'    => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>',
        'info'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg>',
        'x'               => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>',
        'arrow-left'      => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg>',
        'user'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>',
        'users'           => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>',
        'calendar'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>',
        'dollar-sign'     => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>',
        'clock'           => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>',
        'download'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>',
        'upload'          => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg>',
        'shield'          => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><polyline points="9 12 11 14 15 10"/></svg>',
        'pen-tool'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19l7-7 3 3-7 7-3-3z"/><path d="M18 13l-1.5-7.5L2 2l3.5 14.5L13 18l5-5z"/><path d="M2 2l7.586 7.586"/><circle cx="11" cy="11" r="2"/></svg>',
        'file-check'      => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><polyline points="9 15 11 17 15 13"/></svg>',
        'key'             => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 2l-2 2m-7.61 7.61a5.5 5.5 0 1 1-7.778 7.778 5.5 5.5 0 0 1 7.777-7.777zm0 0L15.5 7.5m0 0l3 3L22 7l-3-3"/></svg>',
        'x-circle'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>',
        'refresh'         => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/></svg>',
        'send'            => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/></svg>',
        'activity'        => '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>',
    ];
    return $icons[$name] ?? '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg>';
}
