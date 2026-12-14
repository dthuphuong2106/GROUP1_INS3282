<?php
/**
 * DigitalSignatureController
 *
 * DEMO digital signature management. Thin layer over
 * DigitalSignatureSimulationService + DigitalSignatureModel.
 *
 * Sections:
 *   dashboard()       overview KPIs, activity chart, recent requests
 *   providers()       demo providers (admin only)
 *   certificates()    demo certificates (admin only)
 *   requests()        signing requests list + create (all roles, scoped)
 *   requestDetail()   one request: confirm / reject / cancel / verify
 *   history()         signed records, filters + CSV export
 *   verify()          recompute SHA-256 integrity
 *   artifact()        download the demo PDF
 */

require_once __DIR__ . '/../Models/DigitalSignatureModel.php';
require_once __DIR__ . '/../Services/DigitalSignatureSimulationService.php';

class DigitalSignatureController
{
    private const PAGE_SIZE = 12;

    // =============================================================
    // Overview
    // =============================================================

    public static function dashboard(): void
    {
        require_login();
        $user = current_user();

        $kpis          = DigitalSignatureModel::getKpis($user);
        $activity      = DigitalSignatureModel::getActivitySeries($user, 30);
        $recent        = DigitalSignatureModel::getRecentRequests($user, 6);
        $statusCounts  = DigitalSignatureModel::getStatusCounts($user);
        $expiring      = ($user['role'] === 'admin')
            ? DigitalSignatureModel::getExpiringCertificates(30, 6)
            : [];
        $providers     = DigitalSignatureModel::getProviders(true);

        require __DIR__ . '/../Views/signature/dashboard.php';
    }

    // =============================================================
    // Providers (admin)
    // =============================================================

    public static function providers(): void
    {
        require_login();

        // Single-provider deployment: there is no provider creation or
        // selection. Only the configured VNPT SmartCA row is returned.
        $user = current_user();
        $providers = DigitalSignatureModel::getProviders(true);
        require __DIR__ . '/../Views/signature/providers.php';
    }

    /**
     * Provider profile page. Directory information is visible to every
     * signed-in role; only administrators may change demo settings.
     */
    public static function providerDetail(): void
    {
        require_login();
        $user = current_user();

        $configuredId = DigitalSignatureModel::getConfiguredProviderId();
        $providerId = (int)($_GET['id'] ?? $_POST['provider_id'] ?? 0);
        if (!$providerId) {
            $providerId = $configuredId;
        }

        // Any other (legacy) provider id is not part of the application.
        if (!$configuredId || $providerId !== $configuredId) {
            http_response_code(404);
            require __DIR__ . '/../Views/errors/404.php';
            return;
        }

        $back = BASE_URL . '/pages/signature_provider.php?id=' . $providerId;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            require_role('admin');
            self::verifyOrRedirect($back);
            self::handleProviderDetailAction($user, $providerId, $back);
        }

        $provider = DigitalSignatureModel::getProviderProfile($providerId);
        if (!$provider) {
            http_response_code(404);
            require __DIR__ . '/../Views/errors/404.php';
            return;
        }

        $certificates = DigitalSignatureModel::getProviderCertificates($providerId, 8);
        $auditTrail   = ($user['role'] === 'admin')
            ? DigitalSignatureModel::getProviderAuditTrail($providerId, 20)
            : [];

        require __DIR__ . '/../Views/signature/provider_detail.php';
    }

    private static function handleProviderDetailAction(array $user, int $providerId, string $back): never
    {
        $action = trim($_POST['post_action'] ?? '');
        try {
            $provider = DigitalSignatureModel::getProvider($providerId);
            if (!$provider) {
                throw new DigitalSignatureException('Provider not found.');
            }

            // The configured provider is always active; demo configuration
            // may only store local notes and run a simulated connection test.
            if ($action === 'provider_demo_config') {
                DigitalSignatureModel::updateProviderDemo($providerId, trim($_POST['demo_notes'] ?? '') ?: null);
                audit('DSIG_PROVIDER_DEMO_CONFIG', 'DigitalSignatureProvider', $providerId, [
                    'status' => $provider['Status'],
                    'demo'   => true,
                ]);
                redirect_with_flash($back, 'success', __('Demo configuration saved. No live provider connection was made.'));
            }

            if ($action === 'provider_test') {
                $message = __('Demo connection successful – no external provider API was contacted.');
                DigitalSignatureModel::recordProviderTest($providerId, $message);
                audit('DSIG_PROVIDER_TEST', 'DigitalSignatureProvider', $providerId, [
                    'result' => 'demo-simulation',
                ]);
                redirect_with_flash($back, 'success', $message);
            }

            redirect_with_flash($back, 'danger', __('Unknown provider action.'));
        } catch (DigitalSignatureException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('DSIG provider detail action error: ' . $e->getMessage());
            redirect_with_flash($back, 'danger',
                __('The action could not be completed: :message', ['message' => $e->getMessage()]));
        }
    }

    // =============================================================
    // Certificates (admin)
    // =============================================================

    public static function certificates(): void
    {
        require_role('admin');
        $user = current_user();

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            self::verifyOrRedirect(BASE_URL . '/pages/signature_certificates.php');
            self::handleCertificateAction($user);
        }

        $filters = [
            'q'        => trim($_GET['q'] ?? ''),
            'provider' => DigitalSignatureModel::getConfiguredProviderId(),
            'status'   => trim($_GET['status'] ?? ''),
        ];
        $page    = max(1, (int)($_GET['page'] ?? 1));
        $certPage = DigitalSignatureModel::getCertificatesFiltered($filters, $page, self::PAGE_SIZE);
        $providers = DigitalSignatureModel::getProviders(true);
        $accounts  = DigitalSignatureModel::getInternalSignerAccounts();

        require __DIR__ . '/../Views/signature/certificates.php';
    }

    private static function handleCertificateAction(array $user): void
    {
        $action = trim($_POST['post_action'] ?? '');
        $back   = BASE_URL . '/pages/signature_certificates.php';

        try {
            if ($action === 'certificate_create' || $action === 'certificate_update') {
                $isUpdate = $action === 'certificate_update';
                $configuredProviderId = DigitalSignatureModel::getConfiguredProviderId();
                $data = [
                    // Certificates always belong to the single configured provider.
                    'ProviderID'       => $configuredProviderId,
                    'CertificateAlias' => trim($_POST['certificate_alias'] ?? ''),
                    'SerialNumber'     => trim($_POST['serial_number'] ?? ''),
                    'SubjectDN'        => trim($_POST['subject_dn'] ?? ''),
                    'IssuerDN'         => trim($_POST['issuer_dn'] ?? ''),
                    'KeyAlgorithm'     => trim($_POST['key_algorithm'] ?? 'RSA'),
                    'KeySize'          => (int)($_POST['key_size'] ?? 2048),
                    'OwnerAccountID'   => (int)($_POST['owner_account_id'] ?? 0),
                    'ValidFrom'        => self::normalizeDate($_POST['valid_from'] ?? ''),
                    'ValidTo'          => self::normalizeDate($_POST['valid_to'] ?? ''),
                    'Status'           => in_array($_POST['status'] ?? '', ['Active', 'Inactive', 'PendingActivation'], true)
                        ? $_POST['status'] : 'Active',
                    'OrganizationName' => trim($_POST['organization_name'] ?? ''),
                    'TaxID'            => trim($_POST['tax_id'] ?? ''),
                    'CertificateType'  => trim($_POST['certificate_type'] ?? ''),
                    'SigningPurpose'   => trim($_POST['signing_purpose'] ?? ''),
                    'CreatedBy'        => (int)$user['account_id'],
                ];
                if (!$data['ProviderID'] || $data['CertificateAlias'] === '' || $data['SerialNumber'] === '') {
                    throw new DigitalSignatureException('Provider, alias and serial number are required.');
                }
                if (!$data['ValidFrom'] || !$data['ValidTo']) {
                    throw new DigitalSignatureException('Valid-from and valid-to dates are required.');
                }
                if (strtotime($data['ValidTo']) <= strtotime($data['ValidFrom'])) {
                    throw new DigitalSignatureException('Valid-to must be after valid-from.');
                }
                if (!DigitalSignatureModel::getProvider($data['ProviderID'])) {
                    throw new DigitalSignatureException('Selected provider not found.');
                }

                if ($isUpdate) {
                    $id = (int)($_POST['certificate_id'] ?? 0);
                    $existing = DigitalSignatureModel::getCertificate($id);
                    if (!$existing) {
                        throw new DigitalSignatureException('Certificate not found.');
                    }
                    if ($existing['Status'] === 'Revoked') {
                        throw new DigitalSignatureException('A revoked certificate cannot be edited.');
                    }
                    DigitalSignatureModel::updateCertificate($id, $data);
                    audit('DSIG_CERT_UPDATED', 'DigitalSignatureCertificate', $id, [
                        'alias' => $data['CertificateAlias'], 'serial' => $data['SerialNumber'],
                    ]);
                    redirect_with_flash($back, 'success', __('Demo certificate updated.'));
                }

                $id = DigitalSignatureModel::createCertificate($data);
                audit('DSIG_CERT_CREATED', 'DigitalSignatureCertificate', $id, [
                    'alias' => $data['CertificateAlias'], 'serial' => $data['SerialNumber'],
                ]);
                redirect_with_flash($back, 'success', __('Demo certificate created.'));
            }

            if ($action === 'certificate_toggle') {
                $id = (int)($_POST['certificate_id'] ?? 0);
                $cert = DigitalSignatureModel::getCertificate($id);
                if (!$cert) {
                    throw new DigitalSignatureException('Certificate not found.');
                }
                if ($cert['Status'] === 'Revoked') {
                    throw new DigitalSignatureException('A revoked certificate cannot be re-activated.');
                }
                $new = $cert['Status'] === 'Active' ? 'Inactive' : 'Active';
                DigitalSignatureModel::setCertificateStatus($id, $new);
                audit('DSIG_CERT_STATUS', 'DigitalSignatureCertificate', $id, ['status' => $new]);
                redirect_with_flash($back, 'success',
                    $new === 'Active' ? __('Demo certificate activated.') : __('Demo certificate deactivated.'));
            }

            if ($action === 'certificate_revoke') {
                $id = (int)($_POST['certificate_id'] ?? 0);
                $cert = DigitalSignatureModel::getCertificate($id);
                if (!$cert) {
                    throw new DigitalSignatureException('Certificate not found.');
                }
                DigitalSignatureModel::revokeCertificate($id, trim($_POST['revocation_reason'] ?? ''));
                audit('DSIG_CERT_REVOKED', 'DigitalSignatureCertificate', $id, [
                    'serial' => $cert['SerialNumber'],
                    'reason' => trim($_POST['revocation_reason'] ?? ''),
                ]);
                redirect_with_flash($back, 'warning', __('Demo certificate revoked. It can no longer be used for signing.'));
            }

            redirect_with_flash($back, 'danger', __('Unknown certificate action.'));
        } catch (DigitalSignatureException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('DSIG certificate action error: ' . $e->getMessage());
            $msg = $e instanceof PDOException && (string)$e->getCode() === '23000'
                ? __('That serial number is already registered.')
                : __('The action could not be completed: :message', ['message' => $e->getMessage()]);
            redirect_with_flash($back, 'danger', $msg);
        }
    }

    private static function normalizeDate(string $value): ?string
    {
        $value = trim($value);
        if ($value === '') {
            return null;
        }
        $ts = strtotime($value);
        return $ts ? date('Y-m-d H:i:s', $ts) : null;
    }

    // =============================================================
    // Signing requests
    // =============================================================

    public static function requests(): void
    {
        require_login();
        $user = current_user();

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            self::verifyOrRedirect(BASE_URL . '/pages/signing_requests.php');
            self::handleRequestAction($user, BASE_URL . '/pages/signing_requests.php');
        }

        $filters = [
            'q'        => trim($_GET['q'] ?? ''),
            'status'   => trim($_GET['status'] ?? ''),
            'contract' => (int)($_GET['contract'] ?? 0),
        ];
        $page = max(1, (int)($_GET['page'] ?? 1));
        $requestPage = DigitalSignatureModel::getRequestsFiltered($user, $filters, $page, self::PAGE_SIZE);

        $eligibleContracts = ($user['role'] === 'admin' || $user['role'] === 'staff')
            ? DigitalSignatureModel::getEligibleContracts($user)
            : [];

        $signerMap = [];
        if (!empty($eligibleContracts)) {
            foreach ($eligibleContracts as $c) {
                $signerMap[(int)$c['ContractID']] = DigitalSignatureModel::getSignerCandidates((int)$c['ContractID']);
            }
        }
        $certificates = ($user['role'] === 'admin' || $user['role'] === 'staff')
            ? DigitalSignatureModel::getUsableCertificates()
            : [];

        require __DIR__ . '/../Views/signature/requests.php';
    }

    public static function requestDetail(): void
    {
        require_login();
        $user = current_user();

        $requestId = (int)($_GET['id'] ?? $_POST['request_id'] ?? 0);
        $back = BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            self::verifyOrRedirect($back);
            self::handleRequestAction($user, $back);
        }

        $request = $requestId ? DigitalSignatureModel::getRequestForUser($requestId, $user) : null;
        if (!$request) {
            http_response_code(404);
            require __DIR__ . '/../Views/errors/404.php';
            return;
        }

        $record       = DigitalSignatureModel::getRecordByRequest($requestId);
        $verification = null;
        if ($record) {
            // Recheck this version on display, even if the last saved check passed.
            $check = DigitalSignatureSimulationService::verifyRecord((int)$record['RecordID'], $user, true);
            $record = $check['record'];
            $verification = [
                'status' => $record['VerificationStatus'],
                'verifiedAt' => $record['VerifiedAt'],
            ];
        }
        $auditTrail = ($user['role'] === 'admin' || $user['role'] === 'staff')
            ? DigitalSignatureModel::getRequestAuditTrail($requestId, 30)
            : [];
        $sequence = DigitalSignatureModel::getRequestSequenceInfo(
            (int)$request['ContractID'],
            $request['VersionID'] !== null ? (int)$request['VersionID'] : null,
            $requestId
        );

        require __DIR__ . '/../Views/signature/request_detail.php';
    }

    private static function handleRequestAction(array $user, string $back): void
    {
        $action = trim($_POST['post_action'] ?? '');
        $requestId = (int)($_POST['request_id'] ?? 0);

        try {
            if ($action === 'request_create') {
                if (!in_array($user['role'], ['admin', 'staff'], true)) {
                    throw new DigitalSignatureException('Access denied.');
                }
                self::createRequestFromPost($user);
                return; // createRequestFromPost redirects
            }

            if (!$requestId) {
                throw new DigitalSignatureException('Signing request not found.');
            }

            switch ($action) {
                case 'request_send':
                    DigitalSignatureSimulationService::sendForConfirmation($requestId, $user);
                    redirect_with_flash(
                        BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                        'success',
                        __('Request sent. The signer must now explicitly confirm before the demo signing runs.')
                    );
                    break;

                case 'request_confirm':
                    $result = DigitalSignatureSimulationService::confirmAndSimulate(
                        $requestId, $user,
                        isset($_POST['consent']) && $_POST['consent'] === '1',
                        trim($_POST['note'] ?? '') ?: null
                    );
                    if (!empty($result['alreadySigned'])) {
                        header('Location: ' . $back, true, 303);
                        exit;
                    }
                    if (!empty($result['signed'])) {
                        redirect_with_flash(
                            BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                            'success',
                            __('Confirmation recorded and the demo signature was generated. The contract itself was not marked as legally signed.')
                        );
                    } else {
                        redirect_with_flash(
                            BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                            'warning',
                            __('The demo signing failed: :reason', ['reason' => $result['reason'] ?? __('unknown reason')])
                        );
                    }
                    break;

                case 'request_reject':
                    DigitalSignatureSimulationService::rejectRequest(
                        $requestId, $user, trim($_POST['note'] ?? '') ?: null
                    );
                    redirect_with_flash(
                        BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                        'warning',
                        __('You rejected this signing request. No signature was generated.')
                    );
                    break;

                case 'request_cancel':
                    DigitalSignatureSimulationService::cancelRequest(
                        $requestId, $user, trim($_POST['note'] ?? '') ?: null
                    );
                    redirect_with_flash(
                        BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                        'warning',
                        __('Signing request cancelled.')
                    );
                    break;

                case 'request_verify':
                    $record = DigitalSignatureModel::getRecordByRequest($requestId);
                    if (!$record) {
                        throw new DigitalSignatureException('No signed record exists for this request.');
                    }
                    // The authorized verification page performs the check exactly once.
                    header('Location: ' . BASE_URL . '/pages/signature_verify.php?record=' . (int)$record['RecordID'], true, 303);
                    exit;


                default:
                    redirect_with_flash($back, 'danger', __('Unknown signing action.'));
            }
        } catch (DigitalSignatureException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('DSIG request action error (' . $action . '): ' . $e->getMessage());
            redirect_with_flash($back, 'warning',
                __('The action could not be completed: :message', ['message' => $e->getMessage()]));
        }
    }

    private static function createRequestFromPost(array $user): never
    {
        $back = BASE_URL . '/pages/signing_requests.php';
        try {
            $contractId = (int)($_POST['contract_id'] ?? 0);
            $signerId   = (int)($_POST['signer_account_id'] ?? 0);
            $certId     = (int)($_POST['certificate_id'] ?? 0);
            if (!$contractId || !$signerId || !$certId) {
                throw new DigitalSignatureException('Contract, signer and certificate are all required.');
            }
            $requestId = DigitalSignatureSimulationService::createRequest(
                $contractId, $signerId, $certId, $user
            );
            redirect_with_flash(
                BASE_URL . '/pages/signing_request_detail.php?id=' . $requestId,
                'success',
                __('Signing request created. Review it and send it to the signer for confirmation.')
            );
        } catch (DigitalSignatureException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('DSIG create request error: ' . $e->getMessage());
            $msg = $e instanceof PDOException && (string)$e->getCode() === '23000'
                ? __('A signing request for this contract version and signer already exists.')
                : __('The request could not be created: :message', ['message' => $e->getMessage()]);
            redirect_with_flash($back, 'danger', $msg);
        }
    }

    // =============================================================
    // History
    // =============================================================

    public static function history(): void
    {
        require_login();
        $user = current_user();

        $filters = [
            'q'    => trim($_GET['q'] ?? ''),
            'from' => trim($_GET['from'] ?? ''),
            'to'   => trim($_GET['to'] ?? ''),
        ];
        $page = max(1, (int)($_GET['page'] ?? 1));

        if (($_GET['export'] ?? '') === '1') {
            self::exportHistory($user, $filters);
        }

        $historyPage = DigitalSignatureModel::getHistoryFiltered($user, $filters, $page, self::PAGE_SIZE);
        require __DIR__ . '/../Views/signature/history.php';
    }

    private static function exportHistory(array $user, array $filters): never
    {
        $all = DigitalSignatureModel::getHistoryFiltered($user, $filters, 1, 10000);
        $fileName = 'signing_history_' . date('Ymd_His') . '.csv';

        audit('DSIG_HISTORY_EXPORT', 'DigitalSigningRecord', null, [
            'rows' => (int)$all['total'], 'filters' => $filters,
        ]);

        header('Content-Type: text/csv; charset=utf-8');
        header('Content-Disposition: attachment; filename="' . $fileName . '"');
        header('Cache-Control: no-store');
        $out = fopen('php://output', 'w');
        // UTF-8 BOM so Excel reads Vietnamese text correctly.
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, [
            'Record ID', 'Request ID', 'Contract Code', 'Contract Title', 'Version',
            'Signer', 'Signer Title', 'Certificate', 'Provider', 'Signed At',
            'Document SHA-256', 'Signature Value (Demo)', 'Verification Status', 'Verified At',
        ], ',', '"', '');
        foreach ($all['rows'] as $r) {
            fputcsv($out, [
                $r['RecordID'], $r['RequestCode'], $r['ContractCode'], $r['ContractTitle'],
                'v' . (int)$r['VersionNumber'], $r['SignerName'], $r['SignerTitle'] ?? '',
                $r['CertificateAlias'] ?? '', $r['ProviderName'] ?? '', $r['SignedAt'],
                $r['DocumentHash'], $r['SignatureValue'], $r['VerificationStatus'],
                $r['VerifiedAt'] ?? '',
            ], ',', '"', '');
        }
        fclose($out);
        exit;
    }

    // =============================================================
    // Verification + artifact
    // =============================================================

    public static function verify(): void
    {
        require_login();
        $user = current_user();

        $recordId = (int)($_GET['record'] ?? 0);
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            self::verifyOrRedirect(BASE_URL . '/pages/signature_verify.php?record=' . $recordId);
            self::handleRequestAction($user, BASE_URL . '/pages/signature_verify.php?record=' . $recordId);
        }

        $record = $recordId ? DigitalSignatureModel::getRecord($recordId) : null;
        $request = null;
        $result = null;
        $error = null;

        if (!$record) {
            $error = __('Signing record not found.');
        } else {
            $request = DigitalSignatureModel::getRequestForUser((int)$record['RequestID'], $user);
            if (!$request) {
                http_response_code(403);
                require __DIR__ . '/../Views/errors/404.php';
                return;
            }
            try {
                $result = DigitalSignatureSimulationService::verifyRecord($recordId, $user);
                $record = DigitalSignatureModel::getRecord($recordId);
            } catch (DigitalSignatureException $e) {
                $error = $e->getMessage();
            }
        }

        require __DIR__ . '/../Views/signature/verify.php';
    }

    public static function artifact(): void
    {
        require_login();
        $user = current_user();

        $recordId = (int)($_GET['record'] ?? 0);
        if (!$recordId) {
            http_response_code(400);
            exit(__('Invalid record ID.'));
        }
        $record = DigitalSignatureModel::getRecord($recordId);
        if (!$record) {
            http_response_code(404);
            exit(__('Signing record not found.'));
        }
        $request = DigitalSignatureModel::getRequestForUser((int)$record['RequestID'], $user);
        if (!$request) {
            http_response_code(403);
            exit(__('Access denied.'));
        }

        $path = DigitalSignatureSimulationService::artifactAbsolutePath($record);
        if (!$path || !is_file($path)) {
            http_response_code(404);
            exit(__('The demo artifact file is unavailable.'));
        }

        audit('DSIG_ARTIFACT_DOWNLOAD', 'DigitalSigningRecord', $recordId, [
            'requestCode' => $request['RequestCode'],
            'fileName'    => basename($path),
        ]);

        $downloadName = preg_replace('/[^\w\-]/', '_', (string)$request['RequestCode']) . '_demo.pdf';
        $disposition = (($_GET['inline'] ?? '') === '1') ? 'inline' : 'attachment';

        header('Content-Type: application/pdf');
        header('Content-Disposition: ' . $disposition . '; filename="' . $downloadName . '"');
        header('Content-Length: ' . filesize($path));
        header('Cache-Control: private, no-cache, no-store, must-revalidate');
        header('X-Content-Type-Options: nosniff');
        while (ob_get_level()) {
            ob_end_clean();
        }
        readfile($path);
        exit;
    }

    // =============================================================
    // Helpers
    // =============================================================

    private static function verifyOrRedirect(string $back): void
    {
        if (!verify_signing_post($back)) {
            redirect_with_flash($back, 'danger', __('Security token mismatch. Please try again.'));
        }
    }
}
