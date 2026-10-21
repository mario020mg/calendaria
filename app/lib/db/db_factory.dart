// Picks the SQLite database factory for the platform. The FFI (desktop) and
// WASM (web) implementations can't be compiled for each other, so each lives
// in its own file behind a conditional import.
export 'db_factory_io.dart' if (dart.library.js_interop) 'db_factory_web.dart';
