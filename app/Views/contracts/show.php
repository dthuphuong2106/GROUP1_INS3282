<?php
/**
 * Contract Detail View (MVC)
 * Variables provided by ContractController::show():
 *   $user, $contract, $documents, $history, $reviews, $approvals
 *   $is_owner, $my_pending_review, $pending_approval
 *   $show_submit_for_review, $show_complete_review, $show_approve_link, $show_set_active
 *   $page_title, $active_nav, $breadcrumbs
 */
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= e($contract['ContractCode']) ?></h1>
    <p style="display:flex;align-items:center;gap:8px;margin-top:4px;">
      <?= status_badge($contract['Status']) ?>
      <span style="color:var(--color-text-muted);">·</span>
      <span><?= e($contract['TypeName']) ?></span>
      <span style="color:var(--color-text-muted);">·</span>
      <span><?= te('Updated :date', ['date' => fmt_datetime($contract['UpdatedAt'])]) ?></span>
    </p>
  </div>
  <div class="page-header-actions" style="display:flex;gap:8px;flex-wrap:wrap;">
    <a href="<?= BASE_URL ?>/pages/contracts.php" class="btn btn-secondary">
      <?= icon_svg('arrow-left') ?> <?= te('Back') ?>
    </a>

    <?php if ($show_submit_for_review): ?>
    <form method="POST" style="display:inline;">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="submit_for_review">
      <button type="submit" class="btn btn-primary"
              data-confirm="<?= te('Submit this contract for legal review? Make sure it has Start Date, End Date, and Summary filled in.') ?>">
        <?= icon_svg('check-circle') ?>
        <?= $contract['Status'] === 'RevisionRequested' ? te('Resubmit for Review') : te('Submit for Review') ?>
      </button>
    </form>
    <?php endif; ?>

    <?php if ($show_complete_review): ?>
    <button type="button" class="btn btn-primary"
            onclick="openReviewModal(<?= $my_pending_review ? $my_pending_review['ReviewID'] : 0 ?>, '<?= e(addslashes($contract['ContractCode'])) ?>', '<?= e(addslashes($contract['ContractTitle'])) ?>')">
      <?= icon_svg('edit') ?> <?= te('Complete Legal Review') ?>
    </button>
    <?php endif; ?>

    <?php if ($show_approve_link): ?>
    <a href="#admin-decision" class="btn btn-primary">
      <?= icon_svg('check-circle') ?> <?= te('Review & Approve') ?>
    </a>
    <?php endif; ?>

    <?php if ($show_set_active): ?>
    <form method="POST" style="display:inline;">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="set_active">
      <button type="submit" class="btn btn-primary"
              data-confirm="<?= te('Set this contract to Active status?') ?>">
        <?= te('Set Active') ?>
      </button>
    </form>
    <?php endif; ?>
  </div>
</div>

<?php /* Workflow status hints for internal users */ ?>
<?php if ($user['role'] !== 'external'): ?>
<?php if ($contract['Status'] === 'Draft' && $is_owner): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= __('This contract is a <strong>Draft</strong>. Add Start Date, End Date, and Summary, then click <strong>Submit for Review</strong> to begin the approval workflow.') ?></span>
</div>
<?php elseif ($contract['Status'] === 'RevisionRequested'): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span><?= __('<strong>Revision Requested.</strong> Review the legal team\'s comments below, make corrections to the contract, then click <strong>Resubmit for Review</strong>.') ?></span>
</div>
<?php elseif ($contract['Status'] === 'PendingReview'): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= __('This contract is <strong>under legal review</strong>. The assigned reviewer will approve it or request revisions.') ?></span>
</div>
<?php elseif ($contract['Status'] === 'PendingApproval'): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= __('Legal review completed. This contract is awaiting <strong>Admin final approval</strong>.') ?></span>
</div>
<?php elseif ($contract['Status'] === 'Approved'): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('check-circle') ?>
  <span><strong><?= te('Contract approved.') ?></strong><?= $user['role'] === 'admin' ? ' ' . te('You can set it to Active once it takes effect.') : ' ' . te('Awaiting activation.') ?></span>
</div>
<?php endif; ?>
<?php endif; ?>

<div class="grid-split">

  <!-- Main column -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Contract details -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Contract Details') ?></span></div>
      <div class="card-body">
        <h2 style="font-size:18px;font-weight:700;margin-bottom:20px;"><?= e($contract['ContractTitle']) ?></h2>
        <div class="detail-grid">
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Code') ?></div>
            <div class="detail-value mono"><?= e($contract['ContractCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Status') ?></div>
            <div class="detail-value"><?= status_badge($contract['Status']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Type') ?></div>
            <div class="detail-value"><?= e($contract['TypeName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Department') ?></div>
            <div class="detail-value"><?= e($contract['DepartmentName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Counterparty') ?></div>
            <div class="detail-value"><?= e($contract['CounterpartyName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Counterparty Code') ?></div>
            <div class="detail-value mono"><?= e($contract['CounterpartyCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Legal Representative') ?></div>
            <div class="detail-value"><?= e($contract['LegalRepresentative'] ?? '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Owner') ?></div>
            <div class="detail-value">
              <?= e($contract['OwnerName']) ?>
              <br><span style="font-size:13px;color:var(--color-text-muted);"><?= e($contract['OwnerPosition'] ?? '') ?></span>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Value') ?></div>
            <div class="detail-value"><?= money($contract['ContractValue'], $contract['Currency'] ?? 'VND') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Currency') ?></div>
            <div class="detail-value"><?= e($contract['Currency'] ?? '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Start Date') ?></div>
            <div class="detail-value"><?= $contract['StartDate'] ? fmt_date($contract['StartDate']) : '<span style="color:var(--color-warning,#d97706);">' . te('Not set') . '</span>' ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('End Date') ?></div>
            <div class="detail-value"><?= $contract['EndDate'] ? fmt_date($contract['EndDate']) : '<span style="color:var(--color-warning,#d97706);">' . te('Not set') . '</span>' ?></div>
          </div>
          <?php if ($contract['RenewalReviewDate']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Renewal Review Date') ?></div>
            <div class="detail-value"><?= fmt_date($contract['RenewalReviewDate']) ?></div>
          </div>
          <?php endif; ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Auto Renewal Alert') ?></div>
            <div class="detail-value"><?= $contract['AutoRenewalAlert'] ? te('Enabled') : te('Disabled') ?></div>
          </div>
        </div>

        <?php if ($contract['Summary']): ?>
        <div class="divider"></div>
        <div class="detail-item">
          <div class="detail-label"><?= te('Summary') ?></div>
          <div class="detail-value" style="font-weight:400;line-height:1.7;margin-top:6px;">
            <?= nl2br(e($contract['Summary'])) ?>
          </div>
        </div>
        <?php endif; ?>
      </div>
    </div>

    <!-- Contract Document (structured content) -->
    <?php
      $cd        = $content_summary['row']['data'] ?? [];
      $csections = $cd['sections'] ?? [];
      $cFinal    = ($content_summary['status'] ?? null) === 'Finalized';
      $cDraft    = $content_summary['exists'] && !$cFinal;
      $isExternal = $user['role'] === 'external';
      // External parties may review the current content once the contract has
      // been approved so they can give a prior signing authorization.
      $canSeeFile = !$isExternal || $cFinal
          || in_array($contract['Status'], ['Approved', 'Active', 'Signed'], true);
      $contentBase = BASE_URL . '/pages/contract_content.php?contract=' . (int)$contract['ContractID'];
    ?>
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Contract Document') ?></span>
        <?php if ($content_summary['exists']): ?>
        <span class="badge <?= $cFinal ? 'badge-approved' : 'badge-draft' ?>">
          <?= $cFinal ? te('Finalized') : te('Draft') ?>
        </span>
        <?php endif; ?>
      </div>
      <div class="card-body">
        <?php if (!$content_summary['exists']): ?>
          <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0 0 12px;line-height:1.6;">
            <?php if ($isExternal): ?>
              <?= te('The complete contract document has not been generated yet. You will be notified when it is available for review.') ?>
            <?php else: ?>
              <?= te('Generate the complete contract document from the database using the type-specific template. All contract fields (parties, value, dates, terms) are populated automatically; missing data is flagged.') ?>
            <?php endif; ?>
          </p>
          <?php if ($can_edit_content): ?>
          <form method="POST">
            <?= csrf_field() ?>
            <input type="hidden" name="post_action" value="content_generate">
            <button type="submit" class="btn btn-primary btn-sm">
              <?= icon_svg('edit') ?> <?= te('Generate Contract Content') ?>
            </button>
          </form>
          <?php endif; ?>
        <?php else: ?>

          <?php if (!empty($content_summary['missing'])): ?>
          <div class="alert alert-warning" style="margin:0 0 14px;">
            <?= icon_svg('alert-circle') ?>
            <span>
              <strong><?= te('Missing information:') ?></strong>
              <?= e(implode(', ', $content_summary['missing'])) ?>.
              <?php if ($can_edit_content): ?><?= te('Complete these before finalizing.') ?><?php endif; ?>
            </span>
          </div>
          <?php endif; ?>

          <div style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:6px;">
            <?php if ($canSeeFile): ?>
            <a class="btn btn-secondary btn-sm" href="<?= $contentBase ?>&action=preview" target="_blank" rel="noopener">
              <?= icon_svg('file-text') ?> <?= $cFinal ? te('Preview PDF') : te('Preview Draft') ?>
            </a>
            <a class="btn btn-secondary btn-sm" href="<?= $contentBase ?>&action=download">
              <?= icon_svg('download') ?> <?= $cFinal ? te('Download Contract PDF') : te('Download Draft') ?>
            </a>
            <?php endif; ?>
            <?php if ($can_edit_content): ?>
            <a class="btn btn-primary btn-sm" href="<?= $contentBase ?>&action=edit">
              <?= icon_svg('edit') ?> <?= te('Edit Contract Content') ?>
            </a>
            <?php endif; ?>
            <button type="button" class="btn btn-ghost btn-sm"
                    onclick="var d=document.getElementById('fullContract'); if(d){d.open=true; d.scrollIntoView({behavior:'smooth',block:'start'});}">
              <?= icon_svg('file-text') ?> <?= te('View Complete Contract') ?>
            </button>
          </div>

          <div class="detail-grid" style="margin-top:10px;">
            <div class="detail-item">
              <div class="detail-label"><?= te('Articles') ?></div>
              <div class="detail-value"><?= count($csections) ?></div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Status') ?></div>
              <div class="detail-value"><?= $cFinal ? te('Finalized into contract version') : te('Draft — not yet finalized') ?></div>
            </div>
            <?php if ($cFinal): ?>
            <div class="detail-item">
              <div class="detail-label"><?= te('Bound version') ?></div>
              <div class="detail-value">
                <?= (int)($content_summary['row']['VersionID'] ?? 0) > 0 ? 'v' . (int)$content_summary['row']['VersionID'] : '—' ?>
                <?php if ($content_summary['matched_version']): ?>
                <span class="badge badge-approved" style="margin-left:6px;"><?= te('Current') ?></span>
                <?php endif; ?>
              </div>
            </div>
            <?php endif; ?>
          </div>

          <?php if (!empty($csections)): ?>
          <details id="fullContract" style="margin-top:12px;border:1px solid var(--color-border);border-radius:var(--radius);padding:12px 14px;">
            <summary style="cursor:pointer;font-weight:600;font-size:14.5px;">
              <?= te('View Complete Contract (:count articles)', ['count' => count($csections)]) ?>
            </summary>
            <div style="margin-top:12px;max-height:460px;overflow:auto;padding-right:6px;">
              <?php foreach ($csections as $sec): ?>
              <div style="margin-bottom:16px;">
                <div style="font-weight:700;font-size:13.5px;margin-bottom:4px;">
                  Điều <?= (int)($sec['n'] ?? 0) ?>. <?= e($sec['title'] ?? '') ?>
                </div>
                <div style="font-size:13.5px;line-height:1.65;white-space:pre-wrap;color:var(--color-text-secondary);"><?= e($sec['body'] ?? '') ?></div>
              </div>
              <?php endforeach; ?>
            </div>
          </details>
          <?php endif; ?>

          <?php if ($cDraft && $can_edit_content): ?>
          <div class="divider"></div>
          <form method="POST" enctype="multipart/form-data">
            <?= csrf_field() ?>
            <input type="hidden" name="post_action" value="content_finalize">
            <?php require __DIR__ . '/../staff_files.php'; ?>
            <button type="submit" class="btn btn-primary btn-sm"
                    data-confirm="<?= te('Create the official contract from the current content? It becomes the current version and automatic signing starts as soon as both parties have authorized this exact content.') ?>">
              <?= icon_svg('shield') ?> <?= te('Create Official Contract') ?>
            </button>
            <span class="td-meta" style="margin-left:10px;"><?= te('Finalizes the content as the current Main Contract version and starts automatic signing if both parties have authorized it.') ?></span>
          </form>
          <?php endif; ?>

        <?php endif; ?>
      </div>
    </div>

    <!-- Signing progress -->
    <?php
      // 5-stage workflow: Draft → Under Review → Official Contract Finalized
      // → Automatic Signing in Progress → Signed.
      $sigSteps = [__('Draft'), __('Under Review'), __('Official Contract Finalized'), __('Automatic Signing in Progress'), __('Signed')];
      $sigActive = $signature && in_array($sig_workflow, ['PendingAuthorization', 'PendingExternal', 'PendingAdmin', 'BothConfirmed', 'Signing'], true);
      if ($contract['Status'] === 'Signed' || $sig_workflow === 'Signed') {
          $stepNow = 5;
      } elseif ($sigActive) {
          $stepNow = 4;
      } elseif ($cFinal) {
          $stepNow = 3;
      } elseif (in_array($contract['Status'], ['PendingReview', 'PendingApproval', 'RevisionRequested', 'Approved', 'Active'], true)) {
          $stepNow = 2;
      } else {
          $stepNow = 1;
      }
      $stepHalt = null;
      if ($stepNow === 5 && (empty($signature_verify['content_match'])
          || empty($signature_verify['file_hash_match']) || empty($signature_verify['chain_ok']))) {
          $stepHalt = __('Verification failed');
          $sigSteps[4] = $stepHalt;
      } elseif ($sig_workflow === 'Rejected') { $stepHalt = __('Rejected'); }
      elseif ($sig_workflow === 'ModificationRequested') { $stepHalt = __('Modification Requested'); }
      $stepHue = 'var(--color-accent,#2563eb)';
      $stepNote = null;
      if ($stepNow === 4 && !$stepHalt && $signature) {
          if (($sig_workflow === 'PendingAuthorization') || ($sig_workflow === 'PendingExternal') || ($sig_workflow === 'PendingAdmin')) {
              $stepNote = __('Waiting for valid signing authorization from both parties. '
                  . 'The contract is signed automatically as soon as both authorizations match this version.');
          } elseif ($sig_workflow === 'BothConfirmed' || $sig_workflow === 'Signing') {
              $stepNote = __('Both parties authorized this version. The signed document is being generated.');
          }
          if (!empty($signature['FailureReason']) && $sig_workflow !== 'Signed') {
              $stepNote = __('Signing is blocked: :reason', ['reason' => $signature['FailureReason']]);
          }
      } elseif ($stepNow === 3 && $cFinal && empty($content_summary['matched_version'])) {
          $stepNote = __('The finalized content is no longer bound to the current Main Contract version. '
              . 'Finalize the content again before signing.');
      } elseif ($stepNow === 2 && in_array($contract['Status'], ['Approved', 'Active'], true) && !$cFinal) {
          $stepNote = __('Contract approved. Create the official contract from the content to start automatic signing.');
      }
    ?>
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= te('Signing Progress') ?></span>
        <?php if ($stepHalt): ?>
        <span class="badge badge-rejected"><?= e($stepHalt) ?></span>
        <?php elseif ($stepNow === 5): ?>
        <span class="badge badge-signed"><?= te('Signed') ?></span>
        <?php endif; ?>
      </div>
      <div class="card-body">
        <div style="display:flex;align-items:flex-start;flex-wrap:wrap;gap:4px 0;">
          <?php foreach ($sigSteps as $si => $slabel): $sn = $si + 1;
              $done = $sn < $stepNow;
              $cur  = ($sn === $stepNow) && !$stepHalt;
              $bg   = $done ? 'var(--color-success)' : ($cur ? $stepHue : '#fff');
              $bd   = $done ? 'var(--color-success)' : ($cur ? $stepHue : 'var(--color-border)');
              $fg   = ($done || $cur) ? '#fff' : 'var(--color-text-muted)';
          ?>
          <div style="flex:1;min-width:92px;text-align:center;padding:0 2px;">
            <div style="width:26px;height:26px;border-radius:50%;margin:0 auto 6px;
                        display:flex;align-items:center;justify-content:center;
                        font-size:13.5px;font-weight:700;background:<?= $bg ?>;color:<?= $fg ?>;
                        border:2px solid <?= $bd ?>;">
              <?= $done ? '✓' : $sn ?>
            </div>
            <div style="font-size:12.5px;line-height:1.3;
                        color:<?= ($done || $cur) ? 'var(--color-text,#111)' : 'var(--color-text-muted)' ?>;
                        <?= $cur ? 'font-weight:700;' : '' ?>"><?= e($slabel) ?></div>
          </div>
          <?php endforeach; ?>
        </div>
        <?php if ($stepHalt): ?>
        <p class="td-meta" style="margin:12px 0 0;color:var(--color-danger);">
          <?= te('The signing round was halted: :reason. No signature was applied.', ['reason' => $stepHalt]) ?>
        </p>
        <?php elseif ($stepNote): ?>
        <p class="td-meta" style="margin:12px 0 0;<?= !empty($signature['FailureReason']) ? 'color:var(--color-danger);' : '' ?>">
          <?= e($stepNote) ?>
        </p>
        <?php endif; ?>
      </div>
    </div>

    <!-- Digital Signature -->
    <?php if (!empty($signature) || !empty($signature_authorizations) || $show_initiate_signature
              || $show_authorize_external || $show_authorize_admin
              || in_array($contract['Status'], ['Approved', 'Active', 'Signed'], true)): ?>
      <?php include __DIR__ . '/_signature_card.php'; ?>
    <?php endif; ?>

    <!-- Documents -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= te('Documents') ?></span>
        <div style="display:flex;align-items:center;gap:10px;">
          <span style="font-size:13.5px;color:var(--color-text-muted);"><?= te(count($documents) === 1 ? ':count file' : ':count files', ['count' => count($documents)]) ?></span>
          <?php if ($user['role'] !== 'external' && $contract['Status'] !== 'Signed' && !$sig_locked): ?>
          <a href="<?= BASE_URL ?>/pages/upload_document.php?contract_id=<?= $contract['ContractID'] ?>"
             class="btn btn-primary btn-sm">
            <?= icon_svg('upload') ?> <?= te('Upload') ?>
          </a>
          <?php elseif ($sig_locked || $contract['Status'] === 'Signed'): ?>
          <span class="badge badge-cancelled" title="<?= te('Content is locked') ?>">
            <?= $sig_locked ? te('Locked for signature') : te('Signed — read only') ?>
          </span>
          <?php endif; ?>
        </div>
      </div>
      <?php if (empty($documents)): ?>
      <div class="card-body" style="text-align:center;padding:32px;color:var(--color-text-muted);font-size:14.5px;">
        <p><?= te('No documents attached to this contract.') ?></p>
        <?php if ($user['role'] !== 'external' && $contract['Status'] !== 'Signed' && !$sig_locked): ?>
        <a href="<?= BASE_URL ?>/pages/upload_document.php?contract_id=<?= $contract['ContractID'] ?>"
           class="btn btn-primary btn-sm" style="margin-top:12px;">
          <?= icon_svg('upload') ?> <?= te('Upload First Document') ?>
        </a>
        <?php endif; ?>
      </div>
      <?php else: ?>
      <div class="card-body" style="padding:12px 20px;">
        <?php foreach ($documents as $doc): ?>
        <div style="display:flex;align-items:center;gap:12px;padding:10px 0;border-bottom:1px solid var(--color-border);">
          <div style="width:36px;height:36px;background:var(--color-accent-soft);border-radius:var(--radius);
                      display:flex;align-items:center;justify-content:center;flex-shrink:0;">
            <?= icon_svg('file-text') ?>
          </div>
          <div style="flex:1;min-width:0;">
            <div style="font-size:14.5px;font-weight:600;"><?= e($doc['DocumentName']) ?></div>
            <div class="td-meta">
              <?= e(str_replace(
                ['MainContract','Appendix','CargoInsurance','FoodSafetyCert','BankGuarantee','Other'],
                [__('Main Contract'),__('Appendix'),__('Cargo Insurance'),__('Food Safety Cert'),__('Bank Guarantee'),__('Other')],
                $doc['DocumentType']
              )) ?>
              <?php if ($doc['VersionNumber']): ?> · v<?= $doc['VersionNumber'] ?><?php endif; ?>
              <?php if ($doc['FileSize']): ?> · <?= number_format($doc['FileSize']/1024, 1) ?> KB<?php endif; ?>
              <?php if ($doc['IsVisibleToPartner']): ?>
              · <span style="color:var(--color-success);font-weight:600;"><?= te('Partner visible') ?></span>
              <?php endif; ?>
            </div>
          </div>
          <?php if ($doc['FilePath'] ?? null): ?>
          <?php $doc_ext = strtolower(pathinfo($doc['FilePath'], PATHINFO_EXTENSION)); ?>
          <?php if (in_array($doc_ext, ['pdf', 'png', 'jpg', 'jpeg'], true)): ?>
          <a href="<?= BASE_URL ?>/pages/download_document.php?doc=<?= $doc['DocumentID'] ?>&preview=1"
             class="btn btn-secondary btn-sm" target="_blank" rel="noopener" title="<?= te('Preview') ?>">
            <?= icon_svg('eye') ?> <?= te('Preview') ?>
          </a>
          <?php endif; ?>
          <a href="<?= BASE_URL ?>/pages/download_document.php?doc=<?= $doc['DocumentID'] ?>"
             class="btn btn-ghost btn-sm" title="<?= te('Download') ?>">
            <?= icon_svg('download') ?>
          </a>
          <?php endif; ?>
        </div>
        <?php endforeach; ?>
      </div>
      <?php endif; ?>
    </div>

    <!-- Legal Reviews -->
    <?php if (!empty($reviews)): ?>
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Legal Reviews') ?></span></div>
      <div class="card-body" style="padding:0;">
        <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr><th><?= te('Reviewer') ?></th><th><?= te('Status') ?></th><th><?= te('Comments') ?></th><th><?= te('Reviewed At') ?></th></tr>
          </thead>
          <tbody>
            <?php foreach ($reviews as $r): ?>
            <tr>
              <td><?= e($r['ReviewerName']) ?></td>
              <td><?= status_badge($r['ReviewStatus']) ?></td>
              <td style="font-size:13.5px;"><?= e($r['Comments'] ?? '—') ?></td>
              <td class="td-meta"><?= fmt_datetime($r['ReviewedAt'] ?: $r['SubmittedAt']) ?></td>
            </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
        </div>
      </div>
    </div>
    <?php endif; ?>

    <!-- Approval Records -->
    <?php if (!empty($approvals)): ?>
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Approval Records') ?></span></div>
      <div class="card-body" style="padding:0;">
        <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr><th><?= te('Approver') ?></th><th><?= te('Level') ?></th><th><?= te('Status') ?></th><th><?= te('Signature') ?></th><th><?= te('Comments') ?></th><th><?= te('Date') ?></th></tr>
          </thead>
          <tbody>
            <?php foreach ($approvals as $ap): ?>
            <tr>
              <td><?= e($ap['ApproverName']) ?></td>
              <td class="text-center"><?= $ap['ApprovalLevel'] ?></td>
              <td><?= status_badge($ap['ApprovalStatus']) ?></td>
              <td class="td-meta">
                <?php if ($ap['SignatureStatus']): ?>
                <span style="color:<?= $ap['SignatureStatus']==='Success' ? 'var(--color-success)' : 'var(--color-danger)' ?>;font-weight:600;">
                  <?= e($ap['SignatureStatus']) ?>
                </span>
                <?php else: echo '—'; endif; ?>
              </td>
              <td style="font-size:13.5px;"><?= e($ap['Comments'] ?? '—') ?></td>
              <td class="td-meta"><?= fmt_datetime($ap['ApprovedAt'] ?: $ap['SubmittedAt']) ?></td>
            </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
        </div>
      </div>
    </div>
    <?php endif; ?>

    <?php if ($show_admin_decision): ?>
    <div class="card" id="admin-decision" style="scroll-margin-top:90px;">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('check-circle') ?> <?= te('Admin Decision') ?></span>
        <?= status_badge($contract['Status']) ?>
      </div>
      <div class="card-body">
        <?php if ($admin_already_approved): ?>
        <div class="alert alert-info" style="margin:0;">
          <?= icon_svg('info') ?>
          <span><?= te('Admin/Manager approval is already recorded for this contract. It will be finalized once the legal review is complete.') ?></span>
        </div>
        <?php elseif ($admin_can_decide): ?>
        <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0 0 14px;line-height:1.6;">
          <?= te('Review the contract details, documents, legal review results and approval history above before deciding.') ?>
        </p>
        <div class="detail-grid" style="margin-bottom:18px;">
          <div class="detail-item">
            <div class="detail-label"><?= te('Legal Review') ?></div>
            <div class="detail-value"><?= status_badge($legal_condition['status']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Owner') ?></div>
            <div class="detail-value"><?= e($contract['OwnerName'] ?? '—') ?></div>
          </div>
        </div>
        <?php if (!$legal_condition['completed']): ?>
        <div class="alert alert-warning" style="margin:0 0 16px;">
          <?= icon_svg('alert-circle') ?>
          <span><?= te('Legal review is still pending. Approving now records the Admin decision; the contract is finalized as the Official Contract only after legal review is also completed.') ?></span>
        </div>
        <?php endif; ?>
        <div style="display:flex;gap:10px;flex-wrap:wrap;">
          <button type="button" class="btn btn-primary" onclick="openAdminDecision('Approved')">
            <?= icon_svg('check-circle') ?> <?= te('Approve Contract') ?>
          </button>
          <button type="button" class="btn btn-danger" onclick="openAdminDecision('Rejected')">
            <?= icon_svg('x') ?> <?= te('Reject Contract') ?>
          </button>
          <button type="button" class="btn btn-secondary" onclick="openAdminDecision('RevisionRequired')">
            <?= icon_svg('edit') ?> <?= te('Request Modifications') ?>
          </button>
        </div>
        <?php else: ?>
        <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0;">
          <?= te('A decision has already been recorded for this workflow stage.') ?>
        </p>
        <?php endif; ?>
      </div>
    </div>
    <?php endif; ?>

  </div><!-- /main col -->

  <!-- Sidebar -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Current status -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Current Status') ?></span></div>
      <div class="card-body" style="padding:16px;text-align:center;">
        <?= status_badge($contract['Status']) ?>
        <div style="font-size:13.5px;color:var(--color-text-secondary);margin-top:8px;">
          <?= te('Last updated :date', ['date' => fmt_datetime($contract['UpdatedAt'])]) ?>
        </div>

        <?php if ($show_submit_for_review): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="submit_for_review">
          <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;"
                  data-confirm="<?= te('Submit this contract for legal review?') ?>">
            <?= icon_svg('check-circle') ?>
            <?= $contract['Status'] === 'RevisionRequested' ? te('Resubmit for Review') : te('Submit for Review') ?>
          </button>
        </form>
        <?php endif; ?>

        <?php if ($show_complete_review): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <button type="button" class="btn btn-primary" style="width:100%;justify-content:center;"
                onclick="openReviewModal(<?= $my_pending_review ? $my_pending_review['ReviewID'] : 0 ?>, '<?= e(addslashes($contract['ContractCode'])) ?>', '<?= e(addslashes($contract['ContractTitle'])) ?>')">
          <?= icon_svg('edit') ?> <?= te('Complete Legal Review') ?>
        </button>
        <?php endif; ?>

        <?php if ($show_approve_link): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <a href="#admin-decision" class="btn btn-primary" style="width:100%;justify-content:center;">
          <?= icon_svg('check-circle') ?> <?= te('Review This Contract') ?>
        </a>
        <?php endif; ?>

        <?php if ($show_set_active): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="set_active">
          <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;"
                  data-confirm="<?= te('Set this contract to Active?') ?>">
            <?= te('Set Active') ?>
          </button>
        </form>
        <?php endif; ?>
      </div>
    </div>

    <!-- Status timeline -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Status History') ?></span></div>
      <div class="card-body" style="padding:16px;">
        <?php if (empty($history)): ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);text-align:center;padding:12px 0;"><?= te('No history available.') ?></p>
        <?php else: ?>
        <ul class="timeline">
          <?php foreach ($history as $h): ?>
          <li class="timeline-item">
            <div class="timeline-dot <?= in_array($h['NewStatus'], ['Approved','Active','Signed']) ? 'approved' :
                ($h['NewStatus'] === 'RevisionRequested' ? 'rejected' : 'pending') ?>"></div>
            <div class="timeline-title" style="font-size:13.5px;">
              <strong><?= e($h['NewStatus']) ?></strong>
              <?php if ($h['OldStatus']): ?>
              <span style="color:var(--color-text-muted);"><?= te('from :status', ['status' => $h['OldStatus']]) ?></span>
              <?php endif; ?>
            </div>
            <div class="timeline-meta"><?= e($h['ActorName']) ?> · <?= fmt_datetime($h['ChangedAt']) ?></div>
            <?php if ($h['ChangeReason']): ?>
            <div class="timeline-comment"><?= e($h['ChangeReason']) ?></div>
            <?php endif; ?>
          </li>
          <?php endforeach; ?>
        </ul>
        <?php endif; ?>
      </div>
    </div>

    <!-- AI Analysis panel -->
    <div class="ai-analysis-panel">
      <div class="ai-analysis-header">
        <div class="ai-analysis-title">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="12" r="3"/><path d="M12 2v2m0 16v2M4.22 4.22l1.42 1.42m12.72 12.72 1.42 1.42M2 12h2m16 0h2M4.22 19.78l1.42-1.42M18.36 5.64l1.42-1.42"/>
          </svg>
          <?= te('AI Contract Assistant') ?>
        </div>
        <div class="ai-analysis-actions">
          <button class="ai-analysis-btn" id="aiSummaryBtn" title="<?= te('Generate AI summary of this contract') ?>">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/>
              <line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/>
            </svg>
            <?= te('Summary') ?>
          </button>
          <?php if ($user['role'] !== 'external'): ?>
          <button class="ai-analysis-btn" id="aiReviewBtn" title="<?= te('Run AI contract review') ?>">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
            </svg>
            <?= te('Review') ?>
          </button>
          <?php endif; ?>
          <button class="ai-analysis-btn" id="aiRefreshBtn" title="<?= te('Re-analyze (bypass cache)') ?>" style="display:none;">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
            </svg>
            <?= te('Refresh') ?>
          </button>
        </div>
      </div>
      <div class="ai-analysis-body" id="aiAnalysisBody">
        <p style="font-size:13.5px;color:var(--color-text-muted);text-align:center;padding:16px 8px;">
          <?= __('Click <strong>Summary</strong> for an AI-generated overview,') ?><?php if ($user['role'] !== 'external'): ?>
          <?= __('or <strong>Review</strong> to identify missing information and issues.') ?><?php endif; ?>
        </p>
      </div>
    </div>

  </div><!-- /sidebar -->

</div>

<?php /* Review completion modal (for Legal reviewer / Admin) */ ?>
<?php if ($show_complete_review): ?>
<div id="reviewModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Complete Legal Review') ?></h3>
      <p id="reviewModalSub" class="modal-sub"></p>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/approvals.php" id="reviewModalForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="complete_review">
      <input type="hidden" name="review_id" id="reviewModalId" value="">
      <div class="form-group" style="margin-bottom:16px;">
        <label style="font-weight:600;display:block;margin-bottom:8px;"><?= te('Decision') ?> <span class="req">*</span></label>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="review_status" value="Approved" style="accent-color:var(--color-success);">
            <span style="color:var(--color-success);font-weight:500;"><?= icon_svg('check-circle') ?> <?= te('Approved — forward to Admin for final approval') ?></span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="review_status" value="RevisionRequired" style="accent-color:#d97706;">
            <span style="color:#b45309;font-weight:500;"><?= icon_svg('alert-circle') ?> <?= te('Revision Required') ?></span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="review_status" value="Rejected" style="accent-color:var(--color-danger);">
            <span style="color:var(--color-danger);font-weight:500;"><?= icon_svg('x') ?> <?= te('Rejected') ?></span>
          </label>
        </div>
      </div>
      <div class="form-group" style="margin-bottom:20px;">
        <label for="review_comments"><?= te('Comments') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(required for Revision / Rejection)') ?></span></label>
        <textarea id="review_comments" name="comments" class="form-control" rows="3"
                  placeholder="<?= te('Enter review notes or required changes…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeReviewModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary"><?= te('Submit Review') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
function openReviewModal(reviewId, code, title) {
  document.getElementById('reviewModalId').value = reviewId;
  document.getElementById('reviewModalSub').textContent = code + ' — ' + title;
  document.getElementById('review_comments').value = '';
  document.querySelectorAll('input[name="review_status"]').forEach(r => r.checked = false);
  document.getElementById('reviewModal').style.display = 'flex';
}
function closeReviewModal() { document.getElementById('reviewModal').style.display = 'none'; }
document.getElementById('reviewModal').addEventListener('click', e => {
  if (e.target === document.getElementById('reviewModal')) closeReviewModal();
});
document.getElementById('reviewModalForm').addEventListener('submit', function(e) {
  const sel = this.querySelector('input[name="review_status"]:checked');
  if (!sel) { e.preventDefault(); alert(<?= json_encode(__('Please select a review decision.')) ?>); return; }
  const c = document.getElementById('review_comments').value.trim();
  if (sel.value !== 'Approved' && !c) {
    e.preventDefault();
    document.getElementById('review_comments').classList.add('is-invalid');
    document.getElementById('review_comments').focus();
  }
});
</script>
<?php endif; ?>

<?php /* Admin decision modal: approve / reject / request modifications */ ?>
<?php if ($show_admin_decision && $admin_can_decide): ?>
<div id="adminDecisionModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title" id="adminDecisionTitle"></h3>
      <p class="modal-sub"><?= e($contract['ContractCode']) ?> — <?= e($contract['ContractTitle']) ?></p>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$contract['ContractID'] ?>" id="adminDecisionForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="admin_decision">
      <input type="hidden" name="decision" id="adminDecisionValue" value="">
      <div class="form-group" id="adminDecisionSectionsGroup" style="margin-bottom:16px;display:none;">
        <label for="adminDecisionSections"><?= te('Clauses / sections affected') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(optional)') ?></span></label>
        <textarea id="adminDecisionSections" name="revision_sections" class="form-control" rows="2"
                  placeholder="<?= te('e.g. Article 5 – Payment Terms; Appendix B') ?>"></textarea>
      </div>
      <div class="form-group" style="margin-bottom:20px;">
        <label for="adminDecisionComments" id="adminDecisionCommentLabel"><?= te('Comments') ?></label>
        <textarea id="adminDecisionComments" name="comments" class="form-control" rows="3"
                  placeholder="<?= te('Enter your decision notes…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeAdminDecision()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary" id="adminDecisionSubmit"><?= te('Confirm') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
(function () {
  const decisions = {
    Approved: {
      title: <?= json_encode(__('Approve Contract')) ?>,
      commentLabel: <?= json_encode(__('Approval comment (optional)')) ?>,
      commentPlaceholder: <?= json_encode(__('Add an optional approval note…')) ?>,
      required: false, sections: false,
      cta: <?= json_encode(__('Confirm Approval')) ?>, tone: 'btn-primary'
    },
    Rejected: {
      title: <?= json_encode(__('Reject Contract')) ?>,
      commentLabel: <?= json_encode(__('Rejection reason (required)')) ?>,
      commentPlaceholder: <?= json_encode(__('Explain why this contract is rejected…')) ?>,
      required: true, sections: false,
      cta: <?= json_encode(__('Confirm Rejection')) ?>, tone: 'btn-danger'
    },
    RevisionRequired: {
      title: <?= json_encode(__('Request Modifications')) ?>,
      commentLabel: <?= json_encode(__('Revision feedback (required)')) ?>,
      commentPlaceholder: <?= json_encode(__('Describe the changes that must be made…')) ?>,
      required: true, sections: true,
      cta: <?= json_encode(__('Request Modifications')) ?>, tone: 'btn-secondary'
    }
  };
  const modal    = document.getElementById('adminDecisionModal');
  const form     = document.getElementById('adminDecisionForm');
  const valueEl  = document.getElementById('adminDecisionValue');
  const titleEl  = document.getElementById('adminDecisionTitle');
  const labelEl  = document.getElementById('adminDecisionCommentLabel');
  const comments = document.getElementById('adminDecisionComments');
  const sectionsGroup = document.getElementById('adminDecisionSectionsGroup');
  const sections = document.getElementById('adminDecisionSections');
  const submit   = document.getElementById('adminDecisionSubmit');

  window.openAdminDecision = function (key) {
    const cfg = decisions[key];
    if (!cfg) return;
    valueEl.value = key;
    titleEl.textContent = cfg.title;
    labelEl.textContent = cfg.commentLabel;
    comments.value = '';
    comments.placeholder = cfg.commentPlaceholder;
    comments.classList.remove('is-invalid');
    sections.value = '';
    sectionsGroup.style.display = cfg.sections ? 'block' : 'none';
    submit.textContent = cfg.cta;
    submit.className = 'btn ' + cfg.tone;
    submit.disabled = false;
    modal.style.display = 'flex';
    comments.focus();
  };
  window.closeAdminDecision = function () {
    modal.style.display = 'none';
    submit.disabled = false;
  };

  modal.addEventListener('click', function (e) {
    if (e.target === modal) closeAdminDecision();
  });
  form.addEventListener('submit', function (e) {
    const cfg = decisions[valueEl.value];
    if (!cfg) { e.preventDefault(); return; }
    if (cfg.required && comments.value.trim() === '') {
      e.preventDefault();
      comments.classList.add('is-invalid');
      comments.focus();
      return;
    }
    submit.disabled = true;
  });
})();
</script>
<?php endif; ?>

<?php
// Expose contract ID to AI analysis script via layout_foot.php
$ai_contract_id = $contract['ContractID'] ?? 0;
?>
<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
