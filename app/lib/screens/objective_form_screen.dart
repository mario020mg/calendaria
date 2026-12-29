import 'package:ai_calendar/db/daos/objective_dao.dart';
import 'package:ai_calendar/db/daos/user_config_dao.dart';
import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/time_utils.dart';
import 'package:ai_calendar/services/goal_context.dart';
import 'package:ai_calendar/utils/number_input.dart';
import 'package:ai_calendar/utils/rep_split.dart';
import 'package:ai_calendar/utils/step_deadlines.dart';
import 'package:ai_calendar/utils/unsaved_changes.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:intl/intl.dart';
import '../l10n/l10n.dart';
import '../models/goal_palette.dart';
import '../models/models.dart';
import '../widgets/goal_loading.dart';

// ── Validation ─────────────────────────────────────────────────────────────────
//
// Pure functions so the save-blocking rules below can be unit-tested without
// pumping the widget tree. Both guard data that ObjectivePacing depends on:
// a metric deadline past its objective's deadline, or an objective with no
// metrics at all, would silently produce nonsensical pacing figures. Their
// messages are in [AppLocalizations] `l`'s language (the device's when
// omitted).

/// Returns an error message if [metricDeadline] falls after
/// [objectiveDeadline], or `null` if it's a valid deadline for the metric.
///
/// Compares calendar dates only (ignoring time-of-day): both deadlines
/// default to `DateTime.now().add(...)` evaluated at different moments
/// while the user fills out the form, so a time-of-day-sensitive comparison
/// would flag same-day deadlines that only differ by the few seconds
/// between opening the form and adding an indicator.
String? validateMetricDeadline({
  required DateTime objectiveDeadline,
  required DateTime metricDeadline,
  AppLocalizations? l,
}) {
  final objectiveDate = DateUtils.dateOnly(objectiveDeadline);
  final metricDate = DateUtils.dateOnly(metricDeadline);
  if (metricDate.isAfter(objectiveDate)) {
    return (l ?? deviceL10n()).metricDeadlineAfterObjective;
  }
  return null;
}

/// Returns a metric's deadline after its objective's deadline moves from
/// [oldObjective] to [newObjective].
///
/// A metric that was tracking the old objective deadline (same calendar day)
/// follows it, and one that would now fall after the new deadline is clamped
/// to it. A metric deadline the user set earlier than both is kept. Without
/// this, moving the objective earlier left every metric past it and
/// [validateMetricDeadline] blocked the save (cycle #42).
DateTime syncMetricDeadline({
  required DateTime oldObjective,
  required DateTime newObjective,
  required DateTime metric,
}) {
  final metricDate = DateUtils.dateOnly(metric);
  if (DateUtils.isSameDay(metric, oldObjective) ||
      metricDate.isAfter(DateUtils.dateOnly(newObjective))) {
    return newObjective;
  }
  return metric;
}

/// Returns an error message if there isn't at least one metric, or `null`
/// if [metricCount] is valid.
String? validateHasMetrics(int metricCount, [AppLocalizations? l]) {
  if (metricCount == 0) {
    return (l ?? deviceL10n()).addAtLeastOneIndicator;
  }
  return null;
}

/// Returns an error message if any two entries in [names] are the same
/// after trimming (case-sensitive), or `null` if every name is unique.
///
/// Metric names are shown throughout the metrics list/pacing UI and used
/// as `Metric.engineId`'s fallback lookup key before a metric has an id
/// (see lib/models/README.md), so two indicators saved with the same name
/// are ambiguous, not just visually confusing.
String? validateNoDuplicateMetricNames(List<String> names,
    [AppLocalizations? l]) {
  final seen = <String>{};
  for (final raw in names) {
    final name = raw.trim();
    if (!seen.add(name)) {
      return (l ?? deviceL10n()).duplicateIndicatorNames;
    }
  }
  return null;
}

// ── Widget ─────────────────────────────────────────────────────────────────────

class ObjectiveFormScreen extends StatefulWidget {
  final Objective? objective;
  final AiService aiService;
  final ObjectiveDao? objectiveDao;
  final UserConfigDao? userConfigDao;

  /// A new objective prefilled from a starter (`services/starters.dart`) or
  /// the introduction's demo; saved as new. Ignored when [objective] is set.
  final Objective? starter;

  /// The colors of the goals that already exist. A new goal starts with the
  /// first palette color not among them (see [nextGoalColor]).
  final List<int> usedColors;

  const ObjectiveFormScreen({
    super.key,
    this.objective,
    required this.aiService,
    this.objectiveDao,
    this.userConfigDao,
    this.starter,
    this.usedColors = const [],
  });

  @override
  State<ObjectiveFormScreen> createState() => _ObjectiveFormScreenState();
}

// ── State ──────────────────────────────────────────────────────────────────────

class _ObjectiveFormScreenState extends State<ObjectiveFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _unitCtrl = TextEditingController();
  final _goalCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _initCtrl = TextEditingController();

  DateTime _deadline = DateTime.now().add(const Duration(days: 90));

  /// The goal's color (ARGB, from [kGoalPalette]). Edit mode keeps the goal's
  /// own; a new goal starts with an unused palette color.
  late int _color;
  bool _isSaving = false;
  bool _isGenerating = false;

  /// From the last AI suggestion: how much practice the goal takes, and a
  /// warning when that doesn't fit before the deadline.
  String _aiDose = '';
  String _aiWarning = '';

  /// Cycle #48 (objective 5): create mode hides the optional "Descripción"
  /// and "Valor inicial" behind a one-way "Más opciones" button. Edit mode
  /// starts expanded. UI state only, so it's left out of [_snapshot].
  late bool _showDetails;

  final List<_IndicatorDraft> _metrics = [];

  /// "Por pasos": the indicators are done one after another, in list order
  /// (see Objective.sequential).
  bool _sequential = false;

  late final ObjectiveDao _dao;
  late final UserConfigDao _userConfigDao;

  bool get _isEdit => widget.objective != null;

  @override
  void initState() {
    super.initState();
    _dao = widget.objectiveDao ?? Repository.instance.objective;
    _userConfigDao = widget.userConfigDao ?? Repository.instance.userConfig;
    _showDetails = _isEdit;
    _color = widget.objective?.color ?? nextGoalColor(widget.usedColors);
    final m = widget.objective ?? widget.starter;
    if (m != null) {
      _nameCtrl.text = m.name;
      _unitCtrl.text = m.unit;
      _goalCtrl.text = m.goal.toString();
      _descCtrl.text = m.description;
      _deadline = m.deadline;
      _sequential = m.sequential;
      for (final ind in m.metrics) {
        _metrics.add(_IndicatorDraft.fromIndicator(ind));
      }
    }
    // A starter isn't saved yet, so going back asks first.
    _initialSnapshot = widget.objective == null && widget.starter != null
        ? const []
        : _snapshot();
  }

  // ── Unsaved changes (cycle #45) ───────────────────────────────────────────

  late final List<Object?> _initialSnapshot;

  /// Every value `_save` would write, flattened for [hasUnsavedChanges].
  /// UI-only state (the "Más opciones" toggles) is left out on purpose.
  List<Object?> _snapshot() => [
        _nameCtrl.text,
        _descCtrl.text,
        _unitCtrl.text,
        _goalCtrl.text,
        _initCtrl.text,
        snapshotDate(_deadline),
        _color,
        _sequential,
        _metrics.length,
        for (final d in _metrics) ...d.snapshot(),
      ];

  /// PopScope blocks every back press, and this decides: an unchanged form
  /// pops at once, a changed one asks first. Checking at pop time means no
  /// per-keystroke rebuild. `_save`'s own `Navigator.pop` isn't blocked by
  /// PopScope, so it arrives here with `didPop == true` and is left alone.
  Future<void> _onPopInvoked(bool didPop) async {
    if (didPop) return;
    if (hasUnsavedChanges(_initialSnapshot, _snapshot()) &&
        !await confirmDiscardChanges(context)) {
      return;
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _unitCtrl.dispose();
    _goalCtrl.dispose();
    _descCtrl.dispose();
    _initCtrl.dispose();
    for (final d in _metrics) {
      d.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final lastDate = now.add(const Duration(days: 365 * 10));
    // If the stored deadline is already overdue, `showDatePicker` would
    // otherwise assert `initialDate` is on/after `firstDate` -- relax the
    // floor to the (past) deadline itself so editing an overdue objective's
    // deadline doesn't crash (cycle #21 fix).
    final firstDate = _deadline.isBefore(now) ? _deadline : now;
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() {
        // Metric deadlines follow the objective's (cycle #42), so a hidden
        // metric deadline can't silently end up past the new one.
        for (final d in _metrics) {
          d.deadline = syncMetricDeadline(
            oldObjective: _deadline,
            newObjective: picked,
            metric: d.deadline,
          );
        }
        _deadline = picked;
      });
    }
  }

  void _addIndicator() {
    // FIX (cycle #34): _IndicatorDraft()'s field initializer always defaults
    // `deadline` to `now + 90 days`, regardless of the objective being
    // edited. For a brand-new objective that happens to match this screen's
    // own 90-day `_deadline` default, so it's invisible there -- but editing
    // an *existing* objective with a shorter deadline and adding a new
    // indicator used to produce a metric deadline *after* the objective's
    // own deadline, so validateMetricDeadline silently blocked the save with
    // a SnackBar that had no obvious link back to "I just added a metric".
    // Clamping to the earlier of the two here makes a freshly-added
    // indicator valid by construction.
    final draft = _IndicatorDraft();
    if (_deadline.isBefore(draft.deadline)) {
      draft.deadline = _deadline;
    }
    setState(() => _metrics.add(draft));
  }

  void _removeIndicator(int index) {
    _metrics[index].dispose();
    setState(() => _metrics.removeAt(index));
  }

  /// Swaps step [index] with the one [by] places away (-1 up, 1 down).
  void _moveIndicator(int index, int by) {
    setState(() {
      final d = _metrics.removeAt(index);
      _metrics.insert(index + by, d);
    });
  }

  // ── AI metric generation ────────────────────────────────────────────────

  Future<void> _generateIndicators() async {
    final name = _nameCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    final unit = _unitCtrl.text.trim();
    final goal = _goalCtrl.text.trim();
    final l = context.l10n;

    if (name.isEmpty || unit.isEmpty || goal.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.fillBeforeGenerating)),
      );
      return;
    }

    final goalValue = parseDecimal(goal);
    if (goalValue == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.goalMustBeNumber)),
      );
      return;
    }

    // FIX (cycle #32): this used to unconditionally dispose and replace
    // every existing `_metrics` draft with the AI's suggestions on a
    // successful response, with zero warning -- a user editing an objective
    // (whose metrics were pre-loaded from `widget.objective` in `initState`
    // above) or who had already hand-entered metrics could lose that work in
    // a single tap. Mirrors this codebase's existing
    // `_confirmDelete`/`_confirmStartOver` AlertDialog convention.
    if (_metrics.isNotEmpty) {
      final confirmed = await _confirmReplaceIndicators();
      if (!mounted || confirmed != true) return;
    }

    setState(() => _isGenerating = true);
    // The suggested indicators come back in the app's language.
    final locale = Localizations.localeOf(context);
    try {
      final cfg = await _userConfigDao.getConfig();
      final current = _isEdit
          ? widget.objective!.currentValue
          : parseDecimal(_initCtrl.text);
      final goalCtx = await loadGoalContext(
          until: _deadline, excludeId: widget.objective?.id);
      final maps = await widget.aiService.generateIndicators(
        objectiveName: name,
        objectiveDescription: desc,
        objectiveUnit: unit,
        objectiveGoal: goalValue,
        objectiveDeadline: _deadline,
        cfg: cfg,
        locale: locale,
        startingPoint: current == null ? null : 'currently $current $unit',
        spareMinutesPerDay: goalCtx.spareMinutesPerDay,
        otherGoals: goalCtx.otherGoals,
      );
      if (!mounted) return;
      _aiDose = maps.isEmpty ? '' : maps.first['dose'] as String? ?? '';
      _aiWarning = maps.isEmpty ? '' : maps.first['warning'] as String? ?? '';

      final drafts = maps.map((m) {
        final d = _IndicatorDraft();
        d.nameCtrl.text = m['name'] as String? ?? '';
        d.unitCtrl.text = m['unit'] as String? ?? '';
        d.targetCtrl.text = (m['target'] as num?)?.toString() ?? '0';
        d.currentCtrl.text = '0';
        d.timePerAction.text =
            (m['minutes_per_unit'] as num?)?.toString() ?? '30';
        d.deadline = _deadline;
        d.maxRepsPerDay = (m['max_reps_per_day'] as num?)?.toDouble();
        d.learningRate = (m['learning_rate'] as num?)?.toDouble() ?? 0;
        d.milestones = m['milestones'] as List<Milestone>? ?? const [];
        d.milestonesFor = (m['target'] as num?)?.toDouble() ?? 0;
        // The parts of the goal's breakdown above this one.
        d.groups = (m['groups'] as List?)?.cast<String>() ?? const [];
        d.needs = (m['needs'] as List?)?.cast<String>() ?? const [];
        return d;
      }).toList();

      // The AI can say the indicators only work in order (or the user already
      // turned "Por pasos" on): they become steps, each due when its share of
      // the work (reps × minutes) is done.
      final sequential = drafts.length > 1 &&
          (_sequential || maps.any((m) => m['sequential'] == true));
      if (sequential) {
        final deadlines = splitStepDeadlines(DateTime.now(), _deadline, [
          for (final m in maps)
            ((m['target'] as num?) ?? 0).toDouble() *
                ((m['minutes_per_unit'] as num?) ?? 30).toDouble(),
        ]);
        for (var i = 0; i < drafts.length; i++) {
          drafts[i].deadline = deadlines[i];
        }
      }

      for (final d in _metrics) {
        d.dispose();
      }
      _metrics.clear();
      _metrics.addAll(drafts);
      setState(() => _sequential = sequential);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AiService.describeError(e, l))),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  /// Confirms replacing the existing `_metrics` drafts before an AI
  /// suggestion overwrites them -- see the FIX note in `_generateIndicators`
  /// above. Returns `true` only if the user explicitly confirms.
  Future<bool?> _confirmReplaceIndicators() {
    final l = context.l10n;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.replaceIndicatorsTitle),
        content: Text(l.replaceIndicatorsBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: compactFilledButton,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.replace),
          ),
        ],
      ),
    );
  }

  // ── Save ───────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l = context.l10n;

    final metricsError = validateHasMetrics(_metrics.length, l);
    if (metricsError != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(metricsError)));
      return;
    }
    final duplicateNameError = validateNoDuplicateMetricNames(
      _metrics.map((d) => d.nameCtrl.text).toList(),
      l,
    );
    if (duplicateNameError != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(duplicateNameError)));
      return;
    }
    for (final draft in _metrics) {
      final deadlineError = validateMetricDeadline(
        objectiveDeadline: _deadline,
        metricDeadline: draft.deadline,
        l: l,
      );
      if (deadlineError != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(deadlineError)));
        return;
      }
    }
    // A rep over 2 hours becomes more, shorter reps with the same total work.
    for (final draft in _metrics) {
      final minutes = parseDecimal(draft.timePerAction.text) ?? 30;
      if (isRepTooLong(minutes)) setState(() => draft.splitRep(minutes));
    }

    setState(() => _isSaving = true);
    try {
      final m = Objective(
        id: widget.objective?.id,
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        unit: _unitCtrl.text.trim(),
        goal: parseDecimal(_goalCtrl.text)!,
        deadline: _deadline,
        sequential: _sequential && _metrics.length > 1,
        color: _color,
      );
      // The user's verdict stays while every indicator is still done (not
      // after raising a target, say).
      final old = widget.objective;
      final keepOutcome = old?.outcome != null &&
          _metrics.isNotEmpty &&
          _metrics.every((d) => d.toMetric(0).isDone);
      final saved = keepOutcome
          ? m.copyWith(outcome: old!.outcome, outcomeNote: old.outcomeNote)
          : m;

      if (!_isEdit) {
        final initVal = parseDecimal(_initCtrl.text);
        // The objective's real id isn't known until the insert happens
        // inside the transaction, so each draft is built with a
        // placeholder objective id (0) that insertObjectiveWithIndicators
        // overwrites with the freshly assigned one.
        await _dao.insertObjectiveWithIndicators(
          m,
          [for (final draft in _metrics) draft.toMetric(0)],
          initialValue: initVal,
        );
      } else {
        // In place: indicators keep their ids (today's plan stays linked)
        // and start dates, and "Actual" is only written where it changed.
        await _dao.updateObjectiveWithIndicators(
          saved,
          [for (final draft in _metrics) draft.toEdit(m.id!)],
        );
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('ObjectiveFormScreen._save failed: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.saveError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deadlineStr = DateFormat.yMd(context.dateLocale).format(_deadline);
    final busy = _isSaving || _isGenerating;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) => _onPopInvoked(didPop),
      child: _buildScaffold(theme, deadlineStr, busy),
    );
  }

  Widget _buildScaffold(ThemeData theme, String deadlineStr, bool busy) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l.objectiveEdit : l.objectivesNew),
        // No AppBar "Guardar" (cycle #47): the bottom "Crear objetivo"/
        // "Guardar cambios" button is the only save action, like the event
        // form.
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            // ── Identity ───────────────────────────────────────────────
            _SectionHeader(label: l.theGoal),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.name,
                hintText: l.objectiveNameHint,
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l.requiredField : null,
            ),
            const SizedBox(height: 12),
            if (_showDetails) ...[
              TextFormField(
                controller: _descCtrl,
                maxLines: 2,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l.description,
                  hintText: l.objectiveDescriptionHint,
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _unitCtrl,
                    decoration: InputDecoration(
                      labelText: l.unit,
                      hintText: l.unitHint,
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l.requiredField
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _goalCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    // FIX (cycle #34): a digit-only FilteringTextInputFormatter
                    // used to sit here, silently stripping any non-numeric
                    // keystroke down to an empty string before it ever
                    // reached _generateIndicators()'s own
                    // `double.tryParse(goal)` check -- so that check's
                    // dedicated "El objetivo debe ser un número válido."
                    // message could never actually be shown; only the
                    // earlier, less specific "Rellena nombre, unidad y
                    // objetivo..." message fired instead, since the field
                    // read as empty rather than invalid. keyboardType above
                    // still hints a numeric soft keyboard; validation (both
                    // this field's own `validator` and the AI-generate
                    // path's check) is left to do its job on whatever text
                    // actually lands here.
                    decoration: InputDecoration(labelText: l.goalLabel),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l.requiredField;
                      }
                      final parsed = parseDecimal(v);
                      if (parsed == null) return l.invalidNumber;
                      if (parsed <= 0) return l.mustBeAboveZero;
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Optional fields toggle (cycle #48) ────────────────────
            if (!_showDetails)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed:
                      busy ? null : () => setState(() => _showDetails = true),
                  child: Text(l.moreOptions),
                ),
              ),

            // ── Deadline ──────────────────────────────────────────────
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.deadline),
              subtitle: Text(deadlineStr),
              trailing: const Icon(Icons.calendar_today_outlined, size: 18),
              onTap: busy ? null : _pickDeadline,
            ),
            const SizedBox(height: 8),

            // ── Color ─────────────────────────────────────────────────
            Text(
              l.goalColor,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            _GoalColorPicker(
              selected: _color,
              onChanged: busy ? null : (c) => setState(() => _color = c),
            ),
            const SizedBox(height: 24),

            // ── Initial value (create only, behind "Más opciones") ────
            if (!_isEdit && _showDetails) ...[
              _SectionHeader(label: l.initialValue),
              const SizedBox(height: 4),
              Text(
                l.initialValueHint,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _initCtrl,
                // FIX (cycle #39): same digit-only-formatter bug cycles
                // #34/#35 fixed on every other numeric field -- it silently
                // stripped non-numeric input to an empty string, so the
                // "Número inválido" validator below could never fire and a
                // typo saved as "no initial value". keyboardType alone stays
                // as the soft-keyboard hint.
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: l.initialValue,
                  suffixText: _unitCtrl.text.isNotEmpty ? _unitCtrl.text : null,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  if (parseDecimal(v) == null) return l.invalidNumber;
                  return null;
                },
              ),
              const SizedBox(height: 24),
            ],

            // ── Indicators ────────────────────────────────────────────
            Row(children: [
              // Cycle #53: was "Métricas"; every other string says indicador.
              Expanded(child: _SectionHeader(label: l.indicators)),
              TextButton.icon(
                onPressed: busy ? null : _addIndicator,
                icon: const Icon(Icons.add, size: 16),
                label: Text(l.add),
              ),
              const SizedBox(width: 4),
              ElevatedButton(
                onPressed: busy ? null : _generateIndicators,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  textStyle: const TextStyle(fontSize: 13),
                ),
                child: _isGenerating
                    // No hard-coded colour (cycle #48): the old
                    // Colors.white was invisible on the ElevatedButton's
                    // light surface; the default primary matches its label.
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome, size: 16),
                          const SizedBox(width: 6),
                          Text(l.ai),
                        ],
                      ),
              ),
            ]),
            const SizedBox(height: 4),
            Text(
              l.indicatorsHint,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),

            if (_metrics.isEmpty && !_isGenerating)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  l.noIndicatorsWarning,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.error),
                ),
              ),

            // The AI takes a while (see AiService._callWithRetry): the same
            // animated star and messages as the introduction's demo.
            if (_isGenerating)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: GoalLoading(messages: [
                    l.demoLoading,
                    l.demoLoadingProfile,
                    l.demoLoadingActions,
                  ]),
                ),
              ),

            // Why the AI's indicators are enough, and whether the deadline
            // is too tight for them.
            if (!_isGenerating && _metrics.isNotEmpty)
              for (final (text, warn) in [(_aiDose, false), (_aiWarning, true)])
                if (text.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                            warn
                                ? Icons.warning_amber_rounded
                                : Icons.lightbulb_outline,
                            size: 16,
                            color: warn
                                ? theme.colorScheme.error
                                : theme.colorScheme.primary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(text,
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: warn
                                      ? theme.colorScheme.error
                                      : theme.colorScheme.onSurfaceVariant)),
                        ),
                      ],
                    ),
                  ),

            // ── Step by step (only meaningful with 2+ indicators) ───────
            if (_metrics.length > 1)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.stepByStep),
                subtitle: Text(l.stepByStepHint),
                value: _sequential,
                onChanged: busy ? null : (v) => setState(() => _sequential = v),
              ),

            for (var i = 0; i < _metrics.length; i++) ...[
              _IndicatorDraftTile(
                // Keeps each tile's state with its draft when steps move.
                key: ObjectKey(_metrics[i]),
                draft: _metrics[i],
                index: i,
                isStep: _sequential && _metrics.length > 1,
                // Priority is over the goal's other indicators: without any,
                // or when they go in order anyway, it means nothing.
                showPriority: !_sequential && _metrics.length > 1,
                objectiveDeadline: _deadline,
                onRemove: () => _removeIndicator(i),
                onMoveUp: i > 0 ? () => _moveIndicator(i, -1) : null,
                onMoveDown:
                    i < _metrics.length - 1 ? () => _moveIndicator(i, 1) : null,
                enabled: !busy,
              ),
              const SizedBox(height: 8),
            ],

            const SizedBox(height: 16),

            // ── Submit ────────────────────────────────────────────────
            FilledButton(
              onPressed: busy ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_isEdit ? l.saveChanges : l.createGoal),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Indicator draft ────────────────────────────────────────────────────────────

class _IndicatorDraft {
  final nameCtrl = TextEditingController();
  final unitCtrl = TextEditingController();
  final targetCtrl = TextEditingController();
  final currentCtrl = TextEditingController(text: '0');
  final timePerAction = TextEditingController();
  DateTime deadline = DateTime.now().add(const Duration(days: 90));

  /// See [Metric.maxRepsPerDay]; set by the "Una vez al día" switch.
  double? maxRepsPerDay;

  /// See [Metric.learningRate]; the AI's value, or [defaultLearningRate]
  /// from the "gets faster with practice" switch.
  double learningRate = 0;
  static const defaultLearningRate = 0.3;

  /// Kept as loaded, so editing an objective doesn't reset how practised
  /// the user is (see [Metric.practice]).
  double? practice;
  DateTime? lastPracticed;

  /// See [Metric.timeFrom]; set by the "When" field.
  String? timeFrom;
  String? timeTo;

  /// See [Metric.isPriority]; set by the "Priority" switch.
  bool isPriority = false;

  /// See [Metric.milestones]: the AI's or the loaded ones, set for a target
  /// of [milestonesFor]. When the target is edited (or the rep split), they
  /// move with it, so each stays at the same share of the branch.
  List<Milestone> milestones = const [];
  double milestonesFor = 0;

  /// See [Metric.groups]: kept as loaded, the form doesn't edit them.
  List<String> groups = const [];

  /// See [Metric.needs]: kept as loaded, the form doesn't edit them.
  List<String> needs = const [];

  List<Milestone> _milestonesFor(double target) {
    if (milestones.isEmpty || milestonesFor <= 0 || target <= 0) {
      return milestones;
    }
    final factor = target / milestonesFor;
    if (factor == 1) return milestones;
    return Milestone.listFrom(
        [for (final s in milestones) s.scaled(factor).toJson()],
        target: target);
  }

  /// The "When" option these hours are.
  _WhenChoice get when {
    final afternoon = TimeUtils.slotAfternoonStart.format();
    final evening = TimeUtils.slotEveningStart.format();
    if (timeFrom == null && timeTo == null) return _WhenChoice.anyTime;
    if (timeFrom == null && timeTo == afternoon) return _WhenChoice.morning;
    if (timeFrom == afternoon && timeTo == evening) {
      return _WhenChoice.afternoon;
    }
    if (timeFrom == evening && timeTo == null) return _WhenChoice.evening;
    return _WhenChoice.custom;
  }

  /// Sets the hours of [choice]; [_WhenChoice.custom] has its own.
  void setWhen(_WhenChoice choice) {
    final afternoon = TimeUtils.slotAfternoonStart.format();
    final evening = TimeUtils.slotEveningStart.format();
    final (from, to) = switch (choice) {
      _WhenChoice.morning => (null, afternoon),
      _WhenChoice.afternoon => (afternoon, evening),
      _WhenChoice.evening => (evening, null),
      _ => (null, null),
    };
    timeFrom = from;
    timeTo = to;
  }

  /// Minutes between [timeFrom] and [timeTo] when both are set.
  int? get timeRangeMinutes {
    final from = _clockOf(timeFrom);
    final to = _clockOf(timeTo);
    if (from == null || to == null) return null;
    final minutes = (to.hour - from.hour) * 60 + to.minute - from.minute;
    return minutes > 0 ? minutes : minutes + 24 * 60;
  }

  /// The loaded indicator's id and start date, so saving updates it in
  /// place: plan blocks stay linked to it and its pace keeps counting from
  /// when it really started. Null for a new indicator.
  int? id;
  DateTime? startDate;

  /// "Actual" as loaded, and whether the rep was split since: "Actual" is
  /// only saved when it changed, so reps logged while the form was open
  /// aren't overwritten.
  String loadedCurrent = '0';
  bool split = false;

  /// The [maxRepsPerDay] that means "once a day": 1, or N when each rep was
  /// split into N shorter ones (unit "1/N ...", see `splitLongRep`).
  double get oneRepPerDay {
    final split = RegExp(r'^1/(\d+)\b').firstMatch(unitCtrl.text.trim());
    return double.tryParse(split?.group(1) ?? '') ?? 1;
  }

  /// Whether "Actual" and the metric deadline are shown (cycle #42). New and
  /// AI-generated drafts start collapsed: "Actual" is 0 and the deadline
  /// follows the objective's. Loaded metrics start expanded.
  bool showAdvanced = false;

  _IndicatorDraft();

  _IndicatorDraft.fromIndicator(Metric ind) {
    showAdvanced = true;
    nameCtrl.text = ind.name;
    unitCtrl.text = ind.unit;
    targetCtrl.text = ind.target.toString();
    currentCtrl.text = ind.current.toString();
    timePerAction.text = ind.timePerAction.toString();
    deadline = ind.deadline;
    maxRepsPerDay = ind.maxRepsPerDay;
    learningRate = ind.learningRate;
    practice = ind.practice;
    lastPracticed = ind.lastPracticed;
    timeFrom = ind.timeFrom;
    timeTo = ind.timeTo;
    isPriority = ind.isPriority;
    milestones = ind.milestones;
    milestonesFor = ind.target;
    groups = ind.groups;
    needs = ind.needs;
    id = ind.id;
    startDate = ind.startDate;
    loadedCurrent = currentCtrl.text;
  }

  /// This draft as an indicator to save over the loaded one (see
  /// `IndicatorEdit`).
  IndicatorEdit toEdit(int objectiveId) {
    final edited =
        parseDecimal(currentCtrl.text) != parseDecimal(loadedCurrent);
    return (
      metric: toMetric(objectiveId),
      setCurrent: id == null || split || edited,
      setPractice: split,
    );
  }

  /// This draft's saved values, for the form's unsaved-changes check.
  List<Object?> snapshot() => [
        nameCtrl.text,
        unitCtrl.text,
        targetCtrl.text,
        currentCtrl.text,
        timePerAction.text,
        snapshotDate(deadline),
        maxRepsPerDay,
        learningRate,
        timeFrom,
        timeTo,
        isPriority,
      ];

  void dispose() {
    nameCtrl.dispose();
    unitCtrl.dispose();
    targetCtrl.dispose();
    currentCtrl.dispose();
    timePerAction.dispose();
  }

  /// Splits each rep of [minutes] into smaller ones with the same total
  /// work and progress (see `splitLongRep`).
  void splitRep(double minutes) {
    final parts = repSplitParts(minutes);
    split = true;
    String num(double v) =>
        v == v.roundToDouble() ? v.toInt().toString() : v.toString();
    final target = parseDecimal(targetCtrl.text);
    if (target != null) targetCtrl.text = num(target * parts);
    currentCtrl.text = num((parseDecimal(currentCtrl.text) ?? 0) * parts);
    final level = practice;
    if (level != null) practice = level * parts;
    timePerAction.text = num(minutes / parts);
    unitCtrl.text = splitUnit(unitCtrl.text, parts);
    final maxPerDay = maxRepsPerDay;
    if (maxPerDay != null) maxRepsPerDay = maxPerDay * parts;
  }

  Metric toMetric(int objectiveId) => Metric(
        id: id,
        ObjectiveId: objectiveId,
        name: nameCtrl.text.trim(),
        unit: unitCtrl.text.trim(),
        actionDescription: '',
        target: parseDecimal(targetCtrl.text)!,
        current: parseDecimal(currentCtrl.text) ?? 0,
        // A loaded indicator keeps its start; a new one starts today.
        startDate: startDate ?? DateTime.now(),
        deadline: deadline,
        timePerAction: parseDecimal(timePerAction.text) ?? 30,
        maxRepsPerDay: maxRepsPerDay,
        learningRate: learningRate,
        practice: practice,
        lastPracticed: lastPracticed,
        timeFrom: timeFrom,
        timeTo: timeTo,
        isPriority: isPriority,
        milestones: _milestonesFor(parseDecimal(targetCtrl.text) ?? 0),
        groups: groups,
        needs: needs,
      );
}

/// The options of an indicator's "When" field.
enum _WhenChoice { anyTime, morning, afternoon, evening, custom }

/// "HH:mm" as a time of day; null when empty.
TimeOfDay? _clockOf(String? hhmm) {
  final parts = hhmm?.split(':');
  if (parts == null || parts.length != 2) return null;
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  return hour == null || minute == null
      ? null
      : TimeOfDay(hour: hour, minute: minute);
}

String _hhmmOf(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

// ── Indicator draft tile ───────────────────────────────────────────────────────

class _IndicatorDraftTile extends StatefulWidget {
  final _IndicatorDraft draft;
  final int index;

  /// Shown as "Paso N" with up/down arrows (a step-by-step objective).
  final bool isStep;

  /// Whether the "Priority in this goal" switch is shown.
  final bool showPriority;
  final DateTime objectiveDeadline;
  final VoidCallback onRemove;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final bool enabled;

  const _IndicatorDraftTile({
    super.key,
    required this.draft,
    required this.index,
    this.isStep = false,
    this.showPriority = false,
    required this.objectiveDeadline,
    required this.onRemove,
    this.onMoveUp,
    this.onMoveDown,
    required this.enabled,
  });

  @override
  State<_IndicatorDraftTile> createState() => _IndicatorDraftTileState();
}

class _IndicatorDraftTileState extends State<_IndicatorDraftTile> {
  /// Bumped to show the draft's hours again after picking them (or not).
  int _whenRev = 0;

  String _whenLabel(_WhenChoice c, AppLocalizations l) {
    final afternoon = TimeUtils.slotAfternoonStart.format();
    final evening = TimeUtils.slotEveningStart.format();
    final d = widget.draft;
    return switch (c) {
      _WhenChoice.anyTime => l.whenAnyTime,
      _WhenChoice.morning => '${l.whenMorning} (– $afternoon)',
      _WhenChoice.afternoon => '${l.whenAfternoon} ($afternoon – $evening)',
      _WhenChoice.evening => '${l.whenEvening} ($evening –)',
      _WhenChoice.custom => d.when == _WhenChoice.custom
          ? '${l.whenCustom} (${d.timeFrom ?? ''} – ${d.timeTo ?? ''})'
          : l.whenCustom,
    };
  }

  /// Asks for the start and end of the indicator's own hours.
  Future<void> _pickWhenHours() async {
    final d = widget.draft;
    final l = context.l10n;
    final from = await showTimePicker(
      context: context,
      helpText: l.start,
      initialTime: _clockOf(d.timeFrom) ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (!mounted) return;
    final to = from == null
        ? null
        : await showTimePicker(
            context: context,
            helpText: l.end,
            initialTime: _clockOf(d.timeTo) ??
                TimeOfDay(hour: (from.hour + 1) % 24, minute: from.minute),
          );
    if (!mounted) return;
    setState(() {
      if (from != null && to != null && from != to) {
        d.timeFrom = _hhmmOf(from);
        d.timeTo = _hhmmOf(to);
      }
      _whenRev++;
    });
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final lastDate = widget.objectiveDeadline;
    final initialDate = widget.draft.deadline;
    // `showDatePicker` asserts firstDate <= initialDate <= lastDate. Either
    // bound can already be in the past for an overdue objective/metric (the
    // objective's own deadline can be before `now`, and the metric's stored
    // deadline can be before both), so the floor must be the earliest of all
    // three rather than always `now` (cycle #21 fix).
    final firstDate =
        [now, initialDate, lastDate].reduce((a, b) => a.isBefore(b) ? a : b);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => widget.draft.deadline = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final d = widget.draft;
    final deadlineStr = DateFormat.yMd(context.dateLocale).format(d.deadline);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(
                widget.isStep
                    ? l.stepNumber(widget.index + 1)
                    : l.indicatorNumber(widget.index + 1),
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const Spacer(),
            if (widget.isStep) ...[
              IconButton(
                icon: const Icon(Icons.arrow_upward, size: 18),
                tooltip: l.moveStepUp,
                onPressed: widget.enabled ? widget.onMoveUp : null,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.arrow_downward, size: 18),
                tooltip: l.moveStepDown,
                onPressed: widget.enabled ? widget.onMoveDown : null,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 12),
            ],
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: l.deleteIndicator,
              onPressed: widget.enabled ? widget.onRemove : null,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ]),
          const SizedBox(height: 8),
          TextFormField(
            controller: d.nameCtrl,
            enabled: widget.enabled,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.name,
              hintText: l.indicatorNameHint,
              isDense: true,
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l.requiredField : null,
          ),
          // No "Tipo de bloque" dropdown (cycle #41): Metric has no action
          // field, so its value was never saved and reset on every edit.
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: d.unitCtrl,
                enabled: widget.enabled,
                decoration: InputDecoration(
                  labelText: l.unit,
                  hintText: l.indicatorUnitHint,
                  isDense: true,
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l.requiredField : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: d.targetCtrl,
                enabled: widget.enabled,
                // No input filter (cycle #40): it stripped a typo like "abc"
                // before the validator below could flag it as "Inválido".
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: l.total,
                  isDense: true,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return l.requiredField;
                  final parsed = parseDecimal(v);
                  if (parsed == null) return l.invalid;
                  if (parsed <= 0) return l.mustBeAboveZero;
                  return null;
                },
              ),
            ),
            // Hidden behind "Progreso y fecha" on new drafts (cycle #42); the
            // controller keeps its '0' so toMetric() is unchanged.
            if (d.showAdvanced) ...[
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: d.currentCtrl,
                  enabled: widget.enabled,
                  // No input filter (cycle #40), same reason as "Total".
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l.current,
                    isDense: true,
                  ),
                  // FIX (cycle #37): this field had no validator at all,
                  // unlike every other field on this tile -- toMetric() falls
                  // back to `double.tryParse(currentCtrl.text) ?? 0`, so
                  // clearing/mistyping it while editing an existing metric
                  // silently reset that metric's logged progress to 0 on
                  // save with zero warning, instead of blocking the save the
                  // way a bad value in any sibling field already does.
                  // Unlike "Total"/"Minutos por unidad", 0 itself is a
                  // legitimate value here (no progress logged yet), so only
                  // non-empty/parseable is required, not `> 0`.
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return l.requiredField;
                    if (parseDecimal(v) == null) return l.invalid;
                    return null;
                  },
                ),
              ),
            ],
          ]),
          const SizedBox(height: 8),
          TextFormField(
            controller: d.timePerAction,
            enabled: widget.enabled,
            // No input filter (cycle #40), same reason as "Total".
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l.minutesPerUnit,
              hintText: l.minutesPerUnitHint,
              isDense: true,
            ),
            // FIX (cycle #37): this validator only checked non-empty/
            // parseable, unlike the sibling "Total" field above (which also
            // rejects <= 0, cycle #21 fix). A saved value of 0 makes
            // ObjectivePacing.neededMinutesToday compute permanently-zero
            // need for this metric (any remaining amount times 0 minutes/
            // unit is always 0), so allocateMinutesToIndicators never
            // schedules it any AI time again -- silently and permanently,
            // the same bug class cycle #21 fixed for "Total", just missed
            // here.
            validator: (v) {
              if (v == null || v.trim().isEmpty) return l.requiredField;
              final parsed = parseDecimal(v);
              if (parsed == null) return l.invalid;
              if (parsed <= 0) return l.mustBeAboveZero;
              return null;
            },
          ),
          // A daily habit (drink 2 l of water): the plan holds at most one
          // rep of it a day, however far behind it is.
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(l.oncePerDay, style: const TextStyle(fontSize: 13)),
            subtitle:
                Text(l.oncePerDayHint, style: const TextStyle(fontSize: 12)),
            value: d.maxRepsPerDay != null,
            onChanged: widget.enabled
                ? (on) =>
                    setState(() => d.maxRepsPerDay = on ? d.oneRepPerDay : null)
                : null,
          ),
          // The plan tries to finish it before the goal's other indicators,
          // which still get the reps their pace needs.
          if (widget.showPriority)
            SwitchListTile(
              key: const Key('indicatorPriority'),
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(l.indicatorPriority,
                  style: const TextStyle(fontSize: 13)),
              subtitle: Text(l.indicatorPriorityHint,
                  style: const TextStyle(fontSize: 12)),
              value: d.isPriority,
              onChanged: widget.enabled
                  ? (on) => setState(() => d.isPriority = on)
                  : null,
            ),
          // Things that only make sense at some time of day: the plan never
          // puts them anywhere else.
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: DropdownButtonFormField<_WhenChoice>(
              key: ValueKey('indicatorWhen_$_whenRev'),
              initialValue: d.when,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l.indicatorWhen,
                helperText: l.indicatorWhenHint,
                helperMaxLines: 2,
              ),
              items: [
                for (final c in _WhenChoice.values)
                  DropdownMenuItem(
                    value: c,
                    // Also when it's already selected: that edits the hours.
                    // After this tap the menu closes, so the picker must wait
                    // or the menu's pop would close the picker instead.
                    onTap: c == _WhenChoice.custom
                        ? () => Future.delayed(Duration.zero, _pickWhenHours)
                        : null,
                    child: Text(_whenLabel(c, l)),
                  ),
              ],
              validator: (_) {
                final room = d.timeRangeMinutes;
                final rep = parseDecimal(d.timePerAction.text);
                // As saved: a rep over 2 hours is split into shorter ones.
                return room != null &&
                        rep != null &&
                        rep / repSplitParts(rep) > room
                    ? l.indicatorWhenTooShort
                    : null;
              },
              onChanged: widget.enabled
                  ? (c) {
                      if (c == null || c == _WhenChoice.custom) return;
                      setState(() => d.setWhen(c));
                    }
                  : null,
            ),
          ),
          // The same task repeated gets quicker (power law of practice):
          // later reps get shorter blocks, so more of them fit in a day.
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(l.getsFasterWithPractice,
                style: const TextStyle(fontSize: 13)),
            subtitle: Text(l.getsFasterWithPracticeHint,
                style: const TextStyle(fontSize: 12)),
            value: d.learningRate > 0,
            onChanged: widget.enabled
                ? (on) => setState(() => d.learningRate =
                    on ? _IndicatorDraft.defaultLearningRate : 0)
                : null,
          ),
          if (d.showAdvanced)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(l.indicatorDeadline,
                  style: const TextStyle(fontSize: 13)),
              subtitle: Text(deadlineStr, style: const TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.calendar_today_outlined, size: 16),
              onTap: widget.enabled ? _pickDeadline : null,
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: widget.enabled
                    ? () => setState(() => d.showAdvanced = true)
                    : null,
                // Cycle #50: named after what it reveals, so it can't be
                // confused with the objective-level "Más opciones".
                child: Text(l.progressAndDate),
              ),
            ),
        ]),
      ),
    );
  }
}

// ── Color picker ───────────────────────────────────────────────────────────────

/// A row of [kGoalPalette] swatches; the [selected] one has a ring and a check.
class _GoalColorPicker extends StatelessWidget {
  const _GoalColorPicker({required this.selected, required this.onChanged});
  final int selected;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ringColor = Theme.of(context).colorScheme.onSurface;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final c in kGoalPalette)
          Semantics(
            button: true,
            selected: c == selected,
            child: GestureDetector(
              onTap: onChanged == null ? null : () => onChanged!(c),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: goalColorOf(c),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: c == selected ? ringColor : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: c == selected
                    ? Icon(
                        Icons.check,
                        size: 18,
                        color: ThemeData.estimateBrightnessForColor(
                                    goalColorOf(c)) ==
                                Brightness.dark
                            ? Colors.white
                            : Colors.black87,
                      )
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}

// ── Section header ─────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
    );
  }
}
