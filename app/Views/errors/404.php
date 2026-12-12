<!DOCTYPE html>
<html lang="<?= e(current_language()) ?>">
<head>
  <meta charset="UTF-8">
  <title><?= te('Not Found') ?> — Vinamilk CDM</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<?= BASE_URL ?>/assets/css/app.css">
</head>
<body>
<div style="min-height:100vh; display:flex; align-items:center; justify-content:center; background:var(--color-bg); padding:24px;">
  <div style="text-align:center; max-width:420px;">
    <img src="<?= BASE_URL ?>/assets/img/brand/vinamilk-logo-sm.png" alt="Vinamilk"
         width="56" height="56"
         style="display:block;margin:0 auto 18px;border-radius:14px;box-shadow:0 10px 24px -12px rgba(10,25,45,.5);">
    <div style="font-size:64px; font-weight:800; color:var(--color-brand-navy); margin-bottom:8px;">404</div>
    <h2 style="font-size:21px; font-weight:700; margin-bottom:8px; color:var(--color-text-primary);"><?= te('Not Found') ?></h2>
    <p style="color:var(--color-text-secondary); font-size:15.5px; margin-bottom:24px;">
      <?= te('The item you requested does not exist or is not available to your account.') ?>
    </p>
    <a href="<?= BASE_URL ?>/index.php" class="btn btn-primary"><?= te('Return to Dashboard') ?></a>
  </div>
</div>
</body>
</html>
