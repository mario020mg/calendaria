import 'dart:io' show Platform;

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

bool _ready = false;

/// Sets sqflite's global [databaseFactory] for this platform: the plugin's
/// own on Android/iOS, `sqflite_common_ffi` on Windows/macOS/Linux. Must run
/// before the first database call; safe to call more than once.
void initDatabaseFactory() {
  if (_ready) return;
  _ready = true;
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
}

/// Where the database file `name` lives. On desktop it goes in the app's
/// support directory (FFI's default is relative to the working directory).
Future<String> databasePath(String name) async {
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    return join(dir.path, name);
  }
  return join(await getDatabasesPath(), name);
}
