<?php
/**
 * Signed Contract Download (MVC Entry Point)
 *
 * Streams the generated signed PDF for a completed signature round.
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Models/SignatureModel.php';
require_once __DIR__ . '/../app/Services/SignatureService.php';
require_once __DIR__ . '/../app/Controllers/SignatureController.php';

SignatureController::download();
