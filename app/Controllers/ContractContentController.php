<?php
/**
 * ContractContentController
 *
 * Handles generation / editing / finalizing of structured contract content and
 * streams the contract PDF (preview/download).
 *
 *   POST actions (delegated from ContractController after CSRF check):
 *     content_generate  - build content from the DB template
 *     content_save      - persist edited article bodies
 *     content_finalize  - render PDF and store as current MainContract version
 *
 *   GET (pages/contract_content.php):
 *     action=edit      -> edit form (HTML)
 *     action=preview   -> stream contract PDF inline
 *     action=download  -> stream contract PDF as attachment
 */

require_once __DIR__ . '/../Models/ContractModel.php';
require_once __DIR__ . '/../Models/SignatureModel.php';
require_once __DIR__ . '/../Services/ContractContentService.php';
require_once __DIR__ . '/../Services/SignatureService.php';

class ContractContentController
{
    public const HANDLED_ACTIONS = ['content_generate', 'content_save', 'content_finalize'];

    // -------------------------------------------------------------
    // POST
    // -------------------------------------------------------------

    public static function handlePost(int $contractId, array $user): void
    {
        $back = BASE_URL . '/pages/contract_detail.php?id=' . $contractId;
        $action = trim($_POST['post_action'] ?? '');

        try {
            $contract = ContractModel::getById($contractId);
            if (!$contract) {
                throw new ContractContentException(__('Contract not found.'));
            }
            self::assertCanEdit($contract, $user, 'web');

            switch ($action) {
                case 'content_generate':
                    $before = ContractContentService::getLatest($contractId);
                    $r = ContractContentService::generate($contractId, $user);
                    $after = ContractContentService::getLatest($contractId);
                    if (self::contentHash($before) !== self::contentHash($after)) {
                        SignatureService::invalidateAuthorizationsForContract(
                            $contractId, $user, 'contract content was regenerated'); 
                    }
                    $missing = count($r['content']['missing'] ?? []);
                    $msg = __('Contract content generated from the template.');
                    if ($missing > 0) {
                        $msg .= ' ' . __(':count field(s) are missing — open "Edit Content" to complete the highlighted placeholders.', ['count' => $missing]);
                    }
                    redirect_with_flash($back, 'success', $msg);
                    break;

                case 'content_save':
                    $sections = $_POST['sections'] ?? [];
                    if (!is_array($sections)) {
                        throw new ContractContentException(__('Invalid content data.'));
                    }
                    $before = ContractContentService::getLatest($contractId);
                    ContractContentService::saveEdits($contractId, $user, $sections);
                    $after = ContractContentService::getLatest($contractId);
                    $changed = self::contentHash($before) !== self::contentHash($after);
                    if ($changed) {
                        SignatureService::invalidateAuthorizationsForContract(
                            $contractId, $user, 'contract content was edited');
                    }
                    redirect_with_flash($back, 'success',
                        __('Contract content saved as a draft.')
                        . ($changed ? ' ' . __('Any previous signing authorization was invalidated and must be given again.') : ''));
                    break;

                case 'content_finalize':
                    $r = ContractContentService::finalize($contractId, $user, StaffAttachment::prepare($user));
                    $msg = __('Contract version v:version finalized as the official contract.', ['version' => $r['VersionNumber']]);

                    // Automatic signing: validates both parties' authorizations
                    // against the finalized content and signs only if both match.
                    try {
                        $sign = SignatureService::startAutomaticSigning($contractId, $user);
                    } catch (Throwable $e) {
                        error_log('Automatic signing after finalize failed: ' . $e->getMessage());
                        $sign = ['signed' => false, 'blocked' => true, 'reason' => $e->getMessage()];
                    }

                    if (!empty($sign['signed'])) {
                        $msg .= ' ' . __('Both parties had valid signing authorization, so the contract was signed automatically.');
                        redirect_with_flash($back, 'success', $msg);
                    } elseif (!empty($sign['blocked'])) {
                        $msg .= ' ' . __('Automatic signing is blocked: :reason The contract remains unsigned.', ['reason' => ($sign['reason'] ?? __('unknown reason'))]);
                        redirect_with_flash($back, 'warning', $msg);
                    } else {
                        $msg .= ' ' . __('Automatic signing is pending: :reason The contract will be signed automatically once both parties authorize this exact version.', ['reason' => ($sign['reason'] ?? __('awaiting signing authorization'))]);
                        redirect_with_flash($back, 'warning', $msg);
                    }
                    break;

                default:
                    redirect_with_flash($back, 'danger', __('Unknown content action.'));
            }
        } catch (AttachmentError|ContractContentException $e) {
            redirect_with_flash($back, 'danger', $e->getMessage());
        } catch (Throwable $e) {
            error_log('Contract content action error (' . $action . '): ' . $e->getMessage());
            redirect_with_flash($back, 'danger', __('The content action could not be completed: :message', ['message' => $e->getMessage()]));
        }
    }

    // -------------------------------------------------------------
    // GET
    // -------------------------------------------------------------

    public static function serve(): void
    {
        require_login();
        $user = current_user();

        $contractId = (int)($_GET['contract'] ?? 0);
        $action     = trim($_GET['action'] ?? 'view');

        $contract = ContractModel::getById($contractId);
        if (!$contract) {
            http_response_code(404);
            exit(__('Contract not found.'));
        }

        // External users may only touch their own counterparty's contracts.
        if ($user['role'] === 'external'
            && !self::externalMatches((int)$user['account_id'], (int)$contract['CounterpartyID'])) {
            http_response_code(403);
            exit(__('Access denied.'));
        }

        if ($action === 'edit') {
            self::assertCanEdit($contract, $user, 'web');

            $content = ContractContentService::getLatest($contractId);
            if (!$content) {
                ContractContentService::generate($contractId, $user);
                $content = ContractContentService::getLatest($contractId);
            }
            if (!$content) {
                http_response_code(404);
                exit(__('Could not load or create contract content.'));
            }

            $page_title = __('Edit Contract Content — :code', ['code' => $contract['ContractCode']]);
            $active_nav = 'contracts';
            $breadcrumbs = [
                ['label' => __('Contracts'), 'url' => BASE_URL . '/pages/contracts.php'],
                ['label' => $contract['ContractCode'], 'url' => BASE_URL . '/pages/contract_detail.php?id=' . $contractId],
                ['label' => __('Edit Content')],
            ];
            require __DIR__ . '/../Views/contracts/content_edit.php';
            return;
        }

        // preview / download / view(PDF)
        $content = ContractContentService::getLatest($contractId);
        if (!$content) {
            http_response_code(404);
            exit(__('No contract content has been generated for this contract yet.'));
        }

        $inline = ($action !== 'download');

        // External users may review the current content once the contract has
        // been approved (so they can give a prior signing authorization), and
        // always see the finalized document they are signing.
        if ($user['role'] === 'external'
            && $content['Status'] !== 'Finalized'
            && !in_array($contract['Status'], ['Approved', 'Active', 'Signed'], true)) {
            http_response_code(404);
            exit(__('The contract document is not available for viewing yet.'));
        }

        // Prefer the stored finalized version file (the exact document signed).
        if ($content['Status'] === 'Finalized') {
            $ver = SignatureModel::getMainContractVersion($contractId);
            if ($ver && !empty($ver['VersionID']) && (int)$ver['VersionID'] === (int)$content['VersionID']
                && !empty($ver['FilePath'])) {
                $rel  = ltrim((string)$ver['FilePath'], '/');
                $abs  = rtrim(BASE_PATH, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR
                      . str_replace(['/', '\\'], DIRECTORY_SEPARATOR, $rel);
                $base = realpath(BASE_PATH . DIRECTORY_SEPARATOR . 'storage');
                $real = realpath($abs);
                if ($real && $base && strpos($real, $base) === 0 && is_file($real)) {
                    self::streamFile($real, self::downloadName($contract), $inline);
                }
            }
        }

        // Internal users always get an on-the-fly render. External users may
        // render a draft for review (access already gated above), but a
        // finalized version whose stored file is missing must not be replaced
        // by a re-render.
        if ($user['role'] === 'external' && $content['Status'] === 'Finalized') {
            http_response_code(404);
            exit(__('The finalized contract document file is unavailable. Please contact Vinamilk.'));
        }

        $bytes = ContractContentService::renderPdf($content['data'], [
            'signed' => false,
            'footer' => 'Bản hợp đồng',
            'code'   => (string)$contract['ContractCode'],
        ]);
        self::streamBytes($bytes, self::downloadName($contract), $inline);
    }

    private static function contentHash(?array $content): string
    {
        return $content ? hash('sha256', (string)($content['ContentJSON'] ?? '')) : '';
    }

    // -------------------------------------------------------------
    // Access helpers
    // -------------------------------------------------------------

    private static function assertCanEdit(array $contract, array $user, string $mode): void
    {
        $allowed = false;
        if (($user['role'] ?? '') === 'admin') {
            $allowed = true;
        } elseif (($user['role'] ?? '') === 'staff') {
            $ownerAccount = (int) db_query(
                "SELECT AccountID FROM Staff WHERE StaffID = ?",
                [$contract['OwnerStaffID']]
            )->fetchColumn();
            $allowed = $ownerAccount > 0 && $ownerAccount === (int)$user['account_id'];
        }

        if (!$allowed) {
            if ($mode === 'web') {
                http_response_code(403);
                exit(__('Access denied: only the contract owner or a Manager/Admin can edit the contract content.'));
            }
            throw new ContractContentException(__('You are not authorized to edit this contract content.'));
        }

        // Mutations are blocked once the contract is signed or signing is active.
        if ($contract['Status'] === 'Signed') {
            if ($mode === 'web' && ($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'GET'
                && (($_GET['action'] ?? '') === 'edit')) {
                http_response_code(403);
                exit(__('This contract is signed and locked; its content cannot be edited.'));
            }
        }
    }

    private static function externalMatches(int $accountId, int $counterpartyId): bool
    {
        return (bool) db_query(
            "SELECT 1 FROM Contact WHERE AccountID = ? AND CounterpartyID = ? LIMIT 1",
            [$accountId, $counterpartyId]
        )->fetchColumn();
    }

    // -------------------------------------------------------------
    // Streaming
    // -------------------------------------------------------------

    private static function downloadName(array $contract): string
    {
        return preg_replace('/[^\w\-]/', '_', (string)$contract['ContractCode']) . '_contract.pdf';
    }

    private static function streamFile(string $path, string $name, bool $inline): never
    {
        $disposition = $inline ? 'inline' : 'attachment';
        header('Content-Type: application/pdf');
        header('Content-Disposition: ' . $disposition . '; filename="' . $name . '"');
        header('Content-Length: ' . filesize($path));
        header('Cache-Control: private, no-cache, no-store, must-revalidate');
        header('X-Content-Type-Options: nosniff');
        while (ob_get_level()) { ob_end_clean(); }
        readfile($path);
        exit;
    }

    private static function streamBytes(string $bytes, string $name, bool $inline): never
    {
        $disposition = $inline ? 'inline' : 'attachment';
        header('Content-Type: application/pdf');
        header('Content-Disposition: ' . $disposition . '; filename="' . $name . '"');
        header('Content-Length: ' . strlen($bytes));
        header('Cache-Control: private, no-cache, no-store, must-revalidate');
        header('X-Content-Type-Options: nosniff');
        while (ob_get_level()) { ob_end_clean(); }
        echo $bytes;
        exit;
    }
}
