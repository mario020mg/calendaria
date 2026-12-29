import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/utils/number_input.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:intl/intl.dart';
import '../db/daos/objective_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../services/calendar_engine/goal_indicators.dart';
import '../services/calendar_engine/objective_pacing.dart';
import '../theme/app_metrics.dart';
import '../widgets/animated_progress.dart';
import 'goal_tree_screen.dart';
import 'objective_form_screen.dart';

class ObjectiveDetailScreen extends StatefulWidget {
  final Objective objective;
  final ObjectiveDao? objectiveDao;

  /// Passed to the edit form (cycle #45). Defaults to a plain `AiService()`.
  final AiService? aiService;
  const ObjectiveDetailScreen(
      {super.key, required this.objective, this.objectiveDao, this.aiService});

  @override
  State<ObjectiveDetailScreen> createState() => _ObjectiveDetailScreenState();
}

class _ObjectiveDetailScreenState extends State<ObjectiveDetailScreen>
    with WidgetsBindingObserver {
  late final ObjectiveDao _dao;
  late Objective _objective;
  bool _isSaving = false;

  // Collapsed-section state
  bool _metricsExpanded = false;
  // Cycle #44: logging progress is why this screen is opened, so it starts
  // expanded. It still collapses after a successful save.
  bool _logExpanded = true;
  bool _historyExpanded = false;

  // Log form
  final _formKey = GlobalKey<FormState>();
  final _valueCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  // Indicator controllers — one per metric. Not final: an edit through the
  // form (cycle #45) can add or remove metrics.
  late List<TextEditingController> _indCtrl;

  @override
  void initState() {
    super.initState();
    _dao = widget.objectiveDao ?? Repository.instance.objective;
    _objective = widget.objective;
    _indCtrl = _objective.metrics
        .map((ind) => TextEditingController(text: formatDecimal(ind.current)))
        .toList();
    // The objective handed in may be a stale copy (e.g. blocks ticked on Hoy
    // since the list loaded): show what's in the database now.
    _reload(quiet: true);
    WidgetsBinding.instance.addObserver(this);
  }

  /// Back in the foreground: reps may have been marked done from the
  /// widget or a notification meanwhile.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reload(quiet: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _valueCtrl.dispose();
    _noteCtrl.dispose();
    for (final c in _indCtrl) {
      c.dispose();
    }
    super.dispose();
  }

  // ── DB helpers ─────────────────────────────────────────────────────────

  /// Re-reads the objective from the database. [quiet] (the refresh on open)
  /// keeps the copy already shown if that fails, without an error message.
  Future<void> _reload({bool quiet = false}) async {
    try {
      final updated = await _dao.getObjectives();
      if (!mounted) return;
      final fresh = updated.where((m) => m.id == _objective.id).firstOrNull;
      if (fresh == null) {
        if (quiet) return;
        throw StateError('Objective ${_objective.id} not found');
      }
      setState(() {
        _objective = fresh;
        if (_indCtrl.length != _objective.metrics.length) {
          // The metric list changed (edited through the form): rebuild the
          // controllers, disposing the old ones after this frame so no
          // still-mounted field is left holding a disposed controller.
          final old = _indCtrl;
          _indCtrl = _objective.metrics
              .map((ind) =>
                  TextEditingController(text: formatDecimal(ind.current)))
              .toList();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            for (final c in old) {
              c.dispose();
            }
          });
        } else {
          for (var i = 0; i < _objective.metrics.length; i++) {
            _indCtrl[i].text = formatDecimal(_objective.metrics[i].current);
          }
        }
      });
    } catch (e) {
      debugPrint('ObjectiveDetailScreen._reload failed: $e');
      if (mounted && !quiet) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.reloadError)));
      }
    }
  }

  /// Cycle #45: the visible way to edit an objective -- and, since cycle #46
  /// removed the list's long-press sheet, the only one. Reloads afterwards
  /// so edits show here.
  Future<void> _openEdit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ObjectiveFormScreen(
          objective: _objective,
          aiService: widget.aiService ?? AiService(),
          objectiveDao: _dao,
        ),
      ),
    );
    if (!mounted) return;
    await _reload();
  }

  Future<void> _addEntry() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      await _dao.addObjectiveEntry(ObjectiveEntry(
        ObjectiveId: _objective.id!,
        date: DateTime.now(),
        value: parseDecimal(_valueCtrl.text)!,
        note: _noteCtrl.text.trim(),
      ));
      _valueCtrl.clear();
      _noteCtrl.clear();
      setState(() => _logExpanded = false); // collapse after save
      await _reload();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${context.l10n.valueLogged} ✓')),
        );
      }
    } catch (e) {
      debugPrint('ObjectiveDetailScreen._addEntry failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.saveError)));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _saveIndicator(int index) async {
    final ind = _objective.metrics[index];
    final newVal = parseDecimal(_indCtrl[index].text);
    if (newVal == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${context.l10n.invalidNumber}.')),
      );
      return;
    }
    setState(() => _isSaving = true);
    try {
      // Read fresh and written in one transaction, so reps logged since this
      // screen loaded (widget, notification) aren't overwritten with stale
      // fields; the change counts as practice today (see Metric.practised).
      await _dao.setIndicatorCurrent(ind.id!, newVal);
      await _reload();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${context.l10n.indicatorUpdated} ✓')),
        );
      }
    } catch (e) {
      debugPrint('ObjectiveDetailScreen._saveIndicator failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.saveError)));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  /// A one-time task ticked or unticked: its count goes to its target or
  /// back to 0.
  Future<void> _setOneTimeDone(int index, bool done) async {
    final ind = _objective.metrics[index];
    _indCtrl[index].text = formatDecimal(done ? ind.target : 0);
    await _saveIndicator(index);
  }

  /// One task of an indicator: its name (when [showTitle]), how far it is,
  /// its pace, and its count to edit, or a tick box for a one-time task.
  Widget _taskRow(int i, {required bool showTitle}) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final ind = _objective.metrics[i];
    final title = GoalIndicators.taskTitle(ind);
    // Numbered only when the steps really go one after another.
    final step = _objective.sequential && !_objective.usesNeeds
        ? '${l.stepNumber(i + 1)} · '
        : '';
    if (GoalIndicators.isOneTime(ind)) {
      return CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        value: ind.isDone,
        onChanged: _isSaving || _objective.isLocked(ind)
            ? null
            : (v) => _setOneTimeDone(i, v ?? false),
        title: Text('$step$title',
            style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                decoration: ind.isDone ? TextDecoration.lineThrough : null)),
      );
    }
    final pct =
        ind.target > 0 ? (ind.current / ind.target).clamp(0.0, 1.0) : 0.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: showTitle
                  ? Text('$step$title',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500))
                  : const SizedBox.shrink(),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                '${formatDecimal(ind.target)} ${ind.unit}',
                textAlign: TextAlign.end,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        AnimatedProgressBar(
          value: pct,
          backgroundColor: cs.surfaceContainerHighest,
        ),
        const SizedBox(height: 6),
        _MetricPacingStatus(metric: ind, objective: _objective),
        const SizedBox(height: 8),
        // Editable current value
        Row(
          children: [
            // Cycle #56 (objective 5): was "Progreso actual:", which read
            // like "Registrar progreso" above.
            Text(l.currentLabel,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(width: 8),
            SizedBox(
              width: 80,
              child: TextFormField(
                controller: _indCtrl[i],
                // FIX (cycle #35): no digit-only formatter -- it silently
                // stripped non-numeric input before _saveIndicator's own
                // check could ever see it.
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
                decoration: InputDecoration(
                  isDense: true,
                  suffixText: ind.unit.length <= 3 ? ind.unit : null,
                ),
                onFieldSubmitted: (_) => _saveIndicator(i),
              ),
            ),
            const SizedBox(width: 6),
            // Cycle #49/#50: "Guardar" only shows while the value differs
            // from the stored one, compared as a number. Only the button
            // listens, not the field.
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _indCtrl[i],
              builder: (_, value, __) {
                final text = value.text.trim();
                if (text == formatDecimal(ind.current) ||
                    parseDecimal(text) == ind.current) {
                  return const SizedBox.shrink();
                }
                return FilledButton.tonal(
                  onPressed: _isSaving ? null : () => _saveIndicator(i),
                  style: FilledButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(l.save, style: const TextStyle(fontSize: 12)),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _confirmDelete() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        // Cycle #39: this deletes the whole objective (plus its metrics and
        // history), not a single metric -- "métrica" is reserved for an
        // objective's sub-metrics.
        title: Text(l.objectiveDelete),
        content: Text(l.objectiveDeleteBody(_objective.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                minimumSize: compactButtonSize,
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.remove),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _dao.deleteObjective(_objective.id!);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('ObjectiveDetailScreen._confirmDelete failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.deleteError)));
      }
    }
  }

  // ── Build ──────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final history = _objective.history.reversed.toList();
    final indicators = GoalIndicators.of(_objective, DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text(_objective.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l.objectiveEdit,
            onPressed: _isSaving ? null : _openEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l.objectiveDelete,
            color: cs.error,
            onPressed: _isSaving ? null : _confirmDelete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        children: [
          // ── Hero: current value ────────────────────────────────────────
          _HeroValue(objective: _objective),
          if (_objective.metrics.isNotEmpty) ...[
            const SizedBox(height: AppSpace.md),
            Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(Icons.account_tree_outlined,
                    color: Color(_objective.color)),
                title: Text(l.goalTreeOpen),
                subtitle: Text(l.goalTreeOpenHint),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GoalTreeScreen(
                        objective: _objective,
                        aiService: widget.aiService,
                        objectiveDao: _dao,
                      ),
                    ),
                  );
                  // The path may have been generated there.
                  if (mounted) await _reload(quiet: true);
                },
              ),
            ),
          ],
          const SizedBox(height: 20),
          // ── Log value section ──────────────────────────────────────────
          _CollapsibleSection(
            icon: Icons.add_circle_outline,
            title: l.logProgress,
            expanded: _logExpanded,
            onToggle: () => setState(() => _logExpanded = !_logExpanded),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _valueCtrl,
                    // FIX (cycle #35): the digit-only formatter this field
                    // used to have silently stripped any non-numeric
                    // keystroke down to an empty string before it ever
                    // reached the validator below, so the dedicated "Número
                    // inválido" message could never actually fire -- the
                    // same bug class cycle #34 fixed on
                    // objective_form_screen.dart's "Objetivo" field.
                    // keyboardType alone stays as the soft-keyboard hint.
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l.value,
                      suffixText: _objective.unit,
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l.enterValue;
                      }
                      if (parseDecimal(v) == null) return l.invalidNumber;
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _noteCtrl,
                    decoration: InputDecoration(labelText: l.noteOptional),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _isSaving ? null : _addEntry,
                      child: _isSaving
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l.add),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Indicators section ─────────────────────────────────────────
          // The parts right under the goal, each with its date and whether
          // it's on track; its tasks (the counters) inside.
          if (_objective.metrics.isNotEmpty)
            _CollapsibleSection(
              icon: Icons.flag_outlined,
              title: l.indicators, // cycle #53: was "Métricas"
              badge: '${indicators.length}',
              expanded: _metricsExpanded,
              onToggle: () =>
                  setState(() => _metricsExpanded = !_metricsExpanded),
              child: Column(
                children: [
                  for (final (k, ind) in indicators.indexed) ...[
                    _IndicatorHeader(
                      indicator: ind,
                      color: Color(_objective.color),
                    ),
                    const SizedBox(height: 8),
                    for (final m in ind.tasks)
                      Padding(
                        padding: const EdgeInsets.only(
                            left: AppSpace.md, bottom: AppSpace.sm),
                        child: _taskRow(
                          _objective.metrics.indexOf(m),
                          showTitle: ind.tasks.length > 1 ||
                              GoalIndicators.taskTitle(m) != ind.title,
                        ),
                      ),
                    if (k < indicators.length - 1) const Divider(height: 20),
                  ],
                ],
              ),
            ),

          const SizedBox(height: 8),

          // ── History section ────────────────────────────────────────────
          _CollapsibleSection(
            icon: Icons.history_rounded,
            title: l.history,
            badge: history.isNotEmpty ? '${history.length}' : null,
            expanded: _historyExpanded,
            onToggle: () =>
                setState(() => _historyExpanded = !_historyExpanded),
            child: history.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text(l.noEntriesYet,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: cs.onSurfaceVariant)),
                    ),
                  )
                : Column(
                    children: history
                        .map(
                            (e) => _HistoryRow(entry: e, unit: _objective.unit))
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Hero value widget ──────────────────────────────────────────────────────

class _HeroValue extends StatelessWidget {
  final Objective objective;
  const _HeroValue({required this.objective});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final history = [...objective.history]
      ..sort((a, b) => a.date.compareTo(b.date));
    final current = history.isNotEmpty ? history.last.value : null;
    final prev = history.length >= 2 ? history[history.length - 2].value : null;

    final displayValue = current == null ? '—' : formatDecimal(current);

    IconData? trendIcon;
    Color trendColor = cs.onSurfaceVariant;
    String trendLabel = '';
    if (prev != null && current != null) {
      final diff = current - prev;
      if (diff > 0) {
        trendIcon = Icons.trending_up_rounded;
        trendColor = cs.primary;
        trendLabel = '+${formatDecimal(diff.abs())}';
      } else if (diff < 0) {
        trendIcon = Icons.trending_down_rounded;
        trendColor = cs.error;
        trendLabel = '-${formatDecimal(diff.abs())}';
      } else {
        trendIcon = Icons.trending_flat_rounded;
        trendLabel = '=';
      }
    }

    return Card(
      color: cs.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.currentValue,
                      style: theme.textTheme.labelMedium?.copyWith(
                          color: cs.onPrimaryContainer.withValues(alpha: 0.7))),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        displayValue,
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                      if (objective.unit.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            objective.unit,
                            style: theme.textTheme.titleMedium?.copyWith(
                                color: cs.onPrimaryContainer
                                    .withValues(alpha: 0.8)),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (trendIcon != null)
              Column(
                children: [
                  Icon(trendIcon, size: 28, color: trendColor),
                  Text(trendLabel,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: trendColor)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// ── Collapsible section ────────────────────────────────────────────────────

class _CollapsibleSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? badge;
  final bool expanded;
  final VoidCallback onToggle;
  final Widget child;

  const _CollapsibleSection({
    required this.icon,
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.child,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 0),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header row — always visible
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(icon, size: 18, color: cs.primary),
                  const SizedBox(width: 10),
                  Text(title,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  if (badge != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: cs.secondaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(badge!,
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: cs.onSecondaryContainer)),
                    ),
                  ],
                  const Spacer(),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(Icons.keyboard_arrow_down_rounded,
                        color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),

          // Animated body
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: expanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: child,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

// ── History row ────────────────────────────────────────────────────────────

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry, required this.unit});
  final ObjectiveEntry entry;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 72,
            child: Text(
              DateFormat.yMMMd(context.dateLocale).format(entry.date),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: entry.note.isNotEmpty
                ? Text(entry.note,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: cs.onSurfaceVariant))
                : const SizedBox.shrink(),
          ),
          Text('${formatDecimal(entry.value)} $unit',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold, color: cs.primary)),
        ],
      ),
    );
  }
}

// ── Indicator header ───────────────────────────────────────────────────────
//
// One part right under the goal: its name, its date, how far its tasks are
// and whether that's on track (see GoalIndicators).
class _IndicatorHeader extends StatelessWidget {
  const _IndicatorHeader({required this.indicator, required this.color});
  final GoalIndicator indicator;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final i = indicator;
    final date = DateFormat.yMMMd(context.dateLocale).format(i.deadline);
    final (icon, text, tone) = i.isDone
        ? (Icons.check_circle, l.completed, cs.primary)
        : i.isLocked
            ? (Icons.lock_outline, l.indicatorBy(date), cs.onSurfaceVariant)
            : i.isBehind
                ? (
                    Icons.warning_amber_rounded,
                    l.indicatorBehindBy(i.behindPercent),
                    cs.error
                  )
                : (Icons.trending_up, l.onTrack, cs.primary);
    return Semantics(
      container: true,
      label: '${i.title}, ${l.indicatorBy(date)}, '
          '${(i.progress * 100).round()}%, $text',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(i.title,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 12),
              Text(l.indicatorBy(date),
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 6),
          AnimatedProgressBar(
            value: i.progress,
            color: color,
            backgroundColor: cs.surfaceContainerHighest,
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(icon, size: 14, color: tone),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  '${(i.progress * 100).round()}% · $text',
                  style: TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w600, color: tone),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Metric pacing status ───────────────────────────────────────────────────
//
// Reuses ObjectivePacing (the same source of truth used by ObjectiveCard in
// the objectives list and by the AI context builder) so this per-metric
// on-track indicator and improvement cue stay consistent with the rest of
// the app instead of duplicating the pacing math.
class _MetricPacingStatus extends StatelessWidget {
  const _MetricPacingStatus({required this.metric, required this.objective});
  final Metric metric;
  final Objective objective;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;

    // A later step of a step-by-step objective: not scheduled yet, so no
    // pace to judge.
    if (objective.isLocked(metric)) {
      final i = objective.metrics.indexOf(metric);
      // What it waits for: the branches not done yet, or the step before.
      final waits = objective.waitingFor(metric);
      final after = waits.isNotEmpty
          ? waits.join(', ')
          : i > 0
              ? GoalIndicators.taskTitle(objective.metrics[i - 1])
              : '';
      return Row(
        children: [
          Icon(Icons.lock_outline, size: 14, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Expanded(
            child: Text(l.afterStep(after),
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          ),
        ],
      );
    }

    if (metric.isDone) {
      return Row(
        children: [
          Icon(Icons.check_circle, size: 14, color: cs.primary),
          const SizedBox(width: 4),
          Text(l.completed,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: cs.primary)),
        ],
      );
    }

    // Whether it's on track is said once, by its indicator (see
    // _IndicatorHeader); a task only says how much a day it needs.
    final today = DateTime.now();
    final start = objective.paceStartOf(metric);
    final suggestion = ObjectivePacing.improvementSuggestion(metric, today,
        start: start, l: l);
    final isCurrentStep = identical(objective.currentStep, metric);
    final next = objective.nextStepAfter(metric);
    if (!isCurrentStep && suggestion == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isCurrentStep) ...[
          // An icon, not "▶": Android draws that character as an orange
          // emoji.
          Row(
            children: [
              Icon(Icons.play_arrow_rounded, size: 14, color: cs.primary),
              const SizedBox(width: 4),
              Text(l.currentStep,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: cs.primary)),
            ],
          ),
        ],
        if (suggestion != null) ...[
          if (isCurrentStep) const SizedBox(height: 4),
          Text(
            // A late step also eats into the time of the one after it.
            next != null && isCurrentStep
                ? '$suggestion ${l.otherwiseDelays(GoalIndicators.taskTitle(next))}'
                : suggestion,
            style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}
