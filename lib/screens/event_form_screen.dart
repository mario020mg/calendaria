import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../db/database.dart';
import '../models/models.dart';

class EventFormScreen extends StatefulWidget {
  final AnnualEvent? event;
  const EventFormScreen({super.key, this.event});

  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _prepCtrl = TextEditingController();

  int _month = DateTime.now().month;
  int _day = DateTime.now().day;

  ActivationLevel? _minActivation;
  List<PostEventAction> _postActions = [];
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    final e = widget.event;
    if (e != null) {
      _nameCtrl.text = e.name;
      _notesCtrl.text = e.notes;
      _prepCtrl.text = e.prepDays.toString();
      _month = e.month;
      _day = e.day;
      _minActivation = e.minActivation;
      _postActions = List.from(e.postActions);
    } else {
      _prepCtrl.text = '0';
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _notesCtrl.dispose();
    _prepCtrl.dispose();
    super.dispose();
  }

  // ── Date picker ──────────────────────────────────────────────────────────────

  Future<void> _pickDate() async {
    // Clamp day to a safe value for the current month before opening the picker.
    final safeDay = _day.clamp(1, _daysInMonth(DateTime.now().year, _month));

    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year, _month, safeDay),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _month = picked.month;
        _day = picked.day;
      });
    }
  }

  int _daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  // ── Post-action dialog ────────────────────────────────────────────────────

  // ── Delete ────────────────────────────────────────────────────────────────

  Future<void> _confirmDelete() async {
    final eventName = widget.event!.name;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar evento'),
        content:
            Text('¿Eliminar "$eventName"? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (ok == true) await _delete();
  }

  Future<void> _delete() async {
    setState(() => _isSaving = true);
    try {
      await AppDatabase.instance.deleteEvent(widget.event!.id!);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al eliminar: $e')),
        );
      }
    }
  }

  // ── Save ──────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final prepDays = int.tryParse(_prepCtrl.text) ?? 0;

    setState(() => _isSaving = true);
    try {
      final event = AnnualEvent(
        id: widget.event?.id,
        name: _nameCtrl.text.trim(),
        month: _month,
        day: _day,
        prepDays: prepDays,
        notes: _notesCtrl.text.trim(),
        minActivation: _minActivation,
        postActions: _postActions,
      );

      if (widget.event == null) {
        await AppDatabase.instance.insertEvent(event);
      } else {
        await AppDatabase.instance.updateEvent(event);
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

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.event != null;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar evento' : 'Nuevo evento'),
        actions: [
          if (isEdit)
            IconButton(
              onPressed: _isSaving ? null : _confirmDelete,
              icon: const Icon(Icons.delete_outline),
              color: colorScheme.error,
              tooltip: 'Eliminar evento',
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ── Name ──────────────────────────────────────────────────────
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                hintText: 'p. ej. Reunión anual',
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
            ),
            const SizedBox(height: 16),

            // ── Date ──────────────────────────────────────────────────────
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Fecha (día / mes)'),
              subtitle: Text(
                '$_day / $_month',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _isSaving ? null : _pickDate,
            ),
            const Divider(),
            const SizedBox(height: 8),

            // ── Prep days ─────────────────────────────────────────────────
            TextFormField(
              controller: _prepCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Días de preparación',
                hintText: '0',
              ),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                if (n == null || n < 0) return 'Introduce un número ≥ 0';
                return null;
              },
            ),
            const SizedBox(height: 16),

            // ── Min activation ────────────────────────────────────────────
            DropdownButtonFormField<ActivationLevel?>(
              value: _minActivation,
              decoration: const InputDecoration(
                labelText: 'Nivel mínimo de activación',
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Sin mínimo'),
                ),
                ...ActivationLevel.values.map(
                  (l) => DropdownMenuItem(value: l, child: Text(l.label)),
                ),
              ],
              onChanged:
                  _isSaving ? null : (v) => setState(() => _minActivation = v),
            ),
            const SizedBox(height: 16),

            // ── Notes ─────────────────────────────────────────────────────
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notas',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),

            // ── Save ──────────────────────────────────────────────────────
            FilledButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
