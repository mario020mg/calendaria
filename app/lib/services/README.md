# lib/services/

- **Plans are built without AI.** `AiService.buildLocalPlan` (what Hoy's
  "Generar" calls unless the user typed free-text restrictions) runs the
  same repair pipeline on an empty AI answer: fixed blocks, done blocks,
  slot/timed events, then each indicator's reps — most behind first, mental
  work (learning/work/creative/admin, guessed from the indicator's name by
  `_guessAction`) from the energy peak, exercise from the energy valley,
  each subject in one run — inside the usable hours. No API key or network.
  The AI is only used for free-text restrictions, "Ajustar plan", creating
  objectives and filling a form from the user's words (a week template's
  blocks, or events: `generateEventDrafts`, which never guesses a date).
  For indicator plans the context's
  `metrics_exceed_available_time` forecast isn't shown (the breakdown's
  budget is now the whole usable window); only reps that really didn't fit
  are reported.
- **Move to later without AI.** `AiService.moveLater(plan:, blockIndex:,
  now:, cfg:, doneIndices:, locale:)` is static and pure, like
  `buildLocalPlan`. The block jumps one unfinished block later; done, fixed,
  event and free blocks, and the blocks before it, never move, and the blocks after it
  keep their order and never start before their own start time. Used by
  Hoy's long-press "Mover a más tarde" and by coach mode's "Move to later"
  notification action (both through `TodayScreen._moveLater`).
- **Which AI: `AiMode`** (`ai_mode` in `shared_preferences`, chosen in the
  introduction and in Settings → AI; `AiService.getAiMode` treats "never
  chosen" as `ownKey`, so older installs keep their key). `_callAi`
  dispatches on it: `ownKey` uses the saved key as before; `duastella`
  sends the call to our server through `DuaStellaProvider` (`POST /api/ai`
  with the session token, no key; `401` → `DuaStellaAiException.signedOut`,
  `403` → `.notPremium`); `none` throws `AiDisabledException`. All three
  have their own `describeError` message. `checkApiKey` checks a key with a
  live, free call (listing the provider's models): true on `200`, false on
  `401`/`403`.
- **AI replies in the app's language.** Screens pass
  `Localizations.localeOf(context)` to `AiContextBuilder.buildContext`
  (`locale:` → context `language` = `{code, name}`), `generateIndicators`
  and `generateObjectives`. `utils/ai_language.dart` maps the 24 EU language
  codes to English names (anything else → English) and builds the
  `LANGUAGE:` line added to every user prompt; the system prompts tell the
  model to write reasoning, descriptions and names in that language while
  JSON keys and `kind`/`action` values stay in English.
- `billing_service.dart` — `BillingService` (singleton `instance`), the
  app's side of Premium. Talks to `server/` (base URL: `--dart-define=
  CALENDARIA_SERVER_URL=…`, else the production server
  `https://duastella.com`; `setBaseUrl` overrides it at runtime).
  Premium belongs to the signed-in account (`AuthService` below).
  `startCheckout(planId)` → `POST /api/checkout` with the session's Bearer
  token (`SignInRequiredException` while signed out or once the session
  expired), then opens the returned URL
  through the `calendaria/browser` method channel (`MainActivity.kt`,
  `AppDelegate.swift`) — no `url_launcher`, since `pubspec.yaml` is locked;
  throws `UnableToOpenUrlException` if nothing opened it. `refreshStatus()`
  → `GET /api/auth/me` (signed out: no Premium, no request), stores the flag
  in `shared_preferences` and publishes it on the `premium` `ValueNotifier`
  the UI listens to. `main.dart` loads and re-syncs it at startup.
  `getUserId()` is the anonymous install UUID, now only sent when signing in.
  `verifyGooglePurchase(token)` → `POST /api/billing/google/verify` (409 →
  `PurchaseOwnedElsewhereException`); the status also carries `store`
  (`google`/`stripe`), cached like the plan. `playSubscriptionsUrl(plan)`
  is Google Play's page to manage the subscription.
- `server_status.dart` — `ServerStatus` (singleton), whether our server
  answered the last call. Every request to `server/` (`BillingService`,
  `AuthService`, `EventSuggestionService.search`, `ObjectiveDemoService.run`,
  `DuaStellaProvider`) is wrapped in `ServerStatus.instance.track(...)`,
  each with its own timeout: any HTTP answer sets `offline` to false, a
  thrown error (no network, DNS, TLS, timeout) sets it to true. `HomeScreen`
  shows an "offline" strip above the bottom bar while it's true, with a
  retry (`recheck()` → `GET /api/health`, then `refreshStatus`); it also
  rechecks when the app comes back to the foreground. Nothing waits on the
  server: startup's `_syncPremium` isn't awaited, `refreshStatus` throws
  `BillingOfflineException` and keeps the cached Premium flag, and every
  screen catches these errors. Plans ("Generar" → `buildLocalPlan`) and all
  CRUD are local. Direct calls to Anthropic/OpenAI with the user's key are
  not tracked (they aren't our server).
- `play_billing.dart` — `PlayBilling` (singleton), Premium on Android via
  `in_app_purchase` (Google Play Billing). `start()` (from `main.dart`)
  listens to Google Play's purchase updates; each purchased or restored
  purchase goes to `BillingService.verifyGooglePurchase` and is completed
  (acknowledged) only after the server accepted it, so a failed check is
  retried at the next start. `buy(planId)` opens Google Play's sheet for
  `productIds[planId]` (`premium_monthly`/`premium_yearly`), tagged with the
  account id; `restore()` asks Google Play for the account's purchases again.
  Outcomes go out on `results` (`PlayPurchaseResult`). `supported` is true
  on Android only.
- `calendar_sync_settings.dart` — `CalendarSyncSettings` (singleton), the
  two calendar-sync opt-ins, both off by default: `readEnabled` (read the
  device's calendars so plans avoid meetings) and `writeEnabled` (write plan
  blocks to a 'DuaStella' calendar). `ValueNotifier`s backed by
  shared_preferences (`calendar_sync_read_enabled`,
  `calendar_sync_write_enabled`); `load()` runs when Settings opens, the
  setters save right away. Shown in Settings' "Calendar sync" card.
- `calendar_sync_service.dart` — `CalendarSyncService` (singleton), the
  device-calendar side of sync via the `device_calendar` plugin
  (READ/WRITE_CALENDAR on Android, calendar usage strings in iOS
  Info.plist). `requestPermission()` / `hasPermission()`, `listCalendars()`
  (`DeviceCalendarInfo`, without the 'DuaStella' calendar), and
  `selectedIds` — the calendars to check, saved in shared_preferences under
  `calendar_sync_selected_ids` by `setSelected()`. Every call returns
  false/empty with no plugin call while `readEnabled` is off. Settings shows
  the calendars as checkboxes under the "Read my calendars" switch.
  `busyBlocksFor(date)` returns that date's busy time from the picked
  calendars as `ExternalBusyBlock`s (models.dart: local start/end, title,
  calendar id/name; `startMinute`/`endMinute` 0..1440), sorted by start.
  It skips all-day, free/transparent and cancelled events and clips each one
  to the date. It loads the saved selection itself if needed.
  Hoy's "Generar" and "Ajustar plan" load the sync settings, call it for
  the plan date and
  pass the result to `AiContextBuilder.buildContext(busyBlocks:)`, which
  lists them as `ctx['external_busy']` (`start`/`end`, `start_minute`/
  `end_minute` 0..1440, `title`, `calendar`). `_enforceIndicatorSessions`
  holds them as blocked time (`origin: 'external'` blocks in `kept`, so
  `fits`/`_gaps` keep reps, events and rests off them, buffer included),
  takes them out at the end, and `_outsideBusy` cuts fixed blocks and slot
  events around them (an overlapping indicator block would be dropped
  whole; free and done blocks are left as they are). Reps that no longer
  fit go to "No caben hoy" as usual. Every plan, local or AI (generate and
  adjust), goes through `_parseResponse` → `_enforceIndicatorSessions`, so
  an AI block on a meeting is moved (reps re-placed in a free gap) or
  removed before the plan is saved.
  Write-back: `DayPlanDao.savePlan` (every save: Generar, Ajustar, editing)
  calls `writePlan(plan)`, which runs saves one at a time and never throws.
  It does nothing, with no plugin call, while `writeEnabled` is off or
  calendar access isn't granted. Otherwise it finds the writable calendar
  named 'DuaStella' (or creates it, local account 'DuaStella'), deletes that
  day's events stored in `calendar_sync_events` (`CalendarSyncEventDao`,
  only those in the DuaStella calendar) and any other DuaStella event
  starting that day, then writes one event per non-free block (title = the
  block's description, else the reminder's default title) and stores their
  IDs for the date. No other calendar is ever written to.
  `requestWriteAccess()` asks for calendar access when the Settings
  "write" switch is turned on.
  Turning sync off: when the "write" switch is turned off, Settings asks
  whether to delete the 'DuaStella' calendar. "Delete" calls
  `removeDuaStellaCalendar()`, which runs after any pending `writePlan`, does
  nothing while `writeEnabled` is back on, deletes every writable calendar
  named 'DuaStella' (if one can't be deleted, it deletes the stored events
  in it instead) and clears `calendar_sync_events`. "Keep it" leaves the
  calendar as it is; it just stops being updated. With `readEnabled` off,
  `hasPermission`, `requestPermission`, `listCalendars` and `busyBlocksFor`
  return at once with no plugin call, so plans are built with no busy time.
- `plan_notifications.dart` — `PlanNotifications` (singleton), plan
  reminders with `flutter_local_notifications`: `DayPlanDao.savePlan` calls
  `schedulePlan`, which replaces that day's reminders with one per block
  still ahead (id = block id, at its start, local time zone from
  `flutter_timezone`); `setBlockDone` cancels the block's. Exact alarms when
  Android allows them, else inexact. `init()` runs in `main.dart` (which
  also reschedules today's plan); before it, everything is a no-op, so tests
  get no reminders. `requestPermission()` (the introduction) and
  `setEnabled()` (Settings' "Recordatorios" switch).
  **Gentle coach mode** (for users who struggle to get started):
  `setCoachMode(on)` (Settings' switch) saves it in `shared_preferences`
  (`plan_notifications_coach_mode`, default off) and publishes it on the
  `coachMode` `ValueNotifier`; `init()` reads it back. With it on,
  `schedulePlan` adds two notifications per block still ahead, with the same
  day payload (`yyyy-MM-dd`), so replacing a day's reminders clears them too:
  - a **heads-up** `headsUpLead` (5 min) before the start, id
    `headsUpId(blockId)` = `700000000 + blockId`, title
    `notifHeadsUpTitle`, body the plain `HH:MM–HH:MM` range;
  - a **"still on it?"** check-in at the block's end, id
    `stillOnItId(blockId)` = `1400000000 + blockId`, with two buttons:
    `actionDone` (`coach_done`, runs in the background) and
    `actionMoveLater` (`coach_move_later`, opens the app); on iOS through
    the `coach_still_on_it` category registered in `init()`.
  `cancelBlock` (a block marked done) cancels the block's start reminder,
  heads-up and check-in. Turning coach mode off cancels every pending
  notification with an id ≥ 700000000 on every day; turning it on
  reschedules today's plan.
  **Actions.** `init()` passes `_onResponse` (app running) and the
  top-level `coachBackgroundResponse` (`@pragma('vm:entry-point')`, app in
  the background or closed; it initializes the Flutter binding and plugins
  first) to the plugin, and runs `_onResponse` for a notification that
  launched the app (`getNotificationAppLaunchDetails`). Only "still on it?"
  check-ins act (`_stillOnItTarget`: id ≥ `stillOnItId(0)`, block id = id −
  `stillOnItId(0)`, day from the payload); other taps just open the app.
  "Done" goes through `_markDone` in both handlers: it marks the block done
  in the database, cancels its notifications and, for today's plan, adds
  its reps to its indicator (as marking it done on Hoy does). "Move to
  later", or a tap on the check-in, publishes a `CoachRequest(CoachAction
  .moveLater, blockId, day)` on the `coachRequest` `ValueNotifier` (a new
  object each time; the receiver sets `handled`). `HomeScreen` switches to
  Hoy and `TodayScreen` moves the block with the rules (see
  `AiService.moveLater` below); no AI is involved. Android needs the
  plugin's `ActionBroadcastReceiver` in `AndroidManifest.xml` for the
  background "Done".
- `today_widget.dart` — `TodayWidget` (singleton), the Android "Today"
  home-screen widget (`android/.../TodayWidgetProvider.kt`, layout
  `res/layout/today_widget.xml`, provider `res/xml/today_widget_info.xml`).
  `DayPlanDao.savePlan` and `setBlockDone` call `refresh()`, which
  (debounced 300 ms) re-reads today's plan and sends `payload()` as JSON
  over the `calendaria/widgets` channel (`updateToday` in `MainActivity.kt`).
  The provider stores it and shows the next 3 blocks not done and not over,
  with times and an "AHORA" marker; it redraws every 15 minutes on its own
  inexact alarm. Premium only: without it the payload has no blocks and the
  widget shows a locked note. Tapping a block opens the app with its id;
  `MainActivity` hands it to Dart (`takeLaunchBlock` at start, `openBlock`
  later), which publishes a `WidgetBlockRequest` on `openBlock`
  (`HomeScreen` shows Hoy, `TodayScreen` scrolls to and outlines it).
  `start()` runs in `main.dart`; before it (and off Android) all no-ops.
  The block going on now has a "✓ Hecho" button: a broadcast back to the
  provider, which shows the block done at once and, through
  `WidgetBackground.kt`, runs the `todayWidgetDone` entry point of
  `main.dart` in a headless engine (no UI). That calls
  `runTodayWidgetDone`: Premium check, `markBlockDone`, a fresh push to the
  widget and to the Progress widgets (`ProgressWidget.push`), then
  `finished` so the engine is destroyed (9 s timeout).
- `progress_widget.dart` — `ProgressWidget` (singleton), the Android
  "Progress" home-screen widget (`android/.../ProgressWidgetProvider.kt`,
  layout `res/layout/progress_widget.xml`, provider
  `res/xml/progress_widget_info.xml`). Same path as `TodayWidget`:
  `refresh()` (debounced 300 ms; called by `addIndicatorProgress`, the goal
  writes in `ObjectiveDao`, `savePlan` and `setBlockDone`) sends every goal
  with indicators as `{id, name, pct, due, done}` (`due`/`done` = its reps
  in today's plan) over `calendaria/widgets` (`updateProgress`). Each
  widget shows one goal, picked when it's added in
  `ProgressWidgetConfigureActivity.kt` (lists the goals from that JSON,
  stores `goal_<appWidgetId>`; reconfigurable on Android 12+). Premium
  only: without it no goals are sent and the widget shows the locked note.
- `block_done.dart` — `markBlockDone(blockId, day)`, marking a block done
  without UI with Hoy's writes (`setBlockDone`, and for today
  `addIndicatorProgress`, which also moves the practice level). Used by the
  coach's "Done" notification button and the Today widget's "Done" button.
- `setup_guide.dart` — `SetupGuide`, the first-run guide's current step
  (usableHours → week → objectives → events → today, with `next()` and
  `back()`), saved in `shared_preferences`. The last step opens Hoy without
  a plan; the user creates it with "Generar plan de hoy" (nothing is
  generated automatically). `firstRun` stays true until the
  guide is finished once (`setup_guide_completed`); `usableHoursSaved()` /
  `markUsableHoursSaved()` (Settings' `_save`) track whether the hours
  were ever saved, since the config row always exists with defaults.
- `starters.dart` — the setup guide's starter templates, all built with
  the app's translations and never saved by themselves. `Persona`
  (student, office 9–17, shift worker 6–14, freelancer) gives
  `starterHours` (wake, bed and plannable window, each valid for
  `validateUsableWindow`) and `starterWeek` (a Monday–Friday
  `WeekTemplate`). `ObjectiveStarter` gives `starterObjective`: one metric
  with its weekly pace worked out (e.g. a language: 3 lessons a week for 26
  weeks = 78 lessons of 30 min).
- `objective_demo.dart` — `ObjectiveDemoService` (singleton `instance`),
  the introduction's one free DuaStella AI call (`POST /api/ai/demo`, see
  `server/src/ai.js`): the server holds the prompt and allows one
  successful call per email. `run(objective, language)` returns an
  `ObjectiveDemo` (goal, metrics, steps, first weeks, kinds of events),
  kept in `shared_preferences` (`saved()`); `DemoException` says why it
  failed (`used` on `409`, `signedOut`, `network`, `failed`).
  `ObjectiveDemo.toObjective()` turns the answer into an unsaved
  `Objective` for the Objetivos step.
- `auth_service.dart` — `AuthService` (singleton `instance`), the optional
  sign-in against `server/src/auth.js`. `signInWithGoogle()` (package
  `google_sign_in`, client IDs from `--dart-define=GOOGLE_SERVER_CLIENT_ID`
  / `GOOGLE_IOS_CLIENT_ID`) sends Google's ID token to `/api/auth/google`;
  `signInWithPassword(email, password, create:)` uses `/api/auth/login`, or
  `/api/auth/register` to create the account (no email is sent); or by
  emailed code: `requestCode(email, language:)` (the server emails a 6-digit
  code), then `verify(email, code)`. Each saves the session token, account id and email in
  `shared_preferences`, publishes the `Account` on the `account`
  `ValueNotifier` and refreshes Premium; it also sends the install ID, so
  Premium bought on this install before accounts existed moves to the
  account. `signOut()` and `deleteAccount()` (cancels a running
  subscription, deletes the account on the server) both end with
  `clearLocal()`, which also drops the premium flag. Failures throw
  `AuthException` with an `AuthError` for the screen's message.
- `sync_crypto.dart` — `SyncCrypto` (singleton `instance`), end-to-end
  encryption for sync (package `cryptography`). The key is derived on the
  device from a recovery code (`newRecoveryCode()`: 28 Crockford base32
  characters, 140 bits) or the user's own passphrase (≥ `minPassphrase` = 12
  characters) with PBKDF2-HMAC-SHA256, 600 000 rounds, salted with
  `duastella-sync-v1:<account id>`, in a `compute` isolate. `normalize`
  lets a recovery code be typed back in any case, with or without dashes.
  The 32-byte master key is saved only in `flutter_secure_storage`
  (`sync_key_v1`: `{v, account, key}`). Where the secure store can't write
  (web outside a secure context, Linux without a keyring) the key is kept in
  memory only, and `SyncKeyInfo.persisted` is false. HKDF-SHA256 derives
  three subkeys from the master key: an AES-256-GCM key for records, an HMAC
  key for record ids, and an 8-hex fingerprint (`ABCD-1234`) that Settings
  shows so the user can compare devices.
  `encrypt(SyncChange)` → `EncryptedRecord` (`id`, `updatedAt`, `deviceId`,
  base64 `nonce` and `ciphertext` + 16-byte tag), which is exactly what
  `POST /api/sync/push` takes. The id is `HMAC(table:uid)` (32 hex), so the
  server can't tell which table a record is from. The id, `updatedAt` and
  `deviceId` are the associated data, so the record can't be moved or
  re-dated. `decrypt` reverses it and checks those values against the
  plaintext. A bad tag, base64 or JSON, or a mismatch, throws
  `SyncKeyException(SyncKeyError.wrongKey)`. With no key, both throw
  `.noKey`. `load(accountId)` reads the stored key and ignores a key saved
  for another account. `forget()` deletes it.
  The `key` `ValueNotifier` (`SyncKeyInfo?`) drives the
  Settings card `widgets/sync_key_card.dart`. The passphrase and keys are
  never sent anywhere or written to the database or `shared_preferences`.
- `sync_service.dart` — `SyncService` (singleton `instance`), multi-device
  sync. It runs only while someone is signed in, this device has the sync
  key, and the user turned sync on in Settings (`setEnabled`, saved as
  `sync_enabled`, off by default). One run (`syncNow`) is:
  - **pull:** `GET /api/sync/pull?since=<pull cursor>` page by page. Records
    from this device are skipped. The rest are decrypted with
    `SyncCrypto.decrypt` and merged with `Repository.applyRemoteChanges`.
  - **push:** `Repository.changesSince(<push cursor>, localOnly: true)`,
    encrypted with `SyncCrypto.encrypt` and sent to `POST /api/sync/push`
    in batches of 200. A batch never splits changes that share an
    `updatedAt`, because the cursor is exclusive. The push cursor moves to
    the batch's last `updatedAt` once the server accepts it.

  Runs start from `main.dart` (`start()`, right after `AuthService.load()`,
  not awaited; it also loads the stored key with `SyncCrypto.load`), and
  then whenever one of these happens:
  - a DAO save (`Repository.localWrites`, debounced 3 s);
  - the account or the key changes;
  - `ServerStatus.offline` turns false after an offline failure;
  - the app comes back to the foreground;
  - the user taps "Sync now".

  Only one run at a time; a trigger during a run queues one more run.

  Offline, nothing is lost: what to push is always re-read from the
  database after the push cursor, so changes made offline go out on the
  next run. A network failure (`SyncProblem.offline`) or a server error
  retries by itself after 1, 2, 4… minutes (at most 15). Other outcomes:
  - `401`: signs out locally (`signedOut`);
  - `413`: `storageFull`, with no automatic retry;
  - a record that doesn't decrypt is skipped and counted (`wrongKey`, with
    `undecryptable`), so one device with another key doesn't block sync.

  The cursors (`sync_push_cursor_`, `sync_pull_cursor_`), the last sync time
  (`sync_last_at_`) and the undecryptable count (`sync_undecryptable_`) are
  in `shared_preferences`, keyed by `<account id>_<key fingerprint>`. A new
  key or another account therefore uploads this device's data again and
  re-reads the server from the start.

  `status` (`SyncStatus`: `enabled`, `syncing`, `lastSync`, `pending`,
  `undecryptable`, `problem`) drives Settings' "Sync" card
  (`widgets/sync_card.dart`). Screens aren't refreshed after remote changes
  are applied, and those changes don't schedule reminders or write to the
  device calendar.
- `event_suggestion_service.dart` — `EventSuggestionService` (singleton
  `instance`), the client for `POST /api/events/suggest`. It uses
  `BillingService`'s server URL and the session's Bearer token (signed out:
  `EventSuggestionException(401)`, `needsSignIn`). `search(objectives:,
  language:)` sends up to 10 objectives (`{title, description?}`), the
  app's language, and the location from `shared_preferences`
  (`event_location_city` / `event_location_online_only`, the keys the
  Settings screen is meant to write; with no city it sends
  `onlineOnly: true`, since the server requires a city otherwise). It stores
  the returned `SuggestedEvent`s (name, full date, place, url, objective) in
  `event_suggestions_cache` and the time in `event_suggestions_last_search`.
  `getCached()` reads them back offline. `isSearchDue()` is true with no
  search yet or one 7+ days old (`searchInterval`). Failures throw
  `EventSuggestionException(statusCode, message)`. `isQuotaExceeded` means
  `429`, and `0` means the server couldn't be reached. A failed search
  stores nothing.
- `ai_service.dart` — `AiService`, the app's LLM integration. Builds
  prompts from the context `calendar_engine/` assembles, calls the
  configured provider (`AnthropicProvider` or `OpenAiProvider`, both
  implementing `AiProvider`), parses the response back into a `DayPlan`,
  and validates it. The user's own API key is kept by `SecureKeyStore`
  (`ApiKeyStore`) in the OS secure store via `flutter_secure_storage`
  (Keychain, Keystore-backed encrypted prefs, DPAPI, libsecret, and
  WebCrypto-encrypted storage on web); a key left in `shared_preferences` by
  older installs is moved there on first load and the old entry deleted. The
  key is never written to the database or `shared_preferences`, so sync
  (which only reads DB records) can't carry it; the only requests that send
  it are `AnthropicProvider`/`OpenAiProvider` and `checkApiKey`, straight to
  api.anthropic.com / api.openai.com (`DuaStellaProvider` gets an empty
  key). Exposes `generatePlan`, `adjustPlan`, and
  `generateIndicators`. Validation (`_validatePlan`) checks context-switch
  counts and active-minute bounds. `_parseResponse` also runs
  `_restoreFixedBlocks` (cycle #13, made self-enforcing in cycle #23) against
  every fixed `template_blocks` entry from the prompt context: cycle #13
  only cross-checked that each one survived generation/adjustment with the
  same start, end, and action and appended a warning if not — enforcement of
  `calendar_engine/`'s "never remove, shrink, or move" commitment note
  existed only as a prompt instruction the AI could ignore, so a
  non-compliant response still shipped with the violation intact. Cycle #23
  closes that gap: any commitment not reproduced exactly now has every block
  overlapping its original `[start, end)` range discarded (a block that only
  touches the boundary, e.g. one ending exactly at the commitment's start,
  does not overlap and is left alone) and the exact commitment re-inserted
  with `origin: 'fixed'`, before the plan is returned — so the returned
  `DayPlan.blocks` physically satisfies the guarantee regardless of what the
  AI returned. A warning is still appended for each commitment that needed
  repairing (reworded to "...se restauró automáticamente" instead of
  claiming it was simply "movido, acortado o eliminado"), so the user still
  sees that the AI attempted a non-compliant edit even though the final plan
  is correct. Scope limit: if the AI moved a commitment elsewhere instead of
  dropping it, only the original slot is guaranteed — a stray duplicate
  placed elsewhere in the plan (matching by description is unreliable, since
  the AI may legitimately rephrase it) is not cleaned up.
  Cycle #24 closes a related gap in the cycle #23 fix: previously, once a
  commitment's exact block *was* found reproduced, the loop moved on
  without checking whether some *other* block still overlapped that same
  `[start, end)` range, so the AI could double-book on top of an otherwise
  intact commitment and nothing removed the stray overlap. `_restoreFixedBlocks`
  now drops any such overlap too (the exact-match block itself is never
  considered "overlapping"), appending a warning worded "Un bloque se
  solapó con el compromiso fijo... y fue eliminado" — distinct from the
  "movido, acortado o eliminado; se restauró automáticamente" wording used
  when the commitment itself wasn't reproduced — so the two situations
  remain distinguishable in the UI.
  After that, `_enforceIndicatorSessions` rebuilds the plan in the daily
  process's step order, accepting each block only if it overlaps nothing
  already accepted and, when `is_today`, doesn't start before
  `current_time`: fixed blocks and `done_blocks` first (a done block the AI
  dropped is put back with `isDone: true`, so `TodayScreen._generate` keeps
  its checkmark), then exactly one block per `today_events` entry with a
  `duration_minutes` (resized to that length, or placed in the first free
  gap if the AI left it out; event blocks for prep/post-action events are
  dropped), then indicator blocks by urgency, then any missing reps in the
  free gaps, then rests. An AI block in the past or on top of another is not
  dropped — its reps are re-placed from now on. Nothing except fixed and
  done blocks is kept outside `usable_start`–`usable_end`: reps that don't
  fit are left out (least urgent first) and listed in
  `PlanBreakdown.unplaced` — Hoy's "No caben hoy" card, where "Añadir" puts
  them in one block right after the last one, ignoring every limit — never
  pushed past the end time automatically. Indicator blocks only hold whole reps; a
  fraction appears only as a session's last piece, when the target itself
  ends in one (`ObjectivePacing.repsNeededToday` asks for at least one
  whole rep a day). No indicator block lasts more than 5 hours
  (`_maxBlockMinutes`), and two blocks of the same indicator stay at least
  15 minutes apart (`_minBreakMinutes`) so they can't add up to a longer
  one; a long session is split into several blocks. Before rests are
  added, the day's indicator blocks are rebuilt thematically by
  **objective** (`indicator_sessions[].objective_id`): all of one
  objective's indicators, then the next objective (chess problems + chess
  games, then German — never chess, German, chess), physical (exercise)
  objectives grouped together and mental ones together, in the order each
  first appears (today's done blocks count, so a half-done subject goes
  first). They're re-placed from the first indicator block's start around
  fixed/done/event blocks, which never move, each subject starting right
  after the previous one (the energy peak/valley only decide the order and
  where the work starts, never idle gaps between subjects). The order always wins: reps that don't fit are listed under
  "No caben hoy" (computed from the final plan), never wedged between other
  subjects. `_gaps` pads every block
  by `transition_buffer` on both sides, including one ending right at the
  search start.
  `generateIndicators` parses each returned metric entry through
  `_parseMetric` (cycle #19 fix), a per-item try/catch pattern intended to
  mirror `_parseBlock` — a metrics entry that isn't a Map, or has a
  quoted-string `target`/`minutes_per_unit` (a common LLM quirk despite the
  schema asking for numbers), now raises a clean `AiParseException` instead
  of a raw `TypeError` leaking English text via `describeError`'s generic
  fallback.
  `_parseBlock` itself didn't actually have that same protection until cycle
  #30: `_parseResponse` used to do
  `.map((e) => _parseBlock(e.value as Map<String, dynamic>, ...))`, casting
  each `blocks` entry to a Map in the call-site argument expression —
  outside `_parseBlock`'s own try/catch, unlike `_parseMetric`'s cast, which
  sits inside its try block. A `blocks` entry that isn't a Map at all (a
  bare string, a number, `null`) threw a raw, uncaught `TypeError` instead
  of the intended `AiParseException`, falling through `describeError`'s
  generic English fallback instead of the "no se pudo interpretar" message
  every other malformed-AI-response path gets. `_parseBlock` now takes
  `dynamic` and performs the Map cast inside its own try block, the same
  shape `_parseMetric` already used, for both `generatePlan` and
  `adjustPlan` (both go through `_parseResponse`).
  `_stripMarkdownFences` strips only a single leading fence marker from the
  true start of the trimmed response and a single trailing fence marker
  from the true end (cycle #20 fix), instead of its previous three
  `multiLine: true` `replaceAll`s, which stripped *any* line in the whole
  response that happened to start/end with a fence marker — over-eager
  enough to mangle a genuinely multi-line (pretty-printed) response before
  `jsonDecode` ever saw it.
  `describeError` now special-cases `SocketException` (a dropped/unreachable
  network connection — the failure `withRetry` gives up on once every
  attempt is exhausted) with a clean Spanish message (cycle #21 fix),
  instead of falling all the way through to the generic fallback, which used
  to echo the raw (English) exception text straight into the UI. That
  generic fallback itself was the one branch cycle #21 missed: it still read
  `'Ocurrió un error inesperado: $error'`, interpolating whatever `Object`
  was thrown for any error type none of the `if (error is ...)` branches
  above it recognize. Cycle #23 closes it — the fallback is now a fixed
  `'Ocurrió un error inesperado. Inténtalo de nuevo.'` that never echoes
  `error` (the real value is `debugPrint`-logged instead, mirroring the
  non-AI screen catch blocks' cycle #20 pattern), the last leak of this kind
  in the method.
  `describeError` also now special-cases `AiApiException` with
  `statusCode == 0` (cycle #31 fix), ahead of the generic `AiApiException`
  branch. `AnthropicProvider.complete`/`OpenAiProvider.complete` throw that
  exact shape — `AiApiException(provider, 0, '...')` — for a malformed-but-
  200-OK response (an empty `content`/`choices` array, or a block missing
  `text`/`message.content`; see the cycle #8 tests in `ai_service_test.dart`),
  since there's no real HTTP status to report for that case. Before this fix,
  the generic branch rendered it as "...(código 0). Inténtalo de nuevo en
  unos minutos.", showing a status code that never came from any actual
  response and wording that implies a transient server issue worth waiting
  out — when the real problem is that the AI's response didn't have the
  expected shape at all. The new branch returns a distinct message about an
  unexpected response format instead, without changing the exception type
  thrown by either provider, so the cycle #8 tests asserting
  `isA<AiApiException>()` for these cases are unaffected.
  The plan system prompt no longer tells the model that each metric has an
  `action_type` (cycle #41 fix). `Metric` has no such field and
  `AiContextBuilder` never sends one, so the prompt now lists only the fields
  the context really carries (`action_description`,
  `allocated_minutes_today`, `urgency`) and asks the model to choose each
  block's action from the metric's `action_description`. The
  indicator-generation prompt still asks for `action_type`, but the
  objective form ignores it.
- `changelog.dart` — `Changelog.load()` reads the bundled
  `assets/changelog.json` (declared in `pubspec.yaml`) into
  `ChangelogEntry`s (version, date, text per language code), newest first;
  `textFor(languageCode)` falls back to English. `website/build.js` reads the
  same file, so release notes are written once, there, in all 24 languages.
- `feedback_service.dart` — `FeedbackService.send(type, message, email?,
  app?, device?, settings?)` posts a "Send feedback / Report a problem"
  report to the server's `POST /api/feedback` (base URL from
  `BillingService.getBaseUrl()`, i.e. `CALENDARIA_SERVER_URL`), with the
  session token when signed in. It trims the message and refuses an empty
  one; a refused or failed request throws `FeedbackException` (status `0`
  when the server couldn't be reached, `429` rate-limited).
- `feedback_info.dart` — `FeedbackInfo`, what a feedback report attaches.
  `attachments()` never throws and returns `app` (`version`, `build`) and
  `device` (`platform`, `osVersion`, `manufacturer`, `model`). They come
  from the `calendaria/device` method channel (`info` in `MainActivity.kt`
  and `AppDelegate.swift`), because `pubspec.yaml` is locked and
  `package_info_plus` / `device_info_plus` can't be added. Without the
  channel (web, desktop), the version is the newest changelog entry's, the
  build and model are null, and the OS version comes from `dart:io`.
  `settingsSummary(languageCode)` is sent only when the person opts in. It
  holds the hours (wake, bed, usable window, transition buffer, max context
  switches), energy peak/valley, default activation, the counts of week
  templates, goals and events, the AI mode and the language. It has no
  names, notes, emails, keys, AI model or other free text. `summaryOf`
  builds it from values already read.
- `calendar_engine/` — pure, Flutter-light scheduling logic: activation
  pacing, annual-event windowing, context-switch analysis, plan
  summarization, and the AI prompt-context builder. See its own
  [README](calendar_engine/README.md).

`AiService` depends on `calendar_engine/` (for prompt context and to
sanity-check the AI's output) but not the other way around — the engine
has no knowledge of HTTP, API keys, or the AI providers.
