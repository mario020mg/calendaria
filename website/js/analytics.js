// Google Tag Manager or Google Analytics 4, only with the visitor's consent
// (GDPR): nothing from Google loads until "Accept" is clicked, and the choice
// is remembered. The IDs come from js/site-config.js (written by build.js
// from site.config.json); without one this file does nothing. Any element with
// `data-consent-open` reopens the choice.
(function () {
  'use strict';

  var config = window.DUASTELLA_CONFIG || {};
  // Google Tag Manager (GTM-…) when set: the container decides which tags run
  // (e.g. the GA4 Google tag). Otherwise GA4 directly (G-…).
  var gtmId = config.gtmId;
  var id = config.gaId || gtmId;
  if (!id) return;

  var KEY = 'duastella.analytics';
  var loaded = false;

  function storageGet() {
    try { return window.localStorage.getItem(KEY); } catch (e) { return null; }
  }

  function storageSet(value) {
    try { window.localStorage.setItem(KEY, value); } catch (e) { /* private mode */ }
  }

  function load() {
    if (loaded) return;
    loaded = true;
    window.dataLayer = window.dataLayer || [];
    if (gtmId) {
      window.dataLayer.push({ 'gtm.start': new Date().getTime(), event: 'gtm.js' });
      var g = document.createElement('script');
      g.async = true;
      g.src = 'https://www.googletagmanager.com/gtm.js?id=' + encodeURIComponent(gtmId);
      document.head.appendChild(g);
      return;
    }
    window.gtag = function () { window.dataLayer.push(arguments); };
    window.gtag('js', new Date());
    window.gtag('config', id);
    var s = document.createElement('script');
    s.async = true;
    s.src = 'https://www.googletagmanager.com/gtag/js?id=' + encodeURIComponent(id);
    document.head.appendChild(s);
  }

  // Turning consent off after it was on: stop sending and drop GA's cookies.
  function revoke() {
    window['ga-disable-' + id] = true;
    document.cookie.split(';').forEach(function (c) {
      var name = c.split('=')[0].trim();
      if (name === '_ga' || name.indexOf('_ga_') === 0) {
        document.cookie = name + '=; Max-Age=0; path=/; domain=.' + window.location.hostname;
        document.cookie = name + '=; Max-Age=0; path=/';
      }
    });
  }

  var banner = null;

  function hide() {
    if (banner) banner.hidden = true;
  }

  function choose(granted) {
    storageSet(granted ? 'granted' : 'denied');
    hide();
    if (granted) {
      window['ga-disable-' + id] = false;
      load();
    } else {
      revoke();
    }
  }

  function show() {
    var i18n = window.DuastellaI18n;
    if (!banner) {
      banner = document.createElement('div');
      banner.className = 'consent';
      banner.setAttribute('role', 'dialog');
      banner.setAttribute('aria-live', 'polite');
      var text = document.createElement('p');
      var actions = document.createElement('div');
      actions.className = 'consent-actions';
      var reject = document.createElement('button');
      reject.type = 'button';
      reject.className = 'btn btn-secondary';
      reject.addEventListener('click', function () { choose(false); });
      var accept = document.createElement('button');
      accept.type = 'button';
      accept.className = 'btn btn-primary';
      accept.addEventListener('click', function () { choose(true); });
      actions.appendChild(reject);
      actions.appendChild(accept);
      banner.appendChild(text);
      banner.appendChild(actions);
      document.body.appendChild(banner);
      if (i18n) {
        i18n.setText(text, 'consent.text');
        i18n.setText(reject, 'consent.reject');
        i18n.setText(accept, 'consent.accept');
      }
    }
    banner.hidden = false;
  }

  if (storageGet() === 'granted') load();

  function start() {
    Array.prototype.forEach.call(document.querySelectorAll('[data-consent-open]'), function (el) {
      el.hidden = false;
      el.addEventListener('click', function (e) { e.preventDefault(); show(); });
    });
    if (!storageGet()) show();
  }

  var ready = window.DuastellaI18n && window.DuastellaI18n.ready;
  if (ready) ready.then(start);
  else if (document.readyState !== 'loading') start();
  else document.addEventListener('DOMContentLoaded', start);
})();
