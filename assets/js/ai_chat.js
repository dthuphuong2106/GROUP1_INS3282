/* ============================================================
   Vinamilk CDM — AI Chatbox & Contract Analysis  (ai_chat.js)
   Powered by Google Gemini API
   ============================================================ */

'use strict';

(function () {

  // ── Bootstrap ───────────────────────────────────────────────
  // VNM_AI is injected by layout_foot.php before this script runs:
  //   window.VNM_AI = { baseUrl, role, userName, userInitials, contractId }
  const cfg           = window.VNM_AI || {};
  const BASE_URL      = (cfg.baseUrl || '').replace(/\/$/, '');
  const CSRF_TOKEN    = cfg.csrfToken || '';
  const USER_ROLE     = cfg.role || 'staff';
  const USER_INITIALS = (cfg.userInitials || 'U').toUpperCase();
  const CONTRACT_ID   = Number(cfg.contractId || 0);
  const STORAGE_KEY   = 'vnm_ai_conv_' + USER_ROLE + '_' + CONTRACT_ID;
  const MAX_MESSAGE_LENGTH = 8000;

  // ── State ────────────────────────────────────────────────────
  let conversationId    = null;
  let initPromise       = null;
  let isLoading         = false;
  let suggestionsHidden = false;

  // ── DOM refs ─────────────────────────────────────────────────
  const triggerBtn    = document.getElementById('aiChatTrigger');
  const panel         = document.getElementById('aiChatPanel');
  const closeBtn      = document.getElementById('aiChatClose');
  const clearBtn      = document.getElementById('aiChatClear');
  const messagesEl    = document.getElementById('aiChatMessages');
  const suggestionsEl = document.getElementById('aiChatSuggestions');
  const inputEl       = document.getElementById('aiChatInput');
  const sendBtn       = document.getElementById('aiChatSend');

  if (!triggerBtn || !panel) return; // chatbox HTML not present

  // ── Open / Close ─────────────────────────────────────────────
  triggerBtn.addEventListener('click', () => togglePanel(true));
  closeBtn.addEventListener('click',   () => togglePanel(false));

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && panel.classList.contains('open')) togglePanel(false);
  });

  function togglePanel(open) {
    panel.classList.toggle('open', open);
    triggerBtn.setAttribute('aria-expanded', String(open));
    triggerBtn.classList.remove('has-unread');
    if (open) {
      inputEl.focus();
      if (!conversationId) restoreConversation();
    }
  }

  // ── Conversation init ─────────────────────────────────────────
  function rememberConversation(id) {
    try { sessionStorage.setItem(STORAGE_KEY, String(id)); } catch (_) {}
  }

  function forgetConversation() {
    try { sessionStorage.removeItem(STORAGE_KEY); } catch (_) {}
  }

  // Reuse the conversation started in this browser tab; fall back to a new one.
  function restoreConversation() {
    if (conversationId) return Promise.resolve(conversationId);
    if (initPromise) return initPromise;

    let savedId = 0;
    try { savedId = Number(sessionStorage.getItem(STORAGE_KEY) || 0); } catch (_) {}
    if (!savedId) return initConversation();

    initPromise = fetchPost('get_conversation', { conversation_id: savedId })
      .then(data => {
        const msgs = data && data.success && data.conversation && Array.isArray(data.conversation.messages)
          ? data.conversation.messages
          : null;
        if (msgs && msgs.length) {
          conversationId = savedId;
          msgs.forEach(m => {
            if (m.SenderType === 'user') appendUserMessage(m.Content);
            else appendBotMessage(m.Content);
          });
          scrollBottom();
          return conversationId;
        }
        forgetConversation();
        clearMessages();
        initPromise = null; // allow a fresh conversation to start
        return initConversation();
      })
      .catch(() => {
        forgetConversation();
        clearMessages();
        initPromise = null;
        return initConversation();
      })
      .finally(() => {
        initPromise = null;
      });

    return initPromise;
  }

  function initConversation() {
    if (conversationId) return Promise.resolve(conversationId);
    if (initPromise) return initPromise;

    initPromise = fetchPost('start_conversation', {
      title: CONTRACT_ID
        ? vnmT('js.ai.contractChat', 'Contract #:id Chat', { id: CONTRACT_ID })
        : vnmT('js.ai.defaultChat', 'Vinamilk AI Chat'),
      contract_id: CONTRACT_ID
    })
      .then(data => {
        if (data.success) {
          conversationId = data.conversation_id;
          rememberConversation(conversationId);
          if (data.welcome_message && !messagesEl.children.length) {
            appendBotMessage(data.welcome_message);
          }
          return conversationId;
        }
        appendError(data.error || vnmT('js.ai.couldNotStart', 'Could not start conversation.'));
        return null;
      })
      .catch(err => {
        appendError(vnmT('js.ai.serviceUnavailable', 'AI service is unavailable.') + ' ' + err.message);
        return null;
      })
      .finally(() => {
        initPromise = null;
      });

    return initPromise;
  }

  // ── Send message ──────────────────────────────────────────────
  sendBtn.addEventListener('click', sendMessage);
  inputEl.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      sendMessage();
    }
  });

  inputEl.addEventListener('input', () => {
    inputEl.style.height = 'auto';
    inputEl.style.height = Math.min(inputEl.scrollHeight, 120) + 'px';
  });

  async function sendMessage() {
    const text = inputEl.value.trim();
    if (!text || isLoading) return;

    if (text.length > MAX_MESSAGE_LENGTH) {
      appendError(vnmT('js.ai.tooLong',
        'Message is too long. Please limit messages to :max characters.',
        { max: MAX_MESSAGE_LENGTH.toLocaleString() }));
      return;
    }

    setLoading(true);

    // Resolve the conversation first so the welcome message keeps its place above the user's text.
    if (!conversationId) {
      await restoreConversation();
      if (!conversationId) {
        setLoading(false); // keep the typed text so the user can retry
        return;
      }
    }

    hideSuggestions();
    appendUserMessage(text);
    inputEl.value = '';
    inputEl.style.height = '';

    fetchPost('send_message', {
      conversation_id: conversationId,
      contract_id: CONTRACT_ID,
      message: text
    })
      .then(data => {
        if (data.success) {
          appendBotMessage(data.response);
        } else if (data.code === 'ai_unavailable') {
          appendError(vnmT('js.ai.notConfigured', '⚠ AI service is not configured. Please add GEMINI_API_KEY to the .env file.'));
        } else {
          appendError(data.error || vnmT('js.ai.failedResponse', 'Failed to get a response. Please try again.'));
        }
      })
      .catch(err => appendError(vnmT('js.ai.errorPrefix', 'Error:') + ' ' + err.message))
      .finally(() => setLoading(false));
  }

  // ── Clear conversation ────────────────────────────────────────
  clearBtn.addEventListener('click', () => {
    if (!conversationId) return;
    if (!confirm(vnmT('js.ai.clearConfirm', 'Clear this conversation and start over?'))) return;
    clearMessages();
    fetchPost('clear_conversation', { conversation_id: conversationId })
      .then(data => {
        if (data.success && data.welcome_message) appendBotMessage(data.welcome_message);
        suggestionsHidden = false;
        showSuggestions();
      })
      .catch(() => {});
  });

  // ── Suggestion chips ──────────────────────────────────────────
  const SUGGESTIONS_BY_ROLE = {
    admin: (window.VNM_I18N && window.VNM_I18N.lang === 'vi') ? [
      'Giải thích quy trình phê duyệt hợp đồng và các trạng thái.',
      'Quy trình phê duyệt hợp đồng và chuyển sang Active như thế nào?',
      'Hợp đồng nào sắp hết hạn trong 30 ngày tới?',
    ] : [
      'Explain the contract approval workflow and statuses.',
      'How does a contract move to Active status?',
      'Which contracts expire in the next 30 days?',
    ],
    staff: (window.VNM_I18N && window.VNM_I18N.lang === 'vi') ? [
      'Làm thế nào để tạo một yêu cầu hợp đồng / đề xuất mới?',
      'Trạng thái RevisionRequested nghĩa là gì và tôi cần làm gì?',
      'Làm thế nào để gửi một hợp đồng nháp để xem xét pháp lý?',
    ] : [
      'How do I create a new ContractRequest / proposal?',
      'What does RevisionRequested status mean and what should I do?',
      'How do I submit a Draft contract for legal review?',
    ],
    external: (window.VNM_I18N && window.VNM_I18N.lang === 'vi') ? [
      'Làm thế nào để xem xét đề xuất hợp đồng được gửi đến công ty tôi?',
      'Các trạng thái hợp đồng (Draft, PendingReview, Active...) có ý nghĩa gì?',
      'Làm thế nào để phản hồi yêu cầu tài liệu bổ sung?',
    ] : [
      'How do I review a contract proposal sent to my company?',
      'What do contract statuses (Draft, PendingReview, Active...) mean?',
      'How do I respond to a supplemental document request?',
    ],
  };

  function showSuggestions() {
    if (suggestionsHidden || !suggestionsEl) return;
    const baseList = SUGGESTIONS_BY_ROLE[USER_ROLE] || SUGGESTIONS_BY_ROLE.staff;
    const list = CONTRACT_ID > 0
      ? [window.VNM_I18N?.lang === 'vi' ? 'Tóm tắt trạng thái và yêu cầu hiện tại của hợp đồng này?' : 'Show this contract’s status and current requests.', ...baseList.slice(0, 3)]
      : baseList;

    suggestionsEl.innerHTML =
      `<div class="ai-suggestion-label">${window.VNM_I18N?.lang === 'vi' ? 'Câu hỏi gợi ý' : 'Suggested questions'}</div>` +
      list.map(q =>
        `<button class="ai-suggestion-btn" data-q="${escHtml(q)}">${escHtml(q)}</button>`
      ).join('');
    suggestionsEl.style.display = 'flex';
    suggestionsEl.querySelectorAll('.ai-suggestion-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        inputEl.value = btn.dataset.q;
        hideSuggestions();
        sendMessage();
      });
    });
  }

  function hideSuggestions() {
    suggestionsHidden = true;
    if (suggestionsEl) suggestionsEl.style.display = 'none';
  }

  showSuggestions();

  // ── Message renderers ────────────────────────────────────────
  function appendUserMessage(text) {
    removeTypingIndicator();
    const wrap = document.createElement('div');
    wrap.className = 'ai-msg ai-msg-user';
    wrap.innerHTML = `
      <div class="ai-msg-avatar ai-avatar-user">${escHtml(USER_INITIALS)}</div>
      <div class="ai-msg-content">
        <div class="ai-msg-bubble">${escHtml(text)}</div>
        <div class="ai-msg-time">${nowTime()}</div>
      </div>`;
    messagesEl.appendChild(wrap);
    scrollBottom();
  }

  function appendBotMessage(text) {
    removeTypingIndicator();
    const wrap = document.createElement('div');
    wrap.className = 'ai-msg ai-msg-bot';
    wrap.innerHTML = `
      <div class="ai-msg-avatar ai-avatar-bot">AI</div>
      <div class="ai-msg-content">
        <div class="ai-msg-bubble">${renderMarkdown(text)}</div>
        <div class="ai-msg-time">${nowTime()}</div>
      </div>`;
    messagesEl.appendChild(wrap);
    scrollBottom();
  }

  function appendError(msg) {
    removeTypingIndicator();
    const el = document.createElement('div');
    el.className = 'ai-msg-error';
    el.textContent = msg;
    messagesEl.appendChild(el);
    scrollBottom();
  }

  function setLoading(on) {
    isLoading = on;
    sendBtn.disabled = on;
    inputEl.disabled = on;
    if (on) {
      const typing = document.createElement('div');
      typing.id = 'aiTyping';
      typing.className = 'ai-msg ai-msg-bot';
      typing.innerHTML = `
        <div class="ai-msg-avatar ai-avatar-bot">AI</div>
        <div class="ai-msg-content">
          <div class="ai-typing"><span></span><span></span><span></span></div>
        </div>`;
      messagesEl.appendChild(typing);
      scrollBottom();
    } else {
      removeTypingIndicator();
    }
  }

  function removeTypingIndicator() {
    const el = document.getElementById('aiTyping');
    if (el) el.remove();
  }

  function clearMessages() {
    messagesEl.innerHTML = '';
  }

  function scrollBottom() {
    messagesEl.scrollTop = messagesEl.scrollHeight;
  }

  // ── Lightweight safe markdown renderer ───────────────────────
  function renderMarkdown(text) {
    if (!text) return '';
    const lines = String(text).replace(/\r\n/g, '\n').split('\n');
    const out   = [];
    let inList  = false;

    const formatInline = (line) => {
      let s = escHtml(line);
      s = s.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
      s = s.replace(/(^|[^*])\*([^*]+)\*/g, '$1<em>$2</em>');
      s = s.replace(/`([^`]+)`/g, '<code style="background:var(--color-border);padding:1px 4px;border-radius:3px;font-size:13px;">$1</code>');
      return s;
    };

    for (const rawLine of lines) {
      const headingMatch = rawLine.match(/^\s{0,3}#{1,4}\s+(.+)$/);
      const bulletMatch  = rawLine.match(/^\s*(?:[•\-*]|\d+\.)\s+(.+)$/);
      if (headingMatch) {
        if (inList) {
          out.push('</ul>');
          inList = false;
        }
        out.push('<div style="font-weight:700;margin:6px 0 3px;">' + formatInline(headingMatch[1]) + '</div>');
      } else if (bulletMatch) {
        if (!inList) {
          out.push('<ul style="margin:4px 0 6px 16px;list-style:disc;">');
          inList = true;
        }
        out.push('<li>' + formatInline(bulletMatch[1]) + '</li>');
      } else {
        if (inList) {
          out.push('</ul>');
          inList = false;
        }
        if (rawLine.trim() === '') {
          out.push('<br>');
        } else {
          out.push('<div>' + formatInline(rawLine) + '</div>');
        }
      }
    }
    if (inList) out.push('</ul>');
    return out.join('');
  }

  // ── Utilities ─────────────────────────────────────────────────
  function fetchPost(action, body = {}) {
    const form = new FormData();
    form.append('action', action);
    Object.entries(body).forEach(([k, v]) => form.append(k, v));
    return fetch(BASE_URL + '/api/chat.php?action=' + encodeURIComponent(action), {
      method:      'POST',
      credentials: 'same-origin',
      headers:     CSRF_TOKEN ? { 'X-CSRF-Token': CSRF_TOKEN } : {},
      body:        form,
    }).then(async r => {
      if (r.redirected && r.url && r.url.includes('login.php')) {
        throw new Error(vnmT('js.ai.sessionExpired', 'Session expired. Please refresh and sign in again.'));
      }
      const text = await r.text();
      let data = null;
      try { data = JSON.parse(text); } catch (_) {}
      if (!r.ok) {
        const msg = (data && data.error) ? data.error : (r.statusText || vnmT('js.ai.requestFailed', 'Request failed'));
        const err = new Error(msg);
        err.code = data && data.code ? data.code : null;
        throw err;
      }
      if (!data) throw new Error(vnmT('js.ai.invalidJson', 'Invalid JSON response from server.'));
      return data;
    });
  }

  function escHtml(str) {
    const d = document.createElement('div');
    d.textContent = String(str || '');
    return d.innerHTML;
  }

  function nowTime() {
    return new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
  }

})();


/* ============================================================
   AI Contract Analysis (contract_detail pages)
   ============================================================ */

(function () {
  const BASE_URL    = ((window.VNM_AI || {}).baseUrl || '').replace(/\/$/, '');
  const CONTRACT_ID = Number((window.VNM_AI || {}).contractId || 0);
  if (!CONTRACT_ID) return;

  const summaryBtn   = document.getElementById('aiSummaryBtn');
  const reviewBtn    = document.getElementById('aiReviewBtn');
  const refreshBtn   = document.getElementById('aiRefreshBtn');
  const analysisBody = document.getElementById('aiAnalysisBody');
  if (!analysisBody) return;

  let lastAction = null;

  if (summaryBtn) summaryBtn.addEventListener('click', () => runAnalysis('summarize', false));
  if (reviewBtn)  reviewBtn.addEventListener('click',  () => runAnalysis('review', false));
  if (refreshBtn) refreshBtn.addEventListener('click', () => {
    if (lastAction) runAnalysis(lastAction, true);
  });

  function setBusy(busy) {
    if (summaryBtn) summaryBtn.disabled = busy;
    if (reviewBtn)  reviewBtn.disabled  = busy;
    if (refreshBtn) refreshBtn.disabled = busy;
  }

  function runAnalysis(action, forceRefresh) {
    lastAction = action;
    setBusy(true);

    analysisBody.innerHTML = `
      <div class="ai-loading-state">
        <div class="ai-loading-spinner"></div>
        <span>${action === 'summarize'
          ? (forceRefresh
              ? vnmT('js.ai.reAnalysing', 'Re-analysing contract with Gemini…')
              : vnmT('js.ai.analysing', 'Analysing contract with Gemini…'))
          : (forceRefresh
              ? vnmT('js.ai.reReviewing', 'Re-running AI review with Gemini…')
              : vnmT('js.ai.reviewing', 'Reviewing contract with Gemini…'))}</span>
      </div>`;

    const form = new FormData();
    form.append('contract_id', CONTRACT_ID);
    form.append('language', window.VNM_I18N?.lang === 'vi' ? 'vi' : 'en');
    form.append('action', action);
    if (forceRefresh) form.append('force_refresh', '1');

    const csrfToken = (window.VNM_AI || {}).csrfToken || '';
    fetch(BASE_URL + '/api/ai_contract.php?action=' + encodeURIComponent(action), {
      method: 'POST',
      credentials: 'same-origin',
      headers: csrfToken ? { 'X-CSRF-Token': csrfToken } : {},
      body: form
    })
      .then(async r => {
        if (r.redirected && r.url && r.url.includes('login.php')) {
          throw new Error(vnmT('js.ai.sessionExpiredPage', 'Your session has expired. Please refresh the page and sign in again.'));
        }
        const text = await r.text();
        let data = null;
        try { data = JSON.parse(text); } catch (_) {}
        if (!data) {
          throw new Error(vnmT('js.ai.invalidHttp', 'Server returned an invalid response (HTTP :status).', { status: r.status }));
        }
        return data;
      })
      .then(data => {
        if (data.error) {
          if (data.code === 'ai_unavailable') {
            showUnavailable();
          } else {
            showFriendlyError(data.error, action);
          }
          return;
        }

        if (refreshBtn) refreshBtn.style.display = 'inline-flex';

        const meta = {
          model:      data.model || 'gemini-3.5-flash-lite',
          cached:     Boolean(data.cached),
          cachedAt:   data.cached_at || '',
          versionId:  data.version_id || null,
        };

        if (action === 'summarize' && data.summary) {
          renderSummary(data.summary, meta);
        } else if (action === 'review' && data.review) {
          renderReview(data.review, meta);
        } else {
          showFriendlyError(vnmT('js.ai.unexpectedPayload', 'Unexpected response payload from AI service.'), action);
        }
      })
      .catch(err => {
        showFriendlyError(vnmT('js.ai.unreachable', 'Unable to reach AI service: :message', { message: err.message }), action);
      })
      .finally(() => setBusy(false));
  }

  function showUnavailable() {
    if (refreshBtn) refreshBtn.style.display = 'none';
    analysisBody.innerHTML = `
      <div class="ai-unavailable">
        <strong>${escHtml(vnmT('js.ai.notConfiguredTitle', 'AI service not configured'))}</strong>
        ${escHtml(vnmT('js.ai.notConfiguredDesc', 'Add your GEMINI_API_KEY to the .env file to enable Gemini AI features.'))}
      </div>`;
  }

  function showFriendlyError(message, action) {
    analysisBody.innerHTML = `
      <div class="ai-msg-error" style="margin-bottom:10px;">
        <strong>${escHtml(vnmT('js.ai.analysisError', 'AI Analysis Error:'))}</strong> ${escHtml(message)}
      </div>
      <div style="text-align:right;">
        <button type="button" class="ai-refresh-inline" id="aiRetryInlineBtn">${escHtml(vnmT('js.ai.tryAgain', 'Try Again'))}</button>
      </div>`;
    const retryBtn = document.getElementById('aiRetryInlineBtn');
    if (retryBtn) {
      retryBtn.addEventListener('click', () => runAnalysis(action, true));
    }
  }

  function renderMetaBar(action, meta) {
    const cacheLabel = meta.cached
      ? vnmT('js.ai.cached', 'Cached') + (meta.versionId ? ' (vID #' + meta.versionId + ')' : '')
      : vnmT('js.ai.freshAnalysis', 'Fresh analysis');
    return `
      <div class="ai-meta-bar">
        <span class="ai-cache-pill">${escHtml(meta.model)} · ${escHtml(cacheLabel)}</span>
        <button type="button" class="ai-refresh-inline" id="aiReanalyzeInlineBtn" title="${escHtml(vnmT('js.ai.forceReanalyse', 'Force re-analyze with Gemini'))}">
          ↻ ${escHtml(vnmT('js.ai.reanalyse', 'Re-analyze'))}
        </button>
      </div>`;
  }

  function bindInlineRefresh(action) {
    const btn = document.getElementById('aiReanalyzeInlineBtn');
    if (btn) {
      btn.addEventListener('click', () => runAnalysis(action, true));
    }
  }

  // ── Render 12 Summary Sections ──────────────────────────────
  function renderSummary(s, meta) {
    const NOT_FOUND = 'Not found in document';
    const nf = v => (!v || v === NOT_FOUND || v === 'Not specified')
      ? `<span class="ai-summary-value not-found">${escHtml(vnmT('js.ai.notSpecified', 'Not specified'))}</span>`
      : `<span class="ai-summary-value">${escHtml(v)}</span>`;

    const listBlock = (title, items, emptyLabel, extraClass) => {
      const arr = Array.isArray(items) ? items.filter(x => x && String(x).trim() !== '') : [];
      let block = `<div class="ai-summary-section-title">${title}</div>`;
      if (arr.length) {
        block += `<ul class="ai-summary-list ${extraClass || ''}">${arr.map(i => `<li>${escHtml(i)}</li>`).join('')}</ul>`;
      } else {
        block += `<div class="ai-review-empty">${escHtml(emptyLabel || vnmT('js.ai.notSpecifiedDoc', 'Not specified in document.'))}</div>`;
      }
      return block;
    };

    const textBlock = (title, value, emptyLabel) => {
      const v = (value && value !== NOT_FOUND) ? value : '';
      return `<div class="ai-summary-section-title">${title}</div>
        <p class="ai-summary-text">${v ? escHtml(v) : escHtml(emptyLabel || vnmT('js.ai.notSpecifiedDoc', 'Not specified in document.'))}</p>`;
    };

    let html = renderMetaBar('summarize', meta);

    // 1. Extracted Contract Fields
    html += `
      <div class="ai-summary-section-title">${escHtml(vnmT('js.ai.extractedDetails', '1. Extracted Contract Details'))}</div>
      <div class="ai-summary-grid">
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.partnerName', 'Partner Name'))}</div>
          <div>${nf(s.partner_name)}</div>
        </div>
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.contractType', 'Contract Type'))}</div>
          <div>${nf(s.contract_type)}</div>
        </div>
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.startDate', 'Start Date'))}</div>
          <div>${nf(s.start_date)}</div>
        </div>
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.endDate', 'End Date'))}</div>
          <div>${nf(s.end_date)}</div>
        </div>
        <div class="ai-summary-item" style="grid-column:1/-1">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.contractValue', 'Contract Value'))}</div>
          <div>${nf(s.contract_value)}</div>
        </div>
      </div>`;

    // 2. Main Content Summary
    html += `
      <hr class="ai-summary-divider">
      <div class="ai-summary-section-title">${escHtml(vnmT('js.ai.mainSummary', '2. Main Content Summary'))}</div>
      <p class="ai-summary-text">${s.summary ? escHtml(s.summary) : escHtml(vnmT('js.ai.noSummary', 'No summary available.'))}</p>`;

    // 3. Key Clauses & Obligations
    html += `
      <hr class="ai-summary-divider">
      ${listBlock(escHtml(vnmT('js.ai.keyClauses', '3. Key Clauses & Obligations')), s.key_obligations, vnmT('js.ai.noObligations', 'No specific obligations extracted from document.'))}`;

    // 4. Missing Information in Document
    html += `
      <hr class="ai-summary-divider">
      <div class="ai-summary-section-title" style="color:var(--color-warning);">${escHtml(vnmT('js.ai.missingInfo', '4. Missing / Unclear Information'))}</div>`;
    if (s.missing_info && s.missing_info.length) {
      html += `<ul class="ai-summary-list missing">
        ${s.missing_info.map(m => `<li>${escHtml(m)}</li>`).join('')}
      </ul>`;
    } else {
      html += `<div class="ai-review-empty">${escHtml(vnmT('js.ai.noMissing', '✓ No missing document fields detected.'))}</div>`;
    }

    // 5. Parties & Representatives
    const p = s.parties || {};
    html += `
      <hr class="ai-summary-divider">
      <div class="ai-summary-section-title">${escHtml(vnmT('js.ai.parties', '5. Parties & Representatives'))}</div>
      <div class="ai-summary-grid">
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.firstParty', 'First Party'))}</div>
          <div>${nf(p.first_party)}</div>
        </div>
        <div class="ai-summary-item">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.secondParty', 'Second Party'))}</div>
          <div>${nf(p.second_party)}</div>
        </div>
        <div class="ai-summary-item" style="grid-column:1/-1">
          <div class="ai-summary-label">${escHtml(vnmT('js.ai.representatives', 'Representatives'))}</div>
          <div>${nf(p.representatives)}</div>
        </div>
      </div>`;

    // 6. Contract Scope
    html += `<hr class="ai-summary-divider">${textBlock(escHtml(vnmT('js.ai.scope', '6. Contract Scope')), s.contract_scope)}`;

    // 7. Key Terms & Conditions
    html += `<hr class="ai-summary-divider">${listBlock(escHtml(vnmT('js.ai.terms', '7. Key Terms & Conditions')), s.key_terms)}`;

    // 8. Payment & Delivery Conditions
    const paymentDelivery = [].concat(
      Array.isArray(s.payment_terms) ? s.payment_terms : [],
      Array.isArray(s.delivery_conditions) ? s.delivery_conditions : []
    );
    html += `<hr class="ai-summary-divider">${listBlock(escHtml(vnmT('js.ai.payment', '8. Payment & Delivery Terms')), paymentDelivery)}`;

    // 9. Rights & Responsibilities
    html += `<hr class="ai-summary-divider">${listBlock(escHtml(vnmT('js.ai.rights', '9. Rights & Responsibilities')), s.rights_obligations)}`;

    // 10. Duration & Important Dates
    html += `<hr class="ai-summary-divider">${textBlock(escHtml(vnmT('js.ai.duration', '10. Contract Duration')), s.contract_duration)}`;
    html += `${listBlock(escHtml(vnmT('js.ai.importantDates', 'Important Dates')), s.important_dates)}`;

    // 11. Potential Inconsistencies
    html += `<hr class="ai-summary-divider">${listBlock(escHtml(vnmT('js.ai.inconsistencies', '11. Potential Inconsistencies')), s.inconsistencies, vnmT('js.ai.noInconsistencies', 'No inconsistencies detected.'), 'missing')}`;

    // 12. Items Requiring Human Review
    html += `<hr class="ai-summary-divider">${listBlock(escHtml(vnmT('js.ai.humanReview', '12. Items Requiring Human Review')), s.human_review_items, vnmT('js.ai.noHumanReview', 'No items flagged for human review.'))}`;

    html += `<p style="font-size:13px;color:var(--color-text-muted);margin-top:12px;text-align:right;">
      ${escHtml(vnmT('js.ai.disclaimer', '⚠ AI-generated summary. Verify against the original contract document.'))}</p>`;

    analysisBody.innerHTML = html;
    bindInlineRefresh('summarize');
  }

  // ── Render 4 Review Sections ────────────────────────────────
  function renderReview(r, meta) {
    const risk = (r.overall_risk || 'medium').toLowerCase();
    const riskLabel = {
      low:    vnmT('js.ai.risk.low', 'Low Risk'),
      medium: vnmT('js.ai.risk.medium', 'Medium Risk'),
      high:   vnmT('js.ai.risk.high', 'High Risk'),
    }[risk] || vnmT('js.ai.risk.medium', 'Medium Risk');

    let html = renderMetaBar('review', meta);

    html += `
      <div class="ai-risk-banner ${escHtml(risk)}">
        ${escHtml(vnmT('js.ai.overallRisk', 'Overall Risk:'))} <strong>${escHtml(riskLabel)}</strong>
      </div>`;

    if (r.summary) {
      html += `<p class="ai-summary-text" style="margin-bottom:14px;">${escHtml(r.summary)}</p>`;
    }

    // 1. Cross-Check Inconsistencies
    const inconsistencies = Array.isArray(r.inconsistencies) ? r.inconsistencies : [];
    html += `<div class="ai-review-section">
      <div class="ai-review-section-title inconsistent">${escHtml(vnmT('js.ai.crossCheck', '1. Data Cross-Check & Inconsistencies (:count)', { count: inconsistencies.length }))}</div>`;
    if (inconsistencies.length) {
      inconsistencies.forEach(item => {
        const sev = (item.severity || 'medium').toLowerCase();
        const badge = `<span class="ai-review-badge ${escHtml(sev)}">${escHtml(vnmT('js.ai.sev.' + sev, sev))}</span>`;
        html += `<div class="ai-review-item">
          <div class="ai-review-item-title">${escHtml(item.issue || '')}${badge}</div>
          ${item.detail ? `<div class="ai-review-item-detail">${escHtml(item.detail)}</div>` : ''}
        </div>`;
      });
    } else {
      html += `<div class="ai-review-empty">${escHtml(vnmT('js.ai.noMismatch', '✓ No date, value, company name, or tax code mismatches detected.'))}</div>`;
    }
    html += `</div>`;

    // 2. Missing Clauses / Information per ContractTypeID Checklist
    const missing = Array.isArray(r.missing_information) ? r.missing_information : [];
    html += `<div class="ai-review-section">
      <div class="ai-review-section-title missing">${escHtml(vnmT('js.ai.missingClauses', '2. Missing Clauses (Type Checklist) (:count)', { count: missing.length }))}</div>`;
    if (missing.length) {
      missing.forEach(item => {
        const imp = (item.importance || 'medium').toLowerCase();
        const badge = `<span class="ai-review-badge ${escHtml(imp)}">${escHtml(vnmT('js.ai.sev.' + imp, imp))}</span>`;
        html += `<div class="ai-review-item">
          <div class="ai-review-item-title">${escHtml(item.item || '')}${badge}</div>
          ${item.suggestion ? `<div class="ai-review-item-detail">${escHtml(item.suggestion)}</div>` : ''}
        </div>`;
      });
    } else {
      html += `<div class="ai-review-empty">${escHtml(vnmT('js.ai.allClausesCovered', '✓ All mandatory clauses for this contract type appear covered.'))}</div>`;
    }
    html += `</div>`;

    // 3. Risky / Unfavorable Clauses
    const risky = Array.isArray(r.risky_clauses) ? r.risky_clauses : [];
    html += `<div class="ai-review-section">
      <div class="ai-review-section-title risky">${escHtml(vnmT('js.ai.riskyClauses', '3. Risky / Unfavorable Clauses (:count)', { count: risky.length }))}</div>`;
    if (risky.length) {
      risky.forEach(item => {
        const lvl = (item.risk_level || 'medium').toLowerCase();
        const badge = `<span class="ai-review-badge ${escHtml(lvl)}">${escHtml(vnmT('js.ai.sev.' + lvl, lvl))}</span>`;
        html += `<div class="ai-review-item">
          <div class="ai-review-item-title">${escHtml(item.clause || '')}${badge}</div>
          ${item.explanation ? `<div class="ai-review-item-detail">${escHtml(item.explanation)}</div>` : ''}
          ${item.recommendation ? `<div class="ai-review-item-question">${escHtml(vnmT('js.ai.suggestion', 'Suggestion:'))} ${escHtml(item.recommendation)}</div>` : ''}
        </div>`;
      });
    } else {
      html += `<div class="ai-review-empty">${escHtml(vnmT('js.ai.noRisky', '✓ No high-risk or unfavorable clauses flagged.'))}</div>`;
    }
    html += `</div>`;

    // 4. Clarification Questions for Counterparty (ContractRequest)
    const questions = Array.isArray(r.clarification_questions)
      ? r.clarification_questions
      : (Array.isArray(r.review_items) ? r.review_items : []);
    html += `<div class="ai-review-section">
      <div class="ai-review-section-title items">${escHtml(vnmT('js.ai.questions', '4. Questions for Counterparty / ContractRequest (:count)', { count: questions.length }))}</div>`;
    if (questions.length) {
      questions.forEach(item => {
        const title = item.topic || item.item || '';
        const category = window.VNM_I18N?.lang === 'vi'
          ? ({legal: 'Pháp lý', commercial: 'Thương mại', operational: 'Vận hành'}[item.category] || '')
          : item.category;
        const cat   = category ? `<span class="ai-review-badge low" style="background:var(--color-accent-soft);color:var(--color-brand-blue);border-color:var(--color-border);">${escHtml(category)}</span>` : '';
        html += `<div class="ai-review-item">
          <div class="ai-review-item-title">${escHtml(title)}${cat}</div>
          ${item.question ? `<div class="ai-review-item-question">${escHtml(item.question)}</div>` : ''}
        </div>`;
      });
    } else {
      html += `<div class="ai-review-empty">${escHtml(vnmT('js.ai.noQuestions', '✓ No additional clarification questions needed.'))}</div>`;
    }
    html += `</div>`;

    html += `<p style="font-size:13px;color:var(--color-text-muted);margin-top:12px;text-align:right;">
      ${escHtml(vnmT('js.ai.reviewDisclaimer', '⚠ AI suggestions only. The final review & approval decision remains with Vinamilk reviewers.'))}</p>`;

    analysisBody.innerHTML = html;
    bindInlineRefresh('review');
  }

  function escHtml(str) {
    const d = document.createElement('div');
    d.textContent = String(str || '');
    return d.innerHTML;
  }

})();
