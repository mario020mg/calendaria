import 'package:flutter/material.dart';

import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/objective_demo.dart';
import '../services/setup_guide.dart';
import '../services/starters.dart';
import '../theme/app_theme.dart';
import '../utils/duration_format.dart';
import '../widgets/fit_page.dart';
import '../widgets/guide_insight_sheets.dart';
import '../widgets/privacy_claims.dart';
import 'settings_screen.dart' show validateUsableWindow;
import 'template_form_screen.dart';

// The introduction's two setup pages, right after the first objective
// (`OnboardingScreen`): when the day starts and ends, then the fixed week,
// each answering with what it means for the user's time.

int _min(TimeOfDay t) => t.hour * 60 + t.minute;

TimeOfDay _shift(TimeOfDay t, int minutes) {
  final m = (_min(t) + minutes) % (24 * 60);
  return TimeOfDay(hour: m ~/ 60, minute: m % 60);
}

/// Minutes from [wake] to [bed]; a bedtime at or before the wake-up time is
/// after midnight.
int awakeMinutes(TimeOfDay wake, TimeOfDay bed) {
  final d = _min(bed) - _min(wake);
  return d > 0 ? d : d + 24 * 60;
}

Widget _title(String text) => Text(text,
    textAlign: TextAlign.center,
    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold));

Widget _text(String text) => Text(text,
    textAlign: TextAlign.center,
    style: const TextStyle(fontSize: 16, color: AppColors.onSurface));

Widget _bigNumber(String value, String caption) => Column(children: [
      Text(value,
          style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppColors.teal)),
      Text(caption,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.onBg)),
    ]);

/// Wake-up time and bedtime, saved on every change, and the hours awake
/// they leave each day. The plannable window becomes wake-up + 30 min to
/// bedtime − 30 min (23:30 for a bedtime after midnight); Settings can fine
/// tune it. Shown again, it keeps what was saved until a time is changed.
class IntroHoursPage extends StatefulWidget {
  const IntroHoursPage({super.key});

  @override
  State<IntroHoursPage> createState() => _IntroHoursPageState();
}

class _IntroHoursPageState extends State<IntroHoursPage> {
  final _dao = Repository.instance.userConfig;
  UserConfig? _cfg;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final cfg = await _dao.getConfig();
      if (!mounted) return;
      setState(() => _cfg = cfg);
      // First time: the times on screen are what the plans will use.
      if (!await SetupGuide.usableHoursSaved()) {
        await _save(cfg.wakeTime, cfg.bedTime);
      }
    } catch (e) {
      debugPrint('IntroHoursPage._load failed: $e');
    }
  }

  Future<void> _save(TimeOfDay wake, TimeOfDay bed) async {
    final cfg = _cfg;
    if (cfg == null || !mounted) return;
    final l = context.l10n;
    final from = _shift(wake, 30);
    final until = _min(bed) > _min(wake)
        ? _shift(bed, -30)
        : const TimeOfDay(hour: 23, minute: 30);
    final error = awakeMinutes(wake, bed) < 120
        ? l.introHoursTooShort
        : validateUsableWindow(from, until, wake, bed, l);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final next = cfg.copyWith(
        wakeTime: wake, bedTime: bed, usableStart: from, usableEnd: until);
    try {
      await _dao.saveConfig(next);
      await SetupGuide.markUsableHoursSaved();
      if (mounted) {
        setState(() {
          _cfg = next;
          _error = null;
        });
      }
    } catch (e) {
      debugPrint('IntroHoursPage._save failed: $e');
      if (mounted) setState(() => _error = l.saveError);
    }
  }

  Future<void> _pick({required bool wake}) async {
    final cfg = _cfg;
    if (cfg == null) return;
    final picked = await showTimePicker(
        context: context, initialTime: wake ? cfg.wakeTime : cfg.bedTime);
    if (picked == null) return;
    await _save(wake ? picked : cfg.wakeTime, wake ? cfg.bedTime : picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cfg = _cfg;
    return FitPage(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 16),
        const Icon(Icons.bedtime_outlined, size: 48, color: AppColors.violet),
        const SizedBox(height: 16),
        _title(l.introHoursTitle),
        const SizedBox(height: 12),
        _text(l.introHoursText),
        const SizedBox(height: 24),
        if (cfg != null) ...[
          Row(children: [
            Expanded(
                child: _timeTile(Icons.wb_sunny_outlined, l.settingsWakeTime,
                    cfg.wakeTime, () => _pick(wake: true))),
            const SizedBox(width: 12),
            Expanded(
                child: _timeTile(Icons.nights_stay_outlined, l.settingsBedTime,
                    cfg.bedTime, () => _pick(wake: false))),
          ]),
          const SizedBox(height: 28),
          _bigNumber(formatMinutes(awakeMinutes(cfg.wakeTime, cfg.bedTime)),
              l.introHoursAwake),
          const SizedBox(height: 16),
          Text(l.introHoursNote,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppColors.onSurface)),
        ],
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(_error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.error)),
          ),
        const SizedBox(height: 24),
        // What happens to what the user enters from here on.
        const PrivacyClaims(),
        const SizedBox(height: 16),
      ]),
    );
  }

  Widget _timeTile(
      IconData icon, String label, TimeOfDay time, VoidCallback onTap) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(children: [
            Icon(icon, color: AppColors.violet),
            const SizedBox(height: 6),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.onSurface)),
            const SizedBox(height: 4),
            Text(time.format(context),
                style:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          ]),
        ),
      ),
    );
  }
}

/// The fixed week, from a ready-made one ([Persona], `starterWeek`) saved
/// on tap, so it needs no AI yet; every block can be changed later in the
/// Semana tab or with "Ajustar bloques". Then: the free time it leaves each
/// week, and whether the first objective (the demo's, if there is one)
/// fits in it. [onReady] is true once a week is saved. Shown again with a
/// week already saved, it shows that week instead of the ready-made ones.
class IntroWeekPage extends StatefulWidget {
  final ValueChanged<bool> onReady;
  const IntroWeekPage({super.key, required this.onReady});

  @override
  State<IntroWeekPage> createState() => _IntroWeekPageState();
}

class _IntroWeekPageState extends State<IntroWeekPage> {
  final _dao = Repository.instance.weekTemplate;
  List<WeekTemplate> _templates = const [];
  List<int>? _free;
  ObjectiveDemo? _demo;
  bool _loaded = false;
  bool _saving = false;
  // The week saved from this page, and which ready-made one it is: tapping
  // another replaces it instead of adding a second week.
  int? _savedId;
  Persona? _chosen;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final templates = await _dao.getTemplates();
      final free = templates.isEmpty ? null : await freeMinutesByWeekday();
      final demo = await ObjectiveDemoService.instance.saved();
      if (!mounted) return;
      setState(() {
        _templates = templates;
        _free = free;
        _demo = demo;
        _loaded = true;
      });
      widget.onReady(templates.isNotEmpty);
    } catch (e) {
      debugPrint('IntroWeekPage._load failed: $e');
    }
  }

  Future<void> _pick(Persona p) async {
    if (_saving) return;
    final week = starterWeek(p, context.l10n);
    setState(() => _saving = true);
    try {
      final id = _savedId;
      if (id == null) {
        _savedId = (await _dao.insertTemplate(week)).id;
      } else {
        await _dao.updateTemplate(
            WeekTemplate(id: id, name: week.name, blocks: week.blocks));
      }
      _chosen = p;
      await _load();
    } catch (e) {
      debugPrint('IntroWeekPage._pick failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.saveError)));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _adjust() async {
    final week = _templates.where((t) => t.id == _savedId).firstOrNull ??
        _templates.first;
    await Navigator.push(context,
        MaterialPageRoute(builder: (_) => TemplateFormScreen(template: week)));
    await _load();
  }

  /// "Mon–Fri · 09:00–17:00": the weekdays and hours [p]'s week holds.
  String _summary(Persona p) {
    final blocks = starterWeek(p, context.l10n).blocksForDay(0);
    if (blocks.isEmpty) return '';
    final start = blocks.first.start;
    final end =
        blocks.map((b) => b.end).reduce((a, b) => _min(a) >= _min(b) ? a : b);
    return '${weekdayShort(context, 0)}–${weekdayShort(context, 4)} · '
        '${start.format(context)}–${end.format(context)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // A week saved before this introduction: shown, not replaced.
    final existing = _templates.isNotEmpty && _savedId == null;
    final free = _free;
    return FitPage(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 16),
        _title(l.introWeekTitle),
        const SizedBox(height: 12),
        _text(existing ? l.introWeekExisting : l.introWeekText(l.navWeek)),
        const SizedBox(height: 16),
        if (_loaded && !existing)
          for (final p in Persona.values)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                    color: _chosen == p ? AppColors.violet : AppColors.outline,
                    width: _chosen == p ? 2 : 1),
              ),
              child: ListTile(
                enabled: !_saving,
                onTap: () => _pick(p),
                title: Text(p.label(l),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(_summary(p)),
                trailing: Icon(
                    _chosen == p
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color:
                        _chosen == p ? AppColors.violet : AppColors.onSurface),
              ),
            ),
        if (free != null) ...[
          const SizedBox(height: 8),
          Align(
            child: TextButton.icon(
              onPressed: _adjust,
              icon: const Icon(Icons.edit_outlined),
              label: Text(l.introWeekAdjust),
            ),
          ),
          const SizedBox(height: 8),
          _bigNumber(formatMinutes(free.fold(0, (s, m) => s + m)),
              l.guideFreeTimeTotal),
          const SizedBox(height: 16),
          FreeTimeBars(free: free),
          if (_demo != null) _goal(_demo!, free.fold(0, (s, m) => s + m)),
        ],
        const SizedBox(height: 16),
      ]),
    );
  }

  /// Whether the first objective's weekly work fits in [freeWeek] minutes.
  Widget _goal(ObjectiveDemo demo, int freeWeek) {
    final l = context.l10n;
    final need = demo.minutesPerWeek(DateTime.now());
    if (need <= 0 || demo.name.isEmpty) return const SizedBox.shrink();
    final (icon, color, verdict) = need <= freeWeek * 0.7
        ? (Icons.check_circle_outline, AppColors.success, l.introGoalFits)
        : need <= freeWeek
            ? (Icons.warning_amber_rounded, AppColors.amber, l.introGoalTight)
            : (Icons.error_outline, AppColors.error, l.introGoalNoFit);
    return Card(
      margin: const EdgeInsets.only(top: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.introGoalNeeds(demo.name, formatMinutes(need)),
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(verdict,
                    style: const TextStyle(color: AppColors.onSurface)),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
