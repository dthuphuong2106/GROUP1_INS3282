<?php
/**
 * Digital Signature — Signing Request Detail (DEMO) — MVC Entry Point
 */

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/helpers.php';

require_once __DIR__ . '/../app/Models/DigitalSignatureModel.php';
require_once __DIR__ . '/../app/Services/DigitalSignatureSimulationService.php';
require_once __DIR__ . '/../app/Controllers/DigitalSignatureController.php';

DigitalSignatureController::requestDetail();
