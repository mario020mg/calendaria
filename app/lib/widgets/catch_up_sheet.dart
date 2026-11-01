import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../db/daos/day_plan_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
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
/// "Skipped". Every answer is saved at once through
/// `DayPlanDao.confirmPastBlock`. True once every listed block is answered
/// and the user goes on; false when the sheet was closed before that.
Future<bool> showCatchUpSheet(
  BuildContext context, {
  required Map<DateTime, List<DayBlock>> byDay,
  required DayPlanDao dayPlanDao,
}) async {
  final done = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF13131A),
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

  /// Block ids whose answer is being saved.
  final _saving = <int>{};

  int get _total => widget.byDay.values.fold(0, (n, l) => n + l.length);

  bool get _allAnswered => _answers.length >= _total;

  Future<void> _answer(DayBlock block, BlockOutcome outcome) async {
    final id = block.id!;
    if (_saving.contains(id) || _answers.containsKey(id)) return;
    double? reps;
    if (outcome == BlockOutcome.partial) {
      reps = await _askReps(block);
      if (reps == null || !mounted) return;
    }
    setState(() => _saving.add(id));
    try {
      // False means the block was answered elsewhere meanwhile: it is no
      // longer waiting either way.
      await widget.dayPlanDao.confirmPastBlock(id, outcome, reps: reps);
      if (mounted) setState(() => _answers[id] = outcome);
    } catch (e) {
      debugPrint('CatchUpSheet._answer failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.blockStateSaveError)));
      }
    } finally {
      if (mounted) setState(() => _saving.remove(id));
    }
  }

  /// Asks how many whole reps of [block] were done (0 up to its planned
  /// reps); null when cancelled.
  Future<double?> _askReps(DayBlock block) async {
    final l = context.l10n;
    final max = block.reps!.floor();
    final ctrl = TextEditingController();
    final reps = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A26),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(_label(block)),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l.catchUpRepsDone,
            suffixText: '/ $max',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.cancel),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: ctrl,
            builder: (_, v, __) {
              final n = int.tryParse(v.text);
              return FilledButton(
                style: FilledButton.styleFrom(
                    minimumSize: compactButtonSize,
                    backgroundColor: const Color(0xFF7C6AF7)),
                onPressed: n == null || n > max
                    ? null
                    : () => Navigator.pop(ctx, n.toDouble()),
                child: Text(l.confirm),
              );
            },
          ),
        ],
      ),
    );
    ctrl.dispose();
    return reps;
  }

  String _label(DayBlock b) => b.description.isNotEmpty
      ? b.description
      : b.action.localized(context.l10n);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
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
                  color: const Color(0xFF2E2E40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(l.catchUpTitle,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(l.catchUpIntro,
                style: const TextStyle(color: Color(0xFF9090A8))),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final e in widget.byDay.entries)
                    for (final b in e.value)
                      _row(dateFmt.format(e.key), b),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C6AF7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed:
                    _allAnswered ? () => Navigator.pop(context, true) : null,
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
    final id = b.id!;
    final answer = _answers[id];
    final busy = _saving.contains(id);
    Widget choice(BlockOutcome outcome, String text) {
      final chosen = answer == outcome;
      return Padding(
        padding: const EdgeInsets.only(right: 6),
        child: ChoiceChip(
          label: Text(text),
          selected: chosen,
          selectedColor: const Color(0xFF7C6AF7).withAlpha(90),
          onSelected:
              answer != null || busy ? null : (_) => _answer(b, outcome),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date,
              style: const TextStyle(fontSize: 12, color: Color(0xFF8A8AA8))),
          const SizedBox(height: 2),
          Text(_label(b), style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(l.catchUpReps(formatDecimal(b.reps!)),
              style: const TextStyle(fontSize: 13, color: Color(0xFF9090A8))),
          const SizedBox(height: 8),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              choice(BlockOutcome.done, l.catchUpDone),
              choice(BlockOutcome.partial, l.catchUpPart),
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
