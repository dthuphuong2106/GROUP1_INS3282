    </main><!-- /.page-content -->
  </div><!-- /.main-wrapper -->
</div><!-- /.app-shell -->

<!-- ============================================================
     AI Chatbox — Floating assistant
     ============================================================ -->
<?php
// Pass runtime context to JS; contract_id is set by contract_detail pages.
$ai_contract_id = $ai_contract_id ?? 0;
?>
<script>
window.VNM_AI = {
  baseUrl:      "<?= BASE_URL ?>",
  csrfToken:    "<?= e(csrf_token()) ?>",
  role:         "<?= e($user['role']) ?>",
  userName:     "<?= e($user['name']) ?>",
  userInitials: "<?= e($user['initials']) ?>",
  contractId:   <?= (int)$ai_contract_id ?>
};
window.VNM_I18N = {
  lang:    "<?= e(current_language()) ?>",
  strings: <?= json_encode(js_translations(), JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>
};
</script>

<!-- Trigger button -->
<button class="ai-chat-trigger" id="aiChatTrigger" aria-label="<?= te('Open AI Assistant') ?>" aria-expanded="false">
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
       stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
  </svg>
  <span class="ai-unread-dot" aria-hidden="true"></span>
</button>

<!-- Chat panel -->
<div class="ai-chat-panel" id="aiChatPanel" role="dialog" aria-label="<?= te('AI Assistant') ?>" aria-modal="true">

  <!-- Header -->
  <div class="ai-chat-header">
    <div class="ai-chat-header-icon" aria-hidden="true">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
           stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <path d="M12 2a7 7 0 0 1 7 7c0 4-3 7-7 9-4-2-7-5-7-9a7 7 0 0 1 7-7z"/>
        <circle cx="12" cy="9" r="2"/>
      </svg>
    </div>
    <div class="ai-chat-header-text">
      <div class="ai-chat-header-title"><?= te('Vinamilk AI Assistant') ?></div>
      <div class="ai-chat-header-subtitle">
        <?php if ($user['role'] === 'admin'): ?><?= te('Manager / Admin mode') ?>
        <?php elseif ($user['role'] === 'staff'): ?><?= te('Staff mode') ?>
        <?php else: ?><?= te('Partner mode') ?><?php endif; ?>
      </div>
    </div>
    <div class="ai-chat-header-actions">
      <button class="ai-chat-icon-btn" id="aiChatClear" title="<?= te('Clear conversation') ?>" aria-label="<?= te('Clear conversation') ?>">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
             stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <polyline points="1 4 1 10 7 10"/><polyline points="23 20 23 14 17 14"/>
          <path d="M20.49 9A9 9 0 0 0 5.64 5.64L1 10m22 4-4.64 4.36A9 9 0 0 1 3.51 15"/>
        </svg>
      </button>
      <button class="ai-chat-icon-btn" id="aiChatClose" title="<?= te('Close') ?>" aria-label="<?= te('Close AI Assistant') ?>">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
             stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/>
        </svg>
      </button>
    </div>
  </div>

  <!-- Messages -->
  <div class="ai-chat-messages" id="aiChatMessages" aria-live="polite" aria-label="<?= te('Conversation') ?>"></div>

  <!-- Suggested questions (shown on first open) -->
  <div class="ai-suggestions" id="aiChatSuggestions" style="display:none;"></div>

  <!-- Input -->
  <div class="ai-chat-input-area">
    <div class="ai-chat-input-row">
      <textarea class="ai-chat-input" id="aiChatInput" rows="1" maxlength="8000"
                placeholder="<?= te('Ask about contracts, documents, or workflows…') ?>"
                aria-label="<?= te('Message input') ?>"></textarea>
      <button class="ai-chat-send-btn" id="aiChatSend" aria-label="<?= te('Send message') ?>">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
             stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="22" y1="2" x2="11" y2="13"/>
          <polygon points="22 2 15 22 11 13 2 9 22 2"/>
        </svg>
      </button>
    </div>
    <div class="ai-chat-hint"><?= te('Press Enter to send · Shift+Enter for new line') ?></div>
  </div>

</div><!-- /.ai-chat-panel -->

<script src="<?= BASE_URL ?>/assets/js/app.js"></script>
<script src="<?= BASE_URL ?>/assets/js/ai_chat.js?v=2"></script>
</body>
</html>
