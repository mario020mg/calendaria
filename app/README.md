# Calendaria Duastella (`ai_calendar`)

Calendaria Duastella is a Flutter daily-planning app that mixes rules-based scheduling
with an LLM to turn your week templates, annual events, and long-running
objectives into a concrete plan for today.

## Key concepts

- **Objective** — a goal with a deadline (e.g. "Read 40 books this year"),
  tracked via one or more **Metrics** (e.g. "pages/day") that have a
  target, current progress, and a deadline of their own.
- **Week template** — a recurring weekly schedule (`TemplateBlock`s per day
  of week) used as the baseline for what a "normal" day looks like.
- **Annual event** — a yearly-recurring date (birthday, renewal, etc.) that
  can force a minimum activation level as it approaches, and can carry
  post-event follow-up actions with their own deadlines.
- **Activation level** — how "on" the day should be (`recovery`, `soft`,
  `normal`, `intense`, `sprint`), each mapping to a target range of active
  minutes within the user's usable-day window.
- **Day plan** — the actual generated schedule for a date: a list of
  `DayBlock`s, plus AI reasoning and any warnings.

## Architecture

- `lib/db/` — SQLite connection/schema (`AppDatabase`) and one DAO per
  entity, wired together behind a `Repository` facade. See
  [`lib/db/README.md`](lib/db/README.md).
- `lib/models/` — plain data classes (and their `sqflite` (de)serialization)
  shared by the DB layer, the engine, and the UI. See
  [`lib/models/README.md`](lib/models/README.md).
- `lib/services/calendar_engine/` — pure, rules-based scheduling logic
  (pacing, annual-event windows, context-switch analysis, plan summaries)
  used both to sanity-check AI output and to build the prompt context. See
  [`lib/services/calendar_engine/README.md`](lib/services/calendar_engine/README.md).
- `lib/services/ai_service.dart` — talks to Anthropic/OpenAI to generate or
  adjust a `DayPlan` from the context the engine builds. See
  [`lib/services/README.md`](lib/services/README.md).
- `lib/screens/` and `lib/widgets/` — the Flutter UI. See
  [`lib/screens/README.md`](lib/screens/README.md) and
  [`lib/widgets/README.md`](lib/widgets/README.md).
- `lib/theme/` — the app's dark color palette and `ThemeData`. See
  [`lib/theme/README.md`](lib/theme/README.md).

For the full picture, start at [`lib/README.md`](lib/README.md).

## Running the app

From this `app/` folder:

```bash
flutter pub get   # also generates AppLocalizations from lib/l10n/*.arb
flutter run
```

The same code runs on Android, iOS, Windows, macOS, Linux and web
(`flutter run -d linux`, `-d chrome`, ...). The local database is SQLite
everywhere (see [`lib/db/README.md`](lib/db/README.md)); for web, run
`dart run sqflite_common_ffi_web:setup` once to put `sqlite3.wasm` and
`sqflite_sw.js` in `web/`. Plan reminders and device-calendar sync are
Android/iOS only, and Google Play Billing Android only
(`lib/utils/platform_support.dart`); elsewhere they are simply off.

The Premium screen talks to the server in [`../server`](../server/README.md).
Point the app at it with
`flutter run --dart-define=CALENDARIA_SERVER_URL=http://<host>:3000`
(the default is the production server, `https://duastella.com`; a local
server is `http://10.0.2.2:3000` from the Android emulator).

Daily plans are built by rules on the device, with no AI and no network.
The AI features (free-text restrictions, "Adjust plan", creating goals)
need DuaStella AI (Premium) or your own Anthropic or OpenAI key, added in
the in-app Settings screen. For everything the app does, see the
[Features](../README.md#features) list in the root README.
