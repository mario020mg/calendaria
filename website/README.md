# Calendaria Duastella website

The static marketing site for Calendaria Duastella, at https://duastella.com.
It is plain HTML, CSS and JavaScript. The server (`../server`) serves it at
`/`, and it calls the server's API on the same origin.

## Building the home pages

The home page is written once, in English, in `src/index.html`. After
editing it or any `i18n/*.json`, run:

```
node website/build.js
```

(`SITE_URL=https://… node website/build.js` for another domain.) It needs
Node only, no packages, and writes:

- `index.html` (English, also the `x-default`) and `<lang>/index.html` for the
  other 23 languages, with the text already translated, so search engines and
  AI crawlers, which mostly don't run JavaScript, read every language.
  Each one has a canonical URL, `hreflang` links to all 24 versions, Open
  Graph and Twitter tags (image `img/og.png`), a footer link to every
  language, and JSON-LD: `Organization`, `WebSite`, `WebPage`,
  `MobileApplication` with its free and Premium offers, and `FAQPage`.
- `changelog.html` (English, served at `/changelog`) and `<lang>/changelog.html`
  (`/<lang>/changelog`) for the other 23 languages, from `src/changelog.html`
  and the shared changelog below: one section per release, newest first,
  with the date formatted for the language. Headings come from the
  `changelog.*` keys. Each has a canonical URL, `hreflang` links to all 24
  versions and a footer link to every language's changelog. Every home's
  footer links to its own language's changelog. The app's "View on the
  website" link (`app/lib/screens/changelog_screen.dart`) opens these same
  addresses, so don't move them.
- `sitemap.xml`: the 24 homes and the 24 changelog pages, each with its
  `hreflang` alternates.
- `robots.txt`: allows search engines and AI crawlers (named one by one),
  keeps `/api/` out, and points to the sitemap.
- `llms.txt`: a plain-text summary of the app (features, latest release,
  prices, FAQ, links) for AI assistants.

The changelog has one source, `../app/assets/changelog.json`, which the app
also bundles (`app/lib/services/changelog.dart`). Each entry in `entries` has
a `version`, a `date` (`YYYY-MM-DD`) and a `text` for all 24 language codes.
The build stops with an error if an entry is missing any of these. To add a
release, add its entry there, not on the website or in the app.

`site.config.json` holds the **Google Analytics 4** measurement ID
(`gaMeasurementId`, `G-…`) and the **Search Console** verification code
(`googleSiteVerification`, the `content` of the meta tag Search Console
gives you). The build adds the verification `<meta>` to every home and
writes `js/site-config.js`; `js/analytics.js` then shows a cookie choice
in the visitor's language and loads Google Analytics only after "Accept"
(GDPR). The footer's "Cookie settings" link reopens it.

Don't edit the generated files by hand. The images (`img/og.png`,
`img/icon-*.png`, `img/apple-touch-icon.png`, `favicon.ico`) come from
`../branding/export_icons.py`.

## Layout

- `src/changelog.html`: the changelog page template (see above).
- `src/index.html`: the landing page template. It has a hero, features, a
  **privacy** section (`#privacy`: "Works offline. Syncs privately. Your AI key
  never leaves your device.", with a comparison table against
  cloud-dependent planners, `privacy.*` and `compare.*` keys; the app shows
  the same three claims in `app/lib/widgets/privacy_claims.dart`), how it
  works, a **pricing** section with the three plans (Free, Monthly, Yearly), app-download
  links and an FAQ that starts with a plain "What is Calendaria Duastella?"
  answer, the kind AI assistants quote.
- `login.html` (`/login`): sign-in (Google, or email and password), then the plans with their
  prices and checkout (see [Plans and checkout](#plans-and-checkout)).
- `success.html`: Stripe redirects here after a successful payment
  (`PUBLIC_URL/success?session_id=…`). It polls
  `GET /api/subscription/:userId` until Premium shows as active.
- `cancel.html`: Stripe redirects here when the buyer backs out of checkout.
- `404.html`: the server shows this page for unknown paths.
- `css/styles.css`: every style. The palette mirrors the app theme (`app/lib/theme/`).
- `js/i18n.js`: language detection, the language switcher and page
  translation (see [Languages](#languages)).
- `i18n/<lang>.json`: one dictionary per official EU language (24 files).
- `js/main.js`: the sign-in and plan choice on `login.html` (with checkout), the success-page status check,
  store links and the footer year.
- `img/logo.svg`: the logo and favicon.
- `site.webmanifest`: name, colours and icons for "add to home screen".

## Plans and checkout

The website offers three plans. The paid ones are in `server/src/plans.js`:

| Plan      | Price          |
| --------- | -------------- |
| `free`    | 0 €            |
| `monthly` | 4,99 € / month |
| `yearly`  | 39,99 € / year |

The `lifetime` plan (99,99 € once) is no longer sold, here or in the app;
earlier purchases still show its name.

Each card on the home page lists its price and everything it includes, and
its button links to `/login?plan=<plan>`, whichever plan it is. On
`login.html`:

1. The visitor signs in:
   - **Continue with Google**, shown only when the server has
     `GOOGLE_WEB_CLIENT_ID` (`GET /api/auth/config`). It loads Google
     Identity Services and sends the ID token to `POST /api/auth/google`.
   - **Email and password**, with two tabs: "Sign in"
     (`POST /api/auth/login`) and "Create account" (`POST /api/auth/register`,
     password typed twice, at least 8 characters). An email that already
     has an account can't be registered again.
   - **Forgot your password?** emails a 6-digit code (`POST /api/auth/code`),
     then `POST /api/auth/password/reset` sets the new password and signs
     in. This also gives a password to an account that never had one.

   The session token is saved in `localStorage` under `calendaria.session`,
   so a visitor who is already signed in skips this step (checked with
   `GET /api/auth/me`).
2. They then see the three plans again, with prices and everything each
   includes, and the plan they picked marked "Your choice". A paid plan
   sends `POST /api/checkout` with `{ planId }` and the Bearer token, then
   redirects to the Stripe `url`. Free shows that the account is ready, with
   a link to download the app. An account that already has Premium sees that
   instead, and the paid buttons are disabled.

Errors appear in `#login-notice` or `#checkout-notice`. A `503` from
checkout means the server has no Stripe key. If the session has expired
(`401`), the visitor goes back to step 1. The account's `userId` is saved in
`localStorage` under `calendaria.userId`, so `success.html` can poll its
status.

## Languages

The site is translated into all 24 official EU languages: bg, cs, da, de,
el, en, es, et, fi, fr, ga, hr, hu, it, lt, lv, mt, nl, pl, pt, ro, sk, sl, sv.
The built home pages are already translated and mark their language with
`<html data-page-lang>`: `js/i18n.js` keeps it, and the language menu goes to
that language's page (`/`, `/es/`, `/de/`…) and saves the choice. The English
home (`data-lang-home`) sends a visitor to their language's page, chosen as
below. Crawlers stay on English and find the rest through `hreflang`.

The other pages are written in English. `js/i18n.js` is loaded synchronously
in `<head>` on every page and picks the language in this order:

1. `?lang=<code>` in the URL. The app can pass its own locale this way.
2. The visitor's earlier choice, saved in `localStorage` under `calendaria.lang`.
3. The browser's languages (`navigator.languages`, then `navigator.language`),
   reduced to the base code (`pt-BR` becomes `pt`).
4. English.

It sets `<html lang>`, fetches `/i18n/<lang>.json` (plus `en.json`, which fills
any missing key) and translates the page. A non-English page stays hidden
(`html.i18n-pending`) until it is translated, for at most 2 seconds.

Markup hooks:

- `data-i18n="key"` replaces the element's text.
- `data-i18n-vars='{"name": …}'` fills `{name}` placeholders. A value can be
  plain text or `{"key": …}`, `{"eur": 3.33}`, `{"percent": 0.33}` or
  `{"date": "<ISO>"}`, which are formatted for the current locale.
- `data-i18n-attr="attr:key;…"` translates attributes (`placeholder`,
  `aria-label`, `content`).
- `data-price="4.99"` shows the amount as euros, formatted for the locale.
- `select[data-lang-switcher]` becomes the language menu. Changing it
  re-translates the page in place and saves the choice.

Messages set from `main.js` use `DuastellaI18n.setText(el, key, vars)`, so they
are re-translated if the language changes. `main.js` waits for
`DuastellaI18n.ready` before it starts.

To add or change copy, add the key to `i18n/en.json` and to every other
dictionary (the 24 files must have the same keys), then run `build.js`.

## App-download links

Elements with `data-store="android"` or `data-store="ios"` get their `href`
from `STORE_LINKS` at the top of `js/main.js`. If a link is `null`, the button
is labelled "coming soon".

## Running locally

Start the server (see `../server/README.md`) and open http://localhost:3000.
The pages use root-absolute paths (`/css/…`, `/js/…`), and checkout needs
`/api`, so open them through the server and not from disk.
