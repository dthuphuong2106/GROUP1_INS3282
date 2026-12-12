<?php
/**
 * Digital Signature — provider directory (DEMO).
 * VNPT SmartCA is the only provider presented to users. The directory and
 * provider profile are visible to every signed-in role; administrators may
 * only adjust demo-only settings (no provider creation or status changes).
 *
 * Variables: $user, $providers
 */
$page_title = __('Provider directory');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'providers';
$isAdmin    = $user['role'] === 'admin';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <h1><?= te('Provider directory') ?></h1>
    <p><?= te('Provider profile and demo-only integration for VNPT SmartCA, the sole provider in this deployment.') ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <span class="sig-soft-chip"><?= te('Demo only') ?></span>
      <span class="sig-soft-chip"><?= te('Not connected') ?></span>
    </div>
  </div>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<?php if (empty($providers)): ?>
<div class="card">
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('briefcase') ?></div>
    <h3><?= te('No providers found.') ?></h3>
    <p><?= te('The VNPT SmartCA provider record is missing. Contact the system administrator.') ?></p>
  </div>
</div>
<?php else: ?>
<div class="sig-provider-grid">
  <?php foreach ($providers as $p): ?>
  <article class="sig-provider-card">
    <div class="sig-provider-card-head">
      <?= dsig_provider_mark($p, 'md') ?>
      <div class="sig-provider-id">
        <a class="sig-provider-name" href="<?= BASE_URL ?>/pages/signature_provider.php?id=<?= (int)$p['ProviderID'] ?>">
          <?= e($p['ServiceName'] ?: $p['ProviderName']) ?>
        </a>
        <div class="sig-provider-org"><?= e($p['ProviderOrganization'] ?: $p['ProviderName']) ?></div>
      </div>
    </div>

    <p class="sig-provider-desc"><?= e($p['ServiceDescription'] ?: $p['Description']) ?></p>

    <div class="sig-provider-meta">
      <span class="sig-soft-chip"><?= icon_svg('pen-tool') ?> <?= e($p['SigningMethod'] ?: $p['ProviderType']) ?></span>
      <?= dsig_integration_badge($p['IntegrationStatus']) ?>
      <span class="badge <?= $p['Status'] === 'Active' ? 'badge-active' : 'badge-draft' ?>">
        <?= te('Provider status') ?>: <?= e(t_label('status.' . $p['Status'], $p['Status'])) ?>
      </span>
    </div>

    <div class="sig-provider-links">
      <?php if (!empty($p['OfficialWebsite'])): ?>
      <a href="<?= e($p['OfficialWebsite']) ?>" target="_blank" rel="noopener noreferrer"><?= te('Official website') ?></a>
      <?php endif; ?>
      <?php if (!empty($p['ProductURL'])): ?>
      <a href="<?= e($p['ProductURL']) ?>" target="_blank" rel="noopener noreferrer"><?= te('Product information') ?></a>
      <?php endif; ?>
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

<div class="sig-demo-strip" style="margin-top:22px;" role="note">
  <?= icon_svg('info') ?>
  <span><?= te('VNPT SmartCA is represented by a neutral wordmark tile. Official logo files are not embedded in this demo, and no provider has been contacted.') ?></span>
</div>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
