import 'package:flutter/material.dart';

import '../db/daos/objective_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import 'celebration.dart';

/// What to do after a goal that wasn't reached (see [showObjectiveReview]).
enum ReviewNext { nothing, newWithAi, retry }

/// Asks, once every indicator of [objective] is done, whether that reached
/// the goal, and saves the answer ([Objective.outcome]). When it didn't,
/// the user says what went wrong and may start a new goal from it. Returns
/// the saved objective and what to open next, or null if dismissed.
Future<(Objective, ReviewNext)?> showObjectiveReview(
  BuildContext context, {
  required Objective objective,
  required ObjectiveDao dao,
}) =>
    showModalBottomSheet<(Objective, ReviewNext)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReviewSheet(objective: objective, dao: dao),
    );

/// The same goal to try again from today: its indicators back at zero, and
/// as much time as it had the first time.
Objective retryObjective(Objective o, [DateTime? now]) {
  final today = DateUtils.dateOnly(now ?? DateTime.now());
  final start = o.metrics.isEmpty
      ? today
      : o.metrics
          .map((m) => DateUtils.dateOnly(m.startDate))
          .reduce((a, b) => a.isBefore(b) ? a : b);
  DateTime shifted(DateTime d) {
    final days = DateUtils.dateOnly(d).difference(start).inDays;
    return today.add(Duration(days: days < 7 ? 7 : days));
  }

  return Objective(
    name: o.name,
    description: o.description,
    unit: o.unit,
    goal: o.goal,
    deadline: shifted(o.deadline),
    sequential: o.sequential,
    metrics: [
      for (final m in o.metrics)
        Metric(
          ObjectiveId: 0,
          name: m.name,
          unit: m.unit,
          actionDescription: m.actionDescription,
          target: m.target,
          startDate: today,
          deadline: shifted(m.deadline),
          timePerAction: m.timePerAction,
          maxRepsPerDay: m.maxRepsPerDay,
          learningRate: m.learningRate,
          timeFrom: m.timeFrom,
          timeTo: m.timeTo,
          isPriority: m.isPriority,
          // The skill built the first time stays, faded by the time since.
          practice: m.levelOn(today),
          lastPracticed: today,
        ),
    ],
  );
}

class _ReviewSheet extends StatefulWidget {
  final Objective objective;
  final ObjectiveDao dao;

  const _ReviewSheet({required this.objective, required this.dao});

  @override
  State<_ReviewSheet> createState() => _ReviewSheetState();
}

class _ReviewSheetState extends State<_ReviewSheet> {
  final _noteCtrl = TextEditingController();
  bool _missed = false;
  bool _saving = false;

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _save(ObjectiveOutcome outcome, ReviewNext next) async {
    if (_saving) return;
    setState(() => _saving = true);
    final saved = widget.objective
        .copyWith(outcome: outcome, outcomeNote: _noteCtrl.text.trim());
    try {
      await widget.dao.updateObjective(saved);
      if (!mounted) return;
      // On the root overlay, so it keeps playing as the sheet closes.
      if (outcome == ObjectiveOutcome.achieved) celebrate(context, burst: true);
      Navigator.pop(context, (saved, next));
    } catch (e) {
      debugPrint('ObjectiveReview._save failed: $e');
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.saveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.reviewTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l.reviewQuestion(widget.objective.name),
              style: theme.textTheme.bodyMedium?.copyWith(color: muted)),
          const SizedBox(height: 20),
          if (!_missed) ...[
            FilledButton.icon(
              onPressed: _saving
                  ? null
                  : () => _save(ObjectiveOutcome.achieved, ReviewNext.nothing),
              icon: const Icon(Icons.emoji_events_outlined),
              label: Text(l.reviewYes),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _saving ? null : () => setState(() => _missed = true),
              child: Text(l.reviewNo),
            ),
          ] else ...[
            TextField(
              controller: _noteCtrl,
              autofocus: true,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.reviewWhatWrong,
                hintText: l.reviewWhatWrongHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _saving
                  ? null
                  : () => _save(ObjectiveOutcome.missed, ReviewNext.newWithAi),
              icon: const Icon(Icons.auto_awesome),
              label: Text(l.reviewNewWithAi),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _saving
                  ? null
                  : () => _save(ObjectiveOutcome.missed, ReviewNext.retry),
              icon: const Icon(Icons.replay),
              label: Text(l.reviewRetry),
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: _saving
                  ? null
                  : () => _save(ObjectiveOutcome.missed, ReviewNext.nothing),
              child: Text(l.reviewJustSave),
            ),
          ],
        ],
      ),
    );
  }
}
