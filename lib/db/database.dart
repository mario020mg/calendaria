import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/models.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._();
  static Database? _db;
  AppDatabase._();

  Future<Database> get db async => _db ??= await _init();

  Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'ai_calendar.db');
    // Es buena práctica activar las Foreign Keys en SQLite
    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON;'),
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE user_config (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usable_start TEXT NOT NULL,
        usable_end TEXT NOT NULL,
        max_context_switches INTEGER NOT NULL,
        default_activation TEXT NOT NULL,
        transition_buffer_minutes INTEGER NOT NULL,
        energy_peak_start TEXT NOT NULL,
        energy_peak_end TEXT NOT NULL,
        energy_valley_start TEXT NOT NULL,
        energy_valley_end TEXT NOT NULL,
        ai_provider TEXT NOT NULL,
        ai_model TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE week_templates (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE template_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        template_id INTEGER NOT NULL,
        day_of_week INTEGER NOT NULL,
        start TEXT NOT NULL,
        end TEXT NOT NULL,
        action TEXT NOT NULL,
        description TEXT,
        priority INTEGER NOT NULL DEFAULT 2,
        is_free INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (template_id) REFERENCES week_templates(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE annual_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        month INTEGER NOT NULL,
        day INTEGER NOT NULL,
        prep_days INTEGER NOT NULL DEFAULT 0,
        notes TEXT,
        min_activation TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE post_event_actions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_id INTEGER NOT NULL,
        description TEXT NOT NULL,
        deadline_hours REAL NOT NULL DEFAULT 24,
        action_type TEXT NOT NULL,
        FOREIGN KEY (event_id) REFERENCES annual_events(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE Objectives (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        unit TEXT NOT NULL,
        goal REAL NOT NULL,
        deadline TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Objective_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        Objective_id INTEGER NOT NULL,
        date TEXT NOT NULL,
        value REAL NOT NULL,
        note TEXT,
        FOREIGN KEY (Objective_id) REFERENCES Objectives(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE day_plans (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        target_date TEXT NOT NULL UNIQUE,
        activation_level TEXT NOT NULL,
        context_switches INTEGER NOT NULL DEFAULT 0,
        ai_reasoning TEXT,
        warnings TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE day_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plan_id INTEGER NOT NULL,
        start TEXT NOT NULL,
        end TEXT NOT NULL,
        action TEXT NOT NULL,
        description TEXT,
        priority INTEGER NOT NULL DEFAULT 2,
        origin TEXT NOT NULL DEFAULT 'ai',
        is_free INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (plan_id) REFERENCES day_plans(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE metrics (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        Objective_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        unit TEXT NOT NULL,
        action_description TEXT NOT NULL,
        target REAL NOT NULL,
        current REAL NOT NULL,
        start_date TEXT NOT NULL,
        deadline TEXT NOT NULL,
        timePerAction REAL NOT NULL,
        FOREIGN KEY (Objective_id) REFERENCES Objectives(id) ON DELETE CASCADE
      )
    ''');
  }

  // ── UserConfig ─────────────────────────────────────────────────────────

  Future<UserConfig> getConfig() async {
    final d = await db;
    final rows = await d.query('user_config', limit: 1);
    if (rows.isEmpty) {
      const cfg = UserConfig();
      final id = await d.insert('user_config', cfg.toMap());
      return cfg.copyWith(id: id);
    }
    return UserConfig.fromMap(rows.first);
  }

  Future<void> saveConfig(UserConfig cfg) async {
    final d = await db;
    if (cfg.id == null) {
      await d.insert('user_config', cfg.toMap());
    } else {
      await d.update('user_config', cfg.toMap(),
          where: 'id = ?', whereArgs: [cfg.id]);
    }
  }

  // ── WeekTemplate ───────────────────────────────────────────────────────

  Future<List<WeekTemplate>> getTemplates() async {
    final d = await db;
    final rows = await d.query('week_templates');
    final templates = <WeekTemplate>[];

    for (final row in rows) {
      final t = WeekTemplate.fromMap(row);
      final blocks = await d.query('template_blocks',
          where: 'template_id = ?', whereArgs: [t.id]);

      templates.add(WeekTemplate(
        id: t.id,
        name: t.name,
        blocks: blocks.map(TemplateBlock.fromMap).toList(),
      ));
    }
    return templates;
  }

  Future<WeekTemplate> insertTemplate(WeekTemplate t) async {
    final d = await db;
    final id = await d.insert('week_templates', {'name': t.name});
    for (final b in t.blocks) {
      await d.insert(
          'template_blocks',
          TemplateBlock(
            templateId: id,
            dayOfWeek: b.dayOfWeek,
            start: b.start,
            end: b.end,
            action: b.action,
            description: b.description,
            priority: b.priority,
            isFree: b.isFree,
          ).toMap());
    }
    return WeekTemplate(id: id, name: t.name, blocks: t.blocks);
  }

  Future<void> updateTemplate(WeekTemplate t) async {
    final d = await db;
    await d.update('week_templates', {'name': t.name},
        where: 'id = ?', whereArgs: [t.id]);
    await d
        .delete('template_blocks', where: 'template_id = ?', whereArgs: [t.id]);
    for (final b in t.blocks) {
      await d.insert(
          'template_blocks',
          TemplateBlock(
            templateId: t.id!,
            dayOfWeek: b.dayOfWeek,
            start: b.start,
            end: b.end,
            action: b.action,
            description: b.description,
            priority: b.priority,
            isFree: b.isFree,
          ).toMap());
    }
  }

  Future<void> deleteTemplate(int id) async {
    final d = await db;
    await d.delete('week_templates', where: 'id = ?', whereArgs: [id]);
  }

  // ── AnnualEvent ────────────────────────────────────────────────────────

  Future<List<AnnualEvent>> getEvents() async {
    final d = await db;
    final rows = await d.query('annual_events');
    final events = <AnnualEvent>[];
    for (final row in rows) {
      final e = AnnualEvent.fromMap(row);
      final actions = await d.query('post_event_actions',
          where: 'event_id = ?', whereArgs: [e.id]);
      events.add(AnnualEvent(
        id: e.id,
        name: e.name,
        month: e.month,
        day: e.day,
        prepDays: e.prepDays,
        notes: e.notes,
        minActivation: e.minActivation,
        postActions: actions.map(PostEventAction.fromMap).toList(),
      ));
    }
    return events;
  }

  Future<AnnualEvent> insertEvent(AnnualEvent e) async {
    final d = await db;
    final id = await d.insert('annual_events', e.toMap());
    for (final p in e.postActions) {
      await d.insert(
          'post_event_actions',
          PostEventAction(
                  eventId: id,
                  description: p.description,
                  deadlineHours: p.deadlineHours,
                  actionType: p.actionType)
              .toMap());
    }
    return AnnualEvent(
        id: id,
        name: e.name,
        month: e.month,
        day: e.day,
        prepDays: e.prepDays,
        notes: e.notes,
        minActivation: e.minActivation,
        postActions: e.postActions);
  }

  Future<void> updateEvent(AnnualEvent e) async {
    final d = await db;
    await d
        .update('annual_events', e.toMap(), where: 'id = ?', whereArgs: [e.id]);
    await d
        .delete('post_event_actions', where: 'event_id = ?', whereArgs: [e.id]);
    for (final p in e.postActions) {
      await d.insert(
          'post_event_actions',
          PostEventAction(
                  eventId: e.id!,
                  description: p.description,
                  deadlineHours: p.deadlineHours,
                  actionType: p.actionType)
              .toMap());
    }
  }

  Future<void> deleteEvent(int id) async {
    final d = await db;
    await d.delete('annual_events', where: 'id = ?', whereArgs: [id]);
  }

  // ── Objectives ────────────────────────────────────────────────────────────

  Future<List<Objective>> getObjectives() async {
    final d = await db;
    final rows = await d.query('Objectives');
    final objectives = <Objective>[];
    for (final row in rows) {
      final m = Objective.fromMap(row);
      final entries = await d.query('Objective_entries',
          where: 'Objective_id = ?', whereArgs: [m.id], orderBy: 'date ASC');
      final metricRows = await d
          .query('metrics', where: 'Objective_id = ?', whereArgs: [m.id]);
      objectives.add(m.copyWith(
        history: entries.map(ObjectiveEntry.fromMap).toList(),
        metrics: metricRows.map(Metric.fromMap).toList(),
      ));
    }
    return objectives;
  }

  Future<void> updateObjective(Objective m) async {
    final d = await db;
    // Usamos m.toMap() para mantener la consistencia con el resto del código y tus modelos
    await d.update(
      'Objectives',
      m.toMap(),
      where: 'id = ?',
      whereArgs: [m.id],
    );
  }

  Future<Objective> insertObjective(Objective m) async {
    final d = await db;
    final id = await d.insert('Objectives', m.toMap());
    return m.copyWith(id: id);
  }

  Future<void> deleteObjective(int id) async {
    final d = await db;
    // Si configuras foreign_keys ON en el _init, estas eliminaciones manuales ya no harían falta,
    // pero las dejamos por seguridad si tus modelos no manejan la cascada interna.
    await d.delete('Objectives', where: 'id = ?', whereArgs: [id]);
  }

  // ── Objective entries ─────────────────────────────────────────────────────

  Future<ObjectiveEntry> addObjectiveEntry(ObjectiveEntry e) async {
    final d = await db;
    final id = await d.insert('Objective_entries', e.toMap());
    return e.copyWith(id: id);
  }

  // ── Indicators ─────────────────────────────────────────────────────────

  Future<Metric> insertIndicator(Metric ind) async {
    final d = await db;
    final id = await d.insert('metrics', ind.toMap());
    return ind.copyWith(id: id);
  }

  Future<void> updateIndicator(Metric ind) async {
    final d = await db;
    await d
        .update('metrics', ind.toMap(), where: 'id = ?', whereArgs: [ind.id]);
  }

  Future<void> deleteIndicatorsForObjective(int ObjectiveId) async {
    final d = await db;
    await d
        .delete('metrics', where: 'Objective_id = ?', whereArgs: [ObjectiveId]);
  }

  // ── DayPlan ────────────────────────────────────────────────────────────

  Future<DayPlan?> getPlanForDate(DateTime date) async {
    final d = await db;
    final dateStr = date.toIso8601String().substring(0, 10);
    final rows = await d
        .query('day_plans', where: 'target_date = ?', whereArgs: [dateStr]);
    if (rows.isEmpty) return null;
    final plan = DayPlan.fromMap(rows.first);
    final blocks = await d.query('day_blocks',
        where: 'plan_id = ?', whereArgs: [plan.id], orderBy: 'start ASC');
    return DayPlan(
      id: plan.id,
      targetDate: plan.targetDate,
      activationLevel: plan.activationLevel,
      contextSwitches: plan.contextSwitches,
      aiReasoning: plan.aiReasoning,
      warnings: plan.warnings,
      blocks: blocks.map(DayBlock.fromMap).toList(),
    );
  }

  Future<DayPlan> savePlan(DayPlan plan) async {
    final d = await db;
    final dateStr = plan.targetDate.toIso8601String().substring(0, 10);
    final existing = await d
        .query('day_plans', where: 'target_date = ?', whereArgs: [dateStr]);
    int id;
    if (existing.isNotEmpty) {
      id = existing.first['id'] as int;
      await d.delete('day_blocks', where: 'plan_id = ?', whereArgs: [id]);
      await d
          .update('day_plans', plan.toMap(), where: 'id = ?', whereArgs: [id]);
    } else {
      id = await d.insert('day_plans', plan.toMap());
    }
    for (final b in plan.blocks) {
      await d.insert(
          'day_blocks',
          DayBlock(
            planId: id,
            start: b.start,
            end: b.end,
            action: b.action,
            description: b.description,
            priority: b.priority,
            origin: b.origin,
            isFree: b.isFree,
          ).toMap());
    }
    return DayPlan(
      id: id,
      targetDate: plan.targetDate,
      activationLevel: plan.activationLevel,
      contextSwitches: plan.contextSwitches,
      aiReasoning: plan.aiReasoning,
      warnings: plan.warnings,
      blocks: plan.blocks,
    );
  }

  Future<List<DayPlan>> getRecentPlans({int limit = 7}) async {
    final d = await db;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final rows = await d.query(
      'day_plans',
      where: 'target_date < ?',
      whereArgs: [today],
      orderBy: 'target_date DESC',
      limit: limit,
    );
    final plans = <DayPlan>[];
    for (final row in rows) {
      final plan = DayPlan.fromMap(row);
      final blocks = await d.query(
        'day_blocks',
        where: 'plan_id = ?',
        whereArgs: [plan.id],
        orderBy: 'start ASC',
      );
      plans.add(DayPlan(
        id: plan.id,
        targetDate: plan.targetDate,
        activationLevel: plan.activationLevel,
        contextSwitches: plan.contextSwitches,
        aiReasoning: plan.aiReasoning,
        warnings: plan.warnings,
        blocks: blocks.map(DayBlock.fromMap).toList(),
      ));
    }
    return plans;
  }
}
