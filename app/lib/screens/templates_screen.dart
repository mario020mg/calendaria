import 'package:ai_calendar/db/repository.dart';
import 'package:flutter/material.dart';
import '../db/daos/week_template_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/starters.dart';
import '../theme/app_theme.dart';
import '../widgets/starter_chips.dart';
import 'template_form_screen.dart';

class TemplatesScreen extends StatefulWidget {
  final WeekTemplateDao? weekTemplateDao;
  const TemplatesScreen({super.key, this.weekTemplateDao});

  @override
  State<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends State<TemplatesScreen> {
  List<WeekTemplate> _templates = [];
  late final WeekTemplateDao _dao;

  @override
  void initState() {
    super.initState();
    _dao = widget.weekTemplateDao ?? Repository.instance.weekTemplate;
    _load();
  }

  Future<void> _load() async {
    try {
      final t = await _dao.getTemplates();
      if (mounted) setState(() => _templates = t);
    } catch (e) {
      debugPrint('TemplatesScreen._load failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.templatesLoadError)),
        );
      }
    }
  }

  // Cycle #52 (objective 5): deleting a template lives only in the form's
  // AppBar ("Eliminar semana tipo"), like objectives and events. The list
  // used to have a hidden swipe-to-delete.

  Future<void> _openForm(
      [WeekTemplate? template, WeekTemplate? starter]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => TemplateFormScreen(
              template: template, starter: starter, weekTemplateDao: _dao)),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.templatesTitle,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(l.templatesSubtitle,
                style: TextStyle(fontSize: 13, color: AppColors.onSurface)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, size: 28),
            tooltip: l.templatesNew,
            onPressed: _openForm,
          ),
        ],
      ),
      // Cycle #52 (objective 5): the empty state says what the screen is for
      // and has a create button, like the events screen's.
      body: _templates.isEmpty
          ? Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('📋', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 12),
                      Text(l.templatesEmpty,
                          style: TextStyle(color: AppColors.onSurface)),
                      const SizedBox(height: 8),
                      Text(l.templatesEmptyHint,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13,
                              color:
                                  AppColors.onSurface.withValues(alpha: 0.75))),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: _openForm,
                        icon: const Icon(Icons.edit_calendar_outlined),
                        label: Text(l.templatesNew),
                      ),
                      const SizedBox(height: 24),
                      // A starter opens the form filled in, ready to save.
                      StarterChips(items: [
                        for (final p in Persona.values)
                          (
                            p.label(l),
                            () => _openForm(null, starterWeek(p, l))
                          ),
                      ]),
                    ],
                  ),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _templates.length,
              itemBuilder: (_, i) {
                final t = _templates[i];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _openForm(t),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(t.name,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                              Icon(Icons.chevron_right,
                                  size: 18, color: AppColors.onSurface),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ...List.generate(7, (dow) {
                            final blocks = t.blocksForDay(dow);
                            if (blocks.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 35,
                                    child: Text(
                                      weekdayShort(context, dow),
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.onSurface
                                            .withValues(alpha: 0.75),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Wrap(
                                      spacing: 4,
                                      runSpacing: 4,
                                      children: blocks
                                          .map((b) => Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 6,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: b.action.color
                                                      .withValues(alpha: 0.15),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                child: Text(
                                                  '${b.action.icon} ${b.description.isNotEmpty ? b.description : b.action.localized(l)}',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                    color: b.action.color,
                                                  ),
                                                ),
                                              ))
                                          .toList(),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
