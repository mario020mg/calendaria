# lib/widgets/

Small, reusable presentational widgets shared across `lib/screens/`. None
of these read from `Repository` or `AiService` directly — they take data
via constructor parameters.

- `objective_card.dart` — `ObjectiveCard` (the objective-list-item
  summary shown in `objective_screen.dart`, with progress and metric
  badges), plus supporting `RequiredPerDayList`, `_StatusChip`, and
  `_IndicatorBadge`. `_daysLeft` now diffs `DateUtils.dateOnly` of both the
  objective's `deadline` and `DateTime.now()` (cycle #32 fix) instead of
  raw `deadline.difference(DateTime.now()).inDays` — the same bug class as
  `lib/services/calendar_engine/objective_pacing.dart`'s `requiredDailyPace`
  fix (see that file's README): a real deadline is always midnight, so the
  old raw diff undercounted the displayed "días" figure by a full day for
  virtually any non-midnight "now". This getter already used
  `DateUtils.dateOnly` for the unrelated `_motion`/history-collapsing
  calculation above it — just not here.
  Comma decimals (cycle #45): `RequiredPerDayList` formats each per-day
  figure with `../utils/number_input.dart`'s `formatDecimal` ("• 3,3
  pages/día", "• 2 pages/día"). The speed/acceleration labels go through
  `_motionText`, which keeps the old precision (2 decimals below 0.1, 1
  below 10, else none) and only swaps `.` for `,`. `formatDecimal` would
  round 0.05 up to "0,1".
- `ai_mode_tile.dart` — `AiModeTile`, one of the three `AiMode` choices
  as a selectable card (name and what it means). Shared by the
  introduction's AI page and `ai_settings_screen.dart`.
- `sync_key_card.dart` — `SyncKeyCard`, Settings' "Sync encryption" card
  (`SyncCrypto`). Signed out: a hint to sign in. No key: "Create key"
  (the dialog starts with a new recovery code, which the user can replace
  with their own passphrase, and must tick "I've saved it" first) or
  "I already have a key" (enter the code or passphrase from the first
  device). With a key: its fingerprint, a warning if it's only kept in
  memory, and "Remove key from this device".
- `sync_card.dart` — `SyncCard`, Settings' "Sync" card (`SyncService`),
  above the key card. A switch turns sync on or off for this device. While
  on, it shows "Syncing…" or the last sync time, how many changes are
  still waiting to be sent, and what's wrong if anything is (signed out,
  no key yet, offline, records that didn't decrypt, storage full, server
  error), plus "Sync now" (disabled while signed out, without a key, or
  while a sync is running).
- `privacy_claims.dart` — `PrivacyClaims`, the card with the app's three
  privacy promises (works offline, syncs privately, your AI key never leaves
  your device), the same ones as the website's `#privacy` section. Shown on
  `PremiumScreen` and on the introduction's hours page (`privacy*` strings).
- `starter_chips.dart` — `StarterChips`, the "Empieza con una plantilla"
  heading, its hint and a row of `ActionChip`s, one per starter. Used by
  the usable-hours card, the Semana and Objetivos empty states.
- `block_tile.dart` — `BlockTile`, a single schedule-block row (used to
  render `DayBlock`/`TemplateBlock` entries in lists).
- `activation_chips.dart` — `ActivationChips`, the `ActivationLevel`
  picker/display chip row.
- `external_event_block.dart` — `ExternalEventBlock`, the read-only tile for
  a meeting from the user's own calendars (`ExternalBusyBlock`) in the Today
  timeline: slate-grey left edge, calendar icon, italic title (or
  `todayExternalEventBusy` when untitled), a lock, and a second line with the
  source calendar name + `todayExternalEventLabel`. No done toggle, no menu.
  `heightFor` keeps both lines visible for short meetings.
- `timeline_block.dart` — `TimelineBlock` (a single block row in
  `today_screen.dart`'s scrollable day timeline: compact-vs-full layout,
  done-toggle, and a long-press menu to mark done / nudge the AI to move or
  skip the block) and `NowIndicator` (the red "current time" marker on that
  timeline). Extracted from `today_screen.dart`'s private
  `_TimelineBlock`/`_NowIndicator` classes in cycle #12 once `TodayScreen`
  needed to shrink before it could take the DAO-injection pattern the other
  top-level screens already have — see `lib/screens/README.md`.
  `_showBlockMenu`'s "Mover a más tarde"/"Saltar este bloque" quick-adjust
  request strings now share the same `label` (`description.isNotEmpty ?
  description : action.label`) the menu's own heading `Text` already used
  (cycle #35 fix), instead of building the request straight from the raw
  `block.description` — a free/gap block with no description (fully
  reachable through this menu, since only "Marcar como hecho" is excluded
  for free blocks) used to send a malformed `Mueve "" a más tarde`-style
  request to the AI. See `lib/screens/README.md`'s matching note on
  `today_screen.dart._adjust()`'s new re-entrancy guard, found during the
  same review pass.
- `count_up.dart` — `CountUp`, counts numbers up from 0: its builder gets
  a factor going 0 → 1 (~0.9 s, ease-out) to multiply each number by.
  Final numbers at once under the system's reduce-motion setting. Used by
  the yesterday recap dialog in `today_screen.dart`.
- `animated_progress.dart` — `AnimatedFraction` (its builder gets a 0–1
  value that slides from the old value to the new one, ~0.6 s, ease-out;
  no animation on first build) and `AnimatedProgressBar`, a rounded
  `LinearProgressIndicator` built on it. Jumps straight to the new value
  under reduce-motion. Used for the goal % and bar in `ObjectiveCard`, the
  indicator bars in `objective_detail_screen.dart` and Today's day-progress
  bar.
- `timeline_motion.dart` — `TimelineEntrance` (fades a Today timeline
  tile in while it rises 16 px, once, when first built with `play` on;
  staggered 40 ms by `order`, capped so it stays under ~0.7 s) and
  `kTimelineMoveDuration` for the `AnimatedPositioned` that slides each
  tile to its new place. In `today_screen.dart` tiles are keyed by what the
  block is (not its DB id, which `savePlan` renews), so a move-later or
  adjust slides them; `_generate` bumps `_planGeneration` so the whole new
  plan enters. A plain load shows the plan at once. Both are instant under
  reduce-motion.
- `celebration.dart` — `celebrate(context, anchor:, burst:)`, a ~0.9 s
  overlay on the root `Overlay`: a ring fills and a check mark draws itself
  (CustomPainter), plus a star burst when `burst` is on. It ignores
  touches, removes itself, and does nothing under reduce-motion. Played by
  `today_screen.dart` when a block is marked done (on that block; burst
  when it was the day's last one) and when the reps take a goal's last
  indicator to 100% (burst), and by `objective_review_sheet.dart` on "Yes,
  I reached it" (burst).
- `goal_loading.dart` — `GoalLoading`, the wait while the introduction's
  demo builds the first objective: a bobbing, glowing star with three
  orbiting dots, and messages taking turns below it.
- `sheet_scaffold.dart` — `showAppSheet` (the one way the app opens a modal
  bottom sheet: scrollable, safe area, drag handle) and `AppSheet` (its title
  and inset padding for the keyboard). Used by `catch_up_sheet.dart`,
  `objective_review_sheet.dart` and `guide_insight_sheets.dart`.
- `guide_insight_sheets.dart` — free time per weekday
  (`freeMinutesByWeekday`: `ObjectiveDifficulty.freeMinutesOn` on a sample
  Mon–Sun, without events) and its bars (`FreeTimeBars`), shown by the
  introduction's week page (`screens/intro_pages.dart`). On the guide's
  "Siguiente" after the objectives (`HomeScreen._next`), `showFitSheet`
  gives a verdict from
  `ObjectiveDifficulty.assess` (fits / tight / doesn't fit) with the
  `DifficultyCard`. When the objectives don't fit, the user can go back to
  them ("Revisar objetivos", the default) or "Seguir igualmente".
