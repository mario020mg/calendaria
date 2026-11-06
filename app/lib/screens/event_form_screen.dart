import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/utils/duration_format.dart';
import 'package:ai_calendar/utils/number_input.dart';
import 'package:ai_calendar/utils/unsaved_changes.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../db/daos/annual_event_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';

class EventFormScreen extends StatefulWidget {
  final AnnualEvent? event;
  final AnnualEventDao? annualEventDao;

  /// Reads the events from the user's own words, the way a new event starts;
  /// defaults to a fresh [AiService].
  final AiService? aiService;
  final UserConfigDao? userConfigDao;
  const EventFormScreen({
    super.key,
    this.event,
    this.annualEventDao,
    this.aiService,
    this.userConfigDao,
  });

  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _prepCtrl = TextEditingController();
  final _aiTextCtrl = TextEditingController();

  int _month = DateTime.now().month;
  int _day = DateTime.now().day;

  /// Year of a one-off event; null = the event repeats every year.
  int? _year;

  ActivationLevel? _minActivation;

  /// Time the plan reserves for the event on its day; null = none, the
  /// user finds the time.
  int? _durationMinutes;
  static const _durationPresets = [15, 30, 45, 60, 90, 120, 180, 240, 360, 480];

  /// Dropdown value of the "Custom…" entry, which asks for hours + minutes.
  static const _customDuration = -1;

  /// Bumped after the custom dialog so the dropdown drops a cancelled
  /// "Custom…" selection and shows [_durationMinutes] again.
  int _durationFieldRev = 0;

  /// Whole part of the day the event takes; when set it replaces
  /// [_durationMinutes].
  EventSlot? _slot;
  List<PostEventAction> _postActions = [];
  bool _isSaving = false;
  // Cycle #43: "Nivel mínimo" and "Notas" sit behind a one-way "Más
  // opciones" button unless the loaded event already uses them.
  bool _showAdvanced = false;
  late final AnnualEventDao _dao;
  late final AiService _ai = widget.aiService ?? AiService();
  bool _generating = false;

  /// A new event starts as a text box; the form is one small button away.
  late bool _writing = widget.event == null;

  /// Bumped when the AI fills the form, so the dropdowns show its values.
  int _aiFillRev = 0;

  @override
  void initState() {
    super.initState();
    _dao = widget.annualEventDao ?? Repository.instance.annualEvent;

    final e = widget.event;
    if (e != null) {
      _nameCtrl.text = e.name;
      _notesCtrl.text = e.notes;
      _prepCtrl.text = e.prepDays.toString();
      _durationMinutes = e.durationMinutes;
      _slot = e.slot;
      _month = e.month;
      _day = e.day;
      _year = e.year;
      _minActivation = e.minActivation;
      _postActions = List.from(e.postActions);
      _showAdvanced = e.minActivation != null || e.notes.isNotEmpty;
    } else {
      _prepCtrl.text = '0';
    }
    _initialSnapshot = _snapshot();
  }

  // ── Unsaved changes (cycle #45) ───────────────────────────────────────────

  late final List<Object?> _initialSnapshot;

  /// Every value `_save` would write, flattened for [hasUnsavedChanges].
  List<Object?> _snapshot() => [
        _aiTextCtrl.text,
        _nameCtrl.text,
        _notesCtrl.text,
        _prepCtrl.text,
        _durationMinutes,
        _slot,
        _month,
        _day,
        _year,
        _minActivation,
        _postActions.length,
        for (final a in _postActions) ...[
          a.description,
          a.deadlineHours,
          a.actionType,
        ],
      ];

  /// Same shape as objective_form_screen.dart: PopScope blocks every back
  /// press and this pops at once when nothing changed, or asks first. The
  /// save and delete flows' own `Navigator.pop` arrive with `didPop == true`.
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
    _notesCtrl.dispose();
    _prepCtrl.dispose();
    _aiTextCtrl.dispose();
    super.dispose();
  }

  // ── Date picker ──────────────────────────────────────────────────────────────

  // FIX (cycle #19): the old clamp (`_day.clamp(1, _daysInMonth(DateTime.now()
  // .year, _month))`) picked a "safe" day using the *current real-world*
  // year rather than a year that actually fits the stored month/day. For a
  // stored Feb-29 event opened in a non-leap current year, that pre-selected
  // Feb 28 in the picker -- confirming without touching the date then
  // silently saved the event as Feb 28 forever. Anchoring to a display year
  // that genuinely contains the stored day (any fixed leap year, for the
  // only case that needs one) lets the picker reproduce the exact stored
  // date, so an unmodified confirm is a true no-op.
  Future<void> _pickDate() async {
    // A one-off event shows and keeps the year it was given.
    final displayYear =
        _year ?? _displayYearFor(_month, _day, DateTime.now().year);

    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(displayYear, _month, _day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null && mounted) {
      setState(() {
        _month = picked.month;
        _day = picked.day;
        if (_year != null) _year = picked.year;
      });
    }
  }

  /// Asks for an exact duration in hours and minutes. Cancelling keeps the
  /// previous one.
  Future<void> _pickCustomDuration() async {
    final picked = await showDialog<int>(
      context: context,
      builder: (_) => _CustomDurationDialog(initialMinutes: _durationMinutes),
    );
    if (!mounted) return;
    setState(() {
      if (picked != null) _durationMinutes = picked;
      _durationFieldRev++;
    });
  }

  /// Switches between an annual event (no year) and a one-off one. A new
  /// one-off event gets the next year in which its month/day hasn't passed
  /// yet (and, for Feb 29, that has a Feb 29).
  void _setOneOff(bool oneOff) {
    setState(() {
      if (!oneOff) {
        _year = null;
        return;
      }
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      var year = now.year;
      while ((_month == 2 && _day == 29 && !_isLeapYear(year)) ||
          DateTime(year, _month, _day).isBefore(today)) {
        year++;
      }
      _year = year;
    });
  }

  /// [preferredYear] unless [month]/[day] is Feb 29 and [preferredYear]
  /// isn't a leap year, in which case a fixed leap year (safely within the
  /// picker's [2000, 2100] bounds) is used instead so the picker can show
  /// Feb 29 exactly rather than clamping it down to Feb 28.
  int _displayYearFor(int month, int day, int preferredYear) {
    if (month == 2 && day == 29 && !_isLeapYear(preferredYear)) {
      return 2024;
    }
    return preferredYear;
  }

  bool _isLeapYear(int year) =>
      (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;

  // ── Write the event (AI) ──────────────────────────────────────────────────

  /// The user describes one or more events in their own words
  /// (AiService.generateEventDrafts) and [_reviewDrafts] shows what was read.
  /// Nothing is saved until the user confirms there; a failed read keeps the
  /// text, so it can be retried or the form used instead.
  Future<void> _writeEvent() async {
    final l = context.l10n;
    final text = _aiTextCtrl.text.trim();
    if (text.isEmpty || _generating) return;
    FocusScope.of(context).unfocus();

    // The name and notes come back in the app's language.
    final locale = Localizations.localeOf(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _generating = true);
    try {
      final cfg = await (widget.userConfigDao ?? Repository.instance.userConfig)
          .getConfig();
      final drafts =
          await _ai.generateEventDrafts(text: text, cfg: cfg, locale: locale);
      if (!mounted) return;
      if (drafts.isEmpty) {
        messenger.showSnackBar(SnackBar(content: Text(l.eventAiNone)));
        return;
      }
      // The AI is done: no spinner behind the list.
      setState(() => _generating = false);
      await _reviewDrafts(drafts);
    } catch (e) {
      debugPrint('EventFormScreen._writeEvent failed: $e');
      if (mounted) {
        messenger.showSnackBar(
            SnackBar(content: Text(AiService.describeError(e, l))));
      }
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  /// Asks which of [drafts] to add and saves them. Cancelling goes back to the
  /// text. A single event can also go to the form instead. If one fails, those
  /// before it stay saved, the snackbar says how many were, and the page stays
  /// open.
  Future<void> _reviewDrafts(List<EventDraft> drafts) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final chosen = await showDialog<List<EventDraft>>(
      context: context,
      builder: (_) => _EventDraftsDialog(
        drafts: drafts,
        onEdit: drafts.length == 1 ? _editDraft : null,
      ),
    );
    if (chosen == null || chosen.isEmpty || !mounted) return;
    setState(() => _isSaving = true);
    var added = 0;
    try {
      for (final draft in chosen) {
        await _dao.insertEvent(draft.toEvent());
        added++;
      }
    } catch (e) {
      debugPrint('EventFormScreen._reviewDrafts failed: $e');
      if (mounted) setState(() => _isSaving = false);
      messenger.showSnackBar(SnackBar(
          content: Text(added == 0
              ? l.saveError
              : '${l.eventAiAdded(added)} · ${l.saveError}')));
      return;
    }
    messenger.showSnackBar(SnackBar(content: Text(l.eventAiAdded(added))));
    if (mounted) Navigator.pop(context);
  }

  /// Opens the form filled with [draft]; words without a date leave today's
  /// date there, and the snackbar says so.
  void _editDraft(EventDraft draft) {
    _fillFrom(draft);
    setState(() => _writing = false);
    final l = context.l10n;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(draft.hasDate ? l.eventAiFilled : l.eventAiNoDate)));
  }

  void _fillFrom(EventDraft draft) {
    setState(() {
      _nameCtrl.text = draft.name;
      if (draft.hasDate) {
        _month = draft.month!;
        _day = draft.day!;
        _year = draft.year;
      }
      _slot = draft.slot;
      _durationMinutes = draft.durationMinutes;
      _prepCtrl.text = '${draft.prepDays}';
      _minActivation = draft.minActivation;
      // What the user already wrote here stays if the AI has nothing to add.
      if (draft.notes.isNotEmpty) _notesCtrl.text = draft.notes;
      if (draft.postActions.isNotEmpty) _postActions = draft.postActions;
      if (_minActivation != null || _notesCtrl.text.isNotEmpty) {
        _showAdvanced = true;
      }
      _durationFieldRev++;
      _aiFillRev++;
    });
  }

  // ── Post-action dialog ────────────────────────────────────────────────────

  Future<void> _addPostAction() async {
    final l = context.l10n;
    final descCtrl = TextEditingController();
    final hoursCtrl = TextEditingController(text: '24');
    ActionType type = ActionType.admin;

    // Cycle #40: the hours field used to strip non-numeric input with a
    // FilteringTextInputFormatter and fall back to `?? 24` on save, so an
    // empty/mistyped/zero deadline was silently replaced. Now it keeps what
    // was typed, shows an inline error and blocks "Añadir" until valid.
    double? parsedHours() {
      final h = parseDecimal(hoursCtrl.text);
      return (h == null || h <= 0) ? null : h;
    }

    final added = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final hours = parsedHours();
          return AlertDialog(
            title: Text(l.eventNewPostAction),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    key: const Key('postActionDescField'),
                    controller: descCtrl,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: InputDecoration(
                      labelText: l.description,
                      hintText: l.eventPostActionHint,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const Key('postActionHoursField'),
                    controller: hoursCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setDialogState(() {}),
                    decoration: InputDecoration(
                      labelText: l.eventDeadlineHours,
                      hintText: '24',
                      errorText: hours == null ? l.enterNumberAboveZero : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<ActionType>(
                    initialValue: type,
                    decoration: InputDecoration(labelText: l.eventActionType),
                    items: ActionType.values
                        .map((a) => DropdownMenuItem(
                              value: a,
                              child: Text('${a.icon} ${a.localized(l)}'),
                            ))
                        .toList(),
                    onChanged: (v) => setDialogState(() => type = v!),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                style: compactFilledButton,
                onPressed: descCtrl.text.trim().isEmpty || hours == null
                    ? null
                    : () => Navigator.pop(ctx, true),
                child: Text(l.add),
              ),
            ],
          );
        },
      ),
    );

    final hours = parsedHours();
    if (added == true && hours != null && mounted) {
      setState(() {
        _postActions = [
          ..._postActions,
          PostEventAction(
            eventId: widget.event?.id ?? 0,
            description: descCtrl.text.trim(),
            deadlineHours: hours,
            actionType: type,
          ),
        ];
      });
    }
  }

  void _removePostAction(int index) {
    setState(() {
      _postActions = List.of(_postActions)..removeAt(index);
    });
  }

  // ── Delete ────────────────────────────────────────────────────────────────

  Future<void> _confirmDelete() async {
    final l = context.l10n;
    final eventName = widget.event!.name;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.eventDelete),
        content: Text(l.deleteConfirmBody(eventName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: compactButtonSize,
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.remove),
          ),
        ],
      ),
    );

    if (ok == true) await _delete();
  }

  Future<void> _delete() async {
    setState(() => _isSaving = true);
    try {
      await _dao.deleteEvent(widget.event!.id!);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('EventFormScreen._delete failed: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.deleteError)),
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
        // A slot already says how long the event takes.
        durationMinutes: _slot == null ? _durationMinutes : null,
        slot: _slot,
        year: _year,
        postActions: _postActions,
      );

      if (widget.event == null) {
        await _dao.insertEvent(event);
      } else {
        await _dao.updateEvent(event);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('EventFormScreen._save failed: $e');
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.saveError)),
        );
      }
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) => _onPopInvoked(didPop),
      child: _buildScaffold(context),
    );
  }

  /// How a new event starts: only a text box, with the form behind a small
  /// button.
  Widget _buildWriting() {
    final l = context.l10n;
    final busy = _generating || _isSaving;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l.eventAiTitle, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        TextField(
          key: const Key('eventAiText'),
          controller: _aiTextCtrl,
          enabled: !busy,
          autofocus: true,
          minLines: 5,
          maxLines: 12,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: l.eventAiHint,
            hintMaxLines: 4,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const Key('eventAiFill'),
          onPressed:
              busy || _aiTextCtrl.text.trim().isEmpty ? null : _writeEvent,
          icon: busy
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome),
          label: Text(l.add),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            key: const Key('eventManualButton'),
            onPressed: busy ? null : () => setState(() => _writing = false),
            child: Text(l.eventAiManual),
          ),
        ),
      ],
    );
  }

  Widget _buildScaffold(BuildContext context) {
    final l = context.l10n;
    final isEdit = widget.event != null;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? l.eventEdit : l.eventsNew),
        actions: [
          if (isEdit)
            IconButton(
              onPressed: _isSaving ? null : _confirmDelete,
              icon: const Icon(Icons.delete_outline),
              color: colorScheme.error,
              tooltip: l.eventDelete,
            ),
        ],
      ),
      body: _writing
          ? _buildWriting()
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ── Back to describing it in words ────────────────────────────
                  if (!isEdit) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        key: const Key('eventAiButton'),
                        onPressed: _isSaving
                            ? null
                            : () => setState(() => _writing = true),
                        icon: const Icon(Icons.auto_awesome, size: 16),
                        label: Text(l.eventAiButton),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],

                  // ── Name ──────────────────────────────────────────────────────
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(
                      labelText: l.name,
                      hintText: l.eventNameHint,
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l.requiredField
                        : null,
                  ),
                  const SizedBox(height: 16),

                  // ── Annual / one-off ──────────────────────────────────────────
                  SegmentedButton<bool>(
                    key: const Key('eventOneOffField'),
                    segments: [
                      ButtonSegment(
                        value: false,
                        icon: const Icon(Icons.repeat),
                        label: Text(l.eventAnnual),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: const Icon(Icons.event),
                        label: Text(l.eventOneOff),
                      ),
                    ],
                    selected: {_year != null},
                    onSelectionChanged:
                        _isSaving ? null : (s) => _setOneOff(s.first),
                  ),
                  const SizedBox(height: 8),

                  // ── Date ──────────────────────────────────────────────────────
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.eventDate),
                    subtitle: Text(
                      _year != null
                          ? DateFormat.yMMMMd(context.dateLocale)
                              .format(DateTime(_year!, _month, _day))
                          : DateFormat.MMMMd(context.dateLocale)
                              .format(DateTime(2024, _month, _day)),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: _isSaving ? null : _pickDate,
                  ),
                  const Divider(),
                  const SizedBox(height: 8),

                  // ── Slot ──────────────────────────────────────────────────────
                  KeyedSubtree(
                    key: ValueKey('eventSlotRev_$_aiFillRev'),
                    child: DropdownButtonFormField<EventSlot?>(
                      key: const Key('eventSlotField'),
                      initialValue: _slot,
                      decoration: InputDecoration(
                        labelText: l.eventSlot,
                        helperText: l.eventSlotHelper,
                      ),
                      items: [
                        DropdownMenuItem(
                            value: null, child: Text(l.eventNoSlot)),
                        for (final s in EventSlot.values)
                          DropdownMenuItem(
                              value: s, child: Text(s.localized(l))),
                      ],
                      onChanged:
                          _isSaving ? null : (v) => setState(() => _slot = v),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Duration (only without a slot) ────────────────────────────
                  if (_slot == null) ...[
                    DropdownButtonFormField<int?>(
                      key: ValueKey('eventDurationField_$_durationFieldRev'),
                      initialValue: _durationMinutes,
                      decoration: InputDecoration(
                        labelText: l.duration,
                        helperText: l.eventDurationHelper,
                        helperMaxLines: 2,
                      ),
                      items: [
                        DropdownMenuItem(
                            value: null, child: Text(l.noDuration)),
                        for (final m in {
                          ..._durationPresets,
                          if (_durationMinutes != null) _durationMinutes!,
                        }.toList()
                          ..sort())
                          DropdownMenuItem(
                              value: m, child: Text(formatMinutes(m))),
                        DropdownMenuItem(
                          value: _customDuration,
                          child: Text(l.eventDurationCustom),
                        ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (v) => v == _customDuration
                              ? _pickCustomDuration()
                              : setState(() => _durationMinutes = v),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // ── Prep days ─────────────────────────────────────────────────
                  TextFormField(
                    controller: _prepCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l.eventPrepDaysLabel,
                      hintText: '0',
                    ),
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      if (n == null || n < 0) return l.enterNumberAtLeastZero;
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  if (!_showAdvanced) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: _isSaving
                            ? null
                            : () => setState(() => _showAdvanced = true),
                        child: Text(l.moreOptions),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ] else ...[
                    // ── Min activation ──────────────────────────────────────────
                    DropdownButtonFormField<ActivationLevel?>(
                      key: ValueKey('eventMinActivationRev_$_aiFillRev'),
                      initialValue: _minActivation,
                      decoration: InputDecoration(
                        labelText: l.eventMinActivation,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(l.eventNoMinimum),
                        ),
                        ...ActivationLevel.values.map(
                          (level) => DropdownMenuItem(
                              value: level, child: Text(level.localized(l))),
                        ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (v) => setState(() => _minActivation = v),
                    ),
                    const SizedBox(height: 16),

                    // ── Notes ───────────────────────────────────────────────────
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l.notes,
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // ── Post-actions ──────────────────────────────────────────────
                  Text(l.eventPostActions,
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _postActions.length; i++)
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(_postActions[i].description),
                        subtitle: Text(
                          '${l.eventHoursAfter(formatDecimal(_postActions[i].deadlineHours))}'
                          ' · ${_postActions[i].actionType.localized(l)}',
                        ),
                        trailing: IconButton(
                          key: Key('postActionDelete_$i'),
                          icon: const Icon(Icons.delete_outline),
                          // Cycle #54: labelled and theme-coloured, like the
                          // other destructive icons.
                          tooltip: l.eventDeletePostAction,
                          color: colorScheme.error,
                          onPressed:
                              _isSaving ? null : () => _removePostAction(i),
                        ),
                      ),
                    ),
                  OutlinedButton(
                    onPressed: _isSaving ? null : _addPostAction,
                    child: Text('+ ${l.eventAddPostAction}'),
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
                        : Text(l.save),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }
}

/// The events the AI read from the user's words, all ticked. One without a
/// date can't be added until the user picks one, which makes it a one-off
/// event; tapping its row or the calendar icon asks for the date. Pops the
/// ticked drafts, or null on cancel. With [onEdit], an "Edit" action closes the
/// dialog and hands it the first draft, with any date picked here.
class _EventDraftsDialog extends StatefulWidget {
  final List<EventDraft> drafts;
  final ValueChanged<EventDraft>? onEdit;
  const _EventDraftsDialog({required this.drafts, this.onEdit});

  @override
  State<_EventDraftsDialog> createState() => _EventDraftsDialogState();
}

class _EventDraftsDialogState extends State<_EventDraftsDialog> {
  late final List<EventDraft> _drafts = List.of(widget.drafts);
  late final List<bool> _ticked = [for (final d in _drafts) d.hasDate];

  Future<void> _pickDate(int i) async {
    final d = _drafts[i];
    final now = DateTime.now();
    // Any leap year can show an annual Feb 29.
    final year = d.year ?? (d.month == 2 && d.day == 29 ? 2024 : now.year);
    final picked = await showDatePicker(
      context: context,
      initialDate: d.hasDate ? DateTime(year, d.month!, d.day!) : now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      // An annual event stays annual.
      _drafts[i] = d.onDate(picked.month, picked.day,
          d.hasDate && d.year == null ? null : picked.year);
      _ticked[i] = true;
    });
  }

  String _details(BuildContext context, EventDraft d) {
    final l = context.l10n;
    final date = !d.hasDate
        ? l.eventAiChooseDate
        : d.year != null
            ? DateFormat.yMMMMd(context.dateLocale)
                .format(DateTime(d.year!, d.month!, d.day!))
            : DateFormat.MMMMd(context.dateLocale)
                .format(DateTime(2024, d.month!, d.day!));
    return [
      date,
      if (d.slot != null) d.slot!.localized(l),
      if (d.durationMinutes != null) formatMinutes(d.durationMinutes!),
      if (d.prepDays > 0) l.eventsPrepDays(d.prepDays),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final count = _ticked.where((t) => t).length;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(_drafts.length == 1 ? l.eventAiOneTitle : l.eventAiManyTitle),
      contentPadding: const EdgeInsets.fromLTRB(8, 16, 8, 0),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: _drafts.length,
          itemBuilder: (context, i) {
            final d = _drafts[i];
            return CheckboxListTile(
              key: Key('eventDraft_$i'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              controlAffinity: ListTileControlAffinity.leading,
              value: _ticked[i],
              title: Text(d.name),
              subtitle: Text(_details(context, d)),
              secondary: IconButton(
                key: Key('eventDraftDate_$i'),
                tooltip: l.eventDate,
                icon: const Icon(Icons.calendar_today, size: 20),
                onPressed: () => _pickDate(i),
              ),
              onChanged: (v) => d.hasDate
                  ? setState(() => _ticked[i] = v ?? false)
                  : _pickDate(i),
            );
          },
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        if (widget.onEdit != null)
          TextButton(
            key: const Key('eventDraftEdit'),
            onPressed: () {
              Navigator.pop(context);
              widget.onEdit!(_drafts.first);
            },
            child: Text(l.eventAiEdit),
          ),
        FilledButton(
          key: const Key('eventDraftsAdd'),
          style: compactFilledButton,
          onPressed: count == 0
              ? null
              : () => Navigator.pop(context, [
                    for (var i = 0; i < _drafts.length; i++)
                      if (_ticked[i]) _drafts[i],
                  ]),
          child: Text('${l.add} ($count)'),
        ),
      ],
    );
  }
}

/// Hours + minutes fields for an exact event duration. Pops the total in
/// minutes (1 min to 24 h), or null on cancel.
class _CustomDurationDialog extends StatefulWidget {
  final int? initialMinutes;
  const _CustomDurationDialog({this.initialMinutes});

  @override
  State<_CustomDurationDialog> createState() => _CustomDurationDialogState();
}

class _CustomDurationDialogState extends State<_CustomDurationDialog> {
  static const _maxMinutes = 24 * 60;

  late final TextEditingController _hoursCtrl;
  late final TextEditingController _minutesCtrl;
  String? _error;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialMinutes;
    _hoursCtrl = TextEditingController(
      text: initial == null ? '' : '${initial ~/ 60}',
    );
    _minutesCtrl = TextEditingController(
      text: initial == null ? '' : '${initial % 60}',
    );
  }

  @override
  void dispose() {
    _hoursCtrl.dispose();
    _minutesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final hours = int.tryParse(_hoursCtrl.text) ?? 0;
    final minutes = int.tryParse(_minutesCtrl.text) ?? 0;
    final total = hours * 60 + minutes;
    if (total < 1 || total > _maxMinutes) {
      setState(() => _error = context.l10n.eventDurationInvalid);
      return;
    }
    Navigator.pop(context, total);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.duration),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('customDurationHours'),
                  controller: _hoursCtrl,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l.durationHoursLabel,
                    hintText: '0',
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  key: const Key('customDurationMinutes'),
                  controller: _minutesCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l.durationMinutesLabel,
                    hintText: '0',
                  ),
                  onSubmitted: (_) => _submit(),
                ),
              ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l.save)),
      ],
    );
  }
}
