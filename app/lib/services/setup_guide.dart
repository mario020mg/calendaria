import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The steps of the first-run setup guide, in order: the user writes their
/// objectives, then their fixed week, then their events of the year, and
/// ends on Today.
enum GuideStep { objectives, week, events, today }

/// Where the setup guide is. `HomeScreen` shows its banner and opens the
/// matching tab; the introduction starts it. Saved in `shared_preferences`,
/// so closing the app mid-guide resumes it at the same step.
class SetupGuide extends ChangeNotifier {
  static final SetupGuide instance = SetupGuide();

  static const _key = 'setup_guide_step';

  /// The current step, or null when the guide isn't running.
  GuideStep? step;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final i = prefs.getInt(_key);
      step = i == null || i < 0 || i >= GuideStep.values.length
          ? null
          : GuideStep.values[i];
      notifyListeners();
    } catch (e) {
      debugPrint('SetupGuide.load failed: $e');
    }
  }

  Future<void> start() => _set(GuideStep.objectives);

  Future<void> next() {
    final s = step;
    if (s == null || s == GuideStep.today) return finish();
    return _set(GuideStep.values[s.index + 1]);
  }

  Future<void> finish() => _set(null);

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
