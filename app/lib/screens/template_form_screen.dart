import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:image_picker/image_picker.dart';
import '../db/daos/user_config_dao.dart';
import '../db/daos/week_template_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../utils/unsaved_changes.dart';

int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

/// Whether a template block from [start] to [end] has a positive length on a
/// single day. Blocks crossing midnight (e.g. 23:00–01:00) are rejected: the
/// engine doesn't model cross-day template blocks.
bool isValidBlockRange(TimeOfDay start, TimeOfDay end) =>
    _minutes(end) > _minutes(start);

/// The days in [days] that already have a block in [blocks] overlapping
/// `[start, end)` (cycle #46), sorted and each listed once. Blocks that only
/// touch (09:00–10:00 next to 10:00–11:00) don't overlap.
List<int> overlappingDays(List<TemplateBlock> blocks, Iterable<int> days,
    TimeOfDay start, TimeOfDay end) {
  final s = _minutes(start);
  final e = _minutes(end);
  return days
      .toSet()
      .where((d) => blocks.any((b) =>
          b.dayOfWeek == d && s < _minutes(b.end) && _minutes(b.start) < e))
      .toList()
    ..sort();
}

class TemplateFormScreen extends StatefulWidget {
  final WeekTemplate? template;
  final WeekTemplateDao? weekTemplateDao;

  /// Turns a written description of the schedule into blocks ("✨ Escribir
  /// mi horario"); defaults to a fresh [AiService].
  final AiService? aiService;
  final UserConfigDao? userConfigDao;

  /// Picks the schedule photo; defaults to the device's gallery/camera
  /// (image_picker). Injectable for tests.
  final Future<AiImage?> Function(ImageSource source)? imagePicker;

  /// A new template prefilled from a starter (`services/starters.dart`);
  /// saved as new, like an empty form. Ignored when [template] is set.
  final WeekTemplate? starter;

  const TemplateFormScreen({
    super.key,
    this.template,
    this.starter,
    this.weekTemplateDao,
    this.aiService,
    this.userConfigDao,
    this.imagePicker,
  });

  @override
  State<TemplateFormScreen> createState() => _TemplateFormScreenState();
}

class _TemplateFormScreenState extends State<TemplateFormScreen> {
  final _nameCtrl = TextEditingController();
  List<TemplateBlock> _blocks = [];
  int _selectedDay = 0;
  bool _isSaving = false;
  // Set once a block is added or removed; together with a name change it
  // makes a back press ask before discarding (cycle #44).
  bool _blocksChanged = false;
  late final WeekTemplateDao _dao;
  late final AiService _ai;
  late final UserConfigDao _userConfigDao;
  bool _generating = false;

  bool get _hasChanges =>
      _blocksChanged || _nameCtrl.text != (widget.template?.name ?? '');

  String _day(int dow) => weekdayShort(context, dow);

  @override
  void initState() {
    super.initState();
    _dao = widget.weekTemplateDao ?? Repository.instance.weekTemplate;
    _ai = widget.aiService ?? AiService();
    _userConfigDao = widget.userConfigDao ?? Repository.instance.userConfig;
    if (widget.template != null) {
      _nameCtrl.text = widget.template!.name;
      _blocks = List.from(widget.template!.blocks);
    } else if (widget.starter != null) {
      _nameCtrl.text = widget.starter!.name;
      _blocks = List.from(widget.starter!.blocks);
      // Not saved yet: going back asks first.
      _blocksChanged = true;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  // ── Quick Add Flow ──────────────────────────────────────────────────────

  Future<void> _quickAdd() async {
    final l = context.l10n;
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
        title: Text(l.templateWhatTitle),
        content: TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: l.templateWhatHint,
            filled: true,
            fillColor: Theme.of(context)
                .colorScheme
                .surfaceContainerHighest
                .withValues(alpha: 0.3),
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
              child: Text(l.cancel)),
          FilledButton(
              style: compactFilledButton,
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.next)),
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
          title: Text(l.category),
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
                          : Theme.of(context)
                              .dividerColor
                              .withValues(alpha: 0.2),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(a.icon, style: const TextStyle(fontSize: 26)),
                      const SizedBox(height: 4),
                      Text(a.localized(l),
                          textAlign: TextAlign.center,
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
                child: Text(l.back)),
            FilledButton(
                style: compactFilledButton,
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l.next)),
          ],
        ),
      ),
    );

    if (typeOk != true) return;
    // ── STEP 3: HORARIO Y DÍAS ────────────────────────────────────
    if (!mounted) return;
    Widget buildTimePicker(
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
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: Theme.of(context)
                      .colorScheme
                      .outline
                      .withValues(alpha: 0.2)),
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

    // Cycle #44: this step used to ignore its result, so dismissing it
    // (barrier tap / back) still added the blocks. Only an explicit
    // "Confirmar" adds them now, and it needs a day and end > start.
    final timeOk = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final validRange = isValidBlockRange(start, end);
          final canConfirm = validRange && selectedDays.isNotEmpty;
          // Cycle #46: overlapping a fixed block is allowed (it can be
          // intentional) but is pointed out, so it's never done by accident.
          final overlaps = validRange
              ? overlappingDays(_blocks, selectedDays, start, end)
              : const <int>[];
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: Text(l.templateWhenTitle, textAlign: TextAlign.center),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Selectores de Hora en fila
                  Row(
                    children: [
                      buildTimePicker(
                        label: l.start,
                        time: start,
                        onTap: () async {
                          final t = await showTimePicker(
                              context: context, initialTime: start);
                          if (t != null) setDialogState(() => start = t);
                        },
                      ),
                      const SizedBox(width: 12),
                      buildTimePicker(
                        label: l.end,
                        time: end,
                        onTap: () async {
                          final t = await showTimePicker(
                              context: context, initialTime: end);
                          if (t != null) setDialogState(() => end = t);
                        },
                      ),
                    ],
                  ),
                  if (!validRange) ...[
                    const SizedBox(height: 8),
                    Text(
                      l.endAfterStart,
                      style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.error),
                    ),
                  ],
                  if (overlaps.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      l.templateOverlaps(overlaps.map(_day).join(', ')),
                      style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(l.templateRepeatOn,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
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
                        label: Text(_day(i),
                            style:
                                TextStyle(color: isSel ? Colors.white : null)),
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
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l.cancel)),
              FilledButton.icon(
                style: compactFilledButton,
                onPressed: canConfirm ? () => Navigator.pop(ctx, true) : null,
                icon: const Icon(Icons.check_circle_outline),
                label: Text(l.confirm),
              ),
            ],
          );
        },
      ),
    );

    if (timeOk != true || !mounted) return;
    setState(() {
      _blocksChanged = true;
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

  // ── Write the schedule (AI) ─────────────────────────────────────────────

  /// "✨ Escribir mi horario": the user describes the schedule in their own
  /// words, the AI turns it into blocks (AiService.generateTemplateBlocks)
  /// and they're added for review. A block that would overlap an existing
  /// one on its day isn't added; nothing is saved until "Guardar".
  /// Picks a photo of the schedule from [source], shrunk so it uploads fast
  /// (still sharp enough to read). Null if the user cancels or it fails.
  Future<AiImage?> _pickImage(ImageSource source) async {
    final custom = widget.imagePicker;
    if (custom != null) return custom(source);
    try {
      final file = await ImagePicker()
          .pickImage(source: source, maxWidth: 1600, imageQuality: 80);
      if (file == null) return null;
      final bytes = await file.readAsBytes();
      final ext = file.name.split('.').last.toLowerCase();
      final type = file.mimeType ??
          switch (ext) {
            'png' => 'image/png',
            'webp' => 'image/webp',
            'gif' => 'image/gif',
            _ => 'image/jpeg',
          };
      return AiImage(bytes, type);
    } catch (e) {
      debugPrint('TemplateFormScreen._pickImage failed: $e');
      return null;
    }
  }

  Future<void> _writeSchedule() async {
    final l = context.l10n;
    final ctrl = TextEditingController();
    AiImage? image;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) {
          Future<void> pick(ImageSource source) async {
            final picked = await _pickImage(source);
            if (picked != null) setDialog(() => image = picked);
          }

          final canCreate = ctrl.text.trim().isNotEmpty || image != null;
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(l.templateAiTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: ctrl,
                    minLines: 3,
                    maxLines: 6,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (_) => setDialog(() {}),
                    decoration: InputDecoration(
                      hintText: l.templateAiHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(l.templateAiOrImage,
                      style: Theme.of(ctx).textTheme.bodySmall),
                  const SizedBox(height: 8),
                  if (image == null)
                    Wrap(spacing: 8, children: [
                      OutlinedButton.icon(
                        onPressed: () => pick(ImageSource.gallery),
                        icon: const Icon(Icons.photo_library_outlined),
                        label: Text(l.templateAiGallery),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => pick(ImageSource.camera),
                        icon: const Icon(Icons.photo_camera_outlined),
                        label: Text(l.templateAiCamera),
                      ),
                    ])
                  else
                    Row(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(
                          Uint8List.fromList(image!.bytes),
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          // An image the device can't preview still goes
                          // to the AI.
                          errorBuilder: (_, __, ___) => const SizedBox(
                              width: 56,
                              height: 56,
                              child: Icon(Icons.image_outlined)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(l.templateAiImageAdded)),
                      IconButton(
                        tooltip: l.templateAiImageRemove,
                        icon: const Icon(Icons.close),
                        onPressed: () => setDialog(() => image = null),
                      ),
                    ]),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
              FilledButton.icon(
                style: compactFilledButton,
                onPressed: canCreate ? () => Navigator.pop(ctx, true) : null,
                icon: const Icon(Icons.auto_awesome),
                label: Text(l.templateAiCreate),
              ),
            ],
          );
        },
      ),
    );
    final text = ctrl.text.trim();
    if (ok != true || !mounted) return;

    // The block names come back in the app's language.
    final locale = Localizations.localeOf(context);
    setState(() => _generating = true);
    try {
      final cfg = await _userConfigDao.getConfig();
      final blocks = await _ai.generateTemplateBlocks(
          text: text, cfg: cfg, locale: locale, image: image);
      if (!mounted) return;

      final added = <TemplateBlock>[];
      var skipped = 0;
      for (final b in blocks) {
        if (overlappingDays(
                [..._blocks, ...added], [b.dayOfWeek], b.start, b.end)
            .isNotEmpty) {
          skipped++;
          continue;
        }
        added.add(TemplateBlock(
          templateId: widget.template?.id ?? 0,
          dayOfWeek: b.dayOfWeek,
          start: b.start,
          end: b.end,
          action: b.action,
          description: b.description,
          priority: b.priority,
        ));
      }
      setState(() {
        _blocks.addAll(added);
        if (added.isNotEmpty) {
          _blocksChanged = true;
          _selectedDay = added.first.dayOfWeek;
        }
      });
      final message = blocks.isEmpty
          ? l.templateAiNone
          : [
              l.templateAiAdded(added.length),
              if (skipped > 0) l.templateAiSkipped(skipped),
            ].join(' · ');
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AiService.describeError(e, l))));
      }
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  void _deleteBlock(int index) {
    setState(() {
      _blocks.removeAt(index);
      _blocksChanged = true;
    });
  }

  Future<void> _confirmDiscard() async {
    // Shared with the objective and event forms (cycle #45).
    final discard = await confirmDiscardChanges(context);
    if (discard && mounted) Navigator.pop(context);
  }

  Future<void> _save() async {
    // Cycle #29 fix: this used to be `if (_nameCtrl.text.isEmpty) return;`
    // -- no `.trim()`, so a whitespace-only name (e.g. "   ") slipped
    // through and saved verbatim, and no feedback at all on the blank
    // case, unlike every other form in this codebase (event_form_screen.dart/
    // objective_form_screen.dart both surface a validation message via
    // ScaffoldMessenger/Form when a required field is missing).
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.templateNameRequired)),
      );
      return;
    }
    setState(() => _isSaving = true);
    try {
      final t = WeekTemplate(
          id: widget.template?.id,
          name: _nameCtrl.text.trim(),
          blocks: _blocks);
      widget.template == null
          ? await _dao.insertTemplate(t)
          : await _dao.updateTemplate(t);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('TemplateFormScreen._save failed: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.saveError)),
        );
      }
    }
  }

  // Cycle #52 (objective 5): the one way to delete a template (the list's
  // swipe-to-delete is gone). Like `_save`, the pop on success uses
  // Navigator.pop, which PopScope doesn't block, so unsaved edits don't
  // trigger "¿Descartar cambios?".
  Future<void> _confirmDelete() async {
    final l = context.l10n;
    final template = widget.template!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l.templateDeleteTitle),
        content: Text(l.templateDeleteBody(template.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                minimumSize: compactButtonSize,
                backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isSaving = true);
    try {
      await _dao.deleteTemplate(template.id!);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('TemplateFormScreen._confirmDelete failed: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.templateDeleteError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // Cycle #46: listed by start time, like the templates list's
    // `WeekTemplate.blocksForDay`, not in the order they were added.
    // `_deleteBlock(_blocks.indexOf(block))` still finds the right one:
    // `TemplateBlock` has identity equality.
    final currentDayBlocks = _blocks
        .where((b) => b.dayOfWeek == _selectedDay)
        .toList()
      ..sort((a, b) => _minutes(a.start).compareTo(_minutes(b.start)));

    // Cycle #44: a back press with unsaved changes asks first. A successful
    // `_save` uses Navigator.pop, which PopScope doesn't block.
    return PopScope(
      canPop: !_hasChanges,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _nameCtrl,
            // Rebuild so PopScope.canPop reflects the edited name.
            onChanged: (_) => setState(() {}),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            decoration: InputDecoration(
                hintText: l.templateNameHint, border: InputBorder.none),
          ),
          actions: [
            if (widget.template != null)
              IconButton(
                onPressed: _isSaving ? null : _confirmDelete,
                icon: const Icon(Icons.delete_outline),
                color: Theme.of(context).colorScheme.error,
                tooltip: l.templateDeleteTooltip,
              ),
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
                            label: Text(_day(i)),
                            selected: _selectedDay == i,
                            onSelected: (v) => setState(() => _selectedDay = i),
                          ),
                        )),
              ),
            ),
            // Describe the whole schedule in words instead of block by block.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _generating || _isSaving ? null : _writeSchedule,
                  icon: _generating
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.auto_awesome),
                  label: Text(l.templateAiButton),
                ),
              ),
            ),
            Expanded(
              child: currentDayBlocks.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l.templateNoBlocks,
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 6),
                            Text(
                              l.templateNoBlocksHint,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: currentDayBlocks.length,
                      itemBuilder: (context, index) {
                        final block = currentDayBlocks[index];
                        return ListTile(
                          leading: Text(block.action.icon,
                              style: const TextStyle(fontSize: 24)),
                          title: Text(block.description.isEmpty
                              ? block.action.localized(l)
                              : block.description),
                          subtitle: Text(
                              '${block.start.format(context)} - ${block.end.format(context)}'),
                          // Cycle #53: labelled and theme-coloured, like the
                          // other destructive icons.
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_sweep),
                            color: Theme.of(context).colorScheme.error,
                            tooltip: l.templateDeleteBlock,
                            onPressed: () =>
                                _deleteBlock(_blocks.indexOf(block)),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
        // Cycle #55: saved from a bottom button like the event and objective
        // forms, pinned below the list so the FAB floats above it.
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: FilledButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l.save),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _quickAdd,
          label: Text(l.templateNewBlock),
          icon: const Icon(Icons.flash_on),
        ),
      ),
    );
  }
}
