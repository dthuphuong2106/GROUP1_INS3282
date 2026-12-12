<?php
/**
 * Counterparties Index View (MVC)
 * Variables provided by CounterpartyController::index():
 *   $user, $counterparties, $result, $filters ($q, $filter_status, $filter_type)
 *   $pending_count, $review_cp, $review_contacts, $linked_contracts
 *   $allowed_statuses, $allowed_types, $page
 */
$page_title = __('Counterparties');
$active_nav = 'counterparties';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Counterparties') ?></h1>
    <p><?= te('Partner companies, suppliers, and customers.') ?></p>
  </div>
  <?php if ($user['role'] === 'staff'): ?>
  <div class="page-header-actions">
    <a href="<?= BASE_URL ?>/pages/create_counterparty.php" class="btn btn-primary">
      <?= icon_svg('plus') ?> <?= te('Register Partner Company') ?>
    </a>
  </div>
  <?php endif; ?>
</div>

<?php if ($pending_count > 0 && $user['role'] === 'admin'): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <strong><?= te(':count partner company registration(s)', ['count' => $pending_count]) ?></strong>
    <?= te('awaiting your approval.') ?>
    <a href="?status=Pending" style="font-weight:600;"><?= te('Review pending →') ?></a>
  </span>
</div>
<?php endif; ?>

<?php /* ============================================================
         APPROVAL REVIEW PANEL (admin + ?review=ID)
         ============================================================ */ ?>
<?php if ($user['role'] === 'admin' && $review_cp): ?>
<div class="card" style="margin-bottom:20px;border:2px solid var(--color-brand-blue,#1761a8);">
  <div class="card-header" style="background:var(--color-accent-soft,#eef2ff);">
    <div style="display:flex;align-items:center;gap:10px;">
      <?= icon_svg('users') ?>
      <span class="card-title">
        <?= te('Review Registration Request') ?> — <?= e($review_cp['CompanyName']) ?>
      </span>
      <?= status_badge($review_cp['ApprovalStatus']) ?>
    </div>
    <a href="<?= BASE_URL ?>/pages/counterparties.php<?= $filters['status'] ? '?status='.e($filters['status']) : '' ?>"
       class="btn btn-ghost btn-sm"><?= icon_svg('x') ?> <?= te('Close Review') ?></a>
  </div>

  <div class="card-body" style="padding:24px;">
    <div class="grid-2" style="margin-bottom:24px;">

      <!-- Company Details -->
      <div>
        <h4 style="font-size:14.5px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;
                   color:var(--color-text-muted);margin:0 0 12px;"><?= te('Company Information') ?></h4>
        <div class="detail-grid" style="gap:10px;">
          <div class="detail-item">
            <div class="detail-label"><?= te('Code') ?></div>
            <div class="detail-value mono"><?= e($review_cp['CounterpartyCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Company Name') ?></div>
            <div class="detail-value" style="font-weight:700;"><?= e($review_cp['CompanyName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Type') ?></div>
            <div class="detail-value"><?= e(t_label($review_cp['CounterpartyType'], $review_cp['CounterpartyType'])) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Tax Code') ?></div>
            <div class="detail-value mono"><?= e($review_cp['TaxCode']) ?></div>
          </div>
          <?php if ($review_cp['LegalRepresentative']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Legal Representative') ?></div>
            <div class="detail-value"><?= e($review_cp['LegalRepresentative']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_cp['BusinessLicense']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Business License') ?></div>
            <div class="detail-value" style="font-size:13.5px;"><?= e($review_cp['BusinessLicense']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_cp['Address']): ?>
          <div class="detail-item" style="grid-column:1/-1;">
            <div class="detail-label"><?= te('Address') ?></div>
            <div class="detail-value"><?= e($review_cp['Address']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_cp['Email']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Company Email') ?></div>
            <div class="detail-value"><?= e($review_cp['Email']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_cp['Phone']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Phone') ?></div>
            <div class="detail-value"><?= e($review_cp['Phone']) ?></div>
          </div>
          <?php endif; ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Registered by') ?></div>
            <div class="detail-value">
              <?= e($review_cp['ProposerFullName'] ?? '—') ?>
              <?php if ($review_cp['ProposerPosition']): ?>
              <div class="td-meta"><?= e($review_cp['ProposerPosition']) ?><?= $review_cp['ProposerDept'] ? ' · ' . e($review_cp['ProposerDept']) : '' ?></div>
              <?php endif; ?>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Submitted At') ?></div>
            <div class="detail-value"><?= fmt_datetime($review_cp['ProposedAt']) ?></div>
          </div>
        </div>
      </div>

      <!-- Contact Person(s) -->
      <div>
        <h4 style="font-size:14.5px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;
                   color:var(--color-text-muted);margin:0 0 12px;"><?= te('Contact Person(s)') ?></h4>
        <?php if (empty($review_contacts)): ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);"><?= te('No contact persons registered.') ?></p>
        <?php else: ?>
        <?php foreach ($review_contacts as $con): ?>
        <div style="background:var(--color-bg-secondary,#f8fafc);border:1px solid var(--color-border);
                    border-radius:8px;padding:14px;margin-bottom:10px;">
          <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:8px;">
            <div style="font-weight:700;font-size:14.5px;"><?= e($con['FullName']) ?></div>
            <div style="display:flex;gap:6px;align-items:center;">
              <?php if ($con['IsPrimary']): ?>
              <span class="badge badge-review" style="font-size:12.5px;"><?= te('Primary') ?></span>
              <?php endif; ?>
              <?php if ($con['AccountStatus'] === 'Pending'): ?>
              <span class="badge badge-pending" style="font-size:12.5px;"><?= te('Account Pending') ?></span>
              <?php elseif ($con['AccountStatus'] === 'Active'): ?>
              <span class="badge badge-active" style="font-size:12.5px;"><?= te('Account Active') ?></span>
              <?php else: ?>
              <span class="badge badge-cancelled" style="font-size:12.5px;"><?= te('Account Inactive') ?></span>
              <?php endif; ?>
            </div>
          </div>
          <div class="detail-grid" style="gap:6px;">
            <?php if ($con['JobTitle']): ?>
            <div class="detail-item">
              <div class="detail-label"><?= te('Job Title') ?></div>
              <div class="detail-value"><?= e($con['JobTitle']) ?></div>
            </div>
            <?php endif; ?>
            <div class="detail-item">
              <div class="detail-label"><?= te('Login Email') ?></div>
              <div class="detail-value mono" style="font-size:13.5px;"><?= e($con['Email']) ?></div>
            </div>
            <?php if ($con['Phone']): ?>
            <div class="detail-item">
              <div class="detail-label"><?= te('Phone') ?></div>
              <div class="detail-value"><?= e($con['Phone']) ?></div>
            </div>
            <?php endif; ?>
            <div class="detail-item">
              <div class="detail-label"><?= te('Account Created') ?></div>
              <div class="detail-value"><?= fmt_datetime($con['AccountCreated']) ?></div>
            </div>
          </div>
        </div>
        <?php endforeach; ?>
        <?php endif; ?>

        <?php if ($linked_contracts > 0): ?>
        <div class="alert alert-info" style="margin-top:8px;padding:10px 14px;font-size:13.5px;">
          <?= icon_svg('info') ?>
          <span><?= __('This company is already linked to <strong>:count</strong> contract(s) in the system.', ['count' => $linked_contracts]) ?></span>
        </div>
        <?php endif; ?>
      </div>
    </div>

    <?php if ($review_cp['ApprovalStatus'] === 'Rejected' && $review_cp['RejectionReason']): ?>
    <div class="alert alert-danger" style="margin-bottom:16px;">
      <?= icon_svg('alert-circle') ?>
      <span><strong><?= te('Previously rejected:') ?></strong> <?= e($review_cp['RejectionReason']) ?></span>
    </div>
    <?php endif; ?>

    <?php if ($review_cp['ApprovalStatus'] === 'Pending'): ?>
    <div class="grid-2" style="border-top:1px solid var(--color-border);padding-top:20px;">
      <div style="background:var(--color-success-soft);border:1px solid var(--color-success-border);border-radius:var(--radius-md);padding:16px;">
        <div style="font-weight:700;font-size:14.5px;color:var(--color-success);margin-bottom:8px;">
          <?= icon_svg('check-circle') ?> <?= te('Approve Registration') ?>
        </div>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= __('Approving will set the company status to <strong>Active</strong> and activate all pending contact accounts, granting them portal access.') ?>
        </p>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="action" value="approve">
          <input type="hidden" name="counterparty_id" value="<?= $review_cp['CounterpartyID'] ?>">
          <button type="submit" class="btn btn-primary"
                  style="background:var(--color-success);border-color:var(--color-success);width:100%;justify-content:center;"
                  data-confirm="<?= te('Approve :name and activate their contact account(s)?', ['name' => $review_cp['CompanyName']]) ?>">
            <?= icon_svg('check-circle') ?> <?= te('Approve Partner Company') ?>
          </button>
        </form>
      </div>
      <div style="background:var(--color-danger-soft);border:1px solid var(--color-danger-border);border-radius:var(--radius-md);padding:16px;">
        <div style="font-weight:700;font-size:14.5px;color:var(--color-danger);margin-bottom:8px;">
          <?= icon_svg('x') ?> <?= te('Reject Registration') ?>
        </div>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 10px;">
          <?= __('Rejecting will mark the company as <strong>Rejected</strong> and deactivate their contact accounts.') ?>
        </p>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="action" value="reject">
          <input type="hidden" name="counterparty_id" value="<?= $review_cp['CounterpartyID'] ?>">
          <div class="form-group" style="margin-bottom:10px;">
            <label for="panel_rejection_reason" style="font-size:13.5px;font-weight:600;color:var(--color-danger);">
              <?= te('Rejection Reason') ?> <span class="req">*</span>
            </label>
            <textarea id="panel_rejection_reason" name="rejection_reason"
                      class="form-control" rows="2" style="font-size:13.5px;"
                      placeholder="<?= te('Explain why this registration is being rejected…') ?>"
                      required></textarea>
          </div>
          <button type="submit" class="btn btn-primary"
                  style="background:var(--color-danger);border-color:var(--color-danger);width:100%;justify-content:center;">
            <?= icon_svg('x') ?> <?= te('Reject Registration') ?>
          </button>
        </form>
      </div>
    </div>

    <?php elseif ($review_cp['ApprovalStatus'] === 'Active'): ?>
    <div style="border-top:1px solid var(--color-border);padding-top:16px;display:flex;gap:10px;justify-content:flex-end;">
      <form method="POST">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="suspend">
        <input type="hidden" name="counterparty_id" value="<?= $review_cp['CounterpartyID'] ?>">
        <button type="submit" class="btn btn-secondary"
                data-confirm="<?= te('Suspend this company? Their contact accounts will also be deactivated.') ?>">
          <?= te('Suspend Company') ?>
        </button>
      </form>
    </div>

    <?php elseif ($review_cp['ApprovalStatus'] === 'Suspended'): ?>
    <div style="border-top:1px solid var(--color-border);padding-top:16px;display:flex;gap:10px;justify-content:flex-end;">
      <form method="POST">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="reactivate">
        <input type="hidden" name="counterparty_id" value="<?= $review_cp['CounterpartyID'] ?>">
        <button type="submit" class="btn btn-primary"
                data-confirm="<?= te('Reactivate this company and re-enable their contact accounts?') ?>">
          <?= icon_svg('check-circle') ?> <?= te('Reactivate Company') ?>
        </button>
      </form>
    </div>
    <?php endif; ?>

  </div>
</div>
<?php endif; ?>

<?php /* ============================================================
         MAIN COUNTERPARTIES TABLE
         ============================================================ */ ?>
<div class="card">
  <form id="filterForm" method="GET">
    <div class="table-toolbar">
      <div class="search-field">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" name="q" value="<?= e($filters['q']) ?>"
               placeholder="<?= te('Search by name, code, tax ID…') ?>" autocomplete="off">
      </div>
      <select name="status" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Statuses') ?></option>
        <?php foreach ($allowed_statuses as $s): ?>
        <option value="<?= $s ?>" <?= $filters['status'] === $s ? 'selected' : '' ?>>
          <?= e(t_label('status.' . $s, $s)) ?><?= ($s === 'Pending' && $pending_count > 0) ? " ($pending_count)" : '' ?>
        </option>
        <?php endforeach; ?>
      </select>
      <select name="type" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Types') ?></option>
        <?php foreach ($allowed_types as $t): ?>
        <option value="<?= $t ?>" <?= $filters['type'] === $t ? 'selected' : '' ?>><?= e(t_label($t, $t)) ?></option>
        <?php endforeach; ?>
      </select>
      <?php if ($filters['q'] || $filters['status'] || $filters['type']): ?>
      <a href="<?= BASE_URL ?>/pages/counterparties.php" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
      <div class="toolbar-spacer"></div>
      <span style="font-size:13.5px;color:var(--color-text-muted);"><?= $result['total'] ?> <?= te($result['total'] !== 1 ? 'records' : 'record') ?></span>
    </div>
  </form>

  <?php if (empty($counterparties)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('users') ?></div>
    <h3><?= $filters['q'] || $filters['status'] || $filters['type'] ? te('No matching counterparties') : te('No counterparties yet') ?></h3>
    <p><?= te('Counterparties are registered by staff and approved by Admin before contracts can reference them.') ?></p>
    <?php if ($user['role'] === 'staff'): ?>
    <a href="<?= BASE_URL ?>/pages/create_counterparty.php" class="btn btn-primary btn-sm">
      <?= icon_svg('plus') ?> <?= te('Register Partner Company') ?>
    </a>
    <?php endif; ?>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th>
          <th><?= te('Company Name') ?></th>
          <th><?= te('Type') ?></th>
          <th><?= te('Tax Code') ?></th>
          <th><?= te('Legal Rep.') ?></th>
          <th><?= te('Contacts') ?></th>
          <th><?= te('Proposed By') ?></th>
          <th><?= te('Date') ?></th>
          <th><?= te('Status') ?></th>
          <?php if ($user['role'] === 'admin'): ?><th><?= te('Actions') ?></th><?php endif; ?>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($counterparties as $cp): ?>
        <?php $is_reviewing = (isset($_GET['review']) && (int)$_GET['review'] === (int)$cp['CounterpartyID']); ?>
        <tr <?= $is_reviewing ? 'style="background:var(--color-accent-soft,#eef2ff);"' : '' ?>>
          <td class="td-ref"><?= e($cp['CounterpartyCode']) ?></td>
          <td>
            <span style="font-weight:600;"><?= e($cp['CompanyName']) ?></span>
            <?php if ($cp['Address']): ?>
            <div class="td-meta"><?= e(mb_strimwidth($cp['Address'], 0, 50, '…')) ?></div>
            <?php endif; ?>
            <?php if ($cp['ApprovalStatus'] === 'Rejected' && $cp['RejectionReason']): ?>
            <div class="td-meta" style="color:var(--color-danger);margin-top:2px;">
              <?= icon_svg('x') ?> <?= e(mb_strimwidth($cp['RejectionReason'], 0, 55, '…')) ?>
            </div>
            <?php endif; ?>
          </td>
          <td><?= e(t_label($cp['CounterpartyType'], $cp['CounterpartyType'])) ?></td>
          <td class="td-meta text-mono"><?= e($cp['TaxCode']) ?></td>
          <td class="td-meta"><?= e($cp['LegalRepresentative'] ?? '—') ?></td>
          <td class="text-center">
            <span style="font-size:13.5px;font-weight:600;"><?= (int)$cp['ContactCount'] ?></span>
            <?php if ($cp['ContractCount'] > 0): ?>
            <div class="td-meta"><?= (int)$cp['ContractCount'] ?> <?= te($cp['ContractCount'] > 1 ? 'contracts' : 'contract') ?></div>
            <?php endif; ?>
          </td>
          <td class="td-meta"><?= e($cp['ProposerName'] ?? '—') ?></td>
          <td class="td-meta"><?= fmt_date($cp['ProposedAt']) ?></td>
          <td><?= status_badge($cp['ApprovalStatus']) ?></td>

          <?php if ($user['role'] === 'admin'): ?>
          <td>
            <?php if ($cp['ApprovalStatus'] === 'Pending'): ?>
            <a href="<?= BASE_URL ?>/pages/counterparties.php?review=<?= $cp['CounterpartyID'] ?><?= $filters['status'] ? '&status='.e($filters['status']) : '' ?>"
               class="btn btn-primary btn-sm">
              <?= icon_svg('eye') ?> <?= te('Review') ?>
            </a>

            <?php elseif ($cp['ApprovalStatus'] === 'Active'): ?>
            <a href="<?= BASE_URL ?>/pages/counterparties.php?review=<?= $cp['CounterpartyID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
            <form method="POST" style="display:inline;">
              <?= csrf_field() ?>
              <input type="hidden" name="action" value="suspend">
              <input type="hidden" name="counterparty_id" value="<?= $cp['CounterpartyID'] ?>">
              <button type="submit" class="btn btn-ghost btn-sm"
                      data-confirm="<?= te('Suspend :name?', ['name' => $cp['CompanyName']]) ?>">
                <?= te('Suspend') ?>
              </button>
            </form>

            <?php elseif ($cp['ApprovalStatus'] === 'Suspended'): ?>
            <form method="POST" style="display:inline;">
              <?= csrf_field() ?>
              <input type="hidden" name="action" value="reactivate">
              <input type="hidden" name="counterparty_id" value="<?= $cp['CounterpartyID'] ?>">
              <button type="submit" class="btn btn-ghost btn-sm"
                      data-confirm="<?= te('Reactivate :name?', ['name' => $cp['CompanyName']]) ?>">
                <?= te('Reactivate') ?>
              </button>
            </form>

            <?php elseif ($cp['ApprovalStatus'] === 'Rejected'): ?>
            <span style="font-size:13px;color:var(--color-text-muted);">—</span>
            <?php endif; ?>
          </td>
          <?php endif; ?>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>

  <?php if ($result['pages'] > 1): ?>
  <div class="pagination">
    <span class="pagination-info">
      <?= te('Showing :from–:to of :total', [
            'from'  => ($page - 1) * DEFAULT_PAGE_SIZE + 1,
            'to'    => min($page * DEFAULT_PAGE_SIZE, $result['total']),
            'total' => $result['total'],
          ]) ?>
    </span>
    <div class="page-btns">
      <?php $base = BASE_URL . '/pages/counterparties.php?' . http_build_query(array_filter(['q' => $filters['q'], 'status' => $filters['status'], 'type' => $filters['type']])); ?>
      <a href="<?= $base ?>&page=<?= $page - 1 ?>" class="page-btn <?= $page <= 1 ? 'disabled' : '' ?>">‹</a>
      <?php for ($pg = 1; $pg <= $result['pages']; $pg++): ?>
      <a href="<?= $base ?>&page=<?= $pg ?>" class="page-btn <?= $pg === $page ? 'active' : '' ?>"><?= $pg ?></a>
      <?php endfor; ?>
      <a href="<?= $base ?>&page=<?= $page + 1 ?>" class="page-btn <?= $page >= $result['pages'] ? 'disabled' : '' ?>">›</a>
    </div>
  </div>
  <?php endif; ?>
  <?php endif; ?>
</div>

<script>
<?php if ($review_cp): ?>
document.addEventListener('DOMContentLoaded', () => {
  const panel = document.querySelector('[style*="border:2px solid"]');
  if (panel) panel.scrollIntoView({ behavior: 'smooth', block: 'start' });
});
<?php endif; ?>
</script>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
