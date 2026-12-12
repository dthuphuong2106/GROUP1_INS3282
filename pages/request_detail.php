<?php
/**
 * Contract Request Detail (MVC Entry Point)
 *
 * Shows the two independent approval conditions (Legal Review + Admin/Manager
 * Approval) for an InternalApproval contract request and allows authorized
 * users to complete them.
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Models/RequestModel.php';
require_once __DIR__ . '/../app/Controllers/RequestController.php';

$request_id = (int)($_GET['id'] ?? 0);
RequestController::showDetail($request_id);
