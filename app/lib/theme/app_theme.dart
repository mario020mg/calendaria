import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_metrics.dart';

// ── Palette ───────────────────────────────────────────────────────────────────

class AppColors {
  AppColors._();

  // Backgrounds
  static const bg = Color(0xFF0D0F1E); // near-black navy
  static const surface = Color(0xFF151829); // card surface
  static const surfaceHigh = Color(0xFF1E2240); // elevated surface

  // Brand
  static const violet = Color(0xFF7C6FF7); // primary — soft violet
  static const violetDim = Color(0xFF3D3880); // primary container
  static const teal = Color(0xFF2EC4B6); // secondary
  static const tealDim = Color(0xFF0D3D3A); // secondary container
  static const amber = Color(0xFFFFC857); // tertiary / warning

  // Semantic
  static const error = Color(0xFFFF6B6B);
  static const errorDim = Color(0xFF4A1515);
  static const success = Color(0xFF4ADE80);

  // Text
  static const onBg = Color(0xFFE8EAF6); // primary text
  static const onSurface = Color(0xFFB0B4D0); // secondary text
  static const outline = Color(0xFF2E3258); // borders / dividers
}

/// Minimum size for a filled button next to other widgets (a Row, a dialog's
/// actions). The theme's default is full width (`Size.fromHeight`), which
/// can't be laid out there: the button gets no size and doesn't show.
const compactButtonSize = Size(64, 44);
final compactFilledButton =
    FilledButton.styleFrom(minimumSize: compactButtonSize);

// ── Theme ─────────────────────────────────────────────────────────────────────

ThemeData aiCalendarTheme() {
  const cs = ColorScheme(
    brightness: Brightness.dark,

    // Primary — violet
    primary: AppColors.violet,
    onPrimary: Colors.white,
    primaryContainer: AppColors.violetDim,
    onPrimaryContainer: Color(0xFFD0CCFF),

    // Secondary — teal
    secondary: AppColors.teal,
    onSecondary: Colors.black,
    secondaryContainer: AppColors.tealDim,
    onSecondaryContainer: Color(0xFF9FFFFA),

    // Tertiary — amber
    tertiary: AppColors.amber,
    onTertiary: Colors.black,
    tertiaryContainer: Color(0xFF3D2E00),
    onTertiaryContainer: Color(0xFFFFE9A0),

    // Surface
    surface: AppColors.surface,
    onSurface: AppColors.onBg,
    surfaceContainerHighest: AppColors.surfaceHigh,
    onSurfaceVariant: AppColors.onSurface,

    // Misc
    outline: AppColors.outline,
    outlineVariant: Color(0xFF1E2240),
    error: AppColors.error,
    onError: Colors.white,
    errorContainer: AppColors.errorDim,
    onErrorContainer: Color(0xFFFFB4B4),
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: AppColors.onBg,
    onInverseSurface: AppColors.bg,
    inversePrimary: AppColors.violetDim,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: cs,
    scaffoldBackgroundColor: AppColors.bg,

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
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppColors.onBg, letterSpacing: -1),
      displayMedium: TextStyle(color: AppColors.onBg, letterSpacing: -0.5),
      displaySmall: TextStyle(color: AppColors.onBg),
      headlineLarge:
          TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w700),
      headlineMedium:
          TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w600),
      headlineSmall:
          TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w600),
      titleMedium:
          TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(color: AppColors.onBg, height: 1.5),
      bodyMedium: TextStyle(color: AppColors.onSurface, height: 1.5),
      bodySmall: TextStyle(color: AppColors.onSurface, height: 1.4),
      labelLarge: TextStyle(color: AppColors.onBg, fontWeight: FontWeight.w600),
      labelMedium: TextStyle(color: AppColors.onSurface, letterSpacing: 0.5),
      labelSmall: TextStyle(color: AppColors.onSurface, letterSpacing: 0.8),
    ),

    // ── AppBar ──────────────────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.onBg),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.surface,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    ),

    // ── Navigation bar ──────────────────────────────────────────────────
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.violetDim,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);
        return IconThemeData(
          color: active ? AppColors.violet : AppColors.onSurface,
          size: 22,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 11,
          fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          color: active ? AppColors.violet : AppColors.onSurface,
        );
      }),
      elevation: 0,
      height: 64,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
    ),

    // ── Card ────────────────────────────────────────────────────────────
    cardTheme: CardThemeData(
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.outline, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),

    // ── Input ───────────────────────────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.violet, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
      labelStyle: const TextStyle(color: AppColors.onSurface),
      hintStyle: const TextStyle(color: Color(0xFF4A4E6E)),
      errorStyle: const TextStyle(color: AppColors.error, fontSize: 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      floatingLabelStyle:
          const TextStyle(color: AppColors.violet, fontSize: 13),
    ),

    // ── Buttons ─────────────────────────────────────────────────────────
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.violet,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.violetDim,
        disabledForegroundColor: AppColors.onSurface,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.violet,
        side: const BorderSide(color: AppColors.outline),
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.violet,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surfaceHigh,
        foregroundColor: AppColors.onBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    // ── Chips ───────────────────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceHigh,
      selectedColor: AppColors.violetDim,
      side: const BorderSide(color: AppColors.outline),
      labelStyle: const TextStyle(color: AppColors.onBg, fontSize: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    // ── Dialog ──────────────────────────────────────────────────────────
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.outline),
      ),
      titleTextStyle: const TextStyle(
        color: AppColors.onBg,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: const TextStyle(
        color: AppColors.onSurface,
        fontSize: 14,
        height: 1.5,
      ),
    ),

    // ── SnackBar ────────────────────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surfaceHigh,
      contentTextStyle: const TextStyle(color: AppColors.onBg),
      actionTextColor: AppColors.violet,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.outline),
      ),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ),

    // ── ListTile ────────────────────────────────────────────────────────
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.onSurface,
      textColor: AppColors.onBg,
      subtitleTextStyle: TextStyle(color: AppColors.onSurface, fontSize: 13),
    ),

    // ── Divider ─────────────────────────────────────────────────────────
    dividerTheme: const DividerThemeData(
      color: AppColors.outline,
      thickness: 1,
      space: 1,
    ),

    // ── Icon ────────────────────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: AppColors.onSurface,
      size: 22,
    ),

    // ── FAB ─────────────────────────────────────────────────────────────
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.violet,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),

    // ── Switch / Checkbox ────────────────────────────────────────────────
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
              ? AppColors.violet
              : AppColors.onSurface),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
              ? AppColors.violetDim
              : AppColors.surfaceHigh),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
              ? AppColors.violet
              : Colors.transparent),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: const BorderSide(color: AppColors.outline, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),

    // ── DropdownMenu ─────────────────────────────────────────────────────
    dropdownMenuTheme: const DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.surfaceHigh),
        surfaceTintColor: WidgetStatePropertyAll(Colors.transparent),
        elevation: WidgetStatePropertyAll(0),
      ),
    ),

    // ── Progress metric ───────────────────────────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.violet,
      linearTrackColor: AppColors.violetDim,
    ),

    extensions: const [
      AppEventColors(
        work: AppColors.violet,
        rest: AppColors.teal,
        health: Color(0xFF4ADE80),
        social: Color(0xFFF472B6),
        admin: AppColors.amber,
      ),
      AppStatusColors.standard,
    ],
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

  /// The standard set, registered on [aiCalendarTheme].
  static const standard = AppStatusColors(
    success: AppColors.success, // on track, achieved, easy
    moderate: Color(0xFF84CC16), // lime: moderate difficulty
    warning: AppColors.amber, // hard difficulty
    severe: Color(0xFFF97316), // orange: very hard difficulty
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
