// Calendaria Duastella website: sign-in and plan choice (with checkout), the
// success-page status check and app-download links. Talks to the server's API under `/api` (same origin).
(function () {
  'use strict';

  // Where the app-download buttons point. `null` shows "coming soon".
  var STORE_LINKS = {
    android: 'https://play.google.com/store/apps/details?id=com.duastella.app',
    ios: null,
  };

  // The account the last checkout was for (the server answers it), so the
  // success page can poll its status.
  var USER_ID_KEY = 'calendaria.userId';
  // Same rule as the server's USER_ID_PATTERN (server/src/payments.js).
  var USER_ID_PATTERN = /^[A-Za-z0-9._:-]{1,128}$/;

  function storageGet(key) {
    try { return window.localStorage.getItem(key); } catch (e) { return null; }
  }

  function storageSet(key, value) {
    try { window.localStorage.setItem(key, value); } catch (e) { /* private mode */ }
  }

  // Translations come from js/i18n.js; `setText` keeps the key on the element
  // so the message is re-translated if the visitor switches language.
  var i18n = window.DuastellaI18n;

  function showNotice(el, kind, key, vars) {
    if (!el) return;
    el.className = 'notice ' + kind;
    i18n.setText(el, key, vars);
    el.hidden = false;
  }

  function hideNotice(el) {
    if (el) el.hidden = true;
  }

  function storageRemove(key) {
    try { window.localStorage.removeItem(key); } catch (e) { /* private mode */ }
  }

  // --- Sign-in and plans (login.html) --------------------------------------
  //
  // Every plan on the home page links to /login?plan=<id>. The visitor signs
  // in with Google or with email and password (or creates the account, or
  // resets the password with a 6-digit email code), then sees the three
  // plans with their prices and everything each includes, the chosen one
  // marked. A paid plan starts Stripe Checkout for the signed-in account;
  // Free just points to the app.

  // The session token from the sign-in routes, and its email.
  var SESSION_KEY = 'calendaria.session';
  var EMAIL_KEY = 'calendaria.email';
  var PLAN_IDS = ['free', 'monthly', 'yearly'];
  var EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

  // fetch() that resolves to { status, body } (body null when not JSON).
  function api(method, path, payload, token) {
    var headers = { 'Content-Type': 'application/json' };
    if (token) headers.Authorization = 'Bearer ' + token;
    return fetch(path, {
      method: method,
      headers: headers,
      body: payload ? JSON.stringify(payload) : undefined,
    }).then(function (res) {
      return res.json().catch(function () { return null; }).then(function (body) {
        return { status: res.status, body: body };
      });
    });
  }

  function codeError(status, body) {
    var error = (body && body.error) || '';
    if (status === 400 && /email/i.test(error) && !/code/i.test(error)) return 'login.error_email';
    if (status === 400) return 'login.error_code';
    if (status === 429 && /wait/i.test(error)) return 'login.error_too_soon';
    if (status === 429) return 'login.error_too_many';
    if (status === 503 || status === 502) return 'login.error_unavailable';
    return 'checkout.failed';
  }

  // Loads Google Identity Services once; resolves to `google.accounts.id`.
  function loadGoogle() {
    return new Promise(function (resolve, reject) {
      if (window.google && window.google.accounts && window.google.accounts.id) {
        return resolve(window.google.accounts.id);
      }
      var script = document.createElement('script');
      script.src = 'https://accounts.google.com/gsi/client';
      script.async = true;
      script.onload = function () {
        if (window.google && window.google.accounts && window.google.accounts.id) resolve(window.google.accounts.id);
        else reject(new Error('Google Identity Services missing'));
      };
      script.onerror = reject;
      document.head.appendChild(script);
    });
  }

  function checkoutError(notice, status, body) {
    if (status === 503) return showNotice(notice, 'error', 'checkout.unavailable');
    if (status === 400 && body && body.error) {
      return showNotice(notice, 'error', 'checkout.rejected', { error: body.error });
    }
    showNotice(notice, 'error', 'checkout.failed');
  }

  function initLogin() {
    var loginStep = document.getElementById('login-step');
    var plansStep = document.getElementById('plans-step');
    if (!loginStep || !plansStep) return;

    var tabs = loginStep.querySelectorAll('[data-mode]');
    var passwordForm = document.getElementById('password-form');
    var resetForm = document.getElementById('reset-form');
    var emailInput = document.getElementById('login-email');
    var passwordInput = document.getElementById('login-password');
    var confirmRow = document.getElementById('confirm-row');
    var confirmInput = document.getElementById('login-password2');
    var submitButton = document.getElementById('password-submit');
    var forgotButton = document.getElementById('forgot');
    var resetEmailInput = document.getElementById('reset-email');
    var resetCodeRow = document.getElementById('reset-code-row');
    var codeInput = document.getElementById('login-code');
    var resetPasswordInput = document.getElementById('reset-password');
    var loginNotice = document.getElementById('login-notice');
    var checkoutNotice = document.getElementById('checkout-notice');
    var freeActions = document.getElementById('free-actions');
    var planButtons = plansStep.querySelectorAll('[data-plan]');

    var wanted = new URLSearchParams(window.location.search).get('plan');
    var chosen = PLAN_IDS.indexOf(wanted) >= 0 ? wanted : 'yearly';
    var busy = false;
    // 'signin', 'register' or 'reset'.
    var mode = 'signin';

    function setBusy(value) {
      busy = value;
      var controls = document.querySelectorAll('.login-page button, .login-page input');
      Array.prototype.forEach.call(controls, function (c) { c.disabled = value; });
    }

    function markChosen() {
      PLAN_IDS.forEach(function (id) {
        var card = plansStep.querySelector('[data-plan-card="' + id + '"]');
        var button = card && card.querySelector('[data-plan]');
        if (!card || !button) return;
        card.classList.toggle('featured', id === chosen);
        card.classList.toggle('chosen', id === chosen);
        button.classList.toggle('btn-primary', id === chosen);
        button.classList.toggle('btn-secondary', id !== chosen);
      });
    }

    function setMode(next) {
      mode = next;
      hideNotice(loginNotice);
      var reset = mode === 'reset';
      passwordForm.hidden = reset;
      resetForm.hidden = !reset;
      document.getElementById('mode-tabs').hidden = reset;
      Array.prototype.forEach.call(tabs, function (tab) {
        var on = tab.getAttribute('data-mode') === mode;
        tab.classList.toggle('active', on);
        tab.setAttribute('aria-selected', on ? 'true' : 'false');
      });
      if (reset) {
        resetEmailInput.value = emailInput.value.trim();
        resetCodeRow.hidden = true;
        resetEmailInput.focus();
        return;
      }
      var register = mode === 'register';
      confirmRow.hidden = !register;
      forgotButton.hidden = register;
      passwordInput.setAttribute('autocomplete', register ? 'new-password' : 'current-password');
      i18n.setText(submitButton, register ? 'login.submit_register' : 'login.verify');
    }

    function showLogin() {
      plansStep.hidden = true;
      loginStep.hidden = false;
      setMode('signin');
      emailInput.value = storageGet(EMAIL_KEY) || '';
      passwordInput.value = '';
      confirmInput.value = '';
      (emailInput.value ? passwordInput : emailInput).focus();
    }

    // A sign-in route answered { token, account }: keep the session and go
    // on to the plans.
    function signedIn(body) {
      storageSet(SESSION_KEY, body.token);
      storageSet(EMAIL_KEY, body.account.email);
      if (USER_ID_PATTERN.test(body.account.id)) storageSet(USER_ID_KEY, body.account.id);
      return api('GET', '/api/auth/me', null, body.token).then(function (me) {
        setBusy(false);
        showPlans(body.account.email, me.status === 200 && me.body ? me.body.subscription : null);
      });
    }

    // Runs a sign-in request; `errorKey(status, body)` picks the message.
    function attempt(path, payload, errorKey) {
      setBusy(true);
      hideNotice(loginNotice);
      return api('POST', path, payload)
        .then(function (r) {
          if ((r.status !== 200 && r.status !== 201) || !r.body || !r.body.token) {
            showNotice(loginNotice, 'error', errorKey(r.status, r.body));
            return;
          }
          return signedIn(r.body);
        })
        .catch(function () { showNotice(loginNotice, 'error', 'checkout.network'); })
        .then(function () { if (busy) setBusy(false); });
    }

    function passwordError(status) {
      if (status === 409) return 'login.error_exists';
      if (status === 401) return 'login.error_credentials';
      if (status === 429) return 'login.error_too_many';
      if (status === 400) return mode === 'register' ? 'login.error_password_short' : 'login.error_email';
      return 'checkout.failed';
    }

    function submitPassword() {
      var email = emailInput.value.trim();
      var password = passwordInput.value;
      if (!EMAIL_PATTERN.test(email)) {
        showNotice(loginNotice, 'error', 'login.error_email');
        return emailInput.focus();
      }
      if (mode === 'register') {
        if (password.length < 8) {
          showNotice(loginNotice, 'error', 'login.error_password_short');
          return passwordInput.focus();
        }
        if (password !== confirmInput.value) {
          showNotice(loginNotice, 'error', 'login.error_password_mismatch');
          return confirmInput.focus();
        }
        return attempt('/api/auth/register', { email: email, password: password }, passwordError);
      }
      if (!password) {
        showNotice(loginNotice, 'error', 'login.error_credentials');
        return passwordInput.focus();
      }
      attempt('/api/auth/login', { email: email, password: password }, passwordError);
    }

    function sendCode() {
      var email = resetEmailInput.value.trim();
      if (!EMAIL_PATTERN.test(email)) {
        showNotice(loginNotice, 'error', 'login.error_email');
        return resetEmailInput.focus();
      }
      setBusy(true);
      hideNotice(loginNotice);
      api('POST', '/api/auth/code', { email: email, language: i18n.lang })
        .then(function (r) {
          if (r.status !== 204) {
            showNotice(loginNotice, 'error', codeError(r.status, r.body));
            return;
          }
          storageSet(EMAIL_KEY, email);
          resetCodeRow.hidden = false;
          i18n.setText(document.getElementById('code-sent'), 'login.code_sent', { email: email });
          codeInput.value = '';
          setTimeout(function () { codeInput.focus(); }, 0);
        })
        .catch(function () { showNotice(loginNotice, 'error', 'checkout.network'); })
        .then(function () { setBusy(false); });
    }

    function resetPassword() {
      var code = codeInput.value.replace(/\s+/g, '');
      var password = resetPasswordInput.value;
      if (!/^\d{6}$/.test(code)) {
        showNotice(loginNotice, 'error', 'login.error_code');
        return codeInput.focus();
      }
      if (password.length < 8) {
        showNotice(loginNotice, 'error', 'login.error_password_short');
        return resetPasswordInput.focus();
      }
      attempt('/api/auth/password/reset',
        { email: resetEmailInput.value.trim(), code: code, password: password },
        function (status, body) {
          return status === 400 && body && /password/i.test(body.error || '')
            ? 'login.error_password_short' : codeError(status, body);
        });
    }

    // "Sign in with Google", when the server has a Web client ID.
    function initGoogle() {
      api('GET', '/api/auth/config')
        .then(function (r) {
          var clientId = r.status === 200 && r.body && r.body.googleClientId;
          if (!clientId) return;
          return loadGoogle().then(function (gsi) {
            gsi.initialize({
              client_id: clientId,
              callback: function (response) {
                if (!response || !response.credential) return;
                attempt('/api/auth/google', { idToken: response.credential }, function (status) {
                  return status === 503 ? 'login.error_unavailable' : 'login.error_google';
                });
              },
            });
            var area = document.getElementById('google-area');
            area.hidden = false;
            gsi.renderButton(document.getElementById('google-button'), {
              theme: 'filled_black',
              size: 'large',
              shape: 'pill',
              text: 'continue_with',
              locale: i18n.lang,
              width: 300,
            });
          });
        })
        .catch(function () { /* no Google button; email and password still work */ });
    }

    function showPlans(email, subscription) {
      loginStep.hidden = true;
      plansStep.hidden = false;
      hideNotice(checkoutNotice);
      freeActions.hidden = true;
      i18n.setText(document.getElementById('signed-in-as'), 'login.signed_in_as', { email: email });
      markChosen();
      var premium = !!(subscription && subscription.premium);
      Array.prototype.forEach.call(planButtons, function (b) {
        b.disabled = premium && b.getAttribute('data-plan') !== 'free';
      });
      if (premium) showNotice(checkoutNotice, 'info', 'login.already_premium');
    }

    function signOut() {
      var token = storageGet(SESSION_KEY);
      storageRemove(SESSION_KEY);
      if (token) api('POST', '/api/auth/logout', null, token).catch(function () {});
      showLogin();
    }

    function choose(button) {
      chosen = button.getAttribute('data-plan');
      markChosen();
      hideNotice(checkoutNotice);
      if (chosen === 'free') {
        showNotice(checkoutNotice, 'info', 'login.free_ready', { email: storageGet(EMAIL_KEY) || '' });
        freeActions.hidden = false;
        return;
      }
      freeActions.hidden = true;
      var token = storageGet(SESSION_KEY);
      if (!token) return showLogin();
      Array.prototype.forEach.call(planButtons, function (b) { b.disabled = true; });
      button.setAttribute('aria-busy', 'true');
      api('POST', '/api/checkout', { planId: chosen }, token)
        .then(function (r) {
          if (r.status === 401) {
            storageRemove(SESSION_KEY);
            showLogin();
            showNotice(loginNotice, 'error', 'checkout.sign_in_again');
            return;
          }
          if ((r.status !== 200 && r.status !== 201) || !r.body || !r.body.url) {
            checkoutError(checkoutNotice, r.status, r.body);
            return;
          }
          if (r.body.userId && USER_ID_PATTERN.test(r.body.userId)) storageSet(USER_ID_KEY, r.body.userId);
          window.location.href = r.body.url;
          return true;
        })
        .catch(function () { showNotice(checkoutNotice, 'error', 'checkout.network'); })
        .then(function (leaving) {
          if (leaving) return;
          Array.prototype.forEach.call(planButtons, function (b) { b.disabled = false; });
          button.removeAttribute('aria-busy');
        });
    }

    Array.prototype.forEach.call(tabs, function (tab) {
      tab.addEventListener('click', function () { if (!busy) setMode(tab.getAttribute('data-mode')); });
    });
    passwordForm.addEventListener('submit', function (e) { e.preventDefault(); if (!busy) submitPassword(); });
    forgotButton.addEventListener('click', function () { if (!busy) setMode('reset'); });
    document.getElementById('send-code').addEventListener('click', function () { if (!busy) sendCode(); });
    resetForm.addEventListener('submit', function (e) { e.preventDefault(); if (!busy) resetPassword(); });
    document.getElementById('back-to-sign-in').addEventListener('click', function () { if (!busy) setMode('signin'); });
    document.getElementById('sign-out').addEventListener('click', signOut);
    Array.prototype.forEach.call(planButtons, function (button) {
      button.addEventListener('click', function () { choose(button); });
    });

    initGoogle();

    // Already signed in on this browser: straight to the plans.
    var token = storageGet(SESSION_KEY);
    if (!token) return showLogin();
    api('GET', '/api/auth/me', null, token)
      .then(function (r) {
        if (r.status !== 200 || !r.body || !r.body.account) {
          storageRemove(SESSION_KEY);
          return showLogin();
        }
        if (USER_ID_PATTERN.test(r.body.account.id)) storageSet(USER_ID_KEY, r.body.account.id);
        showPlans(r.body.account.email, r.body.subscription);
      })
      .catch(function () { showLogin(); });
  }

  // --- Success page -------------------------------------------------------

  // `lifetime` is no longer sold; earlier purchases still show their name.
  var PLAN_KEYS = { monthly: 'plan.monthly', yearly: 'plan.yearly', lifetime: 'plan.lifetime' };

  function initSuccess() {
    var line = document.getElementById('subscription-status');
    if (!line) return;
    var userId = storageGet(USER_ID_KEY);
    var attempts = 0;
    var maxAttempts = 10;

    function setStatus(state, key, vars) {
      line.setAttribute('data-state', state);
      i18n.setText(line, key, vars);
    }

    function check() {
      attempts++;
      fetch('/api/subscription/' + encodeURIComponent(userId))
        .then(function (res) {
          if (!res.ok) throw new Error('HTTP ' + res.status);
          return res.json();
        })
        .then(function (status) {
          if (status.premium) {
            var vars = { plan: PLAN_KEYS[status.plan] ? { key: PLAN_KEYS[status.plan] } : 'Premium' };
            var end = status.plan !== 'lifetime' && status.currentPeriodEnd
              ? new Date(status.currentPeriodEnd) : null; // ISO 8601
            if (end && !isNaN(end.getTime())) {
              vars.date = { date: status.currentPeriodEnd };
              setStatus('ok', 'success.active_renews', vars);
            } else {
              setStatus('ok', 'success.active', vars);
            }
          } else if (attempts < maxAttempts) {
            setStatus('pending', 'success.confirming');
            setTimeout(check, 2000);
          } else {
            setStatus('pending', 'success.slow');
          }
        })
        .catch(function () {
          if (attempts < maxAttempts) {
            setTimeout(check, 2000);
          } else {
            setStatus('error', 'success.error');
          }
        });
    }

    if (!userId || !USER_ID_PATTERN.test(userId)) {
      setStatus('error', 'success.error'); // opened without a checkout here
      return;
    }
    setStatus('pending', 'success.confirming');
    check();
  }

  // --- Download links / footer --------------------------------------------

  function initStoreLinks() {
    var links = document.querySelectorAll('[data-store]');
    Array.prototype.forEach.call(links, function (link) {
      var url = STORE_LINKS[link.getAttribute('data-store')];
      if (url) {
        link.href = url;
        link.target = '_blank';
        link.rel = 'noopener';
      } else {
        link.removeAttribute('href');
        link.setAttribute('aria-disabled', 'true');
        var soon = link.querySelector('.store-soon');
        if (soon) soon.hidden = false;
      }
    });
  }

  function initYear() {
    var year = document.getElementById('year');
    if (year) year.textContent = String(new Date().getFullYear());
  }

  // Start once the page is translated, so messages use the right language.
  i18n.ready.then(function () {
    initYear();
    initStoreLinks();
    initLogin();
    initSuccess();
  });
})();
