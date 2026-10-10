import '../../models/models.dart';
import '../app_database.dart';

class WeekTemplateDao {
  WeekTemplateDao(this._appDb);
  final AppDatabase _appDb;

  Future<List<WeekTemplate>> getTemplates() async {
    final d = await _appDb.db;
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

  // FIX (cycle #19): see the matching note on updateTemplate below --
  // insert-then-loop-insert is wrapped in a transaction for the same
  // atomicity reason (a mid-loop failure would otherwise leave the new
  // template row with only some of its blocks written).
  Future<WeekTemplate> insertTemplate(WeekTemplate t) async {
    final d = await _appDb.db;
    final id = await d.transaction((txn) async {
      final id = await txn.insert('week_templates', {'name': t.name});
      for (final b in t.blocks) {
        await txn.insert(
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
      return id;
    });
    return WeekTemplate(id: id, name: t.name, blocks: t.blocks);
  }

  // FIX (cycle #19): the delete-then-reinsert sequence below used to run as
  // separate, un-transactioned statements against `d` -- an error or app
  // kill mid-loop could leave the DB with the old template_blocks deleted
  // and only some of the new ones written. Wrapping it in `db.transaction`
  // makes the whole replace-blocks operation atomic.
  Future<void> updateTemplate(WeekTemplate t) async {
    final d = await _appDb.db;
    await d.transaction((txn) async {
      await txn.update('week_templates', {'name': t.name},
          where: 'id = ?', whereArgs: [t.id]);
      await txn.delete('template_blocks',
          where: 'template_id = ?', whereArgs: [t.id]);
      for (final b in t.blocks) {
        await txn.insert(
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
    });
  }

  Future<void> deleteTemplate(int id) async {
    final d = await _appDb.db;
    await d.delete('week_templates', where: 'id = ?', whereArgs: [id]);
  }
}
