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
/// has them switched off ([setEnabled]). With gentle coach mode on
/// ([setCoachMode]) each block also gets a heads-up [headsUpLead] before it
/// starts ([headsUpId]) and a "still on it?" check-in with "Done" / "Move to
/// later" buttons when it should end ([stillOnItId]).
class PlanNotifications {
  static final PlanNotifications instance = PlanNotifications();

  static const _enabledKey = 'plan_notifications_enabled';
  static const _coachKey = 'plan_notifications_coach_mode';
  static const _channelId = 'plan_blocks';

  /// How long before a block the coach's heads-up arrives.
  static const headsUpLead = Duration(minutes: 5);

  /// Coach notifications get their own ids, derived from the block id so
  /// they never clash with its start reminder (whose id is the block id).
  /// Block ids stay far below this offset; Android ids are 32-bit.
  static const _coachIdOffset = 700000000;

  /// Id of the coach's heads-up before block [blockId].
  static int headsUpId(int blockId) => _coachIdOffset + blockId;

  /// Id of the coach's "still on it?" check-in at the end of block [blockId].
  static int stillOnItId(int blockId) => 2 * _coachIdOffset + blockId;

  /// Action buttons of the "still on it?" check-in (Android action ids and
  /// iOS action identifiers), and the iOS category that carries them.
  static const actionDone = 'coach_done';
  static const actionMoveLater = 'coach_move_later';
  static const stillOnItCategory = 'coach_still_on_it';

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
      final l = deviceL10n();
      await _plugin.initialize(
        settings: InitializationSettings(
          android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
            notificationCategories: [
              DarwinNotificationCategory(
                stillOnItCategory,
                actions: [
                  DarwinNotificationAction.plain(actionDone, l.notifActionDone),
                  DarwinNotificationAction.plain(
                    actionMoveLater,
                    l.notifActionMoveLater,
                    options: {DarwinNotificationActionOption.foreground},
                  ),
                ],
              ),
            ],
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

  /// Switches gentle coach mode on or off. Off cancels every pending coach
  /// notification (any day); on reschedules today's saved plan so its coach
  /// notifications appear.
  Future<void> setCoachMode(bool on) async {
    coachMode.value = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_coachKey, on);
    if (!_ready) return;
    try {
      if (!on) {
        for (final pending in await _plugin.pendingNotificationRequests()) {
          if (pending.id >= _coachIdOffset) {
            await _plugin.cancel(id: pending.id);
          }
        }
        return;
      }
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
      final mode = exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle;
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
      // The "still on it?" ping carries "Done" / "Move to later" buttons.
      final stillOnItDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          l.notifChannelName,
          channelDescription: l.notifChannelDescription,
          importance: Importance.high,
          priority: Priority.high,
          actions: [
            AndroidNotificationAction(actionDone, l.notifActionDone),
            AndroidNotificationAction(
              actionMoveLater,
              l.notifActionMoveLater,
              showsUserInterface: true,
            ),
          ],
        ),
        iOS: const DarwinNotificationDetails(
          categoryIdentifier: stillOnItCategory,
        ),
      );
      final now = tz.TZDateTime.now(tz.local);
      for (final b in plan.blocks) {
        final id = b.id;
        if (id == null || b.isFree || b.isDone) continue;
        final at = tz.TZDateTime(tz.local, plan.targetDate.year,
            plan.targetDate.month, plan.targetDate.day, b.start.hour, b.start.minute);
        final task =
            b.description.isEmpty ? l.notifDefaultTitle : b.description;
        if (at.isAfter(now)) {
          await _plugin.zonedSchedule(
            id: id,
            title: task,
            body: l.notifBody(_hm(b.start), _hm(b.end)),
            scheduledDate: at,
            notificationDetails: details,
            androidScheduleMode: mode,
            payload: day,
          );
        }
        if (!coachMode.value) continue;

        // Gentle coach: a heads-up 5 minutes before the block starts, so
        // getting going isn't a surprise.
        final headsUpAt = at.subtract(headsUpLead);
        if (headsUpAt.isAfter(now)) {
          await _plugin.zonedSchedule(
            id: headsUpId(id),
            title: l.notifHeadsUpTitle(task),
            body: '${_hm(b.start)}–${_hm(b.end)}',
            scheduledDate: headsUpAt,
            notificationDetails: details,
            androidScheduleMode: mode,
            payload: day,
          );
        }

        // ...and a "still on it?" check-in when it should end, also for a
        // block already under way. A block ending at or before its start
        // runs past midnight.
        var endAt = tz.TZDateTime(tz.local, plan.targetDate.year,
            plan.targetDate.month, plan.targetDate.day, b.end.hour, b.end.minute);
        if (!endAt.isAfter(at)) endAt = endAt.add(const Duration(days: 1));
        if (endAt.isAfter(now)) {
          await _plugin.zonedSchedule(
            id: stillOnItId(id),
            title: l.notifStillOnItTitle,
            body: task,
            scheduledDate: endAt,
            notificationDetails: stillOnItDetails,
            androidScheduleMode: mode,
            payload: day,
          );
        }
      }
    } catch (e) {
      debugPrint('PlanNotifications.schedulePlan failed: $e');
    }
  }

  /// Drops the reminder of a block that was marked done, with its coach
  /// heads-up and "still on it?" check-in.
  Future<void> cancelBlock(int blockId) async {
    if (!_ready) return;
    try {
      await _plugin.cancel(id: blockId);
      await _plugin.cancel(id: headsUpId(blockId));
      await _plugin.cancel(id: stillOnItId(blockId));
    } catch (e) {
      debugPrint('PlanNotifications.cancelBlock failed: $e');
    }
  }

  static String _dayKey(DateTime d) => d.toIso8601String().substring(0, 10);

  static String _hm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}
