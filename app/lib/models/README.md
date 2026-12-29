# lib/models/

All domain types live in the single file `models.dart`, each with a
`toMap()`/`fromMap()` pair for `sqflite` (de)serialization used by
`lib/db/daos/`. Field names occasionally mirror the SQL column casing
directly (e.g. `Metric.ObjectiveId`) rather than being renamed to
idiomatic Dart casing — keep that in mind when reading/writing raw maps.
The file carries a top-of-file `// ignore_for_file: non_constant_identifier_names`
(cycle #38) covering the 6 resulting `ObjectiveEntry.ObjectiveId`/
`Metric.ObjectiveId` occurrences (field declaration, constructor param, and
`copyWith` param on each of the two classes) — these were previously 6
permanent, unsuppressed analyzer infos on every `flutter analyze` run,
which is the kind of baseline noise that can mask a genuinely new, unrelated
miscased identifier added to this file later.

- `ActivationLevel` (enum) — `recovery` / `soft` / `normal` / `intense` /
  `sprint`, each carrying a `(min, max)` fraction of the usable day that
  should be active, plus a display `label`.
- `ActionType` (enum) — the category of a schedule block (`work`,
  `meeting`, `exercise`, `meal`, `learning`, `admin`, `creative`, `rest`,
  `free`, `commute`, …), each with a `label`, an emoji `icon`, and a
  `Color`.
- `AIProvider` (enum) — `anthropic` / `openai`.
- `UserConfig` — per-user settings: usable-day window, max context
  switches, default activation level, energy peak/valley windows, and
  which AI provider/model to use. `aiModel`'s default is `'claude-sonnet-5-5'`
  (cycle #37 fix) — it used to be `'claude-opus-4-5'`, a retired model id,
  so every fresh install (which starts from this default before the user
  ever visits `AiSettingsScreen`) silently configured AI generation to fail
  against the current API with a generic error, giving no hint the real
  cause was a stale default rather than user error. See
  `lib/screens/README.md`'s matching note on `AiSettingsScreen`'s
  `_onProviderChanged`, which reset this same field to the identical stale
  literal on every switch to Anthropic.
  Since cycle #54 the per-provider defaults live in one place:
  `kDefaultAnthropicModel`/`kDefaultOpenAiModel` and
  `defaultModelFor(AIProvider)`, next to the `AIProvider` enum.
  `UserConfig.aiModel`'s default and `AiSettingsScreen._onProviderChanged`
  both read from there, so update those constants (not literals elsewhere)
  when a provider retires a model. The OpenAI default is still `'gpt-4o'`;
  a newer id couldn't be verified against the API from here.
- `WeekTemplate` / `TemplateBlock` — a named weekly schedule made of
  per-day-of-week blocks (`blocksForDay` returns them sorted by start
  time).
- `DayBlock`/`TemplateBlock.durationMinutes` both derive from the shared
  private `_timeDiff(start, end)` helper, which wraps around midnight
  (adds 1440 whenever the raw `end - start` diff is negative) instead of
  returning a negative number (cycle #20 fix) — a block whose `end` is
  earlier than its `start` (e.g. an AI-hallucinated 23:00-01:00 block) now
  reports its true wrapped duration instead of a value like `-1320` that
  used to leak into `TimelineBlock`'s "Xmin" display,
  `AiService._validatePlan`'s active-minutes bound check, and
  `PlanSummary`'s per-action minute totals.
- `Objective` / `ObjectiveEntry` / `Metric` — a goal (`Objective`) with a
  history of logged values (`ObjectiveEntry`) and one or more quantified
  sub-targets (`Metric`, e.g. "pages/day") that pacing logic operates on.
  `Metric.engineId` (`id?.toString() ?? name`) is the stable string key
  used to look up a metric's allocation elsewhere — see
  `lib/services/calendar_engine/objective_pacing.dart`.
- `Objective.color` (v18 column `color`, ARGB int, default violet) — the goal's color. `goal_palette.dart` holds `kGoalPalette` and `nextGoalColor(usedColors)` (first unused palette color, else the least used); the v18 migration uses it to give existing goals distinct colors, and new-goal paths should use it too.
- `DayBlock` / `DayPlan` — a single scheduled block and the full plan for
  a date (blocks, activation level, context-switch count, AI reasoning,
  warnings). `DayBlock.isDone` (cycle #25) persists whether the block has
  been marked done — see `lib/db/README.md`'s note on
  `DayPlanDao.setBlockDone`, the only write path for this flag (`savePlan`
  always writes a freshly-(re)inserted block as not done, regardless of the
  caller's `isDone`, mirroring how it already ignores the caller's `id`/
  `planId`). `fromMap` defaults it to `false` given a map with no `is_done`
  key, the same safe-default convention `is_free` already follows.
  `DayBlock.doneReps` / `isSkipped` (v15 columns `done_reps` / `is_skipped`)
  record a partly done or skipped outcome; a block with neither set and
  `isDone == false` is unconfirmed (`isUnconfirmed`).
- `Metric.timeFrom` / `timeTo` (v16 columns `time_from` / `time_to`, "HH:mm",
  null = open on that side) — the only hours the plan may place an indicator
  in, set by the "When" field of the goal form. A hard limit: `AiService`
  places these indicators first and leaves out reps that don't fit (shown
  under "No caben hoy") rather than move them to another time.
- `Metric.isPriority` (v17 column `is_priority`) — the plan tries to finish
  this indicator before the others of its goal: it's placed ahead of them and
  uses the goal's share of the free time first. Other goals are not affected.
  The goal's other indicators keep their reps due today; only their extra
  reps wait.
- `UserConfig.sameDayEveryDay` (v19 column `same_day_every_day`) — new plans
  repeat the last similar day (`DayPlanDao.getSameDayReference`): indicators
  keep the times they had, before the usual placement rules. A finished
  indicator's time goes to another of its goal. It gives way when keeping those
  times would leave out reps due today.
- `ExternalBusyBlock` — a meeting read from a device calendar, clipped to
  one plan date (`start`/`end` as local `DateTime`, `title`, `calendarId`,
  `calendarName`). Not stored in the DB; `CalendarSyncService.busyBlocksFor`
  builds it fresh. `endMinute` is 1440 when it runs to midnight.
- `AnnualEvent` / `PostEventAction` — a yearly-recurring date with an
  optional prep window, an optional forced minimum activation level, and
  follow-up actions with their own deadlines (in hours after the event).
  `AnnualEvent.dateForYear` clamps a Feb-29 event to Feb 28 in a non-leap
  year (cycle #19 fix) instead of letting `DateTime(year, 2, 29)` silently
  overflow to March 1 — see
  `lib/services/calendar_engine/annual_event_scheduler.dart`'s
  `eventsOnDate`, which matches against this resolved date rather than the
  event's raw `.month`/`.day` fields for the same reason.
  `AnnualEvent.slot` (`EventSlot?`: `morning`/`afternoon`/`evening`/
  `allDay`, each with a Spanish `label` like "Toda la mañana") marks an
  event that takes a whole part of the day. The event form saves
  `durationMinutes` as null when a slot is set.
  `AnnualEvent.year` (`int?`) makes an event one-off: it happens only on
  that exact year-month-day and never repeats. `dateForYear` returns that
  one date whatever year is asked for, and `AnnualEventScheduler.eventsOnDate`
  compares the year too, so a one-off event never gets time reserved in any
  other year. Null `year` keeps the old every-year behaviour.

Everything here is a plain, immutable (`copyWith`-based) data class — no
business logic beyond simple derived getters (`isDone`, `progressPct`,
`durationMinutes`, `dateForYear`, …). Scheduling logic that *uses* these
types lives in `lib/services/calendar_engine/`.

- **Step-by-step objectives** — `Objective.sequential` makes the metrics
  steps done one after another, in list order. `currentStep` is the first
  metric not done; `metricsToWorkOn` (all metrics, or just the current
  step) is what `ObjectivePacing` and `AiContextBuilder` schedule, so a later
  step is never planned before the one ahead of it. The next step starts as
  soon as the previous one is done, even before its deadline.
  `paceStartOf` makes a later step's on-pace check count from the previous
  step's deadline. `isLocked`/`nextStepAfter` drive the detail screen's
  🔒 "Después de: …" row and the "Si no, retrasa …" suggestion.
