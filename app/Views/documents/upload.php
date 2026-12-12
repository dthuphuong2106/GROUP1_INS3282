<?php
/**
 * Upload Document View
 *
 * Variables available:
 * - $user
 * - $errors        (array)
 * - $old           (form data)
 * - $available_contracts (array)
 * - $doc_types     (array)
 * - $upload_results (array|null) — per-file result rows for multi-file submissions
 */

$page_title = __('Upload Document');
$active_nav = 'documents';
$breadcrumbs = [
    ['label' => __('Documents'), 'url' => BASE_URL . '/pages/documents.php'],
    ['label' => __('Upload Document')],
];
$upload_results = $upload_results ?? [];
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Upload Document') ?></h1>
    <p><?= te('Attach a file to a contract. Accepted formats: PDF, Word, Excel, PNG, JPG (max :size MB).', ['size' => UPLOAD_MAX_MB]) ?></p>
  </div>
  <div class="page-header-actions">
    <a href="<?= BASE_URL ?>/pages/documents.php" class="btn btn-secondary">
      <?= icon_svg('arrow-left') ?> <?= te('Cancel') ?>
    </a>
  </div>
</div>

<?php if (!empty($errors)): ?>
<div class="alert alert-danger">
  <?= icon_svg('alert-circle') ?>
  <span>
    <?php if (isset($errors[0])): ?>
      <?= e($errors[0]) ?>
    <?php else: ?>
      <?= te('Please correct the errors highlighted below.') ?>
    <?php endif; ?>
  </span>
</div>
<?php endif; ?>

<div class="card">
  <form id="uploadForm"
        method="POST"
        action="<?= BASE_URL ?>/pages/upload_document.php"
        enctype="multipart/form-data"
        novalidate>
    <?= csrf_field() ?>
    <!-- Hidden max-size hint for PHP (no real enforcement, just a hint) -->
    <input type="hidden" name="MAX_FILE_SIZE" value="<?= UPLOAD_MAX_MB * 1024 * 1024 ?>">

    <div class="card-body" style="padding:28px;">

      <!-- Section: Contract & Type -->
      <div class="form-section">
        <div class="form-section-title">
          <?= icon_svg('file-text') ?>
          <?= te('Document Details') ?>
        </div>
        <div class="form-grid">

          <div class="form-group span-2">
            <label for="ContractID"><?= te('Contract') ?> <span class="req">*</span></label>
            <select id="ContractID" name="ContractID"
                    class="form-control <?= isset($errors['ContractID']) ? 'is-invalid' : '' ?>">
              <option value=""><?= te('Select contract…') ?></option>
              <?php foreach ($available_contracts as $c): ?>
              <option value="<?= $c['ContractID'] ?>"
                      <?= (int)($old['ContractID'] ?? 0) === (int)$c['ContractID'] ? 'selected' : '' ?>>
                [<?= e($c['ContractCode']) ?>] <?= e(mb_strimwidth($c['ContractTitle'], 0, 60, '…')) ?>
                — <?= e(t_label('status.' . $c['Status'], $c['Status'])) ?>
              </option>
              <?php endforeach; ?>
            </select>
            <?php if (isset($errors['ContractID'])): ?>
              <span class="form-error visible"><?= e($errors['ContractID']) ?></span>
            <?php endif; ?>
          </div>

          <div class="form-group">
            <label for="DocumentType"><?= te('Document Type') ?> <span class="req">*</span></label>
            <select id="DocumentType" name="DocumentType"
                    class="form-control <?= isset($errors['DocumentType']) ? 'is-invalid' : '' ?>">
              <?php foreach ($doc_types as $val => $label): ?>
              <option value="<?= $val ?>"
                      <?= ($old['DocumentType'] ?? '') === $val ? 'selected' : '' ?>>
                <?= e($label) ?>
              </option>
              <?php endforeach; ?>
            </select>
            <?php if (isset($errors['DocumentType'])): ?>
              <span class="form-error visible"><?= e($errors['DocumentType']) ?></span>
            <?php endif; ?>
          </div>

          <div class="form-group">
            <label for="DocumentName"><?= te('Document Name') ?> <span class="req">*</span></label>
            <input type="text" id="DocumentName" name="DocumentName"
                   class="form-control <?= isset($errors['DocumentName']) ? 'is-invalid' : '' ?>"
                   value="<?= e($old['DocumentName'] ?? '') ?>"
                   placeholder="<?= te('e.g., Raw Material Supply Agreement v1.0') ?>"
                   maxlength="200">
            <span class="form-hint" id="docNameHint">
              <?= te('A descriptive name for this document (not the filename). When uploading multiple files, each file uses its own filename as the name.') ?>
            </span>
            <?php if (isset($errors['DocumentName'])): ?>
              <span class="form-error visible"><?= e($errors['DocumentName']) ?></span>
            <?php endif; ?>
          </div>

        </div>
      </div>

      <!-- Section: File Upload -->
      <div class="form-section">
        <div class="form-section-title">
          <?= icon_svg('upload') ?>
          <?= te('File') ?><?php if (!empty($upload_results)): ?> — <?= te('Results') ?><?php endif; ?>
        </div>

        <?php if (!empty($upload_results)): ?>
        <!-- Per-file results after a multi-file submission -->
        <div style="padding:0 0 16px;">
          <?php foreach ($upload_results as $r): ?>
          <div class="alert alert-<?= $r['ok'] ? 'success' : 'danger' ?>"
               style="margin-bottom:8px;align-items:flex-start;">
            <?= icon_svg($r['ok'] ? 'check-circle' : 'alert-circle') ?>
            <span>
              <strong><?= e($r['name']) ?></strong>
              <?php if ($r['ok']): ?>
                — <?= te('uploaded successfully.') ?>
              <?php else: ?>
                — <?= e($r['error']) ?>
              <?php endif; ?>
            </span>
          </div>
          <?php endforeach; ?>
        </div>
        <?php endif; ?>

        <div class="form-grid cols-1">

          <div class="form-group">
            <label for="document_files">
              <?= te('Upload File(s)') ?> <span class="req">*</span>
              <span style="font-weight:400;color:var(--color-text-muted);font-size:13px;">
                — <?= te('hold Ctrl / ⌘ to select multiple') ?>
              </span>
            </label>
            <input type="file" id="document_files" name="document_files[]"
                   class="form-control <?= isset($errors['document_files']) ? 'is-invalid' : '' ?>"
                   accept=".pdf,.doc,.docx,.xls,.xlsx,.png,.jpg,.jpeg"
                   multiple
                   style="padding:6px 11px; cursor:pointer;">
            <span class="form-hint">
              <?= te('Max :size MB per file · up to 10 files at once. Accepted: PDF, DOC, DOCX, XLS, XLSX, PNG, JPG.', ['size' => UPLOAD_MAX_MB]) ?>
            </span>
            <?php if (isset($errors['document_files'])): ?>
              <span class="form-error visible"><?= e($errors['document_files']) ?></span>
            <?php endif; ?>
            <!-- File count indicator (populated by JS) -->
            <div id="fileCountInfo" style="display:none;margin-top:6px;font-size:13.5px;
                 color:var(--color-brand-blue);font-weight:600;"></div>
          </div>

          <div class="form-group">
            <label for="ChangeSummary"><?= te('Version Notes') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(optional)') ?></span></label>
            <textarea id="ChangeSummary" name="ChangeSummary"
                      class="form-control"
                      rows="2"
                      placeholder="<?= te('e.g., Initial version, Revised clause 4.2…') ?>"><?= e($old['ChangeSummary'] ?? '') ?></textarea>
          </div>

          <div class="form-group">
            <label style="display:flex;align-items:center;gap:10px;cursor:pointer;font-weight:500;">
              <input type="checkbox" name="IsVisibleToPartner" value="1"
                     <?= ($old['IsVisibleToPartner'] ?? 0) ? 'checked' : '' ?>
                     style="width:16px;height:16px;accent-color:var(--color-brand-blue);">
              <?= te('Make this document visible to the partner company') ?>
            </label>
            <span class="form-hint"><?= te("If checked, the partner's portal users can see and download this file.") ?></span>
          </div>

        </div>
      </div>

    </div><!-- /card-body -->

    <div class="card-footer" style="display:flex;align-items:center;justify-content:space-between;">
      <span style="font-size:13.5px;color:var(--color-text-muted);">
        <span style="color:var(--color-danger);">*</span> <?= te('Required fields') ?>
      </span>
      <div style="display:flex;gap:10px;">
        <a href="<?= BASE_URL ?>/pages/documents.php" class="btn btn-ghost"><?= te('Cancel') ?></a>
        <button type="submit" class="btn btn-primary" id="uploadBtn">
          <?= icon_svg('upload') ?> <?= te('Upload Document') ?><span id="uploadBtnCount"></span>
        </button>
      </div>
    </div>

  </form>
</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
