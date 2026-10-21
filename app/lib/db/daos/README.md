# lib/db/daos/

One DAO class per entity table, each constructed with an `AppDatabase`
(see [`../README.md`](../README.md)) and exposing `async` CRUD methods
that read/write `lib/models/` types via their `toMap()`/`fromMap()`.
None of these should be constructed directly outside `lib/db/repository.dart`
— go through `Repository.instance` from the rest of the app.

- `user_config_dao.dart` — `UserConfigDao`
- `week_template_dao.dart` — `WeekTemplateDao`
- `annual_event_dao.dart` — `AnnualEventDao`
- `objective_dao.dart` — `ObjectiveDao`
- `day_plan_dao.dart` — `DayPlanDao`
- `sync_dao.dart` — `SyncDao` and `SyncChange`: `changesSince` and
  `applyRemoteChanges`, reached through `Repository` (see "Change
  tracking" in [`../README.md`](../README.md)). Every other DAO here stamps
  `updated_at`/`device_id` on each write and soft-deletes (`deleted = 1`).
- `calendar_sync_event_dao.dart` — `CalendarSyncEventDao` (`eventsFor`,
  `replaceFor`: the 'DuaStella' event IDs written per plan day; `all` and
  `clear` for when the 'DuaStella' calendar is deleted)
