import 'dart:async';

import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/services/calendar_engine/calendar_engine.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../db/daos/user_config_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/billing_service.dart';
import '../services/calendar_sync_service.dart';
import '../services/calendar_sync_settings.dart';
import '../services/event_suggestion_service.dart';
import '../services/plan_notifications.dart';
import '../services/setup_guide.dart';
import '../services/starters.dart';
import '../services/theme_setting.dart';
import '../theme/app_theme.dart';
import '../widgets/activation_chips.dart';
import '../widgets/starter_chips.dart';
import '../widgets/sync_card.dart';
import '../widgets/sync_key_card.dart';
import 'ai_settings_screen.dart';
import 'changelog_screen.dart';
import 'feedback_screen.dart';
import 'onboarding_screen.dart';
import 'premium_screen.dart';
import 'sign_in_screen.dart';

/// Returns an error message if the usable window [start]–[end] is empty or
/// doesn't sit inside [wake]–[bed], or `null` if it is valid.
///
/// An [end] before [start] runs past midnight (09:00–01:00), like a [bed]
/// at or before [wake]: the planner reads those times as the end of the day
/// that began at [start] (see `TimeUtils.planMinute`). An [end] equal to
/// [start] would leave no time at all. Scoped to the usable-day window
/// only -- the energy peak/valley pairs are purely descriptive strings in
/// the AI context with no minute-math consumer. The message is in [l]'s
/// language (the device's when omitted).
String? validateUsableWindow(
    TimeOfDay start, TimeOfDay end, TimeOfDay wake, TimeOfDay bed,
    [AppLocalizations? l]) {
  int minutes(TimeOfDay t) => t.hour * 60 + t.minute;
  final startMinutes = minutes(start);
  var endMinutes = minutes(end);
  if (endMinutes == startMinutes) {
    return (l ?? deviceL10n()).settingsWindowError;
  }
  if (endMinutes < startMinutes) endMinutes += 24 * 60;
  final wakeMinutes = minutes(wake);
  var bedMinutes = minutes(bed);
  if (bedMinutes <= wakeMinutes) bedMinutes += 24 * 60;
  if (startMinutes < wakeMinutes || endMinutes > bedMinutes) {
    return (l ?? deviceL10n()).settingsWindowOutsideDay;
  }
  return null;
}

class SettingsScreen extends StatefulWidget {
  final UserConfigDao? userConfigDao;
  final AiService? aiService;
  final BillingService? billing;
  final AuthService? auth;
  const SettingsScreen(
      {super.key, this.userConfigDao, this.aiService, this.billing, this.auth});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  UserConfig? _cfg;
  // FIX (cycle #33): `_load()`'s catch block used to only debugPrint + show
  // a SnackBar, never giving `_cfg` a value -- `build()` special-cased
  // `_cfg == null` to spin forever, with no way out short of navigating away
  // and back, unlike every other screen in this app (e.g. ObjectivesScreen/
  // EventsScreen default their loaded list to `[]` so the screen stays
  // usable after a failed load). This flag drives an explicit error/retry
  // state instead.
  bool _loadError = false;
  // Every change is saved on its own (no "Guardar" button). Saves run one
  // after another through this chain, so a slow write never lands after a
  // newer one.
  Future<void> _saveChain = Future.value();
  // The city field saves once typing pauses.
  Timer? _cityDebounce;
  // What is in the database, so an invalid window never overwrites it.
  UserConfig? _savedCfg;
  // Where to look for suggested events. Kept in shared_preferences under
  // EventSuggestionService's keys, which every search request reads.
  final _cityCtrl = TextEditingController();
  bool _onlineOnly = false;
  // Calendar sync picker: whether calendar access is granted, and the
  // device's calendars (CalendarSyncService) shown as checkboxes.
  bool _calendarAccess = false;
  List<DeviceCalendarInfo> _deviceCalendars = const [];
  late final UserConfigDao _dao;
  late final AiService _aiService;
  late final BillingService _billing;
  late final AuthService _auth;

  @override
  void initState() {
    super.initState();
    _dao = widget.userConfigDao ?? Repository.instance.userConfig;
    _aiService = widget.aiService ?? AiService();
    _billing = widget.billing ?? BillingService.instance;
    _auth = widget.auth ?? AuthService.instance;
    _billing.load();
    _auth.load();
    _loadCalendarSync();
    _load();
  }

  Future<void> _loadCalendarSync() async {
    await CalendarSyncSettings.instance.load();
    await CalendarSyncService.instance.loadSelection();
    if (CalendarSyncSettings.instance.readEnabled.value) {
      await _loadCalendars(request: false);
    }
  }

  /// Lists the device's calendars for the picker, asking for calendar
  /// access first when [request] is set.
  Future<void> _loadCalendars({required bool request}) async {
    final sync = CalendarSyncService.instance;
    final access =
        request ? await sync.requestPermission() : await sync.hasPermission();
    final calendars =
        access ? await sync.listCalendars() : <DeviceCalendarInfo>[];
    if (mounted) {
      setState(() {
        _calendarAccess = access;
        _deviceCalendars = calendars;
      });
    }
  }

  /// After write-back is turned off: offers to delete the 'DuaStella'
  /// calendar and its plan events. Keeping it leaves it untouched.
  Future<void> _offerCalendarCleanup(AppLocalizations l) async {
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.settingsCalendarCleanupTitle),
        content: Text(l.settingsCalendarCleanupBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.settingsCalendarCleanupKeep)),
          TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l.delete)),
        ],
      ),
    );
    if (confirmed != true) return;
    await CalendarSyncService.instance.removeDuaStellaCalendar();
  }

  /// The device's calendars as checkboxes; the checked ones are saved.
  Widget _calendarPicker(AppLocalizations l) {
    if (!_calendarAccess) {
      return ListTile(
        leading: const Icon(Icons.lock_outline),
        title: Text(l.settingsCalendarNoAccess),
        onTap: () => _loadCalendars(request: true),
      );
    }
    return ValueListenableBuilder<Set<String>>(
      valueListenable: CalendarSyncService.instance.selectedIds,
      builder: (context, selected, _) => Column(children: [
        ListTile(
            dense: true,
            title: Text(l.settingsCalendarPick,
                style: const TextStyle(fontWeight: FontWeight.w600))),
        for (final c in _deviceCalendars)
          CheckboxListTile(
            dense: true,
            secondary: Icon(Icons.circle,
                size: 14, color: c.color == null ? null : Color(c.color!)),
            title: Text(c.name),
            subtitle: c.accountName == null ? null : Text(c.accountName!),
            value: selected.contains(c.id),
            onChanged: (v) =>
                CalendarSyncService.instance.setSelected(c.id, v ?? false),
          ),
      ]),
    );
  }

  @override
  void dispose() {
    // A city typed right before leaving still gets saved.
    if (_cityDebounce?.isActive ?? false) {
      _cityDebounce!.cancel();
      final city = _cityCtrl.text.trim();
      _saveChain = _saveChain.then((_) async {
        try {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(EventSuggestionService.cityKey, city);
        } catch (e) {
          debugPrint('SettingsScreen.dispose city save failed: $e');
        }
      });
    }
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final cfg = await _dao.getConfig();
      var city = '';
      var onlineOnly = false;
      try {
        final prefs = await SharedPreferences.getInstance();
        city = prefs.getString(EventSuggestionService.cityKey) ?? '';
        onlineOnly =
            prefs.getBool(EventSuggestionService.onlineOnlyKey) ?? false;
      } catch (e) {
        debugPrint('SettingsScreen._load event location failed: $e');
      }
      if (mounted) {
        setState(() {
          _cfg = cfg;
          _savedCfg = cfg;
          _cityCtrl.text = city;
          _onlineOnly = onlineOnly;
          _loadError = false;
        });
      }
    } catch (e) {
      debugPrint('SettingsScreen._load failed: $e');
      // FIX (cycle #34): this used to also fire a SnackBar with overlapping
      // wording ("Error al cargar la configuración. Inténtalo de nuevo.")
      // alongside the persistent error Scaffold `build()` renders below --
      // the SnackBar's entrance animation settles (letting `pumpAndSettle`
      // return) before its ~4s auto-dismiss timer fires, so both were
      // simultaneously on-screen, and `find.textContaining('Error al
      // cargar la configuración')` matched 2 widgets instead of 1. The
      // static error screen (which doesn't auto-dismiss and offers a
      // "Reintentar" action) is strictly better feedback on its own, so the
      // redundant SnackBar is dropped rather than reworded.
      if (mounted) {
        setState(() => _loadError = true);
      }
    }
  }

  /// Applies [next] and saves it right away.
  void _update(UserConfig next) {
    setState(() => _cfg = next);
    _save();
  }

  /// Saves the current values. While the usable window is invalid, the last
  /// saved window is kept (the hours card says why) and the rest is saved.
  Future<void> _save() {
    var cfg = _cfg;
    if (cfg == null) return _saveChain;
    final windowValid = validateUsableWindow(
            cfg.usableStart, cfg.usableEnd, cfg.wakeTime, cfg.bedTime) ==
        null;
    final saved = _savedCfg;
    if (!windowValid && saved != null) {
      cfg = cfg.copyWith(
          wakeTime: saved.wakeTime,
          bedTime: saved.bedTime,
          usableStart: saved.usableStart,
          usableEnd: saved.usableEnd);
    }
    final toSave = cfg;
    final city = _cityCtrl.text.trim();
    final onlineOnly = _onlineOnly;
    final saveError = context.l10n.saveError;
    final messenger = ScaffoldMessenger.of(context);
    return _saveChain = _saveChain.then((_) async {
      try {
        await _dao.saveConfig(toSave);
        _savedCfg = toSave;
        if (windowValid) await SetupGuide.markUsableHoursSaved();
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(EventSuggestionService.cityKey, city);
        await prefs.setBool(EventSuggestionService.onlineOnlyKey, onlineOnly);
      } catch (e) {
        debugPrint('SettingsScreen._save failed: $e');
        if (mounted) {
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(saveError)));
        }
      }
    });
  }

  void _openAiSettings() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) =>
          AiSettingsScreen(userConfigDao: _dao, aiService: _aiService),
    ));
  }

  void _openPremium() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PremiumScreen(
        billing: _billing,
        auth: _auth,
      ),
    ));
  }

  void _openSignIn() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => SignInScreen(auth: _auth),
    ));
  }

  void _openIntro() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (routeContext) =>
          OnboardingScreen(onDone: () => Navigator.of(routeContext).pop()),
    ));
  }

  void _openChangelog() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const ChangelogScreen()));
  }

  void _openFeedback() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const FeedbackScreen()));
  }

  Future<void> _signOut() async {
    await _auth.signOut();
  }

  Future<void> _deleteAccount() async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.accountDelete),
        content: Text(l.accountDeleteConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.cancel)),
          TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l.accountDelete)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await _auth.deleteAccount();
      messenger.showSnackBar(SnackBar(content: Text(l.accountDeleted)));
    } catch (e) {
      debugPrint('SettingsScreen._deleteAccount failed: $e');
      messenger.showSnackBar(SnackBar(content: Text(l.accountDeleteError)));
    }
  }

  /// Optional sign-in, needed for Premium.
  Widget _accountCard() {
    final l = context.l10n;
    return Card(
        child: ValueListenableBuilder<Account?>(
      valueListenable: _auth.account,
      builder: (context, account, _) {
        final title = Text('👤 ${l.accountTitle}',
            style: const TextStyle(fontWeight: FontWeight.bold));
        if (account == null) {
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(title: title, subtitle: Text(l.accountSignedOut)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ElevatedButton(
                      onPressed: _openSignIn, child: Text(l.signInTitle)),
                ),
              ]);
        }
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ListTile(
              title: title, subtitle: Text(l.accountSignedInAs(account.email))),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Wrap(spacing: 8, children: [
              TextButton(onPressed: _signOut, child: Text(l.accountSignOut)),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: AppColors.error),
                onPressed: _deleteAccount,
                child: Text(l.accountDelete),
              ),
            ]),
          ),
        ]);
      },
    ));
  }

  Future<void> _pickTime(String field) async {
    if (_cfg == null) return;
    final current = switch (field) {
      'wakeTime' => _cfg!.wakeTime,
      'bedTime' => _cfg!.bedTime,
      'usableStart' => _cfg!.usableStart,
      'usableEnd' => _cfg!.usableEnd,
      'peakStart' => _cfg!.energyPeakStart,
      'peakEnd' => _cfg!.energyPeakEnd,
      'valleyStart' => _cfg!.energyValleyStart,
      'valleyEnd' => _cfg!.energyValleyEnd,
      _ => _cfg!.usableStart,
    };
    final picked = await showTimePicker(context: context, initialTime: current);
    if (picked == null || !mounted) return;
    _update(switch (field) {
      'wakeTime' => _cfg!.copyWith(wakeTime: picked),
      'bedTime' => _cfg!.copyWith(bedTime: picked),
      'usableStart' => _cfg!.copyWith(usableStart: picked),
      'usableEnd' => _cfg!.copyWith(usableEnd: picked),
      'peakStart' => _cfg!.copyWith(energyPeakStart: picked),
      'peakEnd' => _cfg!.copyWith(energyPeakEnd: picked),
      'valleyStart' => _cfg!.copyWith(energyValleyStart: picked),
      'valleyEnd' => _cfg!.copyWith(energyValleyEnd: picked),
      _ => _cfg!,
    });
  }

  /// Fills the four hours from a starter and saves them.
  void _applyHoursStarter(Persona p) {
    if (_cfg == null) return;
    final h = starterHours(p);
    _update(_cfg!.copyWith(
        wakeTime: h.wake,
        bedTime: h.bed,
        usableStart: h.from,
        usableEnd: h.until));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
          SnackBar(content: Text('✅ ${context.l10n.settingsSaved}')));
  }

  Widget _timeTile(String label, String field, TimeOfDay time) => ListTile(
        title: Text(label),
        trailing: Text(
            '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
            style: TextStyle(
                color: AppColors.violet, fontWeight: FontWeight.bold)),
        onTap: () => _pickTime(field),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_cfg == null) {
      // A Scaffold (cycle #29 fix), not a bare Center, so `_load()`'s
      // catch block has somewhere to attach its error SnackBar via
      // ScaffoldMessenger -- without one, a config-load failure left the
      // user stuck on this spinner forever with no feedback and no way to
      // retry, since ScaffoldMessenger.showSnackBar asserts a descendant
      // Scaffold exists.
      if (_loadError) {
        // FIX (cycle #33): render an explicit, static retry state instead
        // of leaving `build()` return the spinner above forever -- besides
        // being a dead end for the user, an indeterminate
        // CircularProgressIndicator's animation never lets the widget tree
        // settle, which is why this used to hang `pumpAndSettle` in tests.
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.settingsLoadError),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _load,
                  child: Text(l.retry),
                ),
              ],
            ),
          ),
        );
      }
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final windowError = validateUsableWindow(
        _cfg!.usableStart, _cfg!.usableEnd, _cfg!.wakeTime, _cfg!.bedTime, l);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(l.navSettings,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Contact first, so anyone with a problem or an idea finds it at
        // once: the report form, which also offers plain email.
        Card(
          child: ListTile(
            key: const Key('settingsContact'),
            leading: Icon(Icons.mail_outline,
                color: Theme.of(context).colorScheme.primary),
            title: Text(l.settingsFeedback,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(l.settingsContactHint),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openFeedback,
          ),
        ),

        // ── Your day: what every plan is built from ──────────────────────
        _GroupHeader(l.settingsGroupDay),
        // Horas usables
        Card(
            child: Column(children: [
          ListTile(
              title: Text('⏰ ${l.settingsUsableHours}',
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          _timeTile(l.settingsWakeTime, 'wakeTime', _cfg!.wakeTime),
          _timeTile(l.settingsBedTime, 'bedTime', _cfg!.bedTime),
          _timeTile(l.settingsPlanFrom, 'usableStart', _cfg!.usableStart),
          _timeTile(l.settingsPlanUntil, 'usableEnd', _cfg!.usableEnd),
          if (windowError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child:
                  Text(windowError, style: TextStyle(color: AppColors.error)),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: StarterChips(items: [
              for (final p in Persona.values)
                (p.label(l), () => _applyHoursStarter(p)),
            ]),
          ),
        ])),
        const SizedBox(height: 12),

        // Activación por defecto
        Card(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🌅 ${l.settingsDefaultActivation}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ActivationChips(
                        selected: _cfg!.defaultActivation,
                        onChanged: (level) =>
                            _update(_cfg!.copyWith(defaultActivation: level)),
                        usableMinutes: TimeUtils.usableMinutes(_cfg!),
                      ),
                    ]))),
        const SizedBox(height: 12),

        // Opciones avanzadas (cycle #40): context-switch/buffer sliders and
        // energy windows are fine-tuning most users never touch, so they
        // start collapsed. Their values live in `_cfg`, so collapsing never
        // loses an edit.
        Card(
            child: ExpansionTile(
          title: Text(l.settingsAdvanced,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          childrenPadding: const EdgeInsets.only(bottom: 8),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🔁 ${l.settingsContextSwitches}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(l.settingsMaxPerDay(_cfg!.maxContextSwitches),
                          style: TextStyle(color: AppColors.onSurface)),
                      Slider(
                        value: _cfg!.maxContextSwitches.toDouble(),
                        min: 2,
                        max: 20,
                        divisions: 18,
                        onChanged: (v) => setState(() => _cfg =
                            _cfg!.copyWith(maxContextSwitches: v.round())),
                        onChangeEnd: (_) => _save(),
                      ),
                      Text(
                          l.settingsTransitionBuffer(
                              _cfg!.transitionBufferMinutes),
                          style: TextStyle(color: AppColors.onSurface)),
                      Slider(
                        value: _cfg!.transitionBufferMinutes.toDouble(),
                        min: 0,
                        max: 30,
                        divisions: 30,
                        onChanged: (v) => setState(() => _cfg =
                            _cfg!.copyWith(transitionBufferMinutes: v.round())),
                        onChangeEnd: (_) => _save(),
                      ),
                    ])),
            SwitchListTile(
              key: const Key('settingsSameDay'),
              title: Text('🗓️ ${l.settingsSameDay}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(l.settingsSameDayHint),
              value: _cfg!.sameDayEveryDay,
              onChanged: (on) => _update(_cfg!.copyWith(sameDayEveryDay: on)),
            ),
            ListTile(
                title: Text('⚡ ${l.settingsEnergy}',
                    style: const TextStyle(fontWeight: FontWeight.bold))),
            _timeTile(l.settingsPeakStart, 'peakStart', _cfg!.energyPeakStart),
            _timeTile(l.settingsPeakEnd, 'peakEnd', _cfg!.energyPeakEnd),
            _timeTile(
                l.settingsValleyStart, 'valleyStart', _cfg!.energyValleyStart),
            _timeTile(l.settingsValleyEnd, 'valleyEnd', _cfg!.energyValleyEnd),
          ],
        )),

        // ── Notifications ────────────────────────────────────────────────
        _GroupHeader(l.settingsGroupNotifications),
        Card(
            child: Column(children: [
          // Plan reminders: a notification when each block starts.
          ValueListenableBuilder<bool>(
            valueListenable: PlanNotifications.instance.enabled,
            builder: (context, on, _) => SwitchListTile(
              title: Text('🔔 ${l.settingsNotifications}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(l.settingsNotificationsHint),
              value: on,
              onChanged: (v) => PlanNotifications.instance.setEnabled(v),
            ),
          ),
          const Divider(height: 1),
          // Gentle coach: a heads-up before each block and a "still on it?"
          // check at its end, on top of the plan reminders.
          ValueListenableBuilder<bool>(
            valueListenable: PlanNotifications.instance.coachMode,
            builder: (context, on, _) => SwitchListTile(
              title: Text('🧭 ${l.settingsCoachMode}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(l.settingsCoachModeHint),
              value: on,
              onChanged: (v) => PlanNotifications.instance.setCoachMode(v),
            ),
          ),
        ])),

        // ── Calendar & events ────────────────────────────────────────────
        _GroupHeader(l.settingsGroupCalendar),
        // Calendar sync: both switches off by default and saved right away.
        Card(
            child: Column(children: [
          ListTile(
              title: Text('📆 ${l.settingsCalendarSync}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(l.settingsCalendarSyncHint)),
          ValueListenableBuilder<bool>(
            valueListenable: CalendarSyncSettings.instance.readEnabled,
            builder: (context, on, _) => SwitchListTile(
              title: Text(l.settingsCalendarRead),
              subtitle: Text(l.settingsCalendarReadHint),
              value: on,
              onChanged: (v) async {
                await CalendarSyncSettings.instance.setReadEnabled(v);
                if (v) await _loadCalendars(request: true);
              },
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: CalendarSyncSettings.instance.readEnabled,
            builder: (context, on, _) =>
                on ? _calendarPicker(l) : const SizedBox.shrink(),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: CalendarSyncSettings.instance.writeEnabled,
            builder: (context, on, _) => SwitchListTile(
              title: Text(l.settingsCalendarWrite),
              subtitle: Text(l.settingsCalendarWriteHint),
              value: on,
              onChanged: (v) async {
                await CalendarSyncSettings.instance.setWriteEnabled(v);
                if (v) {
                  await CalendarSyncService.instance.requestWriteAccess();
                } else {
                  await _offerCalendarCleanup(l);
                }
              },
            ),
          ),
        ])),
        const SizedBox(height: 12),

        // Ubicación para eventos: sent with every event-suggestion search.
        Card(
            child: Column(children: [
          ListTile(
              title: Text('📍 ${l.settingsEventLocation}',
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _cityCtrl,
              enabled: !_onlineOnly,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                  labelText: l.settingsCity, hintText: l.settingsCityHint),
              onChanged: (_) {
                _cityDebounce?.cancel();
                _cityDebounce = Timer(const Duration(milliseconds: 600), _save);
              },
            ),
          ),
          SwitchListTile(
            title: Text(l.settingsOnlineOnly),
            value: _onlineOnly,
            onChanged: (v) {
              setState(() => _onlineOnly = v);
              _save();
            },
          ),
        ])),

        // ── Account & sync ───────────────────────────────────────────────
        _GroupHeader(l.settingsGroupAccount),
        _accountCard(),
        const SizedBox(height: 12),

        // Monetization page (cycle #58): its only entry point. The subtitle
        // follows BillingService's cached premium flag.
        Card(
            child: ValueListenableBuilder<bool>(
          valueListenable: _billing.premium,
          builder: (context, isPremium, _) => ListTile(
            title: Text('⭐ ${l.premiumTitle}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: isPremium ? Text(l.active) : null,
            trailing: const Icon(Icons.chevron_right),
            onTap: _openPremium,
          ),
        )),
        const SizedBox(height: 12),

        // Multi-device sync: switch, last sync, "Sync now", status
        // (services/sync_service.dart).
        const SyncCard(),
        const SizedBox(height: 12),

        // End-to-end encryption key for sync (services/sync_crypto.dart).
        SyncKeyCard(auth: _auth),

        // ── App ──────────────────────────────────────────────────────────
        _GroupHeader(l.settingsGroupApp),
        Card(
            child: Column(children: [
          // Look: the original dark theme or the light one, applied at once
          // and saved on this device (services/theme_setting.dart).
          ValueListenableBuilder<AppThemeChoice>(
            valueListenable: ThemeSetting.instance.choice,
            builder: (context, choice, _) => ListTile(
              title: Text('🎨 ${l.settingsTheme}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: SegmentedButton<AppThemeChoice>(
                key: const Key('settingsTheme'),
                showSelectedIcon: false,
                style: const ButtonStyle(
                  tapTargetSize: MaterialTapTargetSize.padded,
                  visualDensity: VisualDensity.standard,
                ),
                segments: [
                  ButtonSegment(
                    value: AppThemeChoice.dark,
                    icon: const Icon(Icons.dark_mode_outlined, size: 18),
                    label: Text(l.settingsThemeDark),
                  ),
                  ButtonSegment(
                    value: AppThemeChoice.light,
                    icon: const Icon(Icons.light_mode_outlined, size: 18),
                    label: Text(l.settingsThemeLight),
                  ),
                ],
                selected: {choice},
                onSelectionChanged: (s) => ThemeSetting.instance.set(s.first),
              ),
            ),
          ),
          const Divider(height: 1),
          // IA -- provider/API-key/model setup lives on its own screen
          // (cycle #27 split), reachable from here.
          ListTile(
            title: Text('🤖 ${l.aiProviderTitle}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openAiSettings,
          ),
          const Divider(height: 1),
          ListTile(
            title: Text('👋 ${l.settingsShowIntro}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openIntro,
          ),
          const Divider(height: 1),
          ListTile(
            title: Text('🆕 ${l.settingsWhatsNew}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openChangelog,
          ),
        ])),
        const SizedBox(height: 32),
      ]),
    );
  }
}

/// A small heading above a group of settings cards.
class _GroupHeader extends StatelessWidget {
  const _GroupHeader(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Every group follows a card (the contact card comes first).
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 28, 4, 8),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
      ),
    );
  }
}
