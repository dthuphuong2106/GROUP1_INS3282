<?php
/**
 * Partner Portal View (MVC)
 * Variables provided by PartnerPortalController::index():
 *   $user, $my_contact, $my_cp_id, $proposals_enabled
 *   $all_proposals, $pending_count, $filter_pstatus, $allowed_pstatuses
 *   $contracts_summary, $contract_counts, $total_contracts, $active_contracts, $pending_contracts
 *   $review_proposal
 */
$page_title = __('Partner Portal');
$active_nav = 'partner_portal';

// Helper: partner-facing badge labels
function proposal_status_badge(string $status): string {
    $map = [
        // Parallel review model
        'PendingReview'    => ['In Review',           'badge-pending'],
        'FullyApproved'    => ['Fully Approved',      'badge-approved'],
        'RevisionRequired' => ['Revision Requested',  'badge-cancelled'],
        'ContractCreated'  => ['Contract Created',    'badge-active'],
        'Withdrawn'        => ['Withdrawn',           'badge-draft'],
        // Legacy states
        'Pending'          => ['Awaiting Your Review', 'badge-pending'],
        'PartnerApproved'  => ['You Approved',         'badge-approved'],
        'PartnerRejected'  => ['Revision Requested',   'badge-cancelled'],
        'AdminApproved'    => ['Admin Approved',       'badge-active'],
        'AdminRejected'    => ['Rejected',             'badge-rejected'],
    ];
    [$label, $class] = $map[$status] ?? [$status, 'badge-draft'];
    return '<span class="badge ' . $class . '">' . te($label) . '</span>';
}

include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Partner Portal') ?></h1>
    <p>
      <strong><?= e($my_contact['CompanyName']) ?></strong>
      <span style="color:var(--color-text-muted);">·</span>
      <?= e($my_contact['CounterpartyCode']) ?>
      <span style="color:var(--color-text-muted);">·</span>
      <?= status_badge($my_contact['CompanyStatus']) ?>
    </p>
  </div>
</div>

<?php if ($my_contact['CompanyStatus'] !== 'Active'): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span><?= __('Your company account status is <strong>:status</strong>. Some features may be restricted. Contact the Vinamilk team for assistance.', ['status' => e($my_contact['CompanyStatus'])]) ?></span>
</div>
<?php endif; ?>

<?php if (!$proposals_enabled): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span><?= __('<strong>:feature</strong> feature is being set up. Please check back shortly.', ['feature' => te('Contract Proposals')]) ?></span>
</div>
<?php endif; ?>

<!-- KPI tiles -->
<div class="stats-grid" style="margin-bottom:20px;">
  <div class="stat-tile">
    <div class="stat-icon orange"><?= icon_svg('file-plus') ?></div>
    <div class="stat-content">
      <div class="stat-value"><?= $pending_count ?></div>
      <div class="stat-label"><?= te('Awaiting Your Review') ?></div>
      <div class="stat-sub"><?= te('Contract proposals') ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon blue"><?= icon_svg('file-text') ?></div>
    <div class="stat-content">
      <div class="stat-value"><?= $total_contracts ?></div>
      <div class="stat-label"><?= te('Total Contracts') ?></div>
      <div class="stat-sub"><?= te(':count in effect', ['count' => $active_contracts]) ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon green"><?= icon_svg('check-circle') ?></div>
    <div class="stat-content">
      <div class="stat-value"><?= $active_contracts ?></div>
      <div class="stat-label"><?= te('Active / Signed Contracts') ?></div>
      <div class="stat-sub"><?= te('with Vinamilk') ?></div>
    </div>
  </div>
  <div class="stat-tile">
    <div class="stat-icon <?= $pending_contracts > 0 ? 'orange' : 'blue' ?>"><?= icon_svg('clock') ?></div>
    <div class="stat-content">
      <div class="stat-value"><?= $pending_contracts ?></div>
      <div class="stat-label"><?= te('In Review / Approval') ?></div>
      <div class="stat-sub"><?= te('Contracts being processed') ?></div>
    </div>
  </div>
</div>

<?php /* ============================================================
         PROPOSAL REVIEW PANEL (when ?review=ID)
         ============================================================ */ ?>
<?php if ($review_proposal): ?>
<div class="card" style="margin-bottom:20px;border:2px solid var(--color-brand-blue,#1761a8);">
  <div class="card-header" style="background:var(--color-accent-soft,#eef2ff);">
    <div style="display:flex;align-items:center;gap:10px;">
      <?= icon_svg('file-plus') ?>
      <span class="card-title"><?= te('Review Proposal — :code', ['code' => $review_proposal['ProposalCode']]) ?></span>
      <?= proposal_status_badge($review_proposal['Status']) ?>
    </div>
    <div style="display:flex;align-items:center;gap:8px;">
      <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$review_proposal['ProposalID'] ?>"
         class="btn btn-secondary btn-sm">
        <?= icon_svg('eye') ?> <?= te('Full details') ?>
      </a>
      <a href="<?= BASE_URL ?>/pages/partner_portal.php" class="btn btn-ghost btn-sm">
        <?= icon_svg('x') ?> <?= te('Close') ?>
      </a>
    </div>
  </div>
  <div class="card-body" style="padding:24px;">

    <div class="grid-2" style="margin-bottom:24px;">
      <div>
        <h4 style="font-size:14.5px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:var(--color-text-muted);margin:0 0 12px;">
          <?= te('Proposal Details') ?>
        </h4>
        <div class="detail-grid" style="gap:10px;">
          <div class="detail-item" style="grid-column:1/-1;">
            <div class="detail-label"><?= te('Title') ?></div>
            <div class="detail-value" style="font-weight:700;font-size:15.5px;"><?= e($review_proposal['ProposalTitle']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposal Code') ?></div>
            <div class="detail-value mono"><?= e($review_proposal['ProposalCode']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Contract Type') ?></div>
            <div class="detail-value"><?= e($review_proposal['TypeName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Vinamilk Department') ?></div>
            <div class="detail-value"><?= e($review_proposal['DepartmentName']) ?></div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposed By') ?></div>
            <div class="detail-value">
              <?= e($review_proposal['ProposerName']) ?>
              <div class="td-meta"><?= e($review_proposal['ProposerDept']) ?></div>
            </div>
          </div>
          <div class="detail-item">
            <div class="detail-label"><?= te('Submitted On') ?></div>
            <div class="detail-value"><?= fmt_datetime($review_proposal['CreatedAt']) ?></div>
          </div>
          <?php if ($review_proposal['ProposedStartDate']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposed Start') ?></div>
            <div class="detail-value"><?= fmt_date($review_proposal['ProposedStartDate']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_proposal['ProposedEndDate']): ?>
          <div class="detail-item">
            <div class="detail-label"><?= te('Proposed End') ?></div>
            <div class="detail-value"><?= fmt_date($review_proposal['ProposedEndDate']) ?></div>
          </div>
          <?php endif; ?>
          <?php if ($review_proposal['EstimatedValue']): ?>
          <div class="detail-item" style="grid-column:1/-1;">
            <div class="detail-label"><?= te('Estimated Value') ?></div>
            <div class="detail-value" style="font-weight:700;font-size:16px;">
              <?= money($review_proposal['EstimatedValue'], $review_proposal['Currency']) ?>
            </div>
          </div>
          <?php endif; ?>
        </div>
      </div>

      <div>
        <h4 style="font-size:14.5px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:var(--color-text-muted);margin:0 0 12px;">
          <?= te('Business Purpose') ?>
        </h4>
        <div style="background:var(--color-bg-secondary,#f8fafc);border:1px solid var(--color-border);border-radius:8px;padding:16px;font-size:14.5px;line-height:1.7;color:var(--color-text-primary);">
          <?= nl2br(e($review_proposal['Summary'])) ?>
        </div>

        <?php if ($review_proposal['PartnerReviewNote']): ?>
        <div class="alert alert-warning" style="margin-top:12px;font-size:13.5px;">
          <?= icon_svg('info') ?>
          <span><strong><?= te('Previous note from your company:') ?></strong> <?= e($review_proposal['PartnerReviewNote']) ?></span>
        </div>
        <?php endif; ?>
      </div>
    </div>

    <div style="display:flex;gap:18px;align-items:center;flex-wrap:wrap;font-size:13.5px;
                border-top:1px solid var(--color-border);padding:12px 0;margin-bottom:16px;">
      <span style="color:var(--color-text-muted);"><?= te('Version') ?> <strong>v<?= (int)($review_proposal['RequestVersion'] ?? 1) ?></strong></span>
      <span><?= te('Your decision:') ?> <?= party_decision_badge($review_proposal['PartnerDecision'] ?? 'Pending') ?></span>
      <span><?= te('Vinamilk Admin:') ?> <?= party_decision_badge($review_proposal['AdminDecision'] ?? 'Pending') ?></span>
    </div>

    <?php
      $rv_status   = $review_proposal['Status'];
      $rv_mine     = $review_proposal['PartnerDecision'] ?? 'Pending';
      $rv_can_act  = in_array($rv_status, ['PendingReview','Pending'], true) && $rv_mine === 'Pending';
      $rv_version  = (int)($review_proposal['RequestVersion'] ?? 1);
    ?>
    <?php if ($rv_status === 'RevisionRequired' && ($review_proposal['RevisionNote'] ?? '')): ?>
    <div class="alert alert-warning" style="margin-bottom:16px;">
      <span><strong><?= $review_proposal['RevisionRequestedBy']
          ? te('Revision requested by :party:', ['party' => ucfirst($review_proposal['RevisionRequestedBy'])])
          : te('Revision requested:') ?></strong>
      <?= e($review_proposal['RevisionNote']) ?></span>
    </div>
    <?php endif; ?>

    <?php if ($rv_can_act): ?>
    <div class="grid-3" style="border-top:1px solid var(--color-border);padding-top:20px;">

      <!-- Approve -->
      <div style="background:var(--color-success-soft);border:1px solid var(--color-success-border);border-radius:var(--radius-md);padding:16px;">
        <div style="font-weight:700;font-size:14.5px;color:var(--color-success);margin-bottom:6px;">
          <?= icon_svg('check-circle') ?> <?= te('Approve Proposal') ?>
        </div>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= te('Approving confirms your company agrees to proceed. Vinamilk Admin reviews the request independently and in parallel. When both sides approve, the Official Contract is created automatically and digital signing starts.') ?>
        </p>
        <form method="POST">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="partner_approve">
          <input type="hidden" name="proposal_id" value="<?= (int)$review_proposal['ProposalID'] ?>">
          <input type="hidden" name="request_version" value="<?= $rv_version ?>">
          <div class="form-group" style="margin-bottom:12px;">
            <label style="font-size:13.5px;font-weight:600;color:var(--color-success);"><?= te('Optional Note') ?></label>
            <textarea name="review_note" class="form-control" rows="2" style="font-size:13.5px;"
                      placeholder="<?= te('Any comments or conditions (optional)…') ?>"></textarea>
          </div>
          <button type="submit" class="btn btn-primary"
                  style="background:var(--color-success);border-color:var(--color-success);width:100%;justify-content:center;"
                  data-confirm="<?= te('Approve this contract proposal from Vinamilk?') ?>">
            <?= icon_svg('check-circle') ?> <?= te('Approve Proposal') ?>
          </button>
        </form>
      </div>

      <!-- Request Revisions -->
      <div style="background:var(--color-warning-soft);border:1px solid var(--color-warning-border);border-radius:var(--radius-md);padding:16px;">
        <div style="font-weight:700;font-size:14.5px;color:var(--color-warning);margin-bottom:6px;">
          <?= icon_svg('edit') ?> <?= te('Request Revisions') ?>
        </div>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= te('If the proposal contains incorrect or unreasonable terms, request revisions. The Vinamilk team will receive your comments, revise, and resubmit a new version for both sides to review again.') ?>
        </p>
        <form method="POST" id="reviseForm">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="partner_revise">
          <input type="hidden" name="proposal_id" value="<?= (int)$review_proposal['ProposalID'] ?>">
          <input type="hidden" name="request_version" value="<?= $rv_version ?>">
          <div class="form-group" style="margin-bottom:12px;">
            <label style="font-size:13.5px;font-weight:600;color:var(--color-warning);">
              <?= te('Required Revisions') ?> <span class="req">*</span>
            </label>
            <textarea name="review_note" class="form-control" rows="3" style="font-size:13.5px;"
                      id="revisionNote"
                      placeholder="<?= te('Describe specifically what needs to be changed or corrected…') ?>"
                      required></textarea>
          </div>
          <button type="submit" class="btn btn-primary"
                  style="background:#ea580c;border-color:#ea580c;width:100%;justify-content:center;">
            <?= icon_svg('edit') ?> <?= te('Request Revisions') ?>
          </button>
        </form>
      </div>

      <!-- Reject -->
      <div style="background:var(--color-danger-soft);border:1px solid var(--color-danger-border);border-radius:var(--radius-md);padding:16px;">
        <div style="font-weight:700;font-size:14.5px;color:var(--color-danger);margin-bottom:6px;">
          <?= icon_svg('x') ?> <?= te('Reject Proposal') ?>
        </div>
        <p style="font-size:13.5px;color:var(--color-text-secondary);margin:0 0 12px;">
          <?= te('Rejecting declines the proposal outright. No contract will be created and the requesting staff member will be notified with your reason.') ?>
        </p>
        <form method="POST" id="partnerRejectForm">
          <?= csrf_field() ?>
          <input type="hidden" name="post_action" value="partner_reject">
          <input type="hidden" name="proposal_id" value="<?= (int)$review_proposal['ProposalID'] ?>">
          <input type="hidden" name="request_version" value="<?= $rv_version ?>">
          <div class="form-group" style="margin-bottom:12px;">
            <label style="font-size:13.5px;font-weight:600;color:var(--color-danger);">
              <?= te('Reason') ?> <span class="req">*</span>
            </label>
            <textarea name="review_note" class="form-control" rows="3" style="font-size:13.5px;"
                      placeholder="<?= te('Explain why this proposal is rejected…') ?>" required></textarea>
          </div>
          <button type="submit" class="btn btn-danger"
                  style="width:100%;justify-content:center;"
                  data-confirm="<?= te('Reject this contract proposal? This cannot be undone.') ?>">
            <?= icon_svg('x') ?> <?= te('Reject Proposal') ?>
          </button>
        </form>
      </div>

    </div>
    <?php elseif (in_array($rv_status, ['PendingReview','Pending'], true)): ?>
    <div class="alert alert-info" style="margin-top:0;">
      <?= icon_svg('info') ?>
      <span><?= __('Your company has already responded (<strong>:decision</strong>). You will be notified when Vinamilk Admin completes its independent review.', ['decision' => e($rv_mine)]) ?></span>
    </div>
    <?php else: ?>
    <div class="alert alert-info" style="margin-top:0;">
      <?= icon_svg('info') ?>
      <span><?= __('This proposal is in status <strong>:status</strong>. No further action is needed from your side.', ['status' => e($rv_status)]) ?></span>
    </div>
    <?php endif; ?>

  </div>
</div>
<?php endif; ?>

<?php /* ============================================================
         PROPOSALS TABLE
         ============================================================ */ ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('file-plus') ?> <?= te('Contract Proposals') ?></span>
    <div style="display:flex;align-items:center;gap:12px;">
      <?php if ($pending_count > 0): ?>
      <span class="badge badge-pending"><?= te(':count awaiting review', ['count' => $pending_count]) ?></span>
      <?php endif; ?>
    </div>
  </div>

  <div class="table-toolbar" style="padding:10px 16px;">
    <form method="GET" style="display:contents;">
      <select name="pstatus" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Statuses') ?></option>
        <?php foreach ($allowed_pstatuses as $s): ?>
        <option value="<?= $s ?>" <?= $filter_pstatus === $s ? 'selected' : '' ?>><?= e(t_label('status.' . $s, $s)) ?></option>
        <?php endforeach; ?>
      </select>
      <?php if ($filter_pstatus): ?>
      <a href="<?= BASE_URL ?>/pages/partner_portal.php" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
    </form>
    <div class="toolbar-spacer"></div>
    <span style="font-size:13.5px;color:var(--color-text-muted);"><?= te(':count total', ['count' => count($all_proposals)]) ?></span>
  </div>

  <?php if (empty($all_proposals)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('file-plus') ?></div>
    <h3><?= te('No contract proposals yet') ?></h3>
    <p><?= te('Vinamilk will submit contract proposals to your company here for review.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th>
          <th><?= te('Proposal Title') ?></th>
          <th><?= te('Type') ?></th>
          <th><?= te('Est. Value') ?></th>
          <th><?= te('Submitted By') ?></th>
          <th><?= te('Submitted At') ?></th>
          <th><?= te('Decisions') ?></th>
          <th><?= te('Status') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($all_proposals as $p): ?>
        <?php
          $is_reviewing = (isset($_GET['review']) && (int)$_GET['review'] === (int)$p['ProposalID']);
          $p_mine   = $p['PartnerDecision'] ?? 'Pending';
          $p_admin  = $p['AdminDecision']   ?? 'Pending';
          $p_needs_review = in_array($p['Status'], ['PendingReview','Pending'], true) && $p_mine === 'Pending';
        ?>
        <tr <?= $is_reviewing ? 'style="background:var(--color-accent-soft,#eef2ff);"' : '' ?>>
          <td class="td-ref">
            <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>"><?= e($p['ProposalCode']) ?></a>
            <div class="td-meta">v<?= (int)($p['RequestVersion'] ?? 1) ?></div>
          </td>
          <td class="td-title">
            <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>" style="font-weight:600;"><?= e($p['ProposalTitle']) ?></a>
            <?php if ($p['Summary']): ?>
            <div class="td-meta"><?= e(mb_strimwidth($p['Summary'], 0, 60, '…')) ?></div>
            <?php endif; ?>
            <?php if ($p['Status'] === 'RevisionRequired' && ($p['RevisionNote'] ?? '')): ?>
            <div class="td-meta" style="color:var(--color-warning,#d97706);margin-top:2px;">
              <?= te('Revision') ?> (<?= e(ucfirst($p['RevisionRequestedBy'] ?? 'system')) ?>): <?= e(mb_strimwidth($p['RevisionNote'], 0, 55, '…')) ?>
            </div>
            <?php endif; ?>
          </td>
          <td class="td-meta"><?= e($p['TypeName']) ?></td>
          <td class="td-meta"><?= $p['EstimatedValue'] ? money($p['EstimatedValue'], $p['Currency']) : '—' ?></td>
          <td class="td-meta"><?= e($p['ProposerName']) ?></td>
          <td class="td-meta"><?= fmt_date($p['CreatedAt']) ?></td>
          <td>
            <div style="display:flex;flex-direction:column;gap:3px;font-size:13px;">
              <span><?= te('You:') ?> <?= party_decision_badge($p_mine) ?></span>
              <span><?= te('Admin:') ?> <?= party_decision_badge($p_admin) ?></span>
            </div>
          </td>
          <td><?= proposal_status_badge($p['Status']) ?></td>
          <td>
            <div style="display:flex;gap:5px;flex-wrap:wrap;">
              <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>"
                 class="btn btn-ghost btn-sm">
                <?= icon_svg('eye') ?> <?= te('Details') ?>
              </a>
              <?php if ($p_needs_review): ?>
              <a href="<?= BASE_URL ?>/pages/partner_portal.php?review=<?= (int)$p['ProposalID'] ?>"
                 class="btn btn-primary btn-sm">
                <?= icon_svg('eye') ?> <?= te('Review') ?>
              </a>
              <?php endif; ?>
              <?php if ($p['ContractID']): ?>
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$p['ContractID'] ?>"
                 class="btn btn-ghost btn-sm">
                <?= icon_svg('file-text') ?> <?= te('Contract') ?>
              </a>
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$p['ContractID'] ?>#signature"
                 class="btn btn-ghost btn-sm">
                <?= te('Signature') ?>
              </a>
              <?php endif; ?>
              <?php if (!$p_needs_review && !$p['ContractID']): ?>
              <span style="font-size:13px;color:var(--color-text-muted);">—</span>
              <?php endif; ?>
            </div>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php endif; ?>
</div>

<?php /* ============================================================
         COMPANY CONTRACTS SUMMARY
         ============================================================ */ ?>
<?php if (!empty($contracts_summary)): ?>
<div class="card">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('file-text') ?> <?= te('Our Contracts with Vinamilk') ?></span>
    <a href="<?= BASE_URL ?>/pages/contracts.php" class="btn btn-ghost btn-sm"><?= te('View all') ?> →</a>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th>
          <th><?= te('Contract Title') ?></th>
          <th><?= te('Type') ?></th>
          <th><?= te('Value') ?></th>
          <th><?= te('End Date') ?></th>
          <th><?= te('Status') ?></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($contracts_summary as $c): ?>
        <tr>
          <td class="td-ref"><?= e($c['ContractCode']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $c['ContractID'] ?>"
               style="font-weight:600;"><?= e(mb_strimwidth($c['ContractTitle'], 0, 50, '…')) ?></a>
          </td>
          <td class="td-meta"><?= e($c['TypeName']) ?></td>
          <td><?= money($c['ContractValue'], $c['Currency'] ?? 'VND') ?></td>
          <td class="td-meta">
            <?= $c['EndDate'] ? fmt_date($c['EndDate']) : '—' ?>
            <?php if ($c['EndDate'] && in_array($c['Status'], ['Active', 'Signed'], true)): ?>
            <?php $dl = (int)(new DateTime())->diff(new DateTime($c['EndDate']))->format('%r%a'); ?>
            <?php if ($dl >= 0 && $dl <= 60): ?>
            <div style="font-size:13px;color:<?= $dl <= 30 ? 'var(--color-danger)' : 'var(--color-warning)' ?>;font-weight:600;">
              <?= $dl ?> <?= te($dl !== 1 ? 'days left' : 'day left') ?>
            </div>
            <?php endif; ?>
            <?php endif; ?>
          </td>
          <td><?= status_badge($c['Status']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $c['ContractID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>

<script>
<?php if ($review_proposal): ?>
document.addEventListener('DOMContentLoaded', () => {
  const panel = document.querySelector('[style*="border:2px solid"]');
  if (panel) panel.scrollIntoView({ behavior: 'smooth', block: 'start' });
});
<?php endif; ?>
document.getElementById('reviseForm')?.addEventListener('submit', function(e) {
  const note = document.getElementById('revisionNote').value.trim();
  if (!note) {
    e.preventDefault();
    document.getElementById('revisionNote').classList.add('is-invalid');
    document.getElementById('revisionNote').focus();
  }
});
</script>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
