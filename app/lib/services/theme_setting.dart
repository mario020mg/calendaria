import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

/// The app's look, chosen in Settings: [dark] (the original navy) or
/// [light].
enum AppThemeChoice {
  dark,
  light;

  AppPalette get palette =>
      this == AppThemeChoice.light ? AppPalette.light : AppPalette.dark;
}

/// The saved theme choice. Dark until the user picks light. Kept in
/// shared_preferences on this device (not synced): the app root listens to
/// [choice] and redraws everything in the new palette.
class ThemeSetting {
  static final ThemeSetting instance = ThemeSetting();

  static const key = 'app_theme';

  final ValueNotifier<AppThemeChoice> choice =
      ValueNotifier(AppThemeChoice.dark);

  /// Reads the saved choice (dark when never saved). Never throws.
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      choice.value = prefs.getString(key) == AppThemeChoice.light.name
          ? AppThemeChoice.light
          : AppThemeChoice.dark;
    } catch (e) {
      debugPrint('ThemeSetting.load failed: $e');
    }
  }

  Future<void> set(AppThemeChoice value) async {
    choice.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value.name);
    } catch (e) {
      debugPrint('ThemeSetting.set failed: $e');
    }
  }
}
