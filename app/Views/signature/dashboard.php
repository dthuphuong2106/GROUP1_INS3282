<?php
/**
 * Digital Signature — Management overview (DEMO).
 * Variables from DigitalSignatureController::dashboard():
 *   $user, $kpis, $activity, $recent, $statusCounts, $expiring, $providers
 */
$page_title = __('Digital Signature Management');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'overview';
$isAdmin    = $user['role'] === 'admin';
$isExt      = $user['role'] === 'external';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <h1><?= te('Digital Signature Management') ?></h1>
    <p><?= te('Manage the VNPT SmartCA provider, certificates, signing requests, and verification activities.') ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <span class="sig-soft-chip"><?= te('Demo only') ?></span>
      <span class="sig-soft-chip"><?= te('Not connected') ?></span>
    </div>
  </div>
  <div class="sig-hero-side">
    <a href="<?= BASE_URL ?>/pages/signature_providers.php" class="btn btn-secondary">
      <?= icon_svg('briefcase') ?> <?= te('Provider directory') ?>
    </a>
    <?php if (!$isExt): ?>
    <a href="<?= BASE_URL ?>/pages/signing_requests.php" class="btn btn-primary">
      <?= icon_svg('pen-tool') ?> <?= te('Create signing request') ?>
    </a>
    <?php endif; ?>
  </div>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<!-- KPI tiles — every value is read from the demo database records. -->
<div class="sig-kpis">
  <div class="sig-kpi">
    <div class="sig-kpi-top">
      <span class="sig-kpi-icon"><?= icon_svg('briefcase') ?></span>
    </div>
    <div class="sig-kpi-value"><?= (int)$kpis['TotalProviders'] ?></div>
    <div class="sig-kpi-label"><?= te('Signature provider') ?></div>
    <div class="sig-kpi-sub"><?= te('VNPT SmartCA') ?></div>
  </div>
  <div class="sig-kpi">
    <div class="sig-kpi-top">
      <span class="sig-kpi-icon is-green"><?= icon_svg('check-circle') ?></span>
    </div>
    <div class="sig-kpi-value"><?= (int)$kpis['CertActive'] ?></div>
    <div class="sig-kpi-label"><?= te('Active certificates') ?></div>
    <div class="sig-kpi-sub"><?= te(':count demo certificates in total', ['count' => (int)$kpis['CertTotal']]) ?></div>
  </div>
  <div class="sig-kpi">
    <div class="sig-kpi-top">
      <span class="sig-kpi-icon is-amber"><?= icon_svg('clock') ?></span>
    </div>
    <div class="sig-kpi-value"><?= (int)$kpis['Pending'] ?></div>
    <div class="sig-kpi-label"><?= te('Pending signing requests') ?></div>
    <div class="sig-kpi-sub"><?= te('Pending, awaiting authentication or in progress') ?></div>
  </div>
  <div class="sig-kpi">
    <div class="sig-kpi-top">
      <span class="sig-kpi-icon is-green"><?= icon_svg('pen-tool') ?></span>
    </div>
    <div class="sig-kpi-value"><?= (int)$kpis['Signed'] ?></div>
    <div class="sig-kpi-label"><?= te('Completed demo signatures') ?></div>
    <div class="sig-kpi-sub"><?= te('Simulated signatures only') ?></div>
  </div>
  <div class="sig-kpi">
    <div class="sig-kpi-top">
      <span class="sig-kpi-icon is-slate"><?= icon_svg('alert-circle') ?></span>
    </div>
    <div class="sig-kpi-value"><?= (int)$kpis['CertExpiring'] ?></div>
    <div class="sig-kpi-label"><?= te('Expiring certificates') ?></div>
    <div class="sig-kpi-sub"><?= te('Within the next 30 days') ?></div>
  </div>
</div>

<!-- Provider overview -->
<div class="sig-section-head">
  <div>
    <h2><?= te('Provider overview') ?></h2>
    <p><?= te('Profile of VNPT SmartCA, the sole digital signature provider in this demo.') ?></p>
  </div>
  <a href="<?= BASE_URL ?>/pages/signature_providers.php" class="btn btn-ghost btn-sm">
    <?= te('View all') ?>
  </a>
</div>

<div class="sig-provider-grid" style="margin-bottom:24px;">
  <?php foreach ($providers as $p): ?>
  <article class="sig-provider-card">
    <div class="sig-provider-card-head">
      <?= dsig_provider_mark($p, 'md') ?>
      <div class="sig-provider-id">
        <div class="sig-provider-name"><?= e($p['ServiceName'] ?: $p['ProviderName']) ?></div>
        <div class="sig-provider-org"><?= e($p['ProviderOrganization'] ?: $p['ProviderName']) ?></div>
      </div>
    </div>
    <p class="sig-provider-desc"><?= e($p['ServiceDescription'] ?: $p['Description']) ?></p>
    <div class="sig-provider-meta">
      <span class="sig-soft-chip"><?= icon_svg('pen-tool') ?> <?= e($p['SigningMethod'] ?: $p['ProviderType']) ?></span>
      <?= dsig_integration_badge($p['IntegrationStatus']) ?>
    </div>
    <div class="sig-provider-foot">
      <?php $certCount = (int)$p['CertificateCount']; $sigCount = (int)$p['SignedRecordCount']; ?>
      <div class="sig-provider-stats">
        <span><strong><?= $certCount ?></strong> <?= te($certCount === 1 ? 'certificate' : 'certificates') ?></span>
        <span><strong><?= $sigCount ?></strong> <?= te($sigCount === 1 ? 'demo signature' : 'demo signatures') ?></span>
      </div>
      <div class="sig-inline-links">
        <a href="<?= BASE_URL ?>/pages/signature_provider.php?id=<?= (int)$p['ProviderID'] ?>"><?= te('View details') ?></a>
        <?php if ($isAdmin): ?>
        <a href="<?= BASE_URL ?>/pages/signature_provider.php?id=<?= (int)$p['ProviderID'] ?>#demo-config"><?= te('Configure demo') ?></a>
        <?php endif; ?>
      </div>
    </div>
  </article>
  <?php endforeach; ?>
</div>

<!-- Activity + status mix -->
<div class="grid-2" style="margin-bottom:24px; align-items:stretch;">
  <div class="card" style="margin-bottom:0;">
    <div class="card-header">
      <span class="card-title"><?= icon_svg('bar-chart') ?> <?= te('Signing activity (last 30 days)') ?></span>
    </div>
    <div style="padding:16px 18px 20px;">
      <canvas id="dsigActivity" height="230"></canvas>
    </div>
  </div>
  <div class="card" style="margin-bottom:0;">
    <div class="card-header">
      <span class="card-title"><?= icon_svg('layout-dashboard') ?> <?= te('Requests by status') ?></span>
    </div>
    <div style="padding:14px 18px 20px;">
      <?php foreach ($statusCounts as $status => $count): ?>
      <div style="display:flex; align-items:center; justify-content:space-between; gap:12px; padding:8px 0; border-bottom:1px solid var(--sig-border);">
        <span><?= dsig_request_badge($status) ?></span>
        <span style="font-weight:700; font-size:14.5px;"><?= (int)$count ?></span>
      </div>
      <?php endforeach; ?>
      <div style="margin-top:14px;">
        <a href="<?= BASE_URL ?>/pages/signing_history.php" class="btn btn-secondary btn-sm">
          <?= icon_svg('file-check') ?> <?= te('View signing history') ?>
        </a>
      </div>
    </div>
  </div>
</div>

<!-- Recent requests -->
<div class="card" style="margin-bottom:24px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('pen-tool') ?> <?= te('Recent signing requests') ?></span>
    <a href="<?= BASE_URL ?>/pages/signing_requests.php" class="btn btn-ghost btn-sm"><?= te('View all') ?></a>
  </div>
  <?php if (empty($recent)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('pen-tool') ?></div>
    <h3><?= te('No signing requests yet.') ?></h3>
    <p><?= te('Create the first demo request to see activity.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table sig-table sig-recent-table">
      <thead>
        <tr>
          <th><?= te('Request') ?></th>
          <th><?= te('Contract') ?></th>
          <th><?= te('Provider') ?></th>
          <th><?= te('Signer') ?></th>
          <th><?= te('Status') ?></th>
          <th><?= te('Created') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($recent as $r): ?>
        <tr>
          <td class="td-ref"><?= e($r['RequestCode']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$r['ContractID'] ?>"
               style="font-weight:600; color:var(--sig-ink);">
              <?= e(mb_strimwidth($r['ContractTitle'], 0, 40, '…')) ?>
            </a>
            <div class="td-meta"><?= e($r['ContractCode']) ?></div>
          </td>
          <td>
            <div class="sig-provider-cell">
              <?php if (!empty($r['ProviderName'])): ?>
                <?= dsig_provider_mark($r, 'sm') ?>
                <span><?= e($r['ProviderName']) ?></span>
              <?php else: ?>
                <span class="sig-muted">—</span>
              <?php endif; ?>
            </div>
          </td>
          <td class="td-meta"><?= e($r['SignerName']) ?></td>
          <td><?= dsig_request_badge($r['Status']) ?></td>
          <td class="td-meta"><?= fmt_date($r['CreatedAt']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/signing_request_detail.php?id=<?= (int)$r['RequestID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php endif; ?>
</div>

<!-- Admin: expiry notices + quick actions -->
<div class="grid-2" style="align-items:start;">
  <?php if ($isAdmin): ?>
  <div class="card" style="margin-bottom:0;">
    <div class="card-header">
      <span class="card-title"><?= icon_svg('alert-circle') ?> <?= te('Certificate expiry notices') ?></span>
      <a href="<?= BASE_URL ?>/pages/signature_certificates.php" class="btn btn-ghost btn-sm"><?= te('View all') ?></a>
    </div>
    <?php if (empty($expiring)): ?>
    <div style="padding:18px; font-size:13.5px; color:var(--sig-muted);">
      <?= te('No certificates are expiring within 30 days.') ?>
    </div>
    <?php else: ?>
    <div style="padding:8px 18px 16px;">
      <?php foreach ($expiring as $cert): ?>
      <div style="display:flex; align-items:center; justify-content:space-between; gap:10px; padding:9px 0; border-bottom:1px solid var(--sig-border);">
        <div>
          <div style="font-weight:600; font-size:13.5px;"><?= e($cert['CertificateAlias']) ?></div>
          <div class="td-meta"><?= e($cert['ProviderName']) ?> · <?= e($cert['SerialNumber']) ?></div>
        </div>
        <div style="text-align:right;">
          <?= dsig_cert_badge($cert['EffectiveStatus']) ?>
          <div class="td-meta" style="margin-top:3px;"><?= te('Expires :date', ['date' => fmt_date($cert['ValidTo'])]) ?></div>
        </div>
      </div>
      <?php endforeach; ?>
    </div>
    <?php endif; ?>
  </div>
  <?php endif; ?>

  <div class="card" style="margin-bottom:0;">
    <div class="card-header">
      <span class="card-title"><?= icon_svg('settings') ?> <?= te('Quick actions') ?></span>
    </div>
    <div style="padding:14px 18px 18px; display:flex; flex-direction:column; gap:9px;">
      <a href="<?= BASE_URL ?>/pages/signature_providers.php" class="btn btn-secondary" style="justify-content:flex-start;">
        <?= icon_svg('briefcase') ?> <?= te('Provider directory') ?>
      </a>
      <?php if (!$isExt): ?>
      <a href="<?= BASE_URL ?>/pages/signing_requests.php" class="btn btn-secondary" style="justify-content:flex-start;">
        <?= icon_svg('pen-tool') ?> <?= te('Create signing request') ?>
      </a>
      <?php endif; ?>
      <?php if ($isAdmin): ?>
      <a href="<?= BASE_URL ?>/pages/signature_certificates.php" class="btn btn-secondary" style="justify-content:flex-start;">
        <?= icon_svg('key') ?> <?= te('Manage certificates') ?>
      </a>
      <?php endif; ?>
      <a href="<?= BASE_URL ?>/pages/signing_history.php" class="btn btn-secondary" style="justify-content:flex-start;">
        <?= icon_svg('file-check') ?> <?= te('View signing history') ?>
      </a>
      <?php if (!$isExt): ?>
      <a href="<?= BASE_URL ?>/pages/signature_verify.php" class="btn btn-secondary" style="justify-content:flex-start;">
        <?= icon_svg('shield') ?> <?= te('Verify a signature') ?>
      </a>
      <?php endif; ?>
    </div>
  </div>
</div>

<div class="sig-demo-strip" style="margin-top:24px;" role="note">
  <?= icon_svg('info') ?>
  <span><?= te('No real certificate authority is contacted, no private keys are stored, and completed requests are never legally valid or marked as a legal contract signature.') ?></span>
</div>

<script>
(function () {
  var canvas = document.getElementById('dsigActivity');
  if (!canvas || typeof Chart === 'undefined') return;
  var labels = <?= json_encode($activity['dates']) ?>;
  var signed = <?= json_encode($activity['signed']) ?>;
  var unsuccessful = <?= json_encode($activity['unsuccessful']) ?>;
  new Chart(canvas, {
    type: 'line',
    data: {
      labels: labels,
      datasets: [
        {
          label: <?= json_encode(__('Signed (Demo) per day'), JSON_UNESCAPED_UNICODE) ?>,
          data: signed,
          borderColor: '#0b57a4',
          backgroundColor: 'rgba(11,87,164,.10)',
          fill: true,
          tension: .35,
          borderWidth: 2,
          pointRadius: 2
        },
        {
          label: <?= json_encode(__('Unsuccessful per day'), JSON_UNESCAPED_UNICODE) ?>,
          data: unsuccessful,
          borderColor: '#c0392b',
          backgroundColor: 'rgba(192,57,43,.08)',
          fill: true,
          tension: .35,
          borderWidth: 2,
          pointRadius: 2
        }
      ]
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      interaction: { mode: 'index', intersect: false },
      plugins: {
        legend: { labels: { boxWidth: 10, usePointStyle: true, font: { size: 11 } } }
      },
      scales: {
        x: { ticks: { maxTicksLimit: 8, font: { size: 10 } }, grid: { display: false } },
        y: { beginAtZero: true, ticks: { precision: 0, font: { size: 10 } } }
      }
    }
  });
})();
</script>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
