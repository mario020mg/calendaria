import 'dart:async';
import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

/// The user-data tables that sync, parents before children. Each one has
/// the v10 change-tracking columns: `uid` (globally unique id), `updated_at`
/// (epoch ms of the last write), `device_id` (who made it) and `deleted`
/// (tombstone, 0/1). `calendar_sync_events` is device-local and not here.
const syncedTables = <SyncTable>[
  SyncTable('user_config', singleton: true),
  SyncTable('week_templates', naturalKey: 'name'),
  SyncTable('template_blocks', refs: {'template_id': 'week_templates'}),
  SyncTable('annual_events'),
  SyncTable('post_event_actions', refs: {'event_id': 'annual_events'}),
  SyncTable('Objectives'),
  SyncTable('Objective_entries', refs: {'Objective_id': 'Objectives'}),
  SyncTable('metrics', refs: {'Objective_id': 'Objectives'}),
  SyncTable('rep_log', refs: {'metric_id': 'metrics'}),
  SyncTable('day_plans',
      naturalKey: 'target_date',
      optionalRefs: {'template_id': 'week_templates'}),
  SyncTable('day_blocks',
      refs: {'plan_id': 'day_plans'}, optionalRefs: {'metric_id': 'metrics'}),
];

/// How one synced table is shaped for sync.
class SyncTable {
  const SyncTable(
    this.name, {
    this.refs = const {},
    this.optionalRefs = const {},
    this.naturalKey,
    this.singleton = false,
  });

  final String name;

  /// Integer foreign-key columns that must point at a live parent row
  /// (column → parent table). In a [SyncChange] they hold the parent's uid.
  final Map<String, String> refs;

  /// Like [refs], but a missing parent just leaves the column null.
  final Map<String, String> optionalRefs;

  /// A UNIQUE column other devices may fill with a different uid
  /// (`week_templates.name`, `day_plans.target_date`).
  final String? naturalKey;

  /// Only one live row per install (`user_config`).
  final bool singleton;
}

/// The change-tracking columns of one write.
class SyncStamp {
  const SyncStamp(this.updatedAt, this.deviceId);
  final int updatedAt;
  final String deviceId;

  Map<String, Object?> get columns =>
      {'updated_at': updatedAt, 'device_id': deviceId};

  /// [row] as a new record: a fresh uid plus this stamp.
  Map<String, Object?> insert(Map<String, Object?> row) =>
      {...row, 'uid': ChangeTracker.newUid(), ...columns, 'deleted': 0};

  /// [row] as an edit of an existing record (keeps its uid and its
  /// `deleted` flag).
  Map<String, Object?> update(Map<String, Object?> row) => {...row, ...columns};

  /// The columns that turn a row into a tombstone.
  Map<String, Object?> get tombstone =>
      {'updated_at': updatedAt, 'device_id': deviceId, 'deleted': 1};
}

/// This install's device id and a monotonic write clock for `updated_at`.
///
/// Call [ready] (async) before a write, then [next] for each stamp. [next]
/// is synchronous so it can run inside `db.transaction`: sqflite runs
/// transactions one at a time, so stamps are handed out in commit order and
/// a "changes since X" cursor never skips a write. The clock never goes
/// backwards, even if the system clock does or a remote change came from a
/// device whose clock is ahead (see [observe]).
class ChangeTracker {
  ChangeTracker._();
  static final ChangeTracker instance = ChangeTracker._();

  static const _deviceIdKey = 'sync_device_id';
  static const _uuid = Uuid();

  static String newUid() => _uuid.v4();

  String? _deviceId;
  int? _last;
  final _writes = StreamController<void>.broadcast();

  /// An event for every local write stamp handed out by [next] (DAO saves,
  /// and the tombstones `applyRemoteChanges` makes). It fires before the
  /// transaction commits, so listeners should wait a moment (SyncService
  /// debounces it) before reading the change back.
  Stream<void> get writes => _writes.stream;

  /// This install's id, made once and kept in `shared_preferences`. Not the
  /// billing install id: that one is sent to the server when signing in.
  Future<String> deviceId() async {
    if (_deviceId != null) return _deviceId!;
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_deviceIdKey);
    if (id == null || id.isEmpty) {
      id = newUid();
      await prefs.setString(_deviceIdKey, id);
    }
    return _deviceId = id;
  }

  /// Loads the device id and the newest `updated_at` in [db]. Must be called
  /// outside a transaction (it reads [db] directly).
  Future<ChangeTracker> ready(Database db) async {
    await deviceId();
    if (_last == null) {
      var last = 0;
      for (final t in syncedTables) {
        final rows =
            await db.rawQuery('SELECT MAX(updated_at) AS m FROM ${t.name}');
        final m = rows.first['m'] as int?;
        if (m != null) last = math.max(last, m);
      }
      _last ??= math.max(last, _floor);
    }
    return this;
  }

  /// A stamp for a local write. Needs [ready] first.
  SyncStamp next() {
    final now = DateTime.now().millisecondsSinceEpoch;
    _last = math.max(now, (_last ?? 0) + 1);
    if (_writes.hasListener) _writes.add(null);
    return SyncStamp(_last!, _deviceId!);
  }

  /// A stamp at time 0 for a row seeded with defaults (the first
  /// `user_config`): it loses to any real edit from another device, and
  /// `changesSince(0)` leaves it out until the user changes it.
  SyncStamp seed() => SyncStamp(0, _deviceId!);

  /// Moves the clock past a remote change's time, so a later local edit
  /// always wins over it under last-writer-wins.
  void observe(int updatedAt) {
    _last = math.max(_last ?? 0, updatedAt);
  }

  /// Makes the next [ready] read the newest `updated_at` from the database
  /// again. The home-screen widget's "Done" runs in a separate engine with
  /// its own clock; without this, a write here after one there could get
  /// an older stamp than it and be skipped by the sync push cursor. Called
  /// when the app comes back to the foreground and before each sync.
  void invalidate() {
    _floor = math.max(_floor, _last ?? 0);
    _last = null;
  }

  /// The highest stamp handed out before the last [invalidate]: the clock
  /// never goes below it, even for a write not committed yet.
  int _floor = 0;
}
