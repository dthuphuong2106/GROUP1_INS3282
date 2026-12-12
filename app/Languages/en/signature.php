<?php
/**
 * English strings for the DEMO digital signature module.
 * This module is a simulation only — labels must never imply legal validity.
 */
return [
    // ── Navigation / sections ──────────────────────────────
    'Digital Signature'                 => 'Digital Signature',
    'Digital signature management and simulated signing.' => 'Digital signature management and simulated signing.',
    'Overview'                          => 'Overview',
    'Providers'                         => 'Providers',
    'Certificates'                      => 'Certificates',
    'Signing Requests'                  => 'Signing Requests',
    'Signing History'                   => 'Signing History',
    'Signature Verification'            => 'Signature Verification',
    'DEMO ENVIRONMENT – SIMULATED DIGITAL SIGNATURES' => 'DEMO ENVIRONMENT – SIMULATED DIGITAL SIGNATURES',
    'No real certificate authority is contacted, no private keys are stored, and completed requests are never legally valid or marked as a legal contract signature.' =>
        'No real certificate authority is contacted, no private keys are stored, and completed requests are never legally valid or marked as a legal contract signature.',

    // ── Status labels ──────────────────────────────────────
    'status.AwaitingConfirmation'       => 'Awaiting Authentication',
    'status.Processing'                 => 'Signing in Progress',
    'status.Failed'                     => 'Failed',
    'Signed (Demo)'                     => 'Signed (Demo)',
    'Expiring Soon'                     => 'Expiring Soon',
    'Expired'                           => 'Expired',
    'Revoked'                           => 'Revoked',
    'Inactive'                          => 'Inactive',
    'Integrity Verified (Demo)'         => 'Integrity Verified (Demo)',
    'Document Modified'                 => 'Document Modified',
    'Verification Failed'               => 'Verification Failed',

    // ── Dashboard ──────────────────────────────────────────
    'Signing activity, provider health and recent demo requests.' =>
        'Signing activity, provider health and recent demo requests.',
    'Total signing requests'            => 'Total signing requests',
    'Awaiting confirmation'             => 'Awaiting confirmation',
    'Rejected / Failed'                 => 'Rejected / Failed',
    'Demo certificates'                 => 'Demo certificates',
    'Certificates expiring soon'        => 'Certificates expiring soon',
    'Certificates active'               => 'Certificates active',
    'Signing activity (last 30 days)'   => 'Signing activity (last 30 days)',
    'Signed (Demo) per day'             => 'Signed (Demo) per day',
    'Unsuccessful per day'              => 'Unsuccessful per day',
    'Recent signing requests'           => 'Recent signing requests',
    'Certificate expiry notices'        => 'Certificate expiry notices',
    'No certificates are expiring within 30 days.' => 'No certificates are expiring within 30 days.',
    'Quick actions'                     => 'Quick actions',
    'Create signing request'            => 'Create signing request',
    'Manage providers'                  => 'Manage providers',
    'Manage certificates'               => 'Manage certificates',
    'View signing history'              => 'View signing history',
    'Verify a signature'                => 'Verify a signature',
    'No signing requests yet.'          => 'No signing requests yet.',
    'Create the first demo request to see activity.' => 'Create the first demo request to see activity.',
    'View all'                          => 'View all',
    'Requests by status'                => 'Requests by status',
    'Your demo signing requests and shared contracts.' => 'Your demo signing requests and shared contracts.',
    'Expires :date'                     => 'Expires :date',
    'Verification'                      => 'Verification',

    // ── Providers ──────────────────────────────────────────
    'Demo providers'                    => 'Demo providers',
    'Sample providers for the simulation only; no live CA connection is made.' =>
        'Sample providers for the simulation only; no live CA connection is made.',
    'Add provider'                      => 'Add provider',
    'Add demo provider'                 => 'Add demo provider',
    'Edit demo provider'                => 'Edit demo provider',
    'Provider'                          => 'Provider',
    'Provider name'                     => 'Provider name',
    'Provider code'                     => 'Provider code',
    'Provider type'                     => 'Provider type',
    'Endpoint URL (optional)'           => 'Endpoint URL (optional)',
    'Description'                       => 'Description',
    'Certificates'                      => 'Certificates',
    'Activate'                          => 'Activate',
    'Deactivate'                        => 'Deactivate',
    'No providers found.'               => 'No providers found.',
    'Demo provider only. Never enter real credentials, API keys, passwords or OTPs.' =>
        'Demo provider only. Never enter real credentials, API keys, passwords or OTPs.',
    'Demo provider created.'            => 'Demo provider created.',
    'Demo provider updated.'            => 'Demo provider updated.',
    'Demo provider activated.'          => 'Demo provider activated.',
    'Demo provider deactivated.'        => 'Demo provider deactivated.',
    'Saving…'                           => 'Saving…',

    // ── Certificates ───────────────────────────────────────
    'Demo certificates'                 => 'Demo certificates',
    'Certificates used to simulate signing. No private keys are stored.' =>
        'Certificates used to simulate signing. No private keys are stored.',
    'Add certificate'                   => 'Add certificate',
    'Add demo certificate'              => 'Add demo certificate',
    'Edit demo certificate'             => 'Edit demo certificate',
    'Certificate alias'                 => 'Certificate alias',
    'Serial number'                     => 'Serial number',
    'Subject DN'                        => 'Subject DN',
    'Issuer DN'                         => 'Issuer DN',
    'Algorithm'                         => 'Algorithm',
    'Key size'                          => 'Key size',
    'Owner'                             => 'Owner',
    'Unassigned'                        => 'Unassigned',
    'Valid from'                        => 'Valid from',
    'Valid to'                          => 'Valid to',
    'Effective status'                  => 'Effective status',
    'Revoke'                            => 'Revoke',
    'Revoke certificate'                => 'Revoke certificate',
    'Revoke this certificate?'          => 'Revoke this certificate? It can no longer be used for demo signing.',
    'Revocation reason'                 => 'Revocation reason',
    'All providers'                     => 'All providers',
    'All statuses'                      => 'All statuses',
    'Search by alias, serial or subject…' => 'Search by alias, serial or subject…',
    'No certificates match your filters.' => 'No certificates match your filters.',
    'This certificate expires on :date.'  => 'This certificate expires on :date.',
    'This certificate has expired.'       => 'This certificate has expired.',
    'Invalid or expired certificates cannot complete signing.' =>
        'Invalid or expired certificates cannot complete signing.',
    'Demo certificate created.'         => 'Demo certificate created.',
    'Demo certificate updated.'         => 'Demo certificate updated.',
    'Demo certificate activated.'       => 'Demo certificate activated.',
    'Demo certificate deactivated.'     => 'Demo certificate deactivated.',
    'Demo certificate revoked. It can no longer be used for signing.' =>
        'Demo certificate revoked. It can no longer be used for signing.',
    'That serial number is already registered.' => 'That serial number is already registered.',
    'The certificate could not be saved: :message' => 'The certificate could not be saved: :message',

    // ── Requests ───────────────────────────────────────────
    'Create a demo signing request linked to an approved contract version.' =>
        'Create a demo signing request linked to an approved contract version.',
    'New signing request'               => 'New signing request',
    'Create demo signing request'       => 'Create demo signing request',
    'Select an approved contract…'      => 'Select an approved contract…',
    'Select a signer…'                  => 'Select a signer…',
    'Signing certificate'               => 'Signing certificate',
    'Select a valid certificate…'       => 'Select a valid certificate…',
    'Only approved contracts with a current MainContract version can be selected. The demo never bypasses approvals.' =>
        'Only approved contracts with a current MainContract version can be selected. The demo never bypasses approvals.',
    'No eligible contracts are available for your account.' =>
        'No eligible contracts are available for your account.',
    'No valid certificate is available for signing.' =>
        'No valid certificate is available for signing.',
    'Signing requests assigned to you and your contracts.' => 'Signing requests assigned to you and your contracts.',
    'Search by request code, contract code or title…' => 'Search by request code, contract code or title…',
    'No signing requests match your filters.' => 'No signing requests match your filters.',
    'You have no signing requests yet.' => 'You have no signing requests yet.',
    'Request'                           => 'Request',
    'Requested by'                      => 'Requested by',
    'Created'                           => 'Created',
    'Completed'                         => 'Completed',
    'Send for confirmation'             => 'Send for confirmation',
    'Confirm and sign (demo)'           => 'Confirm and sign (demo)',
    'Reject'                            => 'Reject',
    'Cancel request'                    => 'Cancel request',
    'I confirm that I reviewed the exact document version identified by the SHA-256 hash below.' =>
        'I confirm that I reviewed the exact document version identified by the SHA-256 hash below.',
    'Confirmation note (optional)'      => 'Confirmation note (optional)',
    'Signer confirmation'               => 'Signer confirmation',
    'Document hash (SHA-256)'           => 'Document hash (SHA-256)',
    'Hash source'                       => 'Hash source',
    'Document file'                     => 'Document file',
    'Finalized content snapshot'        => 'Finalized content snapshot',
    'Version'                           => 'Version',
    'Signer party'                      => 'Signer party',
    'Internal (Vinamilk)'               => 'Internal (Vinamilk)',
    'External (Counterparty)'           => 'External (Counterparty)',
    'Linked contract'                   => 'Linked contract',
    'Open contract'                     => 'Open contract',
    'Authored signature record'         => 'Signature record',
    'Failure reason'                    => 'Failure reason',
    'Decision note'                     => 'Decision note',
    'Activity log'                      => 'Activity log',
    'No activity recorded yet.'         => 'No activity recorded yet.',
    'Signing request detail'            => 'Signing request detail',
    'Signing request not found.'        => 'Signing request not found.',
    'The official contract status is not changed by this demo.' =>
        'The official contract status is not changed by this demo.',
    'View signed record'                => 'View signed record',
    'Download demo PDF'                 => 'Download demo PDF',
    'Verify integrity'                  => 'Verify integrity',
    'Awaiting your confirmation'        => 'Awaiting your confirmation',
    'This request is waiting for the signer to confirm.' => 'This request is waiting for the signer to confirm.',
    'Request sent. The signer must now explicitly confirm before the demo signing runs.' =>
        'Request sent. The signer must now explicitly confirm before the demo signing runs.',
    'Confirmation recorded and the demo signature was generated. The contract itself was not marked as legally signed.' =>
        'Confirmation recorded and the demo signature was generated. The contract itself was not marked as legally signed.',
    'The demo signing failed: :reason'  => 'The demo signing failed: :reason',
    'You rejected this signing request. No signature was generated.' =>
        'You rejected this signing request. No signature was generated.',
    'Signing request cancelled.'        => 'Signing request cancelled.',
    'Signing request created. Review it and send it to the signer for confirmation.' =>
        'Signing request created. Review it and send it to the signer for confirmation.',
    'A signing request for this contract version and signer already exists.' =>
        'A signing request for this contract version and signer already exists.',
    'The request could not be created: :message' => 'The request could not be created: :message',
    'Contract, signer and certificate are all required.' => 'Contract, signer and certificate are all required.',
    'You can only create signing requests for contracts you own.' =>
        'You can only create signing requests for contracts you own.',
    'The selected external signer does not belong to this contract counterparty.' =>
        'The selected external signer does not belong to this contract counterparty.',

    // ── History ────────────────────────────────────────────
    'Signed records (Demo)'             => 'Signed records (Demo)',
    'Every completed demo signing. Records are immutable once created.' =>
        'Every completed demo signing. Records are immutable once created.',
    'Export CSV'                        => 'Export CSV',
    'From'                              => 'From',
    'To'                                => 'To',
    'Signed at'                         => 'Signed at',
    'Document hash'                     => 'Document hash',
    'Signature value'                   => 'Signature value',
    'Verified at'                       => 'Verified at',
    'Search by request, contract or signer…' => 'Search by request, contract or signer…',
    'No signed records match your filters.' => 'No signed records match your filters.',
    'Record'                            => 'Record',

    // ── Verification ───────────────────────────────────────
    'Recalculate SHA-256 and artifact integrity for a signed record.' =>
        'Recalculate SHA-256 and artifact integrity for a signed record.',
    'Enter a signed record ID, or open verification from signing history.' =>
        'Enter a signed record ID, or open verification from signing history.',
    'Record ID'                         => 'Record ID',
    'Verify'                            => 'Verify',
    'Stored document hash'              => 'Stored document hash',
    'Current document hash'             => 'Current document hash',
    'Stored artifact hash'              => 'Stored artifact hash',
    'Current artifact hash'             => 'Current artifact hash',
    'Document matches'                  => 'Document matches',
    'Artifact matches'                  => 'Artifact matches',
    'Match'                             => 'Match',
    'Mismatch'                          => 'Mismatch',
    'Hash algorithm'                    => 'Hash algorithm',
    'Verification completed at'         => 'Verification completed at',
    'This is a demo verification only and does not prove a legally valid signature.' =>
        'This is a demo verification only and does not prove a legally valid signature.',
    'Signing record not found.'         => 'Signing record not found.',
    'No signed record selected.'        => 'No signed record selected.',
    'Open a signed record from signing history to verify it.' =>
        'Open a signed record from signing history to verify it.',
    'Verification completed.'           => 'Verification completed.',
    'The bound document version is no longer readable, so integrity cannot be confirmed.' =>
        'The bound document version is no longer readable, so integrity cannot be confirmed.',
    'The document hash no longer matches. The source document was modified after signing.' =>
        'The document hash no longer matches. The source document was modified after signing.',
    'The demo artifact is missing or its hash does not match the stored value.' =>
        'The demo artifact is missing or its hash does not match the stored value.',
    'The document and demo artifact hashes match the stored values. (Demo verification only.)' =>
        'The document and demo artifact hashes match the stored values. (Demo verification only.)',
    'The demo artifact file is unavailable.' => 'The demo artifact file is unavailable.',

    // ── Shared messages ────────────────────────────────────
    'Unknown provider action.'          => 'Unknown provider action.',
    'Unknown certificate action.'       => 'Unknown certificate action.',
    'Unknown signing action.'           => 'Unknown signing action.',
    'You are not authorized to manage this signing request.' =>
        'You are not authorized to manage this signing request.',
    'Only the designated signer can reject this request.' => 'Only the designated signer can reject this request.',
    'Only the designated signer can confirm this request.' => 'Only the designated signer can confirm this request.',
    'The demo signing could not start: :message' => 'The demo signing could not start: :message',

    // ── View copy (requests / detail / history / verification) ──
    'Signing requests'                  => 'Signing requests',
    'Signing request'                   => 'Signing request',
    'Demo signing requests linked to approved contract versions.' =>
        'Demo signing requests linked to approved contract versions.',
    'Demo signing request linked to a frozen contract version.' =>
        'Demo signing request linked to a frozen contract version.',
    'Search by request, contract code or title…' => 'Search by request, contract code or title…',
    'Search by request, contract code or signer…' => 'Search by request, contract code or signer…',
    'All contracts'                     => 'All contracts',
    'Create a demo request for an approved contract to get started.' =>
        'Create a demo request for an approved contract to get started.',
    'Requests addressed to you will appear here.' => 'Requests addressed to you will appear here.',
    'New demo signing request'          => 'New demo signing request',
    'Only approved contracts with a current document version can be signed. The approval workflow is never bypassed.' =>
        'Only approved contracts with a current document version can be signed. The approval workflow is never bypassed.',
    'Select an approved contract'       => 'Select an approved contract',
    'Select a contract first'           => 'Select a contract first',
    'Select a signer first'             => 'Select a signer first',
    'Select a signer'                   => 'Select a signer',
    'Select a certificate'              => 'Select a certificate',
    'Demo certificate'                  => 'Demo certificate',
    'Vinamilk signers'                  => 'Vinamilk signers',
    'Counterparty signers'              => 'Counterparty signers',
    'No signers available for this contract' => 'No signers available for this contract',
    'No usable certificate for this signer' => 'No usable certificate for this signer',
    'A SHA-256 fingerprint of the exact contract version is captured when the request is created.' =>
        'A SHA-256 fingerprint of the exact contract version is captured when the request is created.',
    'Create request'                    => 'Create request',
    'Back to requests'                  => 'Back to requests',
    'Request summary'                   => 'Request summary',
    'Contract status'                   => 'Contract status',
    'The demo signature does not change the contract status.' =>
        'The demo signature does not change the contract status.',
    'Document version'                  => 'Document version',
    'Signer'                            => 'Signer',
    'External (counterparty)'           => 'External (counterparty)',
    'Certificate'                       => 'Certificate',
    'Demo certificate (internal details restricted)' =>
        'Demo certificate (internal details restricted)',
    'Confirmed'                         => 'Confirmed',
    'Document integrity'                => 'Document integrity',
    'hash source: :source'              => 'hash source: :source',
    'document file'                     => 'document file',
    'finalized content'                 => 'finalized content',
    'Captured when the request was created.' => 'Captured when the request was created.',
    'Simulated signature value'         => 'Simulated signature value',
    'Last checked :time'                => 'Last checked :time',
    'Signed (Demo) record'              => 'Signed (Demo) record',
    'Artifact hash'                     => 'Artifact hash',
    'Open demo PDF'                     => 'Open demo PDF',
    'The signer must explicitly confirm before the demo signature is generated.' =>
        'The signer must explicitly confirm before the demo signature is generated.',
    'Confirm that you reviewed this exact document version and want to run the DEMO signature?' =>
        'Confirm that you reviewed this exact document version and want to run the DEMO signature?',
    'I reviewed the exact document version (v:version) and confirm this simulated signing.' =>
        'I reviewed the exact document version (v:version) and confirm this simulated signing.',
    'Optional decision note'            => 'Optional decision note',
    'Confirm and run demo signing'      => 'Confirm and run demo signing',
    'Sign contract (Demo)'              => 'Sign contract (Demo)',
    'Confirm that you reviewed the exact document version (v:version) of :code and want to run the DEMO signature?' =>
        'Confirm that you reviewed the exact document version (v:version) of :code and want to run the DEMO signature?',
    'Only the designated signer can sign this request. Please ask :name to sign or reject it.' =>
        'Only the designated signer can sign this request. Please ask :name to sign or reject it.',
    'Reason for rejection (required)'   => 'Reason for rejection (required)',
    'Reason for rejection (optional)'   => 'Reason for rejection (optional)',
    'Reject request'                    => 'Reject request',
    'Cancel this signing request? No signature will be generated.' =>
        'Cancel this signing request? No signature will be generated.',
    'No further actions are available for this request status.' =>
        'No further actions are available for this request status.',
    'This simulated signature has no legal effect and does not replace any legal signing process.' =>
        'This simulated signature has no legal effect and does not replace any legal signing process.',
    'Signing history'                   => 'Signing history',
    'Immutable record of completed demo signatures.' =>
        'Immutable record of completed demo signatures.',
    'Completed demo signatures will appear here.' => 'Completed demo signatures will appear here.',
    'Record / Request'                  => 'Record / Request',
    'Record #:id'                       => 'Record #:id',
    ':count request'                    => ':count request',
    ':count requests'                   => ':count requests',
    ':count signed record'              => ':count signed record',
    ':count signed records'             => ':count signed records',
    'Signature verification'            => 'Signature verification',
    'Recompute the stored SHA-256 hashes to check demo integrity.' =>
        'Recompute the stored SHA-256 hashes to check demo integrity.',
    'Signing record ID…'                => 'Signing record ID…',
    'Find a record in signing history'  => 'Find a record in signing history',
    'Record #:id · checked :time'       => 'Record #:id · checked :time',
    'Details'                           => 'Details',
    'Document hash (stored)'            => 'Document hash (stored)',
    'Document hash (recomputed)'        => 'Document hash (recomputed)',
    'The source document is unavailable.' => 'The source document is unavailable.',
    'Matches the stored hash'           => 'Matches the stored hash',
    'Does not match the stored hash'    => 'Does not match the stored hash',
    'Demo artifact'                     => 'Demo artifact',
    'Artifact hash matches'             => 'Artifact hash matches',
    'Artifact missing or altered'       => 'Artifact missing or altered',
    'Last verified'                     => 'Last verified',
    'Re-run verification'               => 'Re-run verification',
    'Enter a signing record ID to verify its integrity.' =>
        'Enter a signing record ID to verify its integrity.',
    'Record IDs are listed in the signing history. Verification recomputes the SHA-256 of the exact signed version.' =>
        'Record IDs are listed in the signing history. Verification recomputes the SHA-256 of the exact signed version.',
    'Open signing history'              => 'Open signing history',
    'Verification is performed by this demo environment only. It does not validate a legal electronic signature or confirm authenticity with any certificate authority.' =>
        'Verification is performed by this demo environment only. It does not validate a legal electronic signature or confirm authenticity with any certificate authority.',

    // ── Enterprise portal (provider directory / profiles) ──
    'Digital Signature Management'      => 'Digital Signature Management',
    'Manage digital signature providers, certificates, signing requests, and verification activities.' =>
        'Manage digital signature providers, certificates, signing requests, and verification activities.',
    'DEMO ENVIRONMENT'                  => 'DEMO ENVIRONMENT',
    'Total providers'                   => 'Total providers',
    'Active certificates'               => 'Active certificates',
    'Pending signing requests'          => 'Pending signing requests',
    'Completed demo signatures'         => 'Completed demo signatures',
    'Expiring certificates'             => 'Expiring certificates',
    'Provider overview'                 => 'Provider overview',
    'Provider directory'                => 'Provider directory',
    'View details'                      => 'View details',
    'Configure demo'                    => 'Configure demo',
    'Demo only'                         => 'Demo only',
    'Not connected'                     => 'Not connected',
    'Configuration required'            => 'Configuration required',
    'Live integration'                  => 'Live integration',
    'Signing method'                    => 'Signing method',
    'Official website'                  => 'Official website',
    'Product information'               => 'Product information',
    'Provider organization'             => 'Provider organization',
    'Service name'                      => 'Service name',
    'Service type'                      => 'Service type',
    'Integration type'                  => 'Integration type',
    'Integration status'                => 'Integration status',
    'Company information'               => 'Company information',
    'Service information'               => 'Service information',
    'Integration configuration'         => 'Integration configuration',
    'Service packages'                  => 'Service packages',
    'Demo environment'                  => 'Demo environment',
    'Connection status'                 => 'Connection status',
    'API endpoint'                      => 'API endpoint',
    'Client ID'                         => 'Client ID',
    'API credentials'                   => 'API credentials',
    'Last connection test'              => 'Last connection test',
    'Not configured'                    => 'Not configured',
    'Not available'                     => 'Not available',
    'Contact provider for details.'     => 'Contact provider for details.',
    'Contact provider for current pricing.' => 'Contact provider for current pricing.',
    'Run demo connection test'          => 'Run demo connection test',
    'Demo connection successful – no external provider API was contacted.' =>
        'Demo connection successful – no external provider API was contacted.',
    'Demo configuration saved. No live provider connection was made.' =>
        'Demo configuration saved. No live provider connection was made.',
    'Configure demo environment'        => 'Configure demo environment',
    'Demo settings are stored locally for this demonstration only. Never enter real provider credentials, API keys, passwords or OTPs.' =>
        'Demo settings are stored locally for this demonstration only. Never enter real provider credentials, API keys, passwords or OTPs.',
    'Demo notes'                        => 'Demo notes',
    'Provider status'                   => 'Provider status',
    'Provider audit log'                => 'Provider audit log',
    'No provider activity recorded yet.' => 'No provider activity recorded yet.',
    'Linked demo certificates'          => 'Linked demo certificates',
    'No certificates are linked to this provider.' => 'No certificates are linked to this provider.',
    'Recent signing activity'           => 'Recent signing activity',
    'No signing requests have used this provider yet.' => 'No signing requests have used this provider yet.',
    'Official provider website'         => 'Official provider website',
    'Official product page'             => 'Official product page',
    'Provider contact'                  => 'Provider contact',
    'Prices and package details are provided by the provider and are not stored in this demo.' =>
        'Prices and package details are provided by the provider and are not stored in this demo.',
    'Package information'               => 'Package information',
    'Intended customer'                 => 'Intended customer',
    'Validity period'                   => 'Validity period',
    'Pricing'                           => 'Pricing',
    'Organisations and enterprises'     => 'Organisations and enterprises',
    'Provider-defined'                  => 'Provider-defined',
    'About this demo profile'           => 'About this demo profile',
    'This profile uses publicly available provider information. No API integration exists, no credentials are stored, and no signing request is sent to the provider.' =>
        'This profile uses publicly available provider information. No API integration exists, no credentials are stored, and no signing request is sent to the provider.',
    'Back to providers'                 => 'Back to providers',
    'Provider profiles and demo-only integrations for three Vietnamese certification service providers.' =>
        'Provider profiles and demo-only integrations for three Vietnamese certification service providers.',
    'Demo certificate records linked to the provider profiles.' =>
        'Demo certificate records linked to the provider profiles.',

    // ── Certificate profile fields ─────────────────────────
    'Certificate ID'                    => 'Certificate ID',
    'Organization'                      => 'Organization',
    'Tax identification number'         => 'Tax identification number',
    'Certificate type'                  => 'Certificate type',
    'Signing purpose'                   => 'Signing purpose',
    'Issuer'                            => 'Issuer',
    'Pending Activation'                => 'Pending Activation',
    'DEMO CERTIFICATE – NOT A REAL DIGITAL CERTIFICATE' =>
        'DEMO CERTIFICATE – NOT A REAL DIGITAL CERTIFICATE',
    'Fictional demo data — this certificate has no legal validity and was not issued by any certificate authority.' =>
        'Fictional demo data — this certificate has no legal validity and was not issued by any certificate authority.',
    'Certificate details'               => 'Certificate details',
    'cert.PendingActivation'            => 'Pending Activation',
    'status.Pending'                    => 'Pending',
    'status.Signed'                     => 'Signed (Demo)',
    'status.Rejected'                   => 'Rejected',
    'status.Cancelled'                  => 'Cancelled',

    // ── Request profile fields ─────────────────────────────
    'Signing deadline'                  => 'Signing deadline',
    'Signer role'                       => 'Signer role',
    'Overdue'                           => 'Overdue',
    'Due :date'                         => 'Due :date',
    'Signing sequence'                  => 'Signing sequence',
    'Step :current of :total for this contract version' =>
        'Step :current of :total for this contract version',
    'Request timeline'                  => 'Request timeline',
    'Sent to signer'                    => 'Sent to signer',
    'Awaiting Authentication'           => 'Awaiting Authentication',
    'Signing in Progress'               => 'Signing in Progress',
    'Simulated signing result'          => 'Simulated signing result',

    // ── History fields ─────────────────────────────────────
    'Transaction ID'                    => 'Transaction ID',
    'Document name'                     => 'Document name',
    'Transaction result'                => 'Transaction result',
    'Verification status'               => 'Verification status',

    // ── Verification layers ────────────────────────────────
    'Cryptographic signature'           => 'Cryptographic signature',
    'Legal validity'                    => 'Legal validity',
    'Integrity check compares the stored SHA-256 of the signed version with a freshly computed hash.' =>
        'Integrity check compares the stored SHA-256 of the signed version with a freshly computed hash.',
    'No cryptographic signature exists. A real provider signature was never created.' =>
        'No cryptographic signature exists. A real provider signature was never created.',
    'Not performed (demo)'              => 'Not performed (demo)',
    'Not legally valid'                 => 'Not legally valid',
    'A matching SHA-256 hash proves the document has not changed. It does not prove who signed it and has no legal effect.' =>
        'A matching SHA-256 hash proves the document has not changed. It does not prove who signed it and has no legal effect.',
    'Not evaluated in this demo.'       => 'Not evaluated in this demo.',
    'This module simulates signing only.' => 'This module simulates signing only.',

    // ── Single-provider deployment (VNPT SmartCA) ──────────
    'DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.' =>
        'DEMO ENVIRONMENT – VNPT SmartCA integration is not connected.',
    'Manage the VNPT SmartCA provider, certificates, signing requests, and verification activities.' =>
        'Manage the VNPT SmartCA provider, certificates, signing requests, and verification activities.',
    'Profile of VNPT SmartCA, the sole digital signature provider in this demo.' =>
        'Profile of VNPT SmartCA, the sole digital signature provider in this demo.',
    'Provider profile and demo-only integration for VNPT SmartCA, the sole provider in this deployment.' =>
        'Provider profile and demo-only integration for VNPT SmartCA, the sole provider in this deployment.',
    'Certificates used to simulate VNPT SmartCA signing. No private keys are stored.' =>
        'Certificates used to simulate VNPT SmartCA signing. No private keys are stored.',
    'Fictional demo data — these certificates have no legal validity and were not issued by any certificate authority.' =>
        'Fictional demo data — these certificates have no legal validity and were not issued by any certificate authority.',
    'Only active, unexpired demo certificates are listed. Invalid certificates cannot complete signing.' =>
        'Only active, unexpired demo certificates are listed. Invalid certificates cannot complete signing.',
    'This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.' =>
        'This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.',
    'The VNPT SmartCA provider record is missing. Contact the system administrator.' =>
        'The VNPT SmartCA provider record is missing. Contact the system administrator.',
    'VNPT SmartCA is represented by a neutral wordmark tile. Official logo files are not embedded in this demo, and no provider has been contacted.' =>
        'VNPT SmartCA is represented by a neutral wordmark tile. Official logo files are not embedded in this demo, and no provider has been contacted.',
    'VNPT SmartCA'                      => 'VNPT SmartCA',
    'Signature provider'                => 'Signature provider',
    'Internal Vinamilk signers or contacts of the contract counterparty.' =>
        'Internal Vinamilk signers or contacts of the contract counterparty.',
    'No API integration exists, no credentials are stored, and no signing request is sent to the provider.' =>
        'No API integration exists, no credentials are stored, and no signing request is sent to the provider.',
    'The demo artifact is watermarked “DEMO – NOT LEGALLY VALID”. It is not a real signature and the contract is not legally signed.' =>
        'The demo artifact is watermarked “DEMO – NOT LEGALLY VALID”. It is not a real signature and the contract is not legally signed.',
    'Showing :from–:to of :total'       => 'Showing :from–:to of :total',
    ':count demo certificates in total' => ':count demo certificates in total',
    'Invalid record ID.'                => 'Invalid record ID.',
    'Access denied.'                    => 'Access denied.',
    'Security token mismatch. Please try again.' =>
        'Security token mismatch. Please try again.',
    'The action could not be completed: :message' =>
        'The action could not be completed: :message',
    'unknown reason'                    => 'unknown reason',
    'Pending, awaiting authentication or in progress' =>
        'Pending, awaiting authentication or in progress',
    'Provider service package'          => 'Provider service package',
    'Fictional demo organization'       => 'Fictional demo organization',
    'Document comparison'               => 'Document comparison',
    'Stored hash'                       => 'Stored hash',
    'Recomputed hash'                   => 'Recomputed hash',
    'Comparison'                        => 'Comparison',
    'Identical'                         => 'Identical',
    'Different'                         => 'Different',
    'Unavailable'                       => 'Unavailable',
    'Awaiting a record'                 => 'Awaiting a record',
    'Enabled'                           => 'Enabled',
    'NOT CONNECTED'                     => 'NOT CONNECTED',
];
