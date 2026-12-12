<?php
/**
 * Contract Content (MVC Entry Point)
 *
 * Edit form (action=edit) and contract PDF streaming (preview/download).
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Models/ContractModel.php';
require_once __DIR__ . '/../app/Models/SignatureModel.php';
require_once __DIR__ . '/../app/Services/ContractContentService.php';
require_once __DIR__ . '/../app/Controllers/ContractContentController.php';

ContractContentController::serve();
