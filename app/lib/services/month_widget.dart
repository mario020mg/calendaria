import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../db/repository.dart';
import 'billing_service.dart';
import 'calendar_engine/time_utils.dart';

/// The Android "Month" home-screen widget (`MonthWidgetProvider.kt`): the
/// current month as a calendar, with a tick on every day whose Hoy plan had
/// all its goal blocks (the ones working on an indicator) marked done.
///
/// The app pushes, for each day of this month and the last one, whether its
/// goal blocks were all done (`done`) or not (`partial`), through the
/// `calendaria/widgets` method channel (`updateMonth`), like [TodayWidget]:
/// every saved plan, every block marked (un)done and every morning catch-up
/// answer (`DayPlanDao.confirmPastBlock`) calls [refresh]. Skipped blocks
/// and partial ones short of their reps leave a day `partial` (see
/// `DayPlanDao.getGoalBlockCountsBetween`). Days
/// without goal blocks aren't sent. The widget decides by the clock itself
/// that a past `partial` day was missed and which day is today, so a new day
/// (or month) shows without the app. Widgets are Premium: without it the
/// payload has no days and the widget only shows a "Premium" note.
/// Off until [start] ran (tests, desktop, web and iOS get nothing).
class MonthWidget {
  static final MonthWidget instance = MonthWidget();

  static const _channel = MethodChannel('calendaria/widgets');

  /// How long [refresh] waits for more changes before pushing, so a plan
  /// save followed by its done ticks is one update.
  static const _debounce = Duration(milliseconds: 300);

  bool _started = false;
  Timer? _pending;

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Pushes the month now and again whenever Premium changes. Called once
  /// from `main.dart`.
  void start() {
    if (_started || !_supported) return;
    _started = true;
    BillingService.instance.premium.addListener(refresh);
    refresh();
  }

  /// Pushes the month to the widget shortly (changes close together are
  /// sent once). Never throws.
  void refresh() {
    if (!_started) return;
    _pending?.cancel();
    _pending = Timer(_debounce, push);
  }

  /// Pushes the month now. Also used without [start] by the Today widget's
  /// "Done" button (`runTodayWidgetDone`). Never throws.
  Future<void> push() async {
    try {
      await Repository.instance.userConfig.getConfig();
      final today = TimeUtils.planDay(DateTime.now());
      // Last month too, so the first days of a month still show it right
      // until the app runs again.
      final from = DateTime(today.year, today.month - 1, 1);
      final to = DateTime(today.year, today.month + 1, 0);
      final counts =
          await Repository.instance.dayPlan.getGoalBlockCountsBetween(from, to);
      await _channel.invokeMethod<void>(
        'updateMonth',
        jsonEncode(
            payload(counts, premium: BillingService.instance.premium.value)),
      );
    } catch (e) {
      debugPrint('MonthWidget.push failed: $e');
    }
  }

  /// What the widget reads: whether it is unlocked, and `days` mapping each
  /// `yyyy-MM-dd` with goal blocks to `done` (all of them done) or
  /// `partial` (some left).
  static Map<String, Object?> payload(
    Map<String, ({int total, int done})> counts, {
    required bool premium,
  }) {
    return {
      'premium': premium,
      // Past midnight, the day before is still today until then (see
      // TodayWidget.payload).
      'nextDayUntil': TimeUtils.nextDayUntil,
      'days': {
        if (premium)
          for (final e in counts.entries)
            if (e.value.total > 0)
              e.key: e.value.done >= e.value.total ? 'done' : 'partial',
      },
    };
  }
}
