import 'package:flutter/foundation.dart';

/// Which device features the current platform has. The same Flutter code
/// runs on Android, iOS, Windows, macOS, Linux and web; the plugins behind
/// these features only work on some of them, so their services check here
/// first and simply do nothing elsewhere.
///
/// Uses [kIsWeb] and [defaultTargetPlatform] (not `dart:io`'s `Platform`,
/// which throws on web).
class PlatformSupport {
  PlatformSupport._();

  static bool get isWeb => kIsWeb;

  /// Android or iOS: plain `sqflite`, notifications, device calendars.
  static bool get isMobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Windows, macOS or Linux: SQLite through `sqflite_common_ffi`.
  static bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  /// `flutter_local_notifications` plan reminders (set up for Android/iOS).
  static bool get notifications => isMobile;

  /// `device_calendar` read/write sync.
  static bool get deviceCalendar => isMobile;
}
