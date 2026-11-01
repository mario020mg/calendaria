import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../db/repository.dart';
import '../models/models.dart';
import 'billing_service.dart';
import 'calendar_engine/time_utils.dart';

/// The Android "Progress" home-screen widget (`ProgressWidgetProvider.kt`):
/// one goal's indicator progress (percentage and bar) and its reps due
/// today. Each widget shows the goal the user picked when adding it
/// (`ProgressWidgetConfigureActivity.kt`, stored per `appWidgetId` on the
/// native side).
///
/// The app pushes every goal's progress through the `calendaria/widgets`
/// method channel (`updateProgress`), like [TodayWidget]: logged reps
/// (`ObjectiveDao.addIndicatorProgress`), goal edits, saved plans and
/// blocks marked (un)done all call [refresh]. The goal picker lists the
/// goals from that same data. Widgets are Premium: without it the payload
/// has no goals and the widget only shows a "Premium" note.
/// Off until [start] ran (tests, desktop, web and iOS get nothing).
class ProgressWidget {
  static final ProgressWidget instance = ProgressWidget();

  static const _channel = MethodChannel('calendaria/widgets');

  /// How long [refresh] waits for more changes before pushing, so a block
  /// done followed by its reps is one update.
  static const _debounce = Duration(milliseconds: 300);

  bool _started = false;
  Timer? _pending;

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Pushes the goals now and again whenever Premium changes. Called once
  /// from `main.dart`.
  void start() {
    if (_started || !_supported) return;
    _started = true;
    BillingService.instance.premium.addListener(refresh);
    refresh();
  }

  /// Pushes every goal's progress to the widget shortly (changes close
  /// together are sent once). Never throws.
  void refresh() {
    if (!_started) return;
    _pending?.cancel();
    _pending = Timer(_debounce, push);
  }

  /// Pushes every goal's progress now. Also used without [start] by the
  /// Today widget's "Done" button (`runTodayWidgetDone`). Never throws.
  Future<void> push() async {
    try {
      final repo = Repository.instance;
      // Until usable hours that run past midnight end, today's reps are the
      // day before's plan's.
      await repo.userConfig.getConfig();
      final today = TimeUtils.planDay(DateTime.now());
      final goals = await repo.objective.getObjectives();
      final plan = await repo.dayPlan.getPlanForDate(today);
      await _channel.invokeMethod<void>(
        'updateProgress',
        jsonEncode(payload(
          goals,
          plan,
          today: today,
          premium: BillingService.instance.premium.value,
        )),
      );
    } catch (e) {
      debugPrint('ProgressWidget.push failed: $e');
    }
  }

  /// What the widget reads: the day (`yyyy-MM-dd`), whether it is unlocked,
  /// and the goals with indicators as `{id, name, pct, due, done}`: `pct`
  /// is the goal's progress (0–100, as on Objetivos), `due` the reps of its
  /// indicators in [today]'s plan and `done` how many of those are done.
  static Map<String, Object?> payload(
    List<Objective> goals,
    DayPlan? plan, {
    required DateTime today,
    required bool premium,
  }) {
    final day = today.toIso8601String().substring(0, 10);
    final blocks = plan != null &&
            plan.targetDate.toIso8601String().substring(0, 10) == day
        ? plan.blocks
        : const <DayBlock>[];
    return {
      'day': day,
      'premium': premium,
      // Past midnight, [day] is still today until then (see TodayWidget).
      'nextDayUntil': TimeUtils.nextDayUntil,
      'goals': [
        if (premium)
          for (final g in goals)
            if (g.id != null && g.metrics.isNotEmpty)
              _goal(g, blocks),
      ],
    };
  }

  static Map<String, Object?> _goal(Objective g, List<DayBlock> blocks) {
    final ids = {for (final m in g.metrics) m.id};
    var due = 0.0;
    var done = 0.0;
    for (final b in blocks) {
      final reps = b.reps;
      if (b.metricId == null || reps == null || !ids.contains(b.metricId)) {
        continue;
      }
      due += reps;
      if (b.isDone) done += reps;
    }
    return {
      'id': g.id,
      'name': g.name,
      'pct': (g.progressPct * 100).round(),
      'due': _reps(due),
      'done': _reps(done),
    };
  }

  /// Reps as the widget prints them: whole numbers without decimals.
  static String _reps(double r) =>
      r == r.roundToDouble() ? r.round().toString() : r.toStringAsFixed(1);
}
