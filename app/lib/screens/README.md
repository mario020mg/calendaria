# lib/screens/

One file per app screen. `home_screen.dart` is the shell — a
`NavigationBar` over an `IndexedStack` of the five top-level tabs — the
rest are either a top-level tab or pushed on top of one via `Navigator`.

Top-level tabs (held alive in `HomeScreen`'s `IndexedStack`):

- `today_screen.dart` ("Hoy") — the main screen: shows/generates today's
  `DayPlan` via `AiService` + `Repository`, lets you adjust it, and
  surfaces annual-event and objective-pacing context for the day. Takes
  optional `dayPlanDao`/`userConfigDao`/`weekTemplateDao`/`annualEventDao`/
  `objectiveDao`/`aiService` constructor params (cycle #12), each defaulting
  to `Repository.instance.x`/a plain `AiService()` — the same
  constructor-injectable-DAO pattern as the other four top-level screens
  below. Its per-block timeline rendering lives in
  `../widgets/timeline_block.dart` (`TimelineBlock`/`NowIndicator`).
  Calendar meetings: `_load` also runs `_loadBusy(date)` (sync settings +
  `CalendarSyncService.busyBlocksFor`, nothing while read sync is off) into
  `_busy`; `_timelineItems()` merges them with the plan's blocks as
  `_TimelineItem`s sorted by start, cutting free blocks around meetings (for
  display only -- the plan and its block indices are unchanged), and each
  meeting renders as a read-only `ExternalEventBlock`.
  `_doneBlocks` (the `Set<int>` of block indices driving the progress
  header and each `TimelineBlock`'s checkmark) is now persisted (cycle
  #25) instead of pure ephemeral UI state: `_load()` seeds it from each
  loaded block's own `DayBlock.isDone`; `TimelineBlock.onToggleDone`
  writes through `DayPlanDao.setBlockDone` (fire-and-forget, matching this
  file's other DB-catch-block error-snackbar convention below — a block
  with no `id` yet has nothing to persist to and is silently skipped);
  `_generate()` still resets it to `{}` (an explicit full regeneration is
  a reasonable "start over"); but `_adjust()` — previously the actual bug,
  since it's meant to be a minor in-place tweak, not a fresh plan — now
  carries a done block's status onto whichever block in the newly
  returned plan exactly matches it (`start`/`end`/`action`/`description`),
  the same exact-match technique
  `AiService._restoreFixedBlocks` already uses for fixed commitments (see
  `lib/services/README.md`), re-persisting each carried-over match via
  `setBlockDone` once `savePlan` has assigned it a real id. See
  `lib/db/README.md`'s note on `DayPlanDao.savePlan`/`setBlockDone`.
  `_adjust()` now starts with `if (_generating || _plan == null ||
  _adjustCtrl.text.trim().isEmpty) return;` (cycle #35 fix; `_generate()`
  gains the symmetric `if (_generating) return;` too, for defense-in-depth)
  — the FAB/AppBar "Ajustar plan"/"Generar plan" affordances are already
  disabled via `onPressed: _generating ? null : ...`, but
  `../widgets/timeline_block.dart`'s long-press quick-adjust menu ("Mover a
  más tarde"/"Saltar este bloque", wired through `onQuickAdjust` in
  `_buildTimeline`) called `_adjust()` directly with no such gate, so
  long-pressing a different block while a request was already in flight
  fired a second, overlapping `adjustPlan` call whose response could
  silently clobber the first one's.
  The adjust sheet's "Aplicar ajuste" button is now wrapped in a
  `ValueListenableBuilder` on `_adjustCtrl` and disabled while the request
  is blank or whitespace-only (cycle #39 fix, same shape as
  `event_form_screen.dart`'s cycle #20 "Añadir" fix) — it used to close the
  sheet and let `_adjust()` silently return on its own `trim()` guard, a
  button that looked actionable but did nothing. Only the button is
  wrapped, so the `autofocus` `TextField` doesn't rebuild per keystroke.
  One entry point per action (cycle #43, objective 5): the app-bar ✨
  `IconButton` is gone and the activation badge is display-only. Both used
  to open the generate sheet, which let a user replace today's plan (and
  its done state) without the "¿Empezar de cero?" confirmation. Now the
  empty-state "Generar mi plan de hoy" button is the only way to generate a
  first plan. It is disabled and shows a spinner plus "Generando…" while
  `_generating`. FAB → "Empezar de cero" → confirm is the only way to
  regenerate. The FAB says "Generando…" for a regenerate and "Ajustando…"
  for an adjust, told apart by the `_adjusting` flag.
  The generate sheet shows only "Nivel de activación" and "✨ Generar plan"
  by default. "Semana tipo" (still auto-selected) and "Restricciones de hoy"
  sit behind a one-way "Más opciones" button (a local `showMore` in the
  sheet's `StatefulBuilder`). The sheet starts expanded when `_promptCtrl`
  already has text (it is only cleared after a successful generation), so a
  pending restriction is never sent unseen.
  Viewed day (cycle #59): `_selectedDate` (date only, starts at today) is
  separate from the `_now` clock. The AppBar title shows it, and tapping it
  opens `showDatePicker` (`firstDate` = today). The actions add "Día
  siguiente", plus "Día anterior" and "Hoy" when a future day is shown.
  `_selectDate` clamps to today, clears the shown plan and calls `_load()`,
  which reads `getPlanForDate(_selectedDate)` and drops a result if the date
  changed meanwhile.
  Generating for the viewed day (cycle #60): the generate sheet picks its
  template from `_selectedDate.weekday`, and `_generate()` passes
  `date: _selectedDate` to `AiContextBuilder.buildContext`. `AiService` saves
  the plan with the context's `target_date`, so the plan is stored for that
  day. If the user changes day before the plan comes back, it is still saved
  but not shown. `_dayPhrase` ("de hoy" / "del 5 de octubre") drives the
  sheet title, the restrictions label and the empty-state text. `_adjust()`
  already uses `_plan!.targetDate`.
  Today-only behaviour (cycle #61): when `_isViewingToday` is false, the
  `NowIndicator` and the empty-state clock are hidden, `_scrollToNow()`
  returns early, `_doneBlocksToday()` is empty, "restantes" counts every
  block, and tapping a block's done toggle only shows "Solo puedes marcar
  bloques de hoy." — so no `setBlockDone`/`addIndicatorProgress` call.
  `_persistIndicatorProgress` also skips non-today plans as a backstop.
  "Próximos meses" (cycle #62): an AppBar `Icons.calendar_month` button
  pushes `upcoming_months_screen.dart` with the same `_dayPlanDao`/
  `_annualEventDao`; a day popped back goes through `_selectDate`.
  Move to later, with rules (coach mode): a block's long-press "Mover a más
  tarde" (`TimelineBlock.onMoveLater`) calls `_moveLater(index)`, the single
  entry point for it. It replans the rest of the day with
  `AiService.moveLater` (no AI call, no API key; see
  `lib/services/README.md`): the block jumps one unfinished block later,
  and done, fixed, event and free blocks stay put. It saves the plan (which
  reschedules its notifications) and re-persists the done blocks. "Saltar
  este bloque" still goes through `onQuickAdjust` and the AI.
  Coach notifications: `TodayScreen` listens to
  `PlanNotifications.instance.coachRequest` (and checks it once after the
  first frame, for a notification that launched the app). `_onCoachRequest`
  marks the request `handled`, shows its day, waits for any running plan
  change, reloads, finds the block by id and, for "Move to later" or a tap
  on "still on it?", calls `_moveLater`. A `WidgetsBindingObserver` reloads
  the plan when the app resumes, so a "Done" pressed on the notification in
  the background shows up (and a later save can't undo it).
  Morning catch-up: `_catchUp()` reads
  `DayPlanDao.getUnconfirmedPastBlocks()`, keeps the goal blocks
  (`catchUpBlocks`: an indicator and planned reps; free time and other
  blocks move no goal) and shows `../widgets/catch_up_sheet.dart`'s
  `showCatchUpSheet`: each block (date, title, planned reps) with "Done",
  "Part" (a whole-number reps dialog, 0 to the planned reps) and "Skipped",
  each saved at once with `confirmPastBlock`. Until the sheet closes, pressing
  another answer changes it (`changePastBlock`), and "All done" / "All
  skipped" answer every listed block, replacing earlier answers. "Plan today"
  turns on once every block is answered. It opens by itself once per day when `_load`
  finds no plan for today (`_offerCatchUp`), and `_showGenerateSheet`
  runs it first for today: closing it with blocks left returns without
  opening the generate sheet. Nothing to answer (or a read error) lets
  generating go on. Yesterday's recap (`_showYesterdayRecap`) waits for
  it: it isn't shown (nor marked seen) while a catch-up is open or a past
  goal block is unanswered; `_offerCatchUp` shows it once the catch-up
  finishes, and `YesterdayRecap.build` counts done reps, "Part" reps
  (`doneReps`) and nothing for skipped blocks. An indicator's % is of its
  own target; the goal's overall change (the `Objective.progressPct`
  average) follows its last indicator that moved.
- `upcoming_months_screen.dart` (cycle #62) — `UpcomingMonthsScreen`: the
  current month and the next two (`monthCount`) as Monday-first grids. A
  dot marks days with an annual event (`AnnualEventDao.getEvents()` +
  `dateForYear`), a check marks days with a saved plan
  (`DayPlanDao.getPlanDatesBetween`), and each month lists its events.
  Tapping a day from today onwards pops it as a date-only `DateTime`; past
  days are disabled. Takes optional `dayPlanDao`/`annualEventDao`.
- `objective_screen.dart` ("Objetivos") — lists `Objective`s
  (`ObjectivesScreen`). Tap opens the detail screen, "+" ("Nuevo objetivo")
  creates one. Since cycle #46 there's no long-press sheet: edit and delete
  live only in the detail screen's AppBar (objective 5, one entry point per
  action), and the list reloads when that screen closes. The empty state
  also shows starters (`StarterChips`): the demo's goal first ("✨ name",
  `ObjectiveDemo.toObjective`), then "Aprender un idioma", "Correr 10 km",
  "Aprobar un examen" and "Leer 6 libros" (`starterObjective`). A tap opens
  `ObjectiveFormScreen(starter: …)` filled in; saving it is what turns the
  guide's "Siguiente" on.
- `events_screen.dart` ("Eventos") — lists the events still to come
  (`upcomingEvents`), soonest first, under a header per month (with the year
  for another year). A one-off event whose date has passed isn't shown; an
  annual one that already happened this year shows on its date next year. Takes an optional `annualEventDao` constructor param (cycle #10),
  defaulting to `Repository.instance.annualEvent`.
  Event search (cycle #108): optional `objectiveDao`/`suggestionService`/
  `billingService` params default to `Repository.instance.objective` and the
  two singletons. For Premium users only, the AppBar has a "search now"
  button (`Icons.travel_explore`, with a badge counting the cached
  suggestions, and a spinner while `_searching`). It runs
  `EventSuggestionService.search` with every objective and the app's language
  and reports the result in a snackbar: found count, "add an objective
  first", search limit reached (`429`), or a generic error. On load the
  screen reads the cached results into `_suggested`. If the user is Premium
  and `isSearchDue()` (no search, or the last one 7+ days old), it searches
  on its own. It also checks again when `BillingService.premium` changes.
  This screen is in `HomeScreen`'s `IndexedStack`, so the check runs at app
  start. An automatic search only shows a snackbar when it found something.
  The body lists only the user's own events: search results appear only in
  `event_finder_screen.dart`, opened from that button. Without Premium the
  button explains Premium (`_showPremiumRequired`, `_openPremium`).
  The finder's links open with `BillingService.openExternalUrl` (the same
  native `calendaria/browser` channel as Stripe Checkout, so no
  `url_launcher`). Its "Añadir" saves the suggestion through
  `_dao.insertEvent` as a one-off `AnnualEvent` (`year` set). Its
  `durationMinutes` is `_suggestedDurationMinutes` (120), so the day plan
  reserves time for it, and its notes hold the place and link. The list then
  reloads. A suggestion that matches a saved event (same name and date) shows
  a check instead of the button, and `_adding` blocks a double tap.
- `templates_screen.dart` ("Semana") — lists `WeekTemplate`s. Takes an
  optional `weekTemplateDao` constructor param (cycle #11), defaulting to
  `Repository.instance.weekTemplate`. Its "+" has the "Nueva semana tipo"
  tooltip (cycle #46), like the other two list screens. Since cycle #52
  there is no swipe-to-delete: tapping a card opens the form, whose AppBar
  "Eliminar semana tipo" is the only way to delete. The empty state shows
  starters (`StarterChips`: Estudiante, Oficina 9–17, Trabajo a turnos,
  Autónomo; `starterWeek`), each opening `TemplateFormScreen(starter: …)`
  with its Monday–Friday blocks, unsaved.
- `settings_screen.dart` ("Ajustes") — `UserConfig` editing: usable-day
  hours, context-switch/transition-buffer tuning, energy peak/valley
  windows, and default activation level. Takes optional `userConfigDao`/
  `aiService` constructor params (cycle #11), defaulting to
  `Repository.instance.userConfig`/a plain `AiService()` (and `billing`/
  `auth`). Above the Premium row, a "Cuenta" card: signed out it explains
  that the account is optional but needed for Premium and opens
  `SignInScreen`; signed in it shows the email with "Cerrar sesión" and
  "Eliminar cuenta" (confirmed in a dialog). The last card, "Ver la
  introducción", reopens `OnboardingScreen`.
  `_save()` calls a top-level validator, `validateUsableWindow(start, end)`
  (cycle #26 fix, same "top-level function returning `String?`" pattern as
  `objective_form_screen.dart`'s `validateHasMetrics`/
  `validateMetricDeadline`/`validateNoDuplicateMetricNames`), against
  `_cfg!.usableStart`/`_cfg!.usableEnd` before touching the dao at all —
  nothing previously stopped the two independent "Inicio del día"/"Fin del
  día" `showTimePicker` calls from producing an overnight-style window (end
  earlier than start) or an accidental equal-time save, which
  `TimeUtils.usableMinutes` (see `lib/services/calendar_engine/README.md`)
  silently turned into a negative or zero usable-minutes value with no
  feedback — corrupting the AI context, the activation-level minute bounds,
  and this screen's own `ActivationChips` hour-range display. A failed check
  shows a Spanish snackbar and returns before `setState(() => _saving =
  true)`, leaving the stored config and `_saving` untouched, exactly like
  `objective_form_screen.dart`'s `_save()` already bails out on a failed
  validator before touching its dao. Scoped to the usable-day window
  only — the energy peak/valley time pairs are purely descriptive strings
  in the AI context with no minute-math consumer.
  The "Horas usables" card (the guide's first step) asks for the wake-up
  time and bedtime (`UserConfig.wakeTime`/`bedTime`, DB v8 columns
  `wake_time`/`bed_time`; older rows fall back to the usable window) and
  then the plannable window ("Planificar desde/hasta"). The validator,
  `validateUsableWindow(start, end, wake, bed)`, also rejects a window that
  starts before waking or ends after bedtime; a bedtime at or before the
  wake-up time means after midnight. Under the four times, `StarterChips`
  (`Persona`: Estudiante, Oficina 9–17, Trabajo a turnos, Autónomo) fill
  them in one tap (`_applyHoursStarter`, `starterHoursApplied` snackbar);
  "Guardar" still saves them.
  Since cycle #27, this screen no longer owns AI-provider/API-key/model
  setup directly — that was a second, unrelated concern bundled onto the
  same screen (usable-hours/energy/pacing config vs. AI integration setup),
  conflicting with this project's "not many options per screen" standing
  goal. A "🤖 Proveedor de IA" row (`_openAiSettings`) now pushes
  `ai_settings_screen.dart`'s `AiSettingsScreen`, passing this screen's own
  `_dao`/`_aiService` through unchanged — the same "thread the injected
  dao/service down to the pushed screen" pattern `objective_screen.dart`
  already uses for `ObjectiveDetailScreen`/`ObjectiveFormScreen` below.
  `_save()` here now only ever writes through `saveConfig` and only ever
  shows the plain "✅ Configuración guardada" success message; the
  blank-API-key warning distinction moved to `AiSettingsScreen` along with
  the field it's about.
  `home_screen.dart` now passes its shared `_aiService` into this screen's
  `aiService` param (cycle #28 fix) instead of constructing it with no
  arguments — this screen (and the `AiSettingsScreen` it pushes) previously
  fell back to its own separate `AiService()`/`http.Client()` while
  `TodayScreen`/`ObjectivesScreen` already received the shared instance,
  the same "thread the injected dao/service down" consistency `home_screen.dart`
  already applied to those two. Not a live bug today (`AiService` carries no
  cross-instance state besides the `shared_preferences`-backed key store),
  but keeps every top-level screen on the one shared instance.
  `build()`'s loading state (`_cfg == null`) now returns a `Scaffold`
  wrapping the `CircularProgressIndicator` instead of a bare `Center`
  (cycle #29 fix) — `_load()`'s catch block calls
  `ScaffoldMessenger.of(context).showSnackBar(...)` on a config-load
  failure, which asserts a descendant `Scaffold` exists; without one, that
  assertion itself threw, so a load failure left the user stuck on the
  spinner forever with no error message and no way to retry, instead of
  the intended "Error al cargar la configuración" feedback. Found by
  actually running `flutter test`, not just reading this file — see the
  matching `ai_settings_screen.dart` fix below, which shares the same bug.
  That cycle #29 fix gave the SnackBar somewhere to attach, but `_cfg` itself
  was never given a value on a load failure, so `build()`'s `_cfg == null`
  branch kept returning the bare `CircularProgressIndicator` forever — the
  SnackBar showed once, but the screen itself stayed a dead end with no way
  to proceed short of navigating away and back, unlike every other screen in
  this app (e.g. `objective_screen.dart`/`events_screen.dart` default their
  loaded list to `[]` so the screen stays usable after a failed load). A new
  `_loadError` flag (cycle #33 fix) now drives an explicit error state
  instead — a static message plus a "Reintentar" button that re-runs
  `_load()` — once `_load()`'s catch block sets it. This is also why the
  locked `'shows an error snackbar when loading the config fails'`
  regression test used to hang on `pumpAndSettle timed out`: an
  indeterminate `CircularProgressIndicator`'s animation never lets the
  widget tree settle, so a spinner that never resolves into something static
  blocks that call forever. See the matching `ai_settings_screen.dart` fix
  below, which shares the same bug and the same fix shape.
  `_load()`'s catch block no longer *also* shows a SnackBar alongside the
  cycle #33 static error `Scaffold` (cycle #34 fix) — both used to be
  simultaneously on-screen after `pumpAndSettle` (the SnackBar's entrance
  animation settles well before its ~4s auto-dismiss timer fires), so
  `find.textContaining('Error al cargar la configuración')` matched 2
  widgets instead of 1, breaking the locked `'shows an error snackbar when
  loading the config fails'` regression test the moment cycle #33 landed.
  The static error screen (no auto-dismiss, offers "Reintentar") is
  strictly better feedback on its own, so the redundant SnackBar was
  dropped rather than reworded. See the matching `ai_settings_screen.dart`
  fix below, which shares the same bug and the same fix shape.
  The "🔁 Cambios de registro" sliders and the four "⚡ Energía" times now
  sit inside a single "Opciones avanzadas" `ExpansionTile` that starts
  collapsed (cycle #40, objective 5). Only "⏰ Horas usables", "🌅
  Activación por defecto" and the "🤖 Proveedor de IA" row are visible by
  default, so the screen shows five controls instead of nine. The collapsed
  tile doesn't build its children, but every value lives in `_cfg`, so
  collapsing it never loses an edit and `_save()` is unchanged.
  "📍 Ubicación para eventos" card (cycle #109): a "Ciudad" `TextField`
  (disabled while online-only is on) and a "Solo eventos online" switch.
  `_load()` reads them from `shared_preferences` under
  `EventSuggestionService.cityKey`/`onlineOnlyKey` (a prefs failure leaves
  them empty/off and the rest of the screen still loads); `_save()` writes
  them after `saveConfig`, and both are in `_snapshot()`, so editing them
  enables "Guardar". `EventSuggestionService.search` reads the same keys and
  sends `city`/`onlineOnly` with every request (no city means online only).
  Notification switches: "🔔 Recordatorios" (`PlanNotifications.setEnabled`)
  and, under it, "🧭 Coach amable" (`settingsCoachMode` /
  `settingsCoachModeHint`), a `SwitchListTile` on
  `PlanNotifications.instance.coachMode` that calls `setCoachMode` right
  away (it doesn't wait for "Guardar" and isn't in `_snapshot()`). On, each
  block also gets a heads-up 5 minutes before it and a "still on it?"
  check-in with "Done" / "Move to later" at its end; off cancels them all.
  See `lib/services/README.md`.
- `ai_settings_screen.dart` — now starts with the same three `AiMode`
  choices as the introduction (`AiModeTile`). The provider/key/model card
  only shows for "Mi propia key". "Guardar" saves the mode, and for "Mi
  propia key" it checks a new key with `AiService.checkApiKey` first: a
  rejected key saves nothing. Choosing DuaStella or "Luego" keeps any
  saved key. (New in cycle #27:) AI provider/API-key/model
  setup, split out of `settings_screen.dart` (see above). Takes optional
  `userConfigDao`/`aiService` constructor params, same pattern and same
  defaults as every other screen. `_save()` shows a distinct warning message
  ("Configuración guardada. Falta la clave de API para usar la IA.")
  instead of the plain "✅ Configuración guardada" success snackbar when the
  API key field is blank (cycle #22 fix, relocated verbatim from
  `settings_screen.dart`) — saving still proceeds (an empty key isn't a hard
  block, since the rest of the app works without one), but previously gave
  no indication that AI generation would subsequently fail with a
  `MissingApiKeyException` the next time a plan is generated. This is easy
  to hit right after `_onProviderChanged` switches to a provider with no
  stored key (which clears the field) followed by an immediate "Guardar".
  `_onProviderChanged` reloads the newly-selected provider's own stored key
  (cycle #21/#22 fix, also relocated verbatim) instead of just leaving the
  field blank regardless of whether one exists.
  `build()`'s loading state (`_cfg == null`) now returns a `Scaffold`
  wrapping the `CircularProgressIndicator` instead of a bare `Center`
  (cycle #29 fix) — the same "no Scaffold for `_load()`'s error SnackBar to
  attach to" bug `settings_screen.dart` had above, inherited by this
  screen's cycle #27 split. Also inherited (and now also fixed, cycle #33)
  the follow-on bug: `_cfg` never got a value on a load failure, so `build()`
  spun forever with no way out — see `settings_screen.dart`'s note above for
  the full explanation. The same `_loadError` flag/"Reintentar" button shape
  is applied here.
  `_load()`'s catch block also no longer shows a redundant SnackBar
  alongside the static error `Scaffold` (cycle #34 fix) — the same
  duplicate-message bug and fix as `settings_screen.dart`'s matching note
  above.
  `_save()` now rejects a blank-or-whitespace-only "Modelo" field with a
  "El modelo no puede estar vacío." snackbar and bails out before touching
  `userConfigDao`/`aiService` at all (cycle #32 fix) — unlike the API-key
  field just above, which is deliberately allowed to save blank (the app
  works without AI configured), a blank model has no legitimate saved state
  once a provider is selected: it used to save silently as `aiModel: ''`,
  which then broke every subsequent `generatePlan`/`adjustPlan`/
  `generateIndicators` call with a generic "código 400" error and no
  indication of the real cause. Same "validate first, save nothing on
  failure" shape as `settings_screen.dart`'s `validateUsableWindow`.
  `_onProviderChanged` (see above) clears `_keyCtrl` synchronously but
  `await`s `aiService.getApiKey(provider)` before repopulating it; a new
  `_reloadingKey` flag now also disables "Guardar" for that window (cycle
  #35 fix), not just while `_saving` — tapping it during the reload used to
  persist `saveApiKey(provider, '')`, silently erasing a key already stored
  for the newly-selected provider, reopening the exact scenario the cycle
  #21/#22 fix targeted through a narrower timing gap that fix didn't cover.
  `_onProviderChanged`'s reset value when switching to Anthropic is now
  `'claude-sonnet-5'` (cycle #37 fix) — it used to be `'claude-opus-4-5'`, a
  retired model id, so every switch to Anthropic silently reset "Modelo" to
  a value the current API rejects, breaking the next `generatePlan`/
  `adjustPlan`/`generateIndicators` call with a generic error. See
  `lib/models/README.md`'s matching note on `UserConfig.aiModel`'s default,
  which carried the identical stale literal.

Pushed on top of a tab:

- `premium_screen.dart` (cycle #58, objective 5) — the monetization page,
  reached only from `settings_screen.dart`'s "⭐ Calendaria Duastella Premium" row.
  It shows three benefits, the two plans in `premiumPlans` (Mensual 4,99
  €/mes, Anual 39,99 €/año with the yearly plan preselected and marked
  "Ahorra 33 %") as single-select cards, and one "Continuar"
  button. On Android (`PlayBilling.supported`) "Continuar" opens Google
  Play's payment sheet (`PlayBilling.buy`); its outcome arrives on
  `PlayBilling.results` as a message (activated, pending payment —
  `premiumPending`, bought from another account — `premiumOtherAccount`,
  failed; nothing when closed), and "Google Play no está disponible"
  (`premiumStoreUnavailable`) when there is no Play Store. "Ya he pagado"
  restores the Google Play purchases before re-reading the status. A Google
  Play subscription's "Premium activo" card has "Gestionar"
  (`premiumManage`), which opens Google Play's subscriptions page.
  Elsewhere, or when a test passes `onPurchase`, it calls `onPurchase`
  (default `BillingService.startCheckout`): the server creates a Stripe
  Checkout and the app opens it in the browser. After that, returning to
  the app or tapping "Ya he pagado: comprobar suscripción" re-fetches the
  status; when `BillingService.premium` is true the plans are replaced by a
  "Premium activo" card (Settings' row also shows "Activo"). If no browser
  opens, the checkout link is copied to the clipboard. A throwing
  `onPurchase` shows "No se pudo completar el pago. Inténtalo de nuevo."
  instead of crashing, and the button shows "Procesando…" and is disabled
  while a purchase is in flight. Premium needs an account: signed out, a
  line under the plans says so and "Continuar" first opens
  `SignInScreen`; once signed in it goes on to checkout (unless signing in
  already brought Premium from another device). With `picker: true` (the
  introduction) it lists `pickerPlans` (Gratis, Mensual, Anual) instead,
  pops `false` on "Continuar" with Gratis, and pops `true` once Premium is
  active.

- `sign_in_screen.dart` — "Iniciar sesión o crear cuenta" (`AuthService`):
  "Continuar con email" with email and password → "Iniciar sesión", or
  "Crear cuenta" the first time (at least 8 characters). "Continuar con
  Google" shows only when `AuthService.googleServerClientId` is set (it
  defaults to the production Web client). "Prefiero
  recibir un código por email" switches to the code: "Enviar código", then
  the 6-digit code → "Iniciar sesión" (plus "Enviar un código nuevo" and
  "Usar otro email"). Each `AuthError`
  has its own message. Pops `true` once signed in. Opened from Settings'
  "Cuenta" card, the introduction's first page and `PremiumScreen`.

- `feedback_screen.dart` — "Send feedback / Report a problem"
  (`settingsFeedback`, also the title), opened by the last row of Settings'
  "App" card. A `SegmentedButton` picks `FeedbackType.feedback` or
  `.problem`; the message is required (the validator refuses empty or
  whitespace-only text with `feedbackMessageRequired`, capped at
  `FeedbackService.maxMessage`); the reply email is optional. Send shows a
  spinner in the button and disables the fields, then `feedbackSent` (and
  the message is cleared) or `feedbackSendError` under the button. Sends
  through `FeedbackService.instance.send`; `send` is injectable for tests.
  Every report carries `FeedbackInfo.attachments()` (the `app` and
  `device` blocks). The `feedbackAttachSettings` checkbox, off by default,
  adds `FeedbackInfo.settingsSummary(languageCode)` as `settings`. Under
  `feedbackAttachedPreview` the form shows the exact JSON that goes along
  (the same maps passed to `send`); Send stays disabled while a ticked
  summary is still loading. `attachments` and `settingsSummary` are
  injectable too.

- `changelog_screen.dart` — "What's new" (`settingsWhatsNew`, also the
  title), opened from Settings' "App" card. Lists
  `Changelog.load()`'s entries (`assets/changelog.json`, the file the
  website also reads) newest first: version, date (`DateFormat.yMMMd` in
  `context.dateLocale`) and `textFor` the app's language code (English
  fallback). A load failure shows `changelogLoadError` with "Reintentar".
  `load` is injectable for tests. Under the list, "View on the website"
  (`changelogViewOnWebsite`) opens `webChangelogUrl(languageCode)` —
  `https://duastella.com/<lang>/changelog`, no prefix for English — through
  `BillingService.openExternalUrl` (the `calendaria/browser` channel, so no
  `url_launcher`); if nothing opens it, a snackbar shows
  `eventsSuggestedOpenError`.

- `onboarding_screen.dart` — the introduction. It starts with the welcome
  page (`onboardingWelcomeText`: the app plans your day from your
  objectives, dates, routine and energy, and uses AI), then the account
  (`onboardingSignInTitle`): signing in is required, with no "Ahora no",
  because the free demo needs it; the page and swiping past it stay blocked
  while signed out. Then the free demo (`objective_demo_page.dart`), which
  "Saltar" (`demoSkip`) can skip; otherwise "Siguiente" waits for its
  answer. Then `intro_pages.dart`'s two setup pages: wake-up time and
  bedtime (`IntroHoursPage`) and the fixed week (`IntroWeekPage`, blocked
  until a week is saved). Then the AI choice (`AiChoice`: "IA de
  DuaStella", marked "Recomendada" (account + Premium; tapping it without
  Premium opens the plans at once), "Mi propia key" (Anthropic/OpenAI
  selector and key field; "Comprobar y guardar" checks the key with
  `AiService.checkApiKey` before saving it on the device) or "Luego" (rules
  only). The choice is saved as `ai_mode`, and "Siguiente" stays off, and
  swiping past is blocked, until it is saved. A saved choice shows as
  chosen when the introduction is seen again. With DuaStella AI and no
  Premium, the AI page's button is "Elige tu plan", which opens
  `PremiumScreen(picker: true)` (Gratis, Mensual, Anual); Gratis shows
  `onboardingFreeNeedsPremium` and clears `ai_mode`, and the AI page can't
  be passed (button or swipe) until the account has Premium. After it comes "Permitir
  notificaciones" (`PlanNotifications.requestPermission`; the app warns
  when each plan block starts, and a refusal shows `howtoNotifLater`, "you
  can turn them on later in Settings"). There are no per-tab pages: the
  guided setup covers each tab. "Empezar a configurar" starts the
  step-by-step `SetupGuide`; there is no "Saltar", so the first run can't
  bypass the guide. `main.dart`'s `_StartGate` shows it on first launch
  (`onboarding_done` in `shared_preferences`), before `HomeScreen`;
  Settings' "Ver la introducción" opens it again. Seen again, it only reads
  what's saved and never deletes anything: the AI page shows the saved
  mode (or "Mi propia key" for an older install with a key but no mode,
  as `AiService.getAiMode` does), so "Siguiente" is on at once; the account
  page reads the live sign-in and Premium state; the demo shows its saved
  answer; notifications already
  allowed (`PlanNotifications.isAllowed`, no system prompt) show as
  allowed with "Empezar a configurar"; and "Gratis" puts back the mode
  saved before the introduction instead of clearing it. The guide then
  restarts at step 1 over the existing data.

- `intro_pages.dart` — the introduction's setup pages, after the demo.
  `IntroHoursPage`: wake-up time and bedtime, saved on every change, with
  the hours awake they leave each day; the plannable window becomes
  wake-up + 30 min to bedtime − 30 min (23:30 for a bedtime after
  midnight), which Settings can fine-tune. `IntroWeekPage`: the four
  ready-made weeks (`starterWeek`: student, office, shifts, freelancer),
  saved on tap (tapping another replaces it), so it needs no AI yet;
  "Ajustar bloques" opens `TemplateFormScreen`. Then the free time it leaves
  each week (`FreeTimeBars`) and whether the demo's objective fits in it
  (`ObjectiveDemo.minutesPerWeek`: fits within 70 % of the free time, tight
  up to 100 %, else it doesn't fit). Seen again with a week already saved,
  it shows that week instead of the ready-made ones.

- `objective_demo_page.dart` — `ObjectiveDemoPage`, the introduction's
  free demo, before anything is explained: "¿Qué objetivo tienes?", one
  text field and "Enséñamelo". `ObjectiveDemoService.run` makes the one
  free DuaStella AI call (`POST /api/ai/demo`) in the app's language, and
  `GoalLoading` plays while it works. The answer shows only the goal (name,
  deadline), "Métricas accionables" (what one rep is, how many, minutes
  each) and "Pasos" (with dates). The server builds the metrics from the
  attributes of someone who already reached the goal (`METRIC_METHOD` in
  `server/src/ai.js`, a one-phase version of `AiService._pathMethod` and
  `_indicatorMethod`). It ends with `demoSavedForLater`: the goal
  waits as the first starter on Objetivos. `onReady(true)` once there is
  an answer, or when the server says the free call was used (`409`,
  `demoUsed`). Errors: network, signed out, or `demoError`, and the user
  can try again (a failed call isn't counted).

- `home_screen.dart` — the bottom bar, plus the setup guide's banner above
  it while `SetupGuide.step` is set: step 1 opens Ajustes on "Horas
  usables", step 2 Semana, step 3 Objetivos, step 4 Eventos, step 5 Hoy
  ("Crea tu día"). Step 5 shows today with no plan (`TodayScreen._onGuideStep`
  only switches to today and reloads; nothing is generated) and asks the
  user to tap "Generar plan de hoy"; "Hecho" turns on once today has a plan
  and ends the guide. An existing plan for today, after a replay, counts
  at once. The guide's "Siguiente"/"Hecho" button has its own minimum
  size: the theme's full-width one can't be laid out in the banner's Row.
  "Siguiente" stays disabled until the step has
  something saved (polled every 2 s): the hours saved once from Ajustes
  (`SetupGuide.usableHoursSaved`, or any time after the guide was finished
  once; until then Ajustes' "Guardar" is enabled
  even without changes), a week template, an objective with a metric
  (every objective has a deadline), an event. "Atrás" goes back a step.
  While `SetupGuide.firstRun` (the guide was never finished) there is no ✕
  and only Eventos has "Saltar"; a replay gets ✕ and "Saltar" on every
  step.
  It also listens to `PlanNotifications.instance.coachRequest`: an
  unhandled move-later request from a coach notification switches to Hoy,
  which does the move.

- `objective_form_screen.dart` / `objective_detail_screen.dart` — create,
  edit, log progress on, and delete a single `Objective` and its metrics.
  `objective_detail_screen.dart` takes an optional `objectiveDao` constructor
  param (cycle #14), defaulting to `Repository.instance.objective` — the
  same constructor-injectable-DAO pattern as the top-level screens above.
  `objective_detail_screen.dart`'s `_saveIndicator` now shows a "Número
  inválido." snackbar and returns before touching the dao when its value
  field fails to parse (cycle #21 fix) — it used to just silently `return`,
  so tapping "Guardar" on a malformed indicator value looked like nothing
  happened, unlike every other save/delete path on this screen, which all
  show feedback on failure.
  Both this per-metric inline editor's field and the "Registrar progreso"
  `_valueCtrl` field lost their digit-only `FilteringTextInputFormatter`s
  (cycle #35 fix; `keyboardType` alone stays as the soft-keyboard hint) —
  same bug class as `objective_form_screen.dart`'s cycle #34 "Objetivo" fix
  below: the formatter silently stripped any non-numeric keystroke down to
  an empty string before it ever reached each field's own dedicated
  invalid-number check (the `_saveIndicator` "Número inválido." snackbar
  just above, and the "Registrar progreso" Form's "Número inválido"
  validator), so those messages could never actually fire — a malformed
  value just read as empty instead.
  `objective_form_screen.dart` takes optional `objectiveDao`/`userConfigDao`
  constructor params (cycle #15), defaulting to `Repository.instance.objective`/
  `Repository.instance.userConfig` — the AI indicator-generation flow reads
  the latter. `objective_screen.dart` passes its own injected dao through as
  `objectiveDao` when pushing either screen, so a fake dao given to
  `ObjectivesScreen` in tests is also the one used once a user drills into
  an objective's detail screen or opens the create/edit form.
  `objective_form_screen.dart`'s two `_pickDeadline` methods (the
  objective-level one and `_IndicatorDraftTileState`'s per-metric one) now
  clamp `showDatePicker`'s `firstDate` down to the earliest of "now", the
  stored deadline, and (for the per-metric picker) the objective's own
  deadline (cycle #21 fix), instead of always `DateTime.now()` — editing the
  deadline of an *overdue* objective or metric (a first-class, expected
  state given `ObjectivePacing.improvementSuggestion`/the "Retrasado" chip)
  used to crash immediately on an assertion inside `DatePickerDialog`
  (`initialDate`/`lastDate` before `firstDate`). The metric "Total" field and
  the objective's own "Objetivo" field also now reject a value of exactly
  `0`, not just non-numeric input (cycle #21 fix) — `Metric.isDone => current
  >= target` otherwise makes a zero-target metric instantly and silently
  "done", invisible to pacing/AI scheduling forever. `_generateIndicators`'s
  success path (after its `getConfig`/`generateIndicators` awaits) now
  checks `mounted` before touching `_metrics`/calling `setState` (cycle #21
  fix), matching the `catch`/`finally` blocks right below it, which already
  did — closing the screen while the AI call was in flight used to throw
  `setState()`-after-dispose.
  `_save()` now calls the two new consolidated, transaction-wrapped
  `ObjectiveDao.insertObjectiveWithIndicators`/`updateObjectiveWithIndicators`
  methods instead of chaining separate per-row calls itself (cycle #22
  fix) — see `lib/db/README.md`. When editing, each `_IndicatorDraft`
  keeps the loaded metric's id and start date and sends an `IndicatorEdit`,
  so indicators are updated in place and "Actual" is only written when the
  user changed it. `_save()` also now
  runs a new `validateNoDuplicateMetricNames` check (same
  pure-function/top-level-validator pattern as `validateHasMetrics`/
  `validateMetricDeadline`) after `validateHasMetrics` and before the
  per-metric deadline check (cycle #22 fix) — two indicators could
  previously both be saved under the same name with no warning, which is
  ambiguous rather than just confusing in the metrics list/pacing UI, since
  `Metric.engineId` falls back to `name` before a metric has an id (see
  `lib/models/README.md`).
  `_generateIndicators` now gates the AI-suggested metric set behind a
  `¿Reemplazar indicadores?` confirmation dialog (`_confirmReplaceIndicators`,
  cycle #32 fix) whenever `_metrics` is already non-empty, instead of
  unconditionally disposing and replacing every existing draft the moment
  the AI responds — a user editing an objective (metrics pre-loaded from
  `widget.objective` in `initState`) or who had already hand-entered
  metrics could lose that work in a single tap, with zero warning. Mirrors
  the `_confirmDelete`/`_confirmStartOver` `AlertDialog` convention already
  used elsewhere in this codebase (`objective_detail_screen.dart`/
  `today_screen.dart`). The create-flow case where `_metrics` starts empty
  is unaffected — the dialog only appears when there's something to lose.
  `_addIndicator` now clamps a freshly-added `_IndicatorDraft`'s `deadline`
  to the earlier of it and the objective's own `_deadline` (cycle #34 fix),
  instead of always leaving `_IndicatorDraft`'s field-initializer default of
  `now + 90 days` untouched — for a brand-new objective that happens to
  match this screen's own 90-day `_deadline` default, so it was invisible
  there, but editing an *existing* objective with a shorter deadline and
  adding a new indicator produced a metric deadline *after* the objective's
  own deadline, so `validateMetricDeadline` silently blocked the save with a
  SnackBar that had no obvious link back to "I just added a metric" — found
  via `flutter test`, not just reading source: `objective_screen_test.dart`'s
  `'long-press -> Editar -> saving an existing objective...'` case failed
  with `updateCallCount == 0`.
  The "Objetivo" field's digit-only `FilteringTextInputFormatter` was
  removed (cycle #34 fix; `keyboardType` still hints a numeric soft
  keyboard) — it used to silently strip any non-numeric keystroke down to an
  empty string before it ever reached `_generateIndicators`'s own
  `double.tryParse(goal)` check, so that check's dedicated "El objetivo debe
  ser un número válido." message could never actually be shown (the field
  read as empty instead of invalid, so the earlier, less specific "Rellena
  nombre, unidad y objetivo..." message fired instead) — the locked
  `'IA button shows a Spanish validation message for a non-numeric
  objetivo...'` regression test caught this with 0 matching widgets.
  Two more per-metric fields on `_IndicatorDraftTile` now get the same
  "reject invalid/empty input" treatment cycle #21 gave "Total"/"Objetivo"
  (cycle #37 fix): the "Minutos por unidad" (`timePerAction`) validator now
  also rejects `<= 0`, not just non-empty/non-numeric — a saved value of `0`
  made `ObjectivePacing.neededMinutesToday` compute permanently-zero need
  for that metric, so `allocateMinutesToIndicators` never scheduled it any
  AI time again, silently and permanently. And the "Actual" (`currentCtrl`)
  field, which previously had no validator at all, now requires a non-empty,
  parseable value (but still allows `0`, unlike its two siblings above — no
  progress logged yet is a legitimate state) — `toMetric()`'s
  `double.tryParse(currentCtrl.text) ?? 0` fallback meant clearing or
  mistyping this field while editing an existing metric used to silently
  reset its logged progress to 0 on save with zero warning, unlike every
  other field on the same tile.
  Terminology clean-up (cycle #39, objective 5 — one word per concept):
  "métrica" is reserved for an objective's sub-metrics, so the
  objective-level labels that misused it were renamed —
  `objective_detail_screen.dart`'s AppBar delete tooltip and confirmation
  dialog title "Eliminar métrica" → "Eliminar objetivo" (it deletes the
  whole objective; the dialog body now also mentions its indicators and
  history), and `objective_form_screen.dart`'s create-mode submit button
  "Crear métrica" → "Crear objetivo". Both screens' "Metricas" section
  header gained its accent ("Métricas"; renamed to "Indicadores" in cycle
  #53, see below), and the form's hint typo "se
  cumplas" → "se cumpla". The create-only "Valor inicial" field also lost
  its digit-only `FilteringTextInputFormatter` (cycle #39 fix, same bug
  class as cycles #34/#35): it stripped non-numeric input to an empty
  string, so the field's "Número inválido" validator never fired and a typo
  silently saved as "no initial value". `_IndicatorDraftTile`'s "Total"/
  "Actual"/"Minutos por unidad" fields lost the same formatter in cycle
  #40, so a typo like `abc` now stays in the field and blocks the save with
  "Inválido" instead of reading as empty. No field in this file uses a
  formatter any more, so the `flutter/services.dart` import was dropped.
  The metric tile's "Tipo de bloque" dropdown was removed (cycle #41,
  objective 5). `Metric` has no action field and the `metrics` table has no
  column for it, so the choice was never saved and reset to "work" on every
  edit. The AI's suggested `action_type` is now simply ignored. The dropdown
  was never a `TextFormField`, so the field indices the tests rely on are
  unchanged.
  Comma decimals (cycle #41): every numeric field on this screen,
  `objective_detail_screen.dart` and `event_form_screen.dart`'s "Plazo
  (horas)" now parses through `../utils/number_input.dart`'s
  `parseDecimal`, so `1,5` is accepted as 1.5 instead of "Inválido". The
  validators and the save paths (`_save`, `toMetric`, `_addEntry`,
  `_saveIndicator`) all use the same helper, so a value a validator accepts
  can never make a later parse throw.
  "Más opciones" on metric tiles (cycle #42, objective 5): each
  `_IndicatorDraft` has a `showAdvanced` flag. Drafts added with "Añadir" or
  generated by the IA button start collapsed and show only Nombre,
  Descripción de la acción, Unidad, Total and Minutos por unidad, plus a
  "Más opciones" button. Tapping it reveals "Actual" and "Fecha límite del
  indicador". Metrics loaded from an existing objective start expanded,
  because their progress and deadline matter when editing. Hidden fields
  aren't built, so a new draft's `TextFormField` indices shift: "Minutos
  por unidad" is at 9 in create mode, not 10. The values stay in the
  draft's controllers, so `toMetric()` is unchanged and a new draft saves
  `current == 0`.
  Single save action (cycle #47, objective 5): the AppBar "Guardar"
  `TextButton` is gone. The bottom "Crear objetivo"/"Guardar cambios"
  `FilledButton` is the only save action, like `event_form_screen.dart`.
  Each metric tile's close icon has an "Eliminar indicador" tooltip.
  Cycle #48 (objective 5): in create mode the optional "Descripción" and
  the "Valor inicial" section sit behind a one-way objective-level "Más
  opciones" `TextButton` just above "Fecha límite" (`_showDetails`, starts
  `_isEdit`, disabled while busy). A new objective shows Nombre, Unidad,
  Objetivo, Fecha límite and Métricas. Collapsed create-mode
  `TextFormField` indices: Nombre(0), Unidad(1), Objetivo(2), first new
  draft from 3. Tapping "Más opciones" restores the old layout:
  Descripción(1), Valor inicial(4), first draft from 5. Edit mode starts
  expanded and has no toggle. The controllers are unchanged, so `_save`
  and the unsaved-changes snapshot are too; the toggle is UI state and is
  not in the snapshot. With a new draft on screen there are two "Más
  opciones" buttons; the objective-level one comes first. The "IA"
  button's spinner no longer hard-codes `Colors.white` (invisible on the
  `ElevatedButton`'s light surface) and uses the default primary colour.
  Deadline sync (cycle #42): `_pickDeadline` now runs every draft through
  the top-level `syncMetricDeadline` helper. A metric deadline on the same
  day as the old objective deadline follows the new one, and one later than
  the new deadline is clamped to it. One the user set earlier is kept.
  Before this, moving the objective's deadline earlier left the metrics past
  it and `validateMetricDeadline` blocked the save with no obvious fix. In
  edit mode, a metric whose deadline happens to match the objective's now
  moves with it too. That is intended.
  Detail screen, cycle #44 (objective 5): "Registrar progreso" starts
  expanded (`_logExpanded = true`), so "Valor"/"Añadir" show right away;
  "Indicadores" and "Historial" stay collapsed, and a successful log still
  collapses the form. Every displayed number (hero value, trend label,
  metric target, history rows, and the per-metric field's initial/reloaded
  text) goes through `formatDecimal`, so history shows "5 kg" / "6,5 kg"
  instead of "5.0 kg". With the log form open, "Valor"(0) and "Nota"(1) are
  the first `TextFormField`s; the per-metric editors come after them.
  Cycle #49 (objective 5): each metric's "Guardar" is built only while its
  field's trimmed text differs from `formatDecimal(metric.current)` (a
  `ValueListenableBuilder` on `_indCtrl[i]` around just the button), so an
  expanded "Indicadores" section on an unedited objective shows no idle save
  buttons. It compares text, not the parsed number, so "abc" still shows
  "Guardar" and reaches the "Número inválido." snackbar. `_reload()` resets
  the text after a successful save, which hides the button again; a failed
  save leaves it visible for a retry. The keyboard "done" action
  (`onFieldSubmitted`) still saves, even an unchanged value. Only the button
  is conditional, so `TextFormField` indices are unchanged.
  Cycle #56 (objective 5, one word per concept): each metric's inline
  editor is labelled "Actual:" instead of "Progreso actual:". "Registrar
  progreso" adds a history entry to the objective, while the metric editor
  overwrites that metric's current value, so only the first one says
  "progreso". The same cycle rechecked `today_screen.dart` and found no
  remaining objective-5 issue there.
- `event_form_screen.dart` — create/edit a single `AnnualEvent` and its
  post-actions. Takes an optional `annualEventDao` constructor param
  (cycle #16), defaulting to `Repository.instance.annualEvent` — the same
  constructor-injectable-DAO pattern as the top-level screens above.
  `events_screen.dart` passes its own injected dao through as
  `annualEventDao` at its single push site (`_openForm`, used by both the
  "+" button and tap-to-edit), so a fake dao given to `EventsScreen` in
  tests is also the one used once a user opens the create/edit form.
  A new event starts on a text box (`_writing`, `_buildWriting`) where the
  user writes one or more events (`_writeEvent`, optional
  `aiService`/`userConfigDao`, `AiService.generateEventDrafts`); a small button
  under it opens the form, and a small button on the form comes back. What the
  AI read opens `_EventDraftsDialog`, a ticked list where each date can be
  changed; nothing is saved until "Añadir", which saves the ticked events and
  closes the page. An event without a date stays unticked until one is picked,
  which makes it a one-off. A single event also gets "Editar", which opens the
  form filled in (`_editDraft`). Editing an existing event goes straight to the
  form.
  The "Duración" dropdown has presets plus a "Personalizada…" entry that
  opens `_CustomDurationDialog` (hours + minutes, 1 min–24 h). Cancelling
  bumps `_durationFieldRev` so the dropdown shows the previous value again.
  Until cycle #19, `_postActions` was threaded through load/save but
  `build()` had no widget to add, view, or remove one — a "+ Añadir acción
  posterior" button now opens a dialog (description, deadline hours, action
  type) and each existing/added post-action renders as its own row with a
  delete icon. The dialog's "Añadir" button is disabled while the
  description field is blank or whitespace-only (cycle #20 fix) — it used
  to be unconditionally enabled, so confirming with no description appended
  a meaningless, empty row to the list with no feedback. `_pickDate` also
  anchors a stored Feb-29 event's date-picker
  `initialDate` to a display year that actually contains Feb 29 (cycle #19
  fix) instead of clamping to the current real-world year's Feb 28, which
  used to silently corrupt the event to Feb 28 if the picker was confirmed
  unchanged — see `lib/models/README.md` for the matching `dateForYear` fix.
  The dialog's "Plazo (horas)" field no longer has a
  `FilteringTextInputFormatter`, and the save path no longer falls back to
  `?? 24` (cycle #40 fix). An empty, non-numeric or `<= 0` value used to be
  stripped or silently replaced with 24 hours. It now keeps the typed text,
  shows an inline `errorText`, and keeps "Añadir" disabled until the value
  is valid. The field still starts at `24`, so an untouched dialog behaves
  as before. "Días de preparación" keeps its `digitsOnly` formatter: whole
  days are correct there and its validator already rejects bad values.
  "Más opciones" (cycle #43, objective 5): "Nivel mínimo de activación" and
  "Notas" sit behind a one-way "Más opciones" button (`_showAdvanced`). It
  starts collapsed for a new event, and for an existing one whose notes
  are empty and `minActivation` is null. Otherwise it starts expanded, so a
  saved value is never hidden. `_save` still reads the same state and
  controllers. With the section collapsed, the TextFormField indices are
  Nombre(0) and Días de preparación(1); Notas(2) exists only once expanded.
  Post-action rows format their hours with `../utils/number_input.dart`'s
  `formatDecimal` (cycle #43 fix): `toStringAsFixed(0)` showed a valid
  0.5 h deadline as "1h" and 6.5 h as "7h". The "+ Añadir acción
  posterior" button is now a plain `OutlinedButton`, dropping the duplicate
  `Icons.add` next to its "+".
- `template_form_screen.dart` — create/edit a single `WeekTemplate`'s
  blocks, including a guided "quick add" flow and "✨ Escribir mi horario":
  the user describes the whole schedule in words ("trabajo de 8 a 17 de
  lunes a viernes"), a photo/screenshot of a timetable (gallery or camera,
  `image_picker`, shrunk to 1600 px), or both, and
  `AiService.generateTemplateBlocks` turns it into blocks (one per day, in
  the app's language). New blocks that would overlap an existing one on
  their day are skipped and counted; nothing is saved until "Guardar".
  `aiService`, `userConfigDao` and `imagePicker` are injectable. Takes an optional
  `weekTemplateDao` constructor param (cycle #16), defaulting to
  `Repository.instance.weekTemplate`. `templates_screen.dart` passes its own
  injected dao through as `weekTemplateDao` at both push sites (the "+"
  icon and tap-to-edit), so a fake dao given to `TemplatesScreen` in tests
  is also the one used once a user opens the create/edit form.
  `_save()` now rejects a blank-or-whitespace-only name with a "El nombre
  de la plantilla es obligatorio." snackbar, and trims the name before
  persisting it (cycle #29 fix) — this was the one form in this directory
  with no `Form`/validator pattern at all: it used to do `if
  (_nameCtrl.text.isEmpty) return;` with no `.trim()` and no feedback, so a
  whitespace-only name (e.g. `"   "`) slipped through and saved verbatim,
  and tapping save on a truly blank name silently did nothing.
  Cycle #44 (objective 5): quick-add's step 3 ("¿A qué hora?") now has
  "Cancelar" and returns `bool?`. Blocks are added only on an explicit
  "Confirmar". Before, its result was ignored, so a barrier tap or back
  press still added a high-priority block for every selected day.
  "Confirmar" is disabled with no day selected, or when the top-level
  `isValidBlockRange(start, end)` fails (end must be strictly after start on
  the same day, so 23:00–01:00 is rejected), and the dialog then shows "La
  hora de fin debe ser posterior al inicio". An empty day shows "Sin
  bloques este día" with a hint pointing at "Nuevo Bloque". The screen is
  wrapped in `PopScope`: once a block was added/removed or the name differs
  from the loaded one, a back press asks "¿Descartar cambios?"
  (Cancelar/Descartar). `_save`'s own `Navigator.pop` isn't blocked by
  `PopScope`, so a successful save still pops without asking.
  Cycle #45: `_confirmDiscard` now uses the shared
  `../utils/unsaved_changes.dart` `confirmDiscardChanges` dialog (same
  text and buttons).
  Cycle #46 (objective 5): the day view lists blocks by start time (same
  order as `WeekTemplate.blocksForDay`), not insertion order; deleting
  still uses `_blocks.indexOf(block)`, which is safe because
  `TemplateBlock` has identity equality. The save icon has a "Guardar"
  tooltip. Quick-add step 3 shows a non-blocking "Se solapa con un bloque
  existente: Lun, …" warning when the chosen range overlaps a block
  already in `_blocks` (saved or not) on a selected day, via the top-level
  `overlappingDays(blocks, days, start, end)` helper (touching ranges
  don't count). "Confirmar" stays enabled: overlaps can be intentional.
  Since cycle #47 the warning uses `colorScheme.error` (like the step's
  invalid-range message) instead of a hard-coded `Colors.orangeAccent`.
  The file was also re-indented to `dart format` layout by hand.

Unsaved-changes guard on the objective and event forms (cycle #45,
objective 5): `objective_form_screen.dart` and `event_form_screen.dart`
now ask "¿Descartar cambios?" (Cancelar/Descartar) on back when something
changed, like the template form. Unlike the template form, they don't
rebuild on every keystroke to keep `canPop` current. `PopScope(canPop:
false)` blocks every back press, and `_onPopInvoked` compares a flat
`_snapshot()` of every saved value against the one taken in `initState`
(`hasUnsavedChanges`). Unchanged forms pop at once, changed ones ask first.
The objective form's snapshot covers the name, description, unit, goal,
initial value, deadline day, and each metric draft's fields and deadline
day. The "Más opciones" toggle is UI state and is left out, so expanding
it doesn't count. Adding, removing or AI-replacing drafts, and a deadline
sync, all count. The event form's snapshot covers the name, notes, prep
days, month/day, minimum activation and each post-action. `_save`'s and
the event delete flow's own `Navigator.pop` aren't blocked by `PopScope`
(they arrive with `didPop == true`), so they never show the dialog.
Trade-off: with `canPop: false`, the iOS back-swipe gesture is disabled on
these two forms. The AppBar back button and the Android back button still
work.

Edit entry on the detail screen (cycle #45, objective 5):
`objective_detail_screen.dart`'s AppBar has an "Editar objetivo" pencil
next to delete. It pushes `ObjectiveFormScreen` in edit mode with the same
`_dao` and the new optional `aiService` constructor param (defaults to
`AiService()`; `objective_screen.dart` passes its own). Afterwards it
calls `_reload()`. `_indCtrl` is no longer `final`: when the reloaded
objective has a different number of metrics, the controllers are rebuilt
and the old ones disposed after the frame. The list's "+" button now has
the "Nuevo objetivo" tooltip. The list's long-press "Editar/Eliminar"
sheet was kept as a shortcut in cycle #45 and removed in cycle #46, so
this AppBar is now the only way to edit or delete an objective.

Distinct toggle labels and numeric "Guardar" (cycle #50, objective 5):
on `objective_form_screen.dart`, a new metric draft's one-way toggle now
reads "Progreso y fecha" (what it reveals: "Actual" and "Fecha límite del
indicador"). Only the objective-level toggle keeps "Más opciones", so
create mode never shows two identical buttons. On
`objective_detail_screen.dart`, a metric's "Guardar" now hides when the
typed text parses (`parseDecimal`) to the stored `current`, so "25,0" or
" 25 " for 25 counts as unchanged. It also hides for the untouched text
(`formatDecimal` rounds to one decimal, so 2.55 shows "2,6"). Empty or
unparseable text still shows it and leads to "Número inválido.".

Settings "Guardar" only with changes (cycle #51, objective 5): the app-bar
"Guardar" on `settings_screen.dart` and `ai_settings_screen.dart` is
disabled (still shown, so the app bar doesn't shift) until the screen's
`_snapshot()` differs from the one taken on load and after each successful
save, compared with `hasUnsavedChanges` (`lib/utils/unsaved_changes.dart`).
Settings snapshots every value `_save` writes (usable hours, default
activation, both sliders, the four energy times); AI settings snapshots the
provider plus the trimmed key and model, and still also disables while
`_saving`/`_reloadingKey`. Both buttons carry their colour in
`TextButton.styleFrom(foregroundColor:)` so the disabled state greys out.

Settings saves on its own (supersedes the above for `settings_screen.dart`;
AI settings keeps its button): no "Guardar" in the app bar. Every change
calls `_save()` — time pickers, starters, activation chips and the
online-only switch right away, the sliders on `onChangeEnd`, the city field
600 ms after typing stops (and on dispose if still pending). Saves are
chained on `_saveChain` so they land in order. An invalid usable window is
shown in red under the hours card and not saved: the last saved window
(`_savedCfg`) is written instead, so other fields still save.

Visible template delete and empty-state buttons (cycle #52, objective 5):
`templates_screen.dart` no longer wraps cards in a `Dismissible`. Deleting a
week template now happens in `template_form_screen.dart`'s AppBar, in edit
mode only: an error-coloured "Eliminar semana tipo" icon before "Guardar",
disabled while `_isSaving`. It shows the same "¿Borrar semana?" dialog.
Confirming calls `_dao.deleteTemplate` and `Navigator.pop`s, which PopScope
doesn't block, so edits don't trigger "¿Descartar cambios?". A failure shows
"Error al eliminar semana tipo. Inténtalo de nuevo." and stays on the form.
The list reloads when the form closes. The empty states of "Objetivos" and
"Semana" now add a hint ("Define una meta medible con fecha límite." /
"Marca tus compromisos fijos; el plan diario nunca los pisará.") and a
`FilledButton.icon` ("Nuevo objetivo" / "Nueva semana tipo") that runs the
same `_openCreate`/`_openForm` as the app-bar "+". The button icons differ
from the "+" icons so `find.byIcon` on the app bar stays unique.

One word per concept, finished (cycle #53, objective 5): the section header
for an objective's sub-metrics is now "Indicadores" in both
`objective_detail_screen.dart` and `objective_form_screen.dart` (shown
upper-cased there), matching every snackbar, validator, dialog and tooltip
that already said "indicador(es)". Code names (`Metric`, `metrics` table)
are unchanged. `template_form_screen.dart` no longer says "plantilla": the
name hint is "Nombre de la semana tipo…" and the blank-name snackbar is "El
nombre de la semana tipo es obligatorio.". Its FAB and empty-day hint say
"Nuevo bloque", and the per-block delete icon (still `Icons.delete_sweep`)
has the "Eliminar bloque" tooltip and uses `colorScheme.error` instead of a
hard-coded `Colors.redAccent`.

Cycle #54 (objective 5, one spelling per concept): `template_form_screen.dart`
and `templates_screen.dart` both take their weekday labels from
`../utils/weekdays.dart`'s `kWeekdayShort`, so the form's day chips, the
"Repetir en" chips and the overlap warning say "Mié"/"Sáb" like the list
(the form used to say "Mie"/"Sab"). Quick-add's first step hint is now
"p. ej. Estudiar para el examen", the "p. ej." format the event form
uses. `event_form_screen.dart`'s per-post-action delete icon has the
"Eliminar acción posterior" tooltip and `colorScheme.error`, like every
other delete icon. `ai_settings_screen.dart`'s provider switch fills
"Modelo" from `defaultModelFor` (see `lib/models/README.md`).

Cycle #55 (objective 5, one save pattern): `template_form_screen.dart` no
longer saves from an AppBar `Icons.save` icon. Like the event and objective
forms, it saves from a "Guardar" `FilledButton`, here pinned in
`Scaffold.bottomNavigationBar` (inside `SafeArea`) so it stays visible
under a long block list and the "Nuevo bloque" FAB floats above it. While
`_isSaving` it's disabled and shows a small spinner. The AppBar keeps only
the edit-mode "Eliminar semana tipo" icon. `_save`, PopScope and the
discard logic are unchanged.

Cycle #57 (objective 5, last wording fixes): the Today progress header
says "bloque" for a one-block plan ("1 de 1 bloque") and "bloques"
otherwise. In `objective_form_screen.dart` the "Minutos por unidad" hint is
now "p. ej. 3 min por problema" (the "p. ej." format every other hint
uses), and the description hint is "¿Qué cambia en tu vida este
objetivo?". "Número inválido" (no period) in field validators versus
"Número inválido." in snackbars is intentional: validators are short
labels, snackbars are full sentences like "Inténtalo de nuevo.". After this
cycle, the recheck found no extra options, duplicate paths or mixed wording
left on any screen.

All data access goes through `Repository.instance` (see
[`lib/db/README.md`](../db/README.md)); AI calls go through the shared
`AiService` instance created once in `HomeScreen` and passed down to the
screens that need it.

Every screen's non-AI (DB/repository-layer) error-snackbar catch block now
shows a short, fixed Spanish sentence ("Inténtalo de nuevo.") instead of
interpolating the raw caught exception (cycle #20 fix) — a plain `$e` could
surface a technical, English exception (`DatabaseException`, `StateError`,
etc.) straight to the user. The Spanish prefix each snackbar already used
("Error al guardar", "Error al eliminar", "Error al cargar…", "Error al
recargar") is unchanged; the real exception is now `debugPrint`-logged
instead of discarded. This is separate from the AI-specific error path
(`today_screen.dart`'s `_generate`/`_adjust` and
`objective_form_screen.dart`'s indicator-generation flow), which already
went through `AiService.describeError` per cycle #5 and is unaffected.

- `objective_builder_screen.dart` — `ObjectiveBuilderScreen`, "Crear con
  IA": the user writes several goals in their own words in one text box,
  `AiService.generateObjectives` turns each into a full objective (goal,
  unit, deadline, indicators, and "Por pasos" with split step deadlines when
  they only work in order), the user removes any they don't want, and
  "Crear N objetivos" saves them all in one transaction
  (`ObjectiveDao.insertObjectives`). Opened from the ✨ button in the
  Objetivos AppBar, or "Escribir varios con IA" in its empty state.
  Leaving with text or a review pending asks before discarding.

- **Reps over 2 hours** — no rep is longer than `maxRepMinutes` (120 min,
  `lib/utils/rep_split.dart`). `splitLongRep` turns a longer one into the
  fewest reps of ≤ 2 h with the same total work and progress, e.g. 12 ×
  1200 min "libro" → 120 × 120 min "1/10 libro". It's automatic, with no
  dialog and no AI instruction: the objective form splits on save, AI
  suggestions (the "IA" button and "Crear con IA") are split as they're
  parsed, and `ObjectiveDao.splitLongReps` fixes saved ones (same ids, so
  plan blocks stay linked) whenever the Objetivos list loads or a plan is
  generated/adjusted on Hoy.
