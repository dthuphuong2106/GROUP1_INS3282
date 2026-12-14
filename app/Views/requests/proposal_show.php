<?php
/**
 * Contract Proposal Detail
 *
 * Full, read-only-by-default view of a ContractProposal so Admin and External
 * reviewers can read every field before deciding. When the dual approval has
 * produced the Official Contract, its structured document and attachments are
 * available here as well.
 *
 * Variables from RequestController::showProposal():
 *   $user, $proposal, $events, $contract, $documents,
 *   $content_summary, $signature, $isAdmin, $isProposer, $isPartner,
 *   $can_decide, $list_url
 */
$p           = $proposal;
$p_status    = $p['Status'];
$p_ver       = (int)($p['RequestVersion'] ?? 1);
$admin_dec   = $p['AdminDecision']   ?? 'Pending';
$partner_dec = $p['PartnerDecision'] ?? 'Pending';
$contract_id = (int)($p['ContractID'] ?? 0);

$duration = '';
if (!empty($p['ProposedStartDate']) && !empty($p['ProposedEndDate'])) {
    try {
        $days = (new DateTime($p['ProposedStartDate']))->diff(new DateTime($p['ProposedEndDate']))->days;
        $duration = $days . ' ' . ($days === 1 ? __('day') : __('days'));
    } catch (Throwable $e) {
        $duration = '';
    }
}

$content_base = $contract_id
    ? BASE_URL . '/pages/contract_content.php?contract=' . $contract_id
    : '';
$content_final = ($content_summary['status'] ?? null) === 'Finalized';
$can_see_content = !$isPartner || $content_final
    || ($contract && in_array((string)$contract['Status'], ['Approved', 'Active', 'Signed'], true));

$event_labels = [
    'Submitted'                => __('Request submitted'),
    'Resubmitted'              => __('Request resubmitted'),
    'AdminApproved'            => __('Admin approved'),
    'AdminRejected'            => __('Admin rejected'),
    'AdminRevisionRequested'   => __('Admin requested revision'),
    'PartnerApproved'          => __('Partner approved'),
    'PartnerRejected'          => __('Partner rejected'),
    'PartnerRevisionRequested' => __('Partner requested revision'),
    'Withdrawn'                => __('Withdrawn'),
    'ContractCreated'          => __('Official contract created'),
    'OfficialContractCreated'  => __('Official contract created'),
    'OfficialContractFinalized'=> __('Official contract finalized'),
    'SignatureInitiated'       => __('Signing initiated'),
];

$page_title = $page_title ?? __('Contract Request :code', ['code' => $p['ProposalCode']]);
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= e($p['ProposalCode']) ?> · <?= e($p['ProposalTitle']) ?></h1>
    <p style="display:flex;align-items:center;gap:8px;margin-top:4px;flex-wrap:wrap;">
      <?= proposal_badge($p_status) ?>
      <span style="color:var(--color-text-muted);">·</span>
      <span>v<?= $p_ver ?></span>
      <span style="color:var(--color-text-muted);">·</span>
      <span><?= te('Submitted :date', ['date' => fmt_datetime($p['CreatedAt'])]) ?></span>
      <span style="color:var(--color-text-muted);">·</span>
      <span><?= e($p['CounterpartyName']) ?></span>
    </p>
  </div>
  <div class="page-header-actions" style="display:flex;gap:8px;flex-wrap:wrap;">
    <a href="<?= $list_url ?>" class="btn btn-secondary">
      <?= icon_svg('arrow-left') ?> <?= $isPartner ? te('Partner Portal') : te('Back') ?>
    </a>

    <?php if ($can_decide): ?>
    <button type="button" class="btn btn-primary"
            onclick="openDecisionModal('Approved')">
      <?= icon_svg('check-circle') ?> <?= $can_decide === 'Admin' ? te('Approve Proposal') : te('Approve') ?>
    </button>
    <?php endif; ?>

    <?php if ($contract_id): ?>
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contract_id ?>" class="btn btn-secondary">
      <?= icon_svg('file-text') ?> <?= te('Open Official Contract') ?>
    </a>
    <?php endif; ?>
  </div>
</div>

<?php if ($contract_id): ?>
<div class="alert alert-success" style="margin-bottom:16px;">
  <?= icon_svg('check-circle') ?>
  <span>
    <strong><?= te('Both parties approved.') ?></strong>
    <?= te('The Official Contract has been created.') ?>
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contract_id ?>" style="font-weight:700;">
      <?= e($contract['ContractCode'] ?? ('#' . $contract_id)) ?>
    </a>
    <span style="color:var(--color-text-secondary);"> · <?= te('Signing') ?>: <?= e($signature['label'] ?? '—') ?></span>
  </span>
</div>
<?php elseif ($p_status === 'RevisionRequired'): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <strong><?= te('Returned for revision') ?><?= $p['RevisionRequestedBy'] ? ' (' . e(ucfirst($p['RevisionRequestedBy'])) . ')' : '' ?>:</strong>
    <?= e((string)$p['RevisionNote']) ?>
    <?php if ($isProposer): ?>
    <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals&edit=<?= (int)$p['ProposalID'] ?>" style="font-weight:600;margin-left:8px;">
      <?= te('Edit & Resubmit') ?> →
    </a>
    <?php endif; ?>
  </span>
</div>
<?php elseif ($p_status === 'FullyApproved' && !$contract_id): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= te('Both approvals are recorded. The Official Contract is being created.') ?></span>
</div>
<?php elseif ($p_status === 'Withdrawn'): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= te('This request was withdrawn by the requesting side.') ?></span>
</div>
<?php endif; ?>

<div class="grid-split">

  <!-- Main column -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Request information -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Request Details') ?></span>
        <?= proposal_badge($p_status) ?>
      </div>
      <div class="card-body">
        <div class="detail-grid">
          <div class="detail-item">
            <div class="detail-label"><?= te('Request Code') ?></div>
            <div class="detail-value mono"><?= e($p['ProposalCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Version') ?></div>
            <div class="detail-value">v<?= $p_ver ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Request Status') ?></div>
            <div class="detail-value"><?= proposal_badge($p_status) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Type') ?></div>
            <div class="detail-value"><?= e($p['TypeName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Requested By') ?></div>
            <div class="detail-value">
              <?= e($p['ProposerName']) ?>
              <div class="td-meta"><?= e($p['ProposerDepartment']) ?></div>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Department') ?></div>
            <div class="detail-value"><?= e($p['DepartmentName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Created At') ?></div>
            <div class="detail-value"><?= fmt_datetime($p['CreatedAt']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Last Updated') ?></div>
            <div class="detail-value"><?= fmt_datetime($p['UpdatedAt']) ?></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Proposal / contract terms -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-plus') ?> <?= te('Contract Information') ?></span>
      </div>
      <div class="card-body">
        <h2 style="font-size:18px;font-weight:700;margin:0 0 14px;"><?= e($p['ProposalTitle']) ?></h2>
        <div class="detail-grid">
          <div class="detail-item">
            <div class="detail-label"><?= te('Partner Company') ?></div>
            <div class="detail-value">
              <?= e($p['CounterpartyName']) ?>
              <div class="td-meta mono"><?= e($p['CounterpartyCode']) ?></div>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Legal Representative') ?></div>
            <div class="detail-value"><?= e($p['LegalRepresentative'] ?: '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Counterparty Email') ?></div>
            <div class="detail-value"><?= e($p['CounterpartyEmail'] ?: '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Counterparty Phone') ?></div>
            <div class="detail-value"><?= e($p['CounterpartyPhone'] ?: '—') ?></div>
          </div>
          <div class="detail-item" style="grid-column:1 / -1;">
            <div class="detail-label"><?= te('Counterparty Address') ?></div>
            <div class="detail-value"><?= e($p['CounterpartyAddress'] ?: '—') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Estimated Value') ?></div>
            <div class="detail-value">
              <?= $p['EstimatedValue'] !== null
                    ? money($p['EstimatedValue'], $p['Currency'] ?: 'VND')
                    : '—' ?>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Currency') ?></div>
            <div class="detail-value"><?= e($p['Currency'] ?: 'VND') ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposed Start Date') ?></div>
            <div class="detail-value"><?= $p['ProposedStartDate'] ? fmt_date($p['ProposedStartDate']) : '—' ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposed End Date') ?></div>
            <div class="detail-value"><?= $p['ProposedEndDate'] ? fmt_date($p['ProposedEndDate']) : '—' ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Duration') ?></div>
            <div class="detail-value"><?= $duration !== '' ? e($duration) : '—' ?></div>
          </div>
        </div>

        <div style="margin-top:16px;">
          <div class="detail-label"><?= te('Summary / Scope of Work') ?></div>
          <p style="font-size:14.5px;margin-top:6px;line-height:1.7;white-space:pre-wrap;"><?= e($p['Summary'] ?: te('No summary provided.')) ?></p>
        </div>
        <?php if (empty($p['ContractID'])):
            foreach (StaffAttachment::listing((int)$p['ProposalID'], (int)$p['RequestVersion']) as $file): ?>
          <a class="btn btn-secondary btn-sm" style="margin-top:8px;white-space:normal;overflow-wrap:anywhere"
             href="?id=<?= (int)$p['ProposalID'] ?>&amp;attachment=<?= (int)$file['AttachmentID'] ?>">
            <?= icon_svg('download') ?> <?= e($file['OriginalName']) ?>
          </a>
        <?php endforeach; endif; ?>
      </div>
    </div>

    <!-- Official contract document -->
    <div class="card">
      <div class="card-header">
        <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Official Contract Document') ?></span>
        <?php if ($contract): ?>
        <span class="badge <?= in_array((string)$contract['Status'], ['Approved', 'Active', 'Signed'], true) ? 'badge-approved' : 'badge-pending' ?>">
          <?= e(t_label('status.' . $contract['Status'], $contract['Status'])) ?>
        </span>
        <?php endif; ?>
      </div>
      <div class="card-body">
        <?php if (!$contract_id || !$contract): ?>
        <div class="alert alert-info" style="margin:0;">
          <?= icon_svg('info') ?>
          <span>
            <?= te('The Official Contract document is created automatically after both Admin and External approve this request. No contract file is attached to this request yet — the complete request information above is what both parties review.') ?>
          </span>
        </div>
        <?php else: ?>

          <?php if ($content_summary['exists']): ?>
          <div style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:14px;">
            <?php if ($can_see_content): ?>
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
          <?php else: ?>
          <div class="alert alert-info" style="margin:0 0 14px;">
            <?= icon_svg('info') ?>
            <span><?= te('The structured contract document has not been generated for this contract yet. Attached files, if any, are listed below.') ?></span>
          </div>
          <?php endif; ?>

          <div class="detail-grid" style="margin-bottom:10px;">
            <div class="detail-item">
              <div class="detail-label"><?= te('Contract Code') ?></div>
              <div class="detail-value mono"><?= e($contract['ContractCode']) ?></div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Contract Title') ?></div>
              <div class="detail-value"><?= e($contract['ContractTitle']) ?></div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Contract Value') ?></div>
              <div class="detail-value"><?= money($contract['ContractValue'], $contract['Currency'] ?? 'VND') ?></div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Start Date') ?> / <?= te('End Date') ?></div>
              <div class="detail-value">
                <?= $contract['StartDate'] ? fmt_date($contract['StartDate']) : '—' ?>
                —
                <?= $contract['EndDate'] ? fmt_date($contract['EndDate']) : '—' ?>
              </div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Contract Owner') ?></div>
              <div class="detail-value"><?= e($contract['OwnerName']) ?></div>
            </div>
            <div class="detail-item">
              <div class="detail-label"><?= te('Department') ?></div>
              <div class="detail-value"><?= e($contract['DepartmentName']) ?></div>
            </div>
          </div>

          <div style="font-weight:700;font-size:14.5px;margin:14px 0 8px;">
            <?= te('Attached Documents') ?>
            <span style="font-weight:400;color:var(--color-text-muted);font-size:13.5px;">
              (<?= count($documents) ?> <?= te(count($documents) === 1 ? 'file' : 'files') ?>)
            </span>
          </div>

          <?php if (empty($documents)): ?>
          <div class="alert alert-warning" style="margin:0;">
            <?= icon_svg('alert-circle') ?>
            <span><?= te('No document file is attached to the Official Contract yet.') ?></span>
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

          <div style="margin-top:14px;">
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $contract_id ?>" class="btn btn-primary btn-sm">
              <?= icon_svg('file-text') ?> <?= te('Open Official Contract') ?>
            </a>
          </div>
        <?php endif; ?>
      </div>
    </div>

    <!-- Review history -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Review History') ?></span></div>
      <div class="card-body" style="padding:16px;">
        <?php if (empty($events)): ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);text-align:center;padding:12px 0;">
          <?= te('No history available.') ?>
        </p>
        <?php else: ?>
        <ul class="timeline">
          <?php foreach ($events as $ev): ?>
          <?php
            $ev_type = (string)$ev['EventType'];
            $dot = 'pending';
            if (str_contains($ev_type, 'Approved') || str_contains($ev_type, 'Created') || str_contains($ev_type, 'Finalized')) {
                $dot = 'approved';
            } elseif (str_contains($ev_type, 'Rejected') || str_contains($ev_type, 'Withdrawn')) {
                $dot = 'rejected';
            }
          ?>
          <li class="timeline-item">
            <div class="timeline-dot <?= $dot ?>"></div>
            <div class="timeline-title" style="font-size:13.5px;">
              <strong><?= e($event_labels[$ev_type] ?? $ev_type) ?></strong>
              <span style="color:var(--color-text-muted);">· v<?= (int)$ev['RequestVersion'] ?></span>
              <?php if (!empty($ev['Party'])): ?>
              <span style="color:var(--color-text-muted);">· <?= e(ucfirst($ev['Party'])) ?></span>
              <?php endif; ?>
            </div>
            <div class="timeline-meta">
              <?= e($ev['ActorName'] ?: __('System')) ?> · <?= fmt_datetime($ev['CreatedAt']) ?>
            </div>
            <?php if (trim((string)$ev['Note']) !== ''): ?>
            <div class="timeline-comment"><?= e($ev['Note']) ?></div>
            <?php endif; ?>
          </li>
          <?php endforeach; ?>
        </ul>
        <?php endif; ?>
      </div>
    </div>

  </div><!-- /main col -->

  <!-- Sidebar -->
  <div style="display:flex;flex-direction:column;gap:16px;">

    <!-- Dual decision status -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Independent Reviews') ?></span></div>
      <div class="card-body" style="padding:16px;">
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;line-height:1.6;">
          <?= te('Admin and External review this request independently. Both approvals are required before the Official Contract is created.') ?>
        </p>

        <div style="padding:10px 0;border-bottom:1px solid var(--color-border);">
          <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:4px;">
            <span style="font-size:14.5px;font-weight:600;"><?= te('Admin Review') ?></span>
            <?= party_decision_badge($admin_dec) ?>
          </div>
          <div class="td-meta">
            <?= $p['AdminReviewerName'] ? e($p['AdminReviewerName']) : te('Not reviewed yet') ?>
            <?php if ($p['AdminReviewedAt']): ?> · <?= fmt_datetime($p['AdminReviewedAt']) ?><?php endif; ?>
          </div>
          <?php if (trim((string)$p['AdminReviewNote']) !== ''): ?>
          <div style="font-size:13.5px;margin-top:6px;padding:8px 10px;background:var(--color-bg-subtle,#f8f9fa);border-radius:6px;">
            <?= e($p['AdminReviewNote']) ?>
          </div>
          <?php endif; ?>
        </div>

        <div style="padding:10px 0;">
          <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:4px;">
            <span style="font-size:14.5px;font-weight:600;"><?= te('External Review') ?></span>
            <?= party_decision_badge($partner_dec) ?>
          </div>
          <div class="td-meta">
            <?= $p['PartnerReviewerName'] ? e($p['PartnerReviewerName']) : te('Not reviewed yet') ?>
            <?php if ($p['PartnerReviewedAt']): ?> · <?= fmt_datetime($p['PartnerReviewedAt']) ?><?php endif; ?>
          </div>
          <?php if (trim((string)$p['PartnerReviewNote']) !== ''): ?>
          <div style="font-size:13.5px;margin-top:6px;padding:8px 10px;background:var(--color-bg-subtle,#f8f9fa);border-radius:6px;">
            <?= e($p['PartnerReviewNote']) ?>
          </div>
          <?php endif; ?>
        </div>

        <div style="display:flex;align-items:center;justify-content:space-between;padding:12px 0 0;border-top:1px solid var(--color-border);">
          <span style="font-size:14.5px;font-weight:600;"><?= te('Official Contract') ?></span>
          <span class="badge <?= $contract_id ? 'badge-approved' : 'badge-pending' ?>">
            <?= $contract_id ? te('Created') : te('Not yet created') ?>
          </span>
        </div>
      </div>
    </div>

    <!-- Actions -->
    <div class="card">
      <div class="card-header"><span class="card-title"><?= te('Your Action') ?></span></div>
      <div class="card-body" style="padding:16px;">
        <?php if ($can_decide): ?>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= $can_decide === 'Admin'
                ? te('Review the full request above, then record the Admin decision.')
                : te('Review the full request above, then record your company\'s decision.') ?>
        </p>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <button type="button" class="btn btn-primary" style="width:100%;justify-content:center;"
                  onclick="openDecisionModal('Approved')">
            <?= icon_svg('check-circle') ?> <?= te('Approve') ?>
          </button>
          <button type="button" class="btn btn-secondary" style="width:100%;justify-content:center;color:var(--color-warning,#d97706);"
                  onclick="openDecisionModal('RevisionRequired')">
            <?= icon_svg('edit') ?> <?= te('Request Modification') ?>
          </button>
          <button type="button" class="btn btn-secondary" style="width:100%;justify-content:center;color:var(--color-danger);"
                  onclick="openDecisionModal('Rejected')">
            <?= icon_svg('x') ?> <?= te('Reject') ?>
          </button>
        </div>
        <?php elseif ($isProposer && $p_status === 'RevisionRequired'): ?>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= te('Review the feedback, update the request, and resubmit. Both reviewers will review the new version.') ?>
        </p>
        <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals&edit=<?= (int)$p['ProposalID'] ?>"
           class="btn btn-primary" style="width:100%;justify-content:center;">
          <?= icon_svg('edit') ?> <?= te('Edit & Resubmit') ?>
        </a>
        <?php elseif ($isProposer && $p_status === 'Withdrawn'): ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);margin:0;">
          <?= te('You withdrew this request. No further action is required.') ?>
        </p>
        <?php elseif ($p_status === 'PendingReview'): ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);margin:0;">
          <?= te('No decision is available to you right now. Your side has already responded or the other party is still reviewing.') ?>
        </p>
        <?php else: ?>
        <p style="font-size:14.5px;color:var(--color-text-muted);margin:0;">
          <?= te('No further action is required from your side.') ?>
        </p>
        <?php endif; ?>

        <?php if ($p_status === 'PendingReview'): ?>
        <div class="divider" style="margin:14px 0;"></div>
        <div style="display:flex;flex-direction:column;gap:6px;font-size:13.5px;color:var(--color-text-secondary);">
          <div style="display:flex;align-items:center;justify-content:space-between;">
            <span><?= te('Admin') ?></span><?= party_decision_badge($admin_dec) ?>
          </div>
          <div style="display:flex;align-items:center;justify-content:space-between;">
            <span><?= te('External') ?></span><?= party_decision_badge($partner_dec) ?>
          </div>
        </div>
        <?php endif; ?>
      </div>
    </div>

  </div><!-- /sidebar -->
</div>

<?php if ($can_decide): ?>
<div id="decisionModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 id="decisionModalTitle" class="modal-title"><?= te('Record Decision') ?></h3>
      <p id="decisionModalSub" class="modal-sub">
        <?= e($p['ProposalCode'] . ' · ' . $p['ProposalTitle']) ?>
      </p>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>" id="decisionForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="proposal_decision">
      <input type="hidden" name="request_version" value="<?= $p_ver ?>">

      <div class="form-group" style="margin-bottom:16px;">
        <label style="font-weight:600;display:block;margin-bottom:8px;"><?= te('Decision') ?> <span class="req">*</span></label>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="decision" value="Approved" id="decisionApproved" style="accent-color:var(--color-success);" required>
            <span style="color:var(--color-success);font-weight:500;">
              <?= icon_svg('check-circle') ?> <?= te('Approve — accept the request as submitted') ?>
            </span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="decision" value="RevisionRequired" id="decisionRevision" style="accent-color:#d97706;">
            <span style="color:#b45309;font-weight:500;">
              <?= icon_svg('edit') ?> <?= te('Request Modification — return to Staff with feedback') ?>
            </span>
          </label>
          <label class="radio-card" style="cursor:pointer;">
            <input type="radio" name="decision" value="Rejected" id="decisionRejected" style="accent-color:var(--color-danger);">
            <span style="color:var(--color-danger);font-weight:500;">
              <?= icon_svg('x') ?> <?= te('Reject — decline the request') ?>
            </span>
          </label>
        </div>
      </div>

      <div class="form-group" style="margin-bottom:6px;">
        <label for="decisionNote" style="font-weight:600;display:block;margin-bottom:6px;">
          <?= te('Comment / Feedback') ?> <span id="decisionNoteReq" class="req" style="display:none;">*</span>
        </label>
        <textarea id="decisionNote" name="note" class="form-control" rows="4"
                  placeholder="<?= te('Explain your decision, or list the clauses that must be changed…') ?>"></textarea>
        <span id="decisionNoteHint" style="display:none;font-size:13.5px;color:var(--color-danger);margin-top:4px;">
          <?= te('A comment is required when requesting modification or rejecting.') ?>
        </span>
      </div>

      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeDecisionModal()"><?= te('Cancel') ?></button>
        <button type="submit" id="decisionSubmit" class="btn btn-primary"><?= te('Submit Decision') ?></button>
      </div>
    </form>
  </div>
</div>
<script>
function openDecisionModal(mode) {
  var map = {
    Approved:         { id: 'decisionApproved', btn: <?= json_encode(__('Approve')) ?>,
                        bg: '', border: '' },
    RevisionRequired: { id: 'decisionRevision', btn: <?= json_encode(__('Request Modification')) ?>,
                        bg: '#d97706', border: '#d97706' },
    Rejected:         { id: 'decisionRejected', btn: <?= json_encode(__('Reject')) ?>,
                        bg: 'var(--color-danger)', border: 'var(--color-danger)' }
  };
  var m = map[mode] || map.Approved;
  document.getElementById(m.id).checked = true;
  syncDecisionForm();
  var submit = document.getElementById('decisionSubmit');
  submit.textContent = m.btn;
  submit.style.background  = m.bg;
  submit.style.borderColor = m.border;
  document.getElementById('decisionModal').style.display = 'flex';
  document.getElementById('decisionNote').focus();
}
function closeDecisionModal() {
  document.getElementById('decisionModal').style.display = 'none';
}
function syncDecisionForm() {
  var checked = document.querySelector('input[name="decision"]:checked');
  var needsNote = checked && checked.value !== 'Approved';
  document.getElementById('decisionNote').required = needsNote;
  document.getElementById('decisionNoteReq').style.display = needsNote ? '' : 'none';
  document.getElementById('decisionNoteHint').style.display = needsNote ? '' : 'none';
}
document.querySelectorAll('input[name="decision"]').forEach(function (el) {
  el.addEventListener('change', syncDecisionForm);
});
document.getElementById('decisionForm').addEventListener('submit', function (e) {
  var checked = document.querySelector('input[name="decision"]:checked');
  var note = document.getElementById('decisionNote').value.trim();
  if (!checked) {
    e.preventDefault();
    return;
  }
  if (checked.value !== 'Approved' && !note) {
    e.preventDefault();
    document.getElementById('decisionNote').classList.add('is-invalid');
    document.getElementById('decisionNote').focus();
    return;
  }
  if (checked.value === 'Rejected'
      && !window.confirm(<?= json_encode(__('Reject this request? This cannot be undone.')) ?>)) {
    e.preventDefault();
  }
});
document.getElementById('decisionModal').addEventListener('click', function (e) {
  if (e.target === this) closeDecisionModal();
});
</script>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
