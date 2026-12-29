import 'package:ai_calendar/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'l10n/l10n.dart';
import 'db/app_database.dart';
import 'db/repository.dart';
import 'screens/home_screen.dart';
import 'services/calendar_engine/time_utils.dart';
import 'services/month_widget.dart';
import 'services/plan_notifications.dart';
import 'screens/onboarding_screen.dart';
import 'services/auth_service.dart';
import 'services/billing_service.dart';
import 'services/play_billing.dart';
import 'services/progress_widget.dart';
import 'services/sync_service.dart';
import 'services/theme_setting.dart';
import 'services/today_widget.dart';
import 'utils/number_input.dart';
import 'utils/platform_support.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installGlobalErrorHandling();
  // The platform's SQLite (mobile plugin, desktop FFI or web WASM) before
  // any screen touches the database.
  AppDatabase.initFactory();
  await initializeDateFormatting();
  // The light/dark choice before the first frame, so it never flashes.
  await ThemeSetting.instance.load();
  runApp(const AiCalendarApp());
  _syncPremium();
  _initNotifications();
  // Android's Today home-screen widget: today's plan, and taps on it.
  TodayWidget.instance.start();
  // Android's Progress home-screen widget: every goal's progress.
  ProgressWidget.instance.start();
  // Android's Month home-screen widget: the days whose goals were done.
  MonthWidget.instance.start();
}

/// Entry point of the Today widget's "Done" button: `WidgetBackground.kt`
/// runs it in a headless engine, without the UI. See [runTodayWidgetDone].
@pragma('vm:entry-point')
Future<void> todayWidgetDone(List<String> args) => runTodayWidgetDone(args);

/// Sets up plan reminders and (re)schedules today's, e.g. after the app was
/// updated or its reminders were cleared. Android/iOS only.
Future<void> _initNotifications() async {
  if (!PlatformSupport.notifications) return;
  await PlanNotifications.instance.init();
  try {
    // Until a day that runs past midnight ends, its plan is today's.
    await Repository.instance.userConfig.getConfig();
    final plan = await Repository.instance.dayPlan
        .getPlanForDate(TimeUtils.planDay(DateTime.now()));
    if (plan != null) await PlanNotifications.instance.schedulePlan(plan);
  } catch (e) {
    debugPrint('Reminder scheduling at start failed: $e');
  }
}

/// Loads the saved session and the cached premium flag, starts listening to
/// Google Play purchases (once the session is there to verify them), then
/// re-checks the flag with the server in the background. Not awaited, so
/// startup never waits on the network; offline the cached value stays and
/// `ServerStatus` shows the offline badge.
Future<void> _syncPremium() async {
  try {
    await AuthService.instance.load();
    // Encrypted multi-device sync: loads the sync key and, if the user
    // turned sync on, syncs in the background (not awaited).
    SyncService.instance.start();
    await BillingService.instance.load();
    if (PlayBilling.supported) PlayBilling.instance.start();
    await BillingService.instance.refreshStatus();
  } catch (e) {
    debugPrint('Premium status sync failed: $e');
  }
}

/// Installs a process-wide crash boundary so a genuinely unexpected,
/// synchronous exception thrown while building a widget renders a friendly
/// fallback in the user's language instead of Flutter's default (raw, English) error
/// screen, and so framework-reported errors are logged instead of silently
/// only dumped to console. Every per-screen catch block (see
/// lib/screens/README.md) only guards async DB/AI calls -- this is the one
/// remaining path for a bug to reach the user directly, unhandled.
///
/// Safe to call more than once (e.g. a test re-installing it, or a future
/// hot-restart path) -- each call simply reassigns both handlers to fresh
/// closures rather than reading/wrapping whatever was previously installed.
void installGlobalErrorHandling() {
  FlutterError.onError = (FlutterErrorDetails details) {
    debugPrint('FlutterError.onError: ${details.exceptionAsString()}');
  };

  ErrorWidget.builder = (FlutterErrorDetails details) {
    debugPrint('ErrorWidget.builder: ${details.exceptionAsString()}');
    return const _ErrorFallback();
  };
}

class _ErrorFallback extends StatelessWidget {
  const _ErrorFallback();

  @override
  Widget build(BuildContext context) {
    // May be built above the app's Localizations: fall back to the device
    // language then.
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        deviceL10n();
    return ColoredBox(
      color: AppColors.bg,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l.errorFallback,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: TextStyle(color: AppColors.onBg, fontSize: 15),
          ),
        ),
      ),
    );
  }
}

/// The app root. Follows [ThemeSetting]: on a change it switches
/// [AppColors] to the new palette and rebuilds every widget, so screens
/// that read `AppColors` (not only the theme) redraw too, without losing
/// their state or the open screen.
class AiCalendarApp extends StatefulWidget {
  const AiCalendarApp({super.key});

  @override
  State<AiCalendarApp> createState() => _AiCalendarAppState();
}

class _AiCalendarAppState extends State<AiCalendarApp> {
  final _theme = ThemeSetting.instance.choice;

  @override
  void initState() {
    super.initState();
    AppColors.use(_theme.value.palette);
    _theme.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    _theme.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    AppColors.use(_theme.value.palette);
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    (context as Element).visitChildren(rebuild);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final palette = _theme.value.palette;
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: aiCalendarTheme(palette),
      // Switch at once: AppColors already changed, so a cross-fade would
      // mix new and old colours.
      themeAnimationDuration: Duration.zero,
      // The device language picks the app language (English if the app
      // doesn't have it).
      localizationsDelegates: kLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) {
        final locale = resolveAppLocale(locales);
        // Decimal marks (formatDecimal) follow the app language.
        useNumberLocale(locale.toLanguageTag());
        return locale;
      },
      // Android draws edge to edge: without this, the system's back/home/
      // recents buttons cover the bottom of every screen, sheet and dialog.
      // The strip behind them matches the bottom bar (AppColors.surface).
      builder: (context, child) => ColoredBox(
        color: AppColors.surface,
        child: SafeArea(top: false, child: child ?? const SizedBox.shrink()),
      ),
      home: const _StartGate(),
    );
  }
}

/// Shows the introduction on first launch, then [HomeScreen].
class _StartGate extends StatefulWidget {
  const _StartGate();
  @override
  State<_StartGate> createState() => _StartGateState();
}

class _StartGateState extends State<_StartGate> {
  bool? _introDone;

  @override
  void initState() {
    super.initState();
    OnboardingScreen.isDone().then((done) {
      if (mounted) setState(() => _introDone = done);
    });
  }

  @override
  Widget build(BuildContext context) {
    // The first frame is the plain brand background, matching the native
    // splash; the first real screen then fades in over it instead of
    // cutting in (instantly under reduce-motion).
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return AnimatedSwitcher(
      duration:
          reduceMotion ? Duration.zero : const Duration(milliseconds: 350),
      switchInCurve: Curves.easeOut,
      child: switch (_introDone) {
        null =>
          const Scaffold(key: ValueKey('splash'), body: SizedBox.shrink()),
        false => OnboardingScreen(
            key: const ValueKey('intro'),
            onDone: () => setState(() => _introDone = true)),
        true => const HomeScreen(key: ValueKey('home')),
      },
    );
  }
}
