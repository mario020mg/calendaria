import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/daos/annual_event_dao.dart';
import '../db/daos/day_plan_dao.dart';
import '../db/daos/objective_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/calendar_engine/objective_pacing.dart';

/// "Próximos meses": the current month and the next two, each as a month
/// grid that marks the days with an annual event, the days that already
/// have a saved plan and, with a ⭐, the day each indicator would finish
/// all its reps (ObjectivePacing.projectFinishDates), followed by that
/// month's events and finishes. Tapping a day from today onwards pops this
/// screen with that day (a date-only `DateTime`).
class UpcomingMonthsScreen extends StatefulWidget {
  const UpcomingMonthsScreen({
    super.key,
    required this.today,
    this.selectedDate,
    this.monthCount = 3,
    this.dayPlanDao,
    this.annualEventDao,
    this.objectiveDao,
  });

  /// The real current day; earlier days can't be picked.
  final DateTime today;

  /// The day Hoy is showing, highlighted in the grid.
  final DateTime? selectedDate;
  final int monthCount;
  final DayPlanDao? dayPlanDao;
  final AnnualEventDao? annualEventDao;
  final ObjectiveDao? objectiveDao;

  @override
  State<UpcomingMonthsScreen> createState() => _UpcomingMonthsScreenState();
}

class _UpcomingMonthsScreenState extends State<UpcomingMonthsScreen> {
  late final DayPlanDao _dayPlanDao;
  late final AnnualEventDao _annualEventDao;
  late final ObjectiveDao _objectiveDao;
  late final DateTime _today;
  late final List<DateTime> _months;

  bool _loading = true;
  Set<DateTime> _planDates = {};

  /// Events keyed by the date-only day they fall on inside the shown range.
  Map<DateTime, List<AnnualEvent>> _eventsByDay = {};

  /// Indicator names keyed by the day they'd finish all their reps.
  Map<DateTime, List<String>> _finishesByDay = {};

  @override
  void initState() {
    super.initState();
    _dayPlanDao = widget.dayPlanDao ?? Repository.instance.dayPlan;
    _annualEventDao = widget.annualEventDao ?? Repository.instance.annualEvent;
    _objectiveDao = widget.objectiveDao ?? Repository.instance.objective;
    _today = DateUtils.dateOnly(widget.today);
    _months = [
      for (var i = 0; i < widget.monthCount; i++)
        DateTime(_today.year, _today.month + i),
    ];
    _load();
  }

  Future<void> _load() async {
    final first = _months.first;
    final last = DateTime(_months.last.year, _months.last.month + 1, 0);
    try {
      final results = await Future.wait([
        _dayPlanDao.getPlanDatesBetween(first, last),
        _annualEventDao.getEvents(),
      ]);
      final planDates = results[0] as Set<DateTime>;
      final events = results[1] as List<AnnualEvent>;
      final byDay = <DateTime, List<AnnualEvent>>{};
      for (final month in _months) {
        for (final e in events) {
          if (e.month != month.month) continue;
          if (e.year != null && e.year != month.year) continue;
          final date = e.dateForYear(month.year);
          (byDay[date] ??= []).add(e);
        }
      }
      for (final list in byDay.values) {
        list.sort((a, b) => a.name.compareTo(b.name));
      }
      // The ⭐ days are extra information: if they can't be worked out, the
      // calendar still shows without them.
      final finishes = <DateTime, List<String>>{};
      try {
        final objectives = await _objectiveDao.getObjectives();
        final names = {
          for (final o in objectives)
            for (final m in o.metrics)
              if (m.id != null) m.id!: m.name,
        };
        ObjectivePacing.projectFinishDates(objectives, _today)
            .forEach((id, day) {
          if (day.isAfter(last)) return;
          (finishes[day] ??= []).add(names[id] ?? '');
        });
      } catch (e) {
        debugPrint('UpcomingMonthsScreen finish dates failed: $e');
      }
      if (!mounted) return;
      setState(() {
        _planDates = planDates.map(DateUtils.dateOnly).toSet();
        _eventsByDay = byDay;
        _finishesByDay = finishes;
        _loading = false;
      });
    } catch (e) {
      debugPrint('UpcomingMonthsScreen._load failed: $e');
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.upcomingLoadError)),
      );
    }
  }

  void _pick(DateTime day) {
    if (day.isBefore(_today)) return;
    Navigator.pop(context, day);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E16),
        elevation: 0,
        title: Text(context.l10n.upcomingTitle),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                const _Legend(),
                for (final month in _months) ...[
                  const SizedBox(height: 16),
                  _MonthSection(
                    month: month,
                    today: _today,
                    selectedDate: widget.selectedDate == null
                        ? null
                        : DateUtils.dateOnly(widget.selectedDate!),
                    planDates: _planDates,
                    eventsByDay: _eventsByDay,
                    finishesByDay: _finishesByDay,
                    onPick: _pick,
                  ),
                ],
              ],
            ),
    );
  }
}

// ── Legend ────────────────────────────────────────────────────────────────────

const _eventColor = Color(0xFFF59E0B);
const _planColor = Color(0xFF7C6AF7);
const _finishColor = Color(0xFFFFD54F);

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final style = Theme.of(context).textTheme.bodySmall;
    return Wrap(spacing: 16, runSpacing: 4, children: [
      Row(mainAxisSize: MainAxisSize.min, children: [
        const _Dot(color: _eventColor),
        const SizedBox(width: 6),
        Text(l.upcomingLegendEvent, style: style),
      ]),
      Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.check_circle, size: 12, color: _planColor),
        const SizedBox(width: 6),
        Text(l.upcomingLegendPlan, style: style),
      ]),
      Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.star, size: 12, color: _finishColor),
        const SizedBox(width: 6),
        Text(l.upcomingLegendFinish, style: style),
      ]),
    ]);
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// ── Month ─────────────────────────────────────────────────────────────────────

class _MonthSection extends StatelessWidget {
  const _MonthSection({
    required this.month,
    required this.today,
    required this.selectedDate,
    required this.planDates,
    required this.eventsByDay,
    this.finishesByDay = const {},
    required this.onPick,
  });

  final DateTime month;
  final DateTime today;
  final DateTime? selectedDate;
  final Set<DateTime> planDates;
  final Map<DateTime, List<AnnualEvent>> eventsByDay;
  final Map<DateTime, List<String>> finishesByDay;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    // Monday-first grid: blank cells before the 1st.
    final leading = DateTime(month.year, month.month, 1).weekday - 1;
    final l = context.l10n;
    final dateLocale = context.dateLocale;
    final title = DateFormat.yMMMM(dateLocale).format(month);

    final monthEvents = [
      for (var d = 1; d <= daysInMonth; d++)
        for (final e in eventsByDay[DateTime(month.year, month.month, d)] ??
            const <AnnualEvent>[])
          (DateTime(month.year, month.month, d), e),
    ];
    final monthFinishes = [
      for (var d = 1; d <= daysInMonth; d++)
        for (final name
            in finishesByDay[DateTime(month.year, month.month, d)] ??
                const <String>[])
          (DateTime(month.year, month.month, d), name),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title[0].toUpperCase() + title.substring(1),
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Row(children: [
          for (var dow = 0; dow < 7; dow++)
            Expanded(
              child: Center(
                child: Text(weekdayShort(context, dow),
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ),
            ),
        ]),
        const SizedBox(height: 4),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1,
          children: [
            for (var i = 0; i < leading; i++) const SizedBox.shrink(),
            for (var d = 1; d <= daysInMonth; d++)
              _DayCell(
                day: DateTime(month.year, month.month, d),
                today: today,
                selected: selectedDate != null &&
                    DateUtils.isSameDay(
                        selectedDate, DateTime(month.year, month.month, d)),
                hasPlan:
                    planDates.contains(DateTime(month.year, month.month, d)),
                hasEvent: eventsByDay
                    .containsKey(DateTime(month.year, month.month, d)),
                hasFinish: finishesByDay
                    .containsKey(DateTime(month.year, month.month, d)),
                onPick: onPick,
              ),
          ],
        ),
        for (final (date, name) in monthFinishes)
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: const SizedBox(
              width: 32,
              child: Center(
                  child: Icon(Icons.star, size: 18, color: _finishColor)),
            ),
            title: Text(name),
            subtitle: Text(l.upcomingFinishesOn(
                DateFormat.MMMEd(dateLocale).format(date))),
            onTap: () => onPick(date),
          ),
        if (monthEvents.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(l.upcomingNoEvents,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          )
        else
          for (final (date, e) in monthEvents)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              enabled: !date.isBefore(today),
              leading: SizedBox(
                width: 32,
                child: Center(
                  child: Text('${date.day}',
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, color: _eventColor)),
                ),
              ),
              title: Text(e.name),
              subtitle: Text(DateFormat.EEEE(dateLocale).format(date)),
              trailing: planDates.contains(date)
                  ? const Icon(Icons.check_circle, size: 16, color: _planColor)
                  : null,
              onTap: () => onPick(date),
            ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.today,
    required this.selected,
    required this.hasPlan,
    required this.hasEvent,
    this.hasFinish = false,
    required this.onPick,
  });

  final DateTime day;
  final DateTime today;
  final bool selected;
  final bool hasPlan;
  final bool hasEvent;

  /// An indicator would finish all its reps that day (⭐).
  final bool hasFinish;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final past = day.isBefore(today);
    final isToday = DateUtils.isSameDay(day, today);

    return InkWell(
      onTap: past ? null : () => onPick(day),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: selected ? _planColor.withAlpha(60) : null,
          borderRadius: BorderRadius.circular(8),
          border: isToday ? Border.all(color: _planColor, width: 1) : null,
        ),
        child: Stack(children: [
          Center(
            child: Text(
              '${day.day}',
              style: TextStyle(
                fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
                color: past
                    ? colorScheme.onSurface.withAlpha(70)
                    : colorScheme.onSurface,
              ),
            ),
          ),
          if (hasPlan)
            const Positioned(
              top: 2,
              right: 2,
              child: Icon(Icons.check_circle, size: 10, color: _planColor),
            ),
          if (hasFinish)
            const Positioned(
              top: 1,
              left: 2,
              child: Icon(Icons.star, size: 12, color: _finishColor),
            ),
          if (hasEvent)
            const Positioned(
              bottom: 4,
              left: 0,
              right: 0,
              child: Center(child: _Dot(color: _eventColor)),
            ),
        ]),
      ),
    );
  }
}
