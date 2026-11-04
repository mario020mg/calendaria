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

  /// The events still to come, under a header per month in the order they
  /// happen. A month of another year shows its year.
  List<(String, List<AnnualEvent>)> _sections(BuildContext context) {
    final now = DateTime.now();
    final thisYear = DateFormat('LLLL', context.dateLocale);
    final otherYear = DateFormat.yMMMM(context.dateLocale);
    final sections = <(String, List<AnnualEvent>)>[];
    DateTime? month;
    for (final (date, event) in upcomingEvents(_events, now)) {
      if (month == null ||
          date.year != month.year ||
          date.month != month.month) {
        month = DateTime(date.year, date.month);
        final label = date.year == now.year
            ? thisYear.format(month)
            : otherYear.format(month);
        sections.add((label, []));
      }
      sections.last.$2.add(event);
    }
    return sections;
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
      // Only the user's own events: search results live in the finder.
      // Events that already happened aren't shown.
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Builder(builder: (context) {
              final sections = _sections(context);
              if (sections.isEmpty) {
                return _EmptyState(onAdd: () => _openForm());
              }
              return RefreshIndicator(
                onRefresh: _load,
                child: _GroupedEventList(
                  sections: sections,
                  onTap: (e) => _openForm(event: e),
                ),
              );
            }),
    );
  }
}

/// The events still to come from [today] on, each with the date it happens
/// next, soonest first. A one-off event whose date has passed is left out;
/// an annual one that already happened this year comes back next year (an
/// annual Feb 29 in the next leap year). Today's events are still to come.
List<(DateTime, AnnualEvent)> upcomingEvents(
    List<AnnualEvent> events, DateTime today) {
  final day = DateTime(today.year, today.month, today.day);
  bool exists(int year, int month, int d) =>
      DateTime(year, month, d).month == month;
  final upcoming = <(DateTime, AnnualEvent)>[];
  for (final e in events) {
    final year = e.year;
    if (year != null) {
      final date = DateTime(year, e.month, e.day);
      if (!date.isBefore(day)) upcoming.add((date, e));
      continue;
    }
    // Within 8 years there is always a Feb 29.
    for (var y = day.year; y <= day.year + 8; y++) {
      if (!exists(y, e.month, e.day)) continue;
      final date = DateTime(y, e.month, e.day);
      if (date.isBefore(day)) continue;
      upcoming.add((date, e));
      break;
    }
  }
  return upcoming
    ..sort((a, b) {
      final byDate = a.$1.compareTo(b.$1);
      if (byDate != 0) return byDate;
      // Same day: annual events first, then by name.
      final byKind = (a.$2.year == null ? 0 : 1)
          .compareTo(b.$2.year == null ? 0 : 1);
      return byKind != 0 ? byKind : a.$2.name.compareTo(b.$2.name);
    });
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
    required this.sections,
    required this.onTap,
  });

  /// Each month's header and its events, in order.
  final List<(String, List<AnnualEvent>)> sections;
  final void Function(AnnualEvent) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: sections.fold<int>(0, (sum, s) => sum + 1 + s.$2.length),
      itemBuilder: (context, index) {
        // Flatten months + their events into a single index space.
        int cursor = 0;
        for (final (label, events) in sections) {
          if (index == cursor) {
            return _MonthHeader(label: label);
          }
          cursor++;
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
/// (a one-off event's year).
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
