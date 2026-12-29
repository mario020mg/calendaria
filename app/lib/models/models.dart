// ignore_for_file: non_constant_identifier_names
// `ObjectiveEntry.ObjectiveId`/`Metric.ObjectiveId` deliberately mirror the
// `Objective_id` SQL column name (see this file's own top-of-README note in
// lib/models/README.md on field names occasionally mirroring column casing)
// rather than being renamed to idiomatic Dart casing -- suppressed here
// (cycle #38) instead of silently tolerating the 6 resulting
// `non_constant_identifier_names` analyzer infos forever, which could mask a
// genuinely new, unrelated miscased identifier added to this file later.
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';

// ── Enums ──────────────────────────────────────────────────────────────────

enum ActivationLevel {
  recovery(0.05, 0.20, 'Día de recuperación'),
  soft(0.29, 0.34, 'Ritmo suave'),
  normal(0.47, 0.55, 'Día normal'),
  intense(0.70, 0.75, 'Día intenso'),
  sprint(0.9, 1, 'Modo sprint');

  final double min;
  final double max;
  final String label;

  const ActivationLevel(this.min, this.max, this.label);
}

enum ActionType {
  work('Trabajo', '💼', Color(0xFF7C6AF7)),
  meeting('Reunión', '🤝', Color(0xFF60A5FA)),
  exercise('Ejercicio', '🏃', Color(0xFF34D399)),
  meal('Comida', '🍽️', Color(0xFFFBBF24)),
  learning('Aprendizaje', '📚', Color(0xFFA78BFA)),
  admin('Admin', '📋', Color(0xFF94A3B8)),
  creative('Creativo', '🎨', Color(0xFFF472B6)),
  rest('Descanso', '😌', Color(0xFF64748B)),
  free('Libre', '☁️', Color(0xFF374151)),
  commute('Trayecto', '🚇', Color(0xFFFB923C)),
  personal('Personal', '🧍', Color(0xFFE879F9));

  final String label;
  final String icon;
  final Color color;

  const ActionType(this.label, this.icon, this.color);

  static ActionType fromString(String s) => ActionType.values
      .firstWhere((e) => e.name == s, orElse: () => ActionType.work);
}

enum AIProvider {
  anthropic,
  openai,
}

/// Which AI the app uses, picked in the introduction and in Settings → AI
/// (saved in `shared_preferences` as `ai_mode`, see `AiService.getAiMode`).
enum AiMode {
  /// DuaStella's AI, through our server (`POST /api/ai`): needs an account
  /// and Premium.
  duastella,

  /// The user's own Anthropic/OpenAI key, kept only on the device.
  ownKey,

  /// No AI: plans are made by rules; AI features ask to pick one.
  none,
}

// Cycle #54: the one place the per-provider default model ids live. Update
// these (not literals elsewhere) when a provider retires a model.
const kDefaultAnthropicModel = 'claude-sonnet-5-5';
const kDefaultOpenAiModel = 'gpt-4o';

/// The model id to use for [provider] when the user hasn't picked one.
String defaultModelFor(AIProvider provider) => switch (provider) {
      AIProvider.anthropic => kDefaultAnthropicModel,
      AIProvider.openai => kDefaultOpenAiModel,
    };

// ── UserConfig ─────────────────────────────────────────────────────────────

class UserConfig {
  final int? id;

  /// When the user gets up and goes to bed. The plannable window
  /// ([usableStart]–[usableEnd]) must sit inside it; a [bedTime] at or
  /// before [wakeTime] means after midnight.
  final TimeOfDay wakeTime;
  final TimeOfDay bedTime;
  final TimeOfDay usableStart;
  final TimeOfDay usableEnd;
  final int maxContextSwitches;
  final ActivationLevel defaultActivation;
  final int transitionBufferMinutes;
  final TimeOfDay energyPeakStart;
  final TimeOfDay energyPeakEnd;
  final TimeOfDay energyValleyStart;
  final TimeOfDay energyValleyEnd;
  final AIProvider aiProvider;
  final String aiModel;

  /// New plans try to repeat the last similar day: each indicator stays at
  /// the time it had then (see `DayPlanDao.getSameDayReference`).
  final bool sameDayEveryDay;

  const UserConfig({
    this.id,
    this.wakeTime = const TimeOfDay(hour: 7, minute: 0),
    this.bedTime = const TimeOfDay(hour: 23, minute: 0),
    this.usableStart = const TimeOfDay(hour: 7, minute: 0),
    this.usableEnd = const TimeOfDay(hour: 23, minute: 0),
    this.maxContextSwitches = 8,
    this.defaultActivation = ActivationLevel.normal,
    this.transitionBufferMinutes = 10,
    this.energyPeakStart = const TimeOfDay(hour: 9, minute: 0),
    this.energyPeakEnd = const TimeOfDay(hour: 12, minute: 0),
    this.energyValleyStart = const TimeOfDay(hour: 15, minute: 0),
    this.energyValleyEnd = const TimeOfDay(hour: 16, minute: 30),
    this.aiProvider = AIProvider.anthropic,
    // FIX (cycle #37): 'claude-opus-4-5' is a retired model id -- every
    // fresh install started from this default, before the user ever visits
    // AiSettingsScreen, so AnthropicProvider.complete sent it as the `model`
    // field on every request and got a non-200 error back, with
    // AiService.describeError showing a generic "(código 4xx)" message that
    // gave no hint the real cause was a stale default rather than user
    // error. See ai_settings_screen.dart's matching _onProviderChanged fix.
    // Cycle #54: must stay equal to defaultModelFor(aiProvider's default).
    this.aiModel = kDefaultAnthropicModel,
    this.sameDayEveryDay = false,
  });

  UserConfig copyWith({
    int? id,
    TimeOfDay? wakeTime,
    TimeOfDay? bedTime,
    TimeOfDay? usableStart,
    TimeOfDay? usableEnd,
    int? maxContextSwitches,
    ActivationLevel? defaultActivation,
    int? transitionBufferMinutes,
    TimeOfDay? energyPeakStart,
    TimeOfDay? energyPeakEnd,
    TimeOfDay? energyValleyStart,
    TimeOfDay? energyValleyEnd,
    AIProvider? aiProvider,
    String? aiModel,
    bool? sameDayEveryDay,
  }) {
    return UserConfig(
      id: id ?? this.id,
      wakeTime: wakeTime ?? this.wakeTime,
      bedTime: bedTime ?? this.bedTime,
      usableStart: usableStart ?? this.usableStart,
      usableEnd: usableEnd ?? this.usableEnd,
      maxContextSwitches: maxContextSwitches ?? this.maxContextSwitches,
      defaultActivation: defaultActivation ?? this.defaultActivation,
      transitionBufferMinutes:
          transitionBufferMinutes ?? this.transitionBufferMinutes,
      energyPeakStart: energyPeakStart ?? this.energyPeakStart,
      energyPeakEnd: energyPeakEnd ?? this.energyPeakEnd,
      energyValleyStart: energyValleyStart ?? this.energyValleyStart,
      energyValleyEnd: energyValleyEnd ?? this.energyValleyEnd,
      aiProvider: aiProvider ?? this.aiProvider,
      aiModel: aiModel ?? this.aiModel,
      sameDayEveryDay: sameDayEveryDay ?? this.sameDayEveryDay,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'wake_time': _timeToStr(wakeTime),
        'bed_time': _timeToStr(bedTime),
        'usable_start': _timeToStr(usableStart),
        'usable_end': _timeToStr(usableEnd),
        'max_context_switches': maxContextSwitches,
        'default_activation': defaultActivation.name,
        'transition_buffer_minutes': transitionBufferMinutes,
        'energy_peak_start': _timeToStr(energyPeakStart),
        'energy_peak_end': _timeToStr(energyPeakEnd),
        'energy_valley_start': _timeToStr(energyValleyStart),
        'energy_valley_end': _timeToStr(energyValleyEnd),
        'ai_provider': aiProvider.name,
        'ai_model': aiModel,
        'same_day_every_day': sameDayEveryDay ? 1 : 0,
      };

  factory UserConfig.fromMap(Map<String, dynamic> m) {
    final usableStart = _strToTime(m['usable_start']);
    final usableEnd = _strToTime(m['usable_end']);
    return UserConfig(
      id: m['id'],
      // Rows saved before v8 have no wake/bed time: the usable window was the
      // whole day then, so it stands in for both.
      wakeTime:
          m['wake_time'] == null ? usableStart : _strToTime(m['wake_time']),
      bedTime: m['bed_time'] == null ? usableEnd : _strToTime(m['bed_time']),
      usableStart: usableStart,
      usableEnd: usableEnd,
      maxContextSwitches: m['max_context_switches'],
      defaultActivation: ActivationLevel.values.byName(m['default_activation']),
      transitionBufferMinutes: m['transition_buffer_minutes'],
      energyPeakStart: _strToTime(m['energy_peak_start']),
      energyPeakEnd: _strToTime(m['energy_peak_end']),
      energyValleyStart: _strToTime(m['energy_valley_start']),
      energyValleyEnd: _strToTime(m['energy_valley_end']),
      aiProvider: AIProvider.values.byName(m['ai_provider']),
      aiModel: m['ai_model'],
      sameDayEveryDay: m['same_day_every_day'] == 1,
    );
  }
}

// ── TemplateBlock ──────────────────────────────────────────────────────────

class TemplateBlock {
  final int? id;
  final int templateId;
  final int dayOfWeek;
  final TimeOfDay start;
  final TimeOfDay end;
  final ActionType action;
  final String description;
  final int priority;
  final bool isFree;

  const TemplateBlock({
    this.id,
    required this.templateId,
    required this.dayOfWeek,
    required this.start,
    required this.end,
    required this.action,
    this.description = '',
    this.priority = 2,
    this.isFree = false,
  });

  int get durationMinutes => _timeDiff(start, end);

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'template_id': templateId,
        'day_of_week': dayOfWeek,
        'start': _timeToStr(start),
        'end': _timeToStr(end),
        'action': action.name,
        'description': description,
        'priority': priority,
        'is_free': isFree ? 1 : 0,
      };

  factory TemplateBlock.fromMap(Map<String, dynamic> m) {
    return TemplateBlock(
      id: m['id'],
      templateId: m['template_id'],
      dayOfWeek: m['day_of_week'],
      start: _strToTime(m['start']),
      end: _strToTime(m['end']),
      action: ActionType.fromString(m['action']),
      description: m['description'] ?? '',
      priority: m['priority'],
      isFree: m['is_free'] == 1,
    );
  }
}

// ── WeekTemplate ───────────────────────────────────────────────────────────

class WeekTemplate {
  final int? id;
  final String name;
  final List<TemplateBlock> blocks;

  const WeekTemplate({
    this.id,
    required this.name,
    this.blocks = const [],
  });

  List<TemplateBlock> blocksForDay(int dow) => blocks
      .where((b) => b.dayOfWeek == dow)
      .toList()
    ..sort((a, b) => _timeDiff(const TimeOfDay(hour: 0, minute: 0), a.start)
        .compareTo(_timeDiff(const TimeOfDay(hour: 0, minute: 0), b.start)));

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'name': name,
      };

  factory WeekTemplate.fromMap(Map<String, dynamic> m) {
    return WeekTemplate(id: m['id'], name: m['name']);
  }
}

// ── ObjectiveEntry ────────────────────────────────────────────────────────────

class ObjectiveEntry {
  final int? id;
  final int ObjectiveId;
  final DateTime date;
  final double value;
  final String note;

  const ObjectiveEntry({
    this.id,
    required this.ObjectiveId,
    required this.date,
    required this.value,
    this.note = '',
  });

  ObjectiveEntry copyWith({
    int? id,
    int? ObjectiveId,
    DateTime? date,
    double? value,
    String? note,
  }) {
    return ObjectiveEntry(
      id: id ?? this.id,
      ObjectiveId: ObjectiveId ?? this.ObjectiveId,
      date: date ?? this.date,
      value: value ?? this.value,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'Objective_id': ObjectiveId,
        'date': date.toIso8601String().substring(0, 10),
        'value': value,
        'note': note,
      };

  factory ObjectiveEntry.fromMap(Map<String, dynamic> m) {
    return ObjectiveEntry(
      id: m['id'],
      ObjectiveId: m['Objective_id'],
      date: DateTime.parse(m['date']),
      value: (m['value'] as num).toDouble(), // 🛠️ Corrección num a double
      note: m['note'] ?? '',
    );
  }
}

// ── Indicator ──────────────────────────────────────────────────────────────

/// A step on an indicator's branch of the goal tree: what the user has
/// learnt or achieved once the indicator reaches [at] units ("Sabes los 100
/// verbos irregulares" at 100). Reached by the indicator's own progress,
/// never ticked by hand.
class Milestone {
  final double at;
  final String title;

  const Milestone({required this.at, required this.title});

  bool reachedBy(double current) => current >= at;

  Milestone scaled(double factor) =>
      Milestone(at: (at * factor).ceilToDouble(), title: title);

  Map<String, dynamic> toJson() => {'at': at, 'title': title};

  /// Null when [j] isn't a usable milestone (no title, or no positive
  /// number in `at`).
  static Milestone? tryParse(Object? j) {
    if (j is! Map) return null;
    final at = j['at'];
    final value = at is num ? at.toDouble() : double.tryParse('$at');
    final title = j['title']?.toString().trim() ?? '';
    if (value == null || value <= 0 || title.isEmpty) return null;
    return Milestone(at: value, title: title);
  }

  /// Parses a list (or its JSON text), keeping those within [target] when
  /// given, sorted by [at], without repeated [at] values.
  static List<Milestone> listFrom(Object? raw, {double? target}) {
    Object? list = raw;
    if (raw is String) {
      if (raw.isEmpty) return const [];
      try {
        list = jsonDecode(raw);
      } on FormatException {
        return const [];
      }
    }
    if (list is! List) return const [];
    final out = <Milestone>[];
    for (final j in list) {
      final m = tryParse(j);
      if (m == null || (target != null && m.at > target)) continue;
      if (out.any((o) => o.at == m.at)) continue;
      out.add(m);
    }
    out.sort((a, b) => a.at.compareTo(b.at));
    return out;
  }

  /// The JSON text stored in `metrics.milestones`; null for none.
  static String? encode(List<Milestone> list) =>
      list.isEmpty ? null : jsonEncode([for (final m in list) m.toJson()]);
}

class Metric {
  final int? id;
  final int ObjectiveId;
  final String name;
  final String unit;
  final String actionDescription;
  final double target;
  final double current;
  final DateTime startDate;
  final DateTime deadline;
  final double timePerAction;

  /// Most reps one day may hold, or null for no limit. 1 = "once a day"
  /// (e.g. drink 2 l of water): the plan never repeats it the same day.
  final double? maxRepsPerDay;

  /// How fast reps get quicker with practice: the exponent b of the power
  /// law of practice, rep n taking `timePerAction × n^-b` (so
  /// [timePerAction] is the first rep's time). 0 = always the same time
  /// (timed reps, habits, reps that get harder on purpose); about 0.2–0.4
  /// for the same task repeated. Never below [kRepFloor] of the first rep.
  final double learningRate;

  /// How practised the user is, in reps, as of [lastPracticed]: every rep
  /// done adds one, and every day without practice since then takes
  /// [kDailyDecay] of it away (see [levelOn]). Null = [current] (nothing
  /// tracked yet). Drives the rep time on the practice curve.
  final double? practice;
  final DateTime? lastPracticed;

  /// The hours ("HH:mm") the plan may place this indicator in, for things
  /// that only make sense at some time of day. Either end may be null: no
  /// [timeFrom] = from the start of the usable hours, no [timeTo] = until
  /// their end, neither = any time. A [timeTo] before [timeFrom] is the next
  /// day's (22:00–01:00). A hard limit: reps that don't fit in these hours
  /// are left out, never placed at another time.
  final String? timeFrom;
  final String? timeTo;

  /// The plan tries to finish this indicator before the others of its goal:
  /// it's placed ahead of them and uses the goal's share of the free time
  /// first. Other goals are not affected, and the goal's other indicators
  /// still get the reps their pace needs whenever those fit.
  final bool isPriority;

  /// The steps along this indicator's branch of the goal tree, by
  /// [Milestone.at] ascending. Empty: the branch only has its end ([target]).
  final List<Milestone> milestones;

  /// The joins of the goal tree this indicator's root runs into, from the
  /// nearest up ("Semester 1 passed", then "Year 1 passed"); the last one
  /// joins the goal. Indicators naming the same join meet there. Empty: the
  /// root goes straight to the goal.
  final List<String> groups;

  /// [groups] from their JSON text (or a list), dropping empty titles.
  static List<String> groupsFrom(Object? raw) {
    Object? list = raw;
    if (raw is String) {
      if (raw.isEmpty) return const [];
      try {
        list = jsonDecode(raw);
      } on FormatException {
        return const [];
      }
    }
    if (list is! List) return const [];
    return [
      for (final g in list)
        if (g is String && g.trim().isNotEmpty) g.trim()
    ];
  }

  /// The JSON text stored in `metrics.groups`; null for none.
  static String? encodeGroups(List<String> list) =>
      list.isEmpty ? null : jsonEncode(list);

  /// The branches of the goal ([branch] titles of other indicators) that
  /// must be done before this one can start ("Walls" waits for "Roof
  /// insulation"). Empty: it waits for nothing. Every task of a branch has
  /// its branch's list. See [Objective.isLocked].
  final List<String> needs;

  /// The branch right under the goal this indicator is part of: its top
  /// join, or, when it hangs straight from the goal, its own part (its
  /// last milestone at the target, else its name).
  String get branch {
    if (groups.isNotEmpty) return groups.last;
    for (final s in milestones.reversed) {
      if (s.at >= target && s.title.trim().isNotEmpty) return s.title.trim();
    }
    return name;
  }

  /// [branch] for comparing: lower case, trimmed.
  static String branchKey(String title) => title.trim().toLowerCase();

  const Metric({
    this.id,
    required this.ObjectiveId,
    required this.name,
    required this.unit,
    required this.actionDescription,
    required this.target,
    this.current = 0,
    required this.startDate,
    required this.deadline,
    required this.timePerAction,
    this.maxRepsPerDay,
    this.learningRate = 0,
    this.practice,
    this.lastPracticed,
    this.timeFrom,
    this.timeTo,
    this.isPriority = false,
    this.milestones = const [],
    this.groups = const [],
    this.needs = const [],
  });

  /// The fastest a rep gets with endless practice, as a share of the first
  /// one: the curve approaches it but never reaches it.
  static const kRepFloor = 0.5;

  /// Share of the practice level lost each day without practice (the day
  /// after practising is free): ~10% after 3 days off, ~80% after a month.
  static const kDailyDecay = 0.05;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// The practice level on [day], after the days without practice since
  /// [lastPracticed] (see [practice]).
  double levelOn(DateTime day) {
    final level = practice ?? current;
    final last = lastPracticed;
    if (last == null) return level;
    final idle = _day(day).difference(_day(last)).inDays - 1;
    return idle <= 0
        ? level
        : level * math.pow(1 - kDailyDecay, idle).toDouble();
  }

  /// This metric after [reps] were done (negative: undone) on [day]: the
  /// practice level decays to [day] first, then counts them. Undoing never
  /// moves [lastPracticed]. A [day] before [lastPracticed] (a morning
  /// catch-up answer) never moves it back either: the reps count as faded
  /// over the days from [day] to [lastPracticed] (as if none of them had
  /// practice), so the fade keeps running from the later day.
  Metric practised(double reps, DateTime day) {
    final last = lastPracticed;
    if (last != null && _day(day).isBefore(_day(last))) {
      final idle = _day(last).difference(_day(day)).inDays - 1;
      final faded =
          idle <= 0 ? reps : reps * math.pow(1 - kDailyDecay, idle).toDouble();
      return copyWith(practice: math.max(0.0, (practice ?? current) + faded));
    }
    final level = math.max(0.0, levelOn(day) + reps);
    return copyWith(
      practice: level,
      lastPracticed: reps > 0 ? _day(day) : lastPracticed,
    );
  }

  String get engineId => id?.toString() ?? name;
  bool get isDone => current >= target;
  double get progressPct => target <= 0 ? 0 : (current / target).clamp(0, 1);
  double get remaining => (target - current).clamp(0, double.infinity);

  /// Minutes a rep takes at practice level [n] (1 = the first rep):
  /// `timePerAction × (floor + (1 - floor) × n^-b)`, the power law of
  /// practice with a floor ([kRepFloor]); see [learningRate].
  double repMinutes(double n) {
    final b = learningRate;
    if (b <= 0 || n <= 1) return timePerAction;
    return timePerAction *
        (kRepFloor + (1 - kRepFloor) * math.pow(n, -b).toDouble());
  }

  /// Minutes [count] reps take together starting at practice level [from]
  /// (see [repMinutes]): the area under the curve from `from + 0.5` to
  /// `from + count + 0.5`.
  double minutesForReps(double from, double count) {
    if (count <= 0) return 0;
    final b = learningRate;
    if (b <= 0) return count * timePerAction;
    final start = math.max(from, 0.0) + 0.5;
    double area(double x) => math.pow(x, 1 - b) / (1 - b);
    final curve = area(start + count) - area(start);
    return timePerAction * (kRepFloor * count + (1 - kRepFloor) * curve);
  }

  /// Average minutes a rep takes over the next [count] reps on [day], from
  /// the practice level then ([levelOn]); the next rep's time when [count]
  /// is 0.
  double minutesPerRepNext(double count, DateTime day) {
    final level = levelOn(day);
    return count <= 0
        ? repMinutes(level + 1)
        : minutesForReps(level, count) / count;
  }

  Metric copyWith({
    int? id,
    int? ObjectiveId,
    String? name,
    String? unit,
    String?
        actionDescription, // 🛠️ Corrección tipo ActionType? cambiado a String?
    double? target,
    double? current,
    DateTime? startDate,
    DateTime? deadline,
    double? timePerAction,
    double? maxRepsPerDay,
    bool clearMaxRepsPerDay = false,
    double? learningRate,
    double? practice,
    DateTime? lastPracticed,
    String? timeFrom,
    String? timeTo,
    bool? isPriority,
    List<Milestone>? milestones,
    List<String>? groups,
    List<String>? needs,
  }) {
    return Metric(
      id: id ?? this.id,
      ObjectiveId: ObjectiveId ?? this.ObjectiveId,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      actionDescription: actionDescription ?? this.actionDescription,
      target: target ?? this.target,
      current: current ?? this.current,
      startDate: startDate ?? this.startDate,
      deadline: deadline ?? this.deadline,
      timePerAction: timePerAction ?? this.timePerAction,
      maxRepsPerDay:
          clearMaxRepsPerDay ? null : (maxRepsPerDay ?? this.maxRepsPerDay),
      learningRate: learningRate ?? this.learningRate,
      practice: practice ?? this.practice,
      lastPracticed: lastPracticed ?? this.lastPracticed,
      timeFrom: timeFrom ?? this.timeFrom,
      timeTo: timeTo ?? this.timeTo,
      isPriority: isPriority ?? this.isPriority,
      milestones: milestones ?? this.milestones,
      groups: groups ?? this.groups,
      needs: needs ?? this.needs,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'Objective_id': ObjectiveId,
        'name': name,
        'unit': unit,
        'action_description': actionDescription,
        'target': target,
        'current': current,
        'start_date': startDate.toIso8601String().substring(0, 10),
        'deadline': deadline.toIso8601String().substring(0, 10),
        'timePerAction': timePerAction,
        'max_reps_per_day': maxRepsPerDay,
        'learning_rate': learningRate,
        'practice': practice,
        'last_practiced': lastPracticed?.toIso8601String().substring(0, 10),
        'time_from': timeFrom,
        'time_to': timeTo,
        'is_priority': isPriority ? 1 : 0,
        'milestones': Milestone.encode(milestones),
        'groups': encodeGroups(groups),
        'needs': encodeGroups(needs),
      };

  factory Metric.fromMap(Map<String, dynamic> m) {
    return Metric(
      id: m['id'],
      ObjectiveId: m['Objective_id'],
      name: m['name'],
      unit: m['unit'],
      actionDescription: m['action_description'],
      target: (m['target'] as num).toDouble(),
      current: (m['current'] as num).toDouble(),
      startDate: DateTime.parse(m['start_date']),
      deadline: DateTime.parse(m['deadline']),
      timePerAction: (m['timePerAction'] as num).toDouble(),
      maxRepsPerDay: (m['max_reps_per_day'] as num?)?.toDouble(),
      learningRate: (m['learning_rate'] as num?)?.toDouble() ?? 0,
      practice: (m['practice'] as num?)?.toDouble(),
      lastPracticed: DateTime.tryParse(m['last_practiced'] as String? ?? ''),
      timeFrom: m['time_from'] as String?,
      timeTo: m['time_to'] as String?,
      isPriority: m['is_priority'] == 1,
      milestones: Milestone.listFrom(m['milestones']),
      groups: groupsFrom(m['groups']),
      needs: groupsFrom(m['needs']),
    );
  }
}

// ── Objective ─────────────────────────────────────────────────────────────────

class Objective {
  final int? id;
  final String name;
  final String description;
  final String unit;
  final double goal;
  final DateTime deadline;
  final List<ObjectiveEntry> history;
  final List<Metric> metrics;

  /// Step by step: [metrics] are done one after another, in list order.
  /// Only the current step (the first not done yet) is scheduled; the next
  /// one starts as soon as it's done.
  final bool sequential;

  /// What the user said once every indicator was done: they reached the
  /// goal, or not (with [outcomeNote] saying what went wrong). Null until
  /// they say.
  final ObjectiveOutcome? outcome;
  final String outcomeNote;

  /// The goal's color as an ARGB int (see `goal_palette.dart`); shown on its
  /// Today blocks and cards.
  final int color;

  const Objective({
    this.id,
    required this.name,
    this.description = '',
    required this.unit,
    required this.goal,
    required this.deadline,
    this.history = const [],
    this.metrics = const [],
    this.sequential = false,
    this.outcome,
    this.outcomeNote = '',
    this.color = 0xFF7C6FF7,
  });

  /// Every indicator is done but the user hasn't said yet whether that
  /// reached the goal.
  bool get needsReview =>
      outcome == null && metrics.isNotEmpty && metrics.every((m) => m.isDone);

  /// Whether some branches wait for others ([Metric.needs]): then those
  /// links, not [sequential]'s one line, say what can start. Links that
  /// name no branch of this goal, or run in a circle, are ignored (then
  /// it's as if there were none).
  bool get usesNeeds {
    final keys = {for (final m in metrics) Metric.branchKey(m.branch)};
    final waits = <String, Set<String>>{};
    for (final m in metrics) {
      final own = Metric.branchKey(m.branch);
      for (final n in m.needs) {
        final k = Metric.branchKey(n);
        if (k != own && keys.contains(k)) (waits[own] ??= {}).add(k);
      }
    }
    if (waits.isEmpty) return false;
    // A circle (A waits for B, B for A) would lock both for ever.
    final state = <String, int>{}; // 1 = being visited, 2 = done
    bool circle(String k) {
      if (state[k] == 1) return true;
      if (state[k] == 2) return false;
      state[k] = 1;
      for (final n in waits[k] ?? const <String>{}) {
        if (circle(n)) return true;
      }
      state[k] = 2;
      return false;
    }

    return !waits.keys.any(circle);
  }

  /// The tasks of the branch [title] (compared as [Metric.branchKey]).
  Iterable<Metric> _branchTasks(String title) {
    final k = Metric.branchKey(title);
    return metrics.where((m) => Metric.branchKey(m.branch) == k);
  }

  /// The branches [m] waits for that aren't done yet (as written in
  /// [Metric.needs]); empty when it can start. Only with [usesNeeds].
  List<String> waitingFor(Metric m) {
    if (!usesNeeds) return const [];
    final own = Metric.branchKey(m.branch);
    return [
      for (final n in m.needs)
        if (Metric.branchKey(n) != own &&
            _branchTasks(n).isNotEmpty &&
            !_branchTasks(n).every((t) => t.isDone))
          n
    ];
  }

  /// The step being worked on now, for a [sequential] objective: the first
  /// metric not done yet. Null when every step is done, the objective
  /// isn't step by step, or its branches say what waits ([usesNeeds]).
  Metric? get currentStep {
    if (!sequential || usesNeeds) return null;
    for (final m in metrics) {
      if (!m.isDone) return m;
    }
    return null;
  }

  /// The metrics that may be worked on today: all of them, or only the
  /// current step of a [sequential] objective.
  List<Metric> get metricsToWorkOn {
    if (usesNeeds)
      return [
        for (final m in metrics)
          if (!isLocked(m)) m
      ];
    if (!sequential) return metrics;
    final step = currentStep;
    return step == null ? const [] : [step];
  }

  /// Whether [m] can't start yet: it waits for branches not done
  /// ([waitingFor]), or it is a later step of a [sequential] objective.
  bool isLocked(Metric m) => usesNeeds
      ? !m.isDone && waitingFor(m).isNotEmpty
      : sequential && !m.isDone && !identical(m, currentStep);

  /// The step right after [m], if any.
  Metric? nextStepAfter(Metric m) {
    if (!sequential || usesNeeds) return null;
    final i = metrics.indexOf(m);
    return i >= 0 && i + 1 < metrics.length ? metrics[i + 1] : null;
  }

  /// When [m]'s pace starts counting: its own start date or, for a later
  /// step, the day the step before it was due, whichever is later.
  /// With [usesNeeds]: the latest deadline of the branches it waits for.
  DateTime paceStartOf(Metric m) {
    if (usesNeeds) {
      final own = Metric.branchKey(m.branch);
      var start = m.startDate;
      for (final n in m.needs) {
        if (Metric.branchKey(n) == own) continue;
        for (final t in _branchTasks(n)) {
          if (t.deadline.isAfter(start)) start = t.deadline;
        }
      }
      return start;
    }
    final i = sequential ? metrics.indexOf(m) : -1;
    if (i <= 0) return m.startDate;
    final previousDue = metrics[i - 1].deadline;
    return previousDue.isAfter(m.startDate) ? previousDue : m.startDate;
  }

  double? get currentValue => history.isEmpty ? null : history.last.value;

  /// 0–1. With indicators, how far they are: each indicator's share of its
  /// target, averaged. Without, the logged value against [goal]. A goal
  /// marked reached is 1.
  double get progressPct {
    if (outcome == ObjectiveOutcome.achieved) return 1;
    if (metrics.isNotEmpty) {
      return metrics.fold(0.0, (sum, m) => sum + m.progressPct) /
          metrics.length;
    }
    return currentValue == null || goal <= 0
        ? 0
        : (currentValue! / goal).clamp(0, 1);
  }

  Objective copyWith({
    int? id,
    String? name,
    String? description,
    String? unit,
    double? goal,
    DateTime? deadline,
    List<ObjectiveEntry>? history,
    List<Metric>? metrics,
    bool? sequential,
    ObjectiveOutcome? outcome,
    String? outcomeNote,
    int? color,
  }) {
    return Objective(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      unit: unit ?? this.unit,
      goal: goal ?? this.goal,
      deadline: deadline ?? this.deadline,
      history: history ?? this.history,
      metrics: metrics ?? this.metrics,
      sequential: sequential ?? this.sequential,
      outcome: outcome ?? this.outcome,
      outcomeNote: outcomeNote ?? this.outcomeNote,
      color: color ?? this.color,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'name': name,
        'description': description,
        'unit': unit,
        'goal': goal,
        'deadline': deadline
            .toIso8601String()
            .substring(0, 10), // 🛠️ Formato consistente YYYY-MM-DD
        'sequential': sequential ? 1 : 0,
        'outcome': outcome?.name,
        'outcome_note': outcomeNote,
        'color': color,
      };

  factory Objective.fromMap(Map<String, dynamic> m) {
    return Objective(
      id: m['id'],
      name: m['name'],
      description: m['description'] ?? '',
      unit: m['unit'],
      goal: (m['goal'] as num).toDouble(),
      deadline: DateTime.parse(m['deadline'] ?? ''),
      history: const [],
      metrics: const [],
      sequential: m['sequential'] == 1,
      outcome: ObjectiveOutcome.values.asNameMap()[m['outcome']],
      outcomeNote: m['outcome_note'] as String? ?? '',
      color: (m['color'] as num?)?.toInt() ?? 0xFF7C6FF7,
    );
  }
}

/// See [Objective.outcome].
enum ObjectiveOutcome { achieved, missed }

// ── DayBlock ───────────────────────────────────────────────────────────────

/// A past block's answer in the morning catch-up
/// (`DayPlanDao.confirmPastBlock`): done (all its reps), partly done (the
/// reps entered) or skipped (nothing).
enum BlockOutcome { done, partial, skipped }

class DayBlock {
  final int? id;
  final int? planId;
  final TimeOfDay start;
  final TimeOfDay end;
  final ActionType action;
  final String description;
  final int priority;
  final String origin;
  final bool isFree;
  final bool isDone;

  /// The indicator (Metric.id) this block works on, and how many of its
  /// reps it covers -- both null for any non-indicator block. Marking the
  /// block done adds [reps] to that metric's progress.
  final int? metricId;
  final double? reps;

  /// Reps actually done when the block was only partly done (null = not
  /// answered as partial), and whether it was skipped. A block with
  /// neither set and not [isDone] is unconfirmed (see [isUnconfirmed]).
  final double? doneReps;
  final bool isSkipped;

  const DayBlock({
    this.id,
    this.planId,
    required this.start,
    required this.end,
    required this.action,
    this.description = '',
    this.priority = 2,
    this.origin = 'ai',
    this.isFree = false,
    this.isDone = false,
    this.metricId,
    this.reps,
    this.doneReps,
    this.isSkipped = false,
  });

  int get durationMinutes => _timeDiff(start, end);

  /// Not done, not skipped and no partial reps entered.
  bool get isUnconfirmed => !isDone && !isSkipped && doneReps == null;

  DayBlock copyWith({
    bool? isDone,
    double? Function()? doneReps,
    bool? isSkipped,
  }) =>
      DayBlock(
        id: id,
        planId: planId,
        start: start,
        end: end,
        action: action,
        description: description,
        priority: priority,
        origin: origin,
        isFree: isFree,
        isDone: isDone ?? this.isDone,
        metricId: metricId,
        reps: reps,
        doneReps: doneReps != null ? doneReps() : this.doneReps,
        isSkipped: isSkipped ?? this.isSkipped,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        if (planId != null) 'plan_id': planId,
        'start': _timeToStr(start),
        'end': _timeToStr(end),
        'action': action.name,
        'description': description,
        'priority': priority,
        'origin': origin,
        'is_free': isFree ? 1 : 0,
        'is_done': isDone ? 1 : 0,
        if (metricId != null) 'metric_id': metricId,
        if (reps != null) 'reps': reps,
        if (doneReps != null) 'done_reps': doneReps,
        'is_skipped': isSkipped ? 1 : 0,
      };

  factory DayBlock.fromMap(Map<String, dynamic> m) {
    return DayBlock(
      id: m['id'],
      planId: m['plan_id'],
      start: _strToTime(m['start']),
      end: _strToTime(m['end']),
      action: ActionType.fromString(m['action']),
      description: m['description'] ?? '',
      priority: m['priority'],
      origin: m['origin'] ?? 'ai',
      isFree: m['is_free'] == 1,
      isDone: m['is_done'] == 1,
      metricId: m['metric_id'] as int?,
      reps: (m['reps'] as num?)?.toDouble(),
      doneReps: (m['done_reps'] as num?)?.toDouble(),
      isSkipped: m['is_skipped'] == 1,
    );
  }
}

// ── ExternalBusyBlock ──────────────────────────────────────────────────────

/// Busy time from one of the user's device calendars (a real meeting), already
/// clipped to a single plan date. Never stored in the DB: it is read fresh
/// from the calendar by `CalendarSyncService.busyBlocksFor`.
class ExternalBusyBlock {
  /// Local start/end, both inside the plan date; [end] may be the next
  /// midnight when the event runs to the end of the day.
  final DateTime start;
  final DateTime end;
  final String title;
  final String calendarId;
  final String calendarName;

  const ExternalBusyBlock({
    required this.start,
    required this.end,
    this.title = '',
    required this.calendarId,
    this.calendarName = '',
  });

  /// Minutes from the plan date's midnight (0..1440), for slot maths.
  int get startMinute => start.hour * 60 + start.minute;
  int get endMinute {
    final m = end.hour * 60 + end.minute;
    return (m == 0 && end.isAfter(start)) ? 1440 : m;
  }

  int get durationMinutes => end.difference(start).inMinutes;
}

// ── DayPlan ────────────────────────────────────────────────────────────────

class DayPlan {
  final int? id;
  final DateTime targetDate;
  final ActivationLevel activationLevel;
  final int contextSwitches;
  final String aiReasoning;
  final List<String> warnings;
  final List<DayBlock> blocks;

  /// The step-by-step budget the plan was built from. Null for plans saved
  /// before it existed.
  final PlanBreakdown? breakdown;

  /// The week template and the free-text instructions the plan was
  /// generated with, so "Adjust" works from the same ones after a restart
  /// or on another day. Null/empty when there were none.
  final int? templateId;
  final String userPrompt;

  const DayPlan({
    this.id,
    required this.targetDate,
    required this.activationLevel,
    this.contextSwitches = 0,
    this.aiReasoning = '',
    this.warnings = const [],
    this.blocks = const [],
    this.breakdown,
    this.templateId,
    this.userPrompt = '',
  });

  DayPlan copyWith({
    List<DayBlock>? blocks,
    int? templateId,
    bool clearTemplateId = false,
    String? userPrompt,
  }) =>
      DayPlan(
        id: id,
        targetDate: targetDate,
        activationLevel: activationLevel,
        contextSwitches: contextSwitches,
        aiReasoning: aiReasoning,
        warnings: warnings,
        blocks: blocks ?? this.blocks,
        breakdown: breakdown,
        templateId: clearTemplateId ? null : (templateId ?? this.templateId),
        userPrompt: userPrompt ?? this.userPrompt,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'target_date': targetDate.toIso8601String().substring(0, 10),
        'activation_level': activationLevel.name,
        'context_switches': contextSwitches,
        'ai_reasoning': aiReasoning,
        // A JSON list, so a warning may contain any text.
        'warnings': jsonEncode(warnings),
        'breakdown': breakdown == null ? null : jsonEncode(breakdown!.toJson()),
        'template_id': templateId,
        'user_prompt': userPrompt,
      };

  /// Warnings as stored: a JSON list, or the `||`-joined text older
  /// versions wrote.
  static List<String> _decodeWarnings(String? raw) {
    if (raw == null || raw.isEmpty) return [];
    if (raw.startsWith('[')) {
      try {
        return [for (final w in jsonDecode(raw) as List) w.toString()];
      } catch (_) {
        // Not JSON after all: an old warning that starts with "[".
      }
    }
    return raw.split('||').where((s) => s.isNotEmpty).toList();
  }

  factory DayPlan.fromMap(Map<String, dynamic> m) {
    return DayPlan(
      id: m['id'],
      targetDate: DateTime.parse(m['target_date']),
      activationLevel: ActivationLevel.values.byName(m['activation_level']),
      contextSwitches: m['context_switches'],
      aiReasoning: m['ai_reasoning'] ?? '',
      warnings: _decodeWarnings(m['warnings'] as String?),
      blocks: const [], // 🛠️ Añadido por seguridad de inicialización
      breakdown: PlanBreakdown.tryDecode(m['breakdown'] as String?),
      templateId: m['template_id'] as int?,
      userPrompt: m['user_prompt'] as String? ?? '',
    );
  }
}

// ── UnplacedReps ───────────────────────────────────────────────────────────

/// One indicator's reps that didn't fit in the day's plan.
class UnplacedReps {
  final int metricId;
  final String name;

  /// Block title: the indicator's action description, or its name.
  final String label;
  final double reps;
  final double minutesPerRep;
  final ActionType action;

  const UnplacedReps({
    required this.metricId,
    required this.name,
    required this.label,
    required this.reps,
    required this.minutesPerRep,
    this.action = ActionType.work,
  });

  int get minutes => (reps * minutesPerRep - 1e-9).ceil();

  Map<String, dynamic> toJson() => {
        'metric_id': metricId,
        'name': name,
        'label': label,
        'reps': reps,
        'minutes_per_rep': minutesPerRep,
        'action': action.name,
      };

  factory UnplacedReps.fromJson(Map<String, dynamic> m) => UnplacedReps(
        metricId: (m['metric_id'] as num).toInt(),
        name: m['name'] as String? ?? '',
        label: m['label'] as String? ?? '',
        reps: (m['reps'] as num?)?.toDouble() ?? 0,
        minutesPerRep: (m['minutes_per_rep'] as num?)?.toDouble() ?? 30,
        action: ActionType.fromString(m['action'] as String? ?? 'work'),
      );
}

// ── PlanBreakdown ──────────────────────────────────────────────────────────

/// How a day plan's time was worked out, in the order every plan follows:
///   1. how much time the day has,
///   2. the reps each indicator needs today to reach its target by its
///      deadline,
///   3. how long those reps take,
///   4. today's events (only those with a duration reserve time),
///   5. the fixed schedule to work around,
///   → what is left for the indicators, and by how much the plan overflows
///     when that isn't enough.
class PlanBreakdown {
  // 1. Time available
  final String usableStart;
  final String usableEnd;
  final int usableMinutes;
  final String activationLabel;
  final int maxActiveMinutes;

  // 2–3. Indicator reps due today and the time they take
  final List<BreakdownIndicator> indicators;

  // 4. Events
  final List<BreakdownEvent> events;

  // 5. Fixed schedule
  final List<BreakdownFixedBlock> fixedBlocks;

  /// Reps due today that the plan had no time for ("No caben hoy"); the
  /// user can still add each one at the end of the day.
  final List<UnplacedReps> unplaced;

  const PlanBreakdown({
    required this.usableStart,
    required this.usableEnd,
    required this.usableMinutes,
    required this.activationLabel,
    required this.maxActiveMinutes,
    this.indicators = const [],
    this.events = const [],
    this.fixedBlocks = const [],
    this.unplaced = const [],
  });

  PlanBreakdown withUnplaced(List<UnplacedReps> unplaced) => PlanBreakdown(
        usableStart: usableStart,
        usableEnd: usableEnd,
        usableMinutes: usableMinutes,
        activationLabel: activationLabel,
        maxActiveMinutes: maxActiveMinutes,
        indicators: indicators,
        events: events,
        fixedBlocks: fixedBlocks,
        unplaced: unplaced,
      );

  int get neededMinutes => indicators.fold(0, (s, i) => s + i.minutes);
  int get eventMinutes =>
      events.fold(0, (s, e) => s + (e.durationMinutes ?? 0));
  int get fixedMinutes => fixedBlocks.fold(0, (s, b) => s + b.minutes);

  /// Minutes left for indicators once events and the fixed schedule are
  /// taken out of the day's active time.
  int get freeMinutes {
    final free = maxActiveMinutes - eventMinutes - fixedMinutes;
    return free < 0 ? 0 : free;
  }

  /// How far the indicators go past [freeMinutes]; 0 when they fit.
  int get overflowMinutes {
    final over = neededMinutes - freeMinutes;
    return over < 0 ? 0 : over;
  }

  Map<String, dynamic> toJson() => {
        'usable_start': usableStart,
        'usable_end': usableEnd,
        'usable_minutes': usableMinutes,
        'activation_label': activationLabel,
        'max_active_minutes': maxActiveMinutes,
        'indicators': [for (final i in indicators) i.toJson()],
        'events': [for (final e in events) e.toJson()],
        'fixed_blocks': [for (final b in fixedBlocks) b.toJson()],
        'unplaced': [for (final u in unplaced) u.toJson()],
        'needed_minutes': neededMinutes,
        'event_minutes': eventMinutes,
        'fixed_minutes': fixedMinutes,
        'free_minutes': freeMinutes,
        'overflow_minutes': overflowMinutes,
      };

  factory PlanBreakdown.fromJson(Map<String, dynamic> m) => PlanBreakdown(
        usableStart: m['usable_start'] as String? ?? '',
        usableEnd: m['usable_end'] as String? ?? '',
        usableMinutes: (m['usable_minutes'] as num?)?.toInt() ?? 0,
        activationLabel: m['activation_label'] as String? ?? '',
        maxActiveMinutes: (m['max_active_minutes'] as num?)?.toInt() ?? 0,
        indicators: [
          for (final i in (m['indicators'] as List? ?? const []))
            BreakdownIndicator.fromJson((i as Map).cast<String, dynamic>()),
        ],
        events: [
          for (final e in (m['events'] as List? ?? const []))
            BreakdownEvent.fromJson((e as Map).cast<String, dynamic>()),
        ],
        fixedBlocks: [
          for (final b in (m['fixed_blocks'] as List? ?? const []))
            BreakdownFixedBlock.fromJson((b as Map).cast<String, dynamic>()),
        ],
        unplaced: [
          for (final u in (m['unplaced'] as List? ?? const []))
            UnplacedReps.fromJson((u as Map).cast<String, dynamic>()),
        ],
      );

  /// Decodes a stored `day_plans.breakdown` value; null when missing or
  /// unreadable, so a bad row never breaks loading the plan itself.
  static PlanBreakdown? tryDecode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return PlanBreakdown.fromJson(
          (jsonDecode(raw) as Map).cast<String, dynamic>());
    } catch (_) {
      return null;
    }
  }
}

class BreakdownIndicator {
  final String name;
  final String unit;
  final double repsToday;
  final double remaining;
  final DateTime deadline;
  final int daysLeft;
  final int minutes;

  const BreakdownIndicator({
    required this.name,
    required this.unit,
    required this.repsToday,
    required this.remaining,
    required this.deadline,
    required this.daysLeft,
    required this.minutes,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'unit': unit,
        'reps_today': repsToday,
        'remaining': remaining,
        'deadline': deadline.toIso8601String().substring(0, 10),
        'days_left': daysLeft,
        'minutes': minutes,
      };

  factory BreakdownIndicator.fromJson(Map<String, dynamic> m) =>
      BreakdownIndicator(
        name: m['name'] as String? ?? '',
        unit: m['unit'] as String? ?? '',
        repsToday: (m['reps_today'] as num?)?.toDouble() ?? 0,
        remaining: (m['remaining'] as num?)?.toDouble() ?? 0,
        deadline:
            DateTime.tryParse(m['deadline'] as String? ?? '') ?? DateTime(0),
        daysLeft: (m['days_left'] as num?)?.toInt() ?? 0,
        minutes: (m['minutes'] as num?)?.toInt() ?? 0,
      );
}

enum BreakdownEventKind { today, prep, postAction }

class BreakdownEvent {
  final String name;
  final BreakdownEventKind kind;

  /// Time reserved for it; null = the user finds the time on their own.
  /// Only [BreakdownEventKind.today] events can have one.
  final int? durationMinutes;

  /// Days until the event, for [BreakdownEventKind.prep].
  final int? daysUntil;

  const BreakdownEvent({
    required this.name,
    required this.kind,
    this.durationMinutes,
    this.daysUntil,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'kind': kind.name,
        if (durationMinutes != null) 'duration_minutes': durationMinutes,
        if (daysUntil != null) 'days_until': daysUntil,
      };

  factory BreakdownEvent.fromJson(Map<String, dynamic> m) => BreakdownEvent(
        name: m['name'] as String? ?? '',
        kind: BreakdownEventKind.values.asNameMap()[m['kind']] ??
            BreakdownEventKind.today,
        durationMinutes: (m['duration_minutes'] as num?)?.toInt(),
        daysUntil: (m['days_until'] as num?)?.toInt(),
      );
}

class BreakdownFixedBlock {
  final String start;
  final String end;
  final String description;
  final int minutes;

  const BreakdownFixedBlock({
    required this.start,
    required this.end,
    required this.description,
    required this.minutes,
  });

  Map<String, dynamic> toJson() => {
        'start': start,
        'end': end,
        'description': description,
        'minutes': minutes,
      };

  factory BreakdownFixedBlock.fromJson(Map<String, dynamic> m) =>
      BreakdownFixedBlock(
        start: m['start'] as String? ?? '',
        end: m['end'] as String? ?? '',
        description: m['description'] as String? ?? '',
        minutes: (m['minutes'] as num?)?.toInt() ?? 0,
      );
}

// ── PostEventAction ────────────────────────────────────────────────────────

class PostEventAction {
  final int? id;
  final int eventId;
  final String description;
  final double deadlineHours;
  final ActionType actionType;

  const PostEventAction({
    this.id,
    required this.eventId,
    required this.description,
    this.deadlineHours = 24,
    this.actionType = ActionType.admin,
  });

  PostEventAction copyWith({
    int? id, // 🛠️ Faltaba poder copiar el ID original
    int? eventId,
    String? description,
    double? deadlineHours,
    ActionType? actionType,
  }) {
    return PostEventAction(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      description: description ?? this.description,
      deadlineHours: deadlineHours ?? this.deadlineHours,
      actionType: actionType ?? this.actionType,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'event_id': eventId,
        'description': description,
        'deadline_hours': deadlineHours,
        'action_type': actionType.name,
      };

  factory PostEventAction.fromMap(Map<String, dynamic> m) {
    return PostEventAction(
      id: m['id'],
      eventId: m['event_id'],
      description: m['description'],
      deadlineHours: (m['deadline_hours'] as num)
          .toDouble(), // 🛠️ Corrección num a double
      actionType: ActionType.fromString(m['action_type']),
    );
  }
}

// ── AnnualEvent ────────────────────────────────────────────────────────────

/// A whole part of the day an event takes up. Null on [AnnualEvent.slot]
/// means the event has no slot ([AnnualEvent.durationMinutes] applies).
enum EventSlot {
  morning('Toda la mañana'),
  afternoon('Toda la tarde'),
  evening('Toda la noche'),
  allDay('Todo el día');

  final String label;
  const EventSlot(this.label);
}

class AnnualEvent {
  final int? id;
  final String name;
  final int month;
  final int day;
  final int prepDays;
  final String notes;
  final ActivationLevel? minActivation;

  /// How long the event itself takes on its day, in minutes. Null means the
  /// user finds the time on their own: the plan reserves nothing for it.
  final int? durationMinutes;

  /// The whole part of the day the event takes, or null if it has none.
  final EventSlot? slot;

  /// The year of a one-off event (e.g. a tournament on 2026-11-15), which
  /// happens only on that exact date. Null means the event repeats every
  /// year on [month]/[day].
  final int? year;
  final List<PostEventAction> postActions;

  const AnnualEvent({
    this.id,
    required this.name,
    required this.month,
    required this.day,
    this.prepDays = 0,
    this.notes = '',
    this.minActivation,
    this.durationMinutes,
    this.slot,
    this.year,
    this.postActions = const [],
  });

  bool get isOneOff => year != null;

  // FIX (cycle #19): DateTime(year, 2, 29) silently overflows to March 1 in
  // a non-leap year instead of throwing, which used to make a Feb-29
  // event's "today" trigger never fire at all 3 years out of 4 (there's no
  // real Feb 29 to match against) while AnnualEventScheduler's prep-window/
  // post-action math computed against that phantom March-1 date instead.
  // Clamping to Feb 28 keeps the event firing reliably every year.
  //
  // A one-off event always resolves to its own date, whatever [year] is
  // asked for: callers that look at this year, next year or last year all
  // get the one real date, so it never shows up in any other year.
  DateTime dateForYear(int year) {
    if (this.year != null) return DateTime(this.year!, month, day);
    if (month == 2 && day == 29 && !_isLeapYear(year)) {
      return DateTime(year, 2, 28);
    }
    return DateTime(year, month, day);
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'name': name,
        'month': month,
        'day': day,
        'prep_days': prepDays,
        'notes': notes,
        'min_activation': minActivation?.name,
        'duration_minutes': durationMinutes,
        'slot': slot?.name,
        'year': year,
      };

  factory AnnualEvent.fromMap(Map<String, dynamic> m) {
    return AnnualEvent(
      id: m['id'],
      name: m['name'],
      month: m['month'],
      day: m['day'],
      prepDays: m['prep_days'],
      notes: m['notes'] ?? '',
      minActivation: m['min_activation'] != null
          ? ActivationLevel.values.byName(m['min_activation'])
          : null,
      durationMinutes: m['duration_minutes'] as int?,
      slot: m['slot'] != null ? EventSlot.values.byName(m['slot']) : null,
      year: m['year'] as int?,
      postActions: const [], // 🛠️ Añadido para mantener consistencia con listas vacías en factory
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────────────────

String _timeToStr(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

TimeOfDay _strToTime(String s) {
  final parts = s.split(':');
  return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
}

/// FIX (cycle #20): used to be a bare `(b - a)` minute difference, which
/// goes negative whenever `b` (the block's end) is earlier than `a` (its
/// start) -- e.g. an AI-hallucinated block spanning midnight like
/// 23:00-01:00. That negative value leaked into TimelineBlock's "Xmin"
/// display, AiService._validatePlan's active-minutes bound check, and
/// PlanSummary's per-action minute totals. Wrap around midnight instead so
/// an overnight block reports its true (positive) duration.
int _timeDiff(TimeOfDay a, TimeOfDay b) {
  final diff = (b.hour * 60 + b.minute) - (a.hour * 60 + a.minute);
  return diff < 0 ? diff + 1440 : diff;
}

bool _isLeapYear(int year) =>
    (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
