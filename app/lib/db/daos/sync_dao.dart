import 'package:sqflite/sqflite.dart';

import '../app_database.dart';
import '../change_tracker.dart';
import 'objective_dao.dart';

/// One changed row of a synced table, as it travels between devices.
///
/// [data] holds the row's own columns, without the local integer `id` and
/// the change-tracking columns. Foreign-key columns (see [SyncTable.refs])
/// hold the parent's uid instead of its local id, since ids differ per
/// device. A tombstone ([deleted]) still carries its last data.
class SyncChange {
  const SyncChange({
    required this.table,
    required this.uid,
    required this.updatedAt,
    required this.deviceId,
    required this.deleted,
    required this.data,
  });

  final String table;
  final String uid;
  final int updatedAt;
  final String deviceId;
  final bool deleted;
  final Map<String, Object?> data;

  /// The id the server stores it under (`table:uid`).
  String get recordId => '$table:$uid';

  Map<String, Object?> toJson() => {
        'table': table,
        'uid': uid,
        'updatedAt': updatedAt,
        'deviceId': deviceId,
        'deleted': deleted,
        'data': data,
      };

  factory SyncChange.fromJson(Map<String, dynamic> j) => SyncChange(
        table: j['table'] as String,
        uid: j['uid'] as String,
        updatedAt: (j['updatedAt'] as num).toInt(),
        deviceId: j['deviceId'] as String,
        deleted: j['deleted'] == true,
        data: Map<String, Object?>.from(j['data'] as Map),
      );
}

/// Reads local changes out of, and merges remote changes into, the synced
/// tables (see [syncedTables]). Go through `Repository.changesSince` /
/// `Repository.applyRemoteChanges`.
class SyncDao {
  SyncDao(this._appDb);
  final AppDatabase _appDb;

  static const _trackingColumns = {
    'id',
    'uid',
    'updated_at',
    'device_id',
    'deleted'
  };

  /// Every row (tombstones included) written after [cursor] (epoch ms,
  /// exclusive), oldest first. The next cursor is the last change's
  /// `updatedAt`. With [localOnly], only rows whose last writer is this
  /// device: what still needs uploading, leaving out remote changes that
  /// [applyRemoteChanges] stored with their own times.
  Future<List<SyncChange>> changesSince(int cursor,
      {bool localOnly = false}) async {
    final d = await _appDb.db;
    final deviceId = await ChangeTracker.instance.deviceId();
    final uids = <String, Map<int, String?>>{};
    Future<String?> uidOf(String table, Object? id) async {
      if (id is! int) return null;
      final cache = uids.putIfAbsent(table, () => {});
      if (cache.containsKey(id)) return cache[id];
      final rows = await d.query(table,
          columns: ['uid'], where: 'id = ?', whereArgs: [id]);
      return cache[id] = rows.isEmpty ? null : rows.first['uid'] as String?;
    }

    final changes = <SyncChange>[];
    for (final t in syncedTables) {
      final rows = await d.query(
        t.name,
        where:
            localOnly ? 'updated_at > ? AND device_id = ?' : 'updated_at > ?',
        whereArgs: [cursor, if (localOnly) deviceId],
        orderBy: 'updated_at ASC, id ASC',
      );
      for (final row in rows) {
        final uid = row['uid'] as String?;
        if (uid == null) continue;
        final data = <String, Object?>{};
        for (final e in row.entries) {
          if (_trackingColumns.contains(e.key)) continue;
          final parent = t.refs[e.key] ?? t.optionalRefs[e.key];
          data[e.key] = parent == null ? e.value : await uidOf(parent, e.value);
        }
        changes.add(SyncChange(
          table: t.name,
          uid: uid,
          updatedAt: row['updated_at'] as int,
          deviceId: (row['device_id'] as String?) ?? deviceId,
          deleted: row['deleted'] == 1,
          data: data,
        ));
      }
    }
    changes.sort((a, b) => a.updatedAt.compareTo(b.updatedAt));
    return changes;
  }

  /// Merges [changes] from other devices in one transaction, last writer
  /// wins: a change replaces the local row with the same uid only if its
  /// `updatedAt` is newer (ties go to the larger `deviceId`, as on the
  /// server). Parents are applied before children. A change whose required
  /// parent isn't here, or that names an unknown table, is skipped.
  ///
  /// A new row that clashes with a different local row on a UNIQUE key (a
  /// template name, a plan's date, the single settings row) is resolved the
  /// same way: if the remote one is newer the local row takes over its uid
  /// and fields and the local row's children become tombstones; otherwise
  /// the remote one is skipped (the other device adopts ours when it pulls).
  ///
  /// Returns how many changes were applied.
  Future<int> applyRemoteChanges(List<SyncChange> changes) async {
    if (changes.isEmpty) return 0;
    final d = await _appDb.db;
    final tracker = await ChangeTracker.instance.ready(d);
    final specs = {for (final t in syncedTables) t.name: t};
    final order = {
      for (var i = 0; i < syncedTables.length; i++) syncedTables[i].name: i
    };
    final columns = <String, Set<String>>{};
    for (final t in syncedTables) {
      final info = await d.rawQuery('PRAGMA table_info(${t.name})');
      columns[t.name] = {for (final c in info) c['name'] as String}
        ..removeAll(_trackingColumns);
    }
    final sorted = changes.where((c) => specs.containsKey(c.table)).toList()
      ..sort((a, b) {
        final byTable = order[a.table]!.compareTo(order[b.table]!);
        return byTable != 0 ? byTable : a.updatedAt.compareTo(b.updatedAt);
      });

    return d.transaction((txn) async {
      var applied = 0;
      // Metrics whose `current` must be worked out again: a remote metric
      // row brings the other device's cached total, and a remote rep_log
      // row is reps to add (see ObjectiveDao.recomputeCurrent).
      final touched = <int>{};
      for (final c in sorted) {
        tracker.observe(c.updatedAt);
        try {
          if (await _apply(
              txn, tracker, specs[c.table]!, columns[c.table]!, c)) {
            applied++;
            int? id;
            if (c.table == 'metrics') {
              id = await _localId(txn, 'metrics', c.uid);
            } else if (c.table == 'rep_log') {
              final rows = await txn.query('rep_log',
                  columns: ['metric_id'], where: 'uid = ?', whereArgs: [c.uid]);
              id = rows.isEmpty ? null : rows.first['metric_id'] as int?;
            }
            if (id != null) touched.add(id);
          }
        } on DatabaseException {
          // E.g. a NOT NULL column a change from an older app version lacks,
          // or a UNIQUE clash on an edit: skip that one change.
        }
      }
      for (final id in touched) {
        await ObjectiveDao.recomputeCurrent(txn, id);
      }
      return applied;
    });
  }

  Future<bool> _apply(Transaction txn, ChangeTracker tracker, SyncTable t,
      Set<String> known, SyncChange c) async {
    // The columns this install knows, with parent uids turned into local ids.
    final row = <String, Object?>{};
    for (final e in c.data.entries) {
      if (!known.contains(e.key)) continue;
      final parent = t.refs[e.key] ?? t.optionalRefs[e.key];
      if (parent == null) {
        row[e.key] = e.value;
        continue;
      }
      final value = e.value;
      final id = value is String ? await _localId(txn, parent, value) : null;
      if (id == null && t.refs.containsKey(e.key)) return false;
      row[e.key] = id;
    }
    final stamp = {
      'updated_at': c.updatedAt,
      'device_id': c.deviceId,
      'deleted': c.deleted ? 1 : 0,
    };

    final existing = await txn.query(t.name,
        columns: ['id', 'updated_at', 'device_id'],
        where: 'uid = ?',
        whereArgs: [c.uid]);
    if (existing.isNotEmpty) {
      if (!_isNewer(c, existing.first)) return false;
      await txn.update(t.name, {...row, ...stamp},
          where: 'id = ?', whereArgs: [existing.first['id']]);
      return true;
    }

    if (!c.deleted) {
      final clash = await _clash(txn, t, row);
      if (clash != null) {
        if (!_isNewer(c, clash)) return false;
        final s = tracker.next();
        for (final child in syncedTables) {
          for (final ref in child.refs.entries) {
            if (ref.value != t.name) continue;
            if (child.name == 'day_blocks') {
              // Two devices made a plan for the same day. Blocks already
              // done here stay (their reps are counted) and are stamped
              // again, so they upload under the plan's new uid; the rest
              // give way to the other device's plan.
              await txn.update(child.name, s.update({}),
                  where: '${ref.key} = ? AND deleted = 0 AND is_done = 1',
                  whereArgs: [clash['id']]);
              await txn.update(child.name, s.tombstone,
                  where: '${ref.key} = ? AND deleted = 0 AND is_done = 0',
                  whereArgs: [clash['id']]);
              continue;
            }
            await txn.update(child.name, s.tombstone,
                where: '${ref.key} = ? AND deleted = 0',
                whereArgs: [clash['id']]);
          }
        }
        await txn.update(t.name, {...row, 'uid': c.uid, ...stamp},
            where: 'id = ?', whereArgs: [clash['id']]);
        return true;
      }
    }

    await txn.insert(t.name, {...row, 'uid': c.uid, ...stamp});
    return true;
  }

  /// The local row a new remote row would collide with on [SyncTable]'s
  /// UNIQUE key, or null.
  Future<Map<String, Object?>?> _clash(
      Transaction txn, SyncTable t, Map<String, Object?> row) async {
    List<Map<String, Object?>> rows;
    const cols = ['id', 'updated_at', 'device_id'];
    if (t.singleton) {
      rows = await txn.query(t.name,
          columns: cols, where: 'deleted = 0', orderBy: 'id ASC', limit: 1);
    } else if (t.naturalKey != null && row[t.naturalKey] != null) {
      rows = await txn.query(t.name,
          columns: cols,
          where: '${t.naturalKey} = ?',
          whereArgs: [row[t.naturalKey]],
          limit: 1);
    } else {
      return null;
    }
    return rows.isEmpty ? null : rows.first;
  }

  Future<int?> _localId(Transaction txn, String table, String uid) async {
    final rows = await txn.query(table,
        columns: ['id'], where: 'uid = ?', whereArgs: [uid], limit: 1);
    return rows.isEmpty ? null : rows.first['id'] as int;
  }

  static bool _isNewer(SyncChange c, Map<String, Object?> local) {
    final at = (local['updated_at'] as int?) ?? 0;
    if (c.updatedAt != at) return c.updatedAt > at;
    return c.deviceId.compareTo((local['device_id'] as String?) ?? '') > 0;
  }
}
