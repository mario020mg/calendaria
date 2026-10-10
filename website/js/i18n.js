// Calendaria Duastella website translations. Home pages built by build.js
// carry their language (`<html data-page-lang>`); elsewhere it picks the
// language (?lang=, then the saved choice, then the browser's languages, then
// English). Loads
// `/i18n/<lang>.json` and fills every element marked with:
//   data-i18n="key"                 -> textContent
//   data-i18n-vars='{"name": ...}'  -> values for `{name}` placeholders
//   data-i18n-attr="attr:key;..."   -> attributes (placeholder, aria-label, content)
//   data-price="4.99"               -> the amount formatted as euros
// and every `select[data-lang-switcher]`, which changes and remembers the
// language. Loaded synchronously in <head> so a non-English page is hidden
// until it has been translated.
(function () {
  'use strict';

  // The 24 official EU languages, by their own names.
  var LANGUAGES = {
    bg: 'Български', cs: 'Čeština', da: 'Dansk', de: 'Deutsch',
    el: 'Ελληνικά', en: 'English', es: 'Español', et: 'Eesti',
    fi: 'Suomi', fr: 'Français', ga: 'Gaeilge', hr: 'Hrvatski',
    hu: 'Magyar', it: 'Italiano', lt: 'Lietuvių', lv: 'Latviešu',
    mt: 'Malti', nl: 'Nederlands', pl: 'Polski', pt: 'Português',
    ro: 'Română', sk: 'Slovenčina', sl: 'Slovenščina', sv: 'Svenska',
  };
  var FALLBACK = 'en';
  var LANG_KEY = 'calendaria.lang';
  var root = document.documentElement;

  function storageGet(key) {
    try { return window.localStorage.getItem(key); } catch (e) { return null; }
  }

  function storageSet(key, value) {
    try { window.localStorage.setItem(key, value); } catch (e) { /* private mode */ }
  }

  // "pt-BR" -> "pt"; null when it isn't one of ours.
  function normalize(tag) {
    if (!tag) return null;
    var code = String(tag).toLowerCase().split(/[-_]/)[0];
    return Object.prototype.hasOwnProperty.call(LANGUAGES, code) ? code : null;
  }

  function detect() {
    var fromUrl = normalize(new URLSearchParams(window.location.search).get('lang'));
    if (fromUrl) return fromUrl;
    var saved = normalize(storageGet(LANG_KEY));
    if (saved) return saved;
    var prefs = navigator.languages && navigator.languages.length
      ? navigator.languages : [navigator.language || navigator.userLanguage];
    for (var i = 0; i < prefs.length; i++) {
      var code = normalize(prefs[i]);
      if (code) return code;
    }
    return FALLBACK;
  }

  // Home pages built by build.js are already translated and say so with
  // `data-page-lang`; each language has its own URL (`/`, `/es/`, ...).
  var pageLang = normalize(root.getAttribute('data-page-lang'));

  function pathFor(lang) {
    return lang === FALLBACK ? '/' : '/' + lang + '/';
  }

  // The English home is also where visitors land by default: send them to
  // the page in their language (?lang=, then their saved choice, then the
  // browser's). Crawlers are not redirected: they get English, and find the
  // other versions through hreflang and the sitemap.
  if (pageLang && root.hasAttribute('data-lang-home')) {
    var wanted = detect();
    if (wanted !== pageLang) {
      window.location.replace(pathFor(wanted) + window.location.hash);
    }
  }

  var dictionaries = {};
  var current = pageLang || detect();
  root.lang = current;

  // Other pages are written in English; hide anything else until it is
  // translated (with a time limit, so a failed load never leaves the page
  // blank).
  var revealTimer = null;
  if (current !== FALLBACK && !pageLang) {
    root.classList.add('i18n-pending');
    revealTimer = setTimeout(reveal, 2000);
  }

  function reveal() {
    clearTimeout(revealTimer);
    root.classList.remove('i18n-pending');
  }

  function load(lang) {
    if (dictionaries[lang]) return Promise.resolve(dictionaries[lang]);
    return fetch('/i18n/' + lang + '.json')
      .then(function (res) {
        if (!res.ok) throw new Error('HTTP ' + res.status);
        return res.json();
      })
      .then(function (dict) { dictionaries[lang] = dict; return dict; })
      .catch(function () { dictionaries[lang] = {}; return dictionaries[lang]; });
  }

  function lookup(key) {
    var dict = dictionaries[current] || {};
    if (Object.prototype.hasOwnProperty.call(dict, key)) return dict[key];
    var en = dictionaries[FALLBACK] || {};
    if (Object.prototype.hasOwnProperty.call(en, key)) return en[key];
    return null;
  }

  function formatEuro(amount) {
    try {
      return new Intl.NumberFormat(current, { style: 'currency', currency: 'EUR' }).format(amount);
    } catch (e) {
      return amount.toFixed(2).replace('.', ',') + ' €';
    }
  }

  // A placeholder value is a plain string/number, or one of
  // {key}, {eur}, {percent}, {date} to translate or format it.
  function formatVar(value) {
    if (value === null || typeof value !== 'object') return String(value);
    if (value.key) return t(value.key);
    if (typeof value.eur === 'number') return formatEuro(value.eur);
    if (typeof value.percent === 'number') {
      try {
        return new Intl.NumberFormat(current, { style: 'percent' }).format(value.percent);
      } catch (e) {
        return Math.round(value.percent * 100) + ' %';
      }
    }
    if (value.date) {
      var d = new Date(value.date);
      if (!isNaN(d.getTime())) {
        try { return d.toLocaleDateString(current, { year: 'numeric', month: 'long', day: 'numeric' }); } catch (e) { /* old browser */ }
        return d.toLocaleDateString();
      }
    }
    return '';
  }

  // Translates `key`, filling `{name}` placeholders from `vars`.
  function t(key, vars) {
    var text = lookup(key);
    if (text === null) return key;
    return text.replace(/\{(\w+)\}/g, function (match, name) {
      return vars && Object.prototype.hasOwnProperty.call(vars, name) ? formatVar(vars[name]) : match;
    });
  }

  function readVars(el) {
    var raw = el.getAttribute('data-i18n-vars');
    if (!raw) return null;
    try { return JSON.parse(raw); } catch (e) { return null; }
  }

  function translateElement(el) {
    var key = el.getAttribute('data-i18n');
    if (key && lookup(key) !== null) el.textContent = t(key, readVars(el));
    var attrs = el.getAttribute('data-i18n-attr');
    if (attrs) {
      attrs.split(';').forEach(function (pair) {
        var parts = pair.split(':');
        if (parts.length === 2 && lookup(parts[1].trim()) !== null) {
          el.setAttribute(parts[0].trim(), t(parts[1].trim()));
        }
      });
    }
    var price = el.getAttribute('data-price');
    if (price) el.textContent = formatEuro(parseFloat(price));
  }

  function apply(scope) {
    var els = (scope || document).querySelectorAll('[data-i18n], [data-i18n-attr], [data-price]');
    Array.prototype.forEach.call(els, translateElement);
    root.lang = current;
    var switchers = document.querySelectorAll('select[data-lang-switcher]');
    Array.prototype.forEach.call(switchers, function (s) { s.value = current; });
  }

  // Sets an element's text to a translation and remembers the key, so it is
  // re-translated when the language changes. Used for messages set from JS.
  function setText(el, key, vars) {
    if (!el) return;
    el.setAttribute('data-i18n', key);
    if (vars) el.setAttribute('data-i18n-vars', JSON.stringify(vars));
    else el.removeAttribute('data-i18n-vars');
    el.textContent = t(key, vars);
  }

  function setLanguage(lang) {
    var code = normalize(lang) || FALLBACK;
    storageSet(LANG_KEY, code);
    // A built home page: go to that language's own page.
    if (pageLang) {
      if (code !== pageLang) window.location.assign(pathFor(code) + window.location.hash);
      return Promise.resolve();
    }
    // A `?lang=` in the URL would otherwise override this choice on reload.
    var url = new URL(window.location.href);
    if (url.searchParams.has('lang')) {
      url.searchParams.delete('lang');
      try { window.history.replaceState(null, '', url.toString()); } catch (e) { /* file:// */ }
    }
    return load(code).then(function () {
      current = code;
      apply();
      document.dispatchEvent(new CustomEvent('calendaria:languagechange', { detail: { lang: code } }));
    });
  }

  function initSwitchers() {
    var switchers = document.querySelectorAll('select[data-lang-switcher]');
    Array.prototype.forEach.call(switchers, function (select) {
      Object.keys(LANGUAGES)
        .sort(function (a, b) { return LANGUAGES[a].localeCompare(LANGUAGES[b]); })
        .forEach(function (code) {
          var option = document.createElement('option');
          option.value = code;
          option.lang = code;
          option.textContent = LANGUAGES[code];
          select.appendChild(option);
        });
      select.value = current;
      select.addEventListener('change', function () { setLanguage(select.value); });
    });
  }

  var domReady = new Promise(function (resolve) {
    if (document.readyState !== 'loading') resolve();
    else document.addEventListener('DOMContentLoaded', resolve);
  });

  var loaded = Promise.all([load(FALLBACK), load(current)]);

  // Resolves once the page is translated; main.js waits for it.
  var ready = Promise.all([loaded, domReady]).then(function () {
    initSwitchers();
    apply();
    reveal();
  });

  window.DuastellaI18n = {
    languages: LANGUAGES,
    ready: ready,
    t: t,
    setText: setText,
    setLanguage: setLanguage,
    apply: apply,
    get lang() { return current; },
  };
})();
