import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

import '../models/models.dart';
import '../services/calendar_engine/objective_difficulty.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// The app's languages: the 24 official EU languages (one ARB file each in
/// this folder). English is the fallback for any other device language.
const kFallbackLocale = Locale('en');

/// Every delegate `MaterialApp` needs. The fallback delegates give Material
/// and Cupertino widgets English texts for an app language Flutter itself
/// has no translations for (Maltese), instead of failing to build.
const List<LocalizationsDelegate<dynamic>> kLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  _FallbackDelegate<MaterialLocalizations>(
      GlobalMaterialLocalizations.delegate),
  _FallbackDelegate<CupertinoLocalizations>(
      GlobalCupertinoLocalizations.delegate),
];

/// Picks the app language from the device's preferred [locales], in order:
/// the first one whose language the app has, otherwise English.
Locale resolveAppLocale(List<Locale>? locales) {
  for (final locale in locales ?? const <Locale>[]) {
    for (final supported in AppLocalizations.supportedLocales) {
      if (supported.languageCode == locale.languageCode) return supported;
    }
  }
  return kFallbackLocale;
}

/// Texts for [locale] outside the widget tree (services, plan warnings).
/// A null or unsupported locale gives English.
AppLocalizations l10nFor(Locale? locale) =>
    lookupAppLocalizations(resolveAppLocale(locale == null ? null : [locale]));

/// Texts in the device's language, for code with no [BuildContext].
AppLocalizations deviceL10n() => lookupAppLocalizations(
    resolveAppLocale(PlatformDispatcher.instance.locales));

extension L10nContext on BuildContext {
  /// The app's texts in the active language.
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  /// The `intl` locale for dates in the active language (English when
  /// `intl` has no date data for it).
  String get dateLocale {
    final tag = Localizations.localeOf(this).toLanguageTag();
    return DateFormat.localeExists(tag) ? tag : kFallbackLocale.languageCode;
  }
}

/// Short weekday name for `dayOfWeek` [dow] (0 = Monday), in the active
/// language.
String weekdayShort(BuildContext context, int dow) =>
    DateFormat.E(context.dateLocale).format(DateTime(2024, 1, 1 + dow));

extension ActivationLevelL10n on ActivationLevel {
  String localized(AppLocalizations l) => switch (this) {
        ActivationLevel.recovery => l.activationRecovery,
        ActivationLevel.soft => l.activationSoft,
        ActivationLevel.normal => l.activationNormal,
        ActivationLevel.intense => l.activationIntense,
        ActivationLevel.sprint => l.activationSprint,
      };
}

/// A stored activation level ([ActivationLevel.name], or the Spanish
/// [ActivationLevel.label] older plans saved) in the active language; any
/// other text is shown as is.
String localizedActivation(AppLocalizations l, String stored) {
  for (final level in ActivationLevel.values) {
    if (stored == level.name || stored == level.label) {
      return level.localized(l);
    }
  }
  return stored;
}

extension ActionTypeL10n on ActionType {
  String localized(AppLocalizations l) => switch (this) {
        ActionType.work => l.actionWork,
        ActionType.meeting => l.actionMeeting,
        ActionType.exercise => l.actionExercise,
        ActionType.meal => l.actionMeal,
        ActionType.learning => l.actionLearning,
        ActionType.admin => l.actionAdmin,
        ActionType.creative => l.actionCreative,
        ActionType.rest => l.actionRest,
        ActionType.free => l.actionFree,
        ActionType.commute => l.actionCommute,
        ActionType.personal => l.actionPersonal,
      };
}

extension EventSlotL10n on EventSlot {
  String localized(AppLocalizations l) => switch (this) {
        EventSlot.morning => l.slotMorning,
        EventSlot.afternoon => l.slotAfternoon,
        EventSlot.evening => l.slotEvening,
        EventSlot.allDay => l.slotAllDay,
      };
}

extension DifficultyLevelL10n on DifficultyLevel {
  String localized(AppLocalizations l) => switch (this) {
        DifficultyLevel.easy => l.difficultyEasy,
        DifficultyLevel.moderate => l.difficultyModerate,
        DifficultyLevel.hard => l.difficultyHard,
        DifficultyLevel.veryHard => l.difficultyVeryHard,
        DifficultyLevel.unreachable => l.difficultyUnreachable,
      };
}

/// Uses [inner]'s English texts for every locale [inner] doesn't support.
class _FallbackDelegate<T> extends LocalizationsDelegate<T> {
  const _FallbackDelegate(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => !inner.isSupported(locale);

  @override
  Future<T> load(Locale locale) => inner.load(kFallbackLocale);

  @override
  bool shouldReload(_FallbackDelegate<T> old) => false;
}
