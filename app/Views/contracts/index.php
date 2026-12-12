<?php
/**
 * Contracts Listing View
 */

$page_title = __('Contracts');
$active_nav = 'contracts';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Contracts') ?></h1>
    <p><?= $user['role'] === 'external' ? te('Contracts associated with your company.') : te('All contracts in the system.') ?></p>
  </div>
  <?php if ($user['role'] === 'staff'): ?>
  <div class="page-header-actions">
    <a href="<?= BASE_URL ?>/pages/create_request.php" class="btn btn-primary">
      <?= icon_svg('plus') ?> <?= te('New Contract') ?>
    </a>
  </div>
  <?php endif; ?>
</div>

<div class="card">
  <form id="filterForm" method="GET">
    <div class="table-toolbar">
      <div class="search-field">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" name="q" value="<?= e($q) ?>"
               placeholder="<?= $user['role'] === 'external' ? te('Search by title or code…') : te('Search by title, code, counterparty…') ?>" autocomplete="off">
      </div>
      <select name="status" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Statuses') ?></option>
        <?php
        $allowed_statuses = ['Draft','PendingReview','PendingApproval','RevisionRequested','Approved','Active','Closed','Signed'];
        foreach ($allowed_statuses as $s): ?>
        <option value="<?= $s ?>" <?= $filter_status===$s?'selected':'' ?>><?= e(t_label('status.' . $s, $s)) ?></option>
        <?php endforeach; ?>
      </select>
      <select name="type" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Types') ?></option>
        <?php foreach ($contract_types as $ct): ?>
        <option value="<?= $ct['ContractTypeID'] ?>" <?= $filter_type===(int)$ct['ContractTypeID']?'selected':'' ?>>
          <?= e($ct['TypeName']) ?>
        </option>
        <?php endforeach; ?>
      </select>
      <?php if ($q || $filter_status || $filter_type): ?>
      <a href="<?= BASE_URL ?>/pages/contracts.php" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
      <div class="toolbar-spacer"></div>
      <span style="font-size:13.5px; color:var(--color-text-muted);"><?= te($result['total'] === 1 ? ':count record' : ':count records', ['count' => $result['total']]) ?></span>
    </div>
  </form>

  <?php if (empty($contracts)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('file-text') ?></div>
    <h3><?= $q||$filter_status||$filter_type ? te('No matching contracts') : te('No contracts yet') ?></h3>
    <p><?= $q||$filter_status||$filter_type ? te('Try adjusting your search or filters.') : te('Create your first contract to get started.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th>
          <th><?= te('Title') ?></th>
          <th><?= te('Type') ?></th>
          <th><?= te('Counterparty') ?></th>
          <th><?= te('Owner') ?></th>
          <th><?= te('Value') ?></th>
          <th><?= te('End Date') ?></th>
          <th><?= te('Status') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($contracts as $c):
          $today    = new DateTime();
          $expiry   = $c['EndDate'] ? new DateTime($c['EndDate']) : null;
          $days_left= $expiry ? (int)$today->diff($expiry)->format('%r%a') : null;
        ?>
        <tr>
          <td class="td-ref"><?= e($c['ContractCode']) ?></td>
          <td class="td-title">
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $c['ContractID'] ?>"
               style="font-weight:600; color:var(--color-text-primary);">
              <?= e($c['ContractTitle']) ?>
            </a>
            <div class="td-meta"><?= e($c['DepartmentName']) ?></div>
          </td>
          <td class="td-meta"><?= e($c['TypeName']) ?></td>
          <td><?= e($c['CounterpartyName']) ?></td>
          <td class="td-meta"><?= e($c['OwnerName']) ?></td>
          <td><?= money($c['ContractValue'], $c['Currency'] ?? 'VND') ?></td>
          <td class="td-meta">
            <?= fmt_date($c['EndDate']) ?>
            <?php if (in_array($c['Status'], ['Active', 'Signed'], true) && $days_left !== null && $days_left >= 0 && $days_left <= 60): ?>
            <div style="font-size:13px; color:<?= $days_left<=30?'var(--color-danger)':'var(--color-warning)' ?>; font-weight:600;">
              <?= te($days_left === 1 ? ':count day left' : ':count days left', ['count' => $days_left]) ?>
            </div>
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

  <?php if ($result['pages'] > 1): ?>
  <div class="pagination">
    <span class="pagination-info">
      <?= te('Showing :from–:to of :total', [
            'from'  => ($page-1)*DEFAULT_PAGE_SIZE+1,
            'to'    => min($page*DEFAULT_PAGE_SIZE,$result['total']),
            'total' => $result['total'],
      ]) ?>
    </span>
    <div class="page-btns">
      <?php $base = BASE_URL . '/pages/contracts.php?' . http_build_query(array_filter(['q'=>$q,'status'=>$filter_status,'type'=>$filter_type?:''])); ?>
      <a href="<?= $base ?>&page=<?= $page-1 ?>" class="page-btn <?= $page<=1?'disabled':'' ?>">‹</a>
      <?php for ($p=1;$p<=$result['pages'];$p++): ?>
      <a href="<?= $base ?>&page=<?= $p ?>" class="page-btn <?= $p===$page?'active':'' ?>"><?= $p ?></a>
      <?php endfor; ?>
      <a href="<?= $base ?>&page=<?= $page+1 ?>" class="page-btn <?= $page>=$result['pages']?'disabled':'' ?>">›</a>
    </div>
  </div>
  <?php endif; ?>
  <?php endif; ?>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
