# Calendaria Duastella server

Node.js + Express backend for Calendaria Duastella. It:

- serves the static marketing website (the `website/` folder by default) at `/`;
- exposes a JSON API under `/api`;
- signs users in with a 6-digit code sent by email (optional in the app,
  needed for Premium);
- sells Calendaria Duastella Premium through Stripe Checkout and records each
  account's subscription in SQLite.

## Layout

- `src/index.js` — entry point; starts the HTTP server.
- `src/app.js` — builds the Express app (API router + static website).
- `src/config.js` — reads all configuration from environment variables.
- `src/plans.js` — the Premium plans and prices (mirror `premiumPlans` in
  `app/lib/screens/premium_screen.dart`).
- `src/auth.js` — accounts: sign-in by emailed code, sessions, account deletion.
- `src/mailer.js` — sends the code email over SMTP (24 languages).
- `src/payments.js` — checkout, Stripe webhook and subscription-status routes
  (website purchases).
- `src/googlePlay.js` — Google Play Billing (app purchases): checks each
  purchase token with the Play Developer API, follows renewals and
  cancellations (real-time notifications plus an hourly sweep), and stops
  renewals when the account is deleted.
- `src/events.js` — event suggestions: AI web search for real, dated events.
- `src/ai.js` — DuaStella AI: the app's AI calls with the server's key (Premium).
- `src/linkCheck.js` — checks that each suggested event's link answers.
- `src/sync.js` — end-to-end encrypted sync between a person's devices: stores
  and returns ciphertext only.
- `src/feedback.js` — "Send feedback / Report a problem" reports from the app.
- `src/db.js` — SQLite storage (`customers`, `subscriptions`, `event_searches`,
  `accounts`, `login_codes`, `sessions`, `demo_uses`, `sync_records`,
  `feedback`).
- `test/` — `npm test` (Node's built-in test runner).
- `.env.example` — every supported environment variable, documented.

## Running

Requires Node.js 20 or newer.

```bash
cd server
npm install
cp .env.example .env   # then edit as needed
npm start              # or `npm run dev` to restart on file changes
```

The server listens on `PORT` (default `3000`): open http://localhost:3000.

## Configuration

All settings come from environment variables; `server/.env` is loaded
automatically if it exists (it is git-ignored). See `.env.example`:

| Variable                | Default                 | Purpose                                    |
| ----------------------- | ----------------------- | ------------------------------------------ |
| `PORT`                  | `3000`                  | HTTP port.                                 |
| `NODE_ENV`              | `development`           | Environment name.                          |
| `PUBLIC_URL`            | `http://localhost:3000` | Public base URL, for payment redirects.    |
| `WEBSITE_DIR`           | `../website`            | Static site folder (relative to `server/`).|
| `STRIPE_SECRET_KEY`     | —                       | Stripe secret API key.                     |
| `STRIPE_WEBHOOK_SECRET` | —                       | Stripe webhook signing secret.             |
| `STRIPE_PRICE_MONTHLY` / `_YEARLY` | — | Optional Stripe Price IDs; inline prices otherwise. |
| `GOOGLE_PLAY_SERVICE_ACCOUNT` | — | Service-account JSON (or a path to it) with access to the app in Play Console; checks the app's Google Play purchases. |
| `GOOGLE_PLAY_PACKAGE`   | `com.duastella.app`     | Android package name.                      |
| `GOOGLE_PLAY_PRODUCT_MONTHLY` / `_YEARLY` | `premium_monthly` / `premium_yearly` | Play Console subscription product IDs. |
| `GOOGLE_PLAY_RTDN_TOKEN` | —                      | Secret in the Pub/Sub push URL for real-time notifications (`/api/billing/google/rtdn?token=…`). |
| `SMTP_HOST` / `SMTP_PORT` / `SMTP_USER` / `SMTP_PASS` | — / `587` | SMTP server for the sign-in code emails. |
| `MAIL_FROM`             | `Calendaria Duastella <no-reply@duastella.com>` | Sender of those emails. |
| `GOOGLE_CLIENT_IDS`     | —                       | OAuth client IDs (comma-separated) accepted for Sign in with Google. |
| `GOOGLE_WEB_CLIENT_ID`  | —                       | Web client ID for the website's Google button (also accepted above). Its Authorized JavaScript origins must include `PUBLIC_URL`. |
| `TRUST_PROXY`           | `loopback, linklocal, uniquelocal` | Proxies trusted for the client IP (Express `trust proxy`). |
| `DATABASE_PATH`         | `./data/calendaria.sqlite` | SQLite file (`:memory:` for a throwaway DB). |
| `AI_PROVIDER`           | `EVENTS_AI_PROVIDER`    | DuaStella AI (`/api/ai`): `anthropic` or `openai`. |
| `AI_API_KEY`            | —                       | Its key (falls back to `EVENTS_AI_API_KEY` for the same provider, then `ANTHROPIC_API_KEY` / `OPENAI_API_KEY`). |
| `AI_MODEL`              | `claude-sonnet-5-5` / `gpt-5` | Model for DuaStella AI.              |
| `AI_TIMEOUT_MS`         | `110000`                | Timeout for each DuaStella AI call.        |
| `EVENTS_AI_PROVIDER`    | `anthropic`             | AI used for event suggestions: `anthropic` or `openai`. |
| `EVENTS_AI_API_KEY`     | —                       | Server-side key for that provider (falls back to `ANTHROPIC_API_KEY` / `OPENAI_API_KEY`). |
| `EVENTS_AI_MODEL`       | `claude-sonnet-5-5` / `gpt-5` | Model used for the search.            |
| `EVENTS_AI_TIMEOUT_MS`  | `120000`                | Timeout for the AI call.                   |
| `EVENTS_MAX_WEB_SEARCHES` | `5`                   | Max web searches per request (Anthropic).  |
| `EVENTS_HORIZON_DAYS`   | `180`                   | How far ahead to look for events.          |
| `EVENTS_LINK_TIMEOUT_MS` | `5000`                 | Timeout for each event link check.         |
| `EVENTS_LINK_CONCURRENCY` | `5`                   | How many event links are checked at once.  |
| `EVENTS_SEARCH_LIMIT`   | `10`                    | Event searches allowed per Premium user per period. |
| `EVENTS_SEARCH_PERIOD_DAYS` | `7`                 | Length of the rolling quota period, in days. |
| `SYNC_MAX_ACCOUNT_MB`   | `50`                    | Encrypted sync data stored per account, in MB. |
| `SYNC_REQUESTS_PER_MINUTE` | `120`                | Sync push/pull requests per account per minute. |
| `FEEDBACK_PER_HOUR`     | `10`                    | Feedback reports per client IP per hour.   |
| `FEEDBACK_EMAIL`        | —                       | Admin address each feedback report is emailed to (needs SMTP); empty = stored only. |

Without `STRIPE_SECRET_KEY` the server still runs, but `POST /api/checkout`
and the webhook answer `503`. Without an AI key, `POST /api/events/suggest`
and `POST /api/ai` answer `503`. Without `SMTP_HOST` sign-in codes are only printed in the log
(for local development); with `NODE_ENV=production`, `POST /api/auth/code`
then answers `503`.

## API

| Method | Path                         | Description                                         |
| ------ | ---------------------------- | --------------------------------------------------- |
| `GET`  | `/api/health`                | Liveness check: `{ status: "ok", uptime, timestamp }`. |
| `GET`  | `/api/plans`                 | The Premium plans: `{ plans: [{ id, name, amount, currency, recurring, interval }] }`. |
| `POST` | `/api/auth/code`             | Body `{ email, language? }` → `204`: emails a 6-digit code. |
| `POST` | `/api/auth/verify`           | Body `{ email, code, installId? }` → `{ token, account: { id, email } }`. |
| `POST` | `/api/auth/register`         | Body `{ email, password, installId? }` → `201 { token, account }`. `409` if the email already has an account. |
| `POST` | `/api/auth/login`            | Body `{ email, password, installId? }` → `{ token, account }`; `401` wrong email or password, `429` too many failures. |
| `POST` | `/api/auth/password/reset`   | Body `{ email, code, password }` (code from `/api/auth/code`) → `{ token, account }`; ends the account's other sessions. |
| `POST` | `/api/auth/google`           | Body `{ idToken, installId? }` (Google ID token from the app or website) → `{ token, account }`. Needs `GOOGLE_CLIENT_IDS` or `GOOGLE_WEB_CLIENT_ID`. |
| `GET`  | `/api/auth/config`           | `{ googleClientId }`: the website's Google button client ID, or `null`. |
| `GET`  | `/api/auth/me`               | Bearer token → `{ account, subscription }`. |
| `POST` | `/api/auth/logout`           | Bearer token → `204`: ends that session. |
| `DELETE` | `/api/auth/account`        | Bearer token → `204`: cancels a running subscription and deletes the account. |
| `POST` | `/api/checkout`              | Bearer token, or body `email` (website) → `201 { id, url, userId }`: redirect the user to `url`. Body `{ planId, email? }`. |
| `POST` | `/api/webhook`               | Stripe webhook (signature-verified with `STRIPE_WEBHOOK_SECRET`). |
| `GET`  | `/api/subscription/:userId`  | `{ userId, premium, plan, status, currentPeriodEnd }` (the website's success page). |
| `POST` | `/api/events/suggest`        | Bearer token; body `{ objectives, city?, onlineOnly?, language? }` → `{ events, from, to, quota }`. Premium only. |
| `POST` | `/api/ai/demo`               | The free demo. Bearer token; body `{ objective, language? }` → `{ demo: { objective, summary, metrics, steps, weeks, events } }`. One successful call per email: `409` after that. `401` signed out, `503` no AI key, `429`/`502` the AI call failed (not counted). |
| `POST` | `/api/ai`                    | DuaStella AI. Bearer token; body `{ system, prompt, maxTokens?, images?: [{ mediaType, data }] }` (base64, up to 4, 12 MB body) → `{ text }`. `401` signed out, `403` not Premium, `503` no AI key, `429`/`502` the AI call failed. |
| `POST` | `/api/sync/push`             | Bearer token; body `{ records: [{ id, updatedAt, deviceId, nonce, ciphertext }] }` (up to 500, 4 MB body) → `{ accepted, skipped, cursor }`. `400` invalid record, `401` signed out, `413` storage limit, `429` too many requests. |
| `GET`  | `/api/sync/pull?since=&limit=` | Bearer token → `{ records: [{ id, updatedAt, deviceId, nonce, ciphertext }], cursor, more }`: the records stored after cursor `since` (default `0`), oldest first. |
| `POST` | `/api/feedback`              | Bearer token optional; body `{ type, message, email?, app?, device?, settings? }` (32 KB body) → `201 { id }`. `400` invalid input, `429` too many reports. |

### Accounts

Signing in is optional in the app; Premium needs it, so a purchase follows
the person to every device. The app signs in with an emailed code or
Google; the website with Google or email and password.

1. `POST /api/auth/code` emails a random 6-digit code (stored hashed) that
   expires after 10 minutes. One code per minute and 5 per hour per email,
   20 per hour per IP; more answer `429`.
2. `POST /api/auth/verify` checks it (5 wrong guesses lock it), creates the
   account on first sign-in (`acc_<uuid>`) and answers a session `token`
   (32 random bytes, stored hashed; unused for a year, it expires). The app
   sends it as `Authorization: Bearer <token>`.
3. `installId` (the app's anonymous install ID): Premium bought on that
   install before accounts existed moves to the account, unless the account
   already has an active plan.
4. Passwords (website) are stored as scrypt hashes and must have 8–200
   characters. Registering doesn't prove the email, so it only works for an
   email with no account, and the account stays unverified. When someone
   later proves the email (code, Google or password reset), a password from
   an unverified registration is dropped and its sessions end. 10 failed
   logins per email (50 per IP) in 15 minutes answer `429`.

`DELETE /api/auth/account` (the app stores require it) cancels a running
Stripe subscription first, then deletes the account, its sessions,
subscription, customer row, search history and encrypted sync records.

### Encrypted sync

The app syncs a person's data between their phone, desktop and web app
end to end encrypted. Each device encrypts every change record with a key
derived on the device from the person's passphrase; the server never gets
the passphrase or the key, so it can't read anything it stores. Sync needs
a signed-in account (`Authorization: Bearer <token>`; `401` otherwise) and
is free.

A record is `{ id, updatedAt, deviceId, nonce, ciphertext }`:

- `id` — opaque record id chosen by the app (1–128 of `A-Z a-z 0-9 . _ : -`).
  It should not reveal the table or contents (e.g. a keyed hash of them).
- `updatedAt` — when the change was made, epoch milliseconds; at most a day
  ahead of the server's clock.
- `deviceId` — the device that made it (same characters as `id`).
- `nonce`, `ciphertext` — base64 (8–64 and up to 131072 characters). Table
  name, fields and the deleted flag all live inside the ciphertext.

The `sync_records` table stores exactly these, plus the account id, a
`seq` cursor and the time received. It has no plaintext columns.

`POST /api/sync/push` keeps one record per `(account, id)`: a record
replaces the stored one only if its `updatedAt` is newer (equal times: the
larger `deviceId` wins), the same last-writer-wins rule the app applies.
Older ones are counted in `skipped`. A stored record gets a new, higher
cursor; the response's `cursor` is the account's highest. The whole push is
saved in one transaction.

`GET /api/sync/pull?since=<cursor>` returns the records whose cursor is
above `since`, oldest first: up to `limit` (default 500, max 1000) and about
4 MB of ciphertext per page. Keep the returned `cursor` and call again
while `more` is `true`. A device also gets its own pushed records back and
can skip those with its `deviceId`.

Limits: 500 records and 4 MB per push, `SYNC_MAX_ACCOUNT_MB` of ciphertext
per account (a push that would go over is rejected whole with `413`), and
`SYNC_REQUESTS_PER_MINUTE` push and pull requests per account (`429` with
`Retry-After`). Deleting the account deletes its sync records.

### Feedback

The app's Settings has a "Send feedback / Report a problem" form that posts
to `POST /api/feedback`. Signing in is not needed; with a Bearer token the
report also stores the account id.

- `type` — `feedback` or `problem`.
- `message` — required, 1–5000 characters after trimming.
- `email` — optional reply address (checked like sign-in emails).
- `app` — optional object, e.g. `{ version, build }` (up to 512 characters of JSON).
- `device` — optional object, e.g. `{ platform, osVersion, model }` (up to 1024).
- `settings` — optional anonymised plan-settings summary, sent only when the
  person ticks the opt-in box (up to 4096).

Anything else answers `400` with `{ error }`. Each report is saved in the
`feedback` table (`type`, `message`, `email`, `user_id`, the three
attachments as JSON text, `created_at`) and answered `201 { id }`. At most
`FEEDBACK_PER_HOUR` reports per client IP per hour (`429` with
`Retry-After`). With `FEEDBACK_EMAIL` and SMTP set, each report is also
emailed there (Reply-To: the sender's email); a failed email doesn't fail
the request. Deleting an account keeps its reports but clears their
`user_id`.

### Free demo

Right after signing up, the app's introduction asks for one objective and
calls `POST /api/ai/demo`. The prompt lives on the server (`src/ai.js`), so
the free call can't be used for anything else: the AI takes the objective
seriously, whatever it is, and answers JSON with the objective made
concrete (name, deadline 1–12 months away, unit, goal), 2–3 metrics (what
one rep is, how many, minutes each), 3–4 steps with dates, the first 2
weeks and 2–3 kinds of events worth looking for. `parseDemo` keeps only
those fields, trimmed, with dates forced into range; an unusable answer is
a `502`.

Each email gets one successful call. The `demo_uses` table keeps a SHA-256
of the email, taken before the call and given back if it fails, so a
failed call isn't counted. It isn't deleted with the account, so signing up
again with the same email doesn't give a second call.

### Event suggestions

`POST /api/events/suggest` asks the configured AI provider, with its web
search tool enabled (Anthropic `web_search`, OpenAI Responses `web_search`),
to find real events related to the user's objectives in the next
`EVENTS_HORIZON_DAYS` days. The API key never leaves the server.

Needs a signed-in account (`Authorization: Bearer <token>`; `401` otherwise).
Request body:

- `objectives` — 1–10 items, each a string or `{ title, description? }`.
- `city` — the user's city; required unless `onlineOnly` is `true`.
- `onlineOnly` — `true` to search only online events.
- `language` — optional two-letter code to prefer events in that language.

Response `200`:

```json
{
  "from": "2026-10-05",
  "to": "2027-01-03",
  "events": [
    { "name": "Open de Ajedrez de Madrid", "date": "2026-11-15",
      "place": "Centro Cultural, Madrid", "url": "https://…", "objective": "Ajedrez" }
  ]
}
```

Every event has a full `date` (`YYYY-MM-DD`, year included) inside the
window, a non-empty `place` (`"Online"` when unknown) and an `http(s)` `url`;
entries the AI returns without them are dropped, and the list is sorted by
date (max 30). Before responding, the server checks every `url`
(`src/linkCheck.js`): a `HEAD` request, falling back to `GET`, with redirects
followed and a `EVENTS_LINK_TIMEOUT_MS` timeout, at most
`EVENTS_LINK_CONCURRENCY` at once. Events whose link doesn't answer `2xx`/`3xx`,
or that point at localhost or a private address, are dropped.

The response also carries `quota: { limit, used, remaining }`.

**Premium and quota.** Only accounts whose subscription has `premium: true`
may search; others get `403`. Each Premium user may run
`EVENTS_SEARCH_LIMIT` searches in any rolling `EVENTS_SEARCH_PERIOD_DAYS`-day
window, recorded in the `event_searches` table. Past that the route answers
`429 { error, limit, used, resetAt }` with a `Retry-After` header. A search
whose AI call fails (`502`) is not counted.

Errors: `400` invalid body, `401` not signed in, `403` not Premium, `429` search limit reached,
`503` no AI key, `502` the AI call failed or its answer couldn't be parsed.

### Plans

| `planId`   | Price            | Stripe mode    |
| ---------- | ---------------- | -------------- |
| `monthly`  | 4,99 € / month   | `subscription` |
| `yearly`   | 39,99 € / year   | `subscription` |

Only these two are sold, in the app and on the website (which also shows a
free plan that needs no checkout). The old `lifetime` plan (99,99 € once) is
no longer sold and `POST /api/checkout` rejects it, but earlier lifetime
purchases stay Premium.

Premium belongs to an account (its id is the `userId` in the tables): the
signed-in one when the app or the website (`/login`, same email code) sends
its Bearer token, or the account of an `email` in the body (created if
needed; signing in to the app with that email then unlocks Premium). The
website no longer uses the `email` form, but it still works. Neither gives
`401`.

### Checkout flow

1. The app or website calls `POST /api/checkout` and opens the returned `url`.
2. After paying, Stripe redirects to `PUBLIC_URL/success?session_id=…`; if the
   user backs out, to `PUBLIC_URL/cancel`. Both are pages of the website.
3. Stripe calls `POST /api/webhook`. The server handles
   `checkout.session.completed`, `checkout.session.async_payment_succeeded` and
   `customer.subscription.created|updated|deleted`, and stores the user's plan,
   status and period end.
4. The app reads `GET /api/auth/me`; the website's success page polls
   `GET /api/subscription/:userId` with the `userId` checkout answered.
   `premium` is `true` for an
   `active`/`trialing` subscription whose period hasn't ended, or a paid
   lifetime plan bought before it stopped being sold (later subscription
   events never overwrite it).

### Webhook setup

In the Stripe dashboard add an endpoint `PUBLIC_URL/api/webhook` with the
events above, and put its signing secret in `STRIPE_WEBHOOK_SECRET`. Locally:

```bash
stripe listen --forward-to localhost:3000/api/webhook
```

Unknown `/api/*` routes return `404` JSON. Any other path is looked up in the
website folder (`/pricing` also matches `pricing.html`); if nothing matches,
`404.html` from the website is served when present.
