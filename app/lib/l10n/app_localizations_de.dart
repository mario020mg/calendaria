// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get offlineBadge =>
      'Offline · deine Daten sind auf diesem Gerät gespeichert';

  @override
  String get activationRecovery => 'Erholungstag';

  @override
  String get activationSoft => 'Lockeres Tempo';

  @override
  String get activationNormal => 'Normaler Tag';

  @override
  String get activationIntense => 'Intensiver Tag';

  @override
  String get activationSprint => 'Sprintmodus';

  @override
  String get actionWork => 'Arbeit';

  @override
  String get actionMeeting => 'Besprechung';

  @override
  String get actionExercise => 'Sport';

  @override
  String get actionMeal => 'Essen';

  @override
  String get actionLearning => 'Lernen';

  @override
  String get actionAdmin => 'Verwaltung';

  @override
  String get actionCreative => 'Kreativ';

  @override
  String get actionRest => 'Pause';

  @override
  String get actionFree => 'Frei';

  @override
  String get actionCommute => 'Weg';

  @override
  String get actionPersonal => 'Persönlich';

  @override
  String get slotMorning => 'Ganzer Vormittag';

  @override
  String get slotAfternoon => 'Ganzer Nachmittag';

  @override
  String get slotEvening => 'Ganzer Abend';

  @override
  String get slotAllDay => 'Ganzer Tag';

  @override
  String get navToday => 'Heute';

  @override
  String get navObjectives => 'Ziele';

  @override
  String get navEvents => 'Termine';

  @override
  String get navWeek => 'Woche';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get discardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get discardChangesBody =>
      'Nicht gespeicherte Änderungen gehen verloren.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get discard => 'Verwerfen';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyModerate => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String get difficultyVeryHard => 'Sehr schwer';

  @override
  String get difficultyUnreachable => 'Unerreichbar';

  @override
  String get difficultyTitle => 'Schwierigkeit';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Indikatoren haben ihre Frist unerledigt überschritten.',
      one: '$count Indikator hat seine Frist unerledigt überschritten.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Vor dem $date hast du keine freie Zeit mehr.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Bis zum $date brauchst du $pct % deiner freien Zeit: Das passt nicht.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Bis zum $date nutzt du $pct % deiner freien Zeit.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine vor deinen Fristen',
      one: '$count Termin vor deinen Fristen',
      zero: 'Keine Termine vor deinen Fristen',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine vor deinen Fristen ($time reserviert)',
      one: '$count Termin vor deinen Fristen ($time reserviert)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Du brauchst $time pro Tag';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Dir bleiben $time pro Tag nach deinem festen Zeitplan';
  }

  @override
  String perDay(Object amount) {
    return '$amount/Tag';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/Tag²';
  }

  @override
  String get ofGoal => 'des Ziels';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Fortschrittstempo: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Fortschrittsbeschleunigung: $value';
  }

  @override
  String get requiredLabel => 'Nötig:';

  @override
  String get onTrack => 'Im Plan';

  @override
  String get behind => 'Im Rückstand';

  @override
  String get breakdownTitle => 'Plan für heute';

  @override
  String breakdownShort(Object time) {
    return 'Es fehlen $time · Dringendstes zuerst';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Du brauchst $needed von $free frei';
  }

  @override
  String get breakdownStepTime => 'Verfügbare Zeit';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time aktiv';
  }

  @override
  String get breakdownStepReps => 'Wiederholungen heute';

  @override
  String get breakdownNothingDue => 'Heute nichts fällig';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (noch $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Benötigte Zeit';

  @override
  String breakdownTotal(Object time) {
    return 'Gesamt: $time';
  }

  @override
  String get breakdownStepEvents => 'Termine';

  @override
  String get breakdownNoEvents => 'Heute keine';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reserviert';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: ohne Dauer, du findest selbst die Zeit';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name vorbereiten (in $count Tagen)',
      one: '$name vorbereiten (in $count Tag)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Offene Aufgaben zu $name';
  }

  @override
  String get breakdownStepFixed => 'Fester Zeitplan';

  @override
  String get breakdownNoFixed => 'Kein fester Zeitplan';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'fällig am $date';
  }

  @override
  String get breakdownDeadlineToday => 'heute fällig';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bis $date, $count Tage',
      one: 'bis $date, $count Tag',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Frei für Indikatoren';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time Termine';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fest';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nicht genug Zeit: Es fehlen $time, das Dringendste kommt zuerst';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Alles passt, $time übrig';
  }

  @override
  String get blockMarkDone => 'Als erledigt markieren';

  @override
  String get blockMoveLater => 'Auf später verschieben';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Verschiebe „$label“ auf später';
  }

  @override
  String get blockSkip => 'Diesen Block überspringen';

  @override
  String blockSkipRequest(Object label) {
    return 'Entferne den Block „$label“ und fülle die Lücke';
  }

  @override
  String get templatesLoadError =>
      'Wochenvorlagen konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get templatesTitle => 'Wochenvorlage';

  @override
  String get templatesSubtitle => 'Deine Referenzwoche';

  @override
  String get templatesNew => 'Neue Wochenvorlage';

  @override
  String get templatesEmpty => 'Keine Wochenvorlagen.';

  @override
  String get templatesEmptyHint =>
      'Trage deine festen Termine ein; der Tagesplan überschneidet sie nie.';

  @override
  String get objectivesLoadError =>
      'Ziele konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get objectivesCreateWithAi => 'Mit KI erstellen';

  @override
  String get objectivesNew => 'Neues Ziel';

  @override
  String get objectivesEmpty => 'Noch keine Ziele.';

  @override
  String get objectivesEmptyHint => 'Setze dir ein messbares Ziel mit Frist.';

  @override
  String get objectivesWriteSeveralWithAi => 'Mehrere mit KI schreiben';

  @override
  String get planMonthly => 'Monatlich';

  @override
  String get planMonthlyPrice => '4,99 € / Monat';

  @override
  String get planMonthlyDetail => 'Jederzeit kündbar.';

  @override
  String get planYearly => 'Jährlich';

  @override
  String get planYearlyPrice => '39,99 € / Jahr';

  @override
  String get planYearlyDetail => 'Entspricht 3,33 € pro Monat.';

  @override
  String get planYearlyBadge => 'Spare 33 %';

  @override
  String get planLifetime => 'Lebenslang';

  @override
  String get planLifetimePrice => '99,99 € einmalig';

  @override
  String get planLifetimeDetail => 'Eine Zahlung, keine Verlängerungen.';

  @override
  String get premiumBenefit1 => 'Unbegrenzte KI-Tagespläne';

  @override
  String get premiumBenefit2 => 'Vorschläge, wenn ein Ziel in Rückstand gerät';

  @override
  String get premiumFreePromise =>
      'Alle Planungs- und Erinnerungsfunktionen bleiben für immer kostenlos. Premium deckt nur die gehostete KI von DuaStella ab.';

  @override
  String get premiumActivated => 'Premium aktiviert! Danke.';

  @override
  String get premiumNoPaymentYet =>
      'Noch keine Zahlung gefunden. Wenn du gerade bezahlt hast, warte ein paar Sekunden.';

  @override
  String get premiumCheckFailed =>
      'Das Abo konnte nicht geprüft werden. Prüfe deine Verbindung.';

  @override
  String get premiumCompleteInBrowser =>
      'Schließe die Zahlung im Browser ab und kehre zur App zurück, um sie zu aktivieren.';

  @override
  String get premiumLinkCopied =>
      'Der Browser konnte nicht geöffnet werden. Zahlungslink in die Zwischenablage kopiert.';

  @override
  String get premiumPaymentFailed =>
      'Die Zahlung konnte nicht abgeschlossen werden. Bitte versuche es erneut.';

  @override
  String get premiumPending =>
      'Google Play wartet auf die Zahlung. Premium wird aktiviert, sobald sie abgeschlossen ist.';

  @override
  String get premiumOtherAccount =>
      'Dieser Kauf gehört zu einem anderen DuaStella-Konto. Melde dich mit diesem Konto an, um ihn zu nutzen.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play ist auf diesem Gerät nicht verfügbar.';

  @override
  String get premiumManage => 'Verwalten';

  @override
  String get premiumActive => 'Premium aktiv';

  @override
  String get premiumThanks =>
      'Danke, dass du Calendaria Duastella unterstützt.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Tarif $plan. Danke, dass du Calendaria Duastella unterstützt.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Mach aus deinen Zielen tägliche Wiederholungen.';

  @override
  String get processing => 'Wird verarbeitet…';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get checking => 'Wird geprüft…';

  @override
  String get premiumAlreadyPaid => 'Ich habe schon bezahlt: Abo prüfen';

  @override
  String get aiModelEmpty => 'Das Modell darf nicht leer sein.';

  @override
  String get aiSavedMissingKey =>
      'Einstellungen gespeichert. Für die KI fehlt noch ein API-Schlüssel.';

  @override
  String get settingsSaved => 'Einstellungen gespeichert';

  @override
  String get saveError => 'Speichern fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get settingsLoadError =>
      'Die Einstellungen konnten nicht geladen werden.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get aiProviderTitle => 'KI-Anbieter';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get save => 'Speichern';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API-Schlüssel für $provider';
  }

  @override
  String get aiModelLabel => 'Modell';

  @override
  String get settingsWindowError =>
      'Das Tagesende muss nach dem Tagesbeginn liegen.';

  @override
  String get settingsUsableHours => 'Nutzbare Stunden';

  @override
  String get settingsDefaultActivation => 'Standard-Aktivierung';

  @override
  String get settingsAdvanced => 'Erweiterte Optionen';

  @override
  String get settingsContextSwitches => 'Kontextwechsel';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Maximal pro Tag: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Übergangspuffer: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energie';

  @override
  String get settingsPeakStart => 'Hoch Beginn';

  @override
  String get settingsPeakEnd => 'Hoch Ende';

  @override
  String get settingsValleyStart => 'Tief Beginn';

  @override
  String get settingsValleyEnd => 'Tief Ende';

  @override
  String get active => 'Aktiv';

  @override
  String get templateWhatTitle => 'Was hast du vor?';

  @override
  String get templateWhatHint => 'z. B. Für die Prüfung lernen';

  @override
  String get next => 'Weiter';

  @override
  String get category => 'Kategorie';

  @override
  String get back => 'Zurück';

  @override
  String get templateWhenTitle => 'Um wie viel Uhr?';

  @override
  String get start => 'Beginn';

  @override
  String get end => 'Ende';

  @override
  String get endAfterStart => 'Das Ende muss nach dem Beginn liegen';

  @override
  String templateOverlaps(Object days) {
    return 'Überschneidet sich mit einem vorhandenen Block: $days';
  }

  @override
  String get templateRepeatOn => 'Wiederholen am:';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get templateNameRequired =>
      'Der Name der Wochenvorlage ist erforderlich.';

  @override
  String get templateDeleteTitle => 'Woche löschen?';

  @override
  String templateDeleteBody(Object name) {
    return '„$name“ und alle seine Blöcke werden endgültig gelöscht.';
  }

  @override
  String get delete => 'Löschen';

  @override
  String get templateDeleteError =>
      'Die Wochenvorlage konnte nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get templateNameHint => 'Name der Wochenvorlage…';

  @override
  String get templateDeleteTooltip => 'Wochenvorlage löschen';

  @override
  String get templateNoBlocks => 'Keine Blöcke an diesem Tag';

  @override
  String get templateNoBlocksHint =>
      'Tippe auf „Neuer Block“, um deine festen Termine hinzuzufügen.';

  @override
  String get templateDeleteBlock => 'Block löschen';

  @override
  String get templateNewBlock => 'Neuer Block';

  @override
  String get eventsLoadError =>
      'Termine konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get eventsSubtitle => 'Wichtige Daten des Jahres';

  @override
  String get eventsNew => 'Neuer Termin';

  @override
  String get eventsEmpty => 'Keine Jahrestermine';

  @override
  String get eventsEmptyHint =>
      'Füge Geburtstage, Jahrestage\nund andere wiederkehrende Daten hinzu.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage Vorbereitung',
      one: '$count Tag Vorbereitung',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '$count Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Neue Folgeaufgabe';

  @override
  String get description => 'Beschreibung';

  @override
  String get eventPostActionHint => 'z. B. Dankeschön schicken';

  @override
  String get eventDeadlineHours => 'Frist (Stunden)';

  @override
  String get enterNumberAboveZero => 'Gib eine Zahl größer als 0 ein';

  @override
  String get eventActionType => 'Art der Aufgabe';

  @override
  String get add => 'Hinzufügen';

  @override
  String get eventDelete => 'Termin löschen';

  @override
  String deleteConfirmBody(Object name) {
    return '„$name“ löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get remove => 'Löschen';

  @override
  String get deleteError => 'Löschen fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get eventEdit => 'Termin bearbeiten';

  @override
  String get name => 'Name';

  @override
  String get eventNameHint => 'z. B. Jahresversammlung';

  @override
  String get requiredField => 'Pflichtfeld';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Jedes Jahr';

  @override
  String get eventOneOff => 'Nur einmal';

  @override
  String get eventsSearchNow => 'Jetzt nach Veranstaltungen suchen';

  @override
  String eventsSearchDone(int count) {
    return 'Gefundene Veranstaltungsvorschläge: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Füge zuerst ein Ziel hinzu, um passende Veranstaltungen zu suchen.';

  @override
  String get eventsSearchLimit =>
      'Du hast das Limit für Veranstaltungssuchen erreicht. Versuche es später erneut.';

  @override
  String get settingsEventLocation => 'Ort für Veranstaltungen';

  @override
  String get settingsCity => 'Stadt';

  @override
  String get settingsCityHint => 'z. B. Berlin';

  @override
  String get settingsOnlineOnly => 'Nur Online-Veranstaltungen';

  @override
  String get eventsSearchError =>
      'Veranstaltungen konnten nicht gesucht werden. Bitte versuche es erneut.';

  @override
  String get eventsSuggested => 'Vorgeschlagen';

  @override
  String get eventsSuggestedAdd => 'Hinzufügen';

  @override
  String get eventsSuggestedAdded =>
      'Veranstaltung zu deinen Veranstaltungen hinzugefügt';

  @override
  String get eventsSuggestedAddError =>
      'Die Veranstaltung konnte nicht hinzugefügt werden.';

  @override
  String get eventsSuggestedOpenLink => 'Link öffnen';

  @override
  String get eventsSuggestedOpenError =>
      'Der Link konnte nicht geöffnet werden.';

  @override
  String get eventSlot => 'Tageszeit';

  @override
  String get eventSlotHelper => 'Blockiert diesen Teil des Tages im Plan.';

  @override
  String get eventNoSlot => 'Keine Tageszeit';

  @override
  String get duration => 'Dauer';

  @override
  String get eventDurationHelper =>
      'Diese Zeit wird im Tagesplan reserviert. Ohne Dauer: Du findest selbst die Zeit.';

  @override
  String get noDuration => 'Ohne Dauer';

  @override
  String get eventDurationCustom => 'Eigene…';

  @override
  String get durationHoursLabel => 'Stunden';

  @override
  String get durationMinutesLabel => 'Minuten';

  @override
  String get eventDurationInvalid =>
      'Gib eine Dauer zwischen 1 Min. und 24 Std. ein';

  @override
  String get eventPrepDaysLabel => 'Vorbereitungstage';

  @override
  String get enterNumberAtLeastZero => 'Gib eine Zahl ≥ 0 ein';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get goalColor => 'Farbe des Ziels';

  @override
  String get eventMinActivation => 'Mindest-Aktivierungsstufe';

  @override
  String get eventNoMinimum => 'Kein Minimum';

  @override
  String get notes => 'Notizen';

  @override
  String get eventPostActions => 'Folgeaufgaben';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h danach';
  }

  @override
  String get eventDeletePostAction => 'Folgeaufgabe löschen';

  @override
  String get eventAddPostAction => 'Folgeaufgabe hinzufügen';

  @override
  String get upcomingLoadError =>
      'Die kommenden Monate konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get upcomingTitle => 'Kommende Monate';

  @override
  String get upcomingLegendEvent => 'Termin';

  @override
  String get upcomingLegendPlan => 'Gespeicherter Plan';

  @override
  String get upcomingLegendFinish => 'Indikator erreicht';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Schafft alle Wiederholungen am $date';
  }

  @override
  String get upcomingNoEvents => 'Keine Termine in diesem Monat';

  @override
  String get builderNoneFound =>
      'Ich habe im Text keine Ziele gefunden. Erzähl zu jedem etwas mehr.';

  @override
  String get builderIntro =>
      'Schreib deine Ziele, wie sie dir einfallen: eins pro Zeile oder alle zusammen. Die KI erstellt jedes mit seinen Indikatoren.';

  @override
  String get builderHint =>
      '5 kg vor dem Sommer abnehmen\n12 Bücher dieses Jahr lesen\nKraulschwimmen lernen';

  @override
  String get builderCreating => 'Wird erstellt…';

  @override
  String get builderCreate => 'Ziele erstellen';

  @override
  String get builderReviewIntro =>
      'Entferne die, die du nicht willst. Du kannst jedes später bearbeiten.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ziele erstellen',
      one: '$count Ziel erstellen',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Neu schreiben';

  @override
  String get builderRemove => 'Ziel entfernen';

  @override
  String untilDate(Object date) {
    return 'bis $date';
  }

  @override
  String get stepByStep => 'Schritt für Schritt';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Frist abgelaufen — dir fehlen noch $amount bei „$name“.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Du brauchst $amount/Tag bei „$name“, um es rechtzeitig zu schaffen.';
  }

  @override
  String get reloadError =>
      'Neu laden fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get valueLogged => 'Wert erfasst';

  @override
  String get invalidNumber => 'Ungültige Zahl';

  @override
  String get indicatorUpdated => 'Indikator aktualisiert';

  @override
  String get objectiveDelete => 'Ziel löschen';

  @override
  String objectiveDeleteBody(Object name) {
    return '„$name“, seine Indikatoren und den gesamten Verlauf löschen?';
  }

  @override
  String get objectiveEdit => 'Ziel bearbeiten';

  @override
  String get logProgress => 'Fortschritt erfassen';

  @override
  String get value => 'Wert';

  @override
  String get enterValue => 'Gib einen Wert ein';

  @override
  String get noteOptional => 'Notiz (optional)';

  @override
  String get indicators => 'Indikatoren';

  @override
  String stepNumber(Object number) {
    return 'Schritt $number';
  }

  @override
  String get currentLabel => 'Aktuell:';

  @override
  String get history => 'Verlauf';

  @override
  String get noEntriesYet => 'Noch keine Einträge';

  @override
  String get currentValue => 'Aktueller Wert';

  @override
  String afterStep(Object name) {
    return 'Nach: $name';
  }

  @override
  String get completed => 'Erledigt';

  @override
  String get currentStep => 'Aktueller Schritt';

  @override
  String otherwiseDelays(Object name) {
    return 'Sonst verzögert sich „$name“.';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Die Frist des Indikators darf nicht nach der des Ziels liegen';

  @override
  String get addAtLeastOneIndicator =>
      'Füge mindestens einen Indikator hinzu, um das Ziel zu speichern';

  @override
  String get duplicateIndicatorNames =>
      'Mehrere Indikatoren haben denselben Namen';

  @override
  String get fillBeforeGenerating =>
      'Fülle Name, Einheit und Ziel aus, bevor du generierst.';

  @override
  String get goalMustBeNumber => 'Das Ziel muss eine gültige Zahl sein.';

  @override
  String get replaceIndicatorsTitle => 'Indikatoren ersetzen?';

  @override
  String get replaceIndicatorsBody =>
      'Die aktuellen Indikatoren werden durch die Vorschläge der KI ersetzt.';

  @override
  String get replace => 'Ersetzen';

  @override
  String get theGoal => 'Das Ziel';

  @override
  String get objectiveNameHint => 'Sixpack, 50.000 €, Partnerschaft…';

  @override
  String get objectiveDescriptionHint =>
      'Was ändert dieses Ziel in deinem Leben?';

  @override
  String get unit => 'Einheit';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Ziel';

  @override
  String get mustBeAboveZero => 'Muss größer als 0 sein';

  @override
  String get deadline => 'Frist';

  @override
  String get initialValue => 'Anfangswert';

  @override
  String get initialValueHint => 'Optional — erfasse jetzt den Ausgangspunkt.';

  @override
  String get ai => 'KI';

  @override
  String get indicatorsHint =>
      'Handlungen, die das Erreichen deines Ziels unausweichlich machen.';

  @override
  String get noIndicatorsWarning =>
      'Keine Indikatoren — der Plan weiß nicht, was er einplanen soll.';

  @override
  String get stepByStepHint =>
      'Einer nach dem anderen, in dieser Reihenfolge: Der nächste beginnt, wenn der vorherige fertig ist.';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get createGoal => 'Ziel erstellen';

  @override
  String indicatorNumber(Object number) {
    return 'Indikator $number';
  }

  @override
  String get moveStepUp => 'Schritt nach oben';

  @override
  String get moveStepDown => 'Schritt nach unten';

  @override
  String get deleteIndicator => 'Indikator löschen';

  @override
  String get indicatorNameHint => '10.000 Schachaufgaben';

  @override
  String get actionDescription => 'Beschreibung der Handlung';

  @override
  String get actionDescriptionHint => 'Taktikaufgaben auf Lichess lösen';

  @override
  String get indicatorUnitHint => 'Aufgaben, Bücher…';

  @override
  String get total => 'Gesamt';

  @override
  String get invalid => 'Ungültig';

  @override
  String get current => 'Aktuell';

  @override
  String get minutesPerUnit => 'Minuten pro Einheit';

  @override
  String get minutesPerUnitHint => 'z. B. 3 min pro Aufgabe';

  @override
  String get indicatorDeadline => 'Frist des Indikators';

  @override
  String get oncePerDay => 'Einmal am Tag';

  @override
  String get oncePerDayHint =>
      'Höchstens eine Wiederholung pro Tag, für tägliche Gewohnheiten wie 2 l Wasser trinken';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Einführung anzeigen';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountSignedOut =>
      'Optional. Nötig für Premium, damit es auf all deinen Geräten funktioniert.';

  @override
  String get accountSignIn => 'Anmelden';

  @override
  String get accountSignOut => 'Abmelden';

  @override
  String get accountDelete => 'Konto löschen';

  @override
  String get accountDeleteConfirm =>
      'Dein Konto löschen? Ein laufendes Premium-Abo wird gekündigt und dein Konto vom Server entfernt. Deine Pläne bleiben auf diesem Gerät.';

  @override
  String get accountDeleted => 'Konto gelöscht.';

  @override
  String get accountDeleteError =>
      'Das Konto konnte nicht gelöscht werden. Versuch es noch einmal.';

  @override
  String accountSignedInAs(Object email) {
    return 'Angemeldet als $email';
  }

  @override
  String get signInIntro =>
      'Melde dich mit E-Mail und Passwort an. Neu hier? Wähle ein Passwort mit mindestens 8 Zeichen und erstelle dein Konto.';

  @override
  String get signInEmail => 'E-Mail';

  @override
  String get signInSendCode => 'Code senden';

  @override
  String signInCodeSent(Object email) {
    return 'Wir haben einen 6-stelligen Code an $email geschickt. Gib ihn unten ein.';
  }

  @override
  String get signInCode => '6-stelliger Code';

  @override
  String get signInResend => 'Neuen Code senden';

  @override
  String get signInChangeEmail => 'Andere E-Mail verwenden';

  @override
  String get signInErrorEmail => 'Gib eine gültige E-Mail ein.';

  @override
  String get signInErrorCode => 'Der Code ist falsch oder abgelaufen.';

  @override
  String get signInErrorTooSoon =>
      'Warte eine Minute, bevor du einen neuen Code anforderst.';

  @override
  String get signInErrorTooMany =>
      'Zu viele Versuche. Fordere später einen neuen Code an.';

  @override
  String get signInErrorUnavailable =>
      'Die Anmeldung ist gerade nicht verfügbar. Versuch es später noch einmal.';

  @override
  String get signInErrorNetwork =>
      'Der Server ist nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String get signInPassword => 'Passwort';

  @override
  String get signInCreateAccount => 'Konto erstellen';

  @override
  String get signInUseCode => 'Lieber Code per E-Mail schicken';

  @override
  String get signInErrorPassword => 'E-Mail oder Passwort ist falsch.';

  @override
  String get signInErrorPasswordLength =>
      'Das Passwort braucht mindestens 8 Zeichen.';

  @override
  String get signInErrorExists =>
      'Für diese E-Mail gibt es schon ein Konto. Melde dich mit seinem Passwort an.';

  @override
  String get premiumSignInNeeded =>
      'Melde dich an, um Premium zu nutzen: Es bleibt bei deinem Konto, auf all deinen Geräten.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organisiert deinen Tag anhand deiner Ziele, Termine, Routine und Energie. Für deine Pläne nutzt sie KI.';

  @override
  String get howtoWelcomeText =>
      'So funktioniert’s in 3 kurzen Schritten: Schreib deine Ziele auf, trag deine feste Woche ein und füge deine Termine des Jahres hinzu. Dann plant die App jeden Tag für dich.';

  @override
  String get howtoObjectivesTitle => '1. Schreib deine Ziele auf';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Unter „$tab“ schreibst du auf, was du bis wann erreichen willst, zum Beispiel „12 Bücher bis Dezember lesen“. Die App berechnet, wie viel du jeden Tag tun solltest.';
  }

  @override
  String get howtoWeekTitle => '2. Trag deine feste Woche ein';

  @override
  String howtoWeekText(Object tab) {
    return 'Unter „$tab“ trägst du deine feste Woche ein: Arbeit, Uni, Training, Familie … Jeder Tagesplan hält sich an diese Zeiten.';
  }

  @override
  String get howtoEventsTitle => '3. Füge deine Termine des Jahres hinzu';

  @override
  String howtoEventsText(Object tab) {
    return 'Unter „$tab“ fügst du Geburtstage, Prüfungen oder Verlängerungen hinzu. Die App bereitet dich vorher vor und erinnert dich an das, was danach kommt.';
  }

  @override
  String get howtoTodayTitle => 'Dein Plan, jeden Tag';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Unter „$tab“ bekommst du den Tagesplan: Tippe auf „$button“, hak jeden Block ab und pass ihn an, wenn sich etwas ändert.';
  }

  @override
  String get howtoNotifTitle => 'Erinnerungen';

  @override
  String get howtoNotifText =>
      'Erlaube Benachrichtigungen, dann meldet sich die App, wenn ein Block deines Plans beginnt.';

  @override
  String get howtoNotifAllow => 'Benachrichtigungen erlauben';

  @override
  String get howtoNotifAllowed => 'Benachrichtigungen erlaubt.';

  @override
  String get howtoNotifLater =>
      'Du kannst Erinnerungen später in den Einstellungen einschalten.';

  @override
  String get howtoAccountTitle => 'Dein Konto (optional)';

  @override
  String get howtoAccountText =>
      'Du kannst die App ohne Konto nutzen. Für Premium (KI-Pläne und echte Events für deine Ziele) erstellst du ein kostenloses Konto mit Google oder deiner E-Mail.';

  @override
  String get howtoStartSetup => 'Einrichtung starten';

  @override
  String guideStepOf(int n, int total) {
    return 'Schritt $n von $total';
  }

  @override
  String get guideObjectivesTitle => 'Schreib hier deine Ziele auf';

  @override
  String get guideObjectivesText =>
      'Tippe oben auf + und schreib auf, was du bis wann erreichen willst.';

  @override
  String get guideEventsTitle => 'Trag hier deine Termine des Jahres ein';

  @override
  String get guideEventsText =>
      'Tippe oben auf + und füge Geburtstage, Prüfungen oder Verlängerungen hinzu.';

  @override
  String get guideTodayStepTitle => 'Erstelle deinen Tag';

  @override
  String guideTodayStepText(String button) {
    return 'Tippe auf „$button“ und die App erstellt den heutigen Plan aus allem, was du eingerichtet hast.';
  }

  @override
  String get guideTodayTitle => 'Alles bereit!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Das ist „$tab“: Tippe auf „$button“, um den heutigen Plan zu bekommen. Du wirst erinnert, wenn etwas beginnt.';
  }

  @override
  String get guideWaiting =>
      'Füge mindestens einen Eintrag hinzu, um weiterzumachen.';

  @override
  String get guideSkipStep => 'Überspringen';

  @override
  String get guideDone => 'Fertig';

  @override
  String get guideExit => 'Anleitung schließen';

  @override
  String get settingsWakeTime => 'Aufstehzeit';

  @override
  String get settingsBedTime => 'Schlafenszeit';

  @override
  String get settingsPlanFrom => 'Planen ab';

  @override
  String get settingsPlanUntil => 'Planen bis';

  @override
  String get settingsWindowOutsideDay =>
      'Die planbaren Stunden müssen zwischen Aufstehzeit und Schlafenszeit liegen.';

  @override
  String get guideObjectivesWaiting =>
      'Füge ein Ziel mit Frist und Kennzahl hinzu, um fortzufahren.';

  @override
  String get settingsNotifications => 'Erinnerungen';

  @override
  String get settingsNotificationsHint =>
      'Eine Benachrichtigung, wenn ein Block deines Plans beginnt.';

  @override
  String get settingsCalendarSync => 'Kalendersynchronisierung';

  @override
  String get settingsCalendarSyncHint =>
      'Standardmäßig aus. Nutzt die Google-, Apple- oder Outlook-Kalender auf diesem Handy.';

  @override
  String get settingsCalendarRead => 'Meine Kalender lesen';

  @override
  String get settingsCalendarReadHint =>
      'Dein Plan überschneidet sich nie mit deinen Terminen.';

  @override
  String get settingsCalendarWrite =>
      'Plan in einen DuaStella-Kalender schreiben';

  @override
  String get settingsCalendarCleanupTitle => 'DuaStella-Kalender löschen?';

  @override
  String get settingsCalendarCleanupBody =>
      'Der Plan wird nicht mehr dorthin geschrieben. Den DuaStella-Kalender und seine Termine von diesem Handy löschen? Deine anderen Kalender bleiben unverändert.';

  @override
  String get settingsCalendarCleanupKeep => 'Behalten';

  @override
  String get settingsCalendarWriteHint =>
      'Deine anderen Kalender werden nie geändert.';

  @override
  String get settingsCalendarPick => 'Zu prüfende Kalender';

  @override
  String get settingsCalendarNoAccess =>
      'Kein Zugriff auf deine Kalender. Tippe, um ihn zu erlauben.';

  @override
  String get todayExternalEventLabel => 'Kalendertermin';

  @override
  String get blockEventLabel => 'Termin';

  @override
  String get todayExternalEventBusy => 'Belegt';

  @override
  String get settingsCoachMode => 'Sanfter Coach';

  @override
  String get settingsCoachModeHint =>
      'Wenn der Anfang schwerfällt: ein Hinweis 5 Minuten vor jedem Block und ein „Noch dabei?“, wenn er endet.';

  @override
  String get syncKeyTitle => 'Sync-Verschlüsselung';

  @override
  String get syncKeySignedOut =>
      'Melde dich an, um die Ende-zu-Ende-verschlüsselte Synchronisierung zwischen deinen Geräten einzurichten.';

  @override
  String get syncKeyNone =>
      'Deine Daten werden auf diesem Gerät verschlüsselt, bevor sie synchronisiert werden – mit einem Schlüssel, den nur deine Geräte haben. Erstelle den Schlüssel auf deinem ersten Gerät und gib denselben auf den anderen ein.';

  @override
  String get syncKeyCreate => 'Schlüssel erstellen';

  @override
  String get syncKeyEnter => 'Ich habe schon einen Schlüssel';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Schlüssel auf diesem Gerät eingerichtet · Fingerabdruck $fingerprint. Jedes Gerät mit demselben Schlüssel zeigt denselben Fingerabdruck.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Dieses Gerät konnte den Schlüssel nicht sicher speichern. Gib ihn nach einem Neustart der App erneut ein.';

  @override
  String get syncKeyOffline =>
      'Offline. Der Schlüssel bleibt auf diesem Gerät und wird verwendet, sobald du wieder online bist.';

  @override
  String get syncKeyRemove => 'Schlüssel von diesem Gerät entfernen';

  @override
  String get syncKeyRemoveConfirm =>
      'Die Synchronisierung auf diesem Gerät stoppt, bis du den Schlüssel erneut eingibst. Deine Daten hier werden nicht gelöscht.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Das ist dein Wiederherstellungscode. Schreib ihn auf oder speichere ihn in einem Passwortmanager: Du brauchst ihn auf deinen anderen Geräten, und niemand, auch wir nicht, kann ihn wiederherstellen. Du kannst ihn durch eine eigene Passphrase mit mindestens $count Zeichen ersetzen.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Gib den Wiederherstellungscode oder die Passphrase ein, die du auf deinem ersten Gerät erstellt hast.';

  @override
  String get syncKeyField => 'Wiederherstellungscode oder Passphrase';

  @override
  String get syncKeyCopy => 'Kopieren';

  @override
  String get syncKeyCopied => 'Kopiert';

  @override
  String get syncKeySavedCheck => 'Ich habe ihn sicher aufbewahrt';

  @override
  String syncKeyTooShort(Object count) {
    return 'Verwende mindestens $count Zeichen.';
  }

  @override
  String get syncKeyDeriving => 'Schlüssel wird erstellt…';

  @override
  String get syncKeyError =>
      'Der Schlüssel konnte nicht erstellt werden. Versuch es noch einmal.';

  @override
  String get syncTitle => 'Synchronisierung';

  @override
  String get syncSwitchHint =>
      'Verschlüssle deine Pläne, Ziele, Termine und Einstellungen auf diesem Gerät und synchronisiere sie mit deinen anderen Geräten.';

  @override
  String get syncNever => 'Noch nicht synchronisiert';

  @override
  String syncLastSync(Object time) {
    return 'Zuletzt synchronisiert: $time';
  }

  @override
  String get syncSyncing => 'Wird synchronisiert…';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String syncPending(Object count) {
    return 'Noch zu sendende Änderungen: $count';
  }

  @override
  String get syncSignedOut =>
      'Melde dich an, um zwischen deinen Geräten zu synchronisieren.';

  @override
  String get syncNeedsKey =>
      'Richte unten den Sync-Schlüssel ein, um mit der Synchronisierung zu beginnen.';

  @override
  String get syncOffline =>
      'Offline. Deine Änderungen sind auf diesem Gerät gespeichert und werden gesendet, sobald du wieder online bist.';

  @override
  String syncWrongKey(Object count) {
    return 'Änderungen von einem anderen Gerät, die nicht entschlüsselt werden konnten: $count. Prüfe, ob alle Geräte denselben Schlüssel-Fingerabdruck zeigen.';
  }

  @override
  String get syncStorageFull => 'Der Sync-Speicher deines Kontos ist voll.';

  @override
  String get syncServerError =>
      'Synchronisierung fehlgeschlagen. Sie wird gleich erneut versucht.';

  @override
  String get privacyHeadline => 'Deine Daten gehören dir';

  @override
  String get privacyOfflineTitle => 'Funktioniert offline';

  @override
  String get privacyOfflineText =>
      'Die ganze App läuft auf deinem Gerät. Plane deinen Tag, bearbeite Ziele und erhalte Erinnerungen ohne Verbindung; Änderungen werden synchronisiert, sobald du wieder online bist.';

  @override
  String get privacySyncTitle => 'Synchronisiert privat';

  @override
  String get privacySyncText =>
      'Handy, Computer und Browser teilen dieselben Pläne, Ende-zu-Ende-verschlüsselt mit einem Schlüssel, den nur deine Geräte haben. Unser Server speichert Daten, die er nicht lesen kann.';

  @override
  String get privacyKeyTitle => 'Dein KI-Schlüssel verlässt nie dein Gerät';

  @override
  String get privacyKeyText =>
      'Nutze deinen eigenen KI-Schlüssel: Er liegt im sicheren Speicher deines Geräts und geht nur an deinen KI-Anbieter, nie an unseren Server und nie in die Synchronisierung.';

  @override
  String get signInTitle => 'Anmelden oder Konto erstellen';

  @override
  String get signInAccountIntro =>
      'Konto erstellen und anmelden ist derselbe Schritt: Beim ersten Mal wird dein Konto erstellt. Deine Pläne bleiben auf diesem Handy.';

  @override
  String get signInWithGoogle => 'Weiter mit Google';

  @override
  String get signInOr => 'oder';

  @override
  String get signInWithEmail => 'Weiter mit E-Mail';

  @override
  String get notifChannelName => 'Plan-Erinnerungen';

  @override
  String get notifChannelDescription =>
      'Eine Benachrichtigung, wenn ein Block deines Tagesplans beginnt.';

  @override
  String get notifDefaultTitle => 'Zeit für deinen nächsten Block';

  @override
  String notifBody(Object start, Object end) {
    return 'Jetzt: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Beginnt in 5 Min.: $task';
  }

  @override
  String get notifStillOnItTitle => 'Noch dabei?';

  @override
  String get notifActionDone => 'Erledigt';

  @override
  String get notifActionMoveLater => 'Auf später verschieben';

  @override
  String get progressAndDate => 'Fortschritt und Datum';

  @override
  String get planLoadError =>
      'Der Plan konnte nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get pickDay => 'Tag wählen';

  @override
  String get blockStateSaveError =>
      'Der Status des Blocks konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get indicatorProgressSaveError =>
      'Der Fortschritt des Indikators konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get dataLoadError =>
      'Daten konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get generatePlanToday => 'Plan für heute erstellen';

  @override
  String generatePlanForDate(Object date) {
    return 'Plan für $date erstellen';
  }

  @override
  String get activationLevel => 'Aktivierungsstufe';

  @override
  String get noWeekTemplate => 'Keine Wochenvorlage';

  @override
  String get restrictionsToday => 'Einschränkungen für heute (optional)';

  @override
  String restrictionsForDate(Object date) {
    return 'Einschränkungen für $date (optional)';
  }

  @override
  String get restrictionsHint =>
      'Z. B.: Keine Besprechungen vor 10… (liest die KI)';

  @override
  String get generatePlan => 'Plan erstellen';

  @override
  String get startOverTitle => 'Neu beginnen?';

  @override
  String get startOverBody => 'Der aktuelle Plan wird ersetzt.';

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get noPlanToday => 'Kein Plan für heute';

  @override
  String noPlanForDate(Object date) {
    return 'Kein Plan für $date';
  }

  @override
  String get noPlanHint =>
      'Erstelle einen persönlichen Plan,\num in den Tag zu starten.';

  @override
  String get generating => 'Wird erstellt…';

  @override
  String get generateMyPlanToday => 'Meinen Plan für heute erstellen';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Meinen Plan für $date erstellen';
  }

  @override
  String timeRemaining(Object time) {
    return 'Noch $time vom Plan';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done von $total Blöcken',
      one: '$done von $total Block',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Passt heute nicht';

  @override
  String get addError => 'Hinzufügen fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get onlyTodayBlocks => 'Du kannst nur Blöcke von heute abhaken.';

  @override
  String get howThisScheduleWasMade => 'So entstand dieser Zeitplan';

  @override
  String get adjusting => 'Wird angepasst…';

  @override
  String get adjustPlan => 'Plan anpassen';

  @override
  String get adjustHint =>
      'Z. B.: Sport auf den Nachmittag legen, ein Nickerchen einbauen…';

  @override
  String get applyAdjustment => 'Anpassung anwenden';

  @override
  String get startOver => 'Neu beginnen';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Ein Block überschnitt sich mit dem festen Termin („$description“, $time) und wurde entfernt.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Ein fester Termin („$description“, $time) wurde von der KI verschoben, gekürzt oder entfernt; er wurde automatisch wiederhergestellt.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Dein Zeitplan ist heute voll: Finde eine Lücke für „$name“ ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Blöcke, die zu keinem deiner Indikatoren gehörten, wurden entfernt.',
      one:
          '$count Block, der zu keinem deiner Indikatoren gehörte, wurde entfernt.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Für $provider ist kein API-Schlüssel hinterlegt. Füge ihn in den Einstellungen hinzu, um Pläne mit KI zu erstellen.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Die KI hat eine Antwort in einem unerwarteten Format geliefert. Bitte versuche es erneut.';

  @override
  String errorAiService(Object code) {
    return 'Der KI-Dienst hat einen Fehler gemeldet (Code $code). Bitte versuche es in ein paar Minuten erneut.';
  }

  @override
  String get errorAiUnreadable =>
      'Die Antwort der KI konnte nicht verstanden werden. Bitte versuche es erneut.';

  @override
  String get errorAiTimeout =>
      'Die Anfrage an die KI hat zu lange gedauert. Bitte versuche es erneut.';

  @override
  String get errorAiConnection =>
      'Keine Verbindung zum KI-Dienst. Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get errorUnexpected =>
      'Ein unerwarteter Fehler ist aufgetreten. Bitte versuche es erneut.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktivierungsstufe wegen eines bevorstehenden Termins auf „$level“ erhöht.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Die Indikatoren brauchen heute $needed min, verfügbar sind nur $available min; es fehlen $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontextwechsel: $count (maximal $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktive Zeit ($active min) unter dem Minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktive Zeit ($active min) über dem Maximum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Zeitplan in der App erstellt, ohne KI: zuerst deine festen Termine und Ereignisse; dann jedes Ziel in einem durchgehenden Block, das am weitesten zurückliegende zuerst';

  @override
  String localPlanPeak(Object time) {
    return ', Kopfarbeit in deinem Energiehoch ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' und Sport in deinem Energietief ($time)';
  }

  @override
  String get templateAiButton => 'Meinen Zeitplan schreiben';

  @override
  String get templateAiTitle => 'Beschreibe deinen festen Zeitplan';

  @override
  String get templateAiHint =>
      'Z. B.: Arbeit 8:00–17:00 Montag bis Freitag, Fitness Dienstag und Donnerstag 19:00–20:30';

  @override
  String get templateAiCreate => 'Blöcke erstellen';

  @override
  String templateAiAdded(int count) {
    return 'Hinzugefügte Blöcke: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Wegen Überschneidung nicht hinzugefügt: $count';
  }

  @override
  String get templateAiNone =>
      'Kein Zeitplan gefunden. Versuche es mit Tagen und Uhrzeiten.';

  @override
  String get templateAiOrImage =>
      'Oder füge ein Foto oder einen Screenshot deines Zeitplans hinzu.';

  @override
  String get templateAiGallery => 'Galerie';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Bild hinzugefügt';

  @override
  String get templateAiImageRemove => 'Bild entfernen';

  @override
  String get eventsSearchPremiumOnly =>
      'Für diese Funktion brauchst du Premium. Premium findet echte Veranstaltungen in deiner Nähe, die zu deinen Zielen passen.';

  @override
  String get eventsSearchSeePremium => 'Premium ansehen';

  @override
  String get eventsPremiumTeaserTitle => 'Events für deine Ziele';

  @override
  String get eventsPremiumTeaserText =>
      'Mit Premium erfährst du von allen echten Events zu deinen Zielen (Turniere, Sprachtandems, Volksläufe…) in deiner Nähe oder online, mit Datum und Link, und fügst sie mit einem Tippen zu deinem Plan hinzu.';

  @override
  String get aiChoiceTitle => 'Welche KI möchtest du nutzen?';

  @override
  String get aiChoiceText =>
      'Du kannst sie jederzeit unter Einstellungen → KI ändern.';

  @override
  String get aiModeDuaStella => 'DuaStella-KI';

  @override
  String get aiModeDuaStellaText =>
      'Nichts einzurichten: Die KI läuft über unseren Server. Braucht ein Konto und Premium.';

  @override
  String get aiModeOwnKey => 'Eigener Schlüssel';

  @override
  String get aiModeOwnKeyText =>
      'Füge deinen Anthropic- oder OpenAI-Schlüssel ein. Du bezahlst ihn, und er wird nur auf diesem Handy gespeichert.';

  @override
  String get aiModeLater => 'Später';

  @override
  String get aiModeLaterText =>
      'Die App funktioniert auch ohne KI, mit Plänen nach Regeln. Du kannst das unter Einstellungen → KI ändern.';

  @override
  String get aiKeyCheck => 'Prüfen und speichern';

  @override
  String get aiKeyChecking => 'Wird geprüft…';

  @override
  String get aiKeyValid => 'Der Schlüssel funktioniert und ist gespeichert';

  @override
  String get aiKeyInvalid =>
      'Dieser Schlüssel funktioniert nicht. Prüfe ihn und versuche es erneut.';

  @override
  String get errorAiOff =>
      'Keine KI gewählt. Wähle eine unter Einstellungen → KI, um das zu nutzen.';

  @override
  String get errorAiNeedsAccount =>
      'Die DuaStella-KI braucht ein Konto. Melde dich in den Einstellungen an.';

  @override
  String get errorAiNeedsPremium =>
      'Die DuaStella-KI ist Teil von Premium. Hol dir Premium oder nutze deinen eigenen Schlüssel unter Einstellungen → KI.';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get planFree => 'Kostenlos';

  @override
  String get planFreeDetail =>
      'Ziele, Routinen, Jahrestermine, Tagespläne und Erinnerungen, für immer kostenlos. Pläne nach Regeln oder mit deinem eigenen Schlüssel.';

  @override
  String get onboardingAccountRequiredTitle => 'Dein Konto';

  @override
  String get onboardingAccountRequiredText =>
      'Die DuaStella-KI läuft über unseren Server und braucht deshalb ein Konto. Melde dich mit Google oder deiner E-Mail an.';

  @override
  String get onboardingPlansTitle => 'Wähle deinen Plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'Die DuaStella-KI braucht Premium. Wähle eine andere KI-Option.';

  @override
  String get onboardingSignInTitle => 'Erstelle dein Konto';

  @override
  String get onboardingSignInText =>
      'Melde dich an, um zu starten. Dein erstes KI-Beispiel geht auf uns.';

  @override
  String get demoTitle => 'Welches Ziel hast du?';

  @override
  String get demoText =>
      'Egal was: groß, klein oder ein bisschen verrückt. Schreib es auf und sieh, wie DuaStella es wahr machen würde.';

  @override
  String get demoHint => 'z. B. Vor dem Sommer Italienisch sprechen';

  @override
  String get demoButton => 'Zeig es mir';

  @override
  String get demoLoading => 'Dein Ziel wird geplant…';

  @override
  String demoBy(String date) {
    return 'Bis $date';
  }

  @override
  String get demoMetricsTitle => 'Umsetzbare Kennzahlen';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · je $minutes Min.';
  }

  @override
  String get demoStepsTitle => 'Etappen';

  @override
  String get demoSavedForLater =>
      'Wenn du deine Ziele einrichtest, ist dieses schon zum Speichern bereit.';

  @override
  String get demoUsed => 'Du hast dein kostenloses Beispiel schon genutzt.';

  @override
  String get demoError =>
      'Wir konnten dein Beispiel nicht erstellen. Versuch es noch einmal oder formuliere dein Ziel anders.';

  @override
  String get demoSkip => 'Überspringen';

  @override
  String get starterTitle => 'Mit einer Vorlage starten';

  @override
  String get starterHint =>
      'Ein Tipp füllt alles aus. Ändere, was du willst, und speichere.';

  @override
  String get starterHoursApplied =>
      'Ausgefüllt. Prüfe die Zeiten und speichere.';

  @override
  String get starterStudent => 'Studium';

  @override
  String get starterOffice => 'Büro 9–17';

  @override
  String get starterShift => 'Schichtarbeit (6–14)';

  @override
  String get starterFreelancer => 'Freiberuflich';

  @override
  String get starterBlockClasses => 'Unterricht';

  @override
  String get starterBlockShift => 'Schicht';

  @override
  String get starterObjLanguage => 'Eine Sprache lernen';

  @override
  String get starterObjRun => '10 km laufen';

  @override
  String get starterObjExam => 'Eine Prüfung bestehen';

  @override
  String get starterObjReading => '6 Bücher lesen';

  @override
  String get starterMetricLessons => 'Sprachstunden';

  @override
  String get starterMetricRuns => 'Trainingsläufe';

  @override
  String get starterMetricStudy => 'Lerneinheiten';

  @override
  String get starterMetricReading => 'Leseeinheiten';

  @override
  String get starterUnitLessons => 'Stunden';

  @override
  String get starterUnitRuns => 'Läufe';

  @override
  String get starterUnitSessions => 'Einheiten';

  @override
  String get starterUnitBooks => 'Bücher';

  @override
  String get guideFreeTimeTotal => 'pro Woche für deine Ziele';

  @override
  String get guideFitTitle => 'Passen deine Ziele hinein?';

  @override
  String get guideFitFits =>
      'Sie passen. Deine Pläne verteilen die Arbeit auf deine freie Zeit.';

  @override
  String get guideFitTight =>
      'Es wird knapp. Es geht, aber mit wenig Spielraum: jeder verlorene Tag zählt.';

  @override
  String get guideFitNoFit =>
      'So passen sie nicht. Verschiebe eine Frist, senke ein Ziel oder entferne ein Ziel.';

  @override
  String get guideFitReview => 'Ziele prüfen';

  @override
  String get guideContinueAnyway => 'Trotzdem weiter';

  @override
  String get demoUnavailable =>
      'Das KI-Beispiel ist gerade nicht verfügbar. Tippe auf Überspringen, um weiterzumachen: Deine Ziele kannst du später anlegen.';

  @override
  String get demoBusy =>
      'Die KI ist gerade ausgelastet. Versuche es in einer Minute erneut oder tippe auf Überspringen.';

  @override
  String get demoLoadingProfile =>
      'Ich stelle mir jemanden vor, der es schon geschafft hat…';

  @override
  String get demoLoadingActions =>
      'Ich mache daraus Aktionen, die du wiederholen und messen kannst…';

  @override
  String get demoLoadingSteps => 'Ich bringe die Schritte in Reihenfolge…';

  @override
  String get introHoursTitle => 'Wann beginnt und endet dein Tag?';

  @override
  String get introHoursText =>
      'Tippe, um einzustellen, wann du aufstehst und wann du schlafen gehst.';

  @override
  String get introHoursAwake => 'wach pro Tag';

  @override
  String get introHoursNote =>
      'Deine Pläne beginnen 30 Minuten nach dem Aufstehen und enden 30 Minuten vor dem Schlafengehen. Feinjustieren kannst du das in den Einstellungen.';

  @override
  String get introHoursTooShort =>
      'Lass mindestens 2 Stunden zwischen Aufstehen und Schlafengehen.';

  @override
  String get introWeekTitle => 'Wie sieht deine normale Woche aus?';

  @override
  String introWeekText(String tab) {
    return 'Wähle die, die deiner am nächsten kommt. Jeden Block kannst du später in „$tab“ ändern.';
  }

  @override
  String get introWeekExisting =>
      'Du hast schon eine feste Woche. Du kannst ihre Blöcke hier oder später anpassen.';

  @override
  String get introWeekAdjust => 'Blöcke anpassen';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal“ braucht etwa $time pro Woche.';
  }

  @override
  String get introGoalFits => 'Es passt, mit Luft nach oben.';

  @override
  String get introGoalTight =>
      'Es passt, aber knapp: jeder verlorene Tag zählt.';

  @override
  String get introGoalNoFit =>
      'So passt es nicht. Beim Speichern kannst du die Frist verschieben oder das Ziel senken.';

  @override
  String get aiRecommended => 'Empfohlen';

  @override
  String get recapTitle => 'Dein Fortschritt von gestern';

  @override
  String get recapIntro =>
      'Das hast du gestern geschafft und so viel näher bist du dadurch:';

  @override
  String recapReps(String done, String progress) {
    return '$done gestern · jetzt $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · Ziel $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % näher am Ziel';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % näher am Ziel dieses Indikators';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Ziel · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Los geht\'s';

  @override
  String get catchUpTitle => 'Nachtragen';

  @override
  String get catchUpIntro =>
      'Wie liefen diese Blöcke der letzten Tage? Dein Fortschritt wird korrigiert, bevor heute geplant wird.';

  @override
  String get catchUpDone => 'Erledigt';

  @override
  String get catchUpPart => 'Teilweise';

  @override
  String get catchUpSkipped => 'Ausgelassen';

  @override
  String catchUpReps(String count) {
    return '$count Wiederholungen geplant';
  }

  @override
  String get catchUpRepsDone => 'Erledigte Wiederholungen';

  @override
  String get catchUpContinue => 'Heute planen';

  @override
  String get reviewChip => 'Indikatoren erledigt · wie lief es?';

  @override
  String get reviewAchievedChip => 'Erreicht';

  @override
  String get reviewMissedChip => 'Nicht erreicht';

  @override
  String get reviewTitle => 'Alle Indikatoren erledigt 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Hast du „$goal“ erreicht?';
  }

  @override
  String get reviewYes => 'Ja, erreicht';

  @override
  String get reviewNo => 'Nicht ganz';

  @override
  String get reviewWhatWrong => 'Was ist schiefgelaufen?';

  @override
  String get reviewWhatWrongHint =>
      'Z. B. ich habe alle Lektionen gemacht, kann aber noch kein Gespräch führen';

  @override
  String get reviewNewWithAi => 'Neues Ziel mit KI';

  @override
  String get reviewRetry => 'Selbst neu versuchen';

  @override
  String get reviewJustSave => 'Nur speichern';

  @override
  String get reviewCongrats => 'Glückwunsch! Ziel erreicht.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mein Ziel war „$goal“. Ich habe alle Indikatoren erledigt, es aber nicht erreicht. Was schiefging: $note. Erstelle mir ein neues Ziel, das das behebt.';
  }

  @override
  String get getsFasterWithPractice => 'Wird mit Übung schneller';

  @override
  String get getsFasterWithPracticeHint =>
      'Jede Wiederholung dauert etwas kürzer als die vorige (bis zur Hälfte), so passen mehr in einen Tag';

  @override
  String get eventsLocationAsk =>
      'Wo sollen wir nach Veranstaltungen suchen? Wir nutzen das nur für die Veranstaltungssuche; ändern kannst du es in den Einstellungen.';

  @override
  String get eventsUseMyLocation => 'Meinen Standort verwenden';

  @override
  String get eventsLocationFailed =>
      'Standort konnte nicht ermittelt werden. Gib stattdessen deine Stadt ein.';

  @override
  String get eventsSearching =>
      'Suche im Web nach Veranstaltungen für deine Ziele… das kann bis zu einer Minute dauern.';

  @override
  String get settingsGroupDay => 'Dein Tag';

  @override
  String get settingsGroupNotifications => 'Benachrichtigungen';

  @override
  String get settingsGroupCalendar => 'Kalender & Veranstaltungen';

  @override
  String get settingsGroupAccount => 'Konto & Synchronisierung';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Events finden';

  @override
  String get eventFinderSearch => 'Suchen';

  @override
  String get eventFinderAllGoals => 'Alle Ziele';

  @override
  String get eventFinderWhen => 'Wann';

  @override
  String get eventFinderWhere => 'Wo';

  @override
  String get eventFinderAnyDay => 'Jeder Tag';

  @override
  String get eventFinderWeekdays => 'Wochentage';

  @override
  String get eventFinderPeriod => 'Daten';

  @override
  String get eventFinderThisWeekend => 'Dieses Wochenende';

  @override
  String get eventFinderNext2Weeks => 'Nächste 2 Wochen';

  @override
  String get eventFinderThisMonth => 'Dieser Monat';

  @override
  String get eventFinderNext3Months => 'Nächste 3 Monate';

  @override
  String get eventFinderDistance => 'Entfernung';

  @override
  String get eventFinderAnyDistance => 'Beliebige Entfernung';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Liste';

  @override
  String get eventFinderMap => 'Karte';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Wähle wann, wo und welche Ziele, dann tippe auf Suchen.';

  @override
  String get eventFinderNoMatch => 'Keine Events passen zu diesen Filtern.';

  @override
  String eventFinderAway(int km) {
    return '$km km entfernt';
  }

  @override
  String get eventFinderApply => 'Übernehmen';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online oder nicht auf der Karte: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Noch keine Events für dieses Ziel. Tippe auf Suchen, um welche zu finden.';

  @override
  String get eventFinderSeeAll => 'Alle ansehen';

  @override
  String get generateMonth => 'Monat erstellen';

  @override
  String generateMonthTitle(String month) {
    return '$month planen';
  }

  @override
  String get generateMonthIntro =>
      'Jeder Tag von heute bis Monatsende wird wie ein einzelner Tag geplant: deine Stunden, die fälligen Wiederholungen, Termine und deine Wochenvorlage. Jeder Tag berücksichtigt die Wiederholungen der Tage davor.';

  @override
  String get generateMonthKeepExisting => 'Bereits geplante Tage behalten';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Plane Tag $done von $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Geplante Tage: $count';
  }

  @override
  String get generateMonthNothing =>
      'Jeder Tag dieses Monats hatte schon einen Plan.';

  @override
  String get settingsWhatsNew => 'Neuigkeiten';

  @override
  String get changelogLoadError =>
      'Die Neuigkeiten konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get changelogViewOnWebsite => 'Auf der Website ansehen';

  @override
  String get settingsFeedback => 'Feedback senden / Problem melden';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Nachricht';

  @override
  String get feedbackMessageRequired => 'Bitte schreibe eine Nachricht.';

  @override
  String get feedbackEmail => 'E-Mail für eine Antwort (optional)';

  @override
  String get feedbackSend => 'Senden';

  @override
  String get feedbackSent => 'Danke! Deine Nachricht wurde gesendet.';

  @override
  String get feedbackSendError =>
      'Deine Nachricht konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get feedbackAttachSettings =>
      'Meine Planeinstellungen anhängen (anonymisiert)';

  @override
  String get feedbackAttachedPreview => 'Wird mit deiner Nachricht gesendet:';

  @override
  String get eventAiButton => 'Mein Ereignis beschreiben';

  @override
  String get eventAiTitle => 'Beschreibe dein Ereignis';

  @override
  String get eventAiHint =>
      'Z. B. Stadtmarathon am 15. März um 9:00, ich brauche einen Monat Vorbereitung. Zahnarzt nächsten Freitag um 17:00.';

  @override
  String get eventAiFilled => 'Ausgefüllt. Prüfe es und speichere.';

  @override
  String get eventAiNoDate =>
      'Ausgefüllt, aber ohne Datum: Wähle eines und speichere.';

  @override
  String get eventAiNone =>
      'Kein Ereignis gefunden. Versuche es mit einem Namen und einem Datum.';

  @override
  String get eventAiManyTitle => 'Diese Ereignisse hinzufügen?';

  @override
  String eventAiAdded(int count) {
    return 'Ereignisse hinzugefügt: $count';
  }

  @override
  String get eventAiChooseDate => 'Wähle ein Datum';

  @override
  String get eventAiManual => 'Manuell ausfüllen';

  @override
  String get eventAiOneTitle => 'Dieses Ereignis hinzufügen?';

  @override
  String get eventAiEdit => 'Bearbeiten';

  @override
  String get catchUpAllDone => 'Alle erledigt';

  @override
  String get catchUpAllSkipped => 'Alle ausgelassen';

  @override
  String get indicatorWhen => 'Wann';

  @override
  String get indicatorWhenHint => 'Der Plan legt es nur in diese Stunden.';

  @override
  String get whenAnyTime => 'Jederzeit';

  @override
  String get whenMorning => 'Morgens';

  @override
  String get whenAfternoon => 'Nachmittags';

  @override
  String get whenEvening => 'Abends';

  @override
  String get whenCustom => 'Eigene Uhrzeiten';

  @override
  String get indicatorWhenTooShort =>
      'Diese Zeitspanne ist kürzer als eine Wiederholung.';

  @override
  String get indicatorPriority => 'Priorität in diesem Ziel';

  @override
  String get indicatorPriorityHint =>
      'Kommt vor den anderen Indikatoren dieses Ziels und nutzt zuerst dessen freie Zeit. Andere Ziele ändern sich nicht.';

  @override
  String get settingsSameDay => 'Jeden Tag gleich';

  @override
  String get settingsSameDayHint =>
      'Neue Pläne behalten jeden Indikator zur selben Zeit wie an deinem letzten ähnlichen Tag. Ist einer fertig, tritt ein anderer des Ziels an seine Stelle.';

  @override
  String get settingsTheme => 'Darstellung';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsContactHint =>
      'Funktioniert etwas nicht, oder hast du eine Idee? Ich lese jede Nachricht.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Lieber per E-Mail? Schreib an $email';
  }

  @override
  String get feedbackSendByEmail => 'Stattdessen per E-Mail senden';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Keine E-Mail-App gefunden. Die Adresse $email wurde kopiert.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: Feedback';

  @override
  String get goalTreeTitle => 'Zielbaum';

  @override
  String get goalTreeOpen => 'Zielbaum ansehen';

  @override
  String get goalTreeOpenHint =>
      'Wohin du gehst und was du schon erreicht hast';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Erreicht';

  @override
  String get goalTreeHere => 'Du bist hier';

  @override
  String get goalTreeAhead => 'Als Nächstes';

  @override
  String get goalTreeLocked => 'Kommt nach dem aktuellen Schritt';

  @override
  String goalTreeIndicator(String name) {
    return 'Indikator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done von $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Noch $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % des Weges';
  }

  @override
  String get goalTreeHint =>
      'Ziehen zum Bewegen, zwei Finger zum Zoomen. Tippe auf einen Schritt, um ihn zu sehen.';

  @override
  String get goalTreeRecenter => 'Zu deiner Position';

  @override
  String get goalTreeShowAll => 'Ganzen Baum zeigen';

  @override
  String get goalTreeNoPath =>
      'Einige Indikatoren haben noch keinen Weg, daher zeigt ihr Ast nur den Indikator.';

  @override
  String get goalTreeNoJoins =>
      'Deine Indikatoren laufen noch nicht zusammen, daher führt jede Wurzel direkt zum Ziel.';

  @override
  String get goalTreeGenerate => 'Weg erstellen';

  @override
  String get goalTreeGenerated => 'Weg erstellt';

  @override
  String get goalTreeRegenerate => 'Weg neu erstellen';

  @override
  String get goalTreeFixHint => 'Passt dieser Teil zu dir?';

  @override
  String get goalTreeAlreadyDone => 'Schon erledigt';

  @override
  String get goalTreeTooVague => 'Zu vage, aufteilen';

  @override
  String get goalTreeNotForMe => 'Nichts für mich, anderer Weg';

  @override
  String get goalTreeUpdated => 'Baum aktualisiert';

  @override
  String get goalTreeRebuildTitle => 'Ziel neu aufteilen?';

  @override
  String get goalTreeRebuildBody =>
      'Die KI erstellt den Baum neu, so einfach wie möglich, und seine Teile ersetzen die Indikatoren dieses Ziels. Erfasster Fortschritt geht verloren.';

  @override
  String get planGoalsChanged =>
      'Deine Ziele haben sich geändert, seit dieser Plan gemacht wurde. Einige Blöcke gehören zu Schritten, die es nicht mehr gibt.';

  @override
  String get planGoalsChangedRemake => 'Heutigen Plan neu machen';

  @override
  String indicatorBy(String date) {
    return 'bis $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % im Rückstand';
  }
}
