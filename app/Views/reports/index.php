<?php
/**
 * View: Reports — index
 *
 * Variables injected by ReportController::index():
 *   $page_title, $active_nav,
 *   $by_status, $by_type, $by_dept,
 *   $top_parties, $monthly, $totals, $sla
 *
 * Layout path: this file lives at app/Views/reports/
 * Three "../" levels up reaches the project root, then into includes/.
 */
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Reports') ?></h1>
    <p><?= te('Summary statistics derived from live contract and workflow data.') ?></p>
  </div>
</div>

<!-- Top stats -->
<div class="stats-grid" style="margin-bottom:24px;">
  <div class="stat-tile">
    <div class="stat-icon blue">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
        <polyline points="14 2 14 8 20 8"/>
      </svg>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= (int)$totals['total'] ?></div>
      <div class="stat-label"><?= te('Contracts with Value') ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon green">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <line x1="12" y1="1" x2="12" y2="23"/>
        <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>
      </svg>
    </div>
    <div class="stat-content">
      <div class="stat-value" style="font-size:19px;"><?= number_format((float)$totals['active_value']/1000000000, 2) ?>B</div>
      <div class="stat-label"><?= te('Active / Signed Value (VND)') ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon purple">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <line x1="18" y1="20" x2="18" y2="10"/>
        <line x1="12" y1="20" x2="12" y2="4"/>
        <line x1="6" y1="20" x2="6" y2="14"/>
      </svg>
    </div>
    <div class="stat-content">
      <div class="stat-value" style="font-size:19px;"><?= number_format((float)$totals['total_value']/1000000000, 3) ?>B</div>
      <div class="stat-label"><?= te('Total Portfolio Value (VND)') ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon orange">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"/>
        <polyline points="12 6 12 12 16 14"/>
      </svg>
    </div>
    <div class="stat-content">
      <div class="stat-value"><?= $sla ?: '—' ?></div>
      <div class="stat-label"><?= te('Avg Review SLA (days)') ?></div>
      <div class="stat-sub"><?= te(':count expiring in 30 days', ['count' => (int)$totals['expiring_soon']]) ?></div>
    </div>
  </div>
</div>

<div class="grid-2" style="margin-bottom:20px;">
  <!-- By Status -->
  <div class="card">
    <div class="card-header"><span class="card-title"><?= te('Contracts by Status') ?></span></div>
    <div class="card-body" style="padding:16px;">
      <?php $total_c = max(1, array_sum(array_column($by_status,'cnt')));
      foreach ($by_status as $row):
        $pct = round($row['cnt']/$total_c*100); ?>
      <div style="margin-bottom:14px;">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:5px;">
          <span style="font-size:14.5px;"><?= status_badge($row['Status']) ?></span>
          <span style="font-size:13.5px; font-weight:700;"><?= $row['cnt'] ?> <span style="color:var(--color-text-muted); font-weight:400;">(<?= $pct ?>%)</span></span>
        </div>
        <div style="height:5px; background:var(--color-bg); border-radius:99px; overflow:hidden;">
          <div style="height:100%; width:<?= $pct ?>%; background:var(--color-brand-blue); border-radius:99px;"></div>
        </div>
      </div>
      <?php endforeach; ?>
    </div>
  </div>

  <!-- By Type -->
  <div class="card">
    <div class="card-header"><span class="card-title"><?= te('Contracts by Type') ?></span></div>
    <div class="card-body" style="padding:0;">
      <table class="data-table">
        <thead><tr><th><?= te('Type') ?></th><th class="text-right"><?= te('Count') ?></th><th class="text-right"><?= te('Total Value (VND)') ?></th></tr></thead>
        <tbody>
          <?php foreach ($by_type as $r): ?>
          <tr>
            <td><?= e($r['TypeName']) ?></td>
            <td class="text-right font-semibold"><?= $r['cnt'] ?></td>
            <td class="text-right"><?= $r['total_value'] ? number_format($r['total_value']) : '—' ?></td>
          </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>
</div>

<div class="grid-2" style="margin-bottom:20px;">
  <!-- By Department -->
  <div class="card">
    <div class="card-header"><span class="card-title"><?= te('Contracts by Department') ?></span></div>
    <div class="card-body" style="padding:0;">
      <table class="data-table">
        <thead><tr><th><?= te('Department') ?></th><th class="text-right"><?= te('Contracts') ?></th></tr></thead>
        <tbody>
          <?php foreach ($by_dept as $r): ?>
          <tr><td><?= e($r['DepartmentName']) ?></td><td class="text-right font-semibold"><?= $r['cnt'] ?></td></tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Top counterparties -->
  <div class="card">
    <div class="card-header"><span class="card-title"><?= te('Top Counterparties by Value') ?></span></div>
    <div class="card-body" style="padding:0;">
      <?php if (empty($top_parties)): ?>
      <div style="padding:28px; text-align:center; color:var(--color-text-muted); font-size:14.5px;"><?= te('No data.') ?></div>
      <?php else: ?>
      <table class="data-table">
        <thead><tr><th><?= te('Counterparty') ?></th><th class="text-right"><?= te('Contracts') ?></th><th class="text-right"><?= te('Value (VND)') ?></th></tr></thead>
        <tbody>
          <?php foreach ($top_parties as $r): ?>
          <tr>
            <td><?= e($r['CompanyName']) ?></td>
            <td class="text-right"><?= $r['cnt'] ?></td>
            <td class="text-right font-semibold"><?= number_format($r['total_value']) ?></td>
          </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
      <?php endif; ?>
    </div>
  </div>
</div>

<!-- Monthly bar chart -->
<div class="card">
  <div class="card-header"><span class="card-title"><?= te('Monthly Contract Creation (Last 12 Months)') ?></span></div>
  <div class="card-body" style="padding:20px;">
    <?php if (empty($monthly)): ?>
    <p style="color:var(--color-text-muted); font-size:14.5px; text-align:center;"><?= te('No data available.') ?></p>
    <?php else:
      $max_cnt = max(max(array_column($monthly,'cnt')), 1); ?>
    <div style="display:flex; align-items:stretch; gap:8px; height:120px; margin-bottom:28px; position:relative;">
      <?php foreach ($monthly as $m):
        $pct   = round($m['cnt']/$max_cnt*100);
        $label = date('M y', strtotime($m['month'].'-01'));
      ?>
      <div style="flex:1; display:flex; flex-direction:column; justify-content:flex-end; align-items:center; height:100%; position:relative;"
           title="<?= $label ?>: <?= $m['cnt'] ?>">
        <div style="width:100%; background:var(--color-brand-blue); border-radius:3px 3px 0 0;
                    height:<?= $pct ?>%; min-height:4px; margin-top:auto; opacity:.85;"></div>
        <div style="font-size:12.5px; color:var(--color-text-muted); text-align:center;
                    position:absolute; bottom:-20px; white-space:nowrap;"><?= $label ?></div>
      </div>
      <?php endforeach; ?>
    </div>
    <div style="display:flex; margin-top:4px;">
      <?php foreach ($monthly as $m): ?>
      <div style="flex:1; text-align:center; font-size:13px; font-weight:600; color:var(--color-text-secondary);">
        <?= $m['cnt'] ?>
      </div>
      <?php endforeach; ?>
    </div>
    <?php endif; ?>
  </div>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
