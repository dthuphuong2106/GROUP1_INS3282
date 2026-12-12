<?php
/**
 * Digital Signature — demo certificate management (admin only).
 * Variables: $user, $certPage, $providers, $accounts, $filters
 */
$page_title = __('Demo certificates');
$extra_css  = ['signature-portal.css'];
$active_nav = 'signature';
$active_tab = 'certs';
include __DIR__ . '/../../../includes/layout_head.php';

$listBase = BASE_URL . '/pages/signature_certificates.php?' . http_build_query(array_filter([
    'q'      => $filters['q'] !== '' ? $filters['q'] : null,
    'status' => $filters['status'] !== '' ? $filters['status'] : null,
]));
$singleProvider = $providers[0] ?? null;
$singleProviderName = $singleProvider['ProviderName'] ?? 'VNPT SmartCA';
?>

<section class="sig-hero">
  <div class="sig-hero-main">
    <h1><?= te('Demo certificates') ?></h1>
    <p><?= te('Certificates used to simulate VNPT SmartCA signing. No private keys are stored.') ?></p>
    <div class="sig-hero-legend">
      <span class="sig-env-chip"><span class="sig-env-dot"></span><?= te('DEMO ENVIRONMENT') ?></span>
      <span class="sig-cert-warning"><?= te('DEMO CERTIFICATE – NOT A REAL DIGITAL CERTIFICATE') ?></span>
    </div>
  </div>
  <div class="sig-hero-side">
    <button type="button" class="btn btn-primary" onclick="openCertModal()">
      <?= icon_svg('plus') ?> <?= te('Add certificate') ?>
    </button>
  </div>
</section>

<div class="sig-demo-strip" role="note">
  <?= icon_svg('shield') ?>
  <span><strong><?= te('DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.') ?></strong> <?= te('Fictional demo data — these certificates have no legal validity and were not issued by any certificate authority.') ?></span>
</div>

<?php include __DIR__ . '/_tabs.php'; ?>

<div class="card">
  <form method="GET" action="<?= BASE_URL ?>/pages/signature_certificates.php">
    <div class="table-toolbar">
      <div class="search-field">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" name="q" value="<?= e($filters['q']) ?>"
               placeholder="<?= te('Search by alias, serial or subject…') ?>" autocomplete="off">
      </div>
      <select name="status" class="filter-select" data-autosubmit>
        <option value=""><?= te('All statuses') ?></option>
        <?php foreach (['Active','ExpiringSoon','Expired','Revoked','Inactive','PendingActivation'] as $s): ?>
        <option value="<?= $s ?>" <?= $filters['status'] === $s ? 'selected' : '' ?>>
          <?= e(t_label('cert.' . $s, t_label('status.' . $s, __($s)))) ?>
        </option>
        <?php endforeach; ?>
      </select>
      <?php if ($filters['q'] !== '' || $filters['status'] !== ''): ?>
      <a href="<?= BASE_URL ?>/pages/signature_certificates.php" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
      <div class="toolbar-spacer"></div>
      <span style="font-size:13.5px; color:var(--sig-muted);">
        <?= te($certPage['total'] === 1 ? ':count record' : ':count records', ['count' => $certPage['total']]) ?>
      </span>
    </div>
  </form>

  <?php if (empty($certPage['rows'])): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('key') ?></div>
    <h3><?= te('No certificates match your filters.') ?></h3>
    <p><?= te('Invalid or expired certificates cannot complete signing.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table sig-table sig-cert-table">
      <thead>
        <tr>
          <th><?= te('Certificate') ?></th>
          <th><?= te('Provider / issuer') ?></th>
          <th><?= te('Owner / organization') ?></th>
          <th><?= te('Certificate type') ?></th>
          <th><?= te('Validity period') ?></th>
          <th><?= te('Status') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($certPage['rows'] as $cert):
          $payload = [
              'id'         => (int)$cert['CertificateID'],
              'provider'   => (int)$cert['ProviderID'],
              'alias'      => $cert['CertificateAlias'],
              'serial'     => $cert['SerialNumber'],
              'subject'    => $cert['SubjectDN'],
              'issuer'     => $cert['IssuerDN'],
              'algorithm'  => $cert['KeyAlgorithm'],
              'keysize'    => (int)$cert['KeySize'],
              'owner'      => (int)($cert['OwnerAccountID'] ?? 0),
              'from'       => date('Y-m-d\TH:i', strtotime($cert['ValidFrom'])),
              'to'         => date('Y-m-d\TH:i', strtotime($cert['ValidTo'])),
              'status'     => $cert['Status'],
              'org'        => $cert['OrganizationName'] ?? '',
              'tax'        => $cert['TaxID'] ?? '',
              'type'       => $cert['CertificateType'] ?? '',
              'purpose'    => $cert['SigningPurpose'] ?? '',
          ];
        ?>
        <tr>
          <td>
            <div class="sig-cell-strong"><?= e($cert['CertificateAlias']) ?></div>
            <div class="td-meta">#<?= (int)$cert['CertificateID'] ?> · <span class="sig-mono"><?= e($cert['SerialNumber']) ?></span></div>
          </td>
          <td>
            <div><?= e($cert['ProviderName']) ?></div>
            <div class="td-meta sig-ellipsis" title="<?= e($cert['IssuerDN']) ?>"><?= e($cert['IssuerDN']) ?></div>
          </td>
          <td>
            <div><?= ($cert['OwnerName'] ?? '') !== '' ? e($cert['OwnerName']) : te('Unassigned') ?></div>
            <div class="td-meta"><?= e($cert['OrganizationName'] ?: '—') ?></div>
            <div class="td-meta sig-mono"><?= e($cert['TaxID'] ?: '—') ?></div>
          </td>
          <td>
            <div><?= e($cert['CertificateType'] ?: '—') ?></div>
            <div class="td-meta"><?= e($cert['SigningPurpose'] ?: '—') ?></div>
          </td>
          <td class="td-meta">
            <div><?= fmt_date($cert['ValidFrom']) ?> →</div>
            <div><?= fmt_date($cert['ValidTo']) ?></div>
            <?php if ($cert['EffectiveStatus'] === 'ExpiringSoon'): ?>
            <div style="font-size:13px; color:var(--sig-warning); font-weight:600;">
              <?= te('Expires :date', ['date' => fmt_date($cert['ValidTo'])]) ?>
            </div>
            <?php elseif ($cert['EffectiveStatus'] === 'Expired'): ?>
            <div style="font-size:13px; color:var(--sig-danger); font-weight:600;"><?= te('This certificate has expired.') ?></div>
            <?php endif; ?>
          </td>
          <td><?= dsig_cert_badge($cert['EffectiveStatus']) ?></td>
          <td>
            <?php if ($cert['Status'] !== 'Revoked'): ?>
            <button type="button" class="btn btn-ghost btn-sm"
                    data-cert="<?= e(json_encode($payload, JSON_UNESCAPED_UNICODE)) ?>"
                    onclick="openCertModal(this.dataset.cert)">
              <?= icon_svg('edit') ?> <?= te('Edit') ?>
            </button>
            <form method="POST" style="display:inline;">
              <?= csrf_field() ?>
              <input type="hidden" name="post_action" value="certificate_toggle">
              <input type="hidden" name="certificate_id" value="<?= (int)$cert['CertificateID'] ?>">
              <button type="submit" class="btn btn-ghost btn-sm">
                <?= $cert['Status'] === 'Active' ? te('Deactivate') : te('Activate') ?>
              </button>
            </form>
            <button type="button" class="btn btn-ghost btn-sm"
                    style="color:var(--sig-danger);border-color:var(--sig-danger);"
                    onclick="openRevokeModal(<?= (int)$cert['CertificateID'] ?>, <?= e(json_encode($cert['CertificateAlias'], JSON_UNESCAPED_UNICODE)) ?>)">
              <?= icon_svg('x-circle') ?> <?= te('Revoke') ?>
            </button>
            <?php else: ?>
            <span class="td-meta"><?= te('Revoked') ?><?php if (!empty($cert['RevocationReason'])): ?> · <?= e($cert['RevocationReason']) ?><?php endif; ?></span>
            <?php endif; ?>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>

  <?php if ($certPage['pages'] > 1): ?>
  <div class="pagination">
    <span class="pagination-info">
      <?= te('Showing :from–:to of :total', [
            'from'  => ($certPage['current'] - 1) * $certPage['per_page'] + 1,
            'to'    => min($certPage['current'] * $certPage['per_page'], $certPage['total']),
            'total' => $certPage['total'],
      ]) ?>
    </span>
    <div class="page-btns">
      <?php for ($p = 1; $p <= $certPage['pages']; $p++): ?>
      <a href="<?= $listBase ?>&page=<?= $p ?>" class="page-btn <?= $p === $certPage['current'] ? 'active' : '' ?>"><?= $p ?></a>
      <?php endfor; ?>
    </div>
  </div>
  <?php endif; ?>
  <?php endif; ?>
</div>

<!-- Create / edit certificate modal -->
<div class="modal-overlay" id="certModal" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true" aria-labelledby="certModalTitle" style="max-width:760px;">
    <div class="modal-header">
      <div class="modal-title" id="certModalTitle"><?= te('Add demo certificate') ?></div>
      <div class="modal-sub"><?= te('Certificates used to simulate signing. No private keys are stored.') ?></div>
    </div>
    <form method="POST" id="certForm">
      <div class="modal-body">
        <?= csrf_field() ?>
        <input type="hidden" name="post_action" id="cert_post_action" value="certificate_create">
        <input type="hidden" name="certificate_id" id="certificate_id" value="">
        <div class="form-grid">
          <div class="form-group">
            <label class="form-label"><?= te('Provider') ?></label>
            <input type="text" class="form-input" value="<?= e($singleProviderName) ?>" readonly>
            <input type="hidden" name="provider_id" value="<?= (int)($singleProvider['ProviderID'] ?? 0) ?>">
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_alias"><?= te('Certificate alias') ?> *</label>
            <input type="text" class="form-input" id="cert_alias" name="certificate_alias" maxlength="120" required>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_serial"><?= te('Serial number') ?> *</label>
            <input type="text" class="form-input" id="cert_serial" name="serial_number" maxlength="120" required>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_owner"><?= te('Owner') ?></label>
            <select class="filter-select" id="cert_owner" name="owner_account_id">
              <option value="0"><?= te('Unassigned') ?></option>
              <?php foreach ($accounts as $a): ?>
              <option value="<?= (int)$a['AccountID'] ?>"><?= e($a['Name']) ?> · <?= e($a['RoleName']) ?></option>
              <?php endforeach; ?>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_org"><?= te('Organization') ?></label>
            <input type="text" class="form-input" id="cert_org" name="organization_name" maxlength="160"
                   placeholder="<?= te('Fictional demo organization') ?>">
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_tax"><?= te('Tax identification number') ?></label>
            <input type="text" class="form-input" id="cert_tax" name="tax_id" maxlength="40"
                   placeholder="DEMO-TAX-0000000000">
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_type"><?= te('Certificate type') ?></label>
            <input type="text" class="form-input" id="cert_type" name="certificate_type" maxlength="60"
                   value="Organization (Demo)">
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_purpose"><?= te('Signing purpose') ?></label>
            <input type="text" class="form-input" id="cert_purpose" name="signing_purpose" maxlength="160"
                   value="Contract signing (Demo)">
          </div>
          <div class="form-group span-2">
            <label class="form-label" for="cert_subject"><?= te('Subject DN') ?> *</label>
            <input type="text" class="form-input" id="cert_subject" name="subject_dn" maxlength="255" required
                   placeholder="CN=Demo Signer, O=Vinamilk, C=VN">
          </div>
          <div class="form-group span-2">
            <label class="form-label" for="cert_issuer"><?= te('Issuer DN') ?> *</label>
            <input type="text" class="form-input" id="cert_issuer" name="issuer_dn" maxlength="255" required
                   placeholder="CN=Demo CA, O=Provider, C=VN">
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_algorithm"><?= te('Algorithm') ?></label>
            <select class="filter-select" id="cert_algorithm" name="key_algorithm">
              <option value="RSA">RSA</option>
              <option value="ECDSA">ECDSA</option>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_keysize"><?= te('Key size') ?></label>
            <select class="filter-select" id="cert_keysize" name="key_size">
              <option value="2048">2048</option>
              <option value="3072">3072</option>
              <option value="4096">4096</option>
              <option value="256">256</option>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_from"><?= te('Valid from') ?> *</label>
            <input type="datetime-local" class="form-input" id="cert_from" name="valid_from" required>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_to"><?= te('Valid to') ?> *</label>
            <input type="datetime-local" class="form-input" id="cert_to" name="valid_to" required>
          </div>
          <div class="form-group">
            <label class="form-label" for="cert_status"><?= te('Status') ?></label>
            <select class="filter-select" id="cert_status" name="status">
              <option value="Active"><?= te('Active') ?></option>
              <option value="PendingActivation"><?= te('Pending Activation') ?></option>
              <option value="Inactive"><?= te('Inactive') ?></option>
            </select>
          </div>
        </div>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeCertModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary"><?= te('Save') ?></button>
      </div>
    </form>
  </div>
</div>

<!-- Revoke modal -->
<div class="modal-overlay" id="revokeModal" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <div class="modal-title"><?= te('Revoke certificate') ?></div>
      <div class="modal-sub" id="revokeCertName"><?= te('Revoke this certificate?') ?></div>
    </div>
    <form method="POST">
      <div class="modal-body">
        <?= csrf_field() ?>
        <input type="hidden" name="post_action" value="certificate_revoke">
        <input type="hidden" name="certificate_id" id="revoke_cert_id" value="">
        <div class="form-group">
          <label class="form-label" for="revocation_reason"><?= te('Revocation reason') ?></label>
          <input type="text" class="form-input" id="revocation_reason" name="revocation_reason" maxlength="255">
        </div>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeRevokeModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-danger"><?= te('Revoke') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
function toLocalInput(value) { return value ? value.replace(' ', 'T').slice(0, 16) : ''; }
function openCertModal(data) {
  var form = document.getElementById('certForm');
  form.reset();
  var c = data ? (typeof data === 'string' ? JSON.parse(data) : data) : null;
  document.getElementById('certModalTitle').textContent =
    c ? <?= json_encode(__('Edit demo certificate'), JSON_UNESCAPED_UNICODE) ?>
      : <?= json_encode(__('Add demo certificate'), JSON_UNESCAPED_UNICODE) ?>;
  document.getElementById('cert_post_action').value = c ? 'certificate_update' : 'certificate_create';
  document.getElementById('certificate_id').value = c ? c.id : '';
  document.getElementById('cert_alias').value = c ? c.alias : '';
  document.getElementById('cert_serial').value = c ? c.serial : '';
  document.getElementById('cert_subject').value = c ? c.subject : '';
  document.getElementById('cert_issuer').value = c ? c.issuer : '';
  document.getElementById('cert_algorithm').value = c ? c.algorithm : 'RSA';
  document.getElementById('cert_keysize').value = c ? String(c.keysize) : '2048';
  document.getElementById('cert_owner').value = c ? String(c.owner) : '0';
  document.getElementById('cert_org').value = c ? (c.org || '') : '';
  document.getElementById('cert_tax').value = c ? (c.tax || '') : '';
  document.getElementById('cert_type').value = c ? (c.type || 'Organization (Demo)') : 'Organization (Demo)';
  document.getElementById('cert_purpose').value = c ? (c.purpose || '') : 'Contract signing (Demo)';
  document.getElementById('cert_from').value = c ? toLocalInput(c.from) : '';
  document.getElementById('cert_to').value = c ? toLocalInput(c.to) : '';
  document.getElementById('cert_status').value = c ? c.status : 'Active';
  document.getElementById('certModal').style.display = 'flex';
}
function closeCertModal() { document.getElementById('certModal').style.display = 'none'; }
function openRevokeModal(id, alias) {
  document.getElementById('revoke_cert_id').value = id;
  document.getElementById('revokeCertName').textContent =
    alias + ' — ' + <?= json_encode(__('Revoke this certificate?'), JSON_UNESCAPED_UNICODE) ?>;
  document.getElementById('revokeModal').style.display = 'flex';
}
function closeRevokeModal() { document.getElementById('revokeModal').style.display = 'none'; }
document.getElementById('certModal').addEventListener('click', function (e) { if (e.target === this) closeCertModal(); });
document.getElementById('revokeModal').addEventListener('click', function (e) { if (e.target === this) closeRevokeModal(); });
</script>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
