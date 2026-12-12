<?php
/**
 * Contract Proposal Detail (MVC Entry Point)
 *
 * Full read view of a ContractProposal for the Admin and External reviews,
 * including the linked Official Contract's documents once it exists.
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Models/RequestModel.php';
require_once __DIR__ . '/../app/Controllers/RequestController.php';

$proposal_id = (int)($_GET['id'] ?? 0);
RequestController::showProposal($proposal_id);
