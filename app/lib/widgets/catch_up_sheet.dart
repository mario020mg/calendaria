import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../db/daos/day_plan_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../utils/number_input.dart';

/// The goal blocks of [byDay] (`DayPlanDao.getUnconfirmedPastBlocks`) the
/// morning catch-up asks about: indicator blocks with planned reps and an
/// id. Free time and non-indicator blocks move no goal, so they are left
/// out. Days with nothing left are dropped.
Map<DateTime, List<DayBlock>> catchUpBlocks(
        Map<DateTime, List<DayBlock>> byDay) =>
    {
      for (final e in byDay.entries)
        if (e.value.any(_asked))
          e.key: [
            for (final b in e.value)
              if (_asked(b)) b
          ],
    };

bool _asked(DayBlock b) =>
    !b.isFree && b.id != null && b.metricId != null && b.reps != null;

/// Shows the morning catch-up for [byDay] (already filtered with
/// [catchUpBlocks]): each past block with "Done", "Part" (whole reps) and
/// "Skipped", plus "All done" and "All skipped" for the whole list. Every
/// answer is saved at once through `DayPlanDao.confirmPastBlock`, and pressing
/// another one changes it (`DayPlanDao.changePastBlock`). True once every
/// listed block is answered and the user goes on; false when the sheet was
/// closed before that.
Future<bool> showCatchUpSheet(
  BuildContext context, {
  required Map<DateTime, List<DayBlock>> byDay,
  required DayPlanDao dayPlanDao,
}) async {
  final done = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => CatchUpSheet(byDay: byDay, dayPlanDao: dayPlanDao),
  );
  return done == true;
}

class CatchUpSheet extends StatefulWidget {
  final Map<DateTime, List<DayBlock>> byDay;
  final DayPlanDao dayPlanDao;

  const CatchUpSheet({
    super.key,
    required this.byDay,
    required this.dayPlanDao,
  });

  @override
  State<CatchUpSheet> createState() => _CatchUpSheetState();
}

class _CatchUpSheetState extends State<CatchUpSheet> {
  /// Each answered block's outcome, by block id.
  final _answers = <int, BlockOutcome>{};

  /// The reps entered for each block answered "Part", by block id.
  final _partReps = <int, double>{};

  /// Block ids whose answer is being saved.
  final _saving = <int>{};

  /// True while "All done" or "All skipped" goes through the list.
  bool _answeringAll = false;

  int get _total => widget.byDay.values.fold(0, (n, l) => n + l.length);

  bool get _allAnswered => _answers.length >= _total;

  /// Pressing the current answer again changes nothing, except "Part", which
  /// asks for the reps again.
  Future<void> _answer(DayBlock block, BlockOutcome outcome) async {
    final id = block.id!;
    if (_saving.contains(id) || _answeringAll) return;
    if (_answers[id] == outcome && outcome != BlockOutcome.partial) return;
    double? reps;
    if (outcome == BlockOutcome.partial) {
      reps = await _askReps(block);
      if (reps == null || !mounted) return;
    }
    await _save(block, outcome, reps);
  }

  /// "All done" / "All skipped": answers every listed block, replacing the
  /// answers it already has. Stops at the first one that can't be saved.
  Future<void> _answerAll(BlockOutcome outcome) async {
    if (_answeringAll || _saving.isNotEmpty) return;
    setState(() => _answeringAll = true);
    for (final blocks in widget.byDay.values) {
      for (final b in blocks) {
        if (_answers[b.id!] == outcome) continue;
        if (!await _save(b, outcome, null)) {
          if (mounted) setState(() => _answeringAll = false);
          return;
        }
        if (!mounted) return;
      }
    }
    setState(() => _answeringAll = false);
  }

  /// Saves one answer: the first one for this block, or a change of it. False
  /// when it couldn't be saved.
  Future<bool> _save(DayBlock block, BlockOutcome outcome, double? reps) async {
    final id = block.id!;
    final changing = _answers.containsKey(id);
    setState(() => _saving.add(id));
    try {
      // A first answer returning false means the block was answered elsewhere
      // meanwhile: it is no longer waiting either way.
      if (changing) {
        if (!await widget.dayPlanDao.changePastBlock(id, outcome, reps: reps)) {
          return true;
        }
      } else {
        await widget.dayPlanDao.confirmPastBlock(id, outcome, reps: reps);
      }
      if (mounted) {
        setState(() {
          _answers[id] = outcome;
          if (reps != null) {
            _partReps[id] = reps;
          } else {
            _partReps.remove(id);
          }
        });
      }
      return true;
    } catch (e) {
      debugPrint('CatchUpSheet._save failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.blockStateSaveError)));
      }
      return false;
    } finally {
      if (mounted) setState(() => _saving.remove(id));
    }
  }

  /// Asks how many whole reps of [block] were done (0 up to its planned
  /// reps), starting from those already entered; null when cancelled.
  Future<double?> _askReps(DayBlock block) async {
    return showDialog<double>(
      context: context,
      builder: (_) => _RepsDialog(
        title: _label(block),
        max: block.reps!.floor(),
        initial: _partReps[block.id!],
      ),
    );
  }

  String _label(DayBlock b) => b.description.isNotEmpty
      ? b.description
      : b.action.localized(context.l10n);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final dateFmt = DateFormat.MMMEd(context.dateLocale);
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 16, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: cs.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(l.catchUpTitle,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(l.catchUpIntro, style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(height: 12),
            if (_total > 1) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('catchUpAllDone'),
                      onPressed: _answeringAll
                          ? null
                          : () => _answerAll(BlockOutcome.done),
                      icon: const Icon(Icons.done_all, size: 18),
                      label: Text(l.catchUpAllDone),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('catchUpAllSkipped'),
                      onPressed: _answeringAll
                          ? null
                          : () => _answerAll(BlockOutcome.skipped),
                      icon: const Icon(Icons.redo, size: 18),
                      label: Text(l.catchUpAllSkipped),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final e in widget.byDay.entries)
                    for (final b in e.value) _row(dateFmt.format(e.key), b),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: cs.primary,
                  foregroundColor: cs.onPrimary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _allAnswered && !_answeringAll && _saving.isEmpty
                    ? () => Navigator.pop(context, true)
                    : null,
                child: Text(l.catchUpContinue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String date, DayBlock b) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final id = b.id!;
    final answer = _answers[id];
    final busy = _saving.contains(id);
    Widget choice(BlockOutcome outcome, String text) {
      final chosen = answer == outcome;
      return Padding(
        padding: const EdgeInsets.only(right: 6),
        child: ChoiceChip(
          key: Key('catchUp_${id}_${outcome.name}'),
          label: Text(text),
          selected: chosen,
          selectedColor: cs.primary.withAlpha(90),
          materialTapTargetSize: MaterialTapTargetSize.padded,
          visualDensity: VisualDensity.standard,
          onSelected: busy || _answeringAll ? null : (_) => _answer(b, outcome),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date,
              style: TextStyle(
                  fontSize: 12,
                  color: cs.onSurfaceVariant.withValues(alpha: 0.8))),
          const SizedBox(height: 2),
          Text(_label(b), style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(l.catchUpReps(formatDecimal(b.reps!)),
              style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              choice(BlockOutcome.done, l.catchUpDone),
              choice(
                  BlockOutcome.partial,
                  _partReps[id] == null
                      ? l.catchUpPart
                      : '${l.catchUpPart} · ${formatDecimal(_partReps[id]!)}'),
              choice(BlockOutcome.skipped, l.catchUpSkipped),
              if (busy)
                const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Asks for a whole number of reps from 0 to [max]; pops with it, or with
/// null when cancelled.
class _RepsDialog extends StatefulWidget {
  final String title;
  final int max;
  final double? initial;

  const _RepsDialog({required this.title, required this.max, this.initial});

  @override
  State<_RepsDialog> createState() => _RepsDialogState();
}

class _RepsDialogState extends State<_RepsDialog> {
  late final _ctrl = TextEditingController(
      text: widget.initial == null ? '' : formatDecimal(widget.initial!));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return AlertDialog(
      backgroundColor: cs.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(widget.title),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          labelText: l.catchUpRepsDone,
          suffixText: '/ ${widget.max}',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _ctrl,
          builder: (_, v, __) {
            final n = int.tryParse(v.text);
            return FilledButton(
              style: FilledButton.styleFrom(
                  minimumSize: const Size(64, 48),
                  backgroundColor: cs.primary,
                  tapTargetSize: MaterialTapTargetSize.padded,
                  visualDensity: VisualDensity.standard),
              onPressed: n == null || n > widget.max
                  ? null
                  : () => Navigator.pop(context, n.toDouble()),
              child: Text(l.confirm),
            );
          },
        ),
      ],
    );
  }
}
