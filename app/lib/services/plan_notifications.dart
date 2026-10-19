import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';

/// "Time to …" reminders: one local notification when each block of a saved
/// day plan starts, so the phone says when to do what.
///
/// [schedulePlan] runs every time a plan is saved (`DayPlanDao.savePlan`)
/// and replaces that day's reminders; marking a block done cancels its own
/// ([cancelBlock]). A reminder's id is its block's id. Off until [init] ran
/// (tests and desktop builds simply get no reminders), and while the user
/// has them switched off ([setEnabled]).
class PlanNotifications {
  static final PlanNotifications instance = PlanNotifications();

  static const _enabledKey = 'plan_notifications_enabled';
  static const _coachKey = 'plan_notifications_coach_mode';
  static const _channelId = 'plan_blocks';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  /// Whether the user wants reminders (default on once allowed).
  final ValueNotifier<bool> enabled = ValueNotifier(true);

  /// Gentle coach mode (default off): extra heads-up and "still on it?"
  /// notifications around each block, for users who struggle to start.
  final ValueNotifier<bool> coachMode = ValueNotifier(false);

  /// Sets up the plugin and the local time zone. Safe to call once at start.
  Future<void> init() async {
    if (_ready) return;
    try {
      tzdata.initializeTimeZones();
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      );
      final prefs = await SharedPreferences.getInstance();
      enabled.value = prefs.getBool(_enabledKey) ?? true;
      coachMode.value = prefs.getBool(_coachKey) ?? false;
      _ready = true;
    } catch (e) {
      debugPrint('PlanNotifications.init failed: $e');
    }
  }

  /// Asks the system for permission to show notifications (Android 13+,
  /// iOS). Returns whether they are allowed.
  Future<bool> requestPermission() async {
    if (!_ready) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        final granted = await android.requestNotificationsPermission() ?? false;
        // Reminders right on time need exact alarms; without them Android
        // may deliver a few minutes late, which still works.
        if (granted && !(await android.canScheduleExactNotifications() ?? false)) {
          await android.requestExactAlarmsPermission();
        }
        return granted;
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return await ios.requestPermissions(
                alert: true, badge: true, sound: true) ??
            false;
      }
    } catch (e) {
      debugPrint('PlanNotifications.requestPermission failed: $e');
    }
    return false;
  }

  /// Whether notifications are already allowed, without asking the system
  /// (the introduction seen again shows it instead of asking).
  Future<bool> isAllowed() async {
    if (!_ready) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        return await android.areNotificationsEnabled() ?? false;
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return (await ios.checkPermissions())?.isEnabled ?? false;
      }
    } catch (e) {
      debugPrint('PlanNotifications.isAllowed failed: $e');
    }
    return false;
  }

  /// Switches reminders on or off; off also cancels the pending ones.
  Future<void> setEnabled(bool on) async {
    enabled.value = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, on);
    if (!_ready) return;
    if (on) {
      await requestPermission();
    } else {
      await _plugin.cancelAll();
    }
  }

  /// Switches gentle coach mode on or off and reschedules today's saved plan
  /// so its coach notifications appear or go away.
  Future<void> setCoachMode(bool on) async {
    coachMode.value = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_coachKey, on);
    if (!_ready) return;
    try {
      final plan =
          await Repository.instance.dayPlan.getPlanForDate(DateTime.now());
      if (plan != null) await schedulePlan(plan);
    } catch (e) {
      debugPrint('PlanNotifications.setCoachMode failed: $e');
    }
  }

  /// Replaces the reminders of [plan]'s day with one per block still ahead:
  /// not done, not free time, starting in the future.
  Future<void> schedulePlan(DayPlan plan) async {
    if (!_ready) return;
    try {
      final day = _dayKey(plan.targetDate);
      for (final pending in await _plugin.pendingNotificationRequests()) {
        if (pending.payload == day) await _plugin.cancel(id: pending.id);
      }
      if (!enabled.value) return;

      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final exact = await android?.canScheduleExactNotifications() ?? true;
      final l = deviceL10n();
      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          l.notifChannelName,
          channelDescription: l.notifChannelDescription,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      );
      final now = tz.TZDateTime.now(tz.local);
      for (final b in plan.blocks) {
        final id = b.id;
        if (id == null || b.isFree || b.isDone) continue;
        final at = tz.TZDateTime(tz.local, plan.targetDate.year,
            plan.targetDate.month, plan.targetDate.day, b.start.hour, b.start.minute);
        if (!at.isAfter(now)) continue;
        await _plugin.zonedSchedule(
          id: id,
          title: b.description.isEmpty ? l.notifDefaultTitle : b.description,
          body: l.notifBody(_hm(b.start), _hm(b.end)),
          scheduledDate: at,
          notificationDetails: details,
          androidScheduleMode: exact
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
          payload: day,
        );
      }
    } catch (e) {
      debugPrint('PlanNotifications.schedulePlan failed: $e');
    }
  }

  /// Drops the reminder of a block that was marked done.
  Future<void> cancelBlock(int blockId) async {
    if (!_ready) return;
    try {
      await _plugin.cancel(id: blockId);
    } catch (e) {
      debugPrint('PlanNotifications.cancelBlock failed: $e');
    }
  }

  static String _dayKey(DateTime d) => d.toIso8601String().substring(0, 10);

  static String _hm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}
