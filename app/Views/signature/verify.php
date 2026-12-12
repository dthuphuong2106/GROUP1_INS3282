<?php
/**
 * Digital Signature — Signature Verification (DEMO)
 * Variables from DigitalSignatureController::verify():
 *   $user, $recordId, $record, $request, $result, $error
 */
$page_title = __('Signature verification');
$active_nav = 'signature';
$active_tab = 'verify';
$extra_css = ['signature-portal.css'];
$isExternal = $user['role'] === 'external';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Document verification') ?></h1>
    <p><?= te('Recompute the stored SHA-256 hashes and review the demo signing result.') ?></p>
  </div>
</div>

<div class="sig-demo-strip">
  <?= icon_svg('info') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<div class="card" style="margin-bottom:16px;">
  <form method="GET" action="<?= BASE_URL ?>/pages/signature_verify.php">
    <div class="table-toolbar">
      <div class="search-field" style="min-width:280px;">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="number" min="1" name="record" value="<?= $recordId ?: '' ?>"
               placeholder="<?= te('Signing record ID…') ?>" autocomplete="off">
      </div>
      <button type="submit" class="btn btn-primary btn-sm"><?= icon_svg('shield') ?> <?= te('Verify') ?></button>
      <div class="toolbar-spacer"></div>
      <a href="<?= BASE_URL ?>/pages/signing_history.php" class="btn btn-ghost btn-sm">
        <?= te('Find a record in signing history') ?>
      </a>
    </div>
  </form>
</div>

<?php if ($error): ?>
<div class="card" style="border-color:var(--color-danger);">
  <div style="padding:18px; color:var(--color-danger); font-size:14.5px; display:flex; gap:9px; align-items:center;">
    <?= icon_svg('alert-circle') ?> <?= e($error) ?>
  </div>
</div>
<?php endif; ?>

<?php if ($result): ?>
<?php
  $ok = $result['status'] === 'Integrity Verified (Demo)';
  $rec = $result['record'];
  $req = $result['request'];
  $txnId = 'TXN-DEMO-' . str_pad((string)(int)$rec['RecordID'], 6, '0', STR_PAD_LEFT);
  $integrityState = $ok ? 'is-ok' : 'is-bad';
  $integrityLabel = $ok ? te('Inspection passed') : te('Inspection failed');
?>
<div class="card" style="margin-bottom:16px;">
  <div class="dsig-verify-head">
    <div class="dsig-verify-icon" style="color:<?= $ok ? 'var(--color-success)' : 'var(--color-danger)' ?>;">
      <?= icon_svg($ok ? 'check-circle' : 'x-circle') ?>
    </div>
    <div>
      <div style="font-size:19px; font-weight:700;"><?= dsig_verify_badge($result['status']) ?></div>
      <div class="td-meta"><?= te('Record #:id · checked :time', ['id' => (int)$rec['RecordID'], 'time' => fmt_datetime(date('Y-m-d H:i:s'))]) ?></div>
    </div>
  </div>

  <div class="dsig-kv">
    <div class="dsig-kv-row">
      <span class="dsig-kv-key"><?= te('Result') ?></span>
      <span class="dsig-kv-val"><?= e($result['details']) ?></span>
    </div>
    <div class="dsig-kv-row">
      <span class="dsig-kv-key"><?= te('Transaction ID') ?></span>
      <span class="dsig-kv-val text-mono" style="font-size:13.5px;"><?= e($txnId) ?></span>
    </div>
    <div class="dsig-kv-row">
      <span class="dsig-kv-key"><?= te('Document hash (stored)') ?></span>
      <span class="dsig-kv-val"><code class="dsig-hash"><?= e($rec['DocumentHash']) ?></code></span>
    </div>
    <div class="dsig-kv-row">
      <span class="dsig-kv-key"><?= te('Document hash (recomputed)') ?></span>
      <span class="dsig-kv-val">
        <?php if ($result['currentHash'] === null): ?>
          <span style="color:var(--color-danger); font-weight:600;"><?= te('The source document is unavailable.') ?></span>
        <?php else: ?>
          <code class="dsig-hash"><?= e($result['currentHash']) ?></code>
          <div class="td-meta" style="font-weight:600; color:<?= $result['documentMatches'] ? 'var(--color-success)' : 'var(--color-danger)' ?>;">
            <?= $result['documentMatches'] ? te('Matches the stored hash') : te('Does not match the stored hash') ?>
          </div>
        <?php endif; ?>
      </span>
    </div>
    <div class="dsig-kv-row">
      <span class="dsig-kv-key"><?= te('Demo artifact') ?></span>
      <span class="dsig-kv-val" style="font-weight:600; color:<?= $result['artifactMatches'] ? 'var(--color-success)' : 'var(--color-danger)' ?>;">
        <?= $result['artifactMatches'] ? te('Artifact hash matches') : te('Artifact missing or altered') ?>
      </span>
    </div>
  </div>

  <div style="display:flex; gap:9px; flex-wrap:wrap; padding:0 18px 18px;">
    <a href="<?= BASE_URL ?>/pages/signature_verify.php?record=<?= (int)$rec['RecordID'] ?>" class="btn btn-secondary">
      <?= icon_svg('refresh') ?> <?= te('Re-run verification') ?>
    </a>
    <a href="<?= BASE_URL ?>/pages/signature_artifact.php?record=<?= (int)$rec['RecordID'] ?>&inline=1"
       target="_blank" rel="noopener" class="btn btn-ghost">
      <?= icon_svg('eye') ?> <?= te('Open demo PDF') ?>
    </a>
    <a href="<?= BASE_URL ?>/pages/signature_artifact.php?record=<?= (int)$rec['RecordID'] ?>" class="btn btn-ghost">
      <?= icon_svg('download') ?> <?= te('Download') ?>
    </a>
  </div>
</div>

<div class="sig-section-head">
  <h2><?= icon_svg('shield') ?> <?= te('What this verification does and does not prove') ?></h2>
  <p><?= te('Each check below answers a different question. Do not read one as a substitute for another.') ?></p>
</div>

<div class="sig-layers">
  <div class="sig-layer is-integrity">
    <h4><?= te('Document integrity') ?></h4>
    <p><?= te('The SHA-256 digest of the stored document was recomputed and compared with the digest captured at signing time. A match means the file content was not altered after the demo signature was recorded.') ?></p>
    <span class="sig-layer-state <?= $integrityState ?>">
      <?= icon_svg($ok ? 'check-circle' : 'x-circle') ?> <?= $integrityLabel ?>
    </span>
  </div>
  <div class="sig-layer is-crypto">
    <h4><?= te('Cryptographic signature') ?></h4>
    <p><?= te('No real cryptographic signature exists. The stored signature value was generated by this demo simulation and is not backed by a certificate authority, private key, or trusted timestamp.') ?></p>
    <span class="sig-layer-state is-neutral"><?= icon_svg('info') ?> <?= te('Simulated only — not real cryptography') ?></span>
  </div>
  <div class="sig-layer is-legal">
    <h4><?= te('Legal validity') ?></h4>
    <p><?= te('These records have no legal effect. They do not replace a legally compliant electronic signature process and do not change the official status of any contract.') ?></p>
    <span class="sig-layer-state is-warn"><?= icon_svg('alert-circle') ?> <?= te('Not legally valid') ?></span>
  </div>
</div>

<div class="sig-demo-strip" style="margin-top:4px;">
  <?= icon_svg('alert-circle') ?>
  <span><strong><?= te('A matching SHA-256 hash does not prove a real signature.') ?></strong> <?= te('It only confirms that the stored file still matches the hash captured by this demo. Cryptographic authenticity and legal validity require a real certificate authority and a compliant signing process.') ?></span>
</div>

<div class="sig-profile-grid">
  <div class="sig-panel" style="margin-bottom:0;">
    <div class="sig-panel-head">
      <h3><?= icon_svg('file-check') ?> <?= te('Transaction details') ?></h3>
    </div>
    <div class="sig-panel-body">
      <div class="sig-dl">
        <div class="sig-dl-row"><span><?= te('Request') ?></span><strong>
          <a href="<?= BASE_URL ?>/pages/signing_request_detail.php?id=<?= (int)$req['RequestID'] ?>"><?= e($req['RequestCode']) ?></a>
        </strong></div>
        <div class="sig-dl-row"><span><?= te('Contract') ?></span><strong><?= e($req['ContractCode']) ?> · v<?= (int)$req['VersionNumber'] ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Provider') ?></span><strong><?= e($req['ProviderName'] ?? '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Certificate') ?></span><strong><?= e($req['CertificateAlias'] ?? '—') ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Signer') ?></span><strong><?= e($rec['SignerName']) ?><?php if (!empty($rec['SignerTitle'])): ?><span class="sig-dl-note"><?= e($rec['SignerTitle']) ?></span><?php endif; ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Signed at') ?></span><strong><?= fmt_datetime($rec['SignedAt']) ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Last verified') ?></span><strong><?= !empty($rec['VerifiedAt']) ? fmt_datetime($rec['VerifiedAt']) : '—' ?></strong></div>
        <div class="sig-dl-row"><span><?= te('Simulated signature value') ?></span><strong><code class="dsig-hash dsig-hash-sm"><?= e($rec['SignatureValue']) ?></code></strong></div>
      </div>
    </div>
  </div>

  <div class="sig-panel" style="margin-bottom:0;">
    <div class="sig-panel-head">
      <h3><?= icon_svg('file-text') ?> <?= te('Document comparison') ?></h3>
    </div>
    <div class="sig-panel-body">
      <div class="sig-dl">
        <div class="sig-dl-row"><span><?= te('Algorithm') ?></span><strong>SHA-256</strong></div>
        <div class="sig-dl-row"><span><?= te('Stored hash') ?></span><strong><code class="dsig-hash dsig-hash-sm"><?= e($rec['DocumentHash']) ?></code></strong></div>
        <div class="sig-dl-row"><span><?= te('Recomputed hash') ?></span><strong>
          <?php if ($result['currentHash'] === null): ?>
            <?= te('Unavailable') ?>
          <?php else: ?>
            <code class="dsig-hash dsig-hash-sm"><?= e($result['currentHash']) ?></code>
          <?php endif; ?>
        </strong></div>
        <div class="sig-dl-row"><span><?= te('Comparison') ?></span><strong style="color:<?= $result['documentMatches'] ? 'var(--color-success)' : 'var(--color-danger)' ?>;">
          <?= $result['documentMatches'] ? te('Identical') : te('Different') ?>
        </strong></div>
      </div>
    </div>
  </div>
</div>

<?php elseif (!$error): ?>
<div class="card">
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('shield') ?></div>
    <h3><?= te('Enter a signing record ID to verify its integrity.') ?></h3>
    <p><?= te('Record IDs are listed in the signing history. Verification recomputes the SHA-256 of the exact signed version.') ?></p>
    <a href="<?= BASE_URL ?>/pages/signing_history.php" class="btn btn-secondary"><?= te('Open signing history') ?></a>
  </div>
</div>

<div class="sig-layers" style="margin-top:16px;">
  <div class="sig-layer is-integrity">
    <h4><?= te('Document integrity') ?></h4>
    <p><?= te('Comparing the stored SHA-256 digest with a fresh recomputation detects changes to the document file.') ?></p>
    <span class="sig-layer-state is-neutral"><?= icon_svg('info') ?> <?= te('Awaiting a record') ?></span>
  </div>
  <div class="sig-layer is-crypto">
    <h4><?= te('Cryptographic signature') ?></h4>
    <p><?= te('This demo never creates a real cryptographic signature; signature values are simulated locally.') ?></p>
    <span class="sig-layer-state is-neutral"><?= icon_svg('info') ?> <?= te('Simulated only — not real cryptography') ?></span>
  </div>
  <div class="sig-layer is-legal">
    <h4><?= te('Legal validity') ?></h4>
    <p><?= te('No record in this environment is legally valid, regardless of its verification status.') ?></p>
    <span class="sig-layer-state is-warn"><?= icon_svg('alert-circle') ?> <?= te('Not legally valid') ?></span>
  </div>
</div>
<?php endif; ?>

<div class="dsig-disclaimer">
  <?= icon_svg('info') ?>
  <span><?= te('Verification is performed by this demo environment only. It does not validate a legal electronic signature or confirm authenticity with any certificate authority.') ?></span>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
