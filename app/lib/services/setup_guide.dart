import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The steps of the first-run setup guide, in order: the user writes their
/// objectives and their events of the year (the hours and the fixed week
/// are set in the introduction, `intro_pages.dart`). The last step opens
/// Today, still empty, and waits for the user to create today's plan with
/// its button.
enum GuideStep { objectives, events, today }

/// Where the setup guide is. `HomeScreen` shows its banner and opens the
/// matching tab; the introduction starts it. Saved in `shared_preferences`,
/// so closing the app mid-guide resumes it at the same step.
class SetupGuide extends ChangeNotifier {
  static final SetupGuide instance = SetupGuide();

  static const _key = 'setup_guide_step_v2';
  // Before the hours and the week moved to the introduction: 0 hours,
  // 1 week, 2 objectives, 3 events, 4 today.
  static const _oldKey = 'setup_guide_step';
  static const _completedKey = 'setup_guide_completed';
  static const _hoursSavedKey = 'usable_hours_saved';

  /// The current step, or null when the guide isn't running.
  GuideStep? step;

  /// Whether the guide was never finished on this install. Then it is
  /// compulsory: no exit, and only the events step can be skipped.
  bool firstRun = true;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final old = prefs.getInt(_oldKey);
      if (old != null) {
        // A guide left halfway on the hours or the week goes on at the
        // objectives.
        await prefs.setInt(_key, old <= 2 ? 0 : old - 2);
        await prefs.remove(_oldKey);
      }
      final i = prefs.getInt(_key);
      step = i == null || i < 0 || i >= GuideStep.values.length
          ? null
          : GuideStep.values[i];
      firstRun = !(prefs.getBool(_completedKey) ?? false);
      notifyListeners();
    } catch (e) {
      debugPrint('SetupGuide.load failed: $e');
    }
  }

  Future<void> start() => _set(GuideStep.values.first);

  Future<void> next() async {
    final s = step;
    if (s == null || s == GuideStep.values.last) {
      firstRun = false;
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_completedKey, true);
      } catch (e) {
        debugPrint('SetupGuide.next failed: $e');
      }
      return finish();
    }
    return _set(GuideStep.values[s.index + 1]);
  }

  Future<void> back() async {
    final s = step;
    if (s == null || s.index == 0) return;
    return _set(GuideStep.values[s.index - 1]);
  }

  Future<void> finish() => _set(null);

  /// Whether the usable hours were saved at least once from Settings (the
  /// config row always exists with default hours, so it can't tell).
  static Future<bool> usableHoursSaved() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_hoursSavedKey) ?? false;
    } catch (e) {
      debugPrint('SetupGuide.usableHoursSaved failed: $e');
      return false;
    }
  }

  static Future<void> markUsableHoursSaved() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hoursSavedKey, true);
  }

  Future<void> _set(GuideStep? s) async {
    step = s;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      if (s == null) {
        await prefs.remove(_key);
      } else {
        await prefs.setInt(_key, s.index);
      }
    } catch (e) {
      debugPrint('SetupGuide._set failed: $e');
    }
  }
}
