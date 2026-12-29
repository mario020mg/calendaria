import 'package:flutter/material.dart';
import '../db/daos/annual_event_dao.dart';
import '../db/daos/objective_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../db/daos/week_template_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../theme/app_theme.dart';
import '../services/calendar_engine/objective_difficulty.dart';
import '../services/objective_demo.dart';
import '../services/starters.dart';
import '../widgets/difficulty_card.dart';
import '../widgets/objective_card.dart';
import '../widgets/objective_review_sheet.dart';
import '../widgets/starter_chips.dart';
import 'objective_builder_screen.dart';
import 'objective_detail_screen.dart';
import 'objective_form_screen.dart';

class ObjectivesScreen extends StatefulWidget {
  final AiService aiService;
  final ObjectiveDao? objectiveDao;
  final UserConfigDao? userConfigDao;
  final WeekTemplateDao? weekTemplateDao;
  final AnnualEventDao? annualEventDao;

  /// Fires when the list should be re-read -- HomeScreen notifies it each
  /// time the Objetivos tab is opened, since the tab stays alive in an
  /// IndexedStack while blocks ticked on Hoy change the progress.
  final Listenable? refresh;

  const ObjectivesScreen({
    super.key,
    required this.aiService,
    this.objectiveDao,
    this.userConfigDao,
    this.weekTemplateDao,
    this.annualEventDao,
    this.refresh,
  });

  @override
  State<ObjectivesScreen> createState() => _ObjectivesScreenState();
}

class _ObjectivesScreenState extends State<ObjectivesScreen> {
  List<Objective> _objectives = [];
  DifficultyReport? _difficulty;
  // The goal written in the introduction's demo, offered as the first
  // starter while there are no objectives.
  ObjectiveDemo? _demo;
  late final ObjectiveDao _dao;
  late final UserConfigDao _userConfigDao;
  late final WeekTemplateDao _weekTemplateDao;
  late final AnnualEventDao _annualEventDao;

  @override
  void initState() {
    super.initState();
    _dao = widget.objectiveDao ?? Repository.instance.objective;
    _userConfigDao = widget.userConfigDao ?? Repository.instance.userConfig;
    _weekTemplateDao =
        widget.weekTemplateDao ?? Repository.instance.weekTemplate;
    _annualEventDao = widget.annualEventDao ?? Repository.instance.annualEvent;
    widget.refresh?.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    widget.refresh?.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    try {
      // A rep over 2 hours saved before that limit existed becomes more,
      // shorter reps first (see ObjectiveDao.splitLongReps).
      await _dao.splitLongReps();
      final m = await _dao.getObjectives();
      final demo = await ObjectiveDemoService.instance.saved();
      if (mounted) {
        setState(() {
          _objectives = m;
          _demo = demo;
        });
      }
    } catch (e) {
      debugPrint('ObjectivesScreen._load failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.objectivesLoadError)),
        );
      }
      return;
    }
    await _loadDifficulty();
  }

  /// The difficulty card is extra information: if its data fails to load,
  /// the list still shows, just without the card.
  Future<void> _loadDifficulty() async {
    try {
      final report = ObjectiveDifficulty.assess(
        objectives: _objectives,
        cfg: await _userConfigDao.getConfig(),
        templates: await _weekTemplateDao.getTemplates(),
        events: await _annualEventDao.getEvents(),
        today: DateTime.now(),
      );
      if (mounted) setState(() => _difficulty = report);
    } catch (e) {
      debugPrint('ObjectivesScreen._loadDifficulty failed: $e');
    }
  }

  Future<void> _openCreate([Objective? starter]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ObjectiveFormScreen(
          aiService: widget.aiService,
          objectiveDao: _dao,
          starter: starter,
          usedColors: [for (final o in _objectives) o.color],
        ),
      ),
    );
    _load();
  }

  Future<void> _openBuilder() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ObjectiveBuilderScreen(
          aiService: widget.aiService,
          objectiveDao: _dao,
          userConfigDao: _userConfigDao,
        ),
      ),
    );
    _load();
  }

  /// Every indicator of [o] is done: did that reach the goal? When it
  /// didn't, a new goal can start from what went wrong.
  Future<void> _review(Objective o) async {
    final result = await showObjectiveReview(context, objective: o, dao: _dao);
    if (result == null || !mounted) return;
    final (saved, next) = result;
    final l = context.l10n;
    switch (next) {
      case ReviewNext.nothing:
        if (saved.outcome == ObjectiveOutcome.achieved) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l.reviewCongrats)));
        }
      case ReviewNext.newWithAi:
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ObjectiveBuilderScreen(
              aiService: widget.aiService,
              objectiveDao: _dao,
              userConfigDao: _userConfigDao,
              initialText: l.reviewAiPrompt(saved.name,
                  saved.outcomeNote.isEmpty ? '—' : saved.outcomeNote),
            ),
          ),
        );
      case ReviewNext.retry:
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ObjectiveFormScreen(
              aiService: widget.aiService,
              objectiveDao: _dao,
              starter: retryObjective(saved),
              usedColors: [for (final o in _objectives) o.color],
            ),
          ),
        );
    }
    _load();
  }

  // Cycle #46 (objective 5): no long-press "Editar/Eliminar" sheet here any
  // more. Editing and deleting live only in the detail screen's AppBar, and
  // the tap handler below reloads the list when that screen closes.

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(l.navObjectives,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            tooltip: l.objectivesCreateWithAi,
            onPressed: _openBuilder,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l.objectivesNew,
            onPressed: _openCreate,
          ),
        ],
      ),
      // Cycle #52 (objective 5): the empty state says what to do and has a
      // create button, like the events screen's.
      body: _objectives.isEmpty
          ? Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('📈', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 12),
                      Text(l.objectivesEmpty,
                          style: TextStyle(color: AppColors.onSurface)),
                      const SizedBox(height: 8),
                      Text(l.objectivesEmptyHint,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 13,
                              color:
                                  AppColors.onSurface.withValues(alpha: 0.75))),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: _openCreate,
                        icon: const Icon(Icons.flag_outlined),
                        label: Text(l.objectivesNew),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: _openBuilder,
                        icon: const Icon(Icons.auto_awesome),
                        label: Text(l.objectivesWriteSeveralWithAi),
                      ),
                      const SizedBox(height: 24),
                      // A starter opens the form filled in, ready to save.
                      StarterChips(items: [
                        if (_demo case final demo?)
                          (
                            '✨ ${demo.name}',
                            () => _openCreate(demo.toObjective())
                          ),
                        for (final s in ObjectiveStarter.values)
                          (
                            s.label(l),
                            () => _openCreate(starterObjective(s, l))
                          ),
                      ]),
                    ],
                  ),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _objectives.length + (_difficulty == null ? 0 : 1),
              itemBuilder: (_, index) {
                final difficulty = _difficulty;
                if (difficulty != null && index == 0) {
                  return DifficultyCard(report: difficulty);
                }
                final i = difficulty == null ? index : index - 1;
                return GestureDetector(
                  onTap: () async {
                    if (_objectives[i].needsReview) {
                      await _review(_objectives[i]);
                      return;
                    }
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ObjectiveDetailScreen(
                          objective: _objectives[i],
                          objectiveDao: _dao,
                          aiService: widget.aiService,
                        ),
                      ),
                    );
                    _load();
                  },
                  child: ObjectiveCard(objective: _objectives[i]),
                );
              },
            ),
    );
  }
}
