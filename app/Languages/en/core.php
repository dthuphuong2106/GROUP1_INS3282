<?php
/**
 * Core English strings shared across the whole application.
 *
 * Plain UI text uses the English sentence itself as the translation key and
 * therefore only needs entries here when it benefits from being explicit.
 * Machine values (statuses, roles, JS) use stable dotted keys and MUST be
 * declared here so the English UI never shows a raw key.
 */
return [

    // ── Roles ────────────────────────────────────────────────
    'role.admin'    => 'Manager / Admin',
    'role.staff'    => 'Staff',
    'role.external' => 'External (Partner)',

    // ── Contract / workflow statuses ─────────────────────────
    'status.Draft'                 => 'Draft',
    'status.PendingReview'         => 'Pending Review',
    'status.PendingApproval'       => 'Pending Approval',
    'status.RevisionRequested'     => 'Revision Requested',
    'status.Approved'              => 'Approved',
    'status.Active'                => 'Active',
    'status.Closed'                => 'Closed',
    'status.Signed'                => 'Signed',

    'status.PendingAuthorization'  => 'Awaiting Signing Authorization',
    'status.PendingExternal'       => 'Awaiting Counterparty',
    'status.PendingAdmin'          => 'Awaiting Vinamilk',
    'status.BothConfirmed'         => 'Both Confirmed',
    'status.ModificationRequested' => 'Modification Requested',

    'status.Pending'               => 'Pending',
    'status.InProgress'            => 'In Progress',
    'status.Completed'             => 'Completed',
    'status.Cancelled'             => 'Cancelled',
    'status.Rejected'              => 'Rejected',
    'status.RevisionRequired'      => 'Revision Required',
    'status.FullyApproved'         => 'Fully Approved',
    'status.ContractCreated'       => 'Contract Created',
    'status.Withdrawn'             => 'Withdrawn',
    'status.Suspended'             => 'Suspended',

    // Legacy ContractProposal decisions
    'status.PartnerApproved'       => 'Partner Approved',
    'status.PartnerRejected'       => 'Revision Required',
    'status.AdminApproved'         => 'Admin Approved',
    'status.AdminRejected'         => 'Rejected',

    // ── JavaScript messages ──────────────────────────────────
    'js.contract.titleRequired'        => 'Contract title is required.',
    'js.contract.typeRequired'         => 'Please select a contract type.',
    'js.contract.departmentRequired'   => 'Please select a department.',
    'js.contract.counterpartyRequired' => 'Please select a counterparty.',
    'js.contract.ownerRequired'        => 'Please select a contract owner.',
    'js.contract.startRequired'        => 'Start date is required.',
    'js.contract.endRequired'          => 'End date is required.',
    'js.contract.summaryRequired'      => 'Contract summary is required.',
    'js.contract.endBeforeStart'       => 'End date must be on or after start date.',
    'js.contract.valueInvalid'         => 'Contract value must be a non-negative number.',

    'js.upload.maxFiles'        => 'You may select at most 10 files at once.',
    'js.upload.noFiles'         => 'Please select at least one file.',
    'js.upload.selectContract'  => 'Please select a contract.',
    'js.upload.selectDocType'   => 'Please select a document type.',
    'js.upload.docNameRequired' => 'Please enter a document name.',

    'js.approval.selectDecision'  => 'Please select an approval decision.',
    'js.approval.rejectComments'  => 'Comments are required when rejecting a request.',

    'js.confirmDefault' => 'Are you sure you want to continue?',

    'js.chart.contract'      => 'contract',
    'js.chart.contracts'     => 'contracts',

    // ── Language switcher ────────────────────────────────────
    'Language' => 'Language',
];
