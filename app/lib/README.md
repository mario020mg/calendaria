# lib/

App source root. `main.dart` installs the app's global crash boundary
(`installGlobalErrorHandling()`, cycle #24 — sets `ErrorWidget.builder` to a
friendly Spanish fallback card and `FlutterError.onError` to log instead of
only dumping to console, catching a genuinely unexpected synchronous
build-time exception that none of the per-screen `try`/`catch` blocks in
`screens/` are positioned to guard, since those only wrap async DB/AI
calls), initializes date formatting, and launches `AiCalendarApp`
(`MaterialApp`), whose `home` is `screens/home_screen.dart` — a bottom-nav
shell (`Hoy` / `Objetivos` / `Eventos` / `Semana` / `Ajustes`) holding one
instance of each top-level screen in an `IndexedStack`.

## Folders

- `db/` — SQLite connection, schema, and per-entity DAOs behind a
  `Repository` facade. [README](db/README.md)
- `models/` — domain types shared across the DB, engine, and UI layers.
  [README](models/README.md)
- `services/` — AI integration (`ai_service.dart`) and the rules-based
  `calendar_engine/` scheduling logic. [README](services/README.md)
- `screens/` — one file per app screen/route. [README](screens/README.md)
- `widgets/` — small reusable widgets shared across screens.
  [README](widgets/README.md)
- `theme/` — app-wide color palette and `ThemeData`.
  [README](theme/README.md)
- `utils/` — small pure helpers. `number_input.dart`'s `parseDecimal`
  (cycle #41) parses user-typed numbers and accepts the Spanish decimal
  comma (`1,5`). Since cycle #55 it rejects dot-grouped thousands (`1.000`,
  `10.000`), which Spanish users mean as thousands, so they show "Número
  inválido." instead of saving 1000× too small. Every numeric field's validator and save path must use it,
  so the two never disagree about what counts as a number. `formatDecimal`
  (cycle #43) is its display counterpart: whole numbers without decimals,
  otherwise at most one decimal with the Spanish comma (`6.5` → `6,5`).
  `unsaved_changes.dart` (cycle #45) holds the forms' shared "¿Descartar
  cambios?" dialog (`confirmDiscardChanges`), plus `hasUnsavedChanges`
  (element-wise snapshot comparison) and `snapshotDate` (day-only key).

See the [app README](../README.md) for the app-level concepts
(objectives, metrics, templates, annual events, activation levels) these
folders all operate on.
