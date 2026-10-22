import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

bool _ready = false;

/// Sets sqflite's global [databaseFactory] to `sqflite_common_ffi_web`
/// (SQLite compiled to WASM, stored in the browser's IndexedDB). Needs
/// `web/sqlite3.wasm` and `web/sqflite_sw.js`, written by
/// `dart run sqflite_common_ffi_web:setup`. Must run before the first
/// database call; safe to call more than once.
void initDatabaseFactory() {
  if (_ready) return;
  _ready = true;
  databaseFactory = databaseFactoryFfiWeb;
}

/// On web the "path" is just the database's name in the browser storage.
Future<String> databasePath(String name) async => name;
