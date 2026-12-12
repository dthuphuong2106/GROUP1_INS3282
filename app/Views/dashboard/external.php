<?php
/**
 * External Partner Dashboard View
 *
 * Variables available:
 * - $user (current user array)
 * - $ext_contact (counterparty contact info)
 * - $ext_cp_id (counterparty ID)
 * - $ext_pending_proposals (array)
 * - $ext_contracts (array)
 * - $ext_notifications (array)
 * - $ext_total_contracts, $ext_active_contracts, $ext_pending_count, $ext_approved_count
 */

$page_title = __('Dashboard');
$active_nav = 'dashboard';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<!-- ============================================================
     EXTERNAL / PARTNER DASHBOARD
     ============================================================ -->

<!-- Welcome banner -->
<div class="welcome-banner">
  <div class="welcome-text">
    <h2><?= te('Welcome back, :name', ['name' => $user['name']]) ?></h2>
    <p>
      <?= date('l, F j, Y') ?>
      <span style="color:var(--color-text-muted);">·</span>
      <?= e($ext_contact['CompanyName'] ?? __('Partner Portal')) ?>
    </p>
  </div>
  <?= vinamilk_welcome_scene() ?>
  <?php if ($ext_pending_count > 0): ?>
  <div class="welcome-cta">
    <a href="<?= BASE_URL ?>/pages/partner_portal.php" class="btn btn-primary">
      <?= icon_svg('eye') ?>
      <?= te($ext_pending_count > 1 ? 'Review :count Pending Proposals' : 'Review :count Pending Proposal', ['count' => $ext_pending_count]) ?>
    </a>
  </div>
  <?php else: ?>
  <div class="welcome-cta">
    <a href="<?= BASE_URL ?>/pages/partner_portal.php" class="btn btn-secondary">
      <?= icon_svg('file-plus') ?>
      <?= te('View Portal') ?>
    </a>
  </div>
  <?php endif; ?>
</div>

<!-- Quick actions -->
<div class="quick-actions">
  <a class="quick-action" href="<?= BASE_URL ?>/pages/partner_portal.php">
    <span class="quick-action-icon"><?= icon_svg('file-plus') ?></span>
    <span class="quick-action-label"><?= te('Contract Proposals') ?></span>
    <span class="quick-action-arrow">→</span>
  </a>
  <a class="quick-action" href="<?= BASE_URL ?>/pages/contracts.php">
    <span class="quick-action-icon"><?= icon_svg('file-text') ?></span>
    <span class="quick-action-label"><?= te('Our Contracts') ?></span>
    <span class="quick-action-arrow">→</span>
  </a>
  <a class="quick-action" href="<?= BASE_URL ?>/pages/documents.php">
    <span class="quick-action-icon"><?= icon_svg('folder') ?></span>
    <span class="quick-action-label"><?= te('Documents') ?></span>
    <span class="quick-action-arrow">→</span>
  </a>
  <a class="quick-action" href="<?= BASE_URL ?>/pages/notifications.php">
    <span class="quick-action-icon"><?= icon_svg('bell') ?></span>
    <span class="quick-action-label"><?= te('Notifications') ?></span>
    <span class="quick-action-arrow">→</span>
  </a>
</div>

<!-- Partner KPI tiles -->
<div class="stats-grid" style="margin-bottom:20px;">
  <div class="stat-tile">
    <div class="stat-icon <?= $ext_pending_count > 0 ? 'orange' : 'blue' ?>">
      <?= icon_svg('file-plus') ?>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= $ext_pending_count ?></div>
      <div class="stat-label"><?= te('Awaiting Your Review') ?></div>
      <div class="stat-sub"><?= te('Contract proposals') ?></div>
    </div>
  </div>

  <div class="stat-tile">
    <div class="stat-icon blue">
      <?= icon_svg('file-text') ?>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= $ext_total_contracts ?></div>
      <div class="stat-label"><?= te('Total Contracts') ?></div>
      <div class="stat-sub"><?= te(':count in effect', ['count' => $ext_active_contracts]) ?></div>
    </div>
  </div>

  <div class="stat-tile">
    <div class="stat-icon green">
      <?= icon_svg('check-circle') ?>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= $ext_active_contracts ?></div>
      <div class="stat-label"><?= te('Active / Signed Contracts') ?></div>
      <div class="stat-sub"><?= te('with Vinamilk') ?></div>
    </div>
  </div>

  <div class="stat-tile">
    <div class="stat-icon green">
      <?= icon_svg('check-circle') ?>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= $ext_approved_count ?></div>
      <div class="stat-label"><?= te('Approved Proposals') ?></div>
      <div class="stat-sub"><?= te('All time') ?></div>
    </div>
  </div>
</div>

<div class="charts-grid" style="margin-bottom:20px;">

  <!-- Pending proposals panel -->
  <div class="chart-card">
    <div class="chart-card-header">
      <div class="chart-card-title">
        <?= icon_svg('file-plus') ?> <?= te('Proposals Awaiting Your Review') ?>
      </div>
      <?php if ($ext_pending_count > 0): ?>
      <span class="badge badge-pending"><?= te(':count pending', ['count' => $ext_pending_count]) ?></span>
      <?php endif; ?>
    </div>
    <div class="chart-body" style="padding:0;">
      <?php if (empty($ext_pending_proposals)): ?>
      <div style="padding:28px;text-align:center;color:var(--color-text-muted);">
        <?= icon_svg('check-circle') ?>
        <p style="margin:8px 0 0;font-size:14.5px;"><?= te('No proposals awaiting your review.') ?></p>
        <a href="<?= BASE_URL ?>/pages/partner_portal.php" style="font-size:13.5px;"><?= te('View all proposals →') ?></a>
      </div>
      <?php else: ?>
      <div class="feed">
      <?php foreach ($ext_pending_proposals as $p): ?>
      <div class="feed-item">
        <div class="feed-icon warning"><?= icon_svg('file-plus') ?></div>
        <div class="feed-body">
          <div class="feed-title"><?= e($p['ProposalTitle']) ?></div>
          <div class="feed-sub">
            <?= e($p['ProposalCode']) ?> · <?= e($p['TypeName']) ?> · <?= fmt_date($p['CreatedAt']) ?>
          </div>
          <div class="feed-meta"><?= te('Submitted by :name', ['name' => $p['ProposerName']]) ?></div>
          <?php if ($p['Summary']): ?>
          <div class="feed-sub" style="margin-top:3px;">
            <?= e(mb_strimwidth($p['Summary'], 0, 100, '…')) ?>
          </div>
          <?php endif; ?>
        </div>
        <a href="<?= BASE_URL ?>/pages/partner_portal.php?review=<?= $p['ProposalID'] ?>"
           class="btn btn-primary btn-sm" style="white-space:nowrap;margin-top:2px;">
          <?= icon_svg('eye') ?> <?= te('Review') ?>
        </a>
      </div>
      <?php endforeach; ?>
      </div>
      <div style="padding:10px 16px;text-align:right;">
        <a href="<?= BASE_URL ?>/pages/partner_portal.php" style="font-size:13.5px;color:var(--color-brand-blue);">
          <?= te('View all proposals →') ?>
        </a>
      </div>
      <?php endif; ?>
    </div>
  </div>

  <!-- Notifications panel -->
  <div class="chart-card">
    <div class="chart-card-header">
      <div class="chart-card-title"><?= icon_svg('bell') ?> <?= te('Recent Notifications') ?></div>
    </div>
    <div class="chart-body" style="padding:0;">
      <?php if (empty($ext_notifications)): ?>
      <div style="padding:28px;text-align:center;color:var(--color-text-muted);">
        <p style="font-size:14.5px;"><?= te('No notifications yet.') ?></p>
      </div>
      <?php else: ?>
      <div class="feed">
      <?php foreach ($ext_notifications as $n):
        $icon_name = match($n['NotificationType']) {
            'Success' => 'check-circle',
            'Warning' => 'alert-circle',
            default   => 'info',
        };
        $icon_variant = match($n['NotificationType']) {
            'Success' => 'success',
            'Warning' => 'warning',
            default   => 'info',
        };
      ?>
      <div class="feed-item"<?= !$n['IsRead'] ? ' style="background:var(--color-accent-soft);"' : '' ?>>
        <div class="feed-icon <?= $icon_variant ?>">
          <?= icon_svg($icon_name) ?>
        </div>
        <div class="feed-body">
          <div class="feed-title"><?= e($n['Title']) ?></div>
          <div class="feed-sub">
            <?= e(mb_strimwidth($n['Message'], 0, 90, '…')) ?>
          </div>
          <div class="feed-meta">
            <?= fmt_datetime($n['CreatedAt']) ?>
            <?php if (!$n['IsRead']): ?>
            <span style="color:var(--color-brand-blue);font-weight:600;margin-left:6px;">● <?= te('New') ?></span>
            <?php endif; ?>
          </div>
        </div>
      </div>
      <?php endforeach; ?>
      </div>
      <?php endif; ?>
    </div>
  </div>

</div>

<!-- Company contracts table -->
<div class="card">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Our Contracts with Vinamilk') ?></span>
    <a href="<?= BASE_URL ?>/pages/contracts.php" class="btn btn-ghost btn-sm">
      <?= te('View all') ?>
      <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 24 24"
           fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
    </a>
  </div>

  <?php if (empty($ext_contracts)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('file-text') ?></div>
    <h3><?= te('No contracts yet') ?></h3>
    <p><?= te('Contracts between your company and Vinamilk will appear here once created.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th>
          <th><?= te('Title') ?></th>
          <th><?= te('Type') ?></th>
          <th><?= te('Value') ?></th>
          <th><?= te('End Date') ?></th>
          <th><?= te('Status') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($ext_contracts as $c): ?>
        <tr>
          <td class="td-ref"><?= e($c['ContractCode']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $c['ContractID'] ?>"
               style="font-weight:600;color:var(--color-text-primary);">
              <?= e($c['ContractTitle']) ?>
            </a>
          </td>
          <td class="td-meta"><?= e($c['TypeName']) ?></td>
          <td><?= money($c['ContractValue'], $c['Currency'] ?? 'VND') ?></td>
          <td class="td-meta">
            <?= $c['EndDate'] ? fmt_date($c['EndDate']) : '—' ?>
            <?php if ($c['EndDate'] && in_array($c['Status'], ['Active', 'Signed'], true)): ?>
            <?php $dl = (int)(new DateTime())->diff(new DateTime($c['EndDate']))->format('%r%a'); ?>
            <?php if ($dl >= 0 && $dl <= 60): ?>
            <div style="font-size:13px;color:<?= $dl<=30?'var(--color-danger)':'var(--color-warning,#d97706)' ?>;font-weight:600;">
              <?= te($dl !== 1 ? ':days days left' : ':days day left', ['days' => $dl]) ?>
            </div>
            <?php endif; ?>
            <?php endif; ?>
          </td>
          <td><?= status_badge($c['Status']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $c['ContractID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php endif; ?>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
