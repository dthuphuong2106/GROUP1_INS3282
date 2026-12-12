<?php
/**
 * Section tabs for the digital signature module.
 * Variables: $user, $active_tab
 */
$isAdmin = ($user['role'] ?? '') === 'admin';
$tabs = [
    'overview'  => ['label' => 'Overview',              'url' => '/pages/digital_signature.php'],
    'providers' => ['label' => 'Provider',              'url' => '/pages/signature_providers.php'],
    'certs'     => ['label' => 'Certificates',          'url' => '/pages/signature_certificates.php', 'admin' => true],
    'requests'  => ['label' => 'Signing Requests',      'url' => '/pages/signing_requests.php'],
    'history'   => ['label' => 'Signing History',       'url' => '/pages/signing_history.php'],
    'verify'    => ['label' => 'Signature Verification','url' => '/pages/signature_verify.php', 'internal' => true],
];
?>
<div class="tabs dsig-tabs">
  <?php foreach ($tabs as $key => $tab): ?>
    <?php if (!empty($tab['admin']) && !$isAdmin) continue; ?>
    <?php if (!empty($tab['internal']) && ($user['role'] ?? '') === 'external') continue; ?>
    <a href="<?= BASE_URL . $tab['url'] ?>"
       class="tab <?= ($active_tab ?? '') === $key ? 'active' : '' ?>">
      <?= te($tab['label']) ?>
    </a>
  <?php endforeach; ?>
</div>
