import 'dart:async';
import 'dart:convert';
import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TimeOfDay, WidgetsFlutterBinding;
import 'package:flutter/services.dart';

import '../db/app_database.dart';
import '../db/repository.dart';
import '../models/models.dart';
import 'billing_service.dart';
import 'block_done.dart';
import 'calendar_engine/goal_indicators.dart';
import 'calendar_engine/time_utils.dart';
import 'month_widget.dart';
import 'plan_notifications.dart';
import 'progress_widget.dart';

/// The Android "Today" home-screen widget (`TodayWidgetProvider.kt`): the
/// next blocks of today's plan with their times and a "now" marker.
///
/// The app pushes today's plan to the widget through the
/// `calendaria/widgets` method channel (`MainActivity.kt`): every saved plan
/// (`DayPlanDao.savePlan`) and every block marked (un)done
/// (`DayPlanDao.setBlockDone`) calls [refresh], which re-reads today's plan
/// from the database and sends it as JSON. The widget picks the next blocks
/// by the clock itself, so it stays right between pushes (it redraws every
/// 15 minutes). Widgets are Premium: without it the widget only shows a
/// "Premium" note that opens the app.
///
/// Tapping a block opens the app on it: the native side hands its id to
/// Dart, which publishes a [WidgetBlockRequest] on [openBlock] for
/// `HomeScreen` (shows Hoy) and `TodayScreen` (scrolls to and highlights
/// it). Off until [start] ran (tests, desktop, web and iOS get nothing).
///
/// The block going on now has a "Done" button that marks it done without
/// opening the app: see [runTodayWidgetDone].
class TodayWidget {
  static final TodayWidget instance = TodayWidget();

  static const _channel = MethodChannel('calendaria/widgets');

  /// How long [refresh] waits for more changes before pushing, so a plan
  /// save followed by its done ticks (see TodayScreen) is one update.
  static const _debounce = Duration(milliseconds: 300);

  bool _started = false;
  Timer? _pending;

  /// The latest block tapped on the widget. A new object each time.
  final ValueNotifier<WidgetBlockRequest?> openBlock = ValueNotifier(null);

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Listens to the widget's taps and to Premium changes, takes the block
  /// that launched the app (if any) and pushes today's plan. Called once
  /// from `main.dart`.
  Future<void> start() async {
    if (_started || !_supported) return;
    _started = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'openBlock') _open(call.arguments);
    });
    BillingService.instance.premium.addListener(refresh);
    try {
      _open(await _channel.invokeMethod<Object?>('takeLaunchBlock'));
    } catch (e) {
      debugPrint('TodayWidget.start: launch block failed: $e');
    }
    refresh();
  }

  void _open(Object? args) {
    if (args is! Map) return;
    final id = args['blockId'];
    final day = DateTime.tryParse('${args['day']}');
    if (id is! int || day == null) return;
    openBlock.value = WidgetBlockRequest(id, day);
  }

  /// Pushes today's plan to the widget shortly (changes close together are
  /// sent once). Never throws.
  void refresh() {
    if (!_started) return;
    _pending?.cancel();
    _pending = Timer(_debounce, _push);
  }

  Future<void> _push() async {
    try {
      // Until usable hours that run past midnight end, today's plan is the
      // day before's.
      await Repository.instance.userConfig.getConfig();
      final today = TimeUtils.planDay(DateTime.now());
      final plan = await Repository.instance.dayPlan.getPlanForDate(today);
      await _channel.invokeMethod<void>(
        'updateToday',
        jsonEncode(payload(
          plan,
          today: today,
          premium: BillingService.instance.premium.value,
          goalColors: await _goalColors(),
          metrics: await _metrics(),
        )),
      );
    } catch (e) {
      debugPrint('TodayWidget._push failed: $e');
    }
  }

  /// Each indicator's goal colour (ARGB, as Objective.color) by indicator
  /// id, so the widget can colour a block as Hoy does. Empty if the goals
  /// can't be read: the widget then uses its accent.
  Future<Map<int, int>> _goalColors() async {
    try {
      return {
        for (final o in await Repository.instance.objective.getObjectives())
          for (final m in o.metrics)
            if (m.id != null) m.id!: o.color,
      };
    } catch (e) {
      debugPrint('TodayWidget._goalColors failed: $e');
      return const {};
    }
  }

  /// Every indicator by id, so a block can be named by its task as Hoy
  /// does (GoalIndicators.blockTitle). Empty if the goals can't be read:
  /// the blocks then keep their saved text.
  Future<Map<int, Metric>> _metrics() async {
    try {
      return {
        for (final o in await Repository.instance.objective.getObjectives())
          for (final m in o.metrics)
            if (m.id != null) m.id!: m,
      };
    } catch (e) {
      debugPrint('TodayWidget._metrics failed: $e');
      return const {};
    }
  }

  /// What the widget reads: the day (`yyyy-MM-dd`), whether it is unlocked,
  /// the last clock minute that still belongs to it after midnight
  /// (`nextDayUntil`, -1 when the usable hours end before midnight; see
  /// TimeUtils.planDay), and the plan's blocks other than free time, in time
  /// order, as `{id, start, end, title, done, color}` with `start`/`end` in
  /// minutes from the day's midnight (past 1440 after it) and `color` the
  /// block's goal colour from [goalColors] (by its `metricId`), or null for
  /// a block with no goal. Only a plan for [today] counts; no plan gives no
  /// blocks.
  static Map<String, Object?> payload(DayPlan? plan,
      {required DateTime today,
      required bool premium,
      Map<int, int> goalColors = const {},
      Map<int, Metric> metrics = const {}}) {
    final day = today.toIso8601String().substring(0, 10);
    final blocks = premium &&
            plan != null &&
            plan.targetDate.toIso8601String().substring(0, 10) == day
        ? plan.blocks
        : const <DayBlock>[];
    int minuteOf(TimeOfDay t) => TimeUtils.planMinute(t);
    return {
      'day': day,
      'premium': premium,
      'nextDayUntil': TimeUtils.nextDayUntil,
      'blocks': [
        for (final b in blocks)
          if (!b.isFree && b.id != null)
            {
              'id': b.id,
              'start': minuteOf(b.start),
              'end': minuteOf(b.end),
              'title':
                  GoalIndicators.blockTitle(b.description, metrics[b.metricId]),
              'done': b.isDone,
              'color': b.metricId == null ? null : goalColors[b.metricId],
            },
      ],
    };
  }
}

/// The Today widget's "Done" button, without the UI. `WidgetBackground.kt`
/// runs it in a headless engine through the `todayWidgetDone` entry point
/// in main.dart, with [args] = the block id and its day (`yyyy-MM-dd`).
/// It marks the block done exactly as Hoy does ([markBlockDone]: reps
/// added, practice level and goal progress updated, reminders cancelled),
/// pushes the new plan to the widget and the goals' progress to the
/// Progress widgets ([ProgressWidget.push]), and then calls `finished` on the
/// channel so the native side can shut the engine down. Premium only, like
/// the widget's blocks; the native side always gets `finished`.
Future<void> runTodayWidgetDone(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  try {
    AppDatabase.initFactory();
    await BillingService.instance.load();
    final id = args.isNotEmpty ? int.tryParse(args[0]) : null;
    final day = args.length > 1 ? DateTime.tryParse(args[1]) : null;
    if (id != null && day != null && BillingService.instance.premium.value) {
      // So marking it done also cancels its reminders.
      await PlanNotifications.instance.init();
      await markBlockDone(id, day);
    }
    await TodayWidget.instance._push();
    // Its reps moved the goal: the Progress widgets too.
    await ProgressWidget.instance.push();
    // It may have been the day's last goal block: the Month widget's tick.
    await MonthWidget.instance.push();
  } catch (e) {
    debugPrint('runTodayWidgetDone failed: $e');
  } finally {
    try {
      await TodayWidget._channel.invokeMethod<void>('finished');
    } catch (e) {
      debugPrint('runTodayWidgetDone: finished failed: $e');
    }
  }
}

/// A block tapped on the Today widget: block [blockId] of [day]'s plan.
class WidgetBlockRequest {
  final int blockId;
  final DateTime day;

  /// Set once [TodayScreen] acted on it, so it isn't repeated.
  bool handled = false;

  WidgetBlockRequest(this.blockId, this.day);
}
