<?php
/**
 * Contract Request Detail (MVC)
 * Variables from RequestController::showDetail():
 *   $user, $request, $conditions, $converted
 *   $reviews, $approvals, $history
 *   $pending_review, $pending_approval, $can_review, $can_approve, $is_admin
 *   $page_title, $active_nav, $breadcrumbs
 */
$legal   = $conditions['legal'];
$admin   = $conditions['admin'];
$both    = $conditions['both_satisfied'];
$contractId = (int)$request['ContractID'];

$legal_badge_status = $legal['completed'] ? 'Completed'
    : ($legal['status'] === 'Rejected' ? 'Rejected'
    : ($legal['status'] === 'RevisionRequired' ? 'RevisionRequired' : 'Pending'));
$admin_badge_status = $admin['approved'] ? 'Approved'
    : ($admin['status'] === 'Rejected' ? 'Rejected' : 'Pending');

include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Contract Request #:id', ['id' => $request['RequestID']]) ?></h1>
    <p style="display:flex;align-items:center;gap:8px;margin-top:4px;flex-wrap:wrap;">
      <?= status_badge($request['Status']) ?>
      <span style="color:var(--color-text-muted);">·</span>
      <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>" style="font-weight:600;"><?= e($request['ContractCode']) ?></a>
      <span style="color:var(--color-text-muted);">·</span>
      <span><?= te('Requested :date', ['date' => fmt_datetime($request['RequestedAt'])]) ?></span>
    </p>
  </div>
  <div class="page-header-actions" style="display:flex;gap:8px;flex-wrap:wrap;">
    <a href="<?= BASE_URL ?>/pages/requests.php?tab=workflow" class="btn btn-secondary">
      <?= icon_svg('arrow-left') ?> <?= te('Back') ?>
    </a>

    <?php if ($can_review): ?>
    <button type="button" class="btn btn-primary"
            onclick="openReviewModal(<?= (int)$pending_review['ReviewID'] ?>, '<?= e(addslashes($request['ContractCode'])) ?>', '<?= e(addslashes($request['ContractTitle'])) ?>')">
      <?= icon_svg('edit') ?> <?= te('Complete Legal Review') ?>
    </button>
    <?php endif; ?>

    <?php if ($can_approve): ?>
    <button type="button" class="btn btn-primary" onclick="openApprovalModal()">
      <?= icon_svg('check-circle') ?> <?= te('Approve / Reject Request') ?>
    </button>
    <?php endif; ?>
  </div>
</div>

<?php if ($converted): ?>
<div class="alert alert-success" style="margin-bottom:16px;">
  <?= icon_svg('check-circle') ?>
  <span>
    <strong><?= te('Both conditions are satisfied.') ?></strong>
    <?= te('This request has been converted into the Official Contract') ?>
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>" style="font-weight:700;"><?= e($request['ContractCode']) ?></a>.
  </span>
</div>
<?php elseif ($isInternalApproval && $both): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= te('Both conditions are satisfied — the Official Contract is being finalized.') ?></span>
</div>
<?php elseif ($isInternalApproval): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= te('This request becomes the Official Contract automatically once both the Legal Review and the Admin/Manager Approval are satisfied, in any order.') ?></span>
</div>
<?php else: ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span>
    <?= te('This workflow request is linked to contract') ?>
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>" style="font-weight:600;"><?= e($request['ContractCode']) ?></a>.
    <?= te('Read the contract details and attached documents below before recording a decision.') ?>
  </span>
</div>
<?php endif; ?>

<div class="grid-split">

  <!-- Main column -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Dual conditions -->
    <?php if ($isInternalApproval): ?>
    <div class="grid-2" style="gap:16px;">
      <div class="card">
        <div class="card-header">
          <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Legal Review Status') ?></span>
          <?= status_badge($legal_badge_status) ?>
        </div>
        <div class="card-body" style="padding:16px;">
          <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0 0 12px;">
            <?php if ($legal['completed']): ?>
              <?= te('Legal review is complete.') ?>
            <?php elseif ($legal['status'] === 'Rejected' || $legal['status'] === 'RevisionRequired'): ?>
              <?= te('Legal review returned the request for revision.') ?>
            <?php else: ?>
              <?= te('The assigned Legal reviewer has not completed this step yet.') ?>
            <?php endif; ?>
          </p>
          <?php if (!empty($legal['row'])): ?>
          <div class="td-meta" style="margin-bottom:4px;">
            <?= te('Reviewer') ?>: <strong><?= e($legal['row']['ReviewerName']) ?></strong>
          </div>
          <div class="td-meta" style="margin-bottom:4px;">
            <?= te('Reviewed At') ?>: <?= fmt_datetime($legal['row']['ReviewedAt'] ?: $legal['row']['SubmittedAt']) ?>
          </div>
          <?php if (trim((string)$legal['row']['Comments']) !== ''): ?>
          <div style="font-size:13.5px;margin-top:8px;padding:8px 10px;background:var(--color-bg-subtle,#f8f9fa);border-radius:6px;">
            <?= e($legal['row']['Comments']) ?>
          </div>
          <?php endif; ?>
          <?php endif; ?>
          <?php if ($can_review): ?>
          <button type="button" class="btn btn-primary btn-sm" style="margin-top:12px;"
                  onclick="openReviewModal(<?= (int)$pending_review['ReviewID'] ?>, '<?= e(addslashes($request['ContractCode'])) ?>', '<?= e(addslashes($request['ContractTitle'])) ?>')">
            <?= icon_svg('edit') ?> <?= te('Complete Legal Review') ?>
          </button>
          <?php endif; ?>
        </div>
      </div>

      <div class="card">
        <div class="card-header">
          <span class="card-title"><?= icon_svg('check-circle') ?> <?= te('Admin/Manager Approval Status') ?></span>
          <?= status_badge($admin_badge_status) ?>
        </div>
        <div class="card-body" style="padding:16px;">
          <p style="font-size:14.5px;color:var(--color-text-secondary);margin:0 0 12px;">
            <?php if ($admin['approved']): ?>
              <?= te('Approved by management.') ?>
            <?php elseif ($admin['status'] === 'Rejected'): ?>
              <?= te('Management rejected this request.') ?>
            <?php else: ?>
              <?= te('Awaiting a decision from a Manager/Admin.') ?>
            <?php endif; ?>
          </p>
          <?php if (!empty($admin['row'])): ?>
          <div class="td-meta" style="margin-bottom:4px;">
            <?= te('Approver') ?>: <strong><?= e($admin['row']['ApproverName']) ?></strong>
          </div>
          <div class="td-meta" style="margin-bottom:4px;">
            <?= te('Decided At') ?>: <?= fmt_datetime($admin['row']['ApprovedAt'] ?: $admin['row']['SubmittedAt']) ?>
          </div>
          <?php if (trim((string)$admin['row']['Comments']) !== ''): ?>
          <div style="font-size:13.5px;margin-top:8px;padding:8px 10px;background:var(--color-bg-subtle,#f8f9fa);border-radius:6px;">
            <?= e($admin['row']['Comments']) ?>
          </div>
          <?php endif; ?>
          <?php endif; ?>
          <?php if ($can_approve): ?>
          <button type="button" class="btn btn-primary btn-sm" style="margin-top:12px;" onclick="openApprovalModal()">
            <?= icon_svg('check-circle') ?> <?= te('Approve / Reject Request') ?>
          </button>
          <?php endif; ?>
        </div>
      </div>
    </div>
    <?php endif; ?>

    <!-- Request information -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Request Details') ?></span></div>
      <div class="card-body">
        <div class="detail-grid">
          <div class="detail-item">
            <div class="detail-label"><?= te('Request ID') ?></div>
            <div class="detail-value mono">#<?= (int)$request['RequestID'] ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Request Status') ?></div>
            <div class="detail-value"><?= status_badge($request['Status']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Request Type') ?></div>
            <div class="detail-value"><?= e(t_label('request_type.' . $request['RequestType'], $request['RequestType'])) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Assigned Side') ?></div>
            <div class="detail-value"><?= e(t_label('side.' . $request['AssignedSide'], $request['AssignedSide'])) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Requested By') ?></div>
            <div class="detail-value"><?= e($request['RequesterName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Requested At') ?></div>
            <div class="detail-value"><?= fmt_datetime($request['RequestedAt']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract') ?></div>
            <div class="detail-value">
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>"><?= e($request['ContractCode']) ?></a>
            </div>
          </div>
        </div>
        <?php if (trim((string)$request['Description']) !== ''): ?>
        <div style="margin-top:16px;">
          <div class="detail-label"><?= te('Description') ?></div>
          <p style="font-size:14.5px;margin-top:4px;"><?= e($request['Description']) ?></p>
        </div>
        <?php endif; ?>
        <?php if (trim((string)$request['ResponseNote']) !== ''): ?>
        <div style="margin-top:12px;">
          <div class="detail-label"><?= te('Response Note') ?></div>
          <p style="font-size:14.5px;margin-top:4px;"><?= e($request['ResponseNote']) ?></p>
        </div>
        <?php endif; ?>
      </div>
    </div>

    <!-- Contract summary -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Official Contract') ?></span>
        <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>" class="btn btn-ghost btn-sm">
          <?= icon_svg('eye') ?> <?= te('Open Contract') ?>
        </a>
      </div>
      <div class="card-body">
        <h2 style="font-size:18px;font-weight:700;margin-bottom:16px;"><?= e($request['ContractTitle']) ?></h2>
        <div class="detail-grid">
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Code') ?></div>
            <div class="detail-value mono"><?= e($request['ContractCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Type') ?></div>
            <div class="detail-value"><?= e($request['TypeName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Counterparty') ?></div>
            <div class="detail-value"><?= e($request['CounterpartyName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Value') ?></div>
            <div class="detail-value"><?= money($request['ContractValue'], $request['Currency'] ?? 'VND') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Start Date') ?></div>
            <div class="detail-value"><?= fmt_date($request['StartDate']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('End Date') ?></div>
            <div class="detail-value"><?= fmt_date($request['EndDate']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Department') ?></div>
            <div class="detail-value"><?= e($request['DepartmentName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Owner') ?></div>
            <div class="detail-value"><?= e($request['OwnerName']) ?></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Contract document + attachments -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Contract Document') ?></span>
        <?php if ($content_summary['exists']): ?>
        <span class="badge <?= $content_final ? 'badge-approved' : 'badge-draft' ?>">
          <?= $content_final ? te('Finalized') : te('Draft') ?>
        </span>
        <?php endif; ?>
      </div>
      <div class="card-body">
        <?php if (!$content_summary['exists']): ?>
        <div class="alert alert-info" style="margin:0 0 14px;">
          <?= icon_svg('info') ?>
          <span><?= te('The structured contract document has not been generated for this contract yet. Attached files, if any, are listed below.') ?></span>
        </div>
        <?php else: ?>
        <div style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:14px;">
          <?php if ($can_see_content): ?>
          <?php $content_base = BASE_URL . '/pages/contract_content.php?contract=' . $contractId; ?>
          <a class="btn btn-secondary btn-sm" href="<?= $content_base ?>&action=preview" target="_blank" rel="noopener">
            <?= icon_svg('eye') ?> <?= $content_final ? te('Preview Contract PDF') : te('Preview Draft') ?>
          </a>
          <a class="btn btn-secondary btn-sm" href="<?= $content_base ?>&action=download">
            <?= icon_svg('download') ?> <?= $content_final ? te('Download Contract PDF') : te('Download Draft') ?>
          </a>
          <?php else: ?>
          <span style="font-size:13.5px;color:var(--color-text-muted);">
            <?= te('The contract document becomes available to your company after it is finalized.') ?>
          </span>
          <?php endif; ?>
        </div>
        <?php if (!empty($content_summary['missing'])): ?>
        <div class="alert alert-warning" style="margin:0 0 14px;">
          <?= icon_svg('alert-circle') ?>
          <span><strong><?= te('Missing information:') ?></strong> <?= e(implode(', ', $content_summary['missing'])) ?>.</span>
        </div>
        <?php endif; ?>
        <?php endif; ?>

        <div style="font-weight:700;font-size:14.5px;margin:6px 0 8px;">
          <?= te('Attached Documents') ?>
          <span style="font-weight:400;color:var(--color-text-muted);font-size:13.5px;">
            (<?= count($documents) ?> <?= te(count($documents) === 1 ? 'file' : 'files') ?>)
          </span>
        </div>

        <?php if (empty($documents)): ?>
        <div class="alert alert-warning" style="margin:0;">
          <?= icon_svg('alert-circle') ?>
          <span><?= te('No document file is attached to this contract yet.') ?></span>
        </div>
        <?php else: ?>
        <div>
          <?php foreach ($documents as $doc): ?>
          <?php
            $doc_ext = $doc['FilePath'] ? strtolower(pathinfo($doc['FilePath'], PATHINFO_EXTENSION)) : '';
            $can_preview = in_array($doc_ext, ['pdf', 'png', 'jpg', 'jpeg'], true);
          ?>
          <div style="display:flex;align-items:center;gap:12px;padding:10px 0;border-bottom:1px solid var(--color-border);">
            <div style="width:36px;height:36px;background:var(--color-accent-soft);border-radius:var(--radius);
                        display:flex;align-items:center;justify-content:center;flex-shrink:0;">
              <?= icon_svg('file-text') ?>
            </div>
            <div style="flex:1;min-width:0;">
              <div style="font-size:14.5px;font-weight:600;"><?= e($doc['DocumentName']) ?></div>
              <div class="td-meta">
                <?= e($doc['DocumentType']) ?>
                <?php if (!empty($doc['VersionNumber'])): ?> · v<?= (int)$doc['VersionNumber'] ?><?php endif; ?>
                <?php if (!empty($doc['FileSize'])): ?> · <?= number_format($doc['FileSize'] / 1024, 1) ?> KB<?php endif; ?>
                <?php if (!empty($doc['FilePath']) && $doc_ext !== ''): ?> · <?= e(strtoupper($doc_ext)) ?><?php endif; ?>
              </div>
            </div>
            <?php if (!empty($doc['FilePath'])): ?>
            <?php if ($can_preview): ?>
            <a href="<?= BASE_URL ?>/pages/download_document.php?doc=<?= (int)$doc['DocumentID'] ?>&preview=1"
               class="btn btn-secondary btn-sm" target="_blank" rel="noopener" title="<?= te('Preview') ?>">
              <?= icon_svg('eye') ?> <?= te('Preview') ?>
            </a>
            <?php endif; ?>
            <a href="<?= BASE_URL ?>/pages/download_document.php?doc=<?= (int)$doc['DocumentID'] ?>"
               class="btn btn-ghost btn-sm" title="<?= te('Download') ?>">
              <?= icon_svg('download') ?> <?= te('Download') ?>
            </a>
            <?php else: ?>
            <span style="font-size:13.5px;color:var(--color-danger);"><?= te('File unavailable') ?></span>
            <?php endif; ?>
          </div>
          <?php endforeach; ?>
        </div>
        <?php endif; ?>
      </div>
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
            <tr><th><?= te('Approver') ?></th><th><?= te('Status') ?></th><th><?= te('Comments') ?></th><th><?= te('Date') ?></th></tr>
          </thead>
          <tbody>
            <?php foreach ($approvals as $ap): ?>
            <tr>
              <td><?= e($ap['ApproverName']) ?></td>
              <td><?= status_badge($ap['ApprovalStatus']) ?></td>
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

  </div><!-- /main col -->

  <!-- Sidebar -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Condition summary -->
    <?php if ($isInternalApproval): ?>
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Approval Conditions') ?></span></div>
      <div class="card-body" style="padding:16px;">
        <div style="display:flex;align-items:center;justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--color-border);">
          <span style="font-size:14.5px;"><?= te('Legal Review') ?></span>
          <?= status_badge($legal_badge_status) ?>
        </div>
        <div style="display:flex;align-items:center;justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--color-border);">
          <span style="font-size:14.5px;"><?= te('Admin/Manager Approval') ?></span>
          <?= status_badge($admin_badge_status) ?>
        </div>
        <div style="display:flex;align-items:center;justify-content:space-between;padding:12px 0 0;">
          <span style="font-size:14.5px;font-weight:600;"><?= te('Official Contract') ?></span>
          <span class="badge <?= $converted ? 'badge-approved' : 'badge-pending' ?>">
            <?= $converted ? te('Converted') : te('Not yet converted') ?>
          </span>
        </div>
        <?php if ($converted): ?>
        <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contractId ?>"
           class="btn btn-primary" style="width:100%;justify-content:center;margin-top:14px;">
          <?= icon_svg('eye') ?> <?= te('Open Official Contract') ?>
        </a>
        <?php endif; ?>
      </div>
    </div>
    <?php endif; ?>

    <!-- Current status / actions -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Current Status') ?></span></div>
      <div class="card-body" style="padding:16px;text-align:center;">
        <?= status_badge($request['Status']) ?>
        <div style="font-size:13.5px;color:var(--color-text-secondary);margin-top:8px;">
          <?= te('Last updated :date', ['date' => fmt_datetime($request['UpdatedAt'] ?? $request['RequestedAt'])]) ?>
        </div>

        <?php if ($can_review): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <button type="button" class="btn btn-primary" style="width:100%;justify-content:center;"
                onclick="openReviewModal(<?= (int)$pending_review['ReviewID'] ?>, '<?= e(addslashes($request['ContractCode'])) ?>', '<?= e(addslashes($request['ContractTitle'])) ?>')">
          <?= icon_svg('edit') ?> <?= te('Complete Legal Review') ?>
        </button>
        <?php endif; ?>

        <?php if ($can_approve): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <button type="button" class="btn btn-primary" style="width:100%;justify-content:center;"
                onclick="openApprovalModal()">
          <?= icon_svg('check-circle') ?> <?= te('Approve / Reject Request') ?>
        </button>
        <?php endif; ?>

        <?php if ($converted): ?>
        <div class="divider" style="margin:12px 0;"></div>
        <div style="font-size:13.5px;color:var(--color-success);font-weight:600;">
          <?= icon_svg('check-circle') ?> <?= te('Dual approval complete') ?>
        </div>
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

  </div><!-- /sidebar -->

</div>

<?php /* Legal review modal */ ?>
<?php if ($can_review): ?>
<div id="reviewModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Complete Legal Review') ?></h3>
      <p id="reviewModalSub" class="modal-sub"></p>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/request_detail.php?id=<?= (int)$request['RequestID'] ?>" id="reviewModalForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="complete_legal_review">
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

<?php /* Admin / Manager approval modal */ ?>
<?php if ($can_approve): ?>
<div id="approvalModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Admin / Manager Approval') ?></h3>
      <p class="modal-sub">
        <?= e($request['ContractCode']) ?> — <?= e($request['ContractTitle']) ?>
      </p>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/request_detail.php?id=<?= (int)$request['RequestID'] ?>" id="approvalModalForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="decide_approval">
      <input type="hidden" name="approval_id" value="<?= (int)$pending_approval['ApprovalID'] ?>">
      <div class="form-group" style="margin-bottom:16px;">
        <label style="font-weight:600;display:block;margin-bottom:8px;"><?= te('Decision') ?> <span class="req">*</span></label>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="approval_action" value="Approved" style="accent-color:var(--color-success);">
            <span style="color:var(--color-success);font-weight:500;"><?= icon_svg('check-circle') ?> <?= te('Approved') ?></span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="approval_action" value="Rejected" style="accent-color:var(--color-danger);">
            <span style="color:var(--color-danger);font-weight:500;"><?= icon_svg('x') ?> <?= te('Rejected') ?></span>
          </label>
        </div>
      </div>
      <div class="form-group" style="margin-bottom:20px;">
        <label for="approval_comments"><?= te('Comments') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(required if rejecting)') ?></span></label>
        <textarea id="approval_comments" name="comments" class="form-control" rows="3"
                  placeholder="<?= te('Enter approval notes or revision requirements…') ?>"></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeApprovalModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-primary"><?= te('Submit Decision') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
function openApprovalModal() {
  document.getElementById('approval_comments').value = '';
  document.querySelectorAll('input[name="approval_action"]').forEach(r => r.checked = false);
  document.getElementById('approvalModal').style.display = 'flex';
}
function closeApprovalModal() { document.getElementById('approvalModal').style.display = 'none'; }
document.getElementById('approvalModal').addEventListener('click', e => {
  if (e.target === document.getElementById('approvalModal')) closeApprovalModal();
});
document.getElementById('approvalModalForm').addEventListener('submit', function(e) {
  const sel = this.querySelector('input[name="approval_action"]:checked');
  if (!sel) { e.preventDefault(); alert(<?= json_encode(__('Please select an approval decision.')) ?>); return; }
  const c = document.getElementById('approval_comments').value.trim();
  if (sel.value === 'Rejected' && !c) {
    e.preventDefault();
    document.getElementById('approval_comments').classList.add('is-invalid');
    document.getElementById('approval_comments').focus();
  }
});
</script>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
