# lib/db/

The persistence layer: one `sqflite` connection, a schema, and one DAO per
entity.

- `app_database.dart` — `AppDatabase`, a singleton (`AppDatabase.instance`)
  owning the single `Database` connection (`db` getter, lazily opened) and
  the `onCreate` schema (tables: `user_config`, `week_templates`,
  `template_blocks`, `annual_events`, `post_event_actions`, `Objectives`,
  `Objective_entries`, `metrics`, `day_plans`, `day_blocks`). This class
  should stay limited to connection setup and table creation — entity
  read/write logic lives in `daos/`.
- `db_factory.dart` — `initDatabaseFactory()`/`databasePath(name)`, picked
  by conditional export: `db_factory_io.dart` (Android/iOS keep the plain
  `sqflite` plugin; Windows/macOS/Linux switch the global `databaseFactory`
  to `sqflite_common_ffi` and keep the file in the app support directory
  from `path_provider`) or `db_factory_web.dart` (`sqflite_common_ffi_web`,
  WASM SQLite in IndexedDB; needs `web/sqlite3.wasm` + `web/sqflite_sw.js`
  from `dart run sqflite_common_ffi_web:setup`). `main()` calls
  `AppDatabase.initFactory()` before anything else, and `AppDatabase._init`
  calls it again, so the right factory is always set before the first DB
  call.
- `daos/` — one class per entity, each taking an `AppDatabase` in its
  constructor and exposing CRUD methods that return/accept the matching
  type from `lib/models/`:
  - `user_config_dao.dart` — `UserConfigDao` (`getConfig`, `saveConfig`).
    `getConfig`'s check-then-insert (lazily seeding the single settings row
    when the table is empty) is now wrapped in `db.transaction(...)` (cycle
    #35 fix) — `HomeScreen`'s `IndexedStack` keeps every top-level tab alive,
    so e.g. `TodayScreen` and `SettingsScreen` both call `getConfig()` around
    the same time on a fresh install; two concurrent un-transactioned calls
    could each see zero rows and each insert, leaving two `user_config` rows
    with no UNIQUE constraint to stop it, and `saveConfig`/`getConfig` then
    silently diverging on which one is authoritative. Same fix shape as the
    parent/child DAO transactions below (sqflite queues transactions on the
    same connection, so a second call's query always observes the first
    call's insert).
  - `week_template_dao.dart` — `WeekTemplateDao` (`getTemplates`,
    `insertTemplate`, `updateTemplate`, `deleteTemplate`)
  - `annual_event_dao.dart` — `AnnualEventDao` (`getEvents`, `insertEvent`,
    `updateEvent`, `deleteEvent`)
  - `objective_dao.dart` — `ObjectiveDao` (objectives, objective entries,
    and metrics CRUD, plus the transaction-wrapped
    `insertObjectiveWithIndicators`/`updateObjectiveWithIndicators` — see
    below)
  - `day_plan_dao.dart` — `DayPlanDao` (`getPlanForDate`, `savePlan`,
    `getRecentPlans`, `setBlockDone`, `getPlanDatesBetween` — the set of
    days in an inclusive range that have a saved plan, no blocks read;
    `getUnconfirmedPastBlocks` — the unconfirmed blocks of the 3 plan days
    before today, grouped by date, for the morning catch-up;
    `confirmPastBlock(blockId, BlockOutcome, reps:)` — answers one of
    those blocks done / partial / skipped and, in the same transaction,
    adds the full or entered reps (clamped 0..planned) to its indicator as
    practice on the block's own date; skipped adds nothing;
    `changePastBlock` — the same for a block already answered, moving its
    indicator by the difference)

  `WeekTemplateDao.insertTemplate`/`updateTemplate`,
  `AnnualEventDao.insertEvent`/`updateEvent`, and `DayPlanDao.savePlan`
  each wrap their parent-row write plus their delete-then-reinsert
  child-row loop in `db.transaction(...)` (cycle #19 fix) — they used to run
  as separate, un-transactioned statements, so an error or app kill
  mid-loop could leave the DB with the old child rows deleted and only some
  of the new ones written. `ObjectiveDao` was the one of the four
  parent/child DAOs cycle #19 missed; cycle #22 adds
  `insertObjectiveWithIndicators`/`updateObjectiveWithIndicators`, the same
  transaction-wrapped fix shape. `updateObjectiveWithIndicators` updates
  existing metrics **in place** (v14): they keep their ids, so
  `day_blocks.metric_id` stays valid, and their `start_date`, so pacing
  doesn't restart; `current`/`practice` are only written where the form
  says they changed (`IndicatorEdit`). Removed metrics are tombstoned and
  today's and later blocks are unlinked from them (as `deleteObjective`
  does).
  Logged reps (v14): every tick/untick inserts a `rep_log` row, and a
  metric's `current` is its `current_base` plus its live `rep_log` rows
  (`ObjectiveDao.recomputeCurrent`), so two devices' reps add up when they
  sync instead of one total overwriting the other. `current_base` changes
  only when the user sets the value by hand (`setIndicatorCurrent`, or the
  form's "Actual").
  `DayBlock.isDone`: `DayPlanDao.setBlockDone(blockId, done)` saves the
  flag and, for today's indicator blocks, the block's reps in one
  transaction, and only when the flag really changes (so the widget, a
  notification and the app can't count the same tick twice).
  `DayPlanDao.savePlan` keeps each block's `isDone`, so a replan saves its
  done blocks done in the same transaction as the rest of the plan, and
  returns each block with its real id. A plan also stores the template and
  instructions it was generated with (`template_id`, `user_prompt`) for
  "Adjust".
- `repository.dart` — `Repository`, a singleton (`Repository.instance`)
  that wires up `AppDatabase` and all five DAOs in one place. Prefer
  `Repository.instance.userConfig`, `Repository.instance.dayPlan`, etc.
  from call sites; inject individual DAOs directly only where that's more
  convenient (e.g. tests). It also exposes sync's two entry points,
  `changesSince(cursor, {localOnly})` and `applyRemoteChanges(changes)`
  (implemented in `daos/sync_dao.dart`, see "Change tracking" below).
- `change_tracker.dart` — `syncedTables` (the ten user-data tables, parents
  first, with their foreign keys and UNIQUE keys), `ChangeTracker` (this
  install's `device_id`, kept in `shared_preferences` as `sync_device_id`,
  and a monotonic clock for `updated_at`) and `SyncStamp`.

## Change tracking (v10)

Every table in `syncedTables` has `uid` (globally unique, UNIQUE index),
`updated_at` (epoch ms, indexed), `device_id` and `deleted` (tombstone).
`calendar_sync_events` is device-local and has none of them.

- **Every DAO write stamps them.** Get the tracker *outside* a transaction
  (`await ChangeTracker.instance.ready(d)`), then call `next()` inside it:
  sqflite runs one transaction at a time, so stamps follow commit order and
  a `changesSince` cursor never skips a write. `stamp.insert(row)` adds a
  fresh uid; `stamp.update(row)` keeps the uid and the `deleted` flag.
- **Nothing is hard-deleted.** Deletes and the delete-then-reinsert of
  child rows set `deleted = 1` (`stamp.tombstone`), and soft deletes don't
  cascade, so a parent's delete tombstones its children too. Every read
  filters `deleted = 0`. A deleted template is renamed `deleted:<uid>` to
  free its UNIQUE name; `savePlan` revives a tombstoned plan for its date.
- **The lazily seeded `user_config` row is stamped at time 0**
  (`ChangeTracker.seed()`), so a new device's defaults never beat the
  settings synced from another device.
- **`changesSince(cursor)`** returns `SyncChange`s (`table`, `uid`,
  `updatedAt`, `deviceId`, `deleted`, `data`) for rows with `updated_at >
  cursor`, oldest first. In `data`, foreign keys hold the parent's uid, not
  the local id. `localOnly: true` keeps only this device's writes (what to
  push). The server record id is `SyncChange.recordId` (`table:uid`).
- **`applyRemoteChanges(changes)`** merges in one transaction, parents
  first, last writer wins by `updatedAt` (tie: larger `deviceId`, as on the
  server). Applied rows keep the remote `updated_at`/`device_id`, and the
  local clock moves past them. A child whose parent isn't here is skipped. A
  new row clashing on a UNIQUE key (template name, plan date, the settings
  row) replaces the local one only if newer — the local row takes its uid
  and its children become tombstones.
- **`Repository.localWrites`** (`ChangeTracker.writes`) fires for every
  `next()` stamp, i.e. every DAO save and the tombstones a clash creates.
  It fires before the transaction commits; `SyncService` waits a few
  seconds (debounce) before pushing.

## Adding a new entity

1. Add its table to `AppDatabase._onCreate`.
2. Add a DAO in `daos/` following the existing pattern (constructor takes
   `AppDatabase`, methods call `await _appDb.db` per operation).
3. Wire it into `Repository`.

- **v4** adds `Objectives.sequential` (0/1, default 0) for step-by-step
  objectives. The step order is the metrics' insertion order:
  `ObjectiveDao.getObjectives` reads metrics `ORDER BY id`, and saving an
  objective re-inserts its metrics in the form's list order.
- **v5** adds `annual_events.slot` (TEXT, nullable): the `EventSlot` name
  (`morning`/`afternoon`/`evening`/`allDay`) of the part of the day the
  event takes, or null for none.
- **v9** adds the `calendar_sync_events` table (`target_date`,
  `calendar_id`, `event_id`): the 'DuaStella' calendar events written for
  each plan day (`daos/calendar_sync_event_dao.dart`,
  `Repository.instance.calendarSyncEvents`). Keyed by date because
  `savePlan` re-inserts blocks under new ids.
- **v10** adds the change-tracking columns (`uid`, `updated_at`,
  `device_id`, `deleted`) to every synced table, giving existing rows a
  random uid stamped now by this device (see "Change tracking").
- **v6** adds `annual_events.year` (INTEGER, nullable): the year of a
  one-off event (e.g. 2026-11-15), or null for an event that repeats every
  year.
