import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../db/repository.dart';
import '../models/models.dart';
import 'ai_service.dart';
import 'changelog.dart';

/// What a feedback report carries besides the message: the [app] block
/// (version, build) and the [device] block (platform, OS version, model),
/// always, and the anonymised plan-settings summary only when the person
/// opts in ([FeedbackInfo.settingsSummary]).
class FeedbackAttachments {
  final Map<String, Object?> app;
  final Map<String, Object?> device;
  const FeedbackAttachments({required this.app, required this.device});
}

/// Builds what [FeedbackService.send] attaches to a report.
///
/// The version and device come from the `calendaria/device` method channel
/// (`MainActivity.kt`, `AppDelegate.swift`), since `pubspec.yaml` is locked
/// and `package_info_plus` / `device_info_plus` can't be added. Where the
/// channel doesn't exist (web, desktop) the version is the newest changelog
/// entry's, the OS version comes from `dart:io` and there is no model.
class FeedbackInfo {
  static const _channel = MethodChannel('calendaria/device');

  /// The app and device blocks; never throws.
  static Future<FeedbackAttachments> attachments() async {
    Map<Object?, Object?> native = const {};
    try {
      native = await _channel.invokeMapMethod<Object?, Object?>('info') ??
          const {};
    } on MissingPluginException {
      // Not Android/iOS.
    } on PlatformException catch (e) {
      debugPrint('FeedbackInfo.attachments: $e');
    }
    String? text(String key) {
      final v = native[key];
      return v is String && v.isNotEmpty ? v : null;
    }

    var version = text('version');
    if (version == null) {
      try {
        final entries = await Changelog.load();
        if (entries.isNotEmpty) version = entries.first.version;
      } catch (_) {}
    }
    return FeedbackAttachments(
      app: {
        'version': version ?? 'unknown',
        'build': text('build'),
      },
      device: {
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
        'osVersion': text('osVersion') ?? _osVersion(),
        'manufacturer': text('manufacturer'),
        'model': text('model'),
      },
    );
  }

  static String? _osVersion() {
    if (kIsWeb) return null;
    try {
      return Platform.operatingSystemVersion;
    } catch (_) {
      return null;
    }
  }

  /// The anonymised plan-settings summary, sent only when the person ticks
  /// the form's checkbox. It holds only the hour, energy and activation
  /// settings, how many week templates, goals and events there are, the AI
  /// mode and [languageCode]: no names, notes, emails, keys, AI model or
  /// other free text.
  static Future<Map<String, Object?>> settingsSummary(
      String languageCode) async {
    final repo = Repository.instance;
    final cfg = await repo.userConfig.getConfig();
    final templates = await repo.weekTemplate.getTemplates();
    final goals = await repo.objective.getObjectives();
    final events = await repo.annualEvent.getEvents();
    final aiMode = await AiService.getAiMode();
    return summaryOf(
      cfg,
      templates: templates.length,
      goals: goals.length,
      events: events.length,
      aiMode: aiMode,
      languageCode: languageCode,
    );
  }

  /// [settingsSummary]'s map, built from values already read.
  static Map<String, Object?> summaryOf(
    UserConfig cfg, {
    required int templates,
    required int goals,
    required int events,
    required AiMode aiMode,
    required String languageCode,
  }) =>
      {
        'hours': {
          'wake': _hhmm(cfg.wakeTime),
          'bed': _hhmm(cfg.bedTime),
          'usableStart': _hhmm(cfg.usableStart),
          'usableEnd': _hhmm(cfg.usableEnd),
          'transitionBufferMinutes': cfg.transitionBufferMinutes,
          'maxContextSwitches': cfg.maxContextSwitches,
        },
        'energy': {
          'peakStart': _hhmm(cfg.energyPeakStart),
          'peakEnd': _hhmm(cfg.energyPeakEnd),
          'valleyStart': _hhmm(cfg.energyValleyStart),
          'valleyEnd': _hhmm(cfg.energyValleyEnd),
        },
        'activation': cfg.defaultActivation.name,
        'counts': {
          'templates': templates,
          'goals': goals,
          'events': events,
        },
        'aiMode': aiMode.name,
        'language': languageCode,
      };

  static String _hhmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';
}
