import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../db/daos/objective_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/goal_palette.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../services/goal_context.dart';
import '../utils/number_input.dart';
import '../utils/unsaved_changes.dart';
import '../widgets/goal_loading.dart';

/// "Crear con IA": the user writes several goals in their own words, the AI
/// turns each into a full objective with its indicators
/// ([AiService.generateObjectives]), the user removes any they don't want,
/// and all of them are saved together ([ObjectiveDao.insertObjectives]).
/// Each one can be edited afterwards in the normal objective form.
class ObjectiveBuilderScreen extends StatefulWidget {
  final AiService aiService;
  final ObjectiveDao? objectiveDao;
  final UserConfigDao? userConfigDao;

  /// Text to start from (a goal that wasn't reached, and why).
  final String initialText;

  const ObjectiveBuilderScreen({
    super.key,
    required this.aiService,
    this.objectiveDao,
    this.userConfigDao,
    this.initialText = '',
  });

  @override
  State<ObjectiveBuilderScreen> createState() => _ObjectiveBuilderScreenState();
}

class _ObjectiveBuilderScreenState extends State<ObjectiveBuilderScreen> {
  final _textCtrl = TextEditingController();
  late final ObjectiveDao _dao;
  late final UserConfigDao _userConfigDao;

  /// The AI's objectives, under review. Null while still writing.
  List<Objective>? _drafts;
  bool _generating = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _dao = widget.objectiveDao ?? Repository.instance.objective;
    _userConfigDao = widget.userConfigDao ?? Repository.instance.userConfig;
    _textCtrl.text = widget.initialText;
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _generate() async {
    final text = _textCtrl.text.trim();
    if (text.isEmpty || _generating) return;
    FocusScope.of(context).unfocus();
    setState(() => _generating = true);
    // The objectives come back in the app's language.
    final locale = Localizations.localeOf(context);
    final l = context.l10n;
    try {
      // The time the user has and the goals already planned, over a year
      // (the deadlines aren't known yet).
      final goalCtx = await loadGoalContext(
          until: DateTime.now().add(const Duration(days: 365)));
      final drafts = await widget.aiService.generateObjectives(
        text: text,
        cfg: await _userConfigDao.getConfig(),
        locale: locale,
        spareMinutesPerDay: goalCtx.spareMinutesPerDay,
        otherGoals: goalCtx.otherGoals,
      );
      if (!mounted) return;
      if (drafts.isEmpty) {
        _snack(l.builderNoneFound);
      }
      setState(() => _drafts = drafts.isEmpty ? null : drafts);
    } catch (e) {
      if (mounted) _snack(AiService.describeError(e, l));
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  Future<void> _createAll() async {
    final drafts = _drafts;
    if (drafts == null || drafts.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      // Each new goal gets its own palette color, unused by the saved goals
      // and by the goals before it in this batch.
      final used = [for (final o in await _dao.getObjectives()) o.color];
      final colored = <Objective>[];
      for (final o in drafts) {
        final c = nextGoalColor(used);
        used.add(c);
        colored.add(o.copyWith(color: c));
      }
      await _dao.insertObjectives(colored);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      debugPrint('ObjectiveBuilderScreen._createAll failed: $e');
      if (mounted) {
        setState(() => _saving = false);
        _snack(context.l10n.saveError);
      }
    }
  }

  /// Leaving with text written or objectives under review asks first.
  Future<void> _onPopInvoked(bool didPop) async {
    if (didPop) return;
    final hasWork = _drafts != null || _textCtrl.text.trim().isNotEmpty;
    if (hasWork && !await confirmDiscardChanges(context)) return;
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final drafts = _drafts;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) => _onPopInvoked(didPop),
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.objectivesCreateWithAi)),
        body: drafts == null ? _buildWriting() : _buildReview(drafts),
      ),
    );
  }

  Widget _buildWriting() {
    final l = context.l10n;
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l.builderIntro,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _textCtrl,
          enabled: !_generating,
          minLines: 6,
          maxLines: 12,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: l.builderHint,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed:
              _generating || _textCtrl.text.trim().isEmpty ? null : _generate,
          icon: _generating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome),
          label: Text(_generating ? l.builderCreating : l.builderCreate),
        ),
        // The AI takes a while, more so with several goals: the same
        // animated star and messages as the introduction's demo.
        if (_generating) ...[
          const SizedBox(height: 32),
          Center(
            child: GoalLoading(messages: [
              l.demoLoading,
              l.demoLoadingProfile,
              l.demoLoadingActions,
              l.demoLoadingSteps,
            ]),
          ),
        ],
      ],
    );
  }

  Widget _buildReview(List<Objective> drafts) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l.builderReviewIntro,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        for (final o in drafts)
          _DraftCard(
            objective: o,
            onRemove: _saving
                ? null
                : () => setState(() {
                      final left = [...drafts]..remove(o);
                      _drafts = left.isEmpty ? null : left;
                    }),
          ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: _saving ? null : _createAll,
          child: _saving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l.builderCreateCount(drafts.length)),
        ),
        TextButton(
          onPressed: _saving ? null : () => setState(() => _drafts = null),
          child: Text(l.builderRewrite),
        ),
      ],
    );
  }
}

/// One objective the AI proposed: its goal, deadline and indicators.
class _DraftCard extends StatelessWidget {
  final Objective objective;
  final VoidCallback? onRemove;

  const _DraftCard({required this.objective, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final o = objective;
    final due = DateFormat.yMd(context.dateLocale).format(o.deadline);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                child: Text(o.name,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 18),
                tooltip: l.builderRemove,
                onPressed: onRemove,
              ),
            ]),
            Text(
              '${formatDecimal(o.goal)} ${o.unit} · ${l.untilDate(due)}'
              '${o.sequential ? ' · ${l.stepByStep}' : ''}',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            for (final (i, m) in o.metrics.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  '${o.sequential ? '${i + 1}.' : '•'} ${m.name} — '
                  '${formatDecimal(m.target)} ${m.unit}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            // Why it matters, how much practice it takes and, when the
            // deadline is too tight, a warning (see generateObjectives).
            if (o.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                o.description,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: cs.onSurfaceVariant),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
