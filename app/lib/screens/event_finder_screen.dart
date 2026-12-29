import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:maplibre_gl/maplibre_gl.dart' as ml;

import '../db/daos/objective_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/device_city.dart';
import '../services/event_suggestion_service.dart';
import '../theme/app_theme.dart';

/// Premium event search with filters: which goals, when (a period and the
/// weekdays in it), where (city, distance, online), and the results as a
/// list or on a map. Opened from the Events tab, which owns adding an event
/// to the user's events ([onAdd], [isAdded]) and opening its link.
class EventFinderScreen extends StatefulWidget {
  final EventSuggestionService? suggestionService;
  final ObjectiveDao? objectiveDao;
  final Future<void> Function(SuggestedEvent) onAdd;
  final bool Function(SuggestedEvent) isAdded;
  final Future<void> Function(SuggestedEvent) onOpenLink;

  /// Opens on the map instead of the list.
  final bool startOnMap;

  const EventFinderScreen({
    super.key,
    this.suggestionService,
    this.objectiveDao,
    required this.onAdd,
    required this.isAdded,
    required this.onOpenLink,
    this.startOnMap = false,
  });

  @override
  State<EventFinderScreen> createState() => _EventFinderScreenState();
}

/// OpenStreetMap maps from OpenFreeMap, drawn by MapLibre: free, no key, no
/// usage limits. The style follows the app's light or dark theme.
String _mapStyleUrl(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? 'https://tiles.openfreemap.org/styles/dark'
        : 'https://tiles.openfreemap.org/styles/positron';

String _hex(Color c) =>
    '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// One colour per goal, in the order of the user's goals. The first three
/// follow the theme's brand colours.
List<Color> get _goalPalette => [
      AppColors.violet,
      AppColors.teal,
      AppColors.amber,
      Color(0xFFFF7AA2),
      Color(0xFF5AB0FF),
      Color(0xFF9BE15D),
      Color(0xFFFF9F43),
      Color(0xFFB388FF),
    ];

const _radiusOptions = [5, 10, 25, 50, 100];

class _EventFinderScreenState extends State<EventFinderScreen> {
  late final EventSuggestionService _service;
  late final ObjectiveDao _objectiveDao;

  EventSearchFilters _filters = EventSearchFilters.initial();
  String _city = '';
  bool _onlineOnly = false;
  ({double lat, double lng})? _cityPos;
  List<Objective> _objectives = [];
  List<SuggestedEvent> _results = [];
  bool _loading = true;
  bool _searching = false;
  bool _showMap = false;
  final Set<SuggestedEvent> _adding = {};
  ml.MapLibreMapController? _mapController;
  bool _styleLoaded = false;
  String? _drawnSignature;

  /// The events shown on the map, by the id of their circle.
  final Map<String, SuggestedEvent> _pins = {};

  @override
  void dispose() {
    _mapController?.onCircleTapped.remove(_onPinTapped);
    super.dispose();
  }

  void _onPinTapped(ml.Circle circle) {
    final e = _pins[circle.id];
    if (e != null) _showOnMap(e);
  }

  /// Draws [events] as goal-coloured dots and zooms to show them all.
  Future<void> _drawPins(List<SuggestedEvent> events) async {
    final c = _mapController;
    if (c == null) return;
    try {
      await c.clearCircles();
      _pins.clear();
      for (final e in events) {
        final circle = await c.addCircle(ml.CircleOptions(
          geometry: ml.LatLng(e.lat!, e.lng!),
          circleRadius: 9,
          circleColor: _hex(_goalColor(e.objective)),
          circleStrokeColor: '#FFFFFF',
          circleStrokeWidth: 2,
        ));
        _pins[circle.id] = e;
      }
      if (events.length >= 2) {
        var south = events.first.lat!, north = south;
        var west = events.first.lng!, east = west;
        for (final e in events) {
          south = e.lat! < south ? e.lat! : south;
          north = e.lat! > north ? e.lat! : north;
          west = e.lng! < west ? e.lng! : west;
          east = e.lng! > east ? e.lng! : east;
        }
        await c.moveCamera(ml.CameraUpdate.newLatLngBounds(
          ml.LatLngBounds(
              southwest: ml.LatLng(south, west),
              northeast: ml.LatLng(north, east)),
          left: 48,
          top: 48,
          right: 48,
          // Room for the attribution line at the bottom.
          bottom: 80,
        ));
      } else if (events.length == 1) {
        await c.moveCamera(ml.CameraUpdate.newLatLngZoom(
            ml.LatLng(events.first.lat!, events.first.lng!), 13));
      }
    } catch (e) {
      debugPrint('EventFinderScreen._drawPins failed: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _service = widget.suggestionService ?? EventSuggestionService.instance;
    _objectiveDao = widget.objectiveDao ?? Repository.instance.objective;
    _showMap = widget.startOnMap;
    _load();
  }

  Future<void> _load() async {
    try {
      final filters = await _service.getFilters();
      final location = await _service.getLocation();
      final objectives = await _objectiveDao.getObjectives();
      var cached = await _service.getCached();
      if (!mounted) return;
      setState(() {
        _filters = filters.copyWith(
            // Goals deleted since the last search are no longer chosen.
            objectives: filters.objectives
                .where((n) => objectives.any((o) => o.name == n))
                .toSet());
        _city = location.city;
        _onlineOnly = location.onlineOnly || location.city.isEmpty;
        _objectives = objectives;
        _results = cached;
        _loading = false;
      });
      _locateCity();
      // Results from a search made before the map existed get their places.
      if (cached.any((e) => !e.isOnline && !e.hasPosition)) {
        cached = await _service.geocode(cached);
        if (mounted) setState(() => _results = cached);
      }
    } catch (e) {
      debugPrint('EventFinderScreen._load failed: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _locateCity() async {
    final pos = _onlineOnly ? null : await _service.cityPosition(_city);
    if (mounted) setState(() => _cityPos = pos);
  }

  Color _goalColor(String? objective) {
    final i = _objectives.indexWhere((o) => o.name == objective);
    return i < 0 ? AppColors.onSurface : _goalPalette[i % _goalPalette.length];
  }

  bool _goalShown(String? objective) =>
      _filters.objectives.isEmpty || _filters.objectives.contains(objective);

  /// Kilometres from the search city, when both are on the map.
  int? _distanceKm(SuggestedEvent e) {
    final city = _cityPos;
    if (city == null || !e.hasPosition) return null;
    return const Distance()
        .as(LengthUnit.Kilometer, LatLng(city.lat, city.lng),
            LatLng(e.lat!, e.lng!))
        .round();
  }

  /// The results that match the filters, soonest first. Changing the goals,
  /// days or distance applies at once to what was already found.
  List<SuggestedEvent> get _visible {
    return _results
        .where((e) => _goalShown(e.objective) && _matchesWhenWhere(e))
        .toList()
      ..sort((a, b) {
        final byDate = a.date.compareTo(b.date);
        return byDate != 0 ? byDate : (a.time ?? '').compareTo(b.time ?? '');
      });
  }

  /// On a chosen day and, when a distance is set, within it (events the
  /// map couldn't place are kept).
  bool _matchesWhenWhere(SuggestedEvent e) {
    if (!_filters.allows(e.date)) return false;
    final radius = _filters.radiusKm;
    if (radius == null || e.isOnline) return true;
    final km = _distanceKm(e);
    return km == null || km <= radius;
  }

  Future<void> _setFilters(EventSearchFilters filters) async {
    setState(() => _filters = filters);
    try {
      await _service.saveFilters(filters);
    } catch (e) {
      debugPrint('EventFinderScreen._setFilters failed: $e');
    }
  }

  void _toggleGoal(String name) {
    final chosen = {..._filters.objectives};
    if (chosen.isEmpty) {
      chosen.add(name);
    } else if (!chosen.remove(name)) {
      chosen.add(name);
    }
    // Every goal chosen is the same as "All goals".
    if (chosen.length == _objectives.length) chosen.clear();
    _setFilters(_filters.copyWith(objectives: chosen));
  }

  Future<void> _search() async {
    if (_searching) return;
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    if (!_onlineOnly && _city.isEmpty) {
      await _editWhere();
      if (!mounted || (!_onlineOnly && _city.isEmpty)) return;
    }
    final objectives = _filters.objectives.isEmpty
        ? _objectives
        : _objectives
            .where((o) => _filters.objectives.contains(o.name))
            .toList();
    if (objectives.isEmpty) {
      messenger
          .showSnackBar(SnackBar(content: Text(l.eventsSearchNoObjectives)));
      return;
    }
    final language = Localizations.localeOf(context).languageCode;
    setState(() => _searching = true);
    String message;
    try {
      var found = await _service.search(
          objectives: objectives, language: language, filters: _filters);
      if (mounted) setState(() => _results = found);
      found = await _service.geocode(found);
      if (mounted) setState(() => _results = found);
      message = l.eventsSearchDone(found.length);
    } on EventSuggestionException catch (e) {
      debugPrint('EventFinderScreen._search failed: $e');
      message = e.isQuotaExceeded
          ? l.eventsSearchLimit
          : e.needsSignIn
              ? l.premiumSignInNeeded
              : l.eventsSearchError;
    } catch (e) {
      debugPrint('EventFinderScreen._search failed: $e');
      message = l.eventsSearchError;
    } finally {
      if (mounted) setState(() => _searching = false);
    }
    if (mounted) messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _add(SuggestedEvent e) async {
    if (_adding.contains(e) || widget.isAdded(e)) return;
    setState(() => _adding.add(e));
    try {
      await widget.onAdd(e);
    } finally {
      if (mounted) setState(() => _adding.remove(e));
    }
  }

  // ── Filter sheets ───────────────────────────────────────────────────────

  String _whenLabel(BuildContext context) {
    final fmt = DateFormat.MMMd(context.dateLocale);
    final period = '${fmt.format(_filters.from)} – ${fmt.format(_filters.to)}';
    if (_filters.weekdays.isEmpty) return period;
    final days = (_filters.weekdays.toList()..sort())
        .map((d) => weekdayShort(context, d - 1))
        .join(', ');
    return '$period · $days';
  }

  String _whereLabel(BuildContext context) {
    final l = context.l10n;
    if (_onlineOnly) return l.eventFinderOnline;
    final radius = _filters.radiusKm;
    return radius == null ? _city : '$_city · ${l.eventFinderKm(radius)}';
  }

  Future<void> _editWhen() async {
    final l = context.l10n;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    var draft = _filters;

    EventSearchFilters preset(int which) {
      switch (which) {
        case 0: // this weekend
          final sat = today.add(Duration(days: (6 - today.weekday) % 7));
          final from = today.weekday == 7 ? today : sat;
          return draft.copyWith(
              from: from,
              to: today.weekday == 7 ? today : sat.add(const Duration(days: 1)),
              weekdays: {});
        case 1:
          return draft.copyWith(
              from: today, to: today.add(const Duration(days: 14)));
        case 2:
          return draft.copyWith(
              from: today, to: DateTime(today.year, today.month + 1, 0));
        default:
          return draft.copyWith(
              from: today,
              to: DateTime(today.year, today.month + 3, today.day));
      }
    }

    final result = await showModalBottomSheet<EventSearchFilters>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final fmt = DateFormat.yMMMEd(ctx.dateLocale);
        final presets = [
          l.eventFinderThisWeekend,
          l.eventFinderNext2Weeks,
          l.eventFinderThisMonth,
          l.eventFinderNext3Months,
        ];
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l.eventFinderWhen,
                    style: Theme.of(ctx).textTheme.titleLarge),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (i, label) in presets.indexed)
                      ActionChip(
                        label: Text(label),
                        onPressed: () => setSheet(() => draft = preset(i)),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(l.eventFinderPeriod,
                    style: Theme.of(ctx).textTheme.labelLarge),
                const SizedBox(height: 6),
                OutlinedButton.icon(
                  icon: const Icon(Icons.date_range),
                  label: Text(
                      '${fmt.format(draft.from)} – ${fmt.format(draft.to)}'),
                  onPressed: () async {
                    final picked = await showDateRangePicker(
                      context: ctx,
                      firstDate: today,
                      lastDate: today.add(const Duration(days: 180)),
                      initialDateRange: DateTimeRange(
                          start:
                              draft.from.isBefore(today) ? today : draft.from,
                          end: draft.to.isBefore(today) ? today : draft.to),
                    );
                    if (picked != null) {
                      setSheet(() => draft =
                          draft.copyWith(from: picked.start, to: picked.end));
                    }
                  },
                ),
                const SizedBox(height: 16),
                Text(l.eventFinderWeekdays,
                    style: Theme.of(ctx).textTheme.labelLarge),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    FilterChip(
                      label: Text(l.eventFinderAnyDay),
                      selected: draft.weekdays.isEmpty,
                      onSelected: (_) =>
                          setSheet(() => draft = draft.copyWith(weekdays: {})),
                    ),
                    for (var d = 1; d <= 7; d++)
                      FilterChip(
                        label: Text(weekdayShort(ctx, d - 1)),
                        selected: draft.weekdays.contains(d),
                        onSelected: (on) => setSheet(() {
                          final days = {...draft.weekdays};
                          on ? days.add(d) : days.remove(d);
                          draft = draft.copyWith(
                              weekdays: days.length == 7 ? {} : days);
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, draft),
                  child: Text(l.eventFinderApply),
                ),
              ],
            ),
          ),
        );
      }),
    );
    if (result != null && mounted) await _setFilters(result);
  }

  Future<void> _editWhere() async {
    final l = context.l10n;
    final cityCtrl = TextEditingController(text: _city);
    var onlineOnly = _onlineOnly;
    int? radius = _filters.radiusKm;
    var locating = false;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.eventFinderWhere,
                      style: Theme.of(ctx).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cityCtrl,
                    enabled: !onlineOnly,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      labelText: l.settingsCity,
                      hintText: l.settingsCityHint,
                      suffixIcon: IconButton(
                        tooltip: l.eventsUseMyLocation,
                        icon: locating
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.my_location),
                        onPressed: onlineOnly || locating
                            ? null
                            : () async {
                                setSheet(() => locating = true);
                                final city = await deviceCity();
                                if (!ctx.mounted) return;
                                setSheet(() {
                                  locating = false;
                                  if (city != null) cityCtrl.text = city;
                                });
                              },
                      ),
                    ),
                    onChanged: (_) => setSheet(() {}),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.settingsOnlineOnly),
                    value: onlineOnly,
                    onChanged: (v) => setSheet(() => onlineOnly = v ?? false),
                  ),
                  if (!onlineOnly) ...[
                    Text(l.eventFinderDistance,
                        style: Theme.of(ctx).textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        ChoiceChip(
                          label: Text(l.eventFinderAnyDistance),
                          selected: radius == null,
                          onSelected: (_) => setSheet(() => radius = null),
                        ),
                        for (final km in _radiusOptions)
                          ChoiceChip(
                            label: Text(l.eventFinderKm(km)),
                            selected: radius == km,
                            onSelected: (_) => setSheet(() => radius = km),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: onlineOnly || cityCtrl.text.trim().isNotEmpty
                        ? () => Navigator.pop(ctx, true)
                        : null,
                    child: Text(l.eventFinderApply),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
    final city = cityCtrl.text.trim();
    cityCtrl.dispose();
    if (ok != true || !mounted) return;
    try {
      await _service.saveLocation(city: city, onlineOnly: onlineOnly);
    } catch (e) {
      debugPrint('EventFinderScreen._editWhere save failed: $e');
    }
    if (!mounted) return;
    setState(() {
      _city = city;
      _onlineOnly = onlineOnly || city.isEmpty;
      _cityPos = null;
    });
    await _setFilters(_filters.copyWith(radiusKm: () => radius));
    _locateCity();
  }

  // ── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.eventFinderTitle),
        actions: [
          // The map is a second way to look at the chosen goals' events.
          IconButton(
            tooltip: _showMap ? l.eventFinderList : l.eventFinderMap,
            icon: Icon(_showMap ? Icons.view_list : Icons.map_outlined),
            onPressed: _results.isEmpty ? null : _toggleMap,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              style: compactFilledButton,
              onPressed: _searching || _loading ? null : _search,
              icon: _searching
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.travel_explore, size: 18),
              label: Text(l.eventFinderSearch),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_objectives.isNotEmpty) _goalCards(context),
                _whenWhereRow(context),
                if (_searching) ...[
                  const LinearProgressIndicator(minHeight: 2),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: Text(l.eventsSearching,
                        style: TextStyle(
                            fontSize: 12, color: AppColors.onSurface)),
                  ),
                ],
                const Divider(height: 1),
                Expanded(
                  child: _results.isEmpty
                      ? _message(l.eventFinderEmpty)
                      : _showMap
                          ? visible.isEmpty
                              ? _message(l.eventFinderNoMatch)
                              : _map(context, visible)
                          : _byGoal(context, visible),
                ),
              ],
            ),
    );
  }

  Widget _message(String text) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(text,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.onSurface)),
        ),
      );

  void _toggleMap() => setState(() {
        _showMap = !_showMap;
        // The map is built again each time it's shown.
        _mapController?.onCircleTapped.remove(_onPinTapped);
        _mapController = null;
        _styleLoaded = false;
        _drawnSignature = null;
      });

  /// How many events [objective] has with the current dates and distance
  /// (the goal choice aside); null objective counts every goal.
  int _countFor(String? objective) => _results
      .where((e) =>
          (objective == null || e.objective == objective) &&
          _matchesWhenWhere(e))
      .length;

  /// The main choice: one card per goal, with its colour and how many events
  /// it has. Tapping cards chooses which goals the page shows and searches.
  Widget _goalCards(BuildContext context) {
    final l = context.l10n;
    Widget card({
      required String label,
      required Color color,
      required int count,
      required bool selected,
      required VoidCallback onTap,
    }) =>
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Material(
            color: selected ? color.withAlpha(45) : AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                  color: selected ? color : AppColors.outline,
                  width: selected ? 2 : 1),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: onTap,
              child: SizedBox(
                width: 136,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        CircleAvatar(radius: 6, backgroundColor: color),
                        const Spacer(),
                        if (selected)
                          Icon(Icons.check_circle, size: 18, color: color),
                      ]),
                      const SizedBox(height: 8),
                      Text(label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              height: 1.2)),
                      const Spacer(),
                      Text('$count',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: count > 0 ? color : AppColors.onSurface)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

    return SizedBox(
      height: 124,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        children: [
          card(
            label: l.eventFinderAllGoals,
            color: AppColors.onBg,
            count: _countFor(null),
            selected: _filters.objectives.isEmpty,
            onTap: () => _setFilters(_filters.copyWith(objectives: {})),
          ),
          for (final o in _objectives)
            card(
              label: o.name,
              color: _goalColor(o.name),
              count: _countFor(o.name),
              selected: _filters.objectives.contains(o.name),
              onTap: () => _toggleGoal(o.name),
            ),
        ],
      ),
    );
  }

  /// When and where, as two small chips under the goals.
  Widget _whenWhereRow(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Row(children: [
          ActionChip(
            visualDensity: VisualDensity.compact,
            avatar: const Icon(Icons.event, size: 16),
            label:
                Text(_whenLabel(context), style: const TextStyle(fontSize: 12)),
            onPressed: _editWhen,
          ),
          const SizedBox(width: 8),
          ActionChip(
            visualDensity: VisualDensity.compact,
            avatar: Icon(_onlineOnly ? Icons.public : Icons.place_outlined,
                size: 16),
            label: Text(_whereLabel(context),
                style: const TextStyle(fontSize: 12)),
            onPressed: _editWhere,
          ),
        ]),
      );

  /// The events under a header per goal, soonest first. A chosen goal with
  /// nothing found says so, so the user knows to search for it.
  Widget _byGoal(BuildContext context, List<SuggestedEvent> events) {
    final l = context.l10n;
    final goals = [
      for (final o in _objectives)
        if (_filters.objectives.isEmpty
            ? events.any((e) => e.objective == o.name)
            : _filters.objectives.contains(o.name))
          o.name,
      // Events of a goal that no longer exists still show.
      ...{
        for (final e in events)
          if (!_objectives.any((o) => o.name == e.objective)) e.objective ?? ''
      },
    ];
    if (goals.isEmpty) return _message(l.eventFinderNoMatch);
    final children = <Widget>[];
    for (final goal in goals) {
      final mine = events.where((e) => (e.objective ?? '') == goal).toList();
      final color = _goalColor(goal);
      children.add(Padding(
        padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
        child: Row(children: [
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(goal.isEmpty ? l.eventsSuggested : goal,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          ),
          Text('${mine.length}',
              style: TextStyle(fontWeight: FontWeight.w700, color: color)),
        ]),
      ));
      if (mine.isEmpty) {
        children.add(Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 4, 8),
          child: Text(l.eventFinderNoEventsForGoal,
              style: TextStyle(color: AppColors.onSurface)),
        ));
      }
      for (final e in mine) {
        children.add(_eventCard(context, e, showDate: true, showGoal: false));
      }
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 32),
      children: children,
    );
  }

  Widget _eventCard(BuildContext context, SuggestedEvent e,
      {bool showDate = false, bool showGoal = true, VoidCallback? onAdd}) {
    final l = context.l10n;
    final km = _distanceKm(e);
    final added = widget.isAdded(e);
    final adding = _adding.contains(e);
    final details = [
      if (showDate) DateFormat.MMMEd(context.dateLocale).format(e.date),
      if (e.time != null) e.time!,
      e.isOnline ? l.eventFinderOnline : (e.address ?? e.place),
      if (km != null) l.eventFinderAway(km),
    ].join(' · ');
    return Card(
      color: AppColors.surfaceHigh,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5, right: 10),
                  child: CircleAvatar(
                      radius: 5, backgroundColor: _goalColor(e.objective)),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(details,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13, color: AppColors.onSurface)),
                      if (showGoal && e.objective != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(e.objective!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: _goalColor(e.objective))),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () => widget.onOpenLink(e),
                  icon: const Icon(Icons.open_in_new, size: 16),
                  label: Text(l.eventsSuggestedOpenLink),
                ),
                added
                    ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Icon(Icons.check_circle,
                            color: AppColors.success, size: 22),
                      )
                    : TextButton.icon(
                        onPressed: adding ? null : (onAdd ?? () => _add(e)),
                        icon: const Icon(Icons.add, size: 16),
                        label: Text(l.eventsSuggestedAdd),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _map(BuildContext context, List<SuggestedEvent> events) {
    final l = context.l10n;
    final placed = events.where((e) => e.hasPosition).toList();
    final elsewhere = events.length - placed.length;
    final city = _cityPos;
    final center = city != null
        ? ml.LatLng(city.lat, city.lng)
        : placed.isNotEmpty
            ? ml.LatLng(placed.first.lat!, placed.first.lng!)
            : const ml.LatLng(40.4168, -3.7038);
    // Redraw the dots when the filters change what's shown.
    final signature = placed.map((e) => '${e.url}|${e.date}').join(';');
    if (_styleLoaded && signature != _drawnSignature) {
      _drawnSignature = signature;
      WidgetsBinding.instance.addPostFrameCallback((_) => _drawPins(placed));
    }
    return Column(
      children: [
        Expanded(
          child: ml.MapLibreMap(
            styleString: _mapStyleUrl(context),
            initialCameraPosition: ml.CameraPosition(target: center, zoom: 11),
            rotateGesturesEnabled: false,
            compassEnabled: false,
            tiltGesturesEnabled: false,
            myLocationEnabled: false,
            attributionButtonPosition: ml.AttributionButtonPosition.bottomLeft,
            onMapCreated: (c) {
              _mapController = c;
              c.onCircleTapped.add(_onPinTapped);
            },
            onStyleLoadedCallback: () {
              _styleLoaded = true;
              _drawnSignature = signature;
              _drawPins(placed);
            },
          ),
        ),
        if (elsewhere > 0)
          Material(
            color: AppColors.surface,
            child: ListTile(
              dense: true,
              leading: const Icon(Icons.public, size: 20),
              title: Text(l.eventFinderNotOnMap(elsewhere)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => setState(() => _showMap = false),
            ),
          ),
      ],
    );
  }

  void _showOnMap(SuggestedEvent e) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
          // Rebuilt by the sheet so "Add" turns into the check mark.
          child: StatefulBuilder(
            builder: (ctx, setSheet) =>
                _eventCard(ctx, e, showDate: true, onAdd: () async {
              setSheet(() {});
              await _add(e);
              if (ctx.mounted) setSheet(() {});
            }),
          ),
        ),
      ),
    );
  }
}
