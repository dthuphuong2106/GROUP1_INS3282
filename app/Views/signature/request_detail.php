<?php
/**
 * Digital Signature — request detail (DEMO).
 * Variables from DigitalSignatureController::requestDetail():
 *   $user, $request, $record, $verification, $auditTrail, $sequence
 */
$page_title = __('Signing request');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'requests';
$isExternal = $user['role'] === 'external';
$isAdmin    = $user['role'] === 'admin';
$canManage  = $isAdmin
    || ($user['role'] === 'staff' && (string)($user['staff_id'] ?? '') !== ''
        && (string)$request['OwnerStaffID'] === (string)$user['staff_id']);
$isSigner   = (int)$request['SignerAccountID'] === (int)$user['account_id'];
$status     = $request['Status'];
$sequence   = $sequence ?? ['position' => 1, 'total' => 1];
$deadline   = $request['SigningDeadline'] ?? null;
$deadlineTs = $deadline ? strtotime($deadline) : null;
$isOpen     = in_array($status, ['Pending', 'AwaitingConfirmation', 'Processing'], true);
$isOverdue  = $deadlineTs && $isOpen && $deadlineTs < time();

$step = static function (array $states): string {
    // $states = [done, active, failed] booleans
    if (!empty($states[2])) return 'is-fail';
    if (!empty($states[0])) return 'is-done';
    if (!empty($states[1])) return 'is-active';
    return 'is-pending';
};
$sentDone      = !in_array($status, ['Pending'], true);
$confirmedDone = !empty($request['ConfirmedAt']) || in_array($status, ['Processing', 'Signed'], true);
$failed        = in_array($status, ['Rejected', 'Failed', 'Cancelled'], true);
$invalidRecord = $status === 'Signed' && ($record['VerificationStatus'] ?? null) !== DigitalSignatureSimulationService::VERIFY_OK;
$failed = $failed || $invalidRecord;
$signedDone = $status === 'Signed' && !$invalidRecord;

include __DIR__ . '/../../../includes/layout_head.php';
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <a href="<?= BASE_URL ?>/pages/signing_requests.php" class="sig-back-link"><?= icon_svg('arrow-left') ?> <?= te('Back to requests') ?></a>
    <h1 style="margin-top:8px; display:flex; align-items:center; gap:10px; flex-wrap:wrap;">
      <?= e($request['RequestCode']) ?>
      <?= $invalidRecord ? dsig_verify_badge($record['VerificationStatus'] ?? DigitalSignatureSimulationService::VERIFY_FAILED) : dsig_request_badge($status) ?>
    </h1>
    <p><?= te('Demo signing request linked to a frozen contract version.') ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <?php if ($deadlineTs): ?>
      <span class="sig-soft-chip"><?= te('Signing deadline') ?>: <?= fmt_date($deadline) ?><?= $isOverdue ? ' · ' . te('Overdue') : '' ?></span>
      <?php endif; ?>
      <?php if (!empty($request['ProviderName'])): ?>
      <span class="sig-soft-chip"><?= e($request['ProviderName']) ?></span>
      <?php endif; ?>
    </div>
  </div>
  <div class="sig-hero-side">
    <?php if ($record): ?>
    <a href="<?= BASE_URL ?>/pages/signature_verify.php?record=<?= (int)$record['RecordID'] ?>" class="btn btn-secondary">
      <?= icon_svg('shield') ?> <?= te('Verify integrity') ?>
    </a>
    <?php endif; ?>
  </div>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<div class="grid-2" style="align-items:start; margin-top:16px;">
  <!-- Summary -->
  <div>
    <div class="sig-panel" style="margin-bottom:16px;">
      <div class="sig-panel-head"><?= icon_svg('file-text') ?> <?= te('Request summary') ?></div>
      <div class="sig-panel-body">
        <div class="sig-dl">
          <div class="sig-dl-row">
            <span><?= te('Contract') ?></span>
            <strong>
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$request['ContractID'] ?>"><?= e($request['ContractCode']) ?></a>
              <div class="td-meta"><?= e($request['ContractTitle']) ?></div>
              <div class="td-meta"><?= e($request['CounterpartyName']) ?></div>
            </strong>
          </div>
          <div class="sig-dl-row">
            <span><?= te('Contract status') ?></span>
            <strong>
              <?= status_badge($request['ContractStatus']) ?>
              <div class="td-meta"><?= te('The official contract status is not changed by this demo.') ?></div>
            </strong>
          </div>
          <div class="sig-dl-row"><span><?= te('Document version') ?></span><strong>v<?= (int)$request['VersionNumber'] ?></strong></div>
          <div class="sig-dl-row">
            <span><?= te('Signer') ?></span>
            <strong>
              <?= e($request['SignerName']) ?>
              <?php if (!empty($request['SignerTitle'])): ?><div class="td-meta"><?= e($request['SignerTitle']) ?></div><?php endif; ?>
              <div class="td-meta"><?= $request['SignerParty'] === 'external' ? te('External (Counterparty)') : te('Internal (Vinamilk)') ?></div>
            </strong>
          </div>
          <div class="sig-dl-row"><span><?= te('Signer role') ?></span><strong><?= $request['SignerParty'] === 'external' ? te('External (Counterparty)') : te('Internal (Vinamilk)') ?></strong></div>
          <div class="sig-dl-row">
            <span><?= te('Signing sequence') ?></span>
            <strong><?= te('Step :current of :total for this contract version', ['current' => (int)$sequence['position'], 'total' => (int)$sequence['total']]) ?></strong>
          </div>
          <div class="sig-dl-row"><span><?= te('Requested by') ?></span><strong><?= e($request['RequesterName'] ?? '—') ?></strong></div>
          <div class="sig-dl-row">
            <span><?= te('Signing deadline') ?></span>
            <strong class="<?= $isOverdue ? 'sig-deadline is-overdue' : '' ?>">
              <?= $deadlineTs ? fmt_datetime($deadline) : '—' ?>
              <?php if ($isOverdue): ?><div class="td-meta"><?= te('Overdue') ?></div><?php endif; ?>
            </strong>
          </div>
          <div class="sig-dl-row"><span><?= te('Created') ?></span><strong><?= fmt_datetime($request['CreatedAt']) ?></strong></div>
          <?php if (!empty($request['ConfirmedAt'])): ?>
          <div class="sig-dl-row"><span><?= te('Confirmed') ?></span><strong><?= fmt_datetime($request['ConfirmedAt']) ?></strong></div>
          <?php endif; ?>
          <?php if (!empty($request['CompletedAt'])): ?>
          <div class="sig-dl-row"><span><?= te('Completed') ?></span><strong><?= fmt_datetime($request['CompletedAt']) ?></strong></div>
          <?php endif; ?>
        </div>
      </div>
    </div>

    <div class="sig-panel" style="margin-bottom:16px;">
      <div class="sig-panel-head"><?= icon_svg('briefcase') ?> <?= te('Provider') ?></div>
      <div class="sig-panel-body">
        <?php if (!empty($request['ProviderName'])): ?>
        <div class="sig-provider-cell" style="margin-bottom:10px;">
          <?= dsig_provider_mark($request, 'sm') ?>
          <div class="sig-cell-stack">
            <span class="sig-cell-strong"><?= e($request['ProviderName']) ?></span>
            <span class="td-meta"><?= e($request['ProviderOrganization'] ?? '') ?></span>
          </div>
        </div>
        <?php endif; ?>
        <div class="sig-dl">
          <div class="sig-dl-row"><span><?= te('Integration status') ?></span><strong><?= dsig_integration_badge($request['IntegrationStatus'] ?? 'Demo Only') ?></strong></div>
          <?php if (!$isExternal): ?>
          <div class="sig-dl-row">
            <span><?= te('Certificate') ?></span>
            <strong>
              <?= e($request['CertificateAlias'] ?? '—') ?>
              <div class="td-meta sig-mono"><?= e($request['SerialNumber'] ?? '') ?></div>
              <div class="td-meta"><?= dsig_cert_badge($request['CertEffectiveStatus'] ?? 'Inactive') ?></div>
            </strong>
          </div>
          <?php else: ?>
          <div class="sig-dl-row"><span><?= te('Certificate') ?></span><strong><?= te('Demo certificate (internal details restricted)') ?></strong></div>
          <?php endif; ?>
          <?php if (!empty($request['OfficialWebsite'])): ?>
          <div class="sig-dl-row">
            <span><?= te('Official website') ?></span>
            <strong><a href="<?= e($request['OfficialWebsite']) ?>" target="_blank" rel="noopener noreferrer"><?= e($request['OfficialWebsite']) ?></a></strong>
          </div>
          <?php endif; ?>
        </div>
        <p class="sig-config-note"><?= te('No API integration exists, no credentials are stored, and no signing request is sent to the provider.') ?></p>
      </div>
    </div>

    <div class="sig-panel" style="margin-bottom:16px;">
      <div class="sig-panel-head"><?= icon_svg('shield') ?> <?= te('Document integrity') ?></div>
      <div class="sig-panel-body">
        <div class="sig-dl">
          <div class="sig-dl-row">
            <span><?= te('Algorithm') ?></span>
            <strong>SHA-256 · <span class="td-meta"><?= te('hash source: :source', ['source' => $request['HashSource'] === 'file' ? te('document file') : te('finalized content')]) ?></span></strong>
          </div>
          <div class="sig-dl-row">
            <span><?= te('Document hash') ?></span>
            <strong>
              <code class="sig-mono"><?= e($request['DocumentHash']) ?></code>
              <div class="td-meta"><?= te('Captured when the request was created.') ?></div>
            </strong>
          </div>
          <?php if ($record): ?>
          <div class="sig-dl-row">
            <span><?= te('Simulated signature value') ?></span>
            <strong><code class="sig-mono"><?= e(dsig_short_hash($record['SignatureValue'], 40)) ?></code></strong>
          </div>
          <div class="sig-dl-row">
            <span><?= te('Verification') ?></span>
            <strong>
              <?= dsig_verify_badge($verification['status'] ?? $record['VerificationStatus']) ?>
              <?php if (!empty($verification['verifiedAt']) || !empty($record['VerifiedAt'])): ?>
              <div class="td-meta"><?= te('Last checked :time', ['time' => fmt_datetime($verification['verifiedAt'] ?? $record['VerifiedAt'])]) ?></div>
              <?php endif; ?>
            </strong>
          </div>
          <?php endif; ?>
        </div>
      </div>
    </div>

    <?php if (!empty($request['FailureReason'])): ?>
    <div class="sig-demo-strip" style="border-color:#f0c2bd;background:#fdf1f0;color:#8f2c22;">
      <?= icon_svg('alert-circle') ?>
      <span><strong><?= te('Failure reason') ?>:</strong> <?= e($request['FailureReason']) ?></span>
    </div>
    <?php endif; ?>
    <?php if (!empty($request['DecisionNote'])): ?>
    <div class="sig-demo-strip" style="border-color:#dbe4ef;background:#f8fafd;color:#42536b;">
      <?= icon_svg('info') ?>
      <span><strong><?= te('Decision note') ?>:</strong> <?= e($request['DecisionNote']) ?></span>
    </div>
    <?php endif; ?>
  </div>

  <!-- Actions / record / timeline -->
  <div style="display:flex; flex-direction:column; gap:16px;">
    <div class="sig-panel" style="margin-bottom:0;">
      <div class="sig-panel-head"><?= icon_svg('settings') ?> <?= te('Actions') ?></div>
      <div class="sig-action-stack">

        <?php if ($canManage && $status === 'Pending'): ?>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="request_send">
          <input type="hidden" name="request_id" value="<?= (int)$request['RequestID'] ?>">
          <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center;">
            <?= icon_svg('send') ?> <?= te('Send for confirmation') ?>
          </button>
        </form>
        <div class="sig-action-help"><?= te('The signer must explicitly confirm before the demo signature is generated.') ?></div>
        <?php endif; ?>

        <?php if ($isSigner && in_array($status, ['Pending', 'AwaitingConfirmation'], true)): ?>
        <form method="POST" onsubmit="return confirm(<?= e(json_encode(__('Confirm that you reviewed the exact document version (v:version) of :code and want to run the DEMO signature?', ['version' => (int)$request['VersionNumber'], 'code' => $request['ContractCode']]), JSON_UNESCAPED_UNICODE)) ?>);">
          <?= signing_field('request_confirm', BASE_URL . '/pages/signing_request_detail.php?id=' . (int)$request['RequestID'], (int)$request['RequestID']) ?>
          <input type="hidden" name="post_action" value="request_confirm">
          <input type="hidden" name="request_id" value="<?= (int)$request['RequestID'] ?>">
          <label style="display:flex; gap:9px; align-items:flex-start; font-size:13.5px; margin-bottom:10px;">
            <input type="checkbox" name="consent" value="1" required style="margin-top:2px;">
            <span><?= te('I reviewed the exact document version (v:version) and confirm this simulated signing.', ['version' => (int)$request['VersionNumber']]) ?></span>
          </label>
          <input type="text" class="form-input" name="note" maxlength="255"
                 placeholder="<?= te('Optional decision note') ?>" style="margin-bottom:10px;">
          <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center;">
            <?= icon_svg('pen-tool') ?> <?= te('Sign contract (Demo)') ?>
          </button>
        </form>
        <?php endif; ?>

        <?php if ($isSigner && in_array($status, ['Pending', 'AwaitingConfirmation'], true)): ?>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="request_reject">
          <input type="hidden" name="request_id" value="<?= (int)$request['RequestID'] ?>">
          <input type="text" class="form-input" name="note" maxlength="255" required
                 placeholder="<?= te('Reason for rejection (required)') ?>" style="margin-bottom:10px;">
          <button type="submit" class="btn btn-danger" style="width:100%; justify-content:center;">
            <?= icon_svg('x-circle') ?> <?= te('Reject request') ?>
          </button>
        </form>
        <?php endif; ?>

        <?php if (!$isSigner && in_array($status, ['Pending', 'AwaitingConfirmation'], true)): ?>
        <div class="sig-action-help"><?= te('Only the designated signer can sign this request. Please ask :name to sign or reject it.', ['name' => $request['SignerName']]) ?></div>
        <?php endif; ?>

        <?php if ($canManage && in_array($status, ['Pending', 'AwaitingConfirmation'], true)): ?>
        <form method="POST" onsubmit="return confirm(<?= e(json_encode(__('Cancel this signing request? No signature will be generated.'), JSON_UNESCAPED_UNICODE)) ?>);">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="request_cancel">
          <input type="hidden" name="request_id" value="<?= (int)$request['RequestID'] ?>">
          <button type="submit" class="btn btn-ghost" style="width:100%; justify-content:center; color:var(--sig-danger);">
            <?= te('Cancel request') ?>
          </button>
        </form>
        <?php endif; ?>

        <?php if (!in_array($status, ['Pending', 'AwaitingConfirmation'], true) && !$record): ?>
        <div class="sig-action-help"><?= te('No further actions are available for this request status.') ?></div>
        <?php endif; ?>

        <?php if ($status === 'Signed' && $isExternal): ?>
        <div class="sig-action-help"><?= te('This simulated signature has no legal effect and does not replace any legal signing process.') ?></div>
        <?php endif; ?>
      </div>
    </div>

    <div class="sig-panel" style="margin-bottom:0;">
      <div class="sig-panel-head"><?= icon_svg('activity') ?> <?= te('Request timeline') ?></div>
      <div class="sig-timeline">
        <div class="sig-timeline-item is-done">
          <div class="sig-timeline-dot"></div>
          <div>
            <div class="sig-timeline-title"><?= te('Created') ?></div>
            <div class="sig-timeline-meta"><?= fmt_datetime($request['CreatedAt']) ?></div>
          </div>
        </div>
        <div class="sig-timeline-item <?= $step([$sentDone && $status !== 'Pending', $status === 'Pending', false]) ?>">
          <div class="sig-timeline-dot"></div>
          <div>
            <div class="sig-timeline-title"><?= te('Sent to signer') ?></div>
            <div class="sig-timeline-meta"><?= $status === 'Pending' ? te('Not available') : te('Sent to signer') ?></div>
          </div>
        </div>
        <div class="sig-timeline-item <?= $step([$confirmedDone, $status === 'AwaitingConfirmation', $failed]) ?>">
          <div class="sig-timeline-dot"></div>
          <div>
            <div class="sig-timeline-title"><?= te('Awaiting Authentication') ?></div>
            <div class="sig-timeline-meta"><?= !empty($request['ConfirmedAt']) ? fmt_datetime($request['ConfirmedAt']) : te('Pending') ?></div>
          </div>
        </div>
        <div class="sig-timeline-item <?= $step([$signedDone, $status === 'Processing', $failed]) ?>">
          <div class="sig-timeline-dot"></div>
          <div>
            <div class="sig-timeline-title"><?= $invalidRecord ? te('Verification failed') : te('Signed (Demo)') ?></div>
            <div class="sig-timeline-meta"><?= !empty($request['CompletedAt']) ? fmt_datetime($request['CompletedAt']) : te('Pending') ?></div>
          </div>
        </div>
      </div>
    </div>

    <?php if ($record): ?>
    <div class="sig-panel" style="margin-bottom:0;">
      <div class="sig-panel-head"><?= icon_svg('file-check') ?> <?= te('Simulated signing result') ?></div>
      <div class="sig-panel-body">
        <div class="sig-dl">
          <div class="sig-dl-row"><span><?= te('Signed at') ?></span><strong><?= fmt_datetime($record['SignedAt']) ?></strong></div>
          <div class="sig-dl-row"><span><?= te('Artifact hash') ?></span><strong class="sig-mono"><?= e(dsig_short_hash($record['ArtifactHash'], 32)) ?></strong></div>
          <div class="sig-dl-row"><span><?= te('Transaction ID') ?></span><strong>#<?= (int)$record['RecordID'] ?></strong></div>
        </div>
        <div class="sig-btn-row" style="margin-top:12px;">
          <a href="<?= BASE_URL ?>/pages/signature_verify.php?record=<?= (int)$record['RecordID'] ?>" class="btn btn-primary">
            <?= icon_svg('shield') ?> <?= te('Verify integrity') ?>
          </a>
          <a href="<?= BASE_URL ?>/pages/signature_artifact.php?record=<?= (int)$record['RecordID'] ?>&inline=1"
             target="_blank" rel="noopener" class="btn btn-secondary">
            <?= icon_svg('eye') ?> <?= te('Open demo PDF') ?>
          </a>
          <a href="<?= BASE_URL ?>/pages/signature_artifact.php?record=<?= (int)$record['RecordID'] ?>" class="btn btn-ghost">
            <?= icon_svg('download') ?> <?= te('Download') ?>
          </a>
        </div>
        <p class="sig-config-note"><?= te('The demo artifact is watermarked “DEMO – NOT LEGALLY VALID”. It is not a real signature and the contract is not legally signed.') ?></p>
      </div>
    </div>
    <?php endif; ?>

    <?php if (!$isExternal): ?>
    <div class="sig-panel" style="margin-bottom:0;">
      <div class="sig-panel-head"><?= icon_svg('activity') ?> <?= te('Activity log') ?></div>
      <?php if (empty($auditTrail)): ?>
      <div class="sig-panel-body" style="font-size:13.5px; color:var(--sig-muted);"><?= te('No activity recorded yet.') ?></div>
      <?php else: ?>
      <div class="sig-timeline">
        <?php foreach ($auditTrail as $a): ?>
        <div class="sig-timeline-item is-done">
          <div class="sig-timeline-dot"></div>
          <div>
            <div class="sig-timeline-title"><?= e(str_replace('_', ' ', $a['Action'])) ?></div>
            <div class="sig-timeline-meta"><?= e($a['ActorName'] ?? '—') ?> · <?= fmt_datetime($a['CreatedAt']) ?></div>
          </div>
        </div>
        <?php endforeach; ?>
      </div>
      <?php endif; ?>
    </div>
    <?php endif; ?>
  </div>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
