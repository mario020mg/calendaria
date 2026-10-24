import 'package:flutter/foundation.dart';

import '../db/repository.dart';
import 'calendar_engine/objective_difficulty.dart';

/// What the AI is told about the user when it makes metrics (see
/// `AiService._metricContext`): the minutes a day a new goal could get until
/// [until], and the names of the goals already planned (other than
/// [excludeId], the one being edited). Empty when it can't be read: the
/// metrics are then made without it.
Future<({int? spareMinutesPerDay, List<String> otherGoals})> loadGoalContext({
  required DateTime until,
  int? excludeId,
}) async {
  try {
    final repo = Repository.instance;
    final objectives = [
      for (final o in await repo.objective.getObjectives())
        if (o.id != excludeId && o.outcome == null) o,
    ];
    final spare = ObjectiveDifficulty.spareMinutesPerDay(
      objectives: objectives,
      cfg: await repo.userConfig.getConfig(),
      templates: await repo.weekTemplate.getTemplates(),
      events: await repo.annualEvent.getEvents(),
      today: DateTime.now(),
      until: until,
    );
    return (
      spareMinutesPerDay: spare,
      otherGoals: [for (final o in objectives) o.name],
    );
  } catch (e) {
    debugPrint('loadGoalContext failed: $e');
    return (spareMinutesPerDay: null, otherGoals: const <String>[]);
  }
}
