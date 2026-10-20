# lib/services/calendar_engine/

Pure, rules-based scheduling logic — no HTTP, no `sqflite`, and (as far as
`models.dart` allows, see `time_utils.dart`) minimal direct `Flutter`
dependence. This is the logic `ai_service.dart` uses to build the AI's
prompt context and to check the AI's output against reality.

- `time_utils.dart` — `TimeUtils` (usable-minutes-in-a-day,
  target-active-minutes-for-an-activation-level) and `ClockTime`, a
  Flutter-free stand-in for `TimeOfDay` used internally.
  `usableMinutes` clamps its `end - start` difference to a floor of `0`
  instead of ever returning a negative number (cycle #26 fix) — an
  overnight-style `UserConfig.usableStart`/`usableEnd` window (end earlier
  than start) or an equal-time config used to silently produce a negative
  or zero value that fed straight into `AiContextBuilder.buildContext`'s
  `usable_total_minutes` (sent to the AI), `targetActiveMinutes`'s min/max
  bounds (checked by `AiService._validatePlan`), and `ActivationChips`'s
  displayed hour ranges. This is the same bug class as `_timeDiff`'s cycle
  #20 midnight-wrap fix for `DayBlock`/`TemplateBlock.durationMinutes` (see
  `lib/models/README.md`), missed here since this is a separate, standalone
  computation. `lib/screens/settings_screen.dart`'s new
  `validateUsableWindow` (see `lib/screens/README.md`) stops a user from
  *saving* such a window in the first place; this clamp is the engine's own
  defensive floor for any config that reaches it anyway (e.g. a row saved
  before that guard existed).
  `slotRange` turns an `EventSlot` into its start/end inside the usable
  window (morning = usableStart–14:00, afternoon = 14:00–20:00, evening =
  20:00–usableEnd, all day = the whole window; null if it falls outside),
  and `eventMinutes` is the time an event reserves (its slot's length, else
  its `durationMinutes`). `AiContextBuilder` sends `slot`/`slot_start`/
  `slot_end` in `today_events`, `AiService._enforceIndicatorSessions` forces
  one `origin: 'event'` block over that range, and `ObjectiveDifficulty`
  counts those minutes as event time.
- `annual_event_scheduler.dart` — `AnnualEventScheduler`: which events
  fall on a date, which are within their prep window, which have
  post-actions still due (minute-precise deadlines, not day-bucketed),
  and the highest minimum activation level any of that forces.
  `eventsInPrepWindow` compares by calendar date only (cycle #18 fix): it
  used to diff its always-midnight `eventDate` directly against the
  caller's `d` (typically `DateTime.now()`, which carries a real
  time-of-day), truncating an event exactly one day away down to "0 days
  until" any time after midnight and silently dropping it from the window
  — which could also make `computeForcedMin` miss an imminent event's
  forced activation level. `eventsOnDate` matches against
  `AnnualEvent.dateForYear`'s resolved date rather than the event's raw
  `.month`/`.day` fields (cycle #19 fix): a Feb-29 event's raw fields never
  equal any real calendar date in a non-leap year, so its "today" trigger
  (and anything downstream of it, like `computeForcedMin`) used to silently
  never fire 3 years out of 4 — see `lib/models/README.md` for the matching
  `dateForYear` fix.
- `objective_pacing.dart` — `ObjectivePacing`: how many minutes each
  metric needs *today* to stay on pace (`neededMinutesToday`, driven by
  `requiredDailyPace`), and how to distribute a limited number of
  available minutes across metrics proportionally to need
  (`allocateMinutesToIndicators`, largest-remainder rounding so the total
  always matches the budget exactly). Overdue metrics are capped rather
  than weighted as infinite need. `requiredDailyPace`/`_progressGap`
  (backing `urgency`/`isOnTrack`/`isObjectiveOnTrack`) now normalize every
  `DateTime` operand to a date-only value (`_dateOnly`) before any
  `.difference(...).inDays` call (cycle #32 fix) — the same bug class as
  `annual_event_scheduler.dart`'s cycle #18 `eventsInPrepWindow` fix below,
  just missed here until now. Real deadlines are always midnight (from
  `showDatePicker`), but real `today` arguments are always `DateTime.now()`,
  and real `Metric.startDate`/`Objective.history` entries are also always
  stamped with `DateTime.now()` (see `objective_form_screen.dart`'s
  `_IndicatorDraft.toMetric` and `objective_detail_screen.dart`'s
  `_addEntry`) — so diffing any of these directly silently discarded up to a
  full day on almost every real call, since `Duration.inDays` truncates
  toward zero. A metric due tomorrow could read as fully overdue as early as
  this evening (`requiredDailyPace` returning `double.infinity` a day early,
  which also fed `neededMinutesToday`'s 3x-overdue-cap and
  `allocateMinutesToIndicators`' weighting — this wasn't just a display bug,
  it skewed the AI's actual scheduled minutes), and a metric logged partway
  through a day could be misjudged as on/off track purely based on what
  wall-clock time "today" happened to be. See
  [`lib/widgets/README.md`](../../widgets/README.md)'s note on
  `ObjectiveCard._daysLeft` and this file's own `ai_context_builder.dart`
  entry below for the two other call sites that carried the identical bug.
- `schedule_analysis.dart` — `ScheduleAnalysis.countSwitches`: counts
  action changes between consecutive *active* (non-free) blocks, sorting
  by start time first so caller ordering can't skew the count.
- `plan_summary.dart` — `PlanSummary.summariseRecentPlans`: reduces past
  `DayPlan`s into compact per-action-minute summaries for feeding recent
  history back into the AI context.
- `ai_context_builder.dart` — `AiContextBuilder.buildContext`: composes
  all of the above (plus `UserConfig`, `WeekTemplate`, objectives,
  events, recent plans) into the `Map<String, dynamic>` JSON context sent
  to the AI provider. Also defines `PlanWarning`, a structured
  (code + params) warning so message text can be localized at the
  presentation layer instead of hardcoded in the engine. `busyBlocks:`
  (the user's calendar meetings, `ExternalBusyBlock`) become
  `external_busy` (`start_minute`/`end_minute` 0..1440); `AiService`
  keeps every plan block off them. Its
  `template_blocks` entries carry a `'Fixed recurring commitments. Never
  remove, shrink, or move them.'` note for the AI — that's only a prompt
  instruction; `ai_service.dart`'s `_restoreFixedBlocks` (cycle #13,
  renamed and made self-enforcing in cycle #23, refined further in cycle
  #24 — see [`lib/services/README.md`](../README.md)) is what actually
  cross-checks the AI's output against it and repairs the returned plan if
  a commitment wasn't reproduced exactly (or was double-booked around),
  since nothing here enforces prompt compliance.
  `_buildObjectivesContext`'s `days_until_deadline` field now diffs a
  date-only version of both the objective's `deadline` and the plan's
  target `date` (cycle #32 fix, same shape/cause as `objective_pacing.dart`'s
  fix above) instead of the raw `m.deadline.difference(today).inDays` it
  used to compute — the AI reads this field directly as scheduling context,
  so the same up-to-a-day undercount that misled the UI also misinformed the
  model's own sense of urgency.
- `calendar_engine.dart` — a barrel file that re-exports all of the above,
  so call sites can import this single file instead of each one
  individually. It used to also define `@Deprecated CalendarEngine`, a
  backward-compatible static facade kept only so old
  `CalendarEngine.xxx(...)` call sites didn't need updating in lockstep
  with this split; that facade was removed in cycle #5 once its last call
  site (`ai_service.dart`) migrated to calling `ScheduleAnalysis` directly.
  **Call the focused classes above directly** — there's no facade left to
  prefer over.

Several of these files carry `FIX vs the original implementation` doc
comments — they describe real bugs from the pre-split monolithic
`CalendarEngine` (imprecise post-action deadlines, unsorted
context-switch counting, `.round()`-drifted minute allocation, and an
allocation map keyed inconsistently between write and read sites) that
were fixed during the split. `test/services/calendar_engine/calendar_engine_test.dart`
pins down that fixed behavior — see [`test/README.md`](../../../test/README.md).
