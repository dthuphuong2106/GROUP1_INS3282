<?php
/**
 * Digital Signature — Signing Requests (DEMO).
 * Variables from DigitalSignatureController::requests():
 *   $user, $requestPage, $filters, $eligibleContracts, $signerMap, $certificates
 */
$page_title = __('Signing requests');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'requests';
$isInternal = in_array($user['role'], ['admin', 'staff'], true);
include __DIR__ . '/../../../includes/layout_head.php';

$listBase = BASE_URL . '/pages/signing_requests.php?' . http_build_query(array_filter([
    'q'        => $filters['q'] !== '' ? $filters['q'] : null,
    'status'   => $filters['status'] !== '' ? $filters['status'] : null,
    'contract' => $filters['contract'] ?: null,
]));

$certPayload = [];
foreach ($certificates as $cert) {
    $certPayload[] = [
        'id'      => (int)$cert['CertificateID'],
        'alias'   => $cert['CertificateAlias'],
        'serial'  => $cert['SerialNumber'],
        'provider'=> $cert['ProviderName'],
        'owner'   => (int)($cert['OwnerAccountID'] ?? 0),
        'to'      => $cert['ValidTo'],
    ];
}
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <h1><?= te('Signing requests') ?></h1>
    <p><?= te('Demo signing requests linked to approved contract versions.') ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <span class="sig-soft-chip"><?= te('Demo only') ?></span>
      <span class="sig-soft-chip"><?= te('Not connected') ?></span>
    </div>
  </div>
  <?php if ($isInternal && !empty($eligibleContracts)): ?>
  <div class="sig-hero-side">
    <button type="button" class="btn btn-primary" onclick="openRequestModal()">
      <?= icon_svg('plus') ?> <?= te('New signing request') ?>
    </button>
  </div>
  <?php endif; ?>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<div class="card">
  <form method="GET" action="<?= BASE_URL ?>/pages/signing_requests.php">
    <div class="table-toolbar">
      <div class="search-field">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" name="q" value="<?= e($filters['q']) ?>"
               placeholder="<?= te('Search by request, contract code or title…') ?>" autocomplete="off">
      </div>
      <select name="status" class="filter-select" data-autosubmit>
        <option value=""><?= te('All statuses') ?></option>
        <?php foreach (DigitalSignatureModel::requestStatuses() as $s): ?>
        <option value="<?= $s ?>" <?= $filters['status'] === $s ? 'selected' : '' ?>>
          <?= e(t_label('status.' . $s, __($s))) ?>
        </option>
        <?php endforeach; ?>
      </select>
      <?php if ($isInternal && !empty($eligibleContracts)): ?>
      <select name="contract" class="filter-select" data-autosubmit>
        <option value=""><?= te('All contracts') ?></option>
        <?php foreach ($eligibleContracts as $c): ?>
        <option value="<?= (int)$c['ContractID'] ?>" <?= (int)$filters['contract'] === (int)$c['ContractID'] ? 'selected' : '' ?>>
          <?= e($c['ContractCode']) ?>
        </option>
        <?php endforeach; ?>
      </select>
      <?php endif; ?>
      <?php if ($filters['q'] !== '' || $filters['status'] !== '' || $filters['contract']): ?>
      <a href="<?= BASE_URL ?>/pages/signing_requests.php" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
      <div class="toolbar-spacer"></div>
      <span style="font-size:13.5px; color:var(--sig-muted);">
        <?= te($requestPage['total'] === 1 ? ':count request' : ':count requests', ['count' => $requestPage['total']]) ?>
      </span>
    </div>
  </form>

  <?php if (empty($requestPage['rows'])): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('pen-tool') ?></div>
    <h3><?= te('No signing requests match your filters.') ?></h3>
    <p><?= $isInternal
        ? te('Create a demo request for an approved contract to get started.')
        : te('Requests addressed to you will appear here.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table sig-table sig-requests-table">
      <thead>
        <tr>
          <th><?= te('Request') ?></th>
          <th><?= te('Contract') ?></th>
          <th><?= te('Provider') ?></th>
          <th><?= te('Signer') ?></th>
          <th><?= te('Created / deadline') ?></th>
          <th><?= te('Status') ?></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($requestPage['rows'] as $r):
          $deadline = $r['SigningDeadline'] ?? null;
          $deadlineTs = $deadline ? strtotime($deadline) : null;
          $isOpen = in_array($r['Status'], ['Pending', 'AwaitingConfirmation', 'Processing'], true);
          $isOverdue = $deadlineTs && $isOpen && $deadlineTs < time();
          $isSoon = $deadlineTs && $isOpen && !$isOverdue && $deadlineTs < time() + 3 * 86400;
          $roleKey = ($r['SignerParty'] ?? 'internal') === 'external' ? 'External (Counterparty)' : 'Internal (Vinamilk)';
        ?>
        <tr>
          <td>
            <a href="<?= BASE_URL ?>/pages/signing_request_detail.php?id=<?= (int)$r['RequestID'] ?>" class="td-ref">
              <?= e($r['RequestCode']) ?>
            </a>
            <div class="sig-row-actions">
              <a href="<?= BASE_URL ?>/pages/signing_request_detail.php?id=<?= (int)$r['RequestID'] ?>"><?= te('View') ?></a>
            </div>
          </td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$r['ContractID'] ?>"
               style="font-weight:600; color:var(--sig-ink);">
              <?= e(mb_strimwidth($r['ContractTitle'], 0, 42, '…')) ?>
            </a>
            <div class="td-meta"><?= e($r['ContractCode']) ?><?= !empty($r['VersionNumber']) ? ' · v' . (int)$r['VersionNumber'] : '' ?></div>
          </td>
          <td>
            <?php if (!empty($r['ProviderName'])): ?>
            <div class="sig-provider-cell">
              <?= dsig_provider_mark($r, 'sm') ?>
              <div class="sig-cell-stack">
                <span class="sig-cell-strong"><?= e($r['ProviderName']) ?></span>
                <span class="td-meta"><?= e($r['CertificateAlias'] ?? '') ?></span>
              </div>
            </div>
            <?php else: ?>
            <span class="sig-muted">—</span>
            <?php endif; ?>
          </td>
          <td>
            <div class="sig-cell-strong"><?= e($r['SignerName']) ?></div>
            <div class="td-meta"><?= te($roleKey) ?><?= !empty($r['SignerTitle']) ? ' · ' . e($r['SignerTitle']) : '' ?></div>
          </td>
          <td>
            <div class="td-meta"><?= fmt_date($r['CreatedAt']) ?></div>
            <?php if ($deadlineTs): ?>
            <span class="sig-deadline <?= $isOverdue ? 'is-overdue' : ($isSoon ? 'is-soon' : '') ?>">
              <?= fmt_date($deadline) ?>
              <?php if ($isOverdue): ?><small><?= te('Overdue') ?></small><?php endif; ?>
            </span>
            <?php else: ?>
            <span class="sig-muted">—</span>
            <?php endif; ?>
          </td>
          <td><?= $r['Status'] === 'Signed' && $r['VerificationStatus'] !== DigitalSignatureSimulationService::VERIFY_OK
              ? dsig_verify_badge($r['VerificationStatus'] ?? DigitalSignatureSimulationService::VERIFY_FAILED)
              : dsig_request_badge($r['Status']) ?></td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>

  <?php if ($requestPage['pages'] > 1): ?>
  <div class="pagination">
    <span class="pagination-info">
      <?= te('Showing :from–:to of :total', [
            'from'  => ($requestPage['current'] - 1) * $requestPage['per_page'] + 1,
            'to'    => min($requestPage['current'] * $requestPage['per_page'], $requestPage['total']),
            'total' => $requestPage['total'],
      ]) ?>
    </span>
    <div class="page-btns">
      <?php for ($p = 1; $p <= $requestPage['pages']; $p++): ?>
      <a href="<?= $listBase ?>&page=<?= $p ?>" class="page-btn <?= $p === $requestPage['current'] ? 'active' : '' ?>"><?= $p ?></a>
      <?php endfor; ?>
    </div>
  </div>
  <?php endif; ?>
  <?php endif; ?>
</div>

<?php if ($isInternal): ?>
<!-- Create signing request modal -->
<div class="modal-overlay" id="requestModal" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true" aria-labelledby="requestModalTitle" style="max-width:640px;">
    <div class="modal-header">
      <div class="modal-title" id="requestModalTitle"><?= te('New demo signing request') ?></div>
      <div class="modal-sub"><?= te('Only approved contracts with a current document version can be signed. The approval workflow is never bypassed.') ?></div>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/signing_requests.php" id="requestForm">
      <div class="modal-body">
        <?= csrf_field() ?>
        <input type="hidden" name="post_action" value="request_create">
        <div class="form-grid">
          <div class="form-group span-2">
            <label class="form-label" for="req_contract"><?= te('Contract') ?> *</label>
            <select class="filter-select" id="req_contract" name="contract_id" required onchange="onContractChange()">
              <option value=""><?= te('Select an approved contract') ?></option>
              <?php foreach ($eligibleContracts as $c): ?>
              <option value="<?= (int)$c['ContractID'] ?>"
                      data-version="<?= (int)$c['VersionNumber'] ?>"
                      data-file="<?= e($c['FilePath'] ?? '') ?>">
                <?= e($c['ContractCode']) ?> — <?= e(mb_strimwidth($c['ContractTitle'], 0, 52, '…')) ?> (v<?= (int)$c['VersionNumber'] ?>)
              </option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="form-group span-2">
            <label class="form-label" for="req_signer"><?= te('Signer') ?> *</label>
            <select class="filter-select" id="req_signer" name="signer_account_id" required onchange="onSignerChange()" disabled>
              <option value=""><?= te('Select a contract first') ?></option>
            </select>
            <div class="form-hint"><?= te('Internal Vinamilk signers or contacts of the contract counterparty.') ?></div>
          </div>
          <div class="form-group span-2">
            <label class="form-label" for="req_cert"><?= te('Demo certificate') ?> *</label>
            <select class="filter-select" id="req_cert" name="certificate_id" required disabled>
              <option value=""><?= te('Select a signer first') ?></option>
            </select>
            <div class="form-hint"><?= te('Only active, unexpired demo certificates are listed. Invalid certificates cannot complete signing.') ?></div>
          </div>
        </div>
        <div class="dsig-inline-note">
          <?= icon_svg('info') ?>
          <span><?= te('A SHA-256 fingerprint of the exact contract version is captured when the request is created.') ?></span>
        </div>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeRequestModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary" id="req_submit" disabled><?= te('Create request') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
(function () {
  var signerMap = <?= json_encode($signerMap, JSON_UNESCAPED_UNICODE) ?>;
  var certs = <?= json_encode($certPayload, JSON_UNESCAPED_UNICODE) ?>;

  window.openRequestModal = function () {
    document.getElementById('requestForm').reset();
    document.getElementById('req_signer').disabled = true;
    document.getElementById('req_cert').disabled = true;
    document.getElementById('req_submit').disabled = true;
    document.getElementById('requestModal').style.display = 'flex';
  };
  window.closeRequestModal = function () {
    document.getElementById('requestModal').style.display = 'none';
  };

  window.onContractChange = function () {
    var cid = document.getElementById('req_contract').value;
    var signerSel = document.getElementById('req_signer');
    var certSel = document.getElementById('req_cert');
    signerSel.innerHTML = '';
    certSel.innerHTML = '';
    certSel.disabled = true;
    document.getElementById('req_submit').disabled = true;

    var signers = signerMap[cid] || [];
    if (!cid || !signers.length) {
      signerSel.disabled = true;
      signerSel.innerHTML = '<option value=""><?= e(te('No signers available for this contract')) ?></option>';
      return;
    }
    signerSel.disabled = false;
    signerSel.appendChild(new Option(<?= json_encode(__('Select a signer'), JSON_UNESCAPED_UNICODE) ?>, ''));
    var groups = { internal: <?= json_encode(__('Vinamilk signers'), JSON_UNESCAPED_UNICODE) ?>, external: <?= json_encode(__('Counterparty signers'), JSON_UNESCAPED_UNICODE) ?> };
    var byParty = { internal: [], external: [] };
    signers.forEach(function (s) { (byParty[s.Party] || byParty.internal).push(s); });
    ['internal', 'external'].forEach(function (party) {
      if (!byParty[party].length) return;
      var og = document.createElement('optgroup');
      og.label = groups[party];
      byParty[party].forEach(function (s) {
        var opt = new Option(s.Name + (s.Title ? ' · ' + s.Title : ''), s.AccountID);
        og.appendChild(opt);
      });
      signerSel.appendChild(og);
    });
  };

  window.onSignerChange = function () {
    var sid = document.getElementById('req_signer').value;
    var certSel = document.getElementById('req_cert');
    certSel.innerHTML = '';
    document.getElementById('req_submit').disabled = true;
    if (!sid) {
      certSel.disabled = true;
      certSel.innerHTML = '<option value=""><?= e(te('Select a signer first')) ?></option>';
      return;
    }
    var usable = certs.filter(function (c) { return c.owner === 0 || String(c.owner) === String(sid); });
    if (!usable.length) {
      certSel.disabled = true;
      certSel.innerHTML = '<option value=""><?= e(te('No usable certificate for this signer')) ?></option>';
      return;
    }
    certSel.disabled = false;
    certSel.appendChild(new Option(<?= json_encode(__('Select a certificate'), JSON_UNESCAPED_UNICODE) ?>, ''));
    usable.forEach(function (c) {
      var label = c.alias + ' — ' + c.provider + ' (valid to ' + c.to.slice(0, 10) + ')';
      certSel.appendChild(new Option(label, c.id));
    });
    if (usable.length === 1) {
      certSel.value = String(usable[0].id);
    }
    document.getElementById('req_submit').disabled = false;
  };

  document.getElementById('requestModal').addEventListener('click', function (e) {
    if (e.target === this) window.closeRequestModal();
  });
})();
</script>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
