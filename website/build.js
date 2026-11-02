#!/usr/bin/env node
// Builds the static, already-translated home pages and the files crawlers
// read. Run after editing `src/index.html` or `i18n/*.json`:
//
//   node website/build.js            (SITE_URL defaults to https://duastella.com)
//   SITE_URL=https://staging.example node website/build.js
//
// Writes:
//   index.html            English home (also the x-default for other languages)
//   <lang>/index.html     one home per language, text already translated, so
//                         search engines and AI crawlers (most don't run
//                         JavaScript) see every language
//   changelog.html        English changelog (from app/assets/changelog.json)
//   <lang>/changelog.html one changelog per language, from src/changelog.html
//   sitemap.xml           every home and changelog, with its hreflang alternates
//   robots.txt            allows search and AI crawlers, points to the sitemap
//   llms.txt              a plain summary of the app for AI assistants
//                         (with the latest entry of app/assets/changelog.json)
//   js/site-config.js     the Google Analytics ID for js/analytics.js
//
// Each home gets a canonical URL, hreflang links to all 24 versions, Open
// Graph/Twitter tags and JSON-LD (Organization, WebSite, WebPage,
// MobileApplication with its offers, FAQPage), all in the page's language.
// js/i18n.js still runs on top: on these pages it keeps the page's language
// and the language picker moves to the other page.
'use strict';

const fs = require('fs');
const path = require('path');

const DIR = __dirname;
const SITE = (process.env.SITE_URL || 'https://duastella.com').replace(/\/+$/, '');

// site.config.json: the Google Analytics 4 measurement ID (G-…) and the
// Search Console verification code (the `content` of its meta tag). Empty
// = left out. GA_MEASUREMENT_ID / GOOGLE_SITE_VERIFICATION override them.
const SITE_CONFIG = JSON.parse(fs.readFileSync(path.join(DIR, 'site.config.json'), 'utf8'));
const GA_ID = (process.env.GA_MEASUREMENT_ID || SITE_CONFIG.gaMeasurementId || '').trim();
const SITE_VERIFICATION = (process.env.GOOGLE_SITE_VERIFICATION
  || SITE_CONFIG.googleSiteVerification || '').trim();
if (GA_ID && !/^G-[A-Z0-9]+$/.test(GA_ID)) throw new Error(`Bad GA measurement ID: ${GA_ID}`);
// Google Tag Manager container (GTM-…); when set it is loaded instead of GA4
// directly, and GA4 is configured inside the container.
const GTM_ID = (process.env.GTM_CONTAINER_ID || SITE_CONFIG.gtmContainerId || '').trim();
if (GTM_ID && !/^GTM-[A-Z0-9]+$/.test(GTM_ID)) throw new Error(`Bad GTM container ID: ${GTM_ID}`);
const NAME = 'Calendaria Duastella';
const DEFAULT = 'en';
const TODAY = new Date().toISOString().slice(0, 10);

// Language -> Open Graph locale and its own name (same names as js/i18n.js).
const LANGS = {
  bg: ['bg_BG', 'Български'], cs: ['cs_CZ', 'Čeština'], da: ['da_DK', 'Dansk'],
  de: ['de_DE', 'Deutsch'], el: ['el_GR', 'Ελληνικά'], en: ['en_GB', 'English'],
  es: ['es_ES', 'Español'], et: ['et_EE', 'Eesti'], fi: ['fi_FI', 'Suomi'],
  fr: ['fr_FR', 'Français'], ga: ['ga_IE', 'Gaeilge'], hr: ['hr_HR', 'Hrvatski'],
  hu: ['hu_HU', 'Magyar'], it: ['it_IT', 'Italiano'], lt: ['lt_LT', 'Lietuvių'],
  lv: ['lv_LV', 'Latviešu'], mt: ['mt_MT', 'Malti'], nl: ['nl_NL', 'Nederlands'],
  pl: ['pl_PL', 'Polski'], pt: ['pt_PT', 'Português'], ro: ['ro_RO', 'Română'],
  sk: ['sk_SK', 'Slovenčina'], sl: ['sl_SI', 'Slovenščina'], sv: ['sv_SE', 'Svenska'],
};
const CODES = Object.keys(LANGS).sort();

// Prices as on the page (data-price) and in server/src/plans.js.
const PLANS = [
  { key: 'plan.monthly', price: '4.99' },
  { key: 'plan.yearly', price: '39.99' },
];
// The FAQ in page order (also the FAQPage JSON-LD).
const FAQ = ['0', '4', '5', '1', '7', '2', '3', '6'];
const FEATURES = ['goals', 'routine', 'events', 'energy', 'ai', 'privacy', 'suggestions'];

const pathFor = (lang) => (lang === DEFAULT ? '/' : `/${lang}/`);
const urlFor = (lang) => SITE + pathFor(lang);
// The changelog pages. The app links to these same addresses
// (ChangelogScreen.webChangelogUrl), so keep them in step.
const changelogPathFor = (lang) => (lang === DEFAULT ? '/changelog' : `/${lang}/changelog`);
const changelogUrlFor = (lang) => SITE + changelogPathFor(lang);

const escHtml = (s) => String(s)
  .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const escAttr = (s) => escHtml(s).replace(/"/g, '&quot;');

// The changelog the app also bundles (app/assets/changelog.json): one file
// for both, so neither keeps its own copy. Entries newest first; each must
// have a version, a YYYY-MM-DD date and text in all 24 languages.
const CHANGELOG_FILE = path.join(DIR, '..', 'app', 'assets', 'changelog.json');

function loadChangelog() {
  const { entries } = JSON.parse(fs.readFileSync(CHANGELOG_FILE, 'utf8'));
  for (const e of entries) {
    if (!e.version || !/^\d{4}-\d{2}-\d{2}$/.test(e.date || '')) {
      throw new Error(`Changelog entry needs a version and a YYYY-MM-DD date: ${JSON.stringify(e)}`);
    }
    const missing = CODES.filter((c) => !(e.text && e.text[c]));
    if (missing.length) throw new Error(`Changelog ${e.version} has no text for: ${missing.join(', ')}`);
  }
  return entries.slice().sort((a, b) => b.date.localeCompare(a.date));
}

function loadDict(lang) {
  return JSON.parse(fs.readFileSync(path.join(DIR, 'i18n', `${lang}.json`), 'utf8'));
}

// Same rules as js/i18n.js: the language's text, else English, else the key.
function translator(lang, en) {
  const dict = loadDict(lang);
  const euro = (n) => new Intl.NumberFormat(lang, { style: 'currency', currency: 'EUR' }).format(n);
  const formatVar = (v) => {
    if (v === null || typeof v !== 'object') return String(v);
    if (v.key) return t(v.key);
    if (typeof v.eur === 'number') return euro(v.eur);
    if (typeof v.percent === 'number') {
      return new Intl.NumberFormat(lang, { style: 'percent' }).format(v.percent);
    }
    return '';
  };
  function t(key, vars) {
    const text = key in dict ? dict[key] : (key in en ? en[key] : null);
    if (text === null) throw new Error(`Missing translation key "${key}"`);
    return text.replace(/\{(\w+)\}/g, (m, name) =>
      (vars && name in vars ? formatVar(vars[name]) : m));
  }
  return { t, euro, has: (key) => key in dict };
}

function readVars(attrs) {
  const m = attrs.match(/data-i18n-vars='([^']*)'/);
  return m ? JSON.parse(m[1]) : null;
}

// Fills the template's data-i18n texts, data-i18n-attr attributes and
// data-price amounts. Translated elements only hold text in the template.
function translate(html, tr) {
  html = html.replace(
    /<(\w+)((?:\s[^>]*?)?\sdata-i18n="([^"]+)"[^>]*)>([^<]*)<\/\1>/g,
    (m, tag, attrs, key) => `<${tag}${attrs}>${escHtml(tr.t(key, readVars(attrs)))}</${tag}>`);
  html = html.replace(/<(\w+)(\s[^>]*?data-i18n-attr="([^"]+)"[^>]*)>/g, (m, tag, attrs, spec) => {
    let out = attrs;
    for (const pair of spec.split(';')) {
      const [attr, key] = pair.split(':').map((s) => s.trim());
      const value = escAttr(tr.t(key));
      const re = new RegExp(`(\\s${attr}=")[^"]*(")`);
      out = re.test(out) ? out.replace(re, `$1${value}$2`) : `${out} ${attr}="${value}"`;
    }
    return `<${tag}${out}>`;
  });
  return html.replace(/(data-price="([\d.]+)"[^>]*>)[^<]*/g,
    (m, open, amount) => open + escHtml(tr.euro(parseFloat(amount))));
}

function jsonLd(lang, tr) {
  const url = urlFor(lang);
  const graph = [
    {
      '@type': 'Organization',
      '@id': `${SITE}/#organization`,
      name: NAME,
      alternateName: 'Duastella',
      url: `${SITE}/`,
      logo: { '@type': 'ImageObject', url: `${SITE}/img/icon-512.png`, width: 512, height: 512 },
    },
    {
      '@type': 'WebSite',
      '@id': `${SITE}/#website`,
      name: NAME,
      url: `${SITE}/`,
      inLanguage: CODES,
      publisher: { '@id': `${SITE}/#organization` },
    },
    {
      '@type': 'WebPage',
      '@id': `${url}#webpage`,
      url,
      name: tr.t('index.title'),
      description: tr.t('index.description'),
      inLanguage: lang,
      isPartOf: { '@id': `${SITE}/#website` },
      about: { '@id': `${SITE}/#app` },
      primaryImageOfPage: `${SITE}/img/og.png`,
      dateModified: TODAY,
    },
    {
      '@type': 'MobileApplication',
      '@id': `${SITE}/#app`,
      name: NAME,
      alternateName: 'Duastella',
      description: tr.t('faq.a0'),
      url,
      image: `${SITE}/img/icon-512.png`,
      applicationCategory: 'LifestyleApplication',
      applicationSubCategory: 'Daily planner',
      operatingSystem: 'Android, iOS',
      inLanguage: CODES,
      featureList: FEATURES.map((f) => tr.t(`features.${f}.title`)),
      publisher: { '@id': `${SITE}/#organization` },
      offers: [
        {
          '@type': 'Offer',
          name: 'Free',
          price: '0',
          priceCurrency: 'EUR',
          description: tr.t('plan.free_commitment'),
        },
        ...PLANS.map((p) => ({
          '@type': 'Offer',
          name: `Premium — ${tr.t(p.key)}`,
          price: p.price,
          priceCurrency: 'EUR',
          url: `${url}#pricing`,
        })),
      ],
    },
    {
      '@type': 'FAQPage',
      '@id': `${url}#faq`,
      inLanguage: lang,
      mainEntity: FAQ.map((n) => ({
        '@type': 'Question',
        name: tr.t(`faq.q${n}`),
        acceptedAnswer: { '@type': 'Answer', text: tr.t(`faq.a${n}`) },
      })),
    },
  ];
  const json = JSON.stringify({ '@context': 'https://schema.org', '@graph': graph }, null, 2)
    .replace(/</g, '\\u003c');
  return `<script type="application/ld+json">\n${json}\n</script>`;
}

function seoHead(lang, tr) {
  const url = urlFor(lang);
  const lines = [
    `<link rel="canonical" href="${url}">`,
    ...CODES.map((c) => `<link rel="alternate" hreflang="${c}" href="${urlFor(c)}">`),
    `<link rel="alternate" hreflang="x-default" href="${urlFor(DEFAULT)}">`,
    '<meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1">',
    ...(SITE_VERIFICATION
      ? [`<meta name="google-site-verification" content="${escAttr(SITE_VERIFICATION)}">`]
      : []),
    `<meta property="og:type" content="website">`,
    `<meta property="og:site_name" content="${NAME}">`,
    `<meta property="og:url" content="${url}">`,
    `<meta property="og:title" content="${escAttr(tr.t('index.title'))}">`,
    `<meta property="og:description" content="${escAttr(tr.t('index.description'))}">`,
    `<meta property="og:image" content="${SITE}/img/og.png">`,
    '<meta property="og:image:width" content="1200">',
    '<meta property="og:image:height" content="630">',
    `<meta property="og:image:alt" content="${NAME}">`,
    `<meta property="og:locale" content="${LANGS[lang][0]}">`,
    ...CODES.filter((c) => c !== lang)
      .map((c) => `<meta property="og:locale:alternate" content="${LANGS[c][0]}">`),
    '<meta name="twitter:card" content="summary_large_image">',
    `<meta name="twitter:title" content="${escAttr(tr.t('index.title'))}">`,
    `<meta name="twitter:description" content="${escAttr(tr.t('index.description'))}">`,
    `<meta name="twitter:image" content="${SITE}/img/og.png">`,
    jsonLd(lang, tr),
  ];
  return lines.join('\n  ');
}

function langLinks(lang, pathOf = pathFor) {
  const links = CODES.map((c) => {
    const current = c === lang ? ' aria-current="page"' : '';
    return `<a href="${pathOf(c)}" hreflang="${c}" lang="${c}"${current}>${LANGS[c][1]}</a>`;
  });
  return `<nav class="container lang-links" aria-label="Languages">\n      ${links.join('\n      ')}\n    </nav>`;
}

function buildPage(template, lang, en) {
  const tr = translator(lang, en);
  let html = translate(template, tr);
  const homeAttr = lang === DEFAULT ? ' data-lang-home' : '';
  html = html.replace(/<html lang="[^"]*">/,
    `<html lang="${lang}" data-page-lang="${lang}"${homeAttr}>`);
  html = html.replace(/<!-- @seo-head:[^>]*-->/, seoHead(lang, tr));
  html = html.replace(/<!-- @lang-links:[^>]*-->/, langLinks(lang));
  html = html.replace('<a class="brand" href="/">', `<a class="brand" href="${pathFor(lang)}">`);
  html = html.replace('href="/changelog"', `href="${changelogPathFor(lang)}"`);
  return html;
}

// Canonical, hreflang and Open Graph tags of one changelog page.
function changelogHead(lang, tr) {
  const url = changelogUrlFor(lang);
  const lines = [
    `<link rel="canonical" href="${url}">`,
    ...CODES.map((c) => `<link rel="alternate" hreflang="${c}" href="${changelogUrlFor(c)}">`),
    `<link rel="alternate" hreflang="x-default" href="${changelogUrlFor(DEFAULT)}">`,
    '<meta name="robots" content="index, follow">',
    ...(SITE_VERIFICATION
      ? [`<meta name="google-site-verification" content="${escAttr(SITE_VERIFICATION)}">`]
      : []),
    `<meta property="og:type" content="website">`,
    `<meta property="og:site_name" content="${NAME}">`,
    `<meta property="og:url" content="${url}">`,
    `<meta property="og:title" content="${escAttr(tr.t('changelog.title'))}">`,
    `<meta property="og:description" content="${escAttr(tr.t('changelog.description'))}">`,
    `<meta property="og:image" content="${SITE}/img/og.png">`,
    `<meta property="og:locale" content="${LANGS[lang][0]}">`,
  ];
  return lines.join('\n  ');
}

// One section per release, newest first, in the page's language.
function changelogEntries(lang, tr, changelog) {
  const date = new Intl.DateTimeFormat(lang, { dateStyle: 'long', timeZone: 'UTC' });
  return changelog.map((e) => [
    '<section class="changelog-entry">',
    `        <h2>${escHtml(tr.t('changelog.version', { version: e.version }))}</h2>`,
    `        <p class="legal-updated"><time datetime="${e.date}">${escHtml(date.format(new Date(`${e.date}T00:00:00Z`)))}</time></p>`,
    `        <p>${escHtml(e.text[lang])}</p>`,
    '      </section>',
  ].join('\n')).join('\n      ');
}

function buildChangelogPage(template, lang, en, changelog) {
  const tr = translator(lang, en);
  let html = translate(template, tr);
  html = html.replace(/<html lang="[^"]*">/, `<html lang="${lang}" data-page-lang="${lang}">`);
  html = html.replace(/<!-- @seo-head:[^>]*-->/, changelogHead(lang, tr));
  html = html.replace(/<!-- @changelog-entries:[^>]*-->/, changelogEntries(lang, tr, changelog));
  html = html.replace(/<!-- @lang-links:[^>]*-->/, langLinks(lang, changelogPathFor));
  html = html.replace('<a class="brand" href="/">', `<a class="brand" href="${pathFor(lang)}">`);
  html = html.replace('<a class="home-link" href="/"', `<a class="home-link" href="${pathFor(lang)}"`);
  return html;
}

function sitemap() {
  // Every home, then every changelog page, each with its 24 alternates.
  const urls = [urlFor, changelogUrlFor].flatMap((urlOf) => {
    const alternates = CODES.map((c) =>
      `    <xhtml:link rel="alternate" hreflang="${c}" href="${urlOf(c)}"/>`)
      .concat(`    <xhtml:link rel="alternate" hreflang="x-default" href="${urlOf(DEFAULT)}"/>`)
      .join('\n');
    return CODES.map((c) => [
      '  <url>',
      `    <loc>${urlOf(c)}</loc>`,
      `    <lastmod>${TODAY}</lastmod>`,
      alternates,
      '  </url>',
    ].join('\n'));
  });
  return '<?xml version="1.0" encoding="UTF-8"?>\n'
    + '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" '
    + 'xmlns:xhtml="http://www.w3.org/1999/xhtml">\n'
    + urls.join('\n') + '\n</urlset>\n';
}

function robots() {
  // Search engines and AI assistants (search, training and user-triggered
  // fetches) are all welcome: being read is how the app gets cited.
  const bots = [
    'Googlebot', 'Bingbot', 'Google-Extended', 'Applebot', 'Applebot-Extended',
    'GPTBot', 'OAI-SearchBot', 'ChatGPT-User',
    'ClaudeBot', 'Claude-SearchBot', 'Claude-User',
    'PerplexityBot', 'Perplexity-User', 'CCBot', 'Meta-ExternalAgent', 'Amazonbot',
  ];
  return [
    '# Calendaria Duastella',
    ...bots.flatMap((b) => [`User-agent: ${b}`]),
    'User-agent: *',
    'Allow: /',
    'Disallow: /api/',
    '',
    `Sitemap: ${SITE}/sitemap.xml`,
    '',
  ].join('\n');
}

function llms(en, changelog) {
  const tr = translator(DEFAULT, en);
  const latest = changelog[0];
  const plans = PLANS.map((p) =>
    `- ${tr.t(p.key)}: ${p.price} EUR`).join('\n');
  const faq = FAQ.map((n) => `### ${tr.t(`faq.q${n}`)}\n\n${tr.t(`faq.a${n}`)}`).join('\n\n');
  const features = FEATURES.map((f) =>
    `- **${tr.t(`features.${f}.title`)}**: ${tr.t(`features.${f}.text`)}`).join('\n');
  return `# ${NAME}

> ${tr.t('faq.a0')}

${tr.t('hero.lead')}

## Features

${features}

${latest ? `## What's new

${latest.version} (${latest.date}): ${latest.text[DEFAULT]}

` : ''}## Pricing

Three plans: Free, Monthly and Yearly. Choosing one on the website asks you to sign in first (or create the account with an email code).

- ${tr.t('plan.free')}: 0 EUR. ${['goals', 'routine', 'rules', 'reminders', 'private'].map((f) => tr.t(`plan.feature_${f}`)).join('; ')}.
${plans}

Premium (Monthly or Yearly) includes everything in Free, plus: ${['ai', 'suggestions', 'events', 'devices'].map((f) => tr.t(`plan.feature_${f}`)).join('; ')}.

${tr.t('plan.free_commitment')}

Payments are handled by Stripe. Subscriptions can be cancelled anytime.

## FAQ

${faq}

## Links

- [Home (English)](${urlFor(DEFAULT)})
- [Pricing](${urlFor(DEFAULT)}#pricing)
- [FAQ](${urlFor(DEFAULT)}#faq)
${CODES.filter((c) => c !== DEFAULT).map((c) => `- [${LANGS[c][1]}](${urlFor(c)})`).join('\n')}
`;
}

function main() {
  const template = fs.readFileSync(path.join(DIR, 'src', 'index.html'), 'utf8');
  const en = loadDict(DEFAULT);
  const changelog = loadChangelog();
  for (const lang of CODES) {
    const html = buildPage(template, lang, en);
    const out = lang === DEFAULT
      ? path.join(DIR, 'index.html')
      : path.join(DIR, lang, 'index.html');
    fs.mkdirSync(path.dirname(out), { recursive: true });
    fs.writeFileSync(out, html);
  }
  const changelogTemplate = fs.readFileSync(path.join(DIR, 'src', 'changelog.html'), 'utf8');
  for (const lang of CODES) {
    const out = lang === DEFAULT
      ? path.join(DIR, 'changelog.html')
      : path.join(DIR, lang, 'changelog.html');
    fs.writeFileSync(out, buildChangelogPage(changelogTemplate, lang, en, changelog));
  }
  fs.writeFileSync(path.join(DIR, 'sitemap.xml'), sitemap());
  fs.writeFileSync(path.join(DIR, 'robots.txt'), robots());
  fs.writeFileSync(path.join(DIR, 'llms.txt'), llms(en, changelog));
  // Read by js/analytics.js on every page.
  fs.writeFileSync(path.join(DIR, 'js', 'site-config.js'),
    '// Written by build.js from site.config.json. Do not edit.\n'
    + `window.DUASTELLA_CONFIG = ${JSON.stringify({ gaId: GA_ID || null, gtmId: GTM_ID || null })};\n`);
  console.log(`Built ${CODES.length} pages for ${SITE}`
    + ` (analytics: ${GTM_ID || GA_ID || 'off'}, Search Console tag: ${SITE_VERIFICATION ? 'on' : 'off'})`);
}

main();
