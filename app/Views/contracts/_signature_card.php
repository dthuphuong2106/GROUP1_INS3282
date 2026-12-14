<?php
/**
 * Signature workflow card (partial) — authorization-driven automatic signing.
 * Expects: $contract, $user, $signature, $signature_events, $signature_verify,
 *          $signature_authorizations, $auth_by_party, $external_auth_valid,
 *          $admin_auth_valid, $show_authorize_external, $show_authorize_admin,
 *          $show_start_auto, $show_initiate_signature, $show_confirm_external,
 *          $show_confirm_admin, $show_reject_external, $show_reject_admin,
 *          $show_finalize_retry, $show_signed_download
 */

$sig            = $signature;
$wf             = $sig['WorkflowStatus'] ?? null;
$authorizations = $signature_authorizations ?? [];
$authByParty    = $auth_by_party ?? ['admin' => null, 'external' => null];
$stateLabels = [
    'PendingAuthorization' => __('Awaiting signing authorization'),
    'PendingExternal'      => __('Awaiting counterparty confirmation'),
    'PendingAdmin'         => __('Awaiting Vinamilk confirmation'),
    'BothConfirmed'        => __('Both parties authorized — signing automatically'),
    'Signing'              => __('Signing in progress'),
    'Signed'               => __('Signed'),
    'Rejected'             => __('Rejected'),
    'ModificationRequested'=> __('Modification requested'),
    'Cancelled'            => __('Cancelled'),
];
$stateLabel = $sig ? ($stateLabels[$wf] ?? $wf) : __('Not started');

$partyBadge = function (?string $status): string {
    $map = [
        'Pending'              => [__('Pending'), 'badge-pending'],
        'Authorized'           => [__('Authorized'), 'badge-approved'],
        'Confirmed'            => [__('Confirmed'), 'badge-approved'],
        'Rejected'             => [__('Rejected'), 'badge-rejected'],
        'ModificationRequested'=> [__('Modification requested'), 'badge-rejected'],
        'Invalidated'          => [__('Invalidated'), 'badge-cancelled'],
    ];
    $info = $map[$status ?? ''] ?? [(string)($status ?: '—'), 'badge-draft'];
    return '<span class="badge ' . $info[1] . '">' . e($info[0]) . '</span>';
};

$verifyOk = $signature_verify
    && !empty($signature_verify['content_match'])
    && !empty($signature_verify['file_hash_match'])
    && !empty($signature_verify['chain_ok']);

$isSigned     = $wf === 'Signed';
$canAct       = $show_confirm_external || $show_confirm_admin;
$canReject    = $show_reject_external || $show_reject_admin;
$providerOn   = SIGNATURE_PROVIDER_CONFIGURED;

$authRows = [
    'admin' => [
        'label' => __('Vinamilk (Party A)'),
        'auth'  => $authByParty['admin'] ?? null,
        'valid' => !empty($admin_auth_valid),
    ],
    'external' => [
        'label' => __('Counterparty (Party B)'),
        'auth'  => $authByParty['external'] ?? null,
        'valid' => !empty($external_auth_valid),
    ],
];
$showAnyAuthorize = !$isSigned && (!empty($show_authorize_admin) || !empty($show_authorize_external));

// Who must sign next when the current viewer has no signing action yet.
$sigWaitingNote = null;
if ($sig && !$isSigned) {
    if ($wf === 'PendingExternal' && ($user['role'] ?? '') === 'admin') {
        $sigWaitingNote = __('Waiting for the counterparty signer (:name) to confirm this version.', [
            'name' => $sig['ExternalName'] ?: __('the counterparty contact'),
        ]);
    } elseif ($wf === 'PendingAdmin' && ($user['role'] ?? '') === 'external') {
        $sigWaitingNote = __('Waiting for Vinamilk (:name) to confirm this version.', [
            'name' => $sig['AdminName'] ?: __('an authorized Vinamilk administrator'),
        ]);
    }
}
?>

<div class="card" id="signature">
  <div class="card-header">
    <span class="card-title">
      <?= icon_svg('shield') ?> <?= te('Digital Signature') ?>
    </span>
    <div style="display:flex;align-items:center;gap:10px;">
      <span class="badge <?= $isSigned && !$verifyOk ? 'badge-rejected' : ($isSigned ? 'badge-signed' : ($wf === 'Rejected' || $wf === 'ModificationRequested' ? 'badge-rejected' : 'badge-draft')) ?>">
        <?= $isSigned && !$verifyOk ? te('Verification failed') : e($stateLabel) ?>
      </span>
      <?php if ($show_initiate_signature && empty($authorizations)): ?>
      <form method="POST" style="display:inline;">
        <?= signing_field('initiate_signature', BASE_URL . '/pages/contract_detail.php?id=' . (int)$contract['ContractID']) ?>
        <input type="hidden" name="post_action" value="initiate_signature">
        <button type="submit" class="btn btn-primary btn-sm"
                data-confirm="<?= te('Send this finalized contract for signature? The content will be locked and both parties must confirm the same version.') ?>">
          <?= icon_svg('edit') ?> <?= te('Send for Signature') ?>
        </button>
      </form>
      <?php endif; ?>
    </div>
  </div>

  <div class="card-body">
    <?php if (!$sig): ?>
      <p style="font-size:14.5px;color:var(--color-text-muted);margin:0;">
        <?= te('No signing round has started for this contract yet.') ?>
        <?php if ($contract['Status'] === 'Approved' || $contract['Status'] === 'Active'): ?>
          <?= __('Finalize the contract content with <strong>Create Official Contract</strong> to start automatic signing.') ?>
        <?php else: ?>
          <?= te('Signing becomes available after the contract is approved and its official content is finalized.') ?>
        <?php endif; ?>
      </p>
    <?php else: ?>

      <!-- Party + version overview -->
      <div class="detail-grid" style="margin-bottom:6px;">
        <div class="detail-item">
          <div class="detail-label"><?= te('Document version') ?></div>
          <div class="detail-value">v<?= (int)$sig['ContractVersionNumber'] ?> <span class="td-meta">(VersionID <?= (int)$sig['VersionID'] ?>)</span></div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Counterparty (Party B)') ?></div>
          <div class="detail-value"><?= e($sig['ExternalName'] ?: ($sig['CounterpartyName'] ?? '—')) ?></div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Vinamilk (Party A)') ?></div>
          <div class="detail-value"><?= e($sig['AdminName'] ?: '—') ?></div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Initiated') ?></div>
          <div class="detail-value"><?= fmt_datetime($sig['InitiatedAt'] ?? $sig['CreatedAt']) ?></div>
        </div>
      </div>

      <div class="divider"></div>

      <!-- Per-party confirmation states -->
      <div class="detail-grid">
        <div class="detail-item">
          <div class="detail-label"><?= te('Counterparty status') ?></div>
          <div class="detail-value">
            <?= $partyBadge($sig['ExternalStatus']) ?>
            <div class="td-meta" style="margin-top:4px;">
              <?= $sig['ExternalConfirmedAt'] ? te('Authorized :date', ['date' => fmt_datetime($sig['ExternalConfirmedAt'])]) : te('Not yet authorized') ?>
            </div>
          </div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Vinamilk status') ?></div>
          <div class="detail-value">
            <?= $partyBadge($sig['AdminStatus']) ?>
            <div class="td-meta" style="margin-top:4px;">
              <?= $sig['AdminConfirmedAt'] ? te('Authorized :date', ['date' => fmt_datetime($sig['AdminConfirmedAt'])]) : te('Not yet authorized') ?>
            </div>
          </div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Final signing date') ?></div>
          <div class="detail-value"><?= $sig['SignedAt'] ? fmt_datetime($sig['SignedAt']) : '—' ?></div>
        </div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Verification') ?></div>
          <div class="detail-value">
            <?php if ($isSigned): ?>
              <?php if ($verifyOk): ?>
                <span style="color:var(--color-success);font-weight:600;"><?= icon_svg('check-circle') ?> <?= te('Verified') ?></span>
              <?php else: ?>
                <span style="color:var(--color-danger);font-weight:600;"><?= icon_svg('alert-circle') ?> <?= te('Verification failed') ?></span>
              <?php endif; ?>
            <?php else: ?>
              <span class="td-meta"><?= te('Available after signing') ?></span>
            <?php endif; ?>
          </div>
        </div>
      </div>

      <?php if (!$isSigned && !empty($sig['FailureReason'])): ?>
      <div class="alert alert-warning" style="margin:12px 0 0;">
        <?= icon_svg('alert-circle') ?>
        <span><strong><?= te('Signing not completed:') ?></strong> <?= e($sig['FailureReason']) ?></span>
      </div>
      <?php endif; ?>

      <?php if ($isSigned && $signature_verify): ?>
      <div class="divider"></div>
      <div style="display:flex;flex-wrap:wrap;gap:16px;font-size:13.5px;">
        <span>
          <?= !empty($signature_verify['content_match']) ? '✅' : '❌' ?>
          <?= te('Document integrity (version + content hash)') ?>
        </span>
        <span>
          <?= !empty($signature_verify['file_hash_match']) ? '✅' : '❌' ?>
          <?= te('Signed file integrity') ?>
        </span>
        <span>
          <?= !empty($signature_verify['chain_ok']) ? '✅' : '❌' ?>
          <?= te('Audit trail chain') ?>
        </span>
      </div>
      <?php endif; ?>

      <!-- Action buttons -->
      <?php if ($canAct || $canReject || $show_finalize_retry || $showAnyAuthorize || !empty($show_start_auto)): ?>
      <div class="divider"></div>
      <div style="display:flex;gap:10px;flex-wrap:wrap;">
        <?php if (!empty($show_authorize_external)): ?>
        <button type="button" class="btn btn-primary" onclick="openSigAuth()">
          <?= icon_svg('check-circle') ?> <?= te('Authorize Electronic Signing') ?>
        </button>
        <?php endif; ?>

        <?php if (!empty($show_authorize_admin)): ?>
        <button type="button" class="btn btn-primary" onclick="openSigAuth()">
          <?= icon_svg('check-circle') ?> <?= te('Authorize for Vinamilk') ?>
        </button>
        <?php endif; ?>

        <?php if ($show_confirm_external): ?>
        <button type="button" class="btn btn-primary"
                onclick="openSigConfirm('external')">
          <?= icon_svg('check-circle') ?> <?= te('Review & Confirm') ?>
        </button>
        <?php endif; ?>

        <?php if ($show_confirm_admin): ?>
        <button type="button" class="btn btn-primary"
                onclick="openSigConfirm('admin')">
          <?= icon_svg('check-circle') ?> <?= te('Confirm for Vinamilk') ?>
        </button>
        <?php endif; ?>

        <?php if (!empty($show_start_auto)): ?>
        <form method="POST" style="display:inline;">
          <?= signing_field('signature_start_auto', BASE_URL . '/pages/contract_detail.php?id=' . (int)$contract['ContractID']) ?>
          <input type="hidden" name="post_action" value="signature_start_auto">
          <button type="submit" class="btn btn-primary"
                  data-confirm="<?= te('Start automatic signing? The system signs only if both parties have valid authorizations for this exact version.') ?>">
            <?= icon_svg('shield') ?> <?= te('Start Automatic Signing') ?>
          </button>
        </form>
        <?php endif; ?>

        <?php if ($canReject): ?>
        <button type="button" class="btn btn-danger"
                onclick="openSigReject()">
          <?= icon_svg('x') ?> <?= te('Reject / Request Changes') ?>
        </button>
        <?php endif; ?>

        <?php if ($show_finalize_retry): ?>
        <form method="POST" style="display:inline;">
          <?= signing_field('signature_finalize', BASE_URL . '/pages/contract_detail.php?id=' . (int)$contract['ContractID'], (int)$sig['SignatureID']) ?>
          <input type="hidden" name="post_action" value="signature_finalize">
          <input type="hidden" name="signature_id" value="<?= (int)$sig['SignatureID'] ?>">
          <button type="submit" class="btn btn-primary"
                  data-confirm="<?= te('Both parties authorized this version. Retry generating the signed document?') ?>">
            <?= icon_svg('refresh') ?> <?= te('Complete Signing') ?>
          </button>
        </form>
        <?php endif; ?>
      </div>
      <?php endif; ?>

      <?php if ($sigWaitingNote): ?>
      <p class="td-meta" style="margin:12px 0 0;"><?= icon_svg('clock') ?> <?= e($sigWaitingNote) ?></p>
      <?php endif; ?>

      <!-- Signed contract block -->
      <?php if ($isSigned && $verifyOk): ?>
      <div class="divider"></div>
      <div style="border:1px solid var(--color-border);border-radius:var(--radius);padding:16px;background:#fafdfb;">
        <div style="display:flex;align-items:center;gap:10px;margin-bottom:10px;">
          <span class="badge badge-signed"><?= te('Signed') ?></span>
          <strong style="font-size:14.5px;"><?= te('Signed contract — read-only') ?></strong>
        </div>
        <div class="detail-grid" style="gap:12px;">
          <div class="detail-item">
            <div class="detail-label"><?= te('Signature reference') ?></div>
            <div class="detail-value mono"><?= e($sig['SignatureReference'] ?? '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Signed at') ?></div>
            <div class="detail-value"><?= fmt_datetime($sig['SignedAt']) ?></div>
          </div>
        </div>
        <div class="detail-item" style="margin-top:10px;">
          <div class="detail-label"><?= te('Document hash (SHA-256)') ?></div>
          <div class="detail-value mono" style="font-size:13px;word-break:break-all;"><?= e($sig['DocumentHash']) ?></div>
        </div>
        <div class="detail-item" style="margin-top:6px;">
          <div class="detail-label"><?= te('Signed file hash (SHA-256)') ?></div>
          <div class="detail-value mono" style="font-size:13px;word-break:break-all;"><?= e($sig['SignedFileHash'] ?? '—') ?></div>
        </div>
        <div style="display:flex;gap:10px;margin-top:14px;flex-wrap:wrap;">
          <a class="btn btn-secondary btn-sm"
             href="<?= BASE_URL ?>/pages/signature_document.php?sig=<?= (int)$sig['SignatureID'] ?>&inline=1"
             target="_blank" rel="noopener">
            <?= icon_svg('file-text') ?> <?= te('View') ?>
          </a>
          <a class="btn btn-primary btn-sm"
             href="<?= BASE_URL ?>/pages/signature_document.php?sig=<?= (int)$sig['SignatureID'] ?>">
            <?= icon_svg('download') ?> <?= te('Download PDF') ?>
          </a>
        </div>
        <p class="td-meta" style="margin:12px 0 0;">
          <?= te('The original contract document is preserved for audit and was not modified. This signed document is generated from the locked version.') ?>
        </p>
      </div>
      <?php endif; ?>

      <!-- Signing history -->
      <?php if (!empty($signature_events)): ?>
      <div class="divider"></div>
      <div style="font-size:13.5px;font-weight:700;color:var(--color-text-secondary);margin-bottom:10px;text-transform:uppercase;letter-spacing:.04em;">
        <?= te('Signing History') ?>
      </div>
      <ul class="timeline">
        <?php foreach ($signature_events as $ev):
            $isGood = in_array($ev['EventType'], ['SIGNING_COMPLETED','ADMIN_CONFIRMED','EXTERNAL_CONFIRMED','SENT_FOR_SIGNATURE','AUTOMATIC_SIGNING_STARTED','AUTHORIZATION_GIVEN','BOTH_PARTIES_AUTHORIZED'], true);
            $isBad  = in_array($ev['EventType'], ['PARTY_REJECTED','CONTENT_CHANGED','SIGNING_FAILED'], true);
            $dot    = $isGood ? 'approved' : ($isBad ? 'rejected' : 'pending');
            $label  = ucwords(strtolower(str_replace('_', ' ', $ev['EventType'])));
        ?>
        <li class="timeline-item">
          <div class="timeline-dot <?= $dot ?>"></div>
          <div class="timeline-title" style="font-size:13.5px;"><strong><?= e($label) ?></strong></div>
          <div class="timeline-meta">
            <?= e($ev['ActorName'] ?? __('System')) ?><?= !empty($ev['ActorRole']) ? ' · ' . e(ucfirst($ev['ActorRole'])) : '' ?>
            · <?= fmt_datetime($ev['CreatedAt']) ?>
          </div>
          <?php if (!empty($ev['Description'])): ?>
          <div class="timeline-comment"><?= e($ev['Description']) ?></div>
          <?php endif; ?>
        </li>
        <?php endforeach; ?>
      </ul>
      <?php endif; ?>

    <?php endif; ?>

    <!-- Signing authorizations (explicit per-party consent) -->
    <?php if (!empty($authorizations) || $showAnyAuthorize || !empty($show_start_auto)): ?>
    <div class="divider"></div>
    <div style="font-size:13.5px;font-weight:700;color:var(--color-text-secondary);margin-bottom:10px;text-transform:uppercase;letter-spacing:.04em;">
      <?= te('Signing Authorizations') ?>
    </div>
    <div class="detail-grid">
      <?php foreach ($authRows as $party => $row): ?>
      <div class="detail-item">
        <div class="detail-label"><?= e($row['label']) ?></div>
        <div class="detail-value">
          <?php if ($row['auth'] && $row['valid']): ?>
            <span class="badge badge-approved"><?= te('Authorized') ?></span>
            <div class="td-meta" style="margin-top:4px;">
              <?= e($row['auth']['SignerName'] ?? '') ?><?= !empty($row['auth']['SignerTitle']) ? ' · ' . e($row['auth']['SignerTitle']) : '' ?>
              · <?= fmt_datetime($row['auth']['AuthorizedAt'] ?? '') ?>
            </div>
          <?php elseif ($row['auth'] && !$row['valid']): ?>
            <span class="badge badge-cancelled"><?= te('Invalidated') ?></span>
            <div class="td-meta" style="margin-top:4px;">
              <?= te('The content changed after this authorization; it must be given again.') ?>
            </div>
          <?php else: ?>
            <span class="badge badge-pending"><?= te('Not yet authorized') ?></span>
          <?php endif; ?>
        </div>
      </div>
      <?php endforeach; ?>
    </div>
    <p class="td-meta" style="margin:10px 0 0;">
      <?= te('Each authorization is bound to the SHA-256 hash of the contract content the party reviewed. If the content is edited, the authorization is invalidated automatically. Signing runs automatically only when both authorizations match the exact version being signed.') ?>
    </p>
    <?php endif; ?>

    <div class="divider"></div>
    <p class="td-meta" style="margin:0;line-height:1.6;">
      <?php if ($providerOn): ?>
      <?= __('Cryptographically recorded with SHA-256 integrity checking via provider <strong>:provider</strong>. Both parties must explicitly authorize the same locked version before the signature is created automatically.', ['provider' => e(SIGNATURE_PROVIDER)]) ?>
      <?php else: ?>
      <?= __('This workflow records an <strong>internal electronic signature</strong>: explicit per-party authorization, a SHA-256 content hash, and a tamper-evident audit chain. It is <strong>not a legally-qualified PKI/digital signature</strong> — no signature provider or certificate is configured for this deployment.') ?>
      <?php endif; ?>
    </p>
  </div>
</div>

<?php if ($showAnyAuthorize): ?>
<!-- Authorization modal (explicit consent) -->
<div id="sigAuthModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true" style="width:540px;">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Authorize electronic signing') ?></h3>
      <p class="modal-sub">
        <?= e($contract['ContractCode']) ?> — <?= te('signing as') ?>
        <strong><?= !empty($show_authorize_admin) ? te('Vinamilk (Party A)') : te('the counterparty (Party B)') ?></strong>.
        <?= te('Review the contract content first; your authorization is bound to the current content and becomes invalid if the content changes.') ?>
      </p>
    </div>
    <form method="POST" id="sigAuthForm">
      <?= signing_field('signature_authorize', BASE_URL . '/pages/contract_detail.php?id=' . (int)$contract['ContractID']) ?>
      <input type="hidden" name="post_action" value="signature_authorize">
      <label style="display:flex;gap:10px;align-items:flex-start;font-size:14.5px;cursor:pointer;margin-bottom:14px;">
        <input type="checkbox" name="consent" value="1" id="sigAuthConsent" style="margin-top:3px;">
        <span>
          <?= __('I have read the contract content and I <strong>explicitly authorize</strong> Vinamilk to apply my electronic signature to this exact version. The contract will be signed automatically once both parties have authorized.') ?>
        </span>
      </label>
      <div class="form-group" style="margin-bottom:18px;">
        <label for="sigAuthNote" style="font-size:13.5px;"><?= te('Note (optional)') ?></label>
        <textarea id="sigAuthNote" name="note" class="form-control" rows="2" placeholder="<?= te('Optional comment…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeSigAuth()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary"><?= te('Authorize') ?></button>
      </div>
    </form>
  </div>
</div>
<?php endif; ?>

<?php if ($canAct): ?>
<!-- Confirmation modal (explicit consent) -->
<div id="sigConfirmModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Confirm contract') ?></h3>
      <p id="sigConfirmSub" class="modal-sub"></p>
    </div>
    <form method="POST" id="sigConfirmForm">
      <?= signing_field($show_confirm_admin ? 'signature_confirm_admin' : 'signature_confirm_external', BASE_URL . '/pages/contract_detail.php?id=' . (int)$contract['ContractID'], (int)$sig['SignatureID']) ?>
      <input type="hidden" name="post_action" id="sigConfirmAction" value="">
      <input type="hidden" name="signature_id" value="<?= (int)($sig['SignatureID'] ?? 0) ?>">
      <label style="display:flex;gap:10px;align-items:flex-start;font-size:14.5px;cursor:pointer;margin-bottom:14px;">
        <input type="checkbox" name="consent" value="1" id="sigConsent" style="margin-top:3px;">
        <span><?= __('I have read the contract version shown above and I <strong>explicitly consent</strong> to signing it electronically on behalf of my party.') ?></span>
      </label>
      <div class="form-group" style="margin-bottom:18px;">
        <label for="sigConfirmNote" style="font-size:13.5px;"><?= te('Note (optional)') ?></label>
        <textarea id="sigConfirmNote" name="note" class="form-control" rows="2" placeholder="<?= te('Optional comment…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeSigConfirm()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary"><?= te('Confirm & Sign') ?></button>
      </div>
    </form>
  </div>
</div>
<?php endif; ?>

<?php if ($canReject): ?>
<!-- Rejection / modification modal -->
<div id="sigRejectModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Reject / Request Changes') ?></h3>
      <p class="modal-sub">
        <?= te('No signature will be applied. The contract is returned for revision and the other party is notified.') ?>
      </p>
    </div>
    <form method="POST" id="sigRejectForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="signature_reject">
      <input type="hidden" name="signature_id" value="<?= (int)($sig['SignatureID'] ?? 0) ?>">
      <div class="form-group" style="margin-bottom:14px;">
        <label style="font-weight:600;display:block;margin-bottom:8px;"><?= te('Decision') ?></label>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="decision" value="ModificationRequested" checked>
            <span><?= te('Request modification') ?></span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="decision" value="Rejected">
            <span><?= te('Reject') ?></span>
          </label>
        </div>
      </div>
      <div class="form-group" style="margin-bottom:18px;">
        <label for="sigRejectNote" style="font-size:13.5px;"><?= te('Reason') ?> <span style="color:var(--color-text-muted);"><?= te('(required for modification)') ?></span></label>
        <textarea id="sigRejectNote" name="note" class="form-control" rows="3" placeholder="<?= te('Describe the reason or required changes…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeSigReject()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-danger"><?= te('Submit') ?></button>
      </div>
    </form>
  </div>
</div>
<?php endif; ?>

<script>
function openSigAuth() {
  var m = document.getElementById('sigAuthModal');
  if (!m) return;
  document.getElementById('sigAuthConsent').checked = false;
  var n = document.getElementById('sigAuthNote'); if (n) n.value = '';
  m.style.display = 'flex';
}
function closeSigAuth() {
  var m = document.getElementById('sigAuthModal'); if (m) m.style.display = 'none';
}
function openSigConfirm(kind) {
  var modal = document.getElementById('sigConfirmModal');
  if (!modal) return;
  document.getElementById('sigConfirmAction').value =
    kind === 'admin' ? 'signature_confirm_admin' : 'signature_confirm_external';
  document.getElementById('sigConfirmSub').textContent =
    kind === 'admin'
      ? <?= json_encode(__('Confirming for Vinamilk — :code (version v:version).', ['code' => $contract['ContractCode'], 'version' => (int)($sig['ContractVersionNumber'] ?? 0)])) ?>
      : <?= json_encode(__('Confirming as the counterparty — :code (version v:version).', ['code' => $contract['ContractCode'], 'version' => (int)($sig['ContractVersionNumber'] ?? 0)])) ?>;
  document.getElementById('sigConsent').checked = false;
  document.getElementById('sigConfirmNote').value = '';
  modal.style.display = 'flex';
}
function closeSigConfirm() {
  var m = document.getElementById('sigConfirmModal'); if (m) m.style.display = 'none';
}
function openSigReject() {
  var m = document.getElementById('sigRejectModal'); if (m) m.style.display = 'flex';
}
function closeSigReject() {
  var m = document.getElementById('sigRejectModal'); if (m) m.style.display = 'none';
}
(function () {
  var am = document.getElementById('sigAuthModal');
  if (am) {
    am.addEventListener('click', function (e) { if (e.target === am) closeSigAuth(); });
    document.getElementById('sigAuthForm').addEventListener('submit', function (e) {
      if (!document.getElementById('sigAuthConsent').checked) {
        e.preventDefault();
        alert(<?= json_encode(__('You must give explicit authorization before signing can proceed.')) ?>);
      }
    });
  }
  var cm = document.getElementById('sigConfirmModal');
  if (cm) {
    cm.addEventListener('click', function (e) { if (e.target === cm) closeSigConfirm(); });
    document.getElementById('sigConfirmForm').addEventListener('submit', function (e) {
      if (!document.getElementById('sigConsent').checked) {
        e.preventDefault();
        alert(<?= json_encode(__('You must give explicit consent before confirming.')) ?>);
      }
    });
  }
  var rm = document.getElementById('sigRejectModal');
  if (rm) {
    rm.addEventListener('click', function (e) { if (e.target === rm) closeSigReject(); });
    document.getElementById('sigRejectForm').addEventListener('submit', function (e) {
      var sel = this.querySelector('input[name="decision"]:checked');
      var note = document.getElementById('sigRejectNote').value.trim();
      if (sel && sel.value === 'ModificationRequested' && !note) {
        e.preventDefault();
        document.getElementById('sigRejectNote').classList.add('is-invalid');
        document.getElementById('sigRejectNote').focus();
        alert(<?= json_encode(__('Please describe the requested modification.')) ?>);
      }
    });
  }
})();
</script>
