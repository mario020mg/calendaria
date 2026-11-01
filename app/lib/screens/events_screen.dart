import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:intl/intl.dart';
import '../db/daos/annual_event_dao.dart';
import '../db/daos/objective_dao.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/billing_service.dart';
import '../services/device_city.dart';
import '../services/event_suggestion_service.dart';
import '../utils/duration_format.dart';
import 'event_finder_screen.dart';
import 'event_form_screen.dart';
import 'premium_screen.dart';

class EventsScreen extends StatefulWidget {
  final AnnualEventDao? annualEventDao;
  final ObjectiveDao? objectiveDao;
  final EventSuggestionService? suggestionService;
  final BillingService? billingService;
  const EventsScreen({
    super.key,
    this.annualEventDao,
    this.objectiveDao,
    this.suggestionService,
    this.billingService,
  });

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  List<AnnualEvent> _events = [];
  bool _loading = true;
  late final AnnualEventDao _dao;
  late final ObjectiveDao _objectiveDao;
  late final EventSuggestionService _suggestions;
  late final BillingService _billing;

  /// Results of the last event search, kept in `shared_preferences`.
  List<SuggestedEvent> _suggested = [];
  bool _searching = false;

  /// Suggestions whose Add is in flight, so a double tap adds them once.
  final Set<SuggestedEvent> _adding = {};

  /// Time the day plan reserves for an added suggestion. The search gives
  /// no duration, and an event without one gets no time in the plan.
  static const _suggestedDurationMinutes = 120;

  @override
  void initState() {
    super.initState();
    _dao = widget.annualEventDao ?? Repository.instance.annualEvent;
    _objectiveDao = widget.objectiveDao ?? Repository.instance.objective;
    _suggestions = widget.suggestionService ?? EventSuggestionService.instance;
    _billing = widget.billingService ?? BillingService.instance;
    _load();
    _loadSuggestions();
    // Premium may be confirmed after this screen is built.
    _billing.premium.addListener(_autoSearchIfDue);
  }

  @override
  void dispose() {
    _billing.premium.removeListener(_autoSearchIfDue);
    super.dispose();
  }

  /// Shows the cached results, then searches on its own when the last
  /// search is [EventSuggestionService.searchInterval] or more old.
  Future<void> _loadSuggestions() async {
    try {
      final cached = await _suggestions.getCached();
      if (mounted) setState(() => _suggested = cached);
    } catch (e) {
      debugPrint('EventsScreen._loadSuggestions failed: $e');
    }
    await _autoSearchIfDue();
  }

  Future<void> _autoSearchIfDue() async {
    if (!mounted || _searching || !_billing.premium.value) return;
    try {
      // Never on its own before the user said where to look (the first
      // search button press asks, see _askLocation).
      if (!await _suggestions.locationChosen()) return;
      if (!await _suggestions.isSearchDue()) return;
    } catch (e) {
      debugPrint('EventsScreen._autoSearchIfDue failed: $e');
      return;
    }
    await _search(automatic: true);
  }

  /// The search button without Premium: says it's a Premium feature and
  /// offers the Premium screen.
  Future<void> _showPremiumRequired() async {
    final l = context.l10n;
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.travel_explore),
        title: Text(l.premiumTitle),
        content: Text(l.eventsSearchPremiumOnly),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(
            style: compactFilledButton,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.eventsSearchSeePremium),
          ),
        ],
      ),
    );
    if (open != true || !mounted) return;
    await _openPremium();
  }

  /// The event finder: filters by goal, dates, weekdays and distance, with
  /// the results on a list or a map. Its search results come back here.
  Future<void> _openFinder({bool onMap = false}) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => EventFinderScreen(
        startOnMap: onMap,
        suggestionService: _suggestions,
        objectiveDao: _objectiveDao,
        onAdd: _addSuggestion,
        isAdded: _isAdded,
        onOpenLink: _openLink,
      ),
    ));
    if (!mounted) return;
    try {
      final cached = await _suggestions.getCached();
      if (mounted) setState(() => _suggested = cached);
    } catch (e) {
      debugPrint('EventsScreen._openFinder reload failed: $e');
    }
  }

  Future<void> _openPremium() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PremiumScreen(
        billing: _billing,
      ),
    ));
  }

  /// Runs an event search. An [automatic] (weekly) search stays silent
  /// unless it finds something; the button reports every outcome.
  Future<void> _search({bool automatic = false}) async {
    if (_searching || !mounted) return;
    // The first time, ask where to look.
    if (!automatic && !await _suggestions.locationChosen()) {
      if (!mounted || !await _askLocation()) return;
    }
    if (!mounted) return;
    final language = Localizations.localeOf(context).languageCode;
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _searching = true);
    String? message;
    try {
      final objectives = await _objectiveDao.getObjectives();
      if (objectives.isEmpty) {
        if (!automatic) message = l.eventsSearchNoObjectives;
      } else {
        final found = await _suggestions.search(
          objectives: objectives,
          language: language,
        );
        if (mounted) setState(() => _suggested = found);
        if (!automatic || found.isNotEmpty) {
          message = l.eventsSearchDone(found.length);
        }
      }
    } on EventSuggestionException catch (e) {
      debugPrint('EventsScreen._search failed: $e');
      if (!automatic) {
        message = e.isQuotaExceeded
            ? l.eventsSearchLimit
            : e.needsSignIn
                ? l.premiumSignInNeeded
                : l.eventsSearchError;
      }
    } catch (e) {
      debugPrint('EventsScreen._search failed: $e');
      if (!automatic) message = l.eventsSearchError;
    } finally {
      if (mounted) setState(() => _searching = false);
    }
    if (message != null && mounted) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  /// The first search: where to look for events -- the phone's location
  /// (asks for permission), a typed city, or online only. Saved for
  /// Settings and later searches. False when cancelled.
  Future<bool> _askLocation() async {
    final l = context.l10n;
    final cityCtrl = TextEditingController();
    var onlineOnly = false;
    var locating = false;
    var failed = false;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) {
          Future<void> locate() async {
            setDialog(() {
              locating = true;
              failed = false;
            });
            final city = await deviceCity();
            if (!ctx.mounted) return;
            setDialog(() {
              locating = false;
              failed = city == null;
              if (city != null) cityCtrl.text = city;
            });
          }

          final canSearch = onlineOnly || cityCtrl.text.trim().isNotEmpty;
          return AlertDialog(
            icon: const Icon(Icons.place_outlined),
            title: Text(l.settingsEventLocation),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.eventsLocationAsk),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: onlineOnly || locating ? null : locate,
                    icon: locating
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.my_location),
                    label: Text(l.eventsUseMyLocation),
                  ),
                  if (failed) ...[
                    const SizedBox(height: 6),
                    Text(l.eventsLocationFailed,
                        style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(ctx).colorScheme.error)),
                  ],
                  const SizedBox(height: 8),
                  TextField(
                    controller: cityCtrl,
                    enabled: !onlineOnly,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                        labelText: l.settingsCity,
                        hintText: l.settingsCityHint),
                    onChanged: (_) => setDialog(() {}),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.settingsOnlineOnly),
                    value: onlineOnly,
                    onChanged: (v) => setDialog(() => onlineOnly = v ?? false),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l.cancel)),
              FilledButton(
                style: compactFilledButton,
                onPressed: canSearch ? () => Navigator.pop(ctx, true) : null,
                child: Text(l.eventsSearchNow),
              ),
            ],
          );
        },
      ),
    );
    final city = cityCtrl.text;
    cityCtrl.dispose();
    if (ok != true) return false;
    try {
      await _suggestions.saveLocation(city: city, onlineOnly: onlineOnly);
    } catch (e) {
      debugPrint('EventsScreen._askLocation save failed: $e');
    }
    return true;
  }

  Future<void> _load() async {
    if (!_loading) setState(() => _loading = true);
    try {
      final events = await _dao.getEvents();
      if (mounted) {
        setState(() {
          _events = events
            ..sort((a, b) {
              final mCmp = a.month.compareTo(b.month);
              if (mCmp != 0) return mCmp;
              final dCmp = a.day.compareTo(b.day);
              // Same day: annual events first, then one-offs by year.
              return dCmp != 0 ? dCmp : (a.year ?? 0).compareTo(b.year ?? 0);
            });
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('EventsScreen._load failed: $e');
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.eventsLoadError)),
        );
      }
    }
  }

  /// Upcoming suggestions (today onwards) not yet added, soonest first.
  /// Added ones are already listed among the user's events.
  List<SuggestedEvent> get _upcomingSuggested {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _suggested
        .where((s) => !s.date.isBefore(today) && !_isAdded(s))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  /// True once [s] is among the user's events (same name and date).
  bool _isAdded(SuggestedEvent s) => _events.any((e) =>
      e.year == s.date.year &&
      e.month == s.date.month &&
      e.day == s.date.day &&
      e.name.trim().toLowerCase() == s.name.toLowerCase());

  /// Saves [s] as a one-off event; the day plan then reserves
  /// [_suggestedDurationMinutes] for it on its date.
  Future<void> _addSuggestion(SuggestedEvent s) async {
    if (_adding.contains(s) || _isAdded(s)) return;
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _adding.add(s));
    String message;
    try {
      await _dao.insertEvent(AnnualEvent(
        name: s.name,
        month: s.date.month,
        day: s.date.day,
        year: s.date.year,
        durationMinutes: _suggestedDurationMinutes,
        notes: [s.place, s.url].where((t) => t.trim().isNotEmpty).join('\n'),
      ));
      message = l.eventsSuggestedAdded;
      await _load();
    } catch (e) {
      debugPrint('EventsScreen._addSuggestion failed: $e');
      message = l.eventsSuggestedAddError;
    } finally {
      if (mounted) setState(() => _adding.remove(s));
    }
    if (mounted) messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  /// Opens a suggestion's link in the browser.
  Future<void> _openLink(SuggestedEvent s) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final uri = Uri.tryParse(s.url);
    try {
      if (uri == null || !uri.hasScheme) throw FormatException(s.url);
      await _billing.openExternalUrl(uri);
    } catch (e) {
      debugPrint('EventsScreen._openLink failed: $e');
      if (mounted) {
        messenger
            .showSnackBar(SnackBar(content: Text(l.eventsSuggestedOpenError)));
      }
    }
  }

  Future<void> _openForm({AnnualEvent? event}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EventFormScreen(event: event, annualEventDao: _dao),
      ),
    );
    _load();
  }

  // Groups events by month for section headers.
  Map<int, List<AnnualEvent>> get _byMonth {
    final map = <int, List<AnnualEvent>>{};
    for (final e in _events) {
      (map[e.month] ??= []).add(e);
    }
    return map;
  }

  /// Month names (index 1 = January) in the active language.
  List<String> _monthNames(BuildContext context) {
    final format = DateFormat('LLLL', context.dateLocale);
    return ['', for (var m = 1; m <= 12; m++) format.format(DateTime(2024, m))];
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.navEvents,
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              l.eventsSubtitle,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        actions: [
          // Event search is a Premium feature (the server refuses others).
          // Everyone sees the button; without Premium it explains how to
          // get it instead of searching.
          ValueListenableBuilder<bool>(
            valueListenable: _billing.premium,
            builder: (context, premium, _) {
              final pending = premium ? _upcomingSuggested.length : 0;
              return IconButton(
                icon: _searching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Badge.count(
                        count: pending,
                        isLabelVisible: pending > 0,
                        child: const Icon(Icons.travel_explore),
                      ),
                tooltip: l.eventFinderTitle,
                onPressed: _searching
                    ? null
                    : premium
                        ? () => _openFinder()
                        : _showPremiumRequired,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l.eventsNew,
            onPressed: () => _openForm(),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          // "Sugeridos" is a Premium feature, like the search itself.
          : ValueListenableBuilder<bool>(
              valueListenable: _billing.premium,
              builder: (context, premium, _) {
                final upcoming =
                    premium ? _upcomingSuggested : const <SuggestedEvent>[];
                // Without Premium, say what it adds here.
                final Widget? suggested = !premium
                    ? _PremiumEventsTeaser(onSeePremium: _openPremium)
                    : upcoming.isEmpty
                        ? null
                        : _SuggestedSection(
                            suggestions: upcoming,
                            isAdding: _adding.contains,
                            onAdd: _addSuggestion,
                            onOpenLink: _openLink,
                            onOpenFinder: () => _openFinder(),
                          );
                // A search takes up to a minute: say so on top.
                final Widget? header = premium && _searching
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _SearchingBanner(),
                          if (suggested != null) suggested,
                        ],
                      )
                    : suggested;
                if (_events.isEmpty) {
                  if (header == null) {
                    return _EmptyState(onAdd: () => _openForm());
                  }
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    children: [
                      header,
                      const SizedBox(height: 32),
                      _EmptyState(onAdd: () => _openForm()),
                    ],
                  );
                }
                return RefreshIndicator(
                  onRefresh: _load,
                  child: _GroupedEventList(
                    header: header,
                    byMonth: _byMonth,
                    monthNames: _monthNames(context),
                    onTap: (e) => _openForm(event: e),
                  ),
                );
              },
            ),
    );
  }
}

// ── Suggested events ──────────────────────────────────────────────────────────

/// Shown without Premium: Premium finds real events related to the user's
/// objectives, and a button opens the Premium screen.
class _PremiumEventsTeaser extends StatelessWidget {
  const _PremiumEventsTeaser({required this.onSeePremium});

  final VoidCallback onSeePremium;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(Icons.travel_explore, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(l.eventsPremiumTeaserTitle,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ]),
            const SizedBox(height: 8),
            Text(l.eventsPremiumTeaserText,
                style: TextStyle(color: colorScheme.onSurfaceVariant)),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onSeePremium,
                child: Text(l.eventsSearchSeePremium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The search results above the user's events, as one horizontal row so
/// they never push the user's own events down. Two cards fit side by side
/// and the edge of a third peeks in at the right, so it's clear the row
/// scrolls.
class _SuggestedSection extends StatelessWidget {
  const _SuggestedSection({
    required this.suggestions,
    required this.isAdding,
    required this.onAdd,
    required this.onOpenLink,
    required this.onOpenFinder,
  });

  final List<SuggestedEvent> suggestions;
  final bool Function(SuggestedEvent) isAdding;
  final void Function(SuggestedEvent) onAdd;
  final void Function(SuggestedEvent) onOpenLink;
  final VoidCallback onOpenFinder;

  /// Space between cards, and the list's side padding the row bleeds into.
  static const _gap = 8.0;
  static const _sidePadding = 16.0;

  /// Cards that fit from the row's start to the screen edge: two whole
  /// ones plus a third cut by the edge.
  static const _visibleCards = 2.35;

  /// Asks what to do with a tapped suggestion: open its page or add it.
  Future<void> _choose(BuildContext context, SuggestedEvent s) async {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium
        ?.copyWith(color: colorScheme.onSurfaceVariant);
    final host = (Uri.tryParse(s.url)?.host ?? '').replaceFirst('www.', '');

    Widget info(IconData icon, String text) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(child: Text(text, style: muted)),
            ],
          ),
        );

    final action = await showModalBottomSheet<_SuggestionAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.name,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              info(Icons.event,
                  DateFormat.yMMMMEEEEd(context.dateLocale).format(s.date)),
              if (s.place.trim().isNotEmpty)
                info(Icons.place_outlined, s.place.trim()),
              if (s.objective != null) info(Icons.flag_outlined, s.objective!),
              if (host.isNotEmpty) info(Icons.link, host),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => Navigator.pop(ctx, _SuggestionAction.add),
                icon: const Icon(Icons.event_available),
                label: Text(l.eventsSuggestedAdd),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(ctx, _SuggestionAction.open),
                icon: const Icon(Icons.open_in_new),
                label: Text(l.eventsSuggestedOpenLink),
              ),
            ],
          ),
        ),
      ),
    );
    switch (action) {
      case _SuggestionAction.add:
        onAdd(s);
      case _SuggestionAction.open:
        onOpenLink(s);
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    // Room for a 3-line name, place and goal, growing with the font size.
    final cardHeight = MediaQuery.textScalerOf(context).scale(160);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Row(
            children: [
              Icon(Icons.auto_awesome, size: 18, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                l.eventsSuggested,
                style: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Badge(
                label: Text('${suggestions.length}'),
                backgroundColor: colorScheme.secondaryContainer,
                textColor: colorScheme.onSecondaryContainer,
              ),
              const Spacer(),
              TextButton(
                onPressed: onOpenFinder,
                child: Text(l.eventFinderSeeAll),
              ),
            ],
          ),
        ),
        LayoutBuilder(builder: (context, constraints) {
          // The row runs past the list's side padding to the screen edges,
          // so the third card is cut by the edge itself.
          final rowWidth = constraints.maxWidth + 2 * _sidePadding;
          final cardWidth =
              (rowWidth - _sidePadding - 2 * _gap) / _visibleCards;
          return SizedBox(
            height: cardHeight,
            child: OverflowBox(
              maxWidth: rowWidth,
              minWidth: rowWidth,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: _sidePadding),
                itemCount: suggestions.length,
                separatorBuilder: (_, __) => const SizedBox(width: _gap),
                itemBuilder: (context, i) {
                  final s = suggestions[i];
                  return SizedBox(
                    width: cardWidth,
                    child: _SuggestedCard(
                      suggestion: s,
                      adding: isAdding(s),
                      onTap: () => _choose(context, s),
                    ),
                  );
                },
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        const Divider(height: 16),
      ],
    );
  }
}

enum _SuggestionAction { add, open }

/// While an event search runs: it searches the web and checks every link,
/// so it takes a while.
class _SearchingBanner extends StatelessWidget {
  const _SearchingBanner();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: cs.primaryContainer.withAlpha(90),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Icon(Icons.travel_explore, size: 20, color: cs.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(context.l10n.eventsSearching)),
            ]),
            const SizedBox(height: 10),
            const LinearProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

/// One search result in the horizontal row: date, name, place and the
/// goal it was found for. Tapping it asks whether to add it or open its
/// page; while it's being added a spinner covers it.
class _SuggestedCard extends StatelessWidget {
  const _SuggestedCard({
    required this.suggestion,
    required this.adding,
    required this.onTap,
  });

  final SuggestedEvent suggestion;
  final bool adding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = suggestion;
    final muted = theme.textTheme.bodySmall
        ?.copyWith(color: colorScheme.onSurfaceVariant);
    final date = DateFormat.MMMEd(context.dateLocale).format(s.date);

    Widget info(IconData icon, String text, {Color? color}) => Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Icon(icon,
                  size: 13, color: color ?? colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: color == null ? muted : muted?.copyWith(color: color),
                ),
              ),
            ],
          ),
        );

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.secondaryContainer.withAlpha(60),
      child: InkWell(
        onTap: adding ? null : onTap,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      date,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      s.name,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (s.place.trim().isNotEmpty)
                    info(Icons.place_outlined, s.place.trim()),
                  if (s.objective != null)
                    info(Icons.flag_outlined, s.objective!,
                        color: colorScheme.primary),
                ],
              ),
            ),
            if (adding)
              Positioned.fill(
                child: ColoredBox(
                  color: colorScheme.surface.withAlpha(160),
                  child: const Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('📆', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 16),
          Text(
            l.eventsEmpty,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text(
            l.eventsEmptyHint,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: Text(l.eventsNew),
          ),
        ],
      ),
    );
  }
}

// ── Grouped list ──────────────────────────────────────────────────────────────

class _GroupedEventList extends StatelessWidget {
  const _GroupedEventList({
    this.header,
    required this.byMonth,
    required this.monthNames,
    required this.onTap,
  });

  /// Shown above the months (the "Sugeridos" section), if any.
  final Widget? header;
  final Map<int, List<AnnualEvent>> byMonth;
  final List<String> monthNames;
  final void Function(AnnualEvent) onTap;

  @override
  Widget build(BuildContext context) {
    final months = byMonth.keys.toList()..sort();
    final offset = header == null ? 0 : 1;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: offset +
          months.fold<int>(0, (sum, m) => sum + 1 + byMonth[m]!.length),
      itemBuilder: (context, index) {
        if (index < offset) return header!;
        index -= offset;
        // Flatten months + their events into a single index space.
        int cursor = 0;
        for (final month in months) {
          if (index == cursor) {
            return _MonthHeader(label: monthNames[month]);
          }
          cursor++;
          final events = byMonth[month]!;
          if (index < cursor + events.length) {
            return _EventCard(
              event: events[index - cursor],
              onTap: onTap,
            );
          }
          cursor += events.length;
        }
        return const SizedBox.shrink();
      },
    );
  }
}

// ── Month header ──────────────────────────────────────────────────────────────

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 6),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
      ),
    );
  }
}

// ── Event card ────────────────────────────────────────────────────────────────

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final AnnualEvent event;
  final void Function(AnnualEvent) onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final e = event;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onTap(e),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DateBadge(
                day: e.day,
                month: e.month,
                // A one-off event happens only in this year.
                footer: e.year?.toString(),
                color: colorScheme.primaryContainer,
                onColor: colorScheme.onPrimaryContainer,
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            e.name,
                            style: theme.textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (e.minActivation != null)
                          _ActivationChip(level: e.minActivation!),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined,
                            size: 13, color: colorScheme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          l.eventsPrepDays(e.prepDays),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                        if (e.durationMinutes != null) ...[
                          const SizedBox(width: 10),
                          Icon(Icons.schedule,
                              size: 13, color: colorScheme.onSurfaceVariant),
                          const SizedBox(width: 4),
                          Text(
                            formatMinutes(e.durationMinutes!),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                        if (e.postActions.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          Icon(Icons.checklist_rounded,
                              size: 13, color: colorScheme.onSurfaceVariant),
                          const SizedBox(width: 4),
                          Text(
                            l.eventsActionsCount(e.postActions.length),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ],
                    ),
                    if (e.slot != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.event_busy_outlined,
                              size: 13, color: colorScheme.primary),
                          const SizedBox(width: 4),
                          Text(
                            e.slot!.localized(l),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: colorScheme.primary),
                          ),
                        ],
                      ),
                    ],
                    if (e.notes.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        e.notes,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right,
                  size: 18, color: colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Date badge ────────────────────────────────────────────────────────────────

/// Day and short month on a coloured tile, with an optional small [footer]
/// (a one-off event's year, a suggestion's weekday).
class _DateBadge extends StatelessWidget {
  const _DateBadge({
    required this.day,
    required this.month,
    this.footer,
    required this.color,
    required this.onColor,
  });

  final int day;
  final int month;
  final String? footer;
  final Color color;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 44,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            '$day',
            style: theme.textTheme.titleMedium?.copyWith(
              color: onColor,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
          Text(
            DateFormat('LLL', context.dateLocale)
                .format(DateTime(2024, month))
                .replaceAll('.', '')
                .toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(color: onColor),
          ),
          if (footer != null)
            Text(
              footer!,
              maxLines: 1,
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: onColor, fontSize: 10),
            ),
        ],
      ),
    );
  }
}

// ── Activation chip ───────────────────────────────────────────────────────────

class _ActivationChip extends StatelessWidget {
  const _ActivationChip({required this.level});
  final ActivationLevel level;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFFBBF24).withAlpha(30),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFBBF24).withAlpha(80),
          width: 0.5,
        ),
      ),
      child: Text(
        level.localized(context.l10n),
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFFF59E0B),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
