<?php
/**
 * Digital Signature — provider profile (DEMO).
 * Directory data is visible to every role; demo configuration and the
 * audit log are administrator-only. No live provider connection exists.
 *
 * Variables: $user, $provider, $certificates, $auditTrail
 */
$page_title = __('Provider directory');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'providers';
$isAdmin    = $user['role'] === 'admin';
$backUrl    = BASE_URL . '/pages/signature_providers.php';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <a href="<?= $backUrl ?>" class="sig-back-link"><?= icon_svg('arrow-left') ?> <?= te('Back to providers') ?></a>
    <div class="sig-provider-hero-id">
      <?= dsig_provider_mark($provider, 'lg') ?>
      <div class="sig-provider-id">
        <h1><?= e($provider['ServiceName'] ?: $provider['ProviderName']) ?></h1>
        <div class="sig-provider-org"><?= e($provider['ProviderOrganization'] ?: $provider['ProviderName']) ?></div>
      </div>
    </div>
    <p><?= e($provider['ServiceDescription'] ?: $provider['Description']) ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <?= dsig_integration_badge($provider['IntegrationStatus']) ?>
      <span class="badge <?= $provider['Status'] === 'Active' ? 'badge-active' : 'badge-draft' ?>">
        <?= te('Provider status') ?>: <?= e(t_label('status.' . $provider['Status'], $provider['Status'])) ?>
      </span>
    </div>
  </div>
  <div class="sig-hero-side">
    <?php if (!empty($provider['OfficialWebsite'])): ?>
    <a href="<?= e($provider['OfficialWebsite']) ?>" target="_blank" rel="noopener noreferrer" class="btn btn-secondary">
      <?= icon_svg('shield') ?> <?= te('Official provider website') ?>
    </a>
    <?php endif; ?>
    <?php if (!empty($provider['ProductURL'])): ?>
    <a href="<?= e($provider['ProductURL']) ?>" target="_blank" rel="noopener noreferrer" class="btn btn-secondary">
      <?= icon_svg('file-text') ?> <?= te('Official product page') ?>
    </a>
    <?php endif; ?>
  </div>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<div class="sig-profile-grid">
  <div class="sig-panel">
    <div class="sig-panel-head"><?= icon_svg('briefcase') ?> <?= te('Company information') ?></div>
    <div class="sig-panel-body">
      <div class="sig-dl">
        <div class="sig-dl-row"><span><?= te('Provider organization') ?></span><strong><?= e($provider['ProviderOrganization'] ?: '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Service name') ?></span><strong><?= e($provider['ServiceName'] ?: $provider['ProviderName']) ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Provider type') ?></span><strong><?= e($provider['ProviderType']) ?></strong></div>
        <div class="sig-dl-row">
          <span><?= te('Official website') ?></span>
          <strong>
            <?php if (!empty($provider['OfficialWebsite'])): ?>
            <a href="<?= e($provider['OfficialWebsite']) ?>" target="_blank" rel="noopener noreferrer"><?= e($provider['OfficialWebsite']) ?></a>
            <?php else: ?>
            <?= te('Contact provider for details.') ?>
            <?php endif; ?>
          </strong>
        </div>
        <div class="sig-dl-row">
          <span><?= te('Product information') ?></span>
          <strong>
            <?php if (!empty($provider['ProductURL'])): ?>
            <a href="<?= e($provider['ProductURL']) ?>" target="_blank" rel="noopener noreferrer"><?= e($provider['ProductURL']) ?></a>
            <?php else: ?>
            <?= te('Contact provider for details.') ?>
            <?php endif; ?>
          </strong>
        </div>
        <div class="sig-dl-row"><span><?= te('Provider contact') ?></span><strong><?= e($provider['ContactNote'] ?: __('Contact provider for details.')) ?></strong></div>
      </div>
    </div>
  </div>

  <div class="sig-panel">
    <div class="sig-panel-head"><?= icon_svg('pen-tool') ?> <?= te('Service information') ?></div>
    <div class="sig-panel-body">
      <div class="sig-dl">
        <div class="sig-dl-row"><span><?= te('Service type') ?></span><strong><?= e($provider['ServiceType'] ?: '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Signing method') ?></span><strong><?= e($provider['SigningMethod'] ?: '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Integration type') ?></span><strong><?= e($provider['IntegrationType'] ?: '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Integration status') ?></span><strong><?= dsig_integration_badge($provider['IntegrationStatus']) ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Provider status') ?></span><strong><span class="badge <?= $provider['Status'] === 'Active' ? 'badge-active' : 'badge-draft' ?>"><?= e(t_label('status.' . $provider['Status'], $provider['Status'])) ?></span></strong></div>
        <div class="sig-dl-row"><span><?= te('Linked demo certificates') ?></span><strong><?= (int)$provider['CertTotal'] ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Completed demo signatures') ?></span><strong><?= (int)$provider['SignedCount'] ?></strong></div>
      </div>
    </div>
  </div>
</div>

<div class="sig-panel" id="demo-config">
  <div class="sig-panel-head"><?= icon_svg('settings') ?> <?= te('Integration configuration') ?></div>
  <div class="sig-panel-body">
    <div class="sig-dl">
      <div class="sig-dl-row"><span><?= te('Demo environment') ?></span><strong><?= te('Enabled') ?></strong></div>
      <div class="sig-dl-row">
        <span><?= te('Connection status') ?></span>
        <strong><span class="sig-config-status"><?= te('NOT CONNECTED') ?></span></strong>
      </div>
      <div class="sig-dl-row"><span><?= te('API endpoint') ?></span><strong class="sig-muted"><?= e($provider['EndpointURL'] ?: __('Not configured')) ?></strong></div>
      <div class="sig-dl-row"><span><?= te('Client ID') ?></span><strong class="sig-muted"><?= te('Not configured') ?></strong></div>
      <div class="sig-dl-row"><span><?= te('API credentials') ?></span><strong class="sig-muted"><?= te('Not configured') ?></strong></div>
      <div class="sig-dl-row">
        <span><?= te('Last connection test') ?></span>
        <strong>
          <?php if (!empty($provider['DemoLastTestAt'])): ?>
            <?= e(fmt_datetime($provider['DemoLastTestAt'])) ?>
            <?php if (!empty($provider['DemoLastTestResult'])): ?>
            <div class="sig-test-result"><?= e($provider['DemoLastTestResult']) ?></div>
            <?php endif; ?>
          <?php else: ?>
            <span class="sig-muted"><?= te('Not available') ?></span>
          <?php endif; ?>
        </strong>
      </div>
    </div>

    <p class="sig-config-note"><?= te('This profile uses publicly available provider information. No API integration exists, no credentials are stored, and no signing request is sent to the provider.') ?></p>

    <?php if ($isAdmin): ?>
    <div class="sig-btn-row">
      <form method="POST" action="<?= BASE_URL ?>/pages/signature_provider.php?id=<?= (int)$provider['ProviderID'] ?>">
        <?= csrf_field() ?>
        <input type="hidden" name="provider_id" value="<?= (int)$provider['ProviderID'] ?>">
        <input type="hidden" name="post_action" value="provider_test">
        <button type="submit" class="btn btn-secondary"><?= icon_svg('activity') ?> <?= te('Run demo connection test') ?></button>
      </form>
    </div>

    <div class="sig-config-form">
      <h3><?= te('Configure demo environment') ?></h3>
      <p class="sig-muted"><?= te('Demo settings are stored locally for this demonstration only. Never enter real provider credentials, API keys, passwords or OTPs.') ?></p>
      <form method="POST" action="<?= BASE_URL ?>/pages/signature_provider.php?id=<?= (int)$provider['ProviderID'] ?>">
        <?= csrf_field() ?>
        <input type="hidden" name="provider_id" value="<?= (int)$provider['ProviderID'] ?>">
        <input type="hidden" name="post_action" value="provider_demo_config">
        <div class="form-group">
          <label class="form-label"><?= te('Provider') ?></label>
          <input type="text" class="form-input" value="<?= e($provider['ProviderName']) ?>" readonly>
        </div>
        <div class="form-group">
          <label class="form-label" for="demo_notes"><?= te('Demo notes') ?></label>
          <textarea class="form-input" id="demo_notes" name="demo_notes" rows="3" maxlength="1000"><?= e($provider['DemoNotes'] ?? '') ?></textarea>
        </div>
        <div class="sig-btn-row">
          <button type="submit" class="btn btn-primary"><?= te('Save') ?></button>
        </div>
      </form>
    </div>
    <?php endif; ?>
  </div>
</div>

<div class="sig-panel">
  <div class="sig-panel-head"><?= icon_svg('dollar-sign') ?> <?= te('Service packages') ?></div>
  <div class="sig-panel-body">
    <div class="table-wrapper">
      <table class="data-table sig-table">
        <thead>
          <tr>
            <th><?= te('Package information') ?></th>
            <th><?= te('Pricing') ?></th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td class="sig-cell-strong"><?= te('Provider service package') ?></td>
            <td><?= te('Contact provider for current pricing.') ?></td>
          </tr>
        </tbody>
      </table>
    </div>
    <p class="sig-config-note" style="margin-bottom:0;"><?= te('Prices and package details are provided by the provider and are not stored in this demo.') ?></p>
  </div>
</div>

<div class="sig-panel">
  <div class="sig-panel-head">
    <?= icon_svg('key') ?> <?= te('Linked demo certificates') ?>
    <?php if ($isAdmin): ?>
    <a href="<?= BASE_URL ?>/pages/signature_certificates.php" class="btn btn-ghost btn-sm"><?= te('View all') ?></a>
    <?php endif; ?>
  </div>
  <div class="sig-panel-body">
    <?php if (empty($certificates)): ?>
    <div class="empty-state" style="padding:28px 16px;">
      <h3><?= te('No certificates are linked to this provider.') ?></h3>
    </div>
    <?php else: ?>
    <div class="table-wrapper">
      <table class="data-table sig-table sig-provider-certs">
        <thead>
          <tr>
            <th><?= te('Certificate ID') ?></th>
            <th><?= te('Certificate alias') ?></th>
            <th><?= te('Serial number') ?></th>
            <th><?= te('Owner') ?></th>
            <th><?= te('Valid to') ?></th>
            <th><?= te('Status') ?></th>
          </tr>
        </thead>
        <tbody>
          <?php foreach ($certificates as $cert): ?>
          <tr>
            <td class="td-ref">#<?= (int)$cert['CertificateID'] ?></td>
            <td>
              <div class="sig-cell-strong"><?= e($cert['CertificateAlias']) ?></div>
              <div class="td-meta"><?= e($cert['CertificateType'] ?? '') ?></div>
            </td>
            <td class="sig-mono"><?= e($cert['SerialNumber']) ?></td>
            <td class="td-meta"><?= e($cert['OwnerName'] ?: __('Unassigned')) ?></td>
            <td class="td-meta"><?= fmt_date($cert['ValidTo']) ?></td>
            <td><?= dsig_cert_badge($cert['EffectiveStatus']) ?></td>
          </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php endif; ?>
  </div>
</div>

<?php if ($isAdmin): ?>
<div class="sig-panel">
  <div class="sig-panel-head"><?= icon_svg('activity') ?> <?= te('Provider audit log') ?></div>
  <div class="sig-panel-body">
    <?php if (empty($auditTrail)): ?>
    <div class="empty-state" style="padding:28px 16px;">
      <h3><?= te('No provider activity recorded yet.') ?></h3>
    </div>
    <?php else: ?>
    <div class="table-wrapper">
      <table class="data-table sig-table">
        <thead>
          <tr>
            <th><?= te('Date') ?></th>
            <th><?= te('Action') ?></th>
            <th><?= te('User') ?></th>
            <th><?= te('Details') ?></th>
          </tr>
        </thead>
        <tbody>
          <?php foreach ($auditTrail as $log): ?>
          <tr>
            <td class="td-meta"><?= fmt_datetime($log['CreatedAt']) ?></td>
            <td class="sig-cell-strong"><?= e($log['Action']) ?></td>
            <td class="td-meta"><?= e($log['ActorName'] ?: '—') ?></td>
            <td class="td-meta" style="max-width:340px; word-break:break-word;"><?= e(mb_strimwidth((string)($log['Details'] ?? ''), 0, 120, '…')) ?></td>
          </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php endif; ?>
  </div>
</div>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
