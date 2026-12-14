<?php
/**
 * Contract Content Editor (MVC view)
 * Variables: $user, $contract, $content (ContractContent row with 'data'),
 *            $page_title, $active_nav, $breadcrumbs
 */
$data     = $content['data'];
$sections = $data['sections'] ?? [];
$missing  = $data['missing']  ?? [];
$pa       = $data['party_a']  ?? [];
$pb       = $data['party_b']  ?? [];
$isFinalized = ($content['Status'] ?? '') === 'Finalized';

include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Edit Contract Content') ?></h1>
    <p style="margin-top:4px;color:var(--color-text-muted);">
      <?= e($contract['ContractCode']) ?> · <?= e($contract['ContractTitle']) ?>
      <span class="badge <?= $isFinalized ? 'badge-approved' : 'badge-draft' ?>" style="margin-left:8px;">
        <?= $isFinalized ? te('Finalized (editing creates a new draft)') : te('Draft') ?>
      </span>
    </p>
  </div>
  <div class="page-header-actions" style="display:flex;gap:8px;flex-wrap:wrap;">
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$contract['ContractID'] ?>" class="btn btn-secondary">
      <?= icon_svg('arrow-left') ?> <?= te('Back to Contract') ?>
    </a>
    <a href="<?= BASE_URL ?>/pages/contract_content.php?contract=<?= (int)$contract['ContractID'] ?>&action=preview"
       target="_blank" rel="noopener" class="btn btn-secondary">
      <?= icon_svg('file-text') ?> <?= te('Preview PDF') ?>
    </a>
  </div>
</div>

<?php if (!empty($missing)): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <?= __('<strong>Missing information detected.</strong> The following data was not found in the database and is shown as an editable placeholder. Review and complete it below before finalizing:') ?>
    <strong><?= e(implode(', ', $missing)) ?></strong>.
  </span>
</div>
<?php endif; ?>

<div class="grid-split-wide">

  <div style="display:flex;flex-direction:column;gap:16px;">
    <form method="POST" action="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$contract['ContractID'] ?>">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="content_save">

      <div class="card">
        <div class="card-header">
          <span class="card-title"><?= te('Contract Articles') ?></span>
          <span class="badge badge-draft"><?= te(':count articles', ['count' => count($sections)]) ?></span>
        </div>
        <div class="card-body">
          <?php foreach ($sections as $i => $sec): ?>
          <div class="form-group" style="margin-bottom:18px;">
            <label style="font-weight:700;font-size:14.5px;display:block;margin-bottom:6px;">
              Điều <?= (int)$sec['n'] ?>. <?= e($sec['title'] ?? '') ?>
            </label>
            <textarea name="sections[<?= (int)$i ?>]" class="form-control" rows="<?= max(3, min(14, substr_count((string)($sec['body'] ?? ''), "\n") + 3)) ?>"
                      style="font-size:13.5px;line-height:1.6;"><?= e($sec['body'] ?? '') ?></textarea>
          </div>
          <?php endforeach; ?>
        </div>
      </div>

      <div style="display:flex;justify-content:flex-end;gap:10px;">
        <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$contract['ContractID'] ?>" class="btn btn-ghost"><?= te('Cancel') ?></a>
        <button type="submit" class="btn btn-primary"><?= icon_svg('check-circle') ?> <?= te('Save Draft') ?></button>
      </div>
    </form>

    <?php if ($isFinalized): ?>
    <div class="alert alert-info">
      <?= icon_svg('info') ?>
      <span><?= __('This content has already been finalized into a contract version. Saving edits creates a <strong>new draft</strong>; click <strong>Finalize New Version</strong> to make it the version to be signed.') ?></span>
    </div>
    <?php endif; ?>

    <form method="POST" enctype="multipart/form-data" action="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$contract['ContractID'] ?>">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="content_finalize">
      <div class="card">
        <div class="card-header"><span class="card-title"><?= te('Finalize Version') ?></span></div>
        <div class="card-body">
          <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0 0 12px;">
            <?= __('Finalizing renders the content above into the official contract PDF and stores it as the current <strong>Main Contract</strong> version. Only a finalized version can be sent for signature.') ?>
          </p>
          <?php require __DIR__ . '/../staff_files.php'; ?>
          <button type="submit" class="btn btn-primary"
                  data-confirm="<?= te('Finalize the current content as a new contract version? This becomes the document sent for signature.') ?>">
            <?= icon_svg('shield') ?> <?= te('Finalize New Version') ?>
          </button>
        </div>
      </div>
    </form>
  </div>

  <!-- Reference sidebar -->
  <div style="display:flex;flex-direction:column;gap:16px;">
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Party Information') ?></span></div>
      <div class="card-body" style="font-size:13.5px;line-height:1.7;">
        <div style="font-weight:700;margin-bottom:6px;">Bên A — Vinamilk</div>
        <div>Địa chỉ: <?= e($pa['address'] ?? '—') ?></div>
        <div>Mã số thuế: <?= e($pa['tax'] ?? '—') ?></div>
        <div>Email: <?= e($pa['email'] ?? '—') ?></div>
        <div style="margin-top:6px;">Người phụ trách: <?= e($pa['owner_name'] ?? '—') ?></div>
        <div class="divider"></div>
        <div style="font-weight:700;margin-bottom:6px;">Bên B — <?= e($pb['company'] ?? '') ?></div>
        <div>Địa chỉ: <?= e($pb['address'] ?? '—') ?></div>
        <div>Mã số thuế: <?= e($pb['tax'] ?? '—') ?></div>
        <div>Email: <?= e($pb['email'] ?? '—') ?></div>
        <div>Người đại diện: <?= e($pb['rep_name'] ?? '—') ?></div>
      </div>
    </div>
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('How it works') ?></span></div>
      <div class="card-body" style="font-size:13.5px;color:var(--color-text-secondary);line-height:1.7;">
        <p style="margin:0 0 8px;"><?= te('1. Review and edit the articles.') ?></p>
        <p style="margin:0 0 8px;"><?= te('2. Finalize to create the contract PDF version.') ?></p>
        <p style="margin:0 0 8px;"><?= te('3. The contract is sent for signature after approval.') ?></p>
        <p style="margin:0;"><?= te('4. Both parties confirm the same version → signatures appear on the PDF automatically.') ?></p>
      </div>
    </div>
  </div>

</div>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
