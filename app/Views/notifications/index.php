<?php
/**
 * View: Notifications — index
 *
 * Expected variables from NotificationController::index():
 *   $page_title       string
 *   $active_nav       string
 *   $notifications    array
 *   $unread_total     int
 *   $filter           string  ('all' or 'unread')
 *
 * Helper function for icon/class mapping (presentation logic only):
 */
function notif_meta(string $type): array {
    return match($type) {
        'Success' => ['check-circle', 'notif-success'],
        'Warning' => ['alert-circle',  'notif-warning'],
        'Info'    => ['info',           'notif-info'],
        default   => ['bell',           'notif-info'],
    };
}

include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Notifications') ?></h1>
    <p>
      <?= te('Your activity feed —') ?>
      <?php if ($unread_total > 0): ?>
        <strong style="color:var(--color-brand-blue);"><?= te(':count unread', ['count' => $unread_total]) ?></strong>
      <?php else: ?>
        <?= te('all caught up') ?>
      <?php endif; ?>
    </p>
  </div>
  <?php if ($unread_total > 0): ?>
  <div class="page-header-actions">
    <form method="POST" action="<?= BASE_URL ?>/pages/notifications.php" style="display:inline;">
      <?= csrf_field() ?>
      <input type="hidden" name="action" value="mark_all">
      <button type="submit" class="btn btn-secondary btn-sm">
        <?= icon_svg('check-circle') ?> <?= te('Mark all as read') ?>
      </button>
    </form>
  </div>
  <?php endif; ?>
</div>

<div class="card">

  <!-- Filter bar -->
  <div class="notif-filter-bar">
    <a href="<?= BASE_URL ?>/pages/notifications.php"
       class="notif-pill <?= $filter === 'all' ? 'active' : '' ?>">
      <?= te('All') ?>
    </a>
    <a href="<?= BASE_URL ?>/pages/notifications.php?filter=unread"
       class="notif-pill <?= $filter === 'unread' ? 'active' : '' ?>">
      <?= te('Unread') ?>
      <?php if ($unread_total > 0): ?>
      <span style="margin-left:4px;background:var(--color-danger);color:#fff;
                   font-size:12px;font-weight:700;border-radius:8px;padding:1px 5px;">
        <?= $unread_total ?>
      </span>
      <?php endif; ?>
    </a>
  </div>

  <?php if (empty($notifications)): ?>
  <!-- Empty state -->
  <div class="empty-state">
    <div class="empty-state-icon">
      <?= icon_svg('bell') ?>
    </div>
    <h3>
      <?= $filter === 'unread' ? te('No unread notifications') : te('No notifications yet') ?>
    </h3>
    <p>
      <?php if ($filter === 'unread'): ?>
        <?= te('You\'re all caught up. Switch to "All" to see your history.') ?>
      <?php else: ?>
        <?= te('Activity related to your contracts and approvals will appear here.') ?>
      <?php endif; ?>
    </p>
    <?php if ($filter === 'unread'): ?>
    <a href="<?= BASE_URL ?>/pages/notifications.php" class="btn btn-secondary btn-sm">
      <?= te('View all notifications') ?>
    </a>
    <?php endif; ?>
  </div>

  <?php else: ?>
  <div class="notif-list">
    <?php foreach ($notifications as $n):
      [$icon_name, $icon_cls] = notif_meta($n['NotificationType'] ?? 'Info');
      $is_unread = !(bool)$n['IsRead'];
    ?>
    <div class="notif-item <?= $is_unread ? 'unread' : '' ?>">

      <!-- Type icon -->
      <div class="notif-icon-wrap <?= $icon_cls ?>">
        <?= icon_svg($icon_name) ?>
      </div>

      <!-- Body -->
      <div class="notif-body">
        <div class="notif-title"><?= e($n['Title'] ?? '') ?></div>
        <?php if ($n['Message'] ?? ''): ?>
        <div class="notif-msg"><?= e($n['Message']) ?></div>
        <?php endif; ?>
        <div class="notif-meta">
          <span><?= fmt_datetime($n['CreatedAt']) ?></span>
          <?php if ($n['ContractID'] && $n['ContractCode']): ?>
          <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$n['ContractID'] ?>"
             class="notif-contract-link">
            <?= e($n['ContractCode']) ?>
            <?php if ($n['ContractTitle']): ?>
            — <?= e($n['ContractTitle']) ?>
            <?php endif; ?>
          </a>
          <?php endif; ?>
          <?php if ($n['ReadAt'] && !$is_unread): ?>
          <span style="color:var(--color-text-muted);">
            <?= te('Read :date', ['date' => fmt_datetime($n['ReadAt'])]) ?>
          </span>
          <?php endif; ?>
        </div>
      </div>

      <!-- Unread dot + mark-as-read -->
      <?php if ($is_unread): ?>
      <div class="notif-unread-dot"></div>
      <a href="<?= BASE_URL ?>/pages/notifications.php?mark=<?= (int)$n['NotificationID'] ?>"
         class="notif-mark-btn" title="<?= te('Mark as read') ?>">
        <?= icon_svg('check-circle') ?>
      </a>
      <?php endif; ?>

    </div>
    <?php endforeach; ?>
  </div>

  <?php if (count($notifications) >= 100): ?>
  <div style="padding:12px 18px;font-size:13.5px;color:var(--color-text-muted);text-align:center;
              border-top:1px solid var(--color-border);">
    <?= te('Showing the 100 most recent notifications.') ?>
  </div>
  <?php endif; ?>

  <?php endif; ?>

</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
