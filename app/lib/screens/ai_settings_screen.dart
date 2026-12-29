import 'dart:async';
import 'dart:io';

import 'package:ai_calendar/db/repository.dart';
import 'package:flutter/material.dart';
import '../db/daos/user_config_dao.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../theme/app_theme.dart';
import '../utils/unsaved_changes.dart';
import '../widgets/ai_mode_tile.dart';

/// AI provider / API-key / model setup, split out of `SettingsScreen`
/// (cycle #27) so that screen stays scoped to day-scheduling/energy config
/// only -- AI integration setup is a separate concern with nothing to do
/// with usable-hours or activation pacing, per this project's "not many
/// options per screen" standing goal. Pushed from `SettingsScreen`'s
/// "🤖 Proveedor de IA" row, which threads its own injected
/// `userConfigDao`/`aiService` through rather than letting this screen fall
/// back to fresh defaults -- the same DAO/service-threading pattern
/// `objective_screen.dart` uses for `ObjectiveDetailScreen`/
/// `ObjectiveFormScreen` (see lib/screens/README.md).
class AiSettingsScreen extends StatefulWidget {
  final UserConfigDao? userConfigDao;
  final AiService? aiService;
  const AiSettingsScreen({super.key, this.userConfigDao, this.aiService});
  @override
  State<AiSettingsScreen> createState() => _AiSettingsScreenState();
}

class _AiSettingsScreenState extends State<AiSettingsScreen> {
  UserConfig? _cfg;
  final _keyCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  bool _saving = false;
  // FIX (cycle #33): see lib/screens/settings_screen.dart's matching field
  // -- `_load()`'s catch block used to only debugPrint + show a SnackBar,
  // never giving `_cfg` a value, leaving `build()` spinning forever with no
  // way out. This flag drives an explicit error/retry state instead.
  bool _loadError = false;
  // FIX (cycle #35): see _onProviderChanged below -- tracks the async gap
  // between clearing _keyCtrl and repopulating it with the newly-selected
  // provider's own stored key, so "Guardar" can be disabled for that window
  // too, not just while _saving.
  bool _reloadingKey = false;
  // Cycle #51: "Guardar" is only enabled while `_snapshot()` differs from
  // this, taken on load and after each successful save.
  List<Object?> _initialSnapshot = const [];
  // Which AI the app uses (the introduction's same three choices). The
  // provider/key/model card only applies to [AiMode.ownKey].
  AiMode _mode = AiMode.ownKey;
  // The key as last saved, so "Guardar" only checks a key that changed.
  String _savedKey = '';
  late final UserConfigDao _dao;
  late final AiService _aiService;

  @override
  void initState() {
    super.initState();
    _dao = widget.userConfigDao ?? Repository.instance.userConfig;
    _aiService = widget.aiService ?? AiService();
    _load();
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    _modelCtrl.dispose();
    super.dispose();
  }

  /// Every value `_save` writes (trimmed, as `_save` trims them), flattened
  /// for [hasUnsavedChanges].
  List<Object?> _snapshot() => [
        _mode,
        _cfg?.aiProvider,
        _keyCtrl.text.trim(),
        _modelCtrl.text.trim(),
      ];

  Future<void> _load() async {
    try {
      final cfg = await _dao.getConfig();
      final key = await _aiService.getApiKey(cfg.aiProvider);
      final mode = await AiService.getAiMode();
      if (mounted) {
        setState(() {
          _cfg = cfg;
          _mode = mode;
          _savedKey = key ?? '';
          _keyCtrl.text = key ?? '';
          _modelCtrl.text = cfg.aiModel;
          _initialSnapshot = _snapshot();
          _loadError = false;
        });
      }
    } catch (e) {
      debugPrint('AiSettingsScreen._load failed: $e');
      // FIX (cycle #34): see lib/screens/settings_screen.dart's matching
      // catch block -- this used to also fire a SnackBar with overlapping
      // wording alongside the persistent error Scaffold `build()` renders
      // below, and both stayed simultaneously on-screen through
      // `pumpAndSettle` (the SnackBar's entrance animation settles before
      // its auto-dismiss timer fires), so `find.textContaining(...)`
      // matched 2 widgets instead of 1. The static error screen is
      // strictly better feedback on its own, so the redundant SnackBar is
      // dropped rather than reworded.
      if (mounted) {
        setState(() => _loadError = true);
      }
    }
  }

  Future<void> _save() async {
    if (_cfg == null) return;
    if (_mode != AiMode.ownKey) {
      // DuaStella's AI or none: only the choice changes; a saved key stays.
      setState(() => _saving = true);
      try {
        await AiService.saveAiMode(_mode);
        if (mounted) {
          setState(() => _initialSnapshot = _snapshot());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('✅ ${context.l10n.settingsSaved}')),
          );
        }
      } catch (e) {
        debugPrint('AiSettingsScreen._save failed: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.saveError)),
          );
        }
      } finally {
        if (mounted) setState(() => _saving = false);
      }
      return;
    }

    // FIX (cycle #32): the API key field above gets a dedicated blank-value
    // warning, but this field had no check at all -- no `.trim()`, no
    // validator -- so clearing it and tapping "Guardar" silently persisted
    // `aiModel: ''`, which then breaks every subsequent generatePlan/
    // adjustPlan/generateIndicators call (the empty string is sent straight
    // to the provider as the `model` param) with only a generic "código 400"
    // AiApiException and no indication of the real cause. Unlike a blank API
    // key (tolerated -- the rest of the app works without AI), a blank model
    // has no legitimate saved state once a provider is selected, so this is
    // a hard block -- bail out before touching the dao/service at all, the
    // same "validate first, save nothing on failure" shape
    // settings_screen.dart's validateUsableWindow already uses.
    final model = _modelCtrl.text.trim();
    if (model.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.aiModelEmpty)),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final apiKey = _keyCtrl.text.trim();
      // A new key is checked with a live call before anything is saved.
      if (apiKey.isNotEmpty &&
          apiKey != _savedKey &&
          !await _aiService.checkApiKey(_cfg!.aiProvider, apiKey)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.aiKeyInvalid)),
          );
        }
        return;
      }
      final updated = _cfg!.copyWith(aiModel: model);
      await _dao.saveConfig(updated);
      await _aiService.saveApiKey(updated.aiProvider, apiKey);
      await AiService.saveAiMode(AiMode.ownKey);
      if (mounted) {
        setState(() {
          _cfg = updated;
          _savedKey = apiKey;
          _initialSnapshot = _snapshot();
        });
        // An empty key isn't a hard block -- the rest of the app works
        // without one -- but silently saving it under the same "✅
        // Configuración guardada" success message left no indication that
        // AI generation would subsequently fail with a
        // MissingApiKeyException the next time a plan is generated.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(apiKey.isEmpty
                ? context.l10n.aiSavedMissingKey
                : '✅ ${context.l10n.settingsSaved}'),
          ),
        );
      }
    } catch (e) {
      debugPrint('AiSettingsScreen._save failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(e is AiApiException ||
                      e is SocketException ||
                      e is TimeoutException
                  ? AiService.describeError(e, context.l10n)
                  : context.l10n.saveError)),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// Switches the configured AI provider and reloads *that* provider's own
  /// stored API key, instead of leaving the field blank regardless of
  /// whether one exists -- `_save()` unconditionally persists whatever is
  /// in `_keyCtrl`, so leaving it blank after a switch used to silently
  /// erase an already-saved key the next time the user hit "Guardar"
  /// without noticing the field had been cleared.
  ///
  /// FIX (cycle #35): `_keyCtrl` is cleared synchronously above, but
  /// repopulating it with the target provider's own stored key requires an
  /// `await` -- "Guardar" was only ever disabled by `_saving`, not by this
  /// reload, so tapping it in that window used to persist
  /// `saveApiKey(provider, '')`, silently erasing a key that was already
  /// stored for that provider. `_reloadingKey` tracks the gap so "Guardar"
  /// can be disabled for it too, reopening the exact scenario the cycle
  /// #21/#22 fix targeted through a narrower timing gap that fix didn't
  /// cover.
  Future<void> _onProviderChanged(Set<AIProvider> s) async {
    if (_cfg == null) return;
    final provider = s.first;
    // FIX (cycle #37): 'claude-opus-4-5' is a retired model id -- every
    // switch to Anthropic silently reset "Modelo" to it, so the next
    // generatePlan/adjustPlan/generateIndicators call failed against the
    // current API with a generic error, giving no hint the real cause was
    // this stale literal rather than user error. See models.dart's matching
    // UserConfig.aiModel default fix. Cycle #54: both ids now come from
    // models.dart's defaultModelFor, so they can't drift apart again.
    final newModel = defaultModelFor(provider);
    setState(() {
      _cfg = _cfg!.copyWith(aiProvider: provider, aiModel: newModel);
      _modelCtrl.text = newModel;
      _keyCtrl.clear();
      _reloadingKey = true;
    });
    final key = await _aiService.getApiKey(provider);
    if (mounted) {
      setState(() {
        _keyCtrl.text = key ?? '';
        _savedKey = key ?? '';
        _reloadingKey = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_cfg == null) {
      // A Scaffold (cycle #29 fix), not a bare Center, so `_load()`'s
      // catch block has somewhere to attach its error SnackBar via
      // ScaffoldMessenger -- without one, a config-load failure left the
      // user stuck on this spinner forever with no feedback and no way to
      // retry, since ScaffoldMessenger.showSnackBar asserts a descendant
      // Scaffold exists. See lib/screens/settings_screen.dart for the same
      // fix applied there.
      if (_loadError) {
        // FIX (cycle #33): an explicit, static retry state instead of
        // leaving `build()` return the spinner above forever -- besides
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(l.aiProviderTitle,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            // Cycle #51: also disabled until something changed -- see
            // settings_screen.dart's matching button.
            style: TextButton.styleFrom(foregroundColor: AppColors.violet),
            onPressed: _saving ||
                    _reloadingKey ||
                    !hasUnsavedChanges(_initialSnapshot, _snapshot())
                ? null
                : _save,
            child: Text(_saving ? l.saving : l.save),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final mode in AiMode.values)
          AiModeTile(
              mode: mode,
              selected: _mode == mode,
              recommended: mode == AiMode.duastella,
              onTap: () => setState(() => _mode = mode)),
        const SizedBox(height: 8),
        if (_mode == AiMode.ownKey)
          Card(
              child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SegmentedButton<AIProvider>(
                          segments: const [
                            ButtonSegment(
                                value: AIProvider.anthropic,
                                label: Text('Claude')),
                            ButtonSegment(
                                value: AIProvider.openai, label: Text('GPT')),
                          ],
                          selected: {_cfg!.aiProvider},
                          onSelectionChanged: _onProviderChanged,
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _keyCtrl,
                          obscureText: true,
                          // Rebuild so "Guardar" reflects the edit.
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            labelText: l.aiApiKeyLabel(
                                _cfg!.aiProvider == AIProvider.anthropic
                                    ? 'Anthropic'
                                    : 'OpenAI'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          decoration:
                              InputDecoration(labelText: l.aiModelLabel),
                          controller: _modelCtrl,
                          onChanged: (v) =>
                              setState(() => _cfg = _cfg!.copyWith(aiModel: v)),
                        ),
                      ]))),
        const SizedBox(height: 32),
      ]),
    );
  }
}
