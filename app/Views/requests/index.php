<?php
/**
 * Requests Index View (MVC)
 * Variables provided by RequestController::index():
 *   $user, $tab, $proposals_enabled
 *   $proposals, $pending_admin, $prop_status_filter, $prop_allowed, $show_form
 *   $req_result, $req_q, $req_st, $req_type, $req_page, $req_allowed_st, $req_allowed_type
 *   $contract_types, $departments, $counterparties
 *   $errors, $old
 */
$page_title = __('Contract Requests');
$active_nav = 'requests';
include __DIR__ . '/../../../includes/layout_head.php';
?>

<div class="page-header">
  <div class="page-header-title">
    <h1><?= te('Contract Requests') ?></h1>
    <p><?= te('Manage contract proposals and workflow requests.') ?></p>
  </div>
  <?php if ($user['role'] === 'staff' && !$show_form && $proposals_enabled): ?>
  <div class="page-header-actions">
    <a href="<?= BASE_URL ?>/pages/requests.php?new=1&tab=proposals" class="btn btn-primary">
      <?= icon_svg('plus') ?> <?= te('New Contract Proposal') ?>
    </a>
  </div>
  <?php endif; ?>
</div>

<?php if (!$proposals_enabled): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <strong><?= te('Database migration required.') ?></strong>
    <?= __('The Contract Proposals feature needs the <code>ContractProposal</code> table. Please run <code>database/vinamilk_clm_migration_001.sql</code> in phpMyAdmin, then reload this page.') ?>
  </span>
</div>
<?php endif; ?>

<?php if ($pending_admin > 0 && $user['role'] === 'admin'): ?>
<div class="alert alert-warning" style="margin-bottom:16px;">
  <?= icon_svg('alert-circle') ?>
  <span>
    <strong><?= $pending_admin ?> <?= te($pending_admin > 1 ? 'proposals' : 'proposal') ?></strong>
    <?= te('awaiting Admin review. Partner and Admin reviews run independently and in parallel.') ?>
    <a href="?tab=proposals&pstatus=PendingReview" style="font-weight:600;"><?= te('Review now →') ?></a>
  </span>
</div>
<?php endif; ?>

<?php /* ============================================================
         NEW PROPOSAL FORM
         ============================================================ */ ?>
<?php if ($show_form && $user['role'] === 'staff' && $proposals_enabled): ?>
<?php if (!empty($errors)): ?>
<div class="alert alert-danger">
  <?= icon_svg('alert-circle') ?>
  <span><?= isset($errors[0]) ? e($errors[0]) : te('Please correct the errors below.') ?></span>
</div>
<?php endif; ?>
<div class="alert alert-info" style="margin-bottom:16px;">
  <?= icon_svg('info') ?>
  <span><strong><?= te('Workflow') ?>:</strong> <?= __('Submit proposal → Partner and Vinamilk Admin review it <em>in parallel</em> → when both approve, the Official Contract is created automatically and digital signing starts. If either requests changes, you will be asked to edit and resubmit.') ?></span>
</div>

<div class="card" style="margin-bottom:24px;">
  <div class="card-header">
    <span class="card-title"><?= icon_svg('file-plus') ?> <?= $edit_proposal ? te('Edit & Resubmit Proposal') : te('New Contract Proposal') ?></span>
    <?php if ($edit_proposal): ?>
    <span class="badge badge-pending"><?= te('Version') ?> v<?= (int)($edit_proposal['RequestVersion'] ?? 1) ?></span>
    <?php endif; ?>
  </div>
  <?php if ($edit_proposal && ($edit_proposal['RevisionNote'] ?? '')): ?>
  <div class="alert alert-warning" style="margin:16px 28px 0;">
    <span><strong><?= te('Revision requested') ?><?= $edit_proposal['RevisionRequestedBy'] ? ' ' . te('by') . ' ' . e(ucfirst($edit_proposal['RevisionRequestedBy'])) : '' ?>:</strong>
    <?= e($edit_proposal['RevisionNote']) ?></span>
  </div>
  <?php endif; ?>
  <form method="POST" enctype="multipart/form-data" action="<?= BASE_URL ?>/pages/requests.php?tab=proposals" novalidate>
    <?= csrf_field() ?>
    <input type="hidden" name="post_action" value="<?= $edit_proposal ? 'resubmit_proposal' : 'create_proposal' ?>">
    <?php if ($edit_proposal): ?>
    <input type="hidden" name="proposal_id" value="<?= (int)$edit_proposal['ProposalID'] ?>">
    <input type="hidden" name="request_version" value="<?= (int)($edit_proposal['RequestVersion'] ?? 1) ?>">
    <?php endif; ?>
    <div class="card-body" style="padding:28px;">
      <div class="form-grid">

        <div class="form-group span-2">
          <label for="ProposalTitle"><?= te('Proposal Title') ?> <span class="req">*</span></label>
          <input type="text" id="ProposalTitle" name="ProposalTitle" maxlength="200"
                 class="form-control <?= isset($errors['ProposalTitle']) ? 'is-invalid' : '' ?>"
                 value="<?= e($old['ProposalTitle'] ?? '') ?>"
                 placeholder="<?= te('e.g., Supply Agreement for Raw Materials Q1 2027') ?>">
          <?php if (isset($errors['ProposalTitle'])): ?><span class="form-error visible"><?= e($errors['ProposalTitle']) ?></span><?php endif; ?>
        </div>

        <div class="form-group">
          <label for="ContractTypeID"><?= te('Contract Type') ?> <span class="req">*</span></label>
          <select id="ContractTypeID" name="ContractTypeID"
                  class="form-control <?= isset($errors['ContractTypeID']) ? 'is-invalid' : '' ?>">
            <option value=""><?= te('Select type…') ?></option>
            <?php foreach ($contract_types as $ct): ?>
            <option value="<?= $ct['ContractTypeID'] ?>"
                    <?= (int)($old['ContractTypeID'] ?? 0) === (int)$ct['ContractTypeID'] ? 'selected' : '' ?>>
              <?= e($ct['TypeName']) ?>
            </option>
            <?php endforeach; ?>
          </select>
          <?php if (isset($errors['ContractTypeID'])): ?><span class="form-error visible"><?= e($errors['ContractTypeID']) ?></span><?php endif; ?>
        </div>

        <div class="form-group">
          <label for="DepartmentID"><?= te('Department') ?> <span class="req">*</span></label>
          <select id="DepartmentID" name="DepartmentID"
                  class="form-control <?= isset($errors['DepartmentID']) ? 'is-invalid' : '' ?>">
            <option value=""><?= te('Select department…') ?></option>
            <?php foreach ($departments as $dep): ?>
            <option value="<?= $dep['DepartmentID'] ?>"
                    <?= (int)($old['DepartmentID'] ?? 0) === (int)$dep['DepartmentID'] ? 'selected' : '' ?>>
              <?= e($dep['DepartmentName']) ?>
            </option>
            <?php endforeach; ?>
          </select>
          <?php if (isset($errors['DepartmentID'])): ?><span class="form-error visible"><?= e($errors['DepartmentID']) ?></span><?php endif; ?>
        </div>

        <div class="form-group span-2">
          <label for="CounterpartyID"><?= te('Partner Company') ?> <span class="req">*</span></label>
          <select id="CounterpartyID" name="CounterpartyID"
                  class="form-control <?= isset($errors['CounterpartyID']) ? 'is-invalid' : '' ?>">
            <option value=""><?= te('Select partner company…') ?></option>
            <?php foreach ($counterparties as $cp): ?>
            <option value="<?= $cp['CounterpartyID'] ?>"
                    <?= (int)($old['CounterpartyID'] ?? 0) === (int)$cp['CounterpartyID'] ? 'selected' : '' ?>>
              [<?= e($cp['CounterpartyCode']) ?>] <?= e($cp['CompanyName']) ?>
            </option>
            <?php endforeach; ?>
          </select>
          <span class="form-hint"><?= te('Only Active companies listed.') ?> <a href="<?= BASE_URL ?>/pages/create_counterparty.php"><?= te('Register new →') ?></a></span>
          <?php if (isset($errors['CounterpartyID'])): ?><span class="form-error visible"><?= e($errors['CounterpartyID']) ?></span><?php endif; ?>
        </div>

        <div class="form-group span-2">
          <label for="Summary"><?= te('Business Purpose') ?> <span class="req">*</span></label>
          <textarea id="Summary" name="Summary" rows="3"
                    class="form-control <?= isset($errors['Summary']) ? 'is-invalid' : '' ?>"
                    placeholder="<?= te('Describe the purpose and key deliverables…') ?>"><?= e($old['Summary'] ?? '') ?></textarea>
          <?php if (isset($errors['Summary'])): ?><span class="form-error visible"><?= e($errors['Summary']) ?></span><?php endif; ?>
        </div>

        <div class="form-group">
          <label for="ProposedStartDate"><?= te('Proposed Start Date') ?> <span style="font-weight:400;color:var(--color-text-muted);"><?= te('(optional)') ?></span></label>
          <input type="date" id="ProposedStartDate" name="ProposedStartDate" class="form-control"
                 value="<?= e($old['ProposedStartDate'] ?? '') ?>">
        </div>

        <div class="form-group">
          <label for="ProposedEndDate"><?= te('Proposed End Date') ?> <span style="font-weight:400;color:var(--color-text-muted);"><?= te('(optional)') ?></span></label>
          <input type="date" id="ProposedEndDate" name="ProposedEndDate"
                 class="form-control <?= isset($errors['ProposedEndDate']) ? 'is-invalid' : '' ?>"
                 value="<?= e($old['ProposedEndDate'] ?? '') ?>">
          <?php if (isset($errors['ProposedEndDate'])): ?><span class="form-error visible"><?= e($errors['ProposedEndDate']) ?></span><?php endif; ?>
        </div>

        <div class="form-group">
          <label for="EstimatedValue"><?= te('Estimated Value') ?> <span style="font-weight:400;color:var(--color-text-muted);"><?= te('(optional)') ?></span></label>
          <div class="input-group">
            <span class="input-prefix">
              <select name="Currency" style="border:none;background:transparent;font-size:13.5px;font-weight:600;color:var(--color-text-secondary);cursor:pointer;padding:0;font-family:var(--font-sans);">
                <option value="VND" <?= ($old['Currency'] ?? 'VND') === 'VND' ? 'selected' : '' ?>>VND</option>
                <option value="USD" <?= ($old['Currency'] ?? '') === 'USD'    ? 'selected' : '' ?>>USD</option>
              </select>
            </span>
            <input type="number" id="EstimatedValue" name="EstimatedValue" min="0" step="1" placeholder="0"
                   class="form-control <?= isset($errors['EstimatedValue']) ? 'is-invalid' : '' ?>"
                   value="<?= e($old['EstimatedValue'] ?? '') ?>">
          </div>
          <?php if (isset($errors['EstimatedValue'])): ?><span class="form-error visible"><?= e($errors['EstimatedValue']) ?></span><?php endif; ?>
        <?php $proposalFiles = true; require __DIR__ . '/../staff_files.php'; unset($proposalFiles); ?>
        </div>

      </div>
    </div>
    <div class="card-footer" style="display:flex;justify-content:flex-end;gap:10px;">
      <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals" class="btn btn-ghost"><?= te('Cancel') ?></a>
      <button type="submit" class="btn btn-primary">
        <?= icon_svg('check-circle') ?> <?= $edit_proposal ? te('Resubmit as New Version') : te('Submit Proposal') ?>
      </button>
    </div>
  </form>
</div>
<?php endif; ?>

<?php /* TABS */ ?>
<div class="tabs">
  <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals"
     class="tab <?= $tab !== 'workflow' ? 'active' : '' ?>">
    <?= te('Contract Proposals') ?>
    <?php $awaiting = array_filter($proposals, fn($p) => in_array($p['Status'], ['PendingReview','Pending','PartnerApproved','RevisionRequired'])); ?>
    <?php if ($user['role'] === 'admin' && $pending_admin > 0): ?>
    <span class="tab-count"><?= $pending_admin ?></span>
    <?php elseif ($user['role'] === 'staff' && count($awaiting) > 0): ?>
    <span class="tab-count"><?= count($awaiting) ?></span>
    <?php endif; ?>
  </a>
  <a href="<?= BASE_URL ?>/pages/requests.php?tab=workflow"
     class="tab <?= $tab === 'workflow' ? 'active' : '' ?>">
    <?= te('Workflow Requests') ?>
  </a>
</div>

<?php /* ============================================================
         TAB: PROPOSALS
         ============================================================ */ ?>
<?php if ($tab !== 'workflow'): ?>
<div class="card">
  <div class="table-toolbar" style="padding:12px 16px;">
    <form method="GET" style="display:contents;">
      <input type="hidden" name="tab" value="proposals">
      <select name="pstatus" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Statuses') ?></option>
        <?php foreach ($prop_allowed as $s): ?>
        <option value="<?= $s ?>" <?= $prop_status_filter === $s ? 'selected' : '' ?>><?= e(t_label('status.' . $s, $s)) ?></option>
        <?php endforeach; ?>
      </select>
      <?php if ($prop_status_filter): ?>
      <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
    </form>
    <div class="toolbar-spacer"></div>
    <span style="font-size:13.5px;color:var(--color-text-muted);"><?= count($proposals) ?> <?= te(count($proposals) === 1 ? 'proposal' : 'proposals') ?></span>
  </div>

  <?php if (empty($proposals)): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('file-plus') ?></div>
    <h3><?= $prop_status_filter ? te('No matching proposals') : te('No contract proposals yet') ?></h3>
    <p><?= $proposals_enabled ? te('Submit a proposal to start the approval workflow.') : te('Run the database migration to enable proposals.') ?></p>
    <?php if ($proposals_enabled && $user['role'] === 'staff'): ?>
    <a href="<?= BASE_URL ?>/pages/requests.php?new=1&tab=proposals" class="btn btn-primary btn-sm">
      <?= icon_svg('plus') ?> <?= te('New Proposal') ?>
    </a>
    <?php endif; ?>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr>
          <th><?= te('Code') ?></th><th><?= te('Title') ?></th><th><?= te('Partner Company') ?></th><th><?= te('Type') ?></th>
          <th><?= te('Est. Value') ?></th><th><?= te('By') ?></th><th><?= te('Date') ?></th><th><?= te('Admin / Partner Review') ?></th><th><?= te('Status') ?></th><th></th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($proposals as $p): ?>
        <?php
          $p_ver       = (int)($p['RequestVersion'] ?? 1);
          $p_admin_dec = $p['AdminDecision']   ?? 'Pending';
          $p_part_dec  = $p['PartnerDecision'] ?? 'Pending';
          $p_status    = $p['Status'];
          $is_proposer = ($user['role'] === 'staff' && (string)$p['ProposedByStaffID'] === (string)$user['staff_id']);
          $can_withdraw = in_array($p_status, ['PendingReview','Pending','PartnerApproved'], true)
                          && $p_admin_dec === 'Pending' && !$p['ContractID']
                          && ($is_proposer || $user['role'] === 'admin');
        ?>
        <tr>
          <td class="td-ref">
            <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>"><?= e($p['ProposalCode']) ?></a>
            <div class="td-meta">v<?= $p_ver ?></div>
          </td>
          <td class="td-title">
            <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>" style="font-weight:600;"><?= e($p['ProposalTitle']) ?></a>
            <?php if ($p['Summary']): ?><div class="td-meta"><?= e(mb_strimwidth($p['Summary'], 0, 55, '…')) ?></div><?php endif; ?>
          </td>
          <td><?= e($p['CounterpartyName']) ?></td>
          <td class="td-meta"><?= e($p['TypeName']) ?></td>
          <td class="td-meta"><?= $p['EstimatedValue'] ? money($p['EstimatedValue'], $p['Currency']) : '—' ?></td>
          <td class="td-meta"><?= e($p['ProposerName']) ?></td>
          <td class="td-meta"><?= fmt_date($p['CreatedAt']) ?></td>
          <td>
            <div style="display:flex;flex-direction:column;gap:3px;font-size:13px;">
              <span><?= te('Admin') ?>: <?= party_decision_badge($p_admin_dec) ?></span>
              <span><?= te('Partner') ?>: <?= party_decision_badge($p_part_dec) ?></span>
            </div>
          </td>
          <td><?= proposal_badge($p_status) ?></td>
          <td>
            <div style="display:flex;gap:5px;flex-wrap:wrap;">
              <a href="<?= BASE_URL ?>/pages/proposal_detail.php?id=<?= (int)$p['ProposalID'] ?>"
                 class="btn btn-ghost btn-sm">
                <?= icon_svg('eye') ?> <?= te('Open') ?>
              </a>
              <?php if ($user['role'] === 'admin' && $p_status === 'PendingReview' && $p_admin_dec === 'Pending'): ?>
              <button type="button" class="btn btn-ghost btn-sm"
                      style="color:var(--color-success);border-color:var(--color-success);"
                      onclick="openAdminModal(<?= (int)$p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'approve', <?= $p_ver ?>)">
                ✓ <?= te('Approve') ?>
              </button>
              <button type="button" class="btn btn-ghost btn-sm"
                      onclick="openAdminModal(<?= (int)$p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'revision', <?= $p_ver ?>)">
                <?= te('Request Revision') ?>
              </button>
              <button type="button" class="btn btn-ghost btn-sm"
                      style="color:var(--color-danger);border-color:var(--color-danger);"
                      onclick="openAdminModal(<?= (int)$p['ProposalID'] ?>, '<?= e(addslashes($p['ProposalTitle'])) ?>', 'reject', <?= $p_ver ?>)">
                ✗ <?= te('Reject') ?>
              </button>
              <?php endif; ?>

              <?php if ($p_status === 'RevisionRequired' && $is_proposer && !$p['ContractID']): ?>
              <a href="<?= BASE_URL ?>/pages/requests.php?tab=proposals&edit=<?= (int)$p['ProposalID'] ?>"
                 class="btn btn-primary btn-sm"><?= te('Edit & Resubmit') ?></a>
              <?php endif; ?>

              <?php if ($p_status === 'FullyApproved' && !$p['ContractID'] && ($is_proposer || $user['role'] === 'admin')): ?>
              <form method="POST" enctype="multipart/form-data" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="post_action" value="create_official_contract">
                <input type="hidden" name="proposal_id" value="<?= (int)$p['ProposalID'] ?>">
                <?php require __DIR__ . '/../staff_files.php'; ?>
                <button type="submit" class="btn btn-primary btn-sm">
                  <?= te('Create Official Contract') ?>
                </button>
              </form>
              <?php endif; ?>

              <?php if ($can_withdraw): ?>
              <form method="POST" style="display:inline;">
                <?= csrf_field() ?>
                <input type="hidden" name="post_action" value="withdraw">
                <input type="hidden" name="proposal_id" value="<?= (int)$p['ProposalID'] ?>">
                <input type="hidden" name="request_version" value="<?= $p_ver ?>">
                <button type="submit" class="btn btn-ghost btn-sm"
                        data-confirm="<?= te('Withdraw proposal ":title"?', ['title' => $p['ProposalTitle']]) ?>">
                  <?= te('Withdraw') ?>
                </button>
              </form>
              <?php endif; ?>

              <?php if ($p['ContractID']): ?>
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$p['ContractID'] ?>"
                 class="btn btn-ghost btn-sm"><?= te('View Contract') ?></a>
              <a href="<?= BASE_URL ?>/pages/contract_detail.php?id=<?= (int)$p['ContractID'] ?>#signature"
                 class="btn btn-ghost btn-sm"><?= te('Signature Progress') ?></a>
              <?php endif; ?>
            </div>
            <?php if ($p_status === 'RevisionRequired' && ($p['RevisionNote'] ?? '')): ?>
            <div class="td-meta" style="color:var(--color-danger);margin-top:4px;font-size:13px;">
              <strong><?= te('Revision') ?><?= $p['RevisionRequestedBy'] ? ' (' . e(ucfirst($p['RevisionRequestedBy'])) . ')' : '' ?>:</strong>
              <?= e(mb_strimwidth($p['RevisionNote'], 0, 70, '…')) ?>
            </div>
            <?php endif; ?>
            <?php if (($p['ContractCreationNote'] ?? '') && !$p['ContractID']): ?>
            <div class="td-meta" style="color:var(--color-danger);margin-top:4px;font-size:13px;">
              <?= e(mb_strimwidth($p['ContractCreationNote'], 0, 70, '…')) ?>
            </div>
            <?php endif; ?>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php endif; ?>
</div>
<?php endif; ?>

<?php /* ============================================================
         TAB: WORKFLOW REQUESTS
         ============================================================ */ ?>
<?php if ($tab === 'workflow'): ?>
<div class="card">
  <form id="filterForm" method="GET">
    <input type="hidden" name="tab" value="workflow">
    <div class="table-toolbar">
      <div class="search-field">
        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
        </svg>
        <input type="search" name="q" value="<?= e($req_q) ?>" placeholder="<?= te('Search by contract…') ?>" autocomplete="off">
      </div>
      <select name="status" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Statuses') ?></option>
        <?php foreach ($req_allowed_st as $s): ?>
        <option value="<?= $s ?>" <?= $req_st === $s ? 'selected' : '' ?>><?= e(t_label('status.' . $s, $s)) ?></option>
        <?php endforeach; ?>
      </select>
      <select name="type" class="filter-select" data-autosubmit>
        <option value=""><?= te('All Types') ?></option>
        <?php foreach ($req_allowed_type as $t): ?>
        <option value="<?= $t ?>" <?= $req_type === $t ? 'selected' : '' ?>><?= e(t_label('request_type.' . $t, $t)) ?></option>
        <?php endforeach; ?>
      </select>
      <?php if ($req_q || $req_st || $req_type): ?>
      <a href="<?= BASE_URL ?>/pages/requests.php?tab=workflow" class="btn btn-ghost btn-sm"><?= te('Clear') ?></a>
      <?php endif; ?>
      <div class="toolbar-spacer"></div>
      <span style="font-size:13.5px;color:var(--color-text-muted);"><?= $req_result['total'] ?> <?= te($req_result['total'] !== 1 ? 'records' : 'record') ?></span>
    </div>
  </form>

  <?php if (empty($req_result['rows'])): ?>
  <div class="empty-state">
    <div class="empty-state-icon"><?= icon_svg('file-plus') ?></div>
    <h3><?= te('No workflow requests yet') ?></h3>
    <p><?= te('Workflow requests are created automatically when contracts enter the review/approval process.') ?></p>
  </div>
  <?php else: ?>
  <div class="table-wrapper">
    <table class="data-table">
      <thead>
        <tr><th>#</th><th><?= te('Contract') ?></th><th><?= te('Type') ?></th><th><?= te('Assigned Side') ?></th><th><?= te('Requested By') ?></th><th><?= te('Date') ?></th><th><?= te('Status') ?></th><th></th></tr>
      </thead>
      <tbody>
        <?php foreach ($req_result['rows'] as $r): ?>
        <tr>
          <td class="td-ref">#<?= $r['RequestID'] ?></td>
          <td class="td-title">
            <a href="<?= BASE_URL ?>/pages/request_detail.php?id=<?= $r['RequestID'] ?>" style="font-weight:600;"><?= e($r['ContractCode']) ?></a>
            <div class="td-meta"><?= e($r['ContractTitle']) ?></div>
          </td>
          <td><?= e(t_label('request_type.' . $r['RequestType'], $r['RequestType'])) ?></td>
          <td><span class="badge <?= $r['AssignedSide'] === 'Internal' ? 'badge-review' : 'badge-pending' ?>"><?= e(t_label('side.' . $r['AssignedSide'], $r['AssignedSide'])) ?></span></td>
          <td><?= e($r['RequesterName']) ?></td>
          <td class="td-meta"><?= fmt_datetime($r['RequestedAt']) ?></td>
          <td><?= status_badge($r['Status']) ?></td>
          <td>
            <a href="<?= BASE_URL ?>/pages/request_detail.php?id=<?= $r['RequestID'] ?>" class="btn btn-ghost btn-sm"><?= te('View') ?></a>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php if ($req_result['pages'] > 1): ?>
  <div class="pagination">
    <span class="pagination-info">
      <?= te('Showing :from–:to of :total', [
            'from'  => ($req_page - 1) * DEFAULT_PAGE_SIZE + 1,
            'to'    => min($req_page * DEFAULT_PAGE_SIZE, $req_result['total']),
            'total' => $req_result['total'],
      ]) ?>
    </span>
    <div class="page-btns">
      <?php $base = BASE_URL . '/pages/requests.php?' . http_build_query(array_filter(['tab'=>'workflow','q'=>$req_q,'status'=>$req_st,'type'=>$req_type])); ?>
      <a href="<?= $base ?>&page=<?= $req_page - 1 ?>" class="page-btn <?= $req_page <= 1 ? 'disabled' : '' ?>">‹</a>
      <?php for ($pg = 1; $pg <= $req_result['pages']; $pg++): ?>
      <a href="<?= $base ?>&page=<?= $pg ?>" class="page-btn <?= $pg === $req_page ? 'active' : '' ?>"><?= $pg ?></a>
      <?php endfor; ?>
      <a href="<?= $base ?>&page=<?= $req_page + 1 ?>" class="page-btn <?= $req_page >= $req_result['pages'] ? 'disabled' : '' ?>">›</a>
    </div>
  </div>
  <?php endif; ?>
  <?php endif; ?>
</div>
<?php endif; ?>

<?php /* Admin modal for approving/rejecting proposals */ ?>
<?php if ($user['role'] === 'admin' && $proposals_enabled): ?>
<div id="adminModal" class="modal-overlay" style="display:none;">
  <div class="modal-card" role="dialog" aria-modal="true">
    <div class="modal-header">
      <h3 id="adminModalTitle" class="modal-title"></h3>
      <p id="adminModalSub" class="modal-sub"></p>
    </div>
    <form method="POST" id="adminModalForm" action="<?= BASE_URL ?>/pages/requests.php?tab=proposals">
      <?= csrf_field() ?>
      <input type="hidden" name="post_action" id="adminModalAction" value="">
      <input type="hidden" name="proposal_id" id="adminModalId" value="">
      <input type="hidden" name="request_version" id="adminModalVersion" value="1">
      <div class="form-group" style="margin-bottom:20px;">
        <label for="admin_note"><?= te('Review Note') ?></label>
        <textarea id="admin_note" name="admin_note" class="form-control" rows="3"
                  placeholder="<?= te('Optional note to the staff member…') ?>"></textarea>
        <span id="adminModalHint" style="display:none;font-size:13.5px;color:var(--color-danger);margin-top:4px;"><?= te('A note is required when rejecting.') ?></span>
      </div>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost" onclick="closeAdminModal()"><?= te('Cancel') ?></button>
        <button type="submit" id="adminModalBtn" class="btn btn-primary"><?= te('Submit') ?></button>
      </div>
    </form>
  </div>
</div>
<script>
function openAdminModal(id, title, mode, version) {
  var action = mode === 'approve' ? 'admin_approve' : (mode === 'revision' ? 'admin_revision' : 'admin_reject');
  var label  = mode === 'approve' ? <?= json_encode(__('Approve Proposal')) ?>
             : (mode === 'revision' ? <?= json_encode(__('Request Revision')) ?> : <?= json_encode(__('Reject Proposal')) ?>);
  var needsNote = mode !== 'approve';
  document.getElementById('adminModalId').value     = id;
  document.getElementById('adminModalVersion').value = version || 1;
  document.getElementById('adminModalAction').value = action;
  document.getElementById('adminModalTitle').textContent = label;
  document.getElementById('adminModalSub').textContent   = title;
  document.getElementById('adminModalHint').style.display = needsNote ? '' : 'none';
  document.getElementById('admin_note').required = needsNote;
  document.getElementById('adminModalBtn').textContent = mode === 'approve' ? <?= json_encode(__('Approve')) ?>
             : (mode === 'revision' ? <?= json_encode(__('Request Revision')) ?> : <?= json_encode(__('Reject')) ?>);
  document.getElementById('adminModalBtn').style.background  = mode === 'approve' ? '' : 'var(--color-danger)';
  document.getElementById('adminModalBtn').style.borderColor = mode === 'approve' ? '' : 'var(--color-danger)';
  document.getElementById('admin_note').value = '';
  document.getElementById('adminModal').style.display = 'flex';
}
function closeAdminModal() { document.getElementById('adminModal').style.display = 'none'; }
document.getElementById('adminModal').addEventListener('click', e => {
  if (e.target === document.getElementById('adminModal')) closeAdminModal();
});
</script>
<?php endif; ?>

<?php include __DIR__ . '/../../../includes/layout_foot.php'; ?>
