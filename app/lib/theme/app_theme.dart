import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_metrics.dart';

// ── Palette ───────────────────────────────────────────────────────────────────

/// One full set of the app's colours. [dark] is the original look (navy and
/// violet); [light] is the same brand on a light background, chosen in
/// Settings (`ThemeSetting`).
@immutable
class AppPalette {
  const AppPalette({
    required this.brightness,
    required this.bg,
    required this.surface,
    required this.surfaceHigh,
    required this.violet,
    required this.violetDim,
    required this.onVioletDim,
    required this.teal,
    required this.tealDim,
    required this.onTealDim,
    required this.amber,
    required this.amberDim,
    required this.onAmberDim,
    required this.error,
    required this.errorDim,
    required this.onErrorDim,
    required this.success,
    required this.onBg,
    required this.onSurface,
    required this.outline,
    required this.outlineVariant,
    required this.hint,
    required this.fieldBorder,
    required this.status,
    required this.events,
  });

  final Brightness brightness;

  // Backgrounds
  final Color bg; // screen background
  final Color surface; // card surface
  final Color surfaceHigh; // elevated surface

  // Brand
  final Color violet; // primary
  final Color violetDim; // primary container
  final Color onVioletDim;
  final Color teal; // secondary
  final Color tealDim; // secondary container
  final Color onTealDim;
  final Color amber; // tertiary / warning
  final Color amberDim;
  final Color onAmberDim;

  // Semantic
  final Color error;
  final Color errorDim;
  final Color onErrorDim;
  final Color success;

  // Text and lines
  final Color onBg; // primary text
  final Color onSurface; // secondary text
  final Color outline; // borders / dividers
  final Color outlineVariant;
  final Color hint; // input hints, 4.5:1 on a field's fill
  // A text field's resting border: 3:1 on its fill and on the background,
  // so an empty field shows where it is ([outline] is too faint for that).
  final Color fieldBorder;

  final AppStatusColors status;
  final AppEventColors events;

  bool get isDark => brightness == Brightness.dark;

  static const dark = AppPalette(
    brightness: Brightness.dark,
    bg: Color(0xFF0D0F1E), // near-black navy
    surface: Color(0xFF151829),
    surfaceHigh: Color(0xFF1E2240),
    violet: Color(0xFF7C6FF7), // soft violet
    violetDim: Color(0xFF3D3880),
    onVioletDim: Color(0xFFD0CCFF),
    teal: Color(0xFF2EC4B6),
    tealDim: Color(0xFF0D3D3A),
    onTealDim: Color(0xFF9FFFFA),
    amber: Color(0xFFFFC857),
    amberDim: Color(0xFF3D2E00),
    onAmberDim: Color(0xFFFFE9A0),
    error: Color(0xFFFF6B6B),
    errorDim: Color(0xFF4A1515),
    onErrorDim: Color(0xFFFFB4B4),
    success: Color(0xFF4ADE80),
    onBg: Color(0xFFE8EAF6),
    onSurface: Color(0xFFB0B4D0),
    outline: Color(0xFF2E3258),
    outlineVariant: Color(0xFF1E2240),
    hint: Color(0xFF8B8FB0),
    fieldBorder: Color(0xFF6A6F9E),
    status: AppStatusColors.standard,
    events: AppEventColors(
      work: Color(0xFF7C6FF7),
      rest: Color(0xFF2EC4B6),
      health: Color(0xFF4ADE80),
      social: Color(0xFFF472B6),
      admin: Color(0xFFFFC857),
    ),
  );

  /// Light: a pale lavender background with white cards, and the brand
  /// colours a step darker so text and icons on white stay readable.
  static const light = AppPalette(
    brightness: Brightness.light,
    bg: Color(0xFFF5F5FA),
    surface: Color(0xFFFFFFFF),
    surfaceHigh: Color(0xFFECEBF7),
    violet: Color(0xFF6656E0),
    violetDim: Color(0xFFE3DFFF),
    onVioletDim: Color(0xFF2A2170),
    teal: Color(0xFF0E8C80),
    tealDim: Color(0xFFCFF2EE),
    onTealDim: Color(0xFF00403A),
    amber: Color(0xFFB7791F),
    amberDim: Color(0xFFFFF0C7),
    onAmberDim: Color(0xFF4A3500),
    error: Color(0xFFD03A3A),
    errorDim: Color(0xFFFFE2E0),
    onErrorDim: Color(0xFF5C1010),
    success: Color(0xFF15803D),
    onBg: Color(0xFF1A1C2E),
    onSurface: Color(0xFF575B78),
    outline: Color(0xFFD5D6E6),
    outlineVariant: Color(0xFFE7E7F2),
    hint: Color(0xFF666985),
    fieldBorder: Color(0xFF7E819F),
    status: AppStatusColors.light,
    events: AppEventColors(
      work: Color(0xFF6656E0),
      rest: Color(0xFF0E8C80),
      health: Color(0xFF15803D),
      social: Color(0xFFDB2777),
      admin: Color(0xFFB7791F),
    ),
  );
}

/// The active palette's colours, for the places that can't read the theme
/// (no context, or code from before the theme roles). Set by the app root
/// whenever the theme changes, which then rebuilds every widget. Prefer
/// `Theme.of(context).colorScheme` in widgets.
class AppColors {
  AppColors._();

  static AppPalette _p = AppPalette.dark;

  /// The palette in use; changed only by the app root.
  static AppPalette get palette => _p;
  static void use(AppPalette p) => _p = p;

  static Color get bg => _p.bg;
  static Color get surface => _p.surface;
  static Color get surfaceHigh => _p.surfaceHigh;
  static Color get violet => _p.violet;
  static Color get violetDim => _p.violetDim;
  static Color get teal => _p.teal;
  static Color get tealDim => _p.tealDim;
  static Color get amber => _p.amber;
  static Color get error => _p.error;
  static Color get errorDim => _p.errorDim;
  static Color get success => _p.success;
  static Color get onBg => _p.onBg;
  static Color get onSurface => _p.onSurface;
  static Color get outline => _p.outline;
}

/// Minimum size for a filled button next to other widgets (a Row, a dialog's
/// actions). The theme's default is full width (`Size.fromHeight`), which
/// can't be laid out there: the button gets no size and doesn't show.
const compactButtonSize = Size(64, 44);
final compactFilledButton =
    FilledButton.styleFrom(minimumSize: compactButtonSize);

// ── Theme ─────────────────────────────────────────────────────────────────────

/// The app's theme in palette [p] (the dark one by default).
ThemeData aiCalendarTheme([AppPalette p = AppPalette.dark]) {
  final cs = ColorScheme(
    brightness: p.brightness,

    // Primary — violet
    primary: p.violet,
    onPrimary: Colors.white,
    primaryContainer: p.violetDim,
    onPrimaryContainer: p.onVioletDim,

    // Secondary — teal
    secondary: p.teal,
    onSecondary: p.isDark ? Colors.black : Colors.white,
    secondaryContainer: p.tealDim,
    onSecondaryContainer: p.onTealDim,

    // Tertiary — amber
    tertiary: p.amber,
    onTertiary: p.isDark ? Colors.black : Colors.white,
    tertiaryContainer: p.amberDim,
    onTertiaryContainer: p.onAmberDim,

    // Surface
    surface: p.surface,
    onSurface: p.onBg,
    surfaceContainerHighest: p.surfaceHigh,
    onSurfaceVariant: p.onSurface,

    // Misc
    outline: p.outline,
    outlineVariant: p.outlineVariant,
    error: p.error,
    onError: Colors.white,
    errorContainer: p.errorDim,
    onErrorContainer: p.onErrorDim,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: p.onBg,
    onInverseSurface: p.bg,
    inversePrimary: p.violetDim,
  );

  // Status bar and navigation bar icons: light on dark, dark on light.
  final iconBrightness = p.isDark ? Brightness.light : Brightness.dark;

  return ThemeData(
    useMaterial3: true,
    brightness: p.brightness,
    colorScheme: cs,
    scaffoldBackgroundColor: p.bg,

    // ── Screen transitions ──────────────────────────────────────────────
    // One shared transition for every route, on every platform, so screen
    // changes feel the same everywhere (all routes are MaterialPageRoute).
    // Under the system "reduce motion" setting the new screen just appears.
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: _AppPageTransitionsBuilder(),
        TargetPlatform.iOS: _AppPageTransitionsBuilder(),
        TargetPlatform.macOS: _AppPageTransitionsBuilder(),
        TargetPlatform.windows: _AppPageTransitionsBuilder(),
        TargetPlatform.linux: _AppPageTransitionsBuilder(),
        TargetPlatform.fuchsia: _AppPageTransitionsBuilder(),
      },
    ),

    // ── Typography ──────────────────────────────────────────────────────
    textTheme: TextTheme(
      displayLarge: TextStyle(color: p.onBg, letterSpacing: -1),
      displayMedium: TextStyle(color: p.onBg, letterSpacing: -0.5),
      displaySmall: TextStyle(color: p.onBg),
      headlineLarge: TextStyle(color: p.onBg, fontWeight: FontWeight.w700),
      headlineMedium: TextStyle(color: p.onBg, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(color: p.onBg, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(color: p.onBg, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(color: p.onBg, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(color: p.onBg, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(color: p.onBg, height: 1.5),
      bodyMedium: TextStyle(color: p.onSurface, height: 1.5),
      bodySmall: TextStyle(color: p.onSurface, height: 1.4),
      labelLarge: TextStyle(color: p.onBg, fontWeight: FontWeight.w600),
      labelMedium: TextStyle(color: p.onSurface, letterSpacing: 0.5),
      labelSmall: TextStyle(color: p.onSurface, letterSpacing: 0.8),
    ),

    // ── AppBar ──────────────────────────────────────────────────────────
    appBarTheme: AppBarTheme(
      backgroundColor: p.bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: p.onBg),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: p.brightness,
        statusBarIconBrightness: iconBrightness,
        systemNavigationBarColor: p.surface,
        systemNavigationBarIconBrightness: iconBrightness,
      ),
    ),

    // ── Navigation bar ──────────────────────────────────────────────────
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: p.violetDim,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);
        return IconThemeData(
          color: active ? p.violet : p.onSurface,
          size: 22,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 11,
          fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          color: active ? p.violet : p.onSurface,
        );
      }),
      elevation: 0,
      height: 64,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
    ),

    // ── Card ────────────────────────────────────────────────────────────
    cardTheme: CardThemeData(
      color: p.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: p.outline, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),

    // ── Input ───────────────────────────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.surfaceHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.fieldBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.fieldBorder),
      ),
      // A field that can't be used keeps the faint line.
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.violet, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: p.error, width: 1.5),
      ),
      labelStyle: TextStyle(color: p.onSurface),
      hintStyle: TextStyle(color: p.hint),
      errorStyle: TextStyle(color: p.error, fontSize: 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      floatingLabelStyle: TextStyle(color: p.violet, fontSize: 13),
    ),

    // ── Buttons ─────────────────────────────────────────────────────────
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: p.violet,
        foregroundColor: Colors.white,
        disabledBackgroundColor: p.violetDim,
        disabledForegroundColor: p.onSurface,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: p.violet,
        side: BorderSide(color: p.outline),
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: p.violet,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: p.surfaceHigh,
        foregroundColor: p.onBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    // ── Chips ───────────────────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor: p.surfaceHigh,
      selectedColor: p.violetDim,
      side: BorderSide(color: p.outline),
      labelStyle: TextStyle(color: p.onBg, fontSize: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    // ── Dialog ──────────────────────────────────────────────────────────
    dialogTheme: DialogThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: p.outline),
      ),
      titleTextStyle: TextStyle(
        color: p.onBg,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: TextStyle(
        color: p.onSurface,
        fontSize: 14,
        height: 1.5,
      ),
    ),

    // ── Bottom sheet ────────────────────────────────────────────────────
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: p.surface,
      surfaceTintColor: Colors.transparent,
    ),

    // ── SnackBar ────────────────────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor: p.isDark ? p.surfaceHigh : p.onBg,
      contentTextStyle: TextStyle(color: p.isDark ? p.onBg : p.bg),
      actionTextColor: p.isDark ? p.violet : p.violetDim,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: p.isDark ? p.outline : Colors.transparent),
      ),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ),

    // ── ListTile ────────────────────────────────────────────────────────
    listTileTheme: ListTileThemeData(
      iconColor: p.onSurface,
      textColor: p.onBg,
      subtitleTextStyle: TextStyle(color: p.onSurface, fontSize: 13),
    ),

    // ── Divider ─────────────────────────────────────────────────────────
    dividerTheme: DividerThemeData(
      color: p.outline,
      thickness: 1,
      space: 1,
    ),

    // ── Icon ────────────────────────────────────────────────────────────
    iconTheme: IconThemeData(
      color: p.onSurface,
      size: 22,
    ),

    // ── FAB ─────────────────────────────────────────────────────────────
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: p.violet,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),

    // ── Switch / Checkbox ────────────────────────────────────────────────
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? p.violet
              : p.isDark
                  ? p.onSurface
                  : p.surface),
      trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? p.violetDim
              : p.isDark
                  ? p.surfaceHigh
                  : p.outline),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? p.violet : Colors.transparent),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: BorderSide(color: p.isDark ? p.outline : p.onSurface, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),

    // ── DropdownMenu ─────────────────────────────────────────────────────
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(p.surfaceHigh),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        elevation: const WidgetStatePropertyAll(0),
      ),
    ),

    // ── Progress metric ───────────────────────────────────────────────
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: p.violet,
      linearTrackColor: p.violetDim,
    ),

    extensions: [p.events, p.status],
  );
}

/// The zoom transition, skipped (screen shown as-is) when the system asks
/// to reduce motion.
class _AppPageTransitionsBuilder extends PageTransitionsBuilder {
  const _AppPageTransitionsBuilder();

  static const _zoom = ZoomPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return _zoom.buildTransitions(
        route, context, animation, secondaryAnimation, child);
  }
}

// ── Theme extensions ──────────────────────────────────────────────────────────

/// Status colours the Material [ColorScheme] has no role for. Use
/// `colorScheme.error` for danger and `colorScheme.onSurfaceVariant` for
/// secondary text; widgets should not carry their own status hex values.
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({
    required this.success,
    required this.moderate,
    required this.warning,
    required this.severe,
  });

  /// The dark theme's set.
  static const standard = AppStatusColors(
    success: Color(0xFF4ADE80), // on track, achieved, easy
    moderate: Color(0xFF84CC16), // lime: moderate difficulty
    warning: Color(0xFFFFC857), // hard difficulty
    severe: Color(0xFFF97316), // orange: very hard difficulty
  );

  /// The light theme's set: the same hues, darker for white backgrounds.
  static const light = AppStatusColors(
    success: Color(0xFF15803D),
    moderate: Color(0xFF4D7C0F),
    warning: Color(0xFFB7791F),
    severe: Color(0xFFC2410C),
  );

  final Color success;
  final Color moderate;
  final Color warning;
  final Color severe;

  static AppStatusColors of(BuildContext context) =>
      Theme.of(context).extension<AppStatusColors>() ?? standard;

  @override
  AppStatusColors copyWith({
    Color? success,
    Color? moderate,
    Color? warning,
    Color? severe,
  }) =>
      AppStatusColors(
        success: success ?? this.success,
        moderate: moderate ?? this.moderate,
        warning: warning ?? this.warning,
        severe: severe ?? this.severe,
      );

  @override
  AppStatusColors lerp(ThemeExtension<AppStatusColors>? other, double t) {
    if (other is! AppStatusColors) return this;
    return AppStatusColors(
      success: Color.lerp(success, other.success, t)!,
      moderate: Color.lerp(moderate, other.moderate, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      severe: Color.lerp(severe, other.severe, t)!,
    );
  }
}

@immutable
class AppEventColors extends ThemeExtension<AppEventColors> {
  const AppEventColors({
    required this.work,
    required this.rest,
    required this.health,
    required this.social,
    required this.admin,
  });

  final Color work;
  final Color rest;
  final Color health;
  final Color social;
  final Color admin;

  // Convenience accessor
  static AppEventColors of(BuildContext context) =>
      Theme.of(context).extension<AppEventColors>()!;

  @override
  AppEventColors copyWith({
    Color? work,
    Color? rest,
    Color? health,
    Color? social,
    Color? admin,
  }) =>
      AppEventColors(
        work: work ?? this.work,
        rest: rest ?? this.rest,
        health: health ?? this.health,
        social: social ?? this.social,
        admin: admin ?? this.admin,
      );

  @override
  AppEventColors lerp(ThemeExtension<AppEventColors>? other, double t) {
    if (other is! AppEventColors) return this;
    return AppEventColors(
      work: Color.lerp(work, other.work, t)!,
      rest: Color.lerp(rest, other.rest, t)!,
      health: Color.lerp(health, other.health, t)!,
      social: Color.lerp(social, other.social, t)!,
      admin: Color.lerp(admin, other.admin, t)!,
    );
  }
}
