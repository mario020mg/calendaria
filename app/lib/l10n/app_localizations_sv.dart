// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Något gick fel. Försök igen.';

  @override
  String get offlineBadge =>
      'Offline · dina data är sparade på den här enheten';

  @override
  String get activationRecovery => 'Återhämtningsdag';

  @override
  String get activationSoft => 'Lugnt tempo';

  @override
  String get activationNormal => 'Normal dag';

  @override
  String get activationIntense => 'Intensiv dag';

  @override
  String get activationSprint => 'Sprintläge';

  @override
  String get actionWork => 'Arbete';

  @override
  String get actionMeeting => 'Möte';

  @override
  String get actionExercise => 'Träning';

  @override
  String get actionMeal => 'Måltid';

  @override
  String get actionLearning => 'Lärande';

  @override
  String get actionAdmin => 'Administration';

  @override
  String get actionCreative => 'Kreativt';

  @override
  String get actionRest => 'Vila';

  @override
  String get actionFree => 'Ledigt';

  @override
  String get actionCommute => 'Resa';

  @override
  String get actionPersonal => 'Personligt';

  @override
  String get slotMorning => 'Hela förmiddagen';

  @override
  String get slotAfternoon => 'Hela eftermiddagen';

  @override
  String get slotEvening => 'Hela kvällen';

  @override
  String get slotAllDay => 'Hela dagen';

  @override
  String get navToday => 'Idag';

  @override
  String get navObjectives => 'Mål';

  @override
  String get navEvents => 'Händelser';

  @override
  String get navWeek => 'Vecka';

  @override
  String get navSettings => 'Inställningar';

  @override
  String get discardChangesTitle => 'Förkasta ändringar?';

  @override
  String get discardChangesBody => 'Osparade ändringar går förlorade.';

  @override
  String get cancel => 'Avbryt';

  @override
  String get discard => 'Förkasta';

  @override
  String get difficultyEasy => 'Lätt';

  @override
  String get difficultyModerate => 'Måttlig';

  @override
  String get difficultyHard => 'Svår';

  @override
  String get difficultyVeryHard => 'Mycket svår';

  @override
  String get difficultyUnreachable => 'Ouppnåelig';

  @override
  String get difficultyTitle => 'Svårighet';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indikatorer har passerat sin deadline utan att bli klara.',
      one: '$count indikator har passerat sin deadline utan att bli klar.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Du har ingen fri tid kvar före $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Fram till $date behöver du $pct % av din fria tid: det får inte plats.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Fram till $date använder du $pct % av din fria tid.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count händelser före dina deadlines',
      one: '$count händelse före dina deadlines',
      zero: 'Inga händelser före dina deadlines',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count händelser före dina deadlines ($time reserverat)',
      one: '$count händelse före dina deadlines ($time reserverat)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Du behöver $time per dag';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Du har $time fritt per dag efter ditt fasta schema';
  }

  @override
  String perDay(Object amount) {
    return '$amount/dag';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/dag²';
  }

  @override
  String get ofGoal => 'av målet';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Framstegstakt: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Framstegsacceleration: $value';
  }

  @override
  String get requiredLabel => 'Krävs:';

  @override
  String get onTrack => 'I fas';

  @override
  String get behind => 'Efter';

  @override
  String get breakdownTitle => 'Dagens plan';

  @override
  String breakdownShort(Object time) {
    return '$time saknas · det mest brådskande först';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Du behöver $needed av $free fritt';
  }

  @override
  String get breakdownStepTime => 'Tillgänglig tid';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time aktivt';
  }

  @override
  String get breakdownStepReps => 'Dagens repetitioner';

  @override
  String get breakdownNothingDue => 'Inget att göra idag';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining kvar, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Tid som behövs';

  @override
  String breakdownTotal(Object time) {
    return 'Totalt: $time';
  }

  @override
  String get breakdownStepEvents => 'Händelser';

  @override
  String get breakdownNoEvents => 'Inga idag';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reserverat';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: ingen längd, du hittar tiden';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Förbered $name (om $count dagar)',
      one: 'Förbered $name (om $count dag)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Väntande åtgärder för $name';
  }

  @override
  String get breakdownStepFixed => 'Fast schema';

  @override
  String get breakdownNoFixed => 'Inget fast schema';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'skulle vara klar $date';
  }

  @override
  String get breakdownDeadlineToday => 'klar idag';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'till $date, $count dagar',
      one: 'till $date, $count dag',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Fritt för indikatorer';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time händelser';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fast';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Inte tillräckligt med tid: $time saknas, det mest brådskande går först';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Allt får plats, $time över';
  }

  @override
  String get blockMarkDone => 'Markera som klar';

  @override
  String get blockMoveLater => 'Flytta senare';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Flytta \"$label\" senare';
  }

  @override
  String get blockSkip => 'Hoppa över detta block';

  @override
  String blockSkipRequest(Object label) {
    return 'Ta bort blocket \"$label\" och fyll luckan';
  }

  @override
  String get templatesLoadError =>
      'Det gick inte att läsa in veckomallarna. Försök igen.';

  @override
  String get templatesTitle => 'Veckomall';

  @override
  String get templatesSubtitle => 'Din referensvecka';

  @override
  String get templatesNew => 'Ny veckomall';

  @override
  String get templatesEmpty => 'Inga veckomallar.';

  @override
  String get templatesEmptyHint =>
      'Markera dina fasta åtaganden; dagsplanen överlappar dem aldrig.';

  @override
  String get objectivesLoadError =>
      'Det gick inte att läsa in målen. Försök igen.';

  @override
  String get objectivesCreateWithAi => 'Skapa med AI';

  @override
  String get objectivesNew => 'Nytt mål';

  @override
  String get objectivesEmpty => 'Inga mål än.';

  @override
  String get objectivesEmptyHint => 'Sätt ett mätbart mål med en deadline.';

  @override
  String get objectivesWriteSeveralWithAi => 'Skriv flera med AI';

  @override
  String get planMonthly => 'Månadsvis';

  @override
  String get planMonthlyPrice => '4,99 € / månad';

  @override
  String get planMonthlyDetail => 'Avsluta när du vill.';

  @override
  String get planYearly => 'Årsvis';

  @override
  String get planYearlyPrice => '39,99 € / år';

  @override
  String get planYearlyDetail => 'Motsvarar 3,33 € i månaden.';

  @override
  String get planYearlyBadge => 'Spara 33 %';

  @override
  String get planLifetime => 'Livstid';

  @override
  String get planLifetimePrice => '99,99 € en gång';

  @override
  String get planLifetimeDetail => 'En betalning, inga förnyelser.';

  @override
  String get premiumBenefit1 => 'Obegränsade dagsplaner med AI';

  @override
  String get premiumBenefit2 => 'Förslag när ett mål halkar efter';

  @override
  String get premiumFreePromise =>
      'All planering och alla påminnelser förblir gratis för alltid. Premium täcker bara DuaStellas hostade AI.';

  @override
  String get premiumActivated => 'Premium aktiverat! Tack.';

  @override
  String get premiumNoPaymentYet =>
      'Ingen betalning hittades än. Om du nyss betalade, vänta några sekunder.';

  @override
  String get premiumCheckFailed =>
      'Det gick inte att kontrollera prenumerationen. Kontrollera din anslutning.';

  @override
  String get premiumCompleteInBrowser =>
      'Slutför betalningen i webbläsaren och kom tillbaka till appen för att aktivera den.';

  @override
  String get premiumLinkCopied =>
      'Det gick inte att öppna webbläsaren. Betalningslänken kopierades till urklipp.';

  @override
  String get premiumPaymentFailed =>
      'Det gick inte att slutföra betalningen. Försök igen.';

  @override
  String get premiumPending =>
      'Google Play väntar på betalningen. Premium aktiveras så snart den är klar.';

  @override
  String get premiumOtherAccount =>
      'Det här köpet tillhör ett annat DuaStella-konto. Logga in med det kontot för att använda det.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play är inte tillgängligt på den här enheten.';

  @override
  String get premiumManage => 'Hantera';

  @override
  String get premiumActive => 'Premium aktivt';

  @override
  String get premiumThanks => 'Tack för att du stöder Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plan $plan. Tack för att du stöder Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Gör dina mål till dagliga repetitioner.';

  @override
  String get processing => 'Bearbetar…';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get checking => 'Kontrollerar…';

  @override
  String get premiumAlreadyPaid =>
      'Jag har redan betalat: kontrollera prenumerationen';

  @override
  String get aiModelEmpty => 'Modellen får inte vara tom.';

  @override
  String get aiSavedMissingKey =>
      'Inställningarna sparades. En API-nyckel behövs fortfarande för att använda AI.';

  @override
  String get settingsSaved => 'Inställningarna sparades';

  @override
  String get saveError => 'Det gick inte att spara. Försök igen.';

  @override
  String get settingsLoadError => 'Det gick inte att läsa in inställningarna.';

  @override
  String get retry => 'Försök igen';

  @override
  String get aiProviderTitle => 'AI-leverantör';

  @override
  String get saving => 'Sparar…';

  @override
  String get save => 'Spara';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API-nyckel för $provider';
  }

  @override
  String get aiModelLabel => 'Modell';

  @override
  String get settingsWindowError => 'Dagens slut måste vara efter dess början.';

  @override
  String get settingsUsableHours => 'Användbara timmar';

  @override
  String get settingsDefaultActivation => 'Standardaktivering';

  @override
  String get settingsAdvanced => 'Avancerade alternativ';

  @override
  String get settingsContextSwitches => 'Kontextbyten';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. per dag: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Övergångsbuffert: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energi';

  @override
  String get settingsPeakStart => 'Topp börjar';

  @override
  String get settingsPeakEnd => 'Topp slutar';

  @override
  String get settingsValleyStart => 'Dipp börjar';

  @override
  String get settingsValleyEnd => 'Dipp slutar';

  @override
  String get active => 'Aktiv';

  @override
  String get templateWhatTitle => 'Vad ska du göra?';

  @override
  String get templateWhatHint => 't.ex. Plugga till provet';

  @override
  String get next => 'Nästa';

  @override
  String get category => 'Kategori';

  @override
  String get back => 'Tillbaka';

  @override
  String get templateWhenTitle => 'Vilken tid?';

  @override
  String get start => 'Början';

  @override
  String get end => 'Slut';

  @override
  String get endAfterStart => 'Sluttiden måste vara efter början';

  @override
  String templateOverlaps(Object days) {
    return 'Överlappar ett befintligt block: $days';
  }

  @override
  String get templateRepeatOn => 'Upprepa på:';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get templateNameRequired => 'Veckomallens namn krävs.';

  @override
  String get templateDeleteTitle => 'Radera veckan?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" och alla dess block raderas för alltid.';
  }

  @override
  String get delete => 'Radera';

  @override
  String get templateDeleteError =>
      'Det gick inte att radera veckomallen. Försök igen.';

  @override
  String get templateNameHint => 'Veckomallens namn…';

  @override
  String get templateDeleteTooltip => 'Radera veckomall';

  @override
  String get templateNoBlocks => 'Inga block denna dag';

  @override
  String get templateNoBlocksHint =>
      'Tryck på \"Nytt block\" för att lägga till dina fasta åtaganden.';

  @override
  String get templateDeleteBlock => 'Radera block';

  @override
  String get templateNewBlock => 'Nytt block';

  @override
  String get eventsLoadError =>
      'Det gick inte att läsa in händelserna. Försök igen.';

  @override
  String get eventsSubtitle => 'Årets viktiga datum';

  @override
  String get eventsNew => 'Ny händelse';

  @override
  String get eventsEmpty => 'Inga årliga händelser';

  @override
  String get eventsEmptyHint =>
      'Lägg till födelsedagar, årsdagar\noch andra återkommande datum.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagars förberedelse',
      one: '$count dags förberedelse',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count åtgärder',
      one: '$count åtgärd',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Ny uppföljningsåtgärd';

  @override
  String get description => 'Beskrivning';

  @override
  String get eventPostActionHint => 't.ex. Skicka ett tackkort';

  @override
  String get eventDeadlineHours => 'Deadline (timmar)';

  @override
  String get enterNumberAboveZero => 'Ange ett tal större än 0';

  @override
  String get eventActionType => 'Typ av åtgärd';

  @override
  String get add => 'Lägg till';

  @override
  String get eventDelete => 'Radera händelse';

  @override
  String deleteConfirmBody(Object name) {
    return 'Radera \"$name\"? Det går inte att ångra.';
  }

  @override
  String get remove => 'Radera';

  @override
  String get deleteError => 'Det gick inte att radera. Försök igen.';

  @override
  String get eventEdit => 'Redigera händelse';

  @override
  String get name => 'Namn';

  @override
  String get eventNameHint => 't.ex. Årsmöte';

  @override
  String get requiredField => 'Obligatoriskt';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Varje år';

  @override
  String get eventOneOff => 'Bara en gång';

  @override
  String get eventsSearchNow => 'Sök evenemang nu';

  @override
  String eventsSearchDone(int count) {
    return 'Hittade föreslagna evenemang: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Lägg först till ett mål för att söka efter relaterade evenemang.';

  @override
  String get eventsSearchLimit =>
      'Du har nått gränsen för evenemangssökningar. Försök igen senare.';

  @override
  String get settingsEventLocation => 'Plats för evenemang';

  @override
  String get settingsCity => 'Stad';

  @override
  String get settingsCityHint => 't.ex. Stockholm';

  @override
  String get settingsOnlineOnly => 'Endast onlineevenemang';

  @override
  String get eventsSearchError =>
      'Det gick inte att söka efter evenemang. Försök igen.';

  @override
  String get eventsSuggested => 'Föreslagna';

  @override
  String get eventsSuggestedAdd => 'Lägg till';

  @override
  String get eventsSuggestedAdded =>
      'Evenemanget har lagts till i dina evenemang';

  @override
  String get eventsSuggestedAddError => 'Evenemanget kunde inte läggas till.';

  @override
  String get eventsSuggestedOpenLink => 'Öppna länk';

  @override
  String get eventsSuggestedOpenError => 'Länken kunde inte öppnas.';

  @override
  String get eventSlot => 'Del av dagen';

  @override
  String get eventSlotHelper => 'Blockerar den delen av dagen i planen.';

  @override
  String get eventNoSlot => 'Ingen del av dagen';

  @override
  String get duration => 'Längd';

  @override
  String get eventDurationHelper =>
      'Den tiden reserveras i dagens plan. Utan längd: du hittar tiden.';

  @override
  String get noDuration => 'Ingen längd';

  @override
  String get eventDurationCustom => 'Anpassad…';

  @override
  String get durationHoursLabel => 'Timmar';

  @override
  String get durationMinutesLabel => 'Minuter';

  @override
  String get eventDurationInvalid => 'Ange en längd mellan 1 min och 24 h';

  @override
  String get eventPrepDaysLabel => 'Förberedelsedagar';

  @override
  String get enterNumberAtLeastZero => 'Ange ett tal ≥ 0';

  @override
  String get moreOptions => 'Fler alternativ';

  @override
  String get goalColor => 'Målets färg';

  @override
  String get eventMinActivation => 'Lägsta aktiveringsnivå';

  @override
  String get eventNoMinimum => 'Inget minimum';

  @override
  String get notes => 'Anteckningar';

  @override
  String get eventPostActions => 'Uppföljningsåtgärder';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h efter';
  }

  @override
  String get eventDeletePostAction => 'Radera uppföljningsåtgärd';

  @override
  String get eventAddPostAction => 'Lägg till uppföljningsåtgärd';

  @override
  String get upcomingLoadError =>
      'Det gick inte att läsa in de kommande månaderna. Försök igen.';

  @override
  String get upcomingTitle => 'Kommande månader';

  @override
  String get upcomingLegendEvent => 'Händelse';

  @override
  String get upcomingLegendPlan => 'Sparad plan';

  @override
  String get upcomingLegendFinish => 'Indikator slutförd';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Slutför sina repetitioner $date';
  }

  @override
  String get upcomingNoEvents => 'Inga händelser denna månad';

  @override
  String get builderNoneFound =>
      'Jag hittade inga mål i texten. Försök berätta lite mer om vart och ett.';

  @override
  String get builderIntro =>
      'Skriv dina mål som de kommer: ett per rad eller alla tillsammans. AI:n skapar varje mål med sina indikatorer.';

  @override
  String get builderHint =>
      'Gå ner 5 kg före sommaren\nLäsa 12 böcker i år\nLära mig crawla';

  @override
  String get builderCreating => 'Skapar…';

  @override
  String get builderCreate => 'Skapa mål';

  @override
  String get builderReviewIntro =>
      'Ta bort de du inte vill ha. Du kan redigera vart och ett senare.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skapa $count mål',
      one: 'Skapa $count mål',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Skriv igen';

  @override
  String get builderRemove => 'Ta bort mål';

  @override
  String untilDate(Object date) {
    return 'till $date';
  }

  @override
  String get stepByStep => 'Steg för steg';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Deadline passerad — du behöver fortfarande $amount av \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Du behöver $amount/dag på \"$name\" för att hinna i tid.';
  }

  @override
  String get reloadError => 'Det gick inte att läsa in igen. Försök igen.';

  @override
  String get valueLogged => 'Värde registrerat';

  @override
  String get invalidNumber => 'Ogiltigt tal';

  @override
  String get indicatorUpdated => 'Indikator uppdaterad';

  @override
  String get objectiveDelete => 'Radera mål';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Radera \"$name\", dess indikatorer och all historik?';
  }

  @override
  String get objectiveEdit => 'Redigera mål';

  @override
  String get logProgress => 'Registrera framsteg';

  @override
  String get value => 'Värde';

  @override
  String get enterValue => 'Ange ett värde';

  @override
  String get noteOptional => 'Anteckning (valfritt)';

  @override
  String get indicators => 'Indikatorer';

  @override
  String stepNumber(Object number) {
    return 'Steg $number';
  }

  @override
  String get currentLabel => 'Nuvarande:';

  @override
  String get history => 'Historik';

  @override
  String get noEntriesYet => 'Inga poster än';

  @override
  String get currentValue => 'Nuvarande värde';

  @override
  String afterStep(Object name) {
    return 'Efter: $name';
  }

  @override
  String get completed => 'Slutförd';

  @override
  String get currentStep => 'Nuvarande steg';

  @override
  String otherwiseDelays(Object name) {
    return 'Annars försenas \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Indikatorns deadline får inte vara efter målets';

  @override
  String get addAtLeastOneIndicator =>
      'Lägg till minst en indikator för att spara målet';

  @override
  String get duplicateIndicatorNames => 'Några indikatorer har samma namn';

  @override
  String get fillBeforeGenerating =>
      'Fyll i namn, enhet och mål innan du genererar.';

  @override
  String get goalMustBeNumber => 'Målet måste vara ett giltigt tal.';

  @override
  String get replaceIndicatorsTitle => 'Ersätta indikatorer?';

  @override
  String get replaceIndicatorsBody =>
      'De nuvarande indikatorerna ersätts med de som AI:n föreslår.';

  @override
  String get replace => 'Ersätt';

  @override
  String get theGoal => 'Målet';

  @override
  String get objectiveNameHint => 'Få magrutor, 50 000 €, En partner…';

  @override
  String get objectiveDescriptionHint => 'Vad förändrar detta mål i ditt liv?';

  @override
  String get unit => 'Enhet';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Mål';

  @override
  String get mustBeAboveZero => 'Måste vara större än 0';

  @override
  String get deadline => 'Deadline';

  @override
  String get initialValue => 'Startvärde';

  @override
  String get initialValueHint => 'Valfritt — registrera startpunkten nu.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Handlingar som gör det oundvikligt att nå ditt mål.';

  @override
  String get noIndicatorsWarning =>
      'Inga indikatorer — planen vet inte vad den ska schemalägga.';

  @override
  String get stepByStepHint =>
      'En efter en, i denna ordning: nästa börjar när den föregående är klar.';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get createGoal => 'Skapa mål';

  @override
  String indicatorNumber(Object number) {
    return 'Indikator $number';
  }

  @override
  String get moveStepUp => 'Flytta steget upp';

  @override
  String get moveStepDown => 'Flytta steget ner';

  @override
  String get deleteIndicator => 'Radera indikator';

  @override
  String get indicatorNameHint => '10 000 schackproblem';

  @override
  String get actionDescription => 'Beskrivning av åtgärden';

  @override
  String get actionDescriptionHint => 'Lösa taktikproblem på Lichess';

  @override
  String get indicatorUnitHint => 'problem, böcker…';

  @override
  String get total => 'Totalt';

  @override
  String get invalid => 'Ogiltigt';

  @override
  String get current => 'Nuvarande';

  @override
  String get minutesPerUnit => 'Minuter per enhet';

  @override
  String get minutesPerUnitHint => 't.ex. 3 min per problem';

  @override
  String get indicatorDeadline => 'Indikatorns deadline';

  @override
  String get oncePerDay => 'En gång om dagen';

  @override
  String get oncePerDayHint =>
      'Högst en upprepning om dagen, för dagliga vanor som att dricka 2 l vatten';

  @override
  String get onboardingSkip => 'Hoppa över';

  @override
  String get onboardingNext => 'Nästa';

  @override
  String get onboardingWelcomeTitle => 'Välkommen till Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Visa introduktionen';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountSignedOut =>
      'Valfritt. Krävs för Premium, så att det fungerar på alla dina enheter.';

  @override
  String get accountSignIn => 'Logga in';

  @override
  String get accountSignOut => 'Logga ut';

  @override
  String get accountDelete => 'Radera konto';

  @override
  String get accountDeleteConfirm =>
      'Radera ditt konto? En pågående Premium-prenumeration avslutas och ditt konto tas bort från servern. Dina planer finns kvar på den här enheten.';

  @override
  String get accountDeleted => 'Kontot har raderats.';

  @override
  String get accountDeleteError => 'Kunde inte radera kontot. Försök igen.';

  @override
  String accountSignedInAs(Object email) {
    return 'Inloggad som $email';
  }

  @override
  String get signInIntro =>
      'Logga in med din e-post och ditt lösenord. Ny här? Välj ett lösenord på minst 8 tecken och skapa ditt konto.';

  @override
  String get signInEmail => 'E-post';

  @override
  String get signInSendCode => 'Skicka kod';

  @override
  String signInCodeSent(Object email) {
    return 'Vi har skickat en sexsiffrig kod till $email. Skriv in den nedan.';
  }

  @override
  String get signInCode => 'Sexsiffrig kod';

  @override
  String get signInResend => 'Skicka en ny kod';

  @override
  String get signInChangeEmail => 'Använd en annan e-post';

  @override
  String get signInErrorEmail => 'Ange en giltig e-post.';

  @override
  String get signInErrorCode => 'Koden är fel eller har gått ut.';

  @override
  String get signInErrorTooSoon => 'Vänta en minut innan du ber om en ny kod.';

  @override
  String get signInErrorTooMany => 'För många försök. Be om en ny kod senare.';

  @override
  String get signInErrorUnavailable =>
      'Inloggning är inte tillgänglig just nu. Försök igen senare.';

  @override
  String get signInErrorNetwork =>
      'Kunde inte nå servern. Kontrollera din anslutning.';

  @override
  String get signInPassword => 'Lösenord';

  @override
  String get signInCreateAccount => 'Skapa konto';

  @override
  String get signInUseCode => 'Skicka hellre en kod via e-post';

  @override
  String get signInErrorPassword => 'Fel e-post eller lösenord.';

  @override
  String get signInErrorPasswordLength => 'Lösenordet måste ha minst 8 tecken.';

  @override
  String get signInErrorExists =>
      'Det finns redan ett konto med den här e-posten. Logga in med dess lösenord.';

  @override
  String get premiumSignInNeeded =>
      'Logga in för att använda Premium: det följer ditt konto, på alla dina enheter.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella planerar din dag utifrån dina mål, dina datum, din rutin och din energi. Den använder AI för att skapa dina planer.';

  @override
  String get howtoWelcomeText =>
      'Så här använder du den, i 3 snabba steg: skriv dina mål, lägg in din fasta vecka och lägg till årets händelser. Sedan planerar appen varje dag åt dig.';

  @override
  String get howtoObjectivesTitle => '1. Skriv dina mål';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Under ”$tab” skriver du vad du vill uppnå och till när, till exempel ”läsa 12 böcker före december”. Appen räknar ut hur mycket du ska göra varje dag.';
  }

  @override
  String get howtoWeekTitle => '2. Lägg in din fasta vecka';

  @override
  String howtoWeekText(Object tab) {
    return 'Under ”$tab” lägger du in din fasta vecka: jobb, lektioner, gym, familj … Varje dagsplan följer de tiderna.';
  }

  @override
  String get howtoEventsTitle => '3. Lägg till årets händelser';

  @override
  String howtoEventsText(Object tab) {
    return 'Under ”$tab” lägger du till födelsedagar, prov eller förnyelser. Appen förbereder dig innan och påminner dig om det som kommer efter.';
  }

  @override
  String get howtoTodayTitle => 'Din plan, varje dag';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Under ”$tab” får du dagens plan: tryck på ”$button”, bocka av varje block och justera när planerna ändras.';
  }

  @override
  String get howtoNotifTitle => 'Påminnelser';

  @override
  String get howtoNotifText =>
      'Tillåt aviseringar så säger appen till när varje block i din plan börjar.';

  @override
  String get howtoNotifAllow => 'Tillåt aviseringar';

  @override
  String get howtoNotifAllowed => 'Aviseringar tillåtna.';

  @override
  String get howtoNotifLater =>
      'Du kan slå på påminnelser senare i Inställningar.';

  @override
  String get howtoAccountTitle => 'Ditt konto (valfritt)';

  @override
  String get howtoAccountText =>
      'Du kan använda appen utan konto. För Premium (AI-planer och riktiga evenemang för dina mål) skapar du ett gratis konto med Google eller din e-post.';

  @override
  String get howtoStartSetup => 'Börja konfigurera';

  @override
  String guideStepOf(int n, int total) {
    return 'Steg $n av $total';
  }

  @override
  String get guideObjectivesTitle => 'Skriv dina mål här';

  @override
  String get guideObjectivesText =>
      'Tryck på + högst upp och skriv vad du vill uppnå och till när.';

  @override
  String get guideEventsTitle => 'Lägg till årets händelser här';

  @override
  String get guideEventsText =>
      'Tryck på + högst upp och lägg till födelsedagar, prov eller förnyelser.';

  @override
  String get guideTodayStepTitle => 'Skapa din dag';

  @override
  String guideTodayStepText(String button) {
    return 'Tryck på ”$button” så gör appen dagens plan utifrån allt du har ställt in.';
  }

  @override
  String get guideTodayTitle => 'Klart!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Det här är ”$tab”: tryck på ”$button” för att få dagens plan. Du får en påminnelse när varje sak börjar.';
  }

  @override
  String get guideWaiting => 'Lägg till minst en för att fortsätta.';

  @override
  String get guideSkipStep => 'Hoppa över';

  @override
  String get guideDone => 'Klar';

  @override
  String get guideExit => 'Stäng guiden';

  @override
  String get settingsWakeTime => 'Vaknar';

  @override
  String get settingsBedTime => 'Läggdags';

  @override
  String get settingsPlanFrom => 'Planera från';

  @override
  String get settingsPlanUntil => 'Planera till';

  @override
  String get settingsWindowOutsideDay =>
      'De planerbara timmarna måste ligga mellan när du vaknar och läggdags.';

  @override
  String get guideObjectivesWaiting =>
      'Lägg till ett mål med en deadline och ett mått för att fortsätta.';

  @override
  String get settingsNotifications => 'Påminnelser';

  @override
  String get settingsNotificationsHint =>
      'En avisering när varje block i din plan börjar.';

  @override
  String get settingsCalendarSync => 'Kalendersynkning';

  @override
  String get settingsCalendarSyncHint =>
      'Av som standard. Använder Google-, Apple- eller Outlook-kalendrarna på den här telefonen.';

  @override
  String get settingsCalendarRead => 'Läs mina kalendrar';

  @override
  String get settingsCalendarReadHint =>
      'Din plan krockar aldrig med dina möten.';

  @override
  String get settingsCalendarWrite => 'Skriv planen till en DuaStella-kalender';

  @override
  String get settingsCalendarCleanupTitle => 'Ta bort DuaStella-kalendern?';

  @override
  String get settingsCalendarCleanupBody =>
      'Planen skrivs inte längre till den. Ta bort DuaStella-kalendern och dess händelser från den här telefonen? Dina andra kalendrar ändras inte.';

  @override
  String get settingsCalendarCleanupKeep => 'Behåll den';

  @override
  String get settingsCalendarWriteHint => 'Dina andra kalendrar ändras aldrig.';

  @override
  String get settingsCalendarPick => 'Kalendrar att kontrollera';

  @override
  String get settingsCalendarNoAccess =>
      'Ingen åtkomst till dina kalendrar. Tryck för att tillåta.';

  @override
  String get todayExternalEventLabel => 'Kalenderhändelse';

  @override
  String get blockEventLabel => 'Händelse';

  @override
  String get todayExternalEventBusy => 'Upptagen';

  @override
  String get settingsCoachMode => 'Mild coach';

  @override
  String get settingsCoachModeHint =>
      'När det är svårt att komma igång: en påminnelse 5 minuter före varje block och ett \"Fortfarande igång?\" när det slutar.';

  @override
  String get syncKeyTitle => 'Kryptering av synkronisering';

  @override
  String get syncKeySignedOut =>
      'Logga in för att aktivera end-to-end-krypterad synkronisering mellan dina enheter.';

  @override
  String get syncKeyNone =>
      'Dina data krypteras på den här enheten innan de synkroniseras, med en nyckel som bara dina enheter har. Skapa nyckeln på din första enhet och ange samma på de andra.';

  @override
  String get syncKeyCreate => 'Skapa nyckel';

  @override
  String get syncKeyEnter => 'Jag har redan en nyckel';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Nyckel inställd på den här enheten · fingeravtryck $fingerprint. Alla enheter med samma nyckel visar samma fingeravtryck.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Den här enheten kunde inte spara nyckeln säkert. Ange den igen när du har startat om appen.';

  @override
  String get syncKeyOffline =>
      'Offline. Nyckeln finns kvar på den här enheten och används när du är online igen.';

  @override
  String get syncKeyRemove => 'Ta bort nyckeln från den här enheten';

  @override
  String get syncKeyRemoveConfirm =>
      'Synkroniseringen stoppas på den här enheten tills du anger nyckeln igen. Dina data här raderas inte.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Det här är din återställningskod. Skriv ner den eller spara den i en lösenordshanterare: du behöver den på dina andra enheter, och ingen, inte ens vi, kan återställa den. Du kan byta ut den mot en egen lösenfras på minst $count tecken.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Ange återställningskoden eller lösenfrasen som du skapade på din första enhet.';

  @override
  String get syncKeyField => 'Återställningskod eller lösenfras';

  @override
  String get syncKeyCopy => 'Kopiera';

  @override
  String get syncKeyCopied => 'Kopierad';

  @override
  String get syncKeySavedCheck => 'Jag har sparat den på ett säkert ställe';

  @override
  String syncKeyTooShort(Object count) {
    return 'Använd minst $count tecken.';
  }

  @override
  String get syncKeyDeriving => 'Skapar nyckeln…';

  @override
  String get syncKeyError => 'Det gick inte att skapa nyckeln. Försök igen.';

  @override
  String get syncTitle => 'Synkronisering';

  @override
  String get syncSwitchHint =>
      'Kryptera dina planer, mål, händelser och inställningar på den här enheten och synka dem med dina andra enheter.';

  @override
  String get syncNever => 'Inte synkat än';

  @override
  String syncLastSync(Object time) {
    return 'Senast synkat: $time';
  }

  @override
  String get syncSyncing => 'Synkar…';

  @override
  String get syncNow => 'Synka nu';

  @override
  String syncPending(Object count) {
    return 'Ändringar som väntar på att skickas: $count';
  }

  @override
  String get syncSignedOut => 'Logga in för att synka mellan dina enheter.';

  @override
  String get syncNeedsKey =>
      'Skapa synkroniseringsnyckeln nedan för att komma igång.';

  @override
  String get syncOffline =>
      'Offline. Dina ändringar sparas på den här enheten och skickas när du är online igen.';

  @override
  String syncWrongKey(Object count) {
    return 'Ändringar från en annan enhet som inte kunde dekrypteras: $count. Kontrollera att alla enheter visar samma nyckelfingeravtryck.';
  }

  @override
  String get syncStorageFull => 'Ditt kontos synkroniseringsutrymme är fullt.';

  @override
  String get syncServerError =>
      'Synkroniseringen misslyckades. Den försöker igen strax.';

  @override
  String get privacyHeadline => 'Dina data är dina';

  @override
  String get privacyOfflineTitle => 'Fungerar offline';

  @override
  String get privacyOfflineText =>
      'Hela appen körs på din enhet. Planera dagen, redigera mål och få påminnelser utan anslutning; ändringar synkas när du är online igen.';

  @override
  String get privacySyncTitle => 'Synkar privat';

  @override
  String get privacySyncText =>
      'Din telefon, dator och webbläsare delar samma planer, end-to-end-krypterade med en nyckel som bara dina enheter har. Vår server lagrar data som den inte kan läsa.';

  @override
  String get privacyKeyTitle => 'Din AI-nyckel lämnar aldrig din enhet';

  @override
  String get privacyKeyText =>
      'Använd din egen AI-nyckel: den ligger i enhetens säkra lagring och går bara till din AI-leverantör, aldrig till vår server och aldrig med i synkningen.';

  @override
  String get signInTitle => 'Logga in eller skapa konto';

  @override
  String get signInAccountIntro =>
      'Att skapa konto och logga in är samma steg: första gången skapas ditt konto. Dina planer stannar på den här telefonen.';

  @override
  String get signInWithGoogle => 'Fortsätt med Google';

  @override
  String get signInOr => 'eller';

  @override
  String get signInWithEmail => 'Fortsätt med e-post';

  @override
  String get notifChannelName => 'Planpåminnelser';

  @override
  String get notifChannelDescription =>
      'En avisering när varje block i din dagsplan börjar.';

  @override
  String get notifDefaultTitle => 'Dags för nästa block';

  @override
  String notifBody(Object start, Object end) {
    return 'Nu: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Börjar om 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Fortfarande igång?';

  @override
  String get notifActionDone => 'Klar';

  @override
  String get notifActionMoveLater => 'Flytta senare';

  @override
  String get progressAndDate => 'Framsteg och datum';

  @override
  String get planLoadError => 'Det gick inte att läsa in planen. Försök igen.';

  @override
  String get pickDay => 'Välj en dag';

  @override
  String get blockStateSaveError =>
      'Det gick inte att spara blockets status. Försök igen.';

  @override
  String get indicatorProgressSaveError =>
      'Det gick inte att spara indikatorns framsteg. Försök igen.';

  @override
  String get dataLoadError => 'Det gick inte att läsa in data. Försök igen.';

  @override
  String get generatePlanToday => 'Generera dagens plan';

  @override
  String generatePlanForDate(Object date) {
    return 'Generera plan för $date';
  }

  @override
  String get activationLevel => 'Aktiveringsnivå';

  @override
  String get noWeekTemplate => 'Ingen veckomall';

  @override
  String get restrictionsToday => 'Dagens begränsningar (valfritt)';

  @override
  String restrictionsForDate(Object date) {
    return 'Begränsningar för $date (valfritt)';
  }

  @override
  String get restrictionsHint => 'T.ex.: Inga möten före 10… (läses av AI:n)';

  @override
  String get generatePlan => 'Generera plan';

  @override
  String get startOverTitle => 'Börja om?';

  @override
  String get startOverBody => 'Den nuvarande planen ersätts.';

  @override
  String get previousDay => 'Föregående dag';

  @override
  String get nextDay => 'Nästa dag';

  @override
  String get noPlanToday => 'Ingen plan för idag';

  @override
  String noPlanForDate(Object date) {
    return 'Ingen plan för $date';
  }

  @override
  String get noPlanHint => 'Generera en personlig plan\nför att börja dagen.';

  @override
  String get generating => 'Genererar…';

  @override
  String get generateMyPlanToday => 'Generera min plan för idag';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generera min plan för $date';
  }

  @override
  String timeRemaining(Object time) {
    return '$time kvar av planen';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done av $total block',
      one: '$done av $total block',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Får inte plats idag';

  @override
  String get addError => 'Det gick inte att lägga till. Försök igen.';

  @override
  String get onlyTodayBlocks => 'Du kan bara bocka av dagens block.';

  @override
  String get howThisScheduleWasMade => 'Så gjordes detta schema';

  @override
  String get adjusting => 'Justerar…';

  @override
  String get adjustPlan => 'Justera plan';

  @override
  String get adjustHint =>
      'T.ex.: Flytta träningen till eftermiddagen, lägg till en tupplur…';

  @override
  String get applyAdjustment => 'Tillämpa justering';

  @override
  String get startOver => 'Börja om';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Ett block överlappade det fasta åtagandet (\"$description\", $time) och togs bort.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Ett fast åtagande (\"$description\", $time) flyttades, kortades eller togs bort av AI:n; det återställdes automatiskt.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Ditt schema är fullt idag: hitta en lucka för \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count block som inte var dina indikatorer togs bort.',
      one: '$count block som inte var en av dina indikatorer togs bort.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Ingen API-nyckel är angiven för $provider. Lägg till den i Inställningar för att generera planer med AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI:n gav ett svar i ett oväntat format. Försök igen.';

  @override
  String errorAiService(Object code) {
    return 'AI-tjänsten returnerade ett fel (kod $code). Försök igen om några minuter.';
  }

  @override
  String get errorAiUnreadable =>
      'AI:n gav ett svar som inte gick att förstå. Försök igen.';

  @override
  String get errorAiTimeout => 'AI-förfrågan tog för lång tid. Försök igen.';

  @override
  String get errorAiConnection =>
      'Det gick inte att ansluta till AI-tjänsten. Kontrollera din internetanslutning och försök igen.';

  @override
  String get errorUnexpected => 'Ett oväntat fel inträffade. Försök igen.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktiveringsnivån höjdes till \"$level\" på grund av en kommande händelse.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Indikatorerna behöver $needed min idag men bara $available min finns; $missing min saknas.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontextbyten: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktiv tid ($active min) under minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktiv tid ($active min) över maximum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Schema gjort i appen, utan AI: först dina fasta åtaganden och händelser; sedan varje mål i ett sammanhängande block, det som ligger mest efter först';

  @override
  String localPlanPeak(Object time) {
    return ', tankearbete i din energitopp ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' och träning i din energidipp ($time)';
  }

  @override
  String get templateAiButton => 'Skriv mitt schema';

  @override
  String get templateAiTitle => 'Beskriv ditt fasta schema';

  @override
  String get templateAiHint =>
      'T.ex.: Jobb 8:00–17:00 måndag till fredag, gym tisdag och torsdag 19:00–20:30';

  @override
  String get templateAiCreate => 'Skapa block';

  @override
  String templateAiAdded(int count) {
    return 'Tillagda block: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Inte tillagda eftersom de överlappar: $count';
  }

  @override
  String get templateAiNone =>
      'Inget schema hittades. Försök med dagar och tider.';

  @override
  String get templateAiOrImage =>
      'Eller lägg till ett foto eller en skärmbild av ditt schema.';

  @override
  String get templateAiGallery => 'Galleri';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Bild tillagd';

  @override
  String get templateAiImageRemove => 'Ta bort bild';

  @override
  String get eventsSearchPremiumOnly =>
      'Du behöver Premium för att använda den här funktionen. Premium hittar riktiga evenemang nära dig som hör ihop med dina mål.';

  @override
  String get eventsSearchSeePremium => 'Se Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Evenemang för dina mål';

  @override
  String get eventsPremiumTeaserText =>
      'Med Premium får du veta om alla riktiga evenemang som hör till dina mål (turneringar, språkutbyten, motionslopp…) nära dig eller online, med datum och länk, och lägger till dem i din plan med ett tryck.';

  @override
  String get aiChoiceTitle => 'Vilken AI vill du använda?';

  @override
  String get aiChoiceText =>
      'Du kan ändra det när som helst i Inställningar → AI.';

  @override
  String get aiModeDuaStella => 'DuaStellas AI';

  @override
  String get aiModeDuaStellaText =>
      'Inget att ställa in: AI:n körs på vår server. Kräver ett konto och Premium.';

  @override
  String get aiModeOwnKey => 'Min egen nyckel';

  @override
  String get aiModeOwnKeyText =>
      'Klistra in din Anthropic- eller OpenAI-nyckel. Du betalar för den, och den sparas bara på den här telefonen.';

  @override
  String get aiModeLater => 'Senare';

  @override
  String get aiModeLaterText =>
      'Appen fungerar utan AI, med planer gjorda efter regler. Du kan ändra det i Inställningar → AI.';

  @override
  String get aiKeyCheck => 'Kontrollera och spara';

  @override
  String get aiKeyChecking => 'Kontrollerar…';

  @override
  String get aiKeyValid => 'Nyckeln fungerar och är sparad';

  @override
  String get aiKeyInvalid =>
      'Den nyckeln fungerar inte. Kontrollera den och försök igen.';

  @override
  String get errorAiOff =>
      'Ingen AI vald. Välj en i Inställningar → AI för att använda detta.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStellas AI kräver ett konto. Logga in via Inställningar.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStellas AI ingår i Premium. Skaffa Premium eller använd din egen nyckel i Inställningar → AI.';

  @override
  String get notNow => 'Inte nu';

  @override
  String get planFree => 'Gratis';

  @override
  String get planFreeDetail =>
      'Mål, rutiner, årets datum, dagsplaner och påminnelser, gratis för alltid. Planer enligt regler eller med din egen nyckel.';

  @override
  String get onboardingAccountRequiredTitle => 'Ditt konto';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStellas AI körs via vår server, så den kräver ett konto. Logga in med Google eller med din e-post.';

  @override
  String get onboardingPlansTitle => 'Välj din plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStellas AI kräver Premium. Välj ett annat AI-alternativ.';

  @override
  String get onboardingSignInTitle => 'Skapa ditt konto';

  @override
  String get onboardingSignInText =>
      'Logga in för att börja. Ditt första AI-exempel bjuder vi på.';

  @override
  String get demoTitle => 'Vilket mål har du?';

  @override
  String get demoText =>
      'Vad som helst: stort, litet eller lite galet. Skriv det och se hur DuaStella skulle få det att hända.';

  @override
  String get demoHint => 't.ex. Prata italienska före sommaren';

  @override
  String get demoButton => 'Visa mig';

  @override
  String get demoLoading => 'Planerar ditt mål…';

  @override
  String demoBy(String date) {
    return 'Senast $date';
  }

  @override
  String get demoMetricsTitle => 'Mätbara handlingar';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min var';
  }

  @override
  String get demoStepsTitle => 'Steg';

  @override
  String get demoSavedForLater =>
      'När du ställer in dina mål är det här redo att sparas.';

  @override
  String get demoUsed => 'Du har redan använt ditt gratisexempel.';

  @override
  String get demoError =>
      'Vi kunde inte skapa ditt exempel. Försök igen eller skriv ditt mål på ett annat sätt.';

  @override
  String get demoSkip => 'Hoppa över';

  @override
  String get starterTitle => 'Börja med en mall';

  @override
  String get starterHint =>
      'Ett tryck så är det ifyllt. Ändra vad du vill och spara.';

  @override
  String get starterHoursApplied => 'Ifyllt. Kontrollera tiderna och spara.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Kontor 9–17';

  @override
  String get starterShift => 'Skiftarbete (6–14)';

  @override
  String get starterFreelancer => 'Frilansare';

  @override
  String get starterBlockClasses => 'Lektioner';

  @override
  String get starterBlockShift => 'Skift';

  @override
  String get starterObjLanguage => 'Lära sig ett språk';

  @override
  String get starterObjRun => 'Springa 10 km';

  @override
  String get starterObjExam => 'Klara ett prov';

  @override
  String get starterObjReading => 'Läsa 6 böcker';

  @override
  String get starterMetricLessons => 'Språklektioner';

  @override
  String get starterMetricRuns => 'Träningspass löpning';

  @override
  String get starterMetricStudy => 'Studiepass';

  @override
  String get starterMetricReading => 'Läspass';

  @override
  String get starterUnitLessons => 'lektioner';

  @override
  String get starterUnitRuns => 'pass';

  @override
  String get starterUnitSessions => 'pass';

  @override
  String get starterUnitBooks => 'böcker';

  @override
  String get guideFreeTimeTotal => 'i veckan för dina mål';

  @override
  String get guideFitTitle => 'Får dina mål plats?';

  @override
  String get guideFitFits =>
      'De får plats. Dina planer fördelar arbetet över din fritid.';

  @override
  String get guideFitTight =>
      'Det är snävt. Det går, men med liten marginal: varje förlorad dag märks.';

  @override
  String get guideFitNoFit =>
      'Så här får de inte plats. Skjut upp en deadline, sänk ett mål eller ta bort ett mål.';

  @override
  String get guideFitReview => 'Se över målen';

  @override
  String get guideContinueAnyway => 'Fortsätt ändå';

  @override
  String get demoUnavailable =>
      'AI-exemplet är inte tillgängligt just nu. Tryck på Hoppa över för att fortsätta: du kan lägga in dina mål senare.';

  @override
  String get demoBusy =>
      'AI:n är upptagen just nu. Försök igen om en minut eller tryck på Hoppa över.';

  @override
  String get demoLoadingProfile =>
      'Föreställer mig någon som redan har nått det…';

  @override
  String get demoLoadingActions =>
      'Gör om det till handlingar du kan upprepa och mäta…';

  @override
  String get demoLoadingSteps => 'Lägger stegen i ordning…';

  @override
  String get introHoursTitle => 'När börjar och slutar din dag?';

  @override
  String get introHoursText =>
      'Tryck för att ställa in när du vaknar och när du går och lägger dig.';

  @override
  String get introHoursAwake => 'vaken varje dag';

  @override
  String get introHoursNote =>
      'Dina planer börjar 30 minuter efter att du vaknar och slutar 30 minuter före läggdags. Du kan finjustera det i Inställningar.';

  @override
  String get introHoursTooShort =>
      'Lämna minst 2 timmar mellan att vakna och gå och lägga dig.';

  @override
  String get introWeekTitle => 'Hur ser din vanliga vecka ut?';

  @override
  String introWeekText(String tab) {
    return 'Välj den som liknar din mest. Du kan ändra varje block senare i ”$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Du har redan en fast vecka. Du kan justera dess block här eller senare.';

  @override
  String get introWeekAdjust => 'Justera block';

  @override
  String introGoalNeeds(String goal, String time) {
    return '”$goal” behöver ungefär $time i veckan.';
  }

  @override
  String get introGoalFits => 'Det får plats, med marginal.';

  @override
  String get introGoalTight =>
      'Det får plats, men knappt: varje förlorad dag märks.';

  @override
  String get introGoalNoFit =>
      'Så här får det inte plats. När du sparar kan du skjuta upp deadline eller sänka målet.';

  @override
  String get aiRecommended => 'Rekommenderas';

  @override
  String get recapTitle => 'Gårdagens framsteg';

  @override
  String get recapIntro =>
      'Det här gjorde du i går och så mycket närmare kom du:';

  @override
  String recapReps(String done, String progress) {
    return '$done i går · nu $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · mål $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % närmare målet';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % närmare den här indikatorns mål';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Mål · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Nu kör vi';

  @override
  String get catchUpTitle => 'Kom ikapp';

  @override
  String get catchUpIntro =>
      'Hur gick de här blocken från de senaste dagarna? Dina framsteg rättas innan i dag planeras.';

  @override
  String get catchUpDone => 'Klart';

  @override
  String get catchUpPart => 'Delvis';

  @override
  String get catchUpSkipped => 'Hoppade över';

  @override
  String catchUpReps(String count) {
    return '$count repetitioner planerade';
  }

  @override
  String get catchUpRepsDone => 'Gjorda repetitioner';

  @override
  String get catchUpContinue => 'Planera i dag';

  @override
  String get reviewChip => 'Indikatorer klara · hur gick det?';

  @override
  String get reviewAchievedChip => 'Uppnått';

  @override
  String get reviewMissedChip => 'Inte uppnått';

  @override
  String get reviewTitle => 'Alla indikatorer klara 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Nådde du ”$goal”?';
  }

  @override
  String get reviewYes => 'Ja, jag nådde det';

  @override
  String get reviewNo => 'Inte riktigt';

  @override
  String get reviewWhatWrong => 'Vad gick fel?';

  @override
  String get reviewWhatWrongHint =>
      'T.ex. jag gjorde alla lektioner men kan fortfarande inte föra ett samtal';

  @override
  String get reviewNewWithAi => 'Nytt mål med AI';

  @override
  String get reviewRetry => 'Försök igen själv';

  @override
  String get reviewJustSave => 'Spara bara';

  @override
  String get reviewCongrats => 'Grattis! Målet är uppnått.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mitt mål var ”$goal”. Jag klarade alla indikatorer men nådde inte målet. Vad som gick fel: $note. Gör ett nytt mål åt mig som rättar till det.';
  }

  @override
  String get getsFasterWithPractice => 'Går snabbare med övning';

  @override
  String get getsFasterWithPracticeHint =>
      'Varje repetition tar lite kortare tid än den förra (ner till hälften), så fler får plats på en dag';

  @override
  String get eventsLocationAsk =>
      'Var ska vi leta efter evenemang? Vi använder det bara för att söka evenemang; du kan ändra det i Inställningar.';

  @override
  String get eventsUseMyLocation => 'Använd min plats';

  @override
  String get eventsLocationFailed =>
      'Kunde inte hitta din plats. Skriv din stad i stället.';

  @override
  String get eventsSearching =>
      'Söker på webben efter evenemang för dina mål… det kan ta upp till en minut.';

  @override
  String get settingsGroupDay => 'Din dag';

  @override
  String get settingsGroupNotifications => 'Aviseringar';

  @override
  String get settingsGroupCalendar => 'Kalender och evenemang';

  @override
  String get settingsGroupAccount => 'Konto och synkronisering';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Hitta evenemang';

  @override
  String get eventFinderSearch => 'Sök';

  @override
  String get eventFinderAllGoals => 'Alla mål';

  @override
  String get eventFinderWhen => 'När';

  @override
  String get eventFinderWhere => 'Var';

  @override
  String get eventFinderAnyDay => 'Vilken dag som helst';

  @override
  String get eventFinderWeekdays => 'Veckodagar';

  @override
  String get eventFinderPeriod => 'Datum';

  @override
  String get eventFinderThisWeekend => 'Den här helgen';

  @override
  String get eventFinderNext2Weeks => 'Kommande 2 veckor';

  @override
  String get eventFinderThisMonth => 'Den här månaden';

  @override
  String get eventFinderNext3Months => 'Kommande 3 månader';

  @override
  String get eventFinderDistance => 'Avstånd';

  @override
  String get eventFinderAnyDistance => 'Valfritt avstånd';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Lista';

  @override
  String get eventFinderMap => 'Karta';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Välj när, var och vilka mål och tryck sedan på Sök.';

  @override
  String get eventFinderNoMatch => 'Inga evenemang matchar de här filtren.';

  @override
  String eventFinderAway(int km) {
    return '$km km bort';
  }

  @override
  String get eventFinderApply => 'Använd';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online eller inte på kartan: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Inga evenemang för det här målet än. Tryck på Sök för att hitta några.';

  @override
  String get eventFinderSeeAll => 'Visa alla';

  @override
  String get generateMonth => 'Skapa månad';

  @override
  String generateMonthTitle(String month) {
    return 'Planera $month';
  }

  @override
  String get generateMonthIntro =>
      'Varje dag från i dag till månadens slut planeras som en enskild dag: dina timmar, repetitionerna som behövs, händelser och din veckomall. Varje dag räknar med repetitionerna från dagarna före.';

  @override
  String get generateMonthKeepExisting => 'Behåll dagar som redan är planerade';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planerar dag $done av $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Planerade dagar: $count';
  }

  @override
  String get generateMonthNothing =>
      'Varje dag den här månaden hade redan en plan.';

  @override
  String get settingsWhatsNew => 'Nyheter';

  @override
  String get changelogLoadError =>
      'Det gick inte att läsa in nyheterna. Försök igen.';

  @override
  String get changelogViewOnWebsite => 'Visa på webbplatsen';

  @override
  String get settingsFeedback => 'Skicka feedback / Rapportera ett problem';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Meddelande';

  @override
  String get feedbackMessageRequired => 'Skriv ett meddelande.';

  @override
  String get feedbackEmail => 'E-post för svar (valfritt)';

  @override
  String get feedbackSend => 'Skicka';

  @override
  String get feedbackSent => 'Tack! Ditt meddelande har skickats.';

  @override
  String get feedbackSendError =>
      'Det gick inte att skicka meddelandet. Försök igen.';

  @override
  String get feedbackAttachSettings =>
      'Bifoga mina planinställningar (anonymiserade)';

  @override
  String get feedbackAttachedPreview => 'Skickas med ditt meddelande:';

  @override
  String get eventAiButton => 'Skriv min händelse';

  @override
  String get eventAiTitle => 'Beskriv din händelse';

  @override
  String get eventAiHint =>
      'T.ex. Stadsmaraton den 15 mars kl. 9:00, jag behöver en månad för att förbereda mig. Tandläkare nästa fredag kl. 17:00.';

  @override
  String get eventAiFilled => 'Ifyllt. Kontrollera och spara.';

  @override
  String get eventAiNoDate =>
      'Ifyllt, men det fanns inget datum: välj ett och spara.';

  @override
  String get eventAiNone =>
      'Ingen händelse hittades. Försök med ett namn och ett datum.';

  @override
  String get eventAiManyTitle => 'Lägga till dessa händelser?';

  @override
  String eventAiAdded(int count) {
    return 'Händelser tillagda: $count';
  }

  @override
  String get eventAiChooseDate => 'Välj ett datum';

  @override
  String get eventAiManual => 'Fyll i manuellt';

  @override
  String get eventAiOneTitle => 'Lägga till den här händelsen?';

  @override
  String get eventAiEdit => 'Redigera';

  @override
  String get catchUpAllDone => 'Alla klara';

  @override
  String get catchUpAllSkipped => 'Alla överhoppade';

  @override
  String get indicatorWhen => 'När';

  @override
  String get indicatorWhenHint => 'Planen lägger det bara under dessa timmar.';

  @override
  String get whenAnyTime => 'När som helst';

  @override
  String get whenMorning => 'Morgon';

  @override
  String get whenAfternoon => 'Eftermiddag';

  @override
  String get whenEvening => 'Kväll';

  @override
  String get whenCustom => 'Egna tider';

  @override
  String get indicatorWhenTooShort =>
      'Dessa timmar är kortare än en repetition.';

  @override
  String get indicatorPriority => 'Prioritet i det här målet';

  @override
  String get indicatorPriorityHint =>
      'Den kommer före målets andra indikatorer och använder målets lediga tid först. Andra mål påverkas inte.';

  @override
  String get settingsSameDay => 'Samma dag varje dag';

  @override
  String get settingsSameDayHint =>
      'Nya planer håller varje indikator på samma tid som din senaste liknande dag. När en är klar tar en annan från målet dess plats.';

  @override
  String get settingsTheme => 'Utseende';

  @override
  String get settingsThemeDark => 'Mörkt';

  @override
  String get settingsThemeLight => 'Ljust';

  @override
  String get settingsContactHint =>
      'Fungerar något inte, eller har du en idé? Jag läser varje meddelande.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Hellre e-post? Skriv till $email';
  }

  @override
  String get feedbackSendByEmail => 'Skicka med e-post i stället';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Ingen e-postapp hittades. Adressen $email kopierades.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Målträd';

  @override
  String get goalTreeOpen => 'Visa målträdet';

  @override
  String get goalTreeOpenHint => 'Vart du är på väg och vad du redan har nått';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Uppnått';

  @override
  String get goalTreeHere => 'Du är här';

  @override
  String get goalTreeAhead => 'På väg';

  @override
  String get goalTreeLocked => 'Kommer efter det nuvarande steget';

  @override
  String goalTreeIndicator(String name) {
    return 'Indikator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done av $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return '$left $unit kvar';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % av vägen';
  }

  @override
  String get goalTreeHint =>
      'Dra för att flytta, nyp för att zooma. Tryck på ett steg för att se det.';

  @override
  String get goalTreeRecenter => 'Gå dit du är';

  @override
  String get goalTreeShowAll => 'Visa hela trädet';

  @override
  String get goalTreeNoPath =>
      'Vissa indikatorer har ännu ingen väg, så deras gren visar bara indikatorn.';

  @override
  String get goalTreeNoJoins =>
      'Dina indikatorer går inte ihop än, så varje rot går direkt till målet.';

  @override
  String get goalTreeGenerate => 'Skapa väg';

  @override
  String get goalTreeGenerated => 'Vägen skapad';

  @override
  String get goalTreeRegenerate => 'Skapa vägen igen';

  @override
  String get goalTreeFixHint => 'Passar den här delen dig?';

  @override
  String get goalTreeAlreadyDone => 'Redan gjort';

  @override
  String get goalTreeTooVague => 'För vagt, dela upp det';

  @override
  String get goalTreeNotForMe => 'Inte för mig, ett annat sätt';

  @override
  String get goalTreeUpdated => 'Trädet uppdaterat';

  @override
  String get goalTreeRebuildTitle => 'Dela upp målet igen?';

  @override
  String get goalTreeRebuildBody =>
      'AI:n gör om trädet, så enkelt som möjligt, och dess delar ersätter målets indikatorer. Loggade framsteg försvinner.';

  @override
  String get planGoalsChanged =>
      'Dina mål har ändrats sedan planen gjordes, så vissa block hör till steg som inte finns längre.';

  @override
  String get planGoalsChangedRemake => 'Gör dagens plan igen';

  @override
  String indicatorBy(String date) {
    return 'senast $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % efter';
  }
}
