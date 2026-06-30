import 'package:flutter/material.dart';
import '../db/database.dart';
import '../models/models.dart';

class TemplateFormScreen extends StatefulWidget {
  final WeekTemplate? template;
  const TemplateFormScreen({super.key, this.template});

  @override
  State<TemplateFormScreen> createState() => _TemplateFormScreenState();
}

class _TemplateFormScreenState extends State<TemplateFormScreen> {
  final _nameCtrl = TextEditingController();
  List<TemplateBlock> _blocks = [];
  int _selectedDay = 0;
  bool _isSaving = false;

  static const _days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sab', 'Dom'];

  @override
  void initState() {
    super.initState();
    if (widget.template != null) {
      _nameCtrl.text = widget.template!.name;
      _blocks = List.from(widget.template!.blocks);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  // ── Quick Add Flow ──────────────────────────────────────────────────────

  Future<void> _quickAdd() async {
    ActionType action = ActionType.work;
    String desc = '';
    TimeOfDay start = const TimeOfDay(hour: 9, minute: 0);
    TimeOfDay end = const TimeOfDay(hour: 10, minute: 0);
    List<int> selectedDays = [_selectedDay];

    // STEP 1: Info & Type (Flow: Texto -> Tipo)
    final descOk = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('¿Qué vas a hacer?'),
        content: TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Ej: Estudiar para el examen...',
            filled: true,
            fillColor:
                Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none),
          ),
          textCapitalization: TextCapitalization.sentences,
          onChanged: (v) => desc = v,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Siguiente')),
        ],
      ),
    );

    if (descOk != true) return;

    // ── STEP 2: TIPO DE ACTIVIDAD ────────────────────────────────
    if (!mounted) return;
    final typeOk = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('Categoría'),
          content: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: ActionType.values.map((a) {
              final isSelected = action == a;
              return InkWell(
                onTap: () => setDialogState(() => action = a),
                borderRadius: BorderRadius.circular(16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 75,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).dividerColor.withOpacity(0.2),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(a.icon, style: const TextStyle(fontSize: 26)),
                      const SizedBox(height: 4),
                      Text(a.label,
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Atrás')),
            FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Siguiente')),
          ],
        ),
      ),
    );

    if (typeOk != true) return;
    Widget _buildTimePicker(
        {required String label,
        required TimeOfDay time,
        required VoidCallback onTap}) {
      return Expanded(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            decoration: BoxDecoration(
              color:
                  Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color:
                      Theme.of(context).colorScheme.outline.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.access_time_filled, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      time.format(
                          context), // Aquí Flutter ya pone el AM/PM automáticamente según el locale
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('¿A qué hora?', textAlign: TextAlign.center),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Selectores de Hora en fila
                Row(
                  children: [
                    _buildTimePicker(
                      label: 'Inicio',
                      time: start,
                      onTap: () async {
                        final t = await showTimePicker(
                            context: context, initialTime: start);
                        if (t != null) setDialogState(() => start = t);
                      },
                    ),
                    const SizedBox(width: 12),
                    _buildTimePicker(
                      label: 'Fin',
                      time: end,
                      onTap: () async {
                        final t = await showTimePicker(
                            context: context, initialTime: end);
                        if (t != null) setDialogState(() => end = t);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Repetir en:',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                const SizedBox(height: 12),
                // Chips de días con multiselect
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(7, (i) {
                    final isSel = selectedDays.contains(i);
                    return FilterChip(
                      label: Text(_days[i],
                          style: TextStyle(color: isSel ? Colors.white : null)),
                      selected: isSel,
                      selectedColor: Theme.of(context).colorScheme.primary,
                      checkmarkColor: Colors.white,
                      onSelected: (v) => setDialogState(() =>
                          v ? selectedDays.add(i) : selectedDays.remove(i)),
                    );
                  }),
                ),
              ],
            ),
          ),
          actions: [
            FilledButton.icon(
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Confirmar'),
            ),
          ],
        ),
      ),
    );

    setState(() {
      for (var day in selectedDays) {
        _blocks.add(TemplateBlock(
          templateId: widget.template?.id ?? 0,
          dayOfWeek: day,
          start: start,
          end: end,
          action: action,
          description: desc.trim(),
          priority: 3, // Siempre ALTA
        ));
      }
    });
  }

  void _deleteBlock(int index) {
    setState(() => _blocks.removeAt(index));
  }

  Future<void> _save() async {
    if (_nameCtrl.text.isEmpty) return;
    setState(() => _isSaving = true);
    final t = WeekTemplate(
        id: widget.template?.id, name: _nameCtrl.text, blocks: _blocks);
    widget.template == null
        ? await AppDatabase.instance.insertTemplate(t)
        : await AppDatabase.instance.updateTemplate(t);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final currentDayBlocks =
        _blocks.where((b) => b.dayOfWeek == _selectedDay).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _nameCtrl,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
              hintText: 'Nombre de plantilla...', border: InputBorder.none),
        ),
        actions: [
          IconButton(
              onPressed: _isSaving ? null : _save, icon: const Icon(Icons.save))
        ],
      ),
      body: Column(
        children: [
          // Selector de día rápido
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: List.generate(
                  7,
                  (i) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(_days[i]),
                          selected: _selectedDay == i,
                          onSelected: (v) => setState(() => _selectedDay = i),
                        ),
                      )),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: currentDayBlocks.length,
              itemBuilder: (context, index) {
                final block = currentDayBlocks[index];
                return ListTile(
                  leading: Text(block.action.icon,
                      style: const TextStyle(fontSize: 24)),
                  title: Text(block.description.isEmpty
                      ? block.action.label
                      : block.description),
                  subtitle: Text(
                      '${block.start.format(context)} - ${block.end.format(context)}'),
                  trailing: IconButton(
                    icon:
                        const Icon(Icons.delete_sweep, color: Colors.redAccent),
                    onPressed: () => _deleteBlock(_blocks.indexOf(block)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _quickAdd,
        label: const Text('Nuevo Bloque'),
        icon: const Icon(Icons.flash_on),
      ),
    );
  }
}
