import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../db/database.dart';
import '../models/models.dart';

class ObjectiveDetailScreen extends StatefulWidget {
  final Objective objective;
  const ObjectiveDetailScreen({super.key, required this.objective});

  @override
  State<ObjectiveDetailScreen> createState() => _ObjectiveDetailScreenState();
}

class _ObjectiveDetailScreenState extends State<ObjectiveDetailScreen> {
  late Objective _objective;
  bool _isSaving = false;

  // Collapsed-section state
  bool _metricsExpanded = false;
  bool _logExpanded = false;
  bool _historyExpanded = false;

  // Log form
  final _formKey = GlobalKey<FormState>();
  final _valueCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  // Indicator controllers — one per metric
  late final List<TextEditingController> _indCtrl;

  @override
  void initState() {
    super.initState();
    _objective = widget.objective;
    _indCtrl = _objective.metrics
        .map((ind) => TextEditingController(
            text: ind.current % 1 == 0
                ? ind.current.toInt().toString()
                : ind.current.toString()))
        .toList();
  }

  @override
  void dispose() {
    _valueCtrl.dispose();
    _noteCtrl.dispose();
    for (final c in _indCtrl) c.dispose();
    super.dispose();
  }

  // ── DB helpers ─────────────────────────────────────────────────────────

  Future<void> _reload() async {
    final updated = await AppDatabase.instance.getObjectives();
    if (!mounted) return;
    setState(() {
      _objective = updated.firstWhere((m) => m.id == _objective.id);
      for (var i = 0; i < _objective.metrics.length; i++) {
        final v = _objective.metrics[i].current;
        _indCtrl[i].text = v % 1 == 0 ? v.toInt().toString() : v.toString();
      }
    });
  }

  Future<void> _addEntry() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      await AppDatabase.instance.addObjectiveEntry(ObjectiveEntry(
        ObjectiveId: _objective.id!,
        date: DateTime.now(),
        value: double.parse(_valueCtrl.text),
        note: _noteCtrl.text.trim(),
      ));
      _valueCtrl.clear();
      _noteCtrl.clear();
      setState(() => _logExpanded = false); // collapse after save
      await _reload();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Valor registrado ✓')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error al guardar: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _saveIndicator(int index) async {
    final ind = _objective.metrics[index];
    final newVal = double.tryParse(_indCtrl[index].text);
    if (newVal == null) return;
    setState(() => _isSaving = true);
    try {
      await AppDatabase.instance.updateIndicator(ind.copyWith(current: newVal));
      await _reload();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Indicador actualizado ✓')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error al guardar: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _confirmDelete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar métrica'),
        content: Text('¿Eliminar "${_objective.name}" y todo su historial?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await AppDatabase.instance.deleteObjective(_objective.id!);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error al eliminar: $e')));
      }
    }
  }

  // ── Build ──────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final history = _objective.history.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_objective.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Eliminar métrica',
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
          const SizedBox(height: 20),
          // ── Log value section ──────────────────────────────────────────
          _CollapsibleSection(
            icon: Icons.add_circle_outline,
            title: 'Registrar progreso',
            expanded: _logExpanded,
            onToggle: () => setState(() => _logExpanded = !_logExpanded),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _valueCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Valor',
                      suffixText: _objective.unit,
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Introduce un valor';
                      }
                      if (double.tryParse(v) == null) return 'Número inválido';
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _noteCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Nota (opcional)'),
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
                          : const Text('Añadir'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Indicators section ─────────────────────────────────────────
          if (_objective.metrics.isNotEmpty)
            _CollapsibleSection(
              icon: Icons.flag_outlined,
              title: 'Metricas',
              badge: '${_objective.metrics.length}',
              expanded: _metricsExpanded,
              onToggle: () =>
                  setState(() => _metricsExpanded = !_metricsExpanded),
              child: Column(
                children: _objective.metrics.asMap().entries.map((entry) {
                  final i = entry.key;
                  final ind = entry.value;
                  final pct = ind.target > 0
                      ? (ind.current / ind.target).clamp(0.0, 1.0)
                      : 0.0;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(ind.name,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w500)),
                            ),
                            Text(
                              '${ind.target.toStringAsFixed(ind.target % 1 == 0 ? 0 : 1)} ${ind.unit}',
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: cs.onSurfaceVariant),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        // Progress bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 6,
                            backgroundColor: cs.surfaceContainerHighest,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Editable current value
                        Row(
                          children: [
                            Text('Progreso actual:',
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: cs.onSurfaceVariant)),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 80,
                              child: TextFormField(
                                controller: _indCtrl[i],
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d+\.?\d*')),
                                ],
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 13),
                                decoration: InputDecoration(
                                  isDense: true,
                                  suffixText:
                                      ind.unit.length <= 3 ? ind.unit : null,
                                ),
                                onFieldSubmitted: (_) => _saveIndicator(i),
                              ),
                            ),
                            const SizedBox(width: 6),
                            FilledButton.tonal(
                              onPressed:
                                  _isSaving ? null : () => _saveIndicator(i),
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 0),
                                minimumSize: const Size(0, 32),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text('Guardar',
                                  style: TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                        if (i < _objective.metrics.length - 1)
                          const Divider(height: 20),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

          const SizedBox(height: 8),

          // ── History section ────────────────────────────────────────────
          _CollapsibleSection(
            icon: Icons.history_rounded,
            title: 'Historial',
            badge: history.isNotEmpty ? '${history.length}' : null,
            expanded: _historyExpanded,
            onToggle: () =>
                setState(() => _historyExpanded = !_historyExpanded),
            child: history.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text('Sin registros aún',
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

    final displayValue = current == null
        ? '—'
        : current % 1 == 0
            ? current.toInt().toString()
            : current.toStringAsFixed(1);

    IconData? trendIcon;
    Color trendColor = cs.onSurfaceVariant;
    String trendLabel = '';
    if (prev != null && current != null) {
      final diff = current - prev;
      if (diff > 0) {
        trendIcon = Icons.trending_up_rounded;
        trendColor = cs.primary;
        trendLabel =
            '+${diff.abs() % 1 == 0 ? diff.abs().toInt() : diff.abs().toStringAsFixed(1)}';
      } else if (diff < 0) {
        trendIcon = Icons.trending_down_rounded;
        trendColor = cs.error;
        trendLabel =
            '-${diff.abs() % 1 == 0 ? diff.abs().toInt() : diff.abs().toStringAsFixed(1)}';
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
                  Text('Valor actual',
                      style: theme.textTheme.labelMedium?.copyWith(
                          color: cs.onPrimaryContainer.withOpacity(0.7))),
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
                                color: cs.onPrimaryContainer.withOpacity(0.8)),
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
              DateFormat('d MMM y', 'es').format(entry.date),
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
          Text('${entry.value} $unit',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold, color: cs.primary)),
        ],
      ),
    );
  }
}
