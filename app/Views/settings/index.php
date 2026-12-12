<?php
/**
 * Settings View (Admin)
 *
 * Variables available:
 * - $user (current user)
 * - $accounts (array of all accounts)
 * - $pending_count (count of pending accounts)
 */

$page_title = __('Settings');
$active_nav = 'settings';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Settings & Administration') ?></h1>
    <p><?= te('Manage user accounts and view system information.') ?></p>
  </div>
</div>

<?php if ($pending_count > 0): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <strong><?= te($pending_count > 1 ? ':count accounts pending approval.' : ':count account pending approval.', ['count' => $pending_count]) ?></strong>
    <?= te('These are partner company contacts registered by staff. Activate them to grant login access.') ?>
  </span>
</div>
<?php endif; ?>

<!-- Account management -->
<div class="card" style="margin-bottom:24px;">
  <div class="card-header">
    <span class="card-title"><?= te('User Accounts') ?></span>
    <div style="display:flex;align-items:center;gap:12px;">
      <?php if ($pending_count > 0): ?>
      <span class="badge badge-pending"><?= te(':count pending', ['count' => $pending_count]) ?></span>
      <?php endif; ?>
      <span style="font-size:13.5px;color:var(--color-text-muted);"><?= te(':count total', ['count' => count($accounts)]) ?></span>
    </div>
  </div>
  <div class="table-wrapper">
    <table class="data-table data-table-settings">
      <thead>
        <tr>
          <th><?= te('Staff ID / Partner') ?></th>
          <th><?= te('Name / Email') ?></th>
          <th><?= te('Role') ?></th>
          <th><?= te('Department / Company') ?></th>
          <th><?= te('Account Status') ?></th>
          <th><?= te('Last Login') ?></th>
          <th><?= te('Created') ?></th>
          <th><?= te('Actions') ?></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($accounts as $acc): ?>
        <?php
          $is_self    = (int)$acc['AccountID'] === (int)$user['account_id'];
          $is_pending = $acc['Status'] === 'Pending';
          $is_active  = $acc['Status'] === 'Active';
        ?>
        <tr <?= $is_pending ? 'style="background:rgba(217,119,6,.04);"' : '' ?>>
          <td class="td-ref">
            <?= e($acc['StaffID'] ?? ($acc['PartnerCompany'] ? '—' : '—')) ?>
            <?php if ($acc['PartnerCompany']): ?>
            <div class="td-meta"><?= e(mb_strimwidth($acc['PartnerCompany'], 0, 30, '…')) ?></div>
            <?php endif; ?>
          </td>
          <td>
            <div style="display:flex;align-items:center;gap:10px;">
              <div class="avatar sm avatar-img">
                <img src="<?= e(avatar_url($acc['FullName'] ?: $acc['Email'], $acc['RoleName'])) ?>" alt="" width="28" height="28" loading="lazy">
              </div>
              <div>
                <div style="font-weight:600;font-size:14.5px;"><?= e($acc['FullName'] ?: $acc['Email']) ?></div>
                <div class="td-meta"><?= e($acc['Email']) ?></div>
              </div>
            </div>
          </td>
          <td>
            <span class="badge <?= match($acc['RoleName']) {
                'Manager/Admin' => 'badge-approved',
                'Staff'         => 'badge-review',
                default         => 'badge-draft',
            } ?>">
              <?= e($acc['RoleName']) ?>
            </span>
          </td>
          <td><?= e($acc['DepartmentName'] ?? ($acc['PartnerCompany'] ?? '—')) ?></td>
          <td>
            <?php if ($is_pending): ?>
              <span class="badge badge-pending"><?= te('Pending Approval') ?></span>
            <?php elseif ($is_active): ?>
              <span class="badge badge-active"><?= te('Active') ?></span>
            <?php else: ?>
              <span class="badge badge-cancelled"><?= te('Inactive') ?></span>
            <?php endif; ?>
          </td>
          <td class="td-meta"><?= fmt_datetime($acc['LastLoginAt']) ?></td>
          <td class="td-meta"><?= fmt_date($acc['CreatedAt']) ?></td>
          <td>
            <?php if ($is_self): ?>
              <span style="font-size:13.5px;color:var(--color-text-muted);"><?= te('(you)') ?></span>
            <?php elseif ($is_pending): ?>
              <!-- Approve pending account -->
              <form method="POST" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="activate">
                <input type="hidden" name="account_id" value="<?= $acc['AccountID'] ?>">
                <button type="submit" class="btn btn-ghost btn-sm"
                        style="color:var(--color-success);border-color:var(--color-success);"
                        data-confirm="<?= te('Activate account for :email?', ['email' => $acc['Email']]) ?>">
                  <?= icon_svg('check-circle') ?> <?= te('Activate') ?>
                </button>
              </form>
              <!-- Reject pending account -->
              <form method="POST" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="reject_pending">
                <input type="hidden" name="account_id" value="<?= $acc['AccountID'] ?>">
                <button type="submit" class="btn btn-ghost btn-sm"
                        style="color:var(--color-danger);border-color:var(--color-danger);"
                        data-confirm="<?= te('Reject and deactivate account for :email?', ['email' => $acc['Email']]) ?>">
                  <?= icon_svg('x') ?> <?= te('Reject') ?>
                </button>
              </form>
            <?php elseif ($is_active): ?>
              <form method="POST" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="deactivate">
                <input type="hidden" name="account_id" value="<?= $acc['AccountID'] ?>">
                <button type="submit" class="btn btn-ghost btn-sm"
                        data-confirm="<?= te('Deactivate account for :email?', ['email' => $acc['Email']]) ?>">
                  <?= te('Deactivate') ?>
                </button>
              </form>
            <?php else: ?>
              <form method="POST" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="activate">
                <input type="hidden" name="account_id" value="<?= $acc['AccountID'] ?>">
                <button type="submit" class="btn btn-ghost btn-sm"
                        data-confirm="<?= te('Activate account for :email?', ['email' => $acc['Email']]) ?>">
                  <?= te('Activate') ?>
                </button>
              </form>
            <?php endif; ?>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>

<!-- System info -->
<div class="card">
  <div class="card-header"><span class="card-title"><?= te('System Information') ?></span></div>
  <div class="card-body">
    <div class="detail-grid">
      <div class="detail-item">
        <div class="detail-label"><?= te('Application') ?></div>
        <div class="detail-value"><?= APP_NAME ?> v<?= APP_VERSION ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('PHP Version') ?></div>
        <div class="detail-value mono"><?= phpversion() ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Database') ?></div>
        <div class="detail-value mono"><?= DB_NAME ?> @ <?= DB_HOST ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Schema Tables') ?></div>
        <div class="detail-value"><?= te('17 tables (vinamilk_clm + ContractProposal)') ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Environment') ?></div>
        <div class="detail-value"><?= DEV_MODE ? te('Development') : te('Production') ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Server Time') ?></div>
        <div class="detail-value mono"><?= date('Y-m-d H:i:s') ?></div>
      </div>
    </div>
  </div>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
