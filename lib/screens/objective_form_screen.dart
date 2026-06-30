import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../db/database.dart';
import '../models/models.dart';

// ── Widget ─────────────────────────────────────────────────────────────────────

class ObjectiveFormScreen extends StatefulWidget {
  final Objective? objective;
  final AiService aiService;

  const ObjectiveFormScreen({
    super.key,
    this.objective,
    required this.aiService,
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
  bool _isSaving = false;
  bool _isGenerating = false;

  final List<_IndicatorDraft> _metrics = [];

  bool get _isEdit => widget.objective != null;

  @override
  void initState() {
    super.initState();
    final m = widget.objective;
    if (m != null) {
      _nameCtrl.text = m.name;
      _unitCtrl.text = m.unit;
      _goalCtrl.text = m.goal.toString();
      _descCtrl.text = m.description;
      _deadline = m.deadline;
      for (final ind in m.metrics) {
        _metrics.add(_IndicatorDraft.fromIndicator(ind));
      }
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _unitCtrl.dispose();
    _goalCtrl.dispose();
    _descCtrl.dispose();
    _initCtrl.dispose();
    for (final d in _metrics) d.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
    );
    if (picked != null) setState(() => _deadline = picked);
  }

  void _addIndicator() {
    setState(() => _metrics.add(_IndicatorDraft()));
  }

  void _removeIndicator(int index) {
    _metrics[index].dispose();
    setState(() => _metrics.removeAt(index));
  }

  // ── AI metric generation ────────────────────────────────────────────────

  Future<void> _generateIndicators() async {
    final name = _nameCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    final unit = _unitCtrl.text.trim();
    final goal = _goalCtrl.text.trim();

    if (name.isEmpty || unit.isEmpty || goal.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rellena nombre, unidad y objetivo antes de generar.'),
        ),
      );
      return;
    }

    setState(() => _isGenerating = true);
    try {
      final cfg = await AppDatabase.instance.getConfig();
      final maps = await widget.aiService.generateIndicators(
        ObjectiveName: name,
        ObjectiveDescription: desc,
        ObjectiveUnit: unit,
        ObjectiveGoal: double.parse(goal),
        ObjectiveDeadline: _deadline,
        cfg: cfg,
      );

      final drafts = maps.map((m) {
        final d = _IndicatorDraft();
        d.nameCtrl.text = m['name'] as String? ?? '';
        d.unitCtrl.text = m['unit'] as String? ?? '';
        d.targetCtrl.text = (m['target'] as num?)?.toString() ?? '0';
        d.currentCtrl.text = '0';
        d.descCtrl.text = m['action_description'] as String? ?? '';
        d.timePerAction.text =
            (m['minutes_per_unit'] as num?)?.toString() ?? '30';
        d.action = ActionType.fromString(m['action_type'] as String? ?? 'work');
        d.deadline = _deadline;
        return d;
      }).toList();

      for (final d in _metrics) d.dispose();
      _metrics.clear();
      _metrics.addAll(drafts);
      setState(() {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al generar: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  // ── Save ───────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    try {
      final m = Objective(
        id: widget.objective?.id,
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        unit: _unitCtrl.text.trim(),
        goal: double.parse(_goalCtrl.text),
        deadline: _deadline,
      );

      if (!_isEdit) {
        final saved = await AppDatabase.instance.insertObjective(m);
        final initVal = double.tryParse(_initCtrl.text);
        if (initVal != null) {
          await AppDatabase.instance.addObjectiveEntry(ObjectiveEntry(
            ObjectiveId: saved.id!,
            date: DateTime.now(),
            value: initVal,
          ));
        }
        for (final draft in _metrics) {
          await AppDatabase.instance.insertIndicator(draft.toMetric(saved.id!));
        }
      } else {
        await AppDatabase.instance.updateObjective(m);
        await AppDatabase.instance.deleteIndicatorsForObjective(m.id!);
        for (final draft in _metrics) {
          await AppDatabase.instance.insertIndicator(draft.toMetric(m.id!));
        }
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deadlineStr = '${_deadline.day}/${_deadline.month}/${_deadline.year}';
    final busy = _isSaving || _isGenerating;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Editar Objetivo' : 'Nuevo Objetivo'),
        actions: [
          TextButton(
            onPressed: busy ? null : _save,
            child: const Text('Guardar'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            // ── Identity ───────────────────────────────────────────────
            const _SectionHeader(label: 'El objetivo'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                hintText: 'Tener abs, €50k, Pareja…',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descCtrl,
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                hintText: 'Que cambia en tu vida este objetivo?',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _unitCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Unidad',
                      hintText: '€, kg, /10…',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _goalCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                    ],
                    decoration: const InputDecoration(labelText: 'Objetivo'),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Obligatorio';
                      if (double.tryParse(v) == null) return 'Número inválido';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Deadline ──────────────────────────────────────────────
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Fecha límite'),
              subtitle: Text(deadlineStr),
              trailing: const Icon(Icons.calendar_today_outlined, size: 18),
              onTap: busy ? null : _pickDeadline,
            ),
            const SizedBox(height: 24),

            // ── Initial value (create only) ───────────────────────────
            if (!_isEdit) ...[
              const _SectionHeader(label: 'Valor inicial'),
              const SizedBox(height: 4),
              Text(
                'Opcional — registra el punto de partida ahora.',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _initCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                ],
                decoration: InputDecoration(
                  labelText: 'Valor inicial',
                  suffixText: _unitCtrl.text.isNotEmpty ? _unitCtrl.text : null,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  if (double.tryParse(v) == null) return 'Número inválido';
                  return null;
                },
              ),
              const SizedBox(height: 24),
            ],

            // ── Indicators ────────────────────────────────────────────
            Row(children: [
              const Expanded(child: _SectionHeader(label: 'Metricasx')),
              TextButton.icon(
                onPressed: busy ? null : _addIndicator,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Añadir'),
              ),
              const SizedBox(width: 4),
              ElevatedButton(
                onPressed: busy ? null : _generateIndicators,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  textStyle: const TextStyle(fontSize: 13),
                ),
                child: _isGenerating
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, size: 16),
                          SizedBox(width: 6),
                          Text('IA'),
                        ],
                      ),
              ),
            ]),
            const SizedBox(height: 4),
            Text(
              'Acciones que hacen inevitable que tu objetivo se cumplas.',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),

            if (_metrics.isEmpty && !_isGenerating)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Sin indicadores — el plan no sabrá qué programar.',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.error),
                ),
              ),

            if (_isGenerating)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              ),

            for (var i = 0; i < _metrics.length; i++) ...[
              _IndicatorDraftTile(
                draft: _metrics[i],
                index: i,
                ObjectiveDeadline: _deadline,
                onRemove: () => _removeIndicator(i),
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
                  : Text(_isEdit ? 'Guardar cambios' : 'Crear métrica'),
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
  final descCtrl = TextEditingController();
  final timePerAction = TextEditingController();
  ActionType action = ActionType.work;
  DateTime deadline = DateTime.now().add(const Duration(days: 90));

  _IndicatorDraft();

  _IndicatorDraft.fromIndicator(Metric ind) {
    nameCtrl.text = ind.name;
    unitCtrl.text = ind.unit;
    targetCtrl.text = ind.target.toString();
    currentCtrl.text = ind.current.toString();
    descCtrl.text = ind.actionDescription;
    timePerAction.text = ind.timePerAction.toString();
    deadline = ind.deadline;
  }

  void dispose() {
    nameCtrl.dispose();
    unitCtrl.dispose();
    targetCtrl.dispose();
    currentCtrl.dispose();
    descCtrl.dispose();
    timePerAction.dispose();
  }

  Metric toMetric(int ObjectiveId) => Metric(
        ObjectiveId: ObjectiveId,
        name: nameCtrl.text.trim(),
        unit: unitCtrl.text.trim(),
        actionDescription: descCtrl.text.trim(),
        target: double.parse(targetCtrl.text),
        current: double.tryParse(currentCtrl.text) ?? 0,
        startDate: DateTime.now(),
        deadline: deadline,
        timePerAction: double.tryParse(timePerAction.text) ?? 30,
      );
}

// ── Indicator draft tile ───────────────────────────────────────────────────────

class _IndicatorDraftTile extends StatefulWidget {
  final _IndicatorDraft draft;
  final int index;
  final DateTime ObjectiveDeadline;
  final VoidCallback onRemove;
  final bool enabled;

  const _IndicatorDraftTile({
    required this.draft,
    required this.index,
    required this.ObjectiveDeadline,
    required this.onRemove,
    required this.enabled,
  });

  @override
  State<_IndicatorDraftTile> createState() => _IndicatorDraftTileState();
}

class _IndicatorDraftTileState extends State<_IndicatorDraftTile> {
  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.draft.deadline,
      firstDate: DateTime.now(),
      lastDate: widget.ObjectiveDeadline,
    );
    if (picked != null) setState(() => widget.draft.deadline = picked);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.draft;
    final deadlineStr =
        '${d.deadline.day}/${d.deadline.month}/${d.deadline.year}';

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text('Indicador ${widget.index + 1}',
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.close, size: 18),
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
            decoration: const InputDecoration(
              labelText: 'Nombre',
              hintText: '10.000 problemas de ajedrez',
              isDense: true,
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<ActionType>(
            value: d.action,
            isDense: true,
            decoration: const InputDecoration(
              labelText: 'Tipo de bloque',
              isDense: true,
            ),
            items: ActionType.values
                .map((a) => DropdownMenuItem(
                      value: a,
                      child: Text('${a.icon} ${a.label}'),
                    ))
                .toList(),
            onChanged:
                widget.enabled ? (v) => setState(() => d.action = v!) : null,
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: d.descCtrl,
            enabled: widget.enabled,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Descripción de la acción',
              hintText: 'Resolver problemas de táctica en Lichess',
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: d.unitCtrl,
                enabled: widget.enabled,
                decoration: const InputDecoration(
                  labelText: 'Unidad',
                  hintText: 'problemas, libros…',
                  isDense: true,
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: d.targetCtrl,
                enabled: widget.enabled,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Total',
                  isDense: true,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Obligatorio';
                  if (double.tryParse(v) == null) return 'Inválido';
                  return null;
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: d.currentCtrl,
                enabled: widget.enabled,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Actual',
                  isDense: true,
                ),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          TextFormField(
            controller: d.timePerAction,
            enabled: widget.enabled,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
            ],
            decoration: const InputDecoration(
              labelText: 'Minutos por unidad',
              hintText: 'ej. 3 min por problema',
              isDense: true,
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Obligatorio';
              if (double.tryParse(v) == null) return 'Inválido';
              return null;
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: const Text('Fecha límite del indicador',
                style: TextStyle(fontSize: 13)),
            subtitle: Text(deadlineStr, style: const TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.calendar_today_outlined, size: 16),
            onTap: widget.enabled ? _pickDeadline : null,
          ),
        ]),
      ),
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
