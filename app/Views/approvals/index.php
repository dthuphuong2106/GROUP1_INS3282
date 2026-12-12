<?php
/**
 * Approvals & Reviews View (MVC)
 * Variables provided by ApprovalController::index():
 *   $user, $pending_counterparties, $pending_proposals, $pending_reviews
 *   $pending_approvals, $act_approval, $history, $total_pending
 */
$page_title = __('Approvals & Reviews');
$active_nav = 'approvals';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Approvals & Reviews') ?></h1>
    <p><?= te('Review and approve contracts, partner companies, and contract proposals.') ?></p>
  </div>
</div>

<?php if ($total_pending > 0): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span><strong><?= $total_pending ?> <?= te($total_pending > 1 ? 'items' : 'item') ?></strong> <?= te('awaiting your action.') ?></span>
</div>
<?php elseif (empty($pending_reviews)): ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><?= te('No items pending your action at this time.') ?></span>
</div>
<?php endif; ?>

<?php /* ============================================================
         SECTION 1: PENDING COUNTERPARTIES (admin)
         ============================================================ */ ?>
<?php if (!empty($pending_counterparties)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('users') ?> <?= te('Pending Partner Companies') ?></span>
    <span class="badge badge-pending"><?= count($pending_counterparties) ?></span>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Code') ?></th><th><?= te('Company Name') ?></th><th><?= te('Type') ?></th><th><?= te('Tax Code') ?></th><th><?= te('Proposed By') ?></th><th><?= te('Date') ?></th><th><?= te('Actions') ?></th></tr>
      </thead>
      <tbody>
        <?php foreach ($pending_counterparties as $cp): ?>
        <tr>
          <td class="td-ref"><?= e($cp['CounterpartyCode']) ?></td>
          <td>
            <span style="font-weight:600;"><?= e($cp['CompanyName']) ?></span>
            <?php if ($cp['LegalRepresentative']): ?>
            <div class="td-meta"><?= te('Rep:') ?> <?= e($cp['LegalRepresentative']) ?></div>
            <?php endif; ?>
          </td>
          <td><?= e($cp['CounterpartyType']) ?></td>
          <td class="td-meta text-mono"><?= e($cp['TaxCode']) ?></td>
          <td class="td-meta"><?= e($cp['ProposerName'] ?? '—') ?></td>
          <td class="td-meta"><?= fmt_date($cp['ProposedAt']) ?></td>
          <td>
            <form method="POST" style="display:inline;">
              <?= csrf_field() ?>
              <input type="hidden" name="post_action"     value="approve_counterparty">
              <input type="hidden" name="counterparty_id" value="<?= $cp['CounterpartyID'] ?>">
              <button type="submit" class="btn btn-ghost btn-sm"
                      style="color:var(--color-success);border-color:var(--color-success);"
                      data-confirm="<?= te('Approve ":name" and activate their account?', ['name' => $cp['CompanyName']]) ?>">
                <?= icon_svg('check-circle') ?> <?= te('Approve') ?>
              </button>
            </form>
            <button type="button" class="btn btn-ghost btn-sm"
                    style="color:var(--color-danger);border-color:var(--color-danger);"
                    onclick="openCpRejectModal(<?= $cp['CounterpartyID'] ?>, '<?= e(addslashes($cp['CompanyName'])) ?>')">
              <?= icon_svg('x') ?> <?= te('Reject') ?>
            </button>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>

<?php /* ============================================================
         SECTION 2: PENDING CONTRACT PROPOSALS (admin)
         ============================================================ */ ?>
<?php if (!empty($pending_proposals)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('file-plus') ?> <?= te('Contract Proposals Awaiting Admin Review') ?></span>
    <span class="badge badge-review"><?= count($pending_proposals) ?></span>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Code') ?></th><th><?= te('Title') ?></th><th><?= te('Partner') ?></th><th><?= te('Type') ?></th><th><?= te('Est. Value') ?></th><th><?= te('Proposed By') ?></th><th><?= te('Partner Review') ?></th><th><?= te('Actions') ?></th></tr>
      </thead>
      <tbody>
        <?php foreach ($pending_proposals as $p): ?>
        <tr>
          <td class="td-ref">
            <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals&pstatus=PendingReview"
               style="color:var(--color-brand-blue);font-weight:600;">
              <?= e($p['ProposalCode']) ?>
            </a>
            <div class="td-meta">v<?= (int)($p['RequestVersion'] ?? 1) ?></div>
          </td>
          <td class="td-title">
            <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals&pstatus=PendingReview"
               style="font-weight:600;color:var(--color-text-primary);text-decoration:none;">
              <?= e($p['ProposalTitle']) ?>
            </a>
            <div class="td-meta"><?= e($p['DepartmentName']) ?></div>
          </td>
          <td><?= e($p['CounterpartyName']) ?></td>
          <td class="td-meta"><?= e($p['TypeName']) ?></td>
          <td class="td-meta"><?= $p['EstimatedValue'] ? money($p['EstimatedValue'], $p['Currency']) : '—' ?></td>
          <td class="td-meta"><?= e($p['ProposerName']) ?></td>
          <td class="td-meta">
            <?= party_decision_badge($p['PartnerDecision'] ?? 'Pending') ?>
            <?php if (!empty($p['PartnerReviewNote'])): ?>
              <div class="td-meta" style="margin-top:2px;"><?= e(mb_strimwidth($p['PartnerReviewNote'], 0, 40, '…')) ?></div>
            <?php endif; ?>
          </td>
          <td>
            <button type="button" class="btn btn-ghost btn-sm"
                    style="color:var(--color-success);border-color:var(--color-success);"
                    onclick="openProposalModal(<?= $p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'approve', <?= (int)($p['RequestVersion'] ?? 1) ?>)">
              <?= icon_svg('check-circle') ?> <?= te('Approve') ?>
            </button>
            <button type="button" class="btn btn-ghost btn-sm"
                    style="color:var(--color-danger);border-color:var(--color-danger);"
                    onclick="openProposalModal(<?= $p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'reject', <?= (int)($p['RequestVersion'] ?? 1) ?>)">
              <?= icon_svg('x') ?> <?= te('Reject') ?>
            </button>
            <button type="button" class="btn btn-ghost btn-sm"
                    onclick="openProposalModal(<?= $p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'revision', <?= (int)($p['RequestVersion'] ?? 1) ?>)">
              <?= te('Request Revision') ?>
            </button>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>

<?php /* ============================================================
         SECTION 3: PENDING LEGAL REVIEWS
         ============================================================ */ ?>
<?php if (!empty($pending_reviews)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('eye') ?> <?= te('Pending Legal Reviews') ?></span>
    <span class="badge badge-review"><?= count($pending_reviews) ?></span>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Contract') ?></th><th><?= te('Counterparty') ?></th><th><?= te('Reviewer') ?></th><th><?= te('Submitted') ?></th><th><?= te('Actions') ?></th></tr>
      </thead>
      <tbody>
        <?php foreach ($pending_reviews as $rv): ?>
        <tr>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $rv['ContractID'] ?>"
               style="font-weight:600;"><?= e($rv['ContractCode']) ?></a>
            <div class="td-meta">
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $rv['ContractID'] ?>"
                 style="color:var(--color-text-secondary);text-decoration:none;">
                <?= e($rv['ContractTitle']) ?>
              </a>
            </div>
          </td>
          <td><?= e($rv['CounterpartyName']) ?></td>
          <td><?= e($rv['ReviewerName']) ?></td>
          <td class="td-meta"><?= fmt_datetime($rv['SubmittedAt']) ?></td>
          <td>
            <?php $can_review = ($user['role'] === 'admin' || (int)$rv['ReviewerAccountID'] === (int)$user['account_id']); ?>
            <?php if ($can_review): ?>
            <button type="button" class="btn btn-primary btn-sm"
                    onclick="openReviewModal(<?= $rv['ReviewID'] ?>, '<?= e(addslashes($rv['ContractCode'])) ?>', '<?= e(addslashes($rv['ContractTitle'])) ?>')">
              <?= icon_svg('edit') ?> <?= te('Complete Review') ?>
            </button>
            <?php endif; ?>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $rv['ContractID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>

<?php /* ============================================================
         SECTION 4: PENDING APPROVALS (admin only)
         ============================================================ */ ?>
<?php if ($user['role'] === 'admin'): ?>

<?php if ($act_approval): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('check-circle') ?> <?= te('Approval Decision') ?> — <?= e($act_approval['ContractCode']) ?></span>
    <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $act_approval['ContractID'] ?>"
       class="btn btn-ghost btn-sm" target="_blank">
      <?= icon_svg('eye') ?> <?= te('View Full Contract') ?>
    </a>
  </div>
  <div class="card-body" style="padding:24px;">
    <div class="detail-grid" style="margin-bottom:20px;">
      <div class="detail-item">
        <div class="detail-label"><?= te('Contract') ?></div>
        <div class="detail-value">
          <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $act_approval['ContractID'] ?>"
             style="font-weight:600;color:var(--color-brand-blue);">
            <?= e($act_approval['ContractCode']) ?>
          </a>
          — <?= e($act_approval['ContractTitle']) ?>
        </div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Counterparty') ?></div>
        <div class="detail-value"><?= e($act_approval['CounterpartyName']) ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Contract Owner') ?></div>
        <div class="detail-value"><?= e($act_approval['OwnerName']) ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Contract Value') ?></div>
        <div class="detail-value"><?= money($act_approval['ContractValue'], $act_approval['Currency'] ?? 'VND') ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('Start Date') ?></div>
        <div class="detail-value"><?= fmt_date($act_approval['StartDate']) ?></div>
      </div>
      <div class="detail-item">
        <div class="detail-label"><?= te('End Date') ?></div>
        <div class="detail-value"><?= fmt_date($act_approval['EndDate']) ?></div>
      </div>
    </div>
    <form method="POST" action="<?= BASE_URL ?>/pages/approvals.php" id="approvalForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" value="decide_approval">
      <input type="hidden" name="approval_id" value="<?= $act_approval['ApprovalID'] ?>">
      <div class="form-group" style="margin-bottom:16px;">
        <label style="font-weight:600;display:block;margin-bottom:8px;"><?= te('Decision') ?> <span class="req">*</span></label>
        <div style="display:flex;gap:20px;flex-wrap:wrap;">
          <label style="display:flex;align-items:center;gap:8px;cursor:pointer;font-weight:500;">
            <input type="radio" name="approval_action" value="Approved" style="accent-color:var(--color-success);">
            <span style="color:var(--color-success);"><?= icon_svg('check-circle') ?> <?= te('Approve') ?></span>
          </label>
          <label style="display:flex;align-items:center;gap:8px;cursor:pointer;font-weight:500;">
            <input type="radio" name="approval_action" value="RevisionRequired" style="accent-color:#d97706;">
            <span style="color:#b45309;"><?= icon_svg('edit') ?> <?= te('Request Modifications') ?></span>
          </label>
          <label style="display:flex;align-items:center;gap:8px;cursor:pointer;font-weight:500;">
            <input type="radio" name="approval_action" value="Rejected" style="accent-color:var(--color-danger);">
            <span style="color:var(--color-danger);"><?= icon_svg('x') ?> <?= te('Reject') ?></span>
          </label>
        </div>
      </div>
      <div class="form-group" id="approvalSectionsGroup" style="margin-bottom:16px;display:none;">
        <label for="revision_sections"><?= te('Clauses / sections affected') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(optional)') ?></span></label>
        <textarea id="revision_sections" name="revision_sections" class="form-control" rows="2"
                  placeholder="<?= te('e.g. Article 5 – Payment Terms; Appendix B') ?>"></textarea>
      </div>
      <div class="form-group" style="margin-bottom:20px;">
        <label for="comments"><?= te('Comments') ?> <span style="color:var(--color-text-muted);font-weight:400;"><?= te('(required for Reject / Request Modifications)') ?></span></label>
        <textarea id="comments" name="comments" class="form-control" rows="3"
                  placeholder="<?= te('Enter approval notes or revision requirements…') ?>"></textarea>
      </div>
      <div style="display:flex;justify-content:flex-end;gap:10px;">
        <a href="<?= BASE_URL ?>/pages/approvals.php" class="btn btn-ghost"><?= te('Cancel') ?></a>
        <button type="submit" class="btn btn-primary"><?= te('Submit Decision') ?></button>
      </div>
    </form>
    <script>
    (function () {
      const form = document.getElementById('approvalForm');
      if (!form) return;
      const radios = form.querySelectorAll('input[name="approval_action"]');
      const sectionsGroup = document.getElementById('approvalSectionsGroup');
      const comments = form.querySelector('#comments');
      const submit = form.querySelector('button[type="submit"]');
      function sync() {
        const v = form.querySelector('input[name="approval_action"]:checked');
        sectionsGroup.style.display = (v && v.value === 'RevisionRequired') ? 'block' : 'none';
      }
      radios.forEach(function (r) { r.addEventListener('change', sync); });
      form.addEventListener('submit', function (e) {
        const v = form.querySelector('input[name="approval_action"]:checked');
        if (!v) { e.preventDefault(); alert(<?= json_encode(__('Please select a decision.')) ?>); return; }
        if (v.value !== 'Approved' && comments.value.trim() === '') {
          e.preventDefault();
          comments.classList.add('is-invalid');
          comments.focus();
          return;
        }
        if (submit) submit.disabled = true;
      });
    })();
    </script>
  </div>
</div>
<?php endif; ?>

<?php if (!empty($pending_approvals)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('check-circle') ?> <?= te('Pending Approval Queue') ?></span>
    <span class="badge badge-pending"><?= count($pending_approvals) ?></span>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Contract') ?></th><th><?= te('Counterparty') ?></th><th><?= te('Value') ?></th><th><?= te('Level') ?></th><th><?= te('Submitted') ?></th><th></th></tr>
      </thead>
      <tbody>
        <?php foreach ($pending_approvals as $ap): ?>
        <tr>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $ap['ContractID'] ?>"
               style="font-weight:600;"><?= e($ap['ContractCode']) ?></a>
            <div class="td-meta">
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $ap['ContractID'] ?>"
                 style="color:var(--color-text-secondary);text-decoration:none;">
                <?= e($ap['ContractTitle']) ?>
              </a>
            </div>
          </td>
          <td><?= e($ap['CounterpartyName']) ?></td>
          <td class="td-meta"><?= money($ap['ContractValue'], $ap['Currency'] ?? 'VND') ?></td>
          <td class="text-center"><?= $ap['ApprovalLevel'] ?></td>
          <td class="td-meta"><?= fmt_datetime($ap['SubmittedAt']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $ap['ContractID'] ?>"
               class="btn btn-ghost btn-sm"><?= icon_svg('eye') ?> <?= te('View') ?></a>
            <a href="<?= BASE_URL ?>/pages/approvals.php?act=<?= $ap['ApprovalID'] ?>"
               class="btn btn-primary btn-sm"><?= icon_svg('check-circle') ?> <?= te('Decide') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php elseif (empty($act_approval)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-body" style="text-align:center;padding:32px;color:var(--color-text-muted);">
    <?= icon_svg('check-circle') ?> <?= te('No contracts pending your approval.') ?>
  </div>
</div>
<?php endif; ?>

<!-- Approval history -->
<?php if (!empty($history)): ?>
<div class="card" style="margin-bottom:20px;">
  <div class="card-header">
    <span class="card-title"><?= te('Recent Approval History') ?></span>
    <span style="font-size:13.5px;color:var(--color-text-muted);"><?= te('Last 20 decisions') ?></span>
  </div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Contract') ?></th><th><?= te('Decision') ?></th><th><?= te('Approver') ?></th><th><?= te('Comments') ?></th><th><?= te('Date') ?></th></tr>
      </thead>
      <tbody>
        <?php foreach ($history as $h): ?>
        <tr>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $h['ContractID'] ?>"
               style="font-weight:600;"><?= e($h['ContractCode']) ?></a>
            <div class="td-meta">
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $h['ContractID'] ?>"
                 style="color:var(--color-text-secondary);text-decoration:none;">
                <?= e($h['ContractTitle']) ?>
              </a>
            </div>
          </td>
          <td><?= status_badge($h['ApprovalStatus']) ?></td>
          <td><?= e($h['ApproverName']) ?></td>
          <td style="font-size:13.5px;"><?= e(mb_strimwidth($h['Comments'] ?? '—', 0, 60, '…')) ?></td>
          <td class="td-meta"><?= fmt_datetime($h['ApprovedAt']) ?></td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>

<?php else: /* Non-admin: show their own review history */ ?>
<?php
$my_review_history = db_query(
    "SELECT r.*, c.ContractCode, c.ContractTitle, cp.CompanyName AS CounterpartyName
     FROM Review r
     JOIN Contract c ON c.ContractID=r.ContractID
     JOIN Counterparty cp ON cp.CounterpartyID=c.CounterpartyID
     WHERE r.ReviewerAccountID=? AND r.ReviewStatus!='Pending'
     ORDER BY r.ReviewedAt DESC LIMIT 10",
    [$user['account_id']]
)->fetchAll();
?>
<?php if (!empty($my_review_history)): ?>
<div class="card">
  <div class="card-header"><span class="card-title"><?= te('My Review History') ?></span></div>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th><?= te('Contract') ?></th><th><?= te('Counterparty') ?></th><th><?= te('Decision') ?></th><th><?= te('Comments') ?></th><th><?= te('Reviewed At') ?></th></tr>
      </thead>
      <tbody>
        <?php foreach ($my_review_history as $rv): ?>
        <tr>
          <td>
            <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $rv['ContractID'] ?>"
               style="font-weight:600;"><?= e($rv['ContractCode']) ?></a>
            <div class="td-meta">
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= $rv['ContractID'] ?>"
                 style="color:var(--color-text-secondary);text-decoration:none;">
                <?= e($rv['ContractTitle']) ?>
              </a>
            </div>
          </td>
          <td><?= e($rv['CounterpartyName']) ?></td>
          <td><?= status_badge($rv['ReviewStatus']) ?></td>
          <td style="font-size:13.5px;"><?= e(mb_strimwidth($rv['Comments'] ?? '—', 0, 60, '…')) ?></td>
          <td class="td-meta"><?= fmt_datetime($rv['ReviewedAt']) ?></td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
<?php endif; ?>
<?php endif; ?>

<?php /* ============================================================
         MODALS
         ============================================================ */ ?>

<!-- Review completion modal -->
<div id="reviewModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Complete Legal Review') ?></h3>
      <p id="reviewModalSub" class="modal-sub"></p>
    </div>
    <form method="POST" id="reviewModalForm">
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
            <span style="color:#b45309;font-weight:500;"><?= icon_svg('alert-circle') ?> <?= te('Revision Required — return to staff for corrections') ?></span>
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

<!-- Counterparty rejection modal -->
<div id="cpRejectModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true" style="width:480px;">
    <div class="modal-header">
      <h3 class="modal-title"><?= te('Reject Partner Company') ?></h3>
      <p id="cpRejectModalName" class="modal-sub"></p>
    </div>
    <form method="POST" id="cpRejectForm">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action"     value="reject_counterparty">
      <input type="hidden" name="counterparty_id" id="cpRejectId" value="">
      <div class="form-group" style="margin-bottom:20px;">
        <label for="cp_rejection_reason"><?= te('Rejection Reason') ?> <span class="req">*</span></label>
        <textarea id="cp_rejection_reason" name="rejection_reason" class="form-control" rows="3"
                  placeholder="<?= te('Explain why this partner company is being rejected…') ?>" required></textarea>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeCpRejectModal()"><?= te('Cancel') ?></button>
        <button type="submit" class="btn btn-danger">
          <?= te('Confirm Rejection') ?>
        </button>
      </div>
    </form>
  </div>
</div>

<!-- Proposal approve/reject modal -->
<div id="proposalModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 id="proposalModalTitle" class="modal-title"></h3>
      <p id="proposalModalSub" class="modal-sub"></p>
    </div>
    <form method="POST" id="proposalModalForm" action="<?= BASE_URL ?>/pages/requests.php?tab=proposals">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" id="proposalPostAction" value="">
      <input type="hidden" name="proposal_id" id="proposalModalId" value="">
      <input type="hidden" name="request_version" id="proposalVersion" value="1">
      <div class="form-group" style="margin-bottom:20px;">
        <label for="proposal_admin_note"><?= te('Review Note') ?></label>
        <textarea id="proposal_admin_note" name="admin_note" class="form-control" rows="3"
                  placeholder="<?= te('Optional note to the proposing staff member…') ?>"></textarea>
        <span id="proposalNoteHint" style="display:none;font-size:13.5px;color:var(--color-danger);margin-top:4px;">
          <?= te('A note is required when rejecting.') ?>
        </span>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeProposalModal()"><?= te('Cancel') ?></button>
        <button type="submit" id="proposalSubmitBtn" class="btn btn-primary"><?= te('Submit') ?></button>
      </div>
    </form>
  </div>
</div>

<script>
/* Review modal */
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
  const comments = document.getElementById('review_comments').value.trim();
  if (sel.value !== 'Approved' && !comments) {
    e.preventDefault();
    document.getElementById('review_comments').classList.add('is-invalid');
    document.getElementById('review_comments').focus();
  }
});
/* Counterparty reject modal */
function openCpRejectModal(cpId, cpName) {
  document.getElementById('cpRejectId').value = cpId;
  document.getElementById('cpRejectModalName').textContent = <?= json_encode(__('Company:')) ?> + ' ' + cpName;
  document.getElementById('cp_rejection_reason').value = '';
  document.getElementById('cpRejectModal').style.display = 'flex';
}
function closeCpRejectModal() { document.getElementById('cpRejectModal').style.display = 'none'; }
document.getElementById('cpRejectModal').addEventListener('click', e => {
  if (e.target === document.getElementById('cpRejectModal')) closeCpRejectModal();
});
/* Proposal modal */
function openProposalModal(propId, propTitle, mode, version) {
  var action = mode === 'approve' ? 'admin_approve' : (mode === 'revision' ? 'admin_revision' : 'admin_reject');
  var title  = mode === 'approve' ? <?= json_encode(__('Approve Contract Proposal')) ?>
             : (mode === 'revision' ? <?= json_encode(__('Request Revision on Contract Proposal')) ?> : <?= json_encode(__('Reject Contract Proposal')) ?>);
  var needsNote = mode !== 'approve';
  document.getElementById('proposalModalId').value    = propId;
  document.getElementById('proposalPostAction').value = action;
  document.getElementById('proposalVersion').value    = version || 1;
  document.getElementById('proposalModalTitle').textContent = title;
  document.getElementById('proposalModalSub').textContent   = <?= json_encode(__('Proposal:')) ?> + ' ' + propTitle;
  document.getElementById('proposalNoteHint').style.display = needsNote ? '' : 'none';
  document.getElementById('proposal_admin_note').required   = needsNote;
  document.getElementById('proposalSubmitBtn').textContent  = mode === 'approve' ? <?= json_encode(__('Approve')) ?>
             : (mode === 'revision' ? <?= json_encode(__('Request Revision')) ?> : <?= json_encode(__('Reject')) ?>);
  document.getElementById('proposalSubmitBtn').style.background  = mode === 'approve' ? '' : 'var(--color-danger)';
  document.getElementById('proposalSubmitBtn').style.borderColor = mode === 'approve' ? '' : 'var(--color-danger)';
  document.getElementById('proposal_admin_note').value = '';
  document.getElementById('proposalModal').style.display = 'flex';
}
function closeProposalModal() { document.getElementById('proposalModal').style.display = 'none'; }
document.getElementById('proposalModal').addEventListener('click', e => {
  if (e.target === document.getElementById('proposalModal')) closeProposalModal();
});
</script>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
