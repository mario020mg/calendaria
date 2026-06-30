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

// ── UserConfig ─────────────────────────────────────────────────────────────

class UserConfig {
  final int? id;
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

  const UserConfig({
    this.id,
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
    this.aiModel = 'claude-opus-4-5',
  });

  UserConfig copyWith({
    int? id,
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
  }) {
    return UserConfig(
      id: id ?? this.id,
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
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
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
      };

  factory UserConfig.fromMap(Map<String, dynamic> m) {
    return UserConfig(
      id: m['id'],
      usableStart: _strToTime(m['usable_start']),
      usableEnd: _strToTime(m['usable_end']),
      maxContextSwitches: m['max_context_switches'],
      defaultActivation: ActivationLevel.values.byName(m['default_activation']),
      transitionBufferMinutes: m['transition_buffer_minutes'],
      energyPeakStart: _strToTime(m['energy_peak_start']),
      energyPeakEnd: _strToTime(m['energy_peak_end']),
      energyValleyStart: _strToTime(m['energy_valley_start']),
      energyValleyEnd: _strToTime(m['energy_valley_end']),
      aiProvider: AIProvider.values.byName(m['ai_provider']),
      aiModel: m['ai_model'],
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
  });

  String get engineId => id?.toString() ?? name;
  bool get isDone => current >= target;
  double get progressPct => target <= 0 ? 0 : (current / target).clamp(0, 1);
  double get remaining => (target - current).clamp(0, double.infinity);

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

  const Objective({
    this.id,
    required this.name,
    this.description = '',
    required this.unit,
    required this.goal,
    required this.deadline,
    this.history = const [],
    this.metrics = const [],
  });

  double? get currentValue => history.isEmpty ? null : history.last.value;
  double get progressPct => currentValue == null || goal <= 0
      ? 0
      : (currentValue! / goal).clamp(0, 1);

  Objective copyWith({
    int? id,
    String? name,
    String? description,
    String? unit,
    double? goal,
    DateTime? deadline,
    List<ObjectiveEntry>? history,
    List<Metric>? metrics,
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
      };

  factory Objective.fromMap(Map<String, dynamic> m) {
    return Objective(
      id: m['id'],
      name: m['name'],
      description: m['description'] ?? '',
      unit: m['unit'],
      goal: (m['goal'] as num).toDouble(),
      deadline: DateTime.parse(m['deadline'] ?? ""),
      history: const [],
      metrics: const [],
    );
  }
}

// ── DayBlock ───────────────────────────────────────────────────────────────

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
  });

  int get durationMinutes => _timeDiff(start, end);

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
    );
  }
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

  const DayPlan({
    this.id,
    required this.targetDate,
    required this.activationLevel,
    this.contextSwitches = 0,
    this.aiReasoning = '',
    this.warnings = const [],
    this.blocks = const [],
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'target_date': targetDate.toIso8601String().substring(0, 10),
        'activation_level': activationLevel.name,
        'context_switches': contextSwitches,
        'ai_reasoning': aiReasoning,
        'warnings': warnings.join('||'),
      };

  factory DayPlan.fromMap(Map<String, dynamic> m) {
    return DayPlan(
      id: m['id'],
      targetDate: DateTime.parse(m['target_date']),
      activationLevel: ActivationLevel.values.byName(m['activation_level']),
      contextSwitches: m['context_switches'],
      aiReasoning: m['ai_reasoning'] ?? '',
      warnings: (m['warnings'] as String?)
              ?.split('||')
              .where((s) => s.isNotEmpty)
              .toList() ??
          [],
      blocks: const [], // 🛠️ Añadido por seguridad de inicialización
    );
  }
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

class AnnualEvent {
  final int? id;
  final String name;
  final int month;
  final int day;
  final int prepDays;
  final String notes;
  final ActivationLevel? minActivation;
  final List<PostEventAction> postActions;

  const AnnualEvent({
    this.id,
    required this.name,
    required this.month,
    required this.day,
    this.prepDays = 0,
    this.notes = '',
    this.minActivation,
    this.postActions = const [],
  });

  DateTime dateForYear(int year) => DateTime(year, month, day);

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'name': name,
        'month': month,
        'day': day,
        'prep_days': prepDays,
        'notes': notes,
        'min_activation': minActivation?.name,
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

int _timeDiff(TimeOfDay a, TimeOfDay b) =>
    (b.hour * 60 + b.minute) - (a.hour * 60 + a.minute);
