import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/models.dart';

// Starter templates for the setup guide's first steps (shown with
// `widgets/starter_chips.dart`): one tap fills the step's form with editable
// data, and saving it turns "Siguiente" on. Nothing is saved until the user
// saves.

/// Who the hours and week starters are for.
enum Persona { student, office, shift, freelancer }

extension PersonaL10n on Persona {
  String label(AppLocalizations l) => switch (this) {
        Persona.student => l.starterStudent,
        Persona.office => l.starterOffice,
        Persona.shift => l.starterShift,
        Persona.freelancer => l.starterFreelancer,
      };
}

TimeOfDay _t(int h, [int m = 0]) => TimeOfDay(hour: h, minute: m);

/// Wake-up, bedtime and plannable window for [p]. Every one passes
/// `validateUsableWindow` (a bedtime at midnight counts as after it).
({TimeOfDay wake, TimeOfDay bed, TimeOfDay from, TimeOfDay until}) starterHours(
        Persona p) =>
    switch (p) {
      Persona.student => (
          wake: _t(7, 30),
          bed: _t(23, 30),
          from: _t(8),
          until: _t(23)
        ),
      Persona.office => (
          wake: _t(7),
          bed: _t(23),
          from: _t(7, 30),
          until: _t(22, 30)
        ),
      Persona.shift => (
          wake: _t(5),
          bed: _t(22),
          from: _t(5, 30),
          until: _t(21, 30)
        ),
      Persona.freelancer => (
          wake: _t(8),
          bed: _t(0),
          from: _t(8, 30),
          until: _t(23, 30)
        ),
    };

/// The fixed week for [p], Monday to Friday, named after it. Not saved.
WeekTemplate starterWeek(Persona p, AppLocalizations l) {
  final blocks = <TemplateBlock>[];
  void add(int fromH, int fromM, int toH, int toM, ActionType action,
      [String description = '']) {
    for (var day = 0; day < 5; day++) {
      blocks.add(TemplateBlock(
        templateId: 0,
        dayOfWeek: day,
        start: _t(fromH, fromM),
        end: _t(toH, toM),
        action: action,
        description: description,
      ));
    }
  }

  switch (p) {
    case Persona.student:
      add(9, 0, 14, 0, ActionType.learning, l.starterBlockClasses);
      add(14, 0, 15, 0, ActionType.meal);
    case Persona.office:
      add(8, 15, 9, 0, ActionType.commute);
      add(9, 0, 13, 0, ActionType.work);
      add(13, 0, 14, 0, ActionType.meal);
      add(14, 0, 17, 0, ActionType.work);
      add(17, 0, 17, 45, ActionType.commute);
    case Persona.shift:
      add(5, 30, 6, 0, ActionType.commute);
      add(6, 0, 14, 0, ActionType.work, l.starterBlockShift);
      add(14, 0, 14, 30, ActionType.commute);
    case Persona.freelancer:
      add(10, 0, 13, 0, ActionType.work);
      add(13, 0, 14, 0, ActionType.meal);
      add(15, 0, 18, 0, ActionType.work);
  }
  return WeekTemplate(name: p.label(l), blocks: blocks);
}

enum ObjectiveStarter { language, run, exam, reading }

extension ObjectiveStarterL10n on ObjectiveStarter {
  String label(AppLocalizations l) => switch (this) {
        ObjectiveStarter.language => l.starterObjLanguage,
        ObjectiveStarter.run => l.starterObjRun,
        ObjectiveStarter.exam => l.starterObjExam,
        ObjectiveStarter.reading => l.starterObjReading,
      };
}

/// The objective for [s], with one metric, deadline and weekly pace already
/// worked out (e.g. a language: 3 lessons a week for 26 weeks). Not saved.
Objective starterObjective(ObjectiveStarter s, AppLocalizations l,
    [DateTime? now]) {
  final today = DateUtils.dateOnly(now ?? DateTime.now());
  final (weeks, perWeek, minutes, unit, goal, metricName, metricUnit, once) =
      switch (s) {
    ObjectiveStarter.language => (
        26,
        3,
        30,
        l.starterUnitLessons,
        78.0,
        l.starterMetricLessons,
        l.starterUnitLessons,
        false
      ),
    ObjectiveStarter.run => (
        12,
        3,
        40,
        'km',
        10.0,
        l.starterMetricRuns,
        l.starterUnitRuns,
        true
      ),
    ObjectiveStarter.exam => (
        8,
        5,
        60,
        l.starterUnitSessions,
        40.0,
        l.starterMetricStudy,
        l.starterUnitSessions,
        false
      ),
    ObjectiveStarter.reading => (
        26,
        4,
        30,
        l.starterUnitBooks,
        6.0,
        l.starterMetricReading,
        l.starterUnitSessions,
        true
      ),
  };
  final deadline = today.add(Duration(days: weeks * 7));
  return Objective(
    name: s.label(l),
    unit: unit,
    goal: goal,
    deadline: deadline,
    metrics: [
      Metric(
        ObjectiveId: 0,
        name: metricName,
        unit: metricUnit,
        actionDescription: '',
        target: (weeks * perWeek).toDouble(),
        startDate: today,
        deadline: deadline,
        timePerAction: minutes.toDouble(),
        maxRepsPerDay: once ? 1 : null,
      ),
    ],
  );
}
