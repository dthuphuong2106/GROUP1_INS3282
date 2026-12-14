<?php
/**
 * SignatureController
 *
 * Handles signature workflow form actions and the signed-document download.
 * Business rules live in SignatureService; this layer only does access checks,
 * input reading, CSRF (done by the caller) and flash redirects.
 */

require_once __DIR__ . '/../Models/SignatureModel.php';
require_once __DIR__ . '/../Services/SignatureService.php';

class SignatureController
{
    /** POST actions owned by this controller. */
    public const HANDLED_ACTIONS = [
        'initiate_signature',
        'signature_authorize',
        'signature_start_auto',
        'signature_confirm_external',
        'signature_confirm_admin',
        'signature_reject',
        'signature_finalize',
    ];

    public static function handlePost(int $contractId, array $user): void
    {
        $action = trim($_POST['post_action'] ?? '');
        $back   = BASE_URL . '/pages/contract_detail.php?id=' . $contractId;

        try {
            switch ($action) {
                case 'initiate_signature':
                    SignatureService::initiate($contractId, $user);
                    redirect_with_flash($back, 'success',
                        __('Contract sent for signature. The counterparty has been notified; content is now locked.'));
                    break;

                case 'signature_authorize':
                    $result = SignatureService::authorizeSigning(
                        $contractId, $user,
                        isset($_POST['consent']) && $_POST['consent'] === '1',
                        trim($_POST['note'] ?? '') ?: null
                    );
                    if (!empty($result['signed'])) {
                        redirect_with_flash($back, 'success',
                            __('Both parties authorized the same version. The contract was signed automatically.'));
                    } elseif (!empty($result['blocked'])) {
                        redirect_with_flash($back, 'warning',
                            __('Your authorization was recorded, but signing could not complete: :reason', ['reason' => ($result['reason'] ?? __('unknown reason'))]));
                    } else {
                        redirect_with_flash($back, 'success',
                            __('Your authorization was recorded. :reason', ['reason' => ($result['reason'] ?? '')]));
                    }
                    break;

                case 'signature_start_auto':
                    if (($user['role'] ?? '') !== 'admin') {
                        redirect_with_flash($back, 'danger', __('Access denied.'));
                    }
                    $result = SignatureService::startAutomaticSigning($contractId, $user);
                    if (!empty($result['signed'])) {
                        redirect_with_flash($back, 'success', __('The contract was signed automatically.'));
                    } elseif (!empty($result['blocked'])) {
                        redirect_with_flash($back, 'warning',
                            __('Automatic signing is blocked: :reason', ['reason' => ($result['reason'] ?? __('unknown reason'))]));
                    } else {
                        redirect_with_flash($back, 'info', $result['reason'] ?? __('Automatic signing is pending authorizations.'));
                    }
                    break;

                case 'signature_confirm_external':
                    $sigId = (int)($_POST['signature_id'] ?? 0);
                    $result = SignatureService::confirmExternal(
                        $sigId, $user,
                        isset($_POST['consent']) && $_POST['consent'] === '1',
                        trim($_POST['note'] ?? '') ?: null
                    );
                    if (($result['WorkflowStatus'] ?? '') === 'Signed') {
                        header('Location: ' . $back, true, 303);
                        exit;
                    }
                    redirect_with_flash($back, 'success',
                        __('Your confirmation has been recorded. The contract is now awaiting Vinamilk confirmation.'));
                    break;

                case 'signature_confirm_admin':
                    $sigId = (int)($_POST['signature_id'] ?? 0);
                    $result = SignatureService::confirmAdmin(
                        $sigId, $user,
                        isset($_POST['consent']) && $_POST['consent'] === '1',
                        trim($_POST['note'] ?? '') ?: null
                    );
                    redirect_with_flash($back, 'success',
                        __('Both parties confirmed the same version. The contract has been signed.'));
                    break;

                case 'signature_finalize':
                    if (($user['role'] ?? '') !== 'admin') {
                        redirect_with_flash($back, 'danger', __('Access denied.'));
                    }
                    $sigId = (int)($_POST['signature_id'] ?? 0);
                    SignatureService::finalize($sigId, $user);
                    redirect_with_flash($back, 'success', __('Signing completed successfully.'));
                    break;

                case 'signature_reject':
                    $sigId    = (int)($_POST['signature_id'] ?? 0);
                    $decision = trim($_POST['decision'] ?? '');
                    SignatureService::reject($sigId, $user, $decision, trim($_POST['note'] ?? '') ?: null);
                    redirect_with_flash($back, 'warning',
                        $decision === 'Rejected'
                            ? __('You rejected the contract. No signature was applied.')
                            : __('Modification requested. The contract has been returned for revision.'));
                    break;

                default:
                    redirect_with_flash($back, 'danger', __('Unknown signature action.'));
            }
        } catch (SignatureException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('Signature action error (' . $action . '): ' . $e->getMessage());
            // If both parties had confirmed, make the retry path explicit.
            redirect_with_flash($back, 'warning',
                __('The signing action could not be completed: :message No contract was marked as signed. You can retry.', ['message' => $e->getMessage()]));
        }
    }

    /**
     * Stream the signed PDF. Access: external users only for their own
     * counterparty; internal users may download. Only Signed rounds with an
     * existing file are served.
     */
    public static function download(): void
    {
        require_login();
        $user = current_user();

        $sigId = (int)($_GET['sig'] ?? 0);
        if (!$sigId) {
            http_response_code(400);
            exit(__('Invalid signature ID.'));
        }

        $sig = SignatureModel::getById($sigId);
        if (!$sig) {
            http_response_code(404);
            exit(__('Signature record not found.'));
        }

        if ($user['role'] === 'external') {
            if (!SignatureModel::externalAccountMatchesCounterparty(
                    (int)$user['account_id'], (int)$sig['CounterpartyID'])) {
                http_response_code(403);
                exit(__('Access denied.'));
            }
        }

        if (($sig['WorkflowStatus'] ?? '') !== 'Signed') {
            http_response_code(404);
            exit(__('This contract has not been signed yet.'));
        }

        $path = SignatureService::signedFilePath($sig);
        if ($path === null) {
            http_response_code(404);
            exit(__('Signed document file is unavailable.'));
        }

        audit('DOWNLOAD', 'Contract', (int)$sig['ContractID'], [
            'signatureReference' => $sig['SignatureReference'],
            'fileName'           => basename($path),
        ]);

        $downloadName = preg_replace('/[^\w\-]/', '_', $sig['ContractCode'])
                      . '_signed_v' . (int)$sig['ContractVersionNumber'] . '.pdf';

        $disposition = (($_GET['inline'] ?? '') === '1') ? 'inline' : 'attachment';

        header('Content-Type: application/pdf');
        header('Content-Disposition: ' . $disposition . '; filename="' . $downloadName . '"');
        header('Content-Length: ' . filesize($path));
        header('Cache-Control: private, no-cache, no-store, must-revalidate');
        header('X-Content-Type-Options: nosniff');
        while (ob_get_level()) { ob_end_clean(); }
        readfile($path);
        exit;
    }
}
