# Calendaria Duastella

Calendaria Duastella is a daily-planning app that mixes rules-based scheduling with an
LLM to turn your week templates, annual events and long-running objectives
into a concrete plan for today. This repository holds everything needed to
ship it: the app, the backend server and the marketing website.

## Features

Everything the app already does, from the user's side. Check this list
before proposing a new idea. **(P)** marks a Premium feature. Everything
else is free and stays free.

### Planning the day (Hoy tab)

- **Daily plan built by rules, no AI.** "Generate" builds today's plan on
  the phone, offline, with no API key. It places, in order: the week's
  fixed blocks, events, then each goal indicator's reps. Goals furthest
  behind go first. Mental work goes in the energy peak and exercise in the
  energy valley, and nothing is placed outside the usable hours.
- **Whole reps only.** Leftover free time is filled with extra reps of
  indicators that have no daily limit. Reps longer than 2 h are split
  automatically.
- **Practice curve.** How long a rep takes depends on a practice level
  that grows as you do reps and fades 5% for each day you skip.
- **Free-text restrictions and "Adjust plan"** reshape the plan in your
  own words using AI (your own key, or DuaStella AI **(P)**).
- **Timeline** with a red "now" marker, done check boxes and a progress
  bar. Long-press a block to mark it done, move it later (by rules, no
  AI) or skip it.
- **Other days:** day picker, next/previous day, and "Upcoming months", a
  three-month calendar with event dots and saved-plan ticks. It can plan a
  whole month at once, spreading the reps across the days.
- **Yesterday recap:** how much closer each indicator got to its target
  yesterday and how far its goal moved overall, with the numbers counting up.
- **"Doesn't fit today"** lists the reps that didn't fit.

### Goals (Objetivos tab)

- Goals with a deadline, tracked by one or more **indicators** (what one
  rep is, how many, minutes each). The goal's % comes from its indicators.
- **Create with AI:** describe one or several goals in your own words and
  get full goals with ambitious indicators and dated steps ("by steps").
  Lazy targets are scaled up by the app.
- Starter goals (language, 10 km run, exam, 6 books) and a difficulty
  check (fits / tight / doesn't fit your free time).
- Log progress with notes and history. Objectives can also track a value
  (weight, time, …).
- **Goal review:** when every indicator reaches 100%, the app asks "Did
  you reach it?". On "No" you say what went wrong and can restart it or
  start a new goal from it.

### Events (Eventos tab)

- Yearly dates (birthdays, renewals, …) and one-off events, grouped by
  month. An approaching event can raise the day's minimum activation and
  carry follow-up actions with deadlines.
- **Event suggestions (P):** a weekly or on-demand web search for real
  events related to your goals, in your city or online. Every link is
  checked. The event finder filters by goal, dates, weekdays and distance,
  and shows results as a list or on a map. Adding an event reserves time
  for it in the plan.

### Week (Semana tab) and Settings (Ajustes)

- Week templates: a typical week's fixed blocks. Starters: student, office
  9–17, shift work, freelancer.
- Settings: wake-up time, bedtime, plannable hours, energy peak and
  valley, context-switch buffers, default activation level (recovery →
  sprint), city for events, AI mode (DuaStella AI **(P)**, your own
  Anthropic/OpenAI key checked live, or none).

### Reminders and calendars

- A notification when each block starts.
- **Gentle coach mode:** a heads-up 5 min before each block, then a "still
  on it?" check-in with "Done" and "Move to later" buttons.
- **Calendar sync** (opt-in): read your device calendars so plans avoid
  meetings (shown read-only in the timeline), and/or write plan blocks to
  a separate "DuaStella" calendar.

### Home-screen widgets (Android, P)

- **Today:** the next 3 blocks with times and a "now" marker. Tap a block
  to open it, or tap "✓ Done" on the current block to mark it done without
  opening the app (reps, practice level and progress are updated).
- **Progress:** one chosen goal's % bar and its reps due today.
- **Month:** this month's calendar, with a tick on each day whose goal
  blocks were all done.

### Look and feel

- Adaptive and themed (monochrome) launcher icons, and a branded splash
  screen.
- Celebrations (check-mark draw, star burst) when a block is done, the
  day is finished, a goal reaches 100% and on "Yes, I reached it".
- Animated progress bars, timeline blocks that slide into place, shared
  page transitions. All turned off when the system's "reduce motion"
  setting is on.

### Accounts, sync and Premium

- Optional account: email and password, Google sign-in, or an emailed
  6-digit code. Account deletion is in Settings. Signing in is required
  only for Premium and the free demo.
- **Free demo:** during the introduction, one free AI call per email turns
  a goal into indicators and steps.
- **End-to-end encrypted sync** between devices, using a recovery code or
  passphrase that only you hold.
- **Premium (4,99 €/month or 39,99 €/year):** hosted AI, event
  suggestions and widgets. Paid through Google Play on Android and Stripe
  everywhere else, and active on every device you sign in to.
- **Introduction and setup guide:** welcome → account → demo → hours →
  week → AI choice → notifications, then a 5-step guide (hours, week,
  goals, events, first plan).
- **24 EU languages**, and AI replies come in the app's language.

### Not built yet / limits

- Widgets are Android only (no iOS widgets).
- Reminders and calendar sync are Android/iOS only, and Google Play
  Billing is Android only.
- The store listings (Google Play, App Store) are still marked "coming
  soon" on the website.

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
Android emulator). Daily plans are built without AI. The AI features
(free-text restrictions, "Adjust plan", creating goals) need DuaStella AI
(Premium) or your own Anthropic or OpenAI key, added in the app's settings. See
[`app/README.md`](app/README.md) for the app's architecture.

## Languages

The app and the website both ship in all 24 official EU languages (bg, cs,
da, de, el, en, es, et, fi, fr, ga, hr, hu, it, lt, lv, mt, nl, pl, pt, ro,
sk, sl, sv). The app follows the device language; the website detects the
browser language and offers a language switcher. Both fall back to English.
