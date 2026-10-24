import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../services/objective_demo.dart';
import '../theme/app_theme.dart';
import '../widgets/fit_page.dart';
import '../widgets/goal_loading.dart';

/// The introduction's first value, right after signing up: the user writes
/// one goal (anything, taken seriously) and the free DuaStella AI call
/// ([ObjectiveDemoService]) shows how the app would make it happen: only
/// its metrics and steps, with [GoalLoading] while it works. [onReady] turns true once there is an answer to show (or the free
/// call was already used), so "Next" can go on. The goal then waits as the
/// first starter of the Objetivos step.
class ObjectiveDemoPage extends StatefulWidget {
  final ValueChanged<bool> onReady;
  final ObjectiveDemoService? service;
  const ObjectiveDemoPage({super.key, required this.onReady, this.service});

  @override
  State<ObjectiveDemoPage> createState() => _ObjectiveDemoPageState();
}

class _ObjectiveDemoPageState extends State<ObjectiveDemoPage> {
  final _ctrl = TextEditingController();
  late final ObjectiveDemoService _service;
  ObjectiveDemo? _demo;
  bool _running = false;
  bool _used = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? ObjectiveDemoService.instance;
    _loadSaved();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  /// Seen again: shows the answer from the first time.
  Future<void> _loadSaved() async {
    final demo = await _service.saved();
    final used = await _service.used();
    if (!mounted) return;
    setState(() {
      _demo = demo;
      _used = used;
    });
    widget.onReady(demo != null || used);
  }

  Future<void> _run() async {
    final text = _ctrl.text.trim();
    if (text.isEmpty || _running) return;
    FocusScope.of(context).unfocus();
    final language = Localizations.localeOf(context).languageCode;
    setState(() {
      _running = true;
      _error = null;
    });
    try {
      final demo = await _service.run(text, language);
      if (!mounted) return;
      setState(() => _demo = demo);
      widget.onReady(true);
    } on DemoException catch (e) {
      if (!mounted) return;
      final l = context.l10n;
      setState(() {
        if (e.error == DemoError.used) {
          _used = true;
        } else if (e.error == DemoError.network) {
          _error = l.signInErrorNetwork;
        } else if (e.error == DemoError.signedOut) {
          _error = l.errorAiNeedsAccount;
        } else if (e.error == DemoError.unavailable) {
          _error = l.demoUnavailable;
        } else if (e.error == DemoError.busy) {
          _error = l.demoBusy;
        } else {
          _error = l.demoError;
        }
      });
      if (e.error == DemoError.used) widget.onReady(true);
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final demo = _demo;
    if (demo != null) return _result(demo);
    final l = context.l10n;
    if (_running) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: GoalLoading(messages: [
            l.demoLoading,
            l.demoLoadingProfile,
            l.demoLoadingActions,
            l.demoLoadingSteps,
          ]),
        ),
      );
    }
    return FitPage(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 24),
        const Icon(Icons.flag_outlined, size: 48, color: AppColors.violet),
        const SizedBox(height: 20),
        Text(l.demoTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(l.demoText,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: AppColors.onSurface)),
        const SizedBox(height: 24),
        if (_used)
          Text(l.demoUsed,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.onSurface))
        else ...[
          TextField(
            controller: _ctrl,
            enabled: !_running,
            maxLength: 300,
            minLines: 1,
            maxLines: 3,
            textInputAction: TextInputAction.done,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _run(),
            decoration: InputDecoration(hintText: l.demoHint),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _ctrl.text.trim().isEmpty ? null : _run,
            icon: const Icon(Icons.auto_awesome),
            label: Text(l.demoButton),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.error)),
            ),
        ],
        const SizedBox(height: 16),
      ]),
    );
  }

  Widget _result(ObjectiveDemo demo) {
    final l = context.l10n;
    final date = DateFormat.yMMMd(context.dateLocale);
    return FitPage(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(demo.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(l.demoBy(date.format(demo.deadline)),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.teal)),
        _section('📏', l.demoMetricsTitle, [
          for (final m in demo.metrics)
            _item(m.name, [
              if (m.action.isNotEmpty) m.action,
              l.demoMetricLine(m.target, m.unit, m.minutesPerRep),
            ]),
        ]),
        _section('🪜', l.demoStepsTitle, [
          for (final (i, s) in demo.steps.indexed)
            _item('${i + 1}. ${s.title}', [
              l.demoBy(date.format(s.until)),
              if (s.detail.isNotEmpty) s.detail,
            ]),
        ]),
        const SizedBox(height: 16),
        Text(l.demoSavedForLater,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.teal)),
        const SizedBox(height: 16),
      ]),
    );
  }

  Widget _section(String icon, String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('$icon $title',
              style:
                  const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _item(String title, List<String> lines) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            for (final line in lines)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(line,
                    style: const TextStyle(color: AppColors.onSurface)),
              ),
          ],
        ),
      ),
    );
  }
}
