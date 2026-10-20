# Calendaria Duastella

Calendaria Duastella is a daily-planning app that mixes rules-based scheduling with an
LLM to turn your week templates, annual events and long-running objectives
into a concrete plan for today. This repository holds everything needed to
ship it: the app, the backend server and the marketing website.

## Layout

| Folder                     | What it is                                                                 |
| -------------------------- | -------------------------------------------------------------------------- |
| [`app/`](app/README.md)         | The Flutter app (Android, iOS, web, desktop), translated into the 24 official EU languages. |
| [`server/`](server/README.md)   | Node.js + Express backend: serves the website, exposes the `/api`, and sells Premium (Monthly, Yearly) through Google Play (app) and Stripe (website). |
| [`website/`](website/README.md) | Static marketing site (HTML/CSS/JS; `build.js` writes one page per language) with pricing and checkout, translated into the 24 EU languages. |
| [`deploy/`](deploy/GUIA.md)     | Production on a VPS: Docker image, Caddy (automatic HTTPS for duastella.com), daily database backup, and a step-by-step guide in Spanish. |

How they fit together:

- The **server** serves the **website** at `/` (from `../website` by default,
  see `WEBSITE_DIR`) and the API under `/api` on the same origin.
- The website's pricing buttons call `POST /api/checkout` and redirect to
  Stripe; the Stripe webhook records the subscription on the server.
- The **Android app** sells Premium through Google Play Billing: Google
  Play takes the payment, and the server checks each purchase token with
  the Play Developer API (`POST /api/billing/google/verify`) before
  recording Premium for the signed-in account. Off Android, the Premium
  screen opens a Stripe checkout (`POST /api/checkout`) in the browser.
  Either way the app asks the server (`GET /api/auth/me`) whether Premium
  is active.
- The plans and prices are defined in `server/src/plans.js` and mirrored in
  `app/lib/screens/premium_screen.dart` (texts: `planMonthlyPrice`,
  `planYearlyPrice`), `website/src/index.html` and the Play Console
  subscriptions `premium_monthly` / `premium_yearly` — keep them in sync.

## Running each part

### Server + website

Requires Node.js 18 or newer.

```bash
cd server
npm install
cp .env.example .env   # add Stripe keys to enable checkout
npm start
```

Open http://localhost:3000 for the website; the API lives at
http://localhost:3000/api (e.g. `/api/health`). Without `STRIPE_SECRET_KEY`
everything runs, but checkout answers `503`. See
[`server/README.md`](server/README.md) for every setting.

The website has no separate dev server — always open it through the server
(see [`website/README.md`](website/README.md)).

### App

Requires the Flutter SDK.

```bash
cd app
flutter pub get
flutter run --dart-define=CALENDARIA_SERVER_URL=http://<host>:3000
```

`CALENDARIA_SERVER_URL` is optional; it defaults to the production server,
`https://duastella.com` (a local server is `http://10.0.2.2:3000` from the
Android emulator). AI-generated content needs
an Anthropic or OpenAI API key, added from the app's settings. See
[`app/README.md`](app/README.md) for the app's architecture.

## Languages

The app and the website both ship in all 24 official EU languages (bg, cs,
da, de, el, en, es, et, fi, fr, ga, hr, hu, it, lt, lv, mt, nl, pl, pt, ro,
sk, sl, sv). The app follows the device language; the website detects the
browser language and offers a language switcher. Both fall back to English.
