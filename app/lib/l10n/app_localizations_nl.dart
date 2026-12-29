// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get offlineBadge =>
      'Offline · je gegevens zijn op dit apparaat opgeslagen';

  @override
  String get activationRecovery => 'Hersteldag';

  @override
  String get activationSoft => 'Rustig tempo';

  @override
  String get activationNormal => 'Normale dag';

  @override
  String get activationIntense => 'Intensieve dag';

  @override
  String get activationSprint => 'Sprintmodus';

  @override
  String get actionWork => 'Werk';

  @override
  String get actionMeeting => 'Vergadering';

  @override
  String get actionExercise => 'Sport';

  @override
  String get actionMeal => 'Maaltijd';

  @override
  String get actionLearning => 'Leren';

  @override
  String get actionAdmin => 'Administratie';

  @override
  String get actionCreative => 'Creatief';

  @override
  String get actionRest => 'Rust';

  @override
  String get actionFree => 'Vrij';

  @override
  String get actionCommute => 'Reistijd';

  @override
  String get actionPersonal => 'Persoonlijk';

  @override
  String get slotMorning => 'De hele ochtend';

  @override
  String get slotAfternoon => 'De hele middag';

  @override
  String get slotEvening => 'De hele avond';

  @override
  String get slotAllDay => 'De hele dag';

  @override
  String get navToday => 'Vandaag';

  @override
  String get navObjectives => 'Doelen';

  @override
  String get navEvents => 'Evenementen';

  @override
  String get navWeek => 'Week';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get discardChangesTitle => 'Wijzigingen verwerpen?';

  @override
  String get discardChangesBody => 'Niet-opgeslagen wijzigingen gaan verloren.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get discard => 'Verwerpen';

  @override
  String get difficultyEasy => 'Makkelijk';

  @override
  String get difficultyModerate => 'Gemiddeld';

  @override
  String get difficultyHard => 'Moeilijk';

  @override
  String get difficultyVeryHard => 'Zeer moeilijk';

  @override
  String get difficultyUnreachable => 'Onhaalbaar';

  @override
  String get difficultyTitle => 'Moeilijkheid';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indicatoren zijn over de deadline en niet af.',
      one: '$count indicator is over de deadline en niet af.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Je hebt geen vrije tijd meer vóór $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Tot $date heb je $pct% van je vrije tijd nodig: dat past niet.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Tot $date gebruik je $pct% van je vrije tijd.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count evenementen vóór je deadlines',
      one: '$count evenement vóór je deadlines',
      zero: 'Geen evenementen vóór je deadlines',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count evenementen vóór je deadlines ($time gereserveerd)',
      one: '$count evenement vóór je deadlines ($time gereserveerd)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Je hebt $time per dag nodig';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Je hebt $time per dag vrij na je vaste rooster';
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
  String get ofGoal => 'van het doel';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Voortgangssnelheid: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Voortgangsversnelling: $value';
  }

  @override
  String get requiredLabel => 'Nodig:';

  @override
  String get onTrack => 'Op schema';

  @override
  String get behind => 'Achter';

  @override
  String get breakdownTitle => 'Plan van vandaag';

  @override
  String breakdownShort(Object time) {
    return '$time tekort · het dringendste eerst';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Je hebt $needed nodig van $free vrij';
  }

  @override
  String get breakdownStepTime => 'Beschikbare tijd';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time actief';
  }

  @override
  String get breakdownStepReps => 'Herhalingen van vandaag';

  @override
  String get breakdownNothingDue => 'Vandaag niets te doen';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining over, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Benodigde tijd';

  @override
  String breakdownTotal(Object time) {
    return 'Totaal: $time';
  }

  @override
  String get breakdownStepEvents => 'Evenementen';

  @override
  String get breakdownNoEvents => 'Geen vandaag';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time gereserveerd';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: geen duur, jij zoekt de tijd';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name voorbereiden (over $count dagen)',
      one: '$name voorbereiden (over $count dag)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Openstaande acties voor $name';
  }

  @override
  String get breakdownStepFixed => 'Vast rooster';

  @override
  String get breakdownNoFixed => 'Geen vast rooster';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'moest af op $date';
  }

  @override
  String get breakdownDeadlineToday => 'vandaag af';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tot $date, $count dagen',
      one: 'tot $date, $count dag',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Vrij voor indicatoren';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time evenementen';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time vast';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Niet genoeg tijd: $time tekort, het dringendste gaat eerst';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Alles past, $time over';
  }

  @override
  String get blockMarkDone => 'Markeren als klaar';

  @override
  String get blockMoveLater => 'Naar later verplaatsen';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Verplaats \"$label\" naar later';
  }

  @override
  String get blockSkip => 'Dit blok overslaan';

  @override
  String blockSkipRequest(Object label) {
    return 'Verwijder het blok \"$label\" en vul het gat op';
  }

  @override
  String get templatesLoadError =>
      'Kon de weeksjablonen niet laden. Probeer het opnieuw.';

  @override
  String get templatesTitle => 'Weeksjabloon';

  @override
  String get templatesSubtitle => 'Je referentieweek';

  @override
  String get templatesNew => 'Nieuw weeksjabloon';

  @override
  String get templatesEmpty => 'Geen weeksjablonen.';

  @override
  String get templatesEmptyHint =>
      'Markeer je vaste verplichtingen; het dagplan overlapt ze nooit.';

  @override
  String get objectivesLoadError =>
      'Kon de doelen niet laden. Probeer het opnieuw.';

  @override
  String get objectivesCreateWithAi => 'Maken met AI';

  @override
  String get objectivesNew => 'Nieuw doel';

  @override
  String get objectivesEmpty => 'Nog geen doelen.';

  @override
  String get objectivesEmptyHint => 'Stel een meetbaar doel met een deadline.';

  @override
  String get objectivesWriteSeveralWithAi => 'Schrijf er meerdere met AI';

  @override
  String get planMonthly => 'Maandelijks';

  @override
  String get planMonthlyPrice => '€ 4,99 / maand';

  @override
  String get planMonthlyDetail => 'Altijd opzegbaar.';

  @override
  String get planYearly => 'Jaarlijks';

  @override
  String get planYearlyPrice => '€ 39,99 / jaar';

  @override
  String get planYearlyDetail => 'Komt neer op € 3,33 per maand.';

  @override
  String get planYearlyBadge => 'Bespaar 33%';

  @override
  String get planLifetime => 'Levenslang';

  @override
  String get planLifetimePrice => '€ 99,99 eenmalig';

  @override
  String get planLifetimeDetail => 'Eén betaling, geen verlengingen.';

  @override
  String get premiumBenefit1 => 'Onbeperkte AI-dagplannen';

  @override
  String get premiumBenefit2 => 'Suggesties als een doel achterloopt';

  @override
  String get premiumFreePromise =>
      'Alle planning en herinneringen blijven voor altijd gratis. Premium dekt alleen de gehoste AI van DuaStella.';

  @override
  String get premiumActivated => 'Premium geactiveerd! Bedankt.';

  @override
  String get premiumNoPaymentYet =>
      'Nog geen betaling gevonden. Als je net hebt betaald, wacht een paar seconden.';

  @override
  String get premiumCheckFailed =>
      'Kon het abonnement niet controleren. Controleer je verbinding.';

  @override
  String get premiumCompleteInBrowser =>
      'Rond de betaling af in de browser en kom terug naar de app om te activeren.';

  @override
  String get premiumLinkCopied =>
      'Kon de browser niet openen. Betaallink naar het klembord gekopieerd.';

  @override
  String get premiumPaymentFailed =>
      'Kon de betaling niet afronden. Probeer het opnieuw.';

  @override
  String get premiumPending =>
      'Google Play wacht op de betaling. Premium wordt actief zodra die rond is.';

  @override
  String get premiumOtherAccount =>
      'Deze aankoop hoort bij een ander DuaStella-account. Log in met dat account om hem te gebruiken.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play is niet beschikbaar op dit apparaat.';

  @override
  String get premiumManage => 'Beheren';

  @override
  String get premiumActive => 'Premium actief';

  @override
  String get premiumThanks => 'Bedankt dat je Calendaria Duastella steunt.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Abonnement $plan. Bedankt dat je Calendaria Duastella steunt.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Maak van je doelen dagelijkse herhalingen.';

  @override
  String get processing => 'Bezig…';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get checking => 'Controleren…';

  @override
  String get premiumAlreadyPaid => 'Ik heb al betaald: abonnement controleren';

  @override
  String get aiModelEmpty => 'Het model mag niet leeg zijn.';

  @override
  String get aiSavedMissingKey =>
      'Instellingen opgeslagen. Er is nog een API-sleutel nodig om AI te gebruiken.';

  @override
  String get settingsSaved => 'Instellingen opgeslagen';

  @override
  String get saveError => 'Kon niet opslaan. Probeer het opnieuw.';

  @override
  String get settingsLoadError => 'Kon de instellingen niet laden.';

  @override
  String get retry => 'Opnieuw';

  @override
  String get aiProviderTitle => 'AI-aanbieder';

  @override
  String get saving => 'Opslaan…';

  @override
  String get save => 'Opslaan';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API-sleutel van $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'Het einde van de dag moet na het begin liggen.';

  @override
  String get settingsUsableHours => 'Bruikbare uren';

  @override
  String get settingsDefaultActivation => 'Standaardactivatie';

  @override
  String get settingsAdvanced => 'Geavanceerde opties';

  @override
  String get settingsContextSwitches => 'Contextwisselingen';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. per dag: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Overgangsbuffer: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energie';

  @override
  String get settingsPeakStart => 'Begin piek';

  @override
  String get settingsPeakEnd => 'Einde piek';

  @override
  String get settingsValleyStart => 'Begin dal';

  @override
  String get settingsValleyEnd => 'Einde dal';

  @override
  String get active => 'Actief';

  @override
  String get templateWhatTitle => 'Wat ga je doen?';

  @override
  String get templateWhatHint => 'bijv. Studeren voor het examen';

  @override
  String get next => 'Volgende';

  @override
  String get category => 'Categorie';

  @override
  String get back => 'Terug';

  @override
  String get templateWhenTitle => 'Hoe laat?';

  @override
  String get start => 'Begin';

  @override
  String get end => 'Einde';

  @override
  String get endAfterStart => 'De eindtijd moet na het begin liggen';

  @override
  String templateOverlaps(Object days) {
    return 'Overlapt een bestaand blok: $days';
  }

  @override
  String get templateRepeatOn => 'Herhalen op:';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get templateNameRequired =>
      'De naam van het weeksjabloon is verplicht.';

  @override
  String get templateDeleteTitle => 'Week verwijderen?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" en al zijn blokken worden definitief verwijderd.';
  }

  @override
  String get delete => 'Verwijderen';

  @override
  String get templateDeleteError =>
      'Kon het weeksjabloon niet verwijderen. Probeer het opnieuw.';

  @override
  String get templateNameHint => 'Naam van het weeksjabloon…';

  @override
  String get templateDeleteTooltip => 'Weeksjabloon verwijderen';

  @override
  String get templateNoBlocks => 'Geen blokken op deze dag';

  @override
  String get templateNoBlocksHint =>
      'Tik op \"Nieuw blok\" om je vaste verplichtingen toe te voegen.';

  @override
  String get templateDeleteBlock => 'Blok verwijderen';

  @override
  String get templateNewBlock => 'Nieuw blok';

  @override
  String get eventsLoadError =>
      'Kon de evenementen niet laden. Probeer het opnieuw.';

  @override
  String get eventsSubtitle => 'Belangrijke data van het jaar';

  @override
  String get eventsNew => 'Nieuw evenement';

  @override
  String get eventsEmpty => 'Geen jaarlijkse evenementen';

  @override
  String get eventsEmptyHint =>
      'Voeg verjaardagen, jubilea\nen andere terugkerende data toe.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen voorbereiding',
      one: '$count dag voorbereiding',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acties',
      one: '$count actie',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nieuwe vervolgactie';

  @override
  String get description => 'Beschrijving';

  @override
  String get eventPostActionHint => 'bijv. Een bedankbriefje sturen';

  @override
  String get eventDeadlineHours => 'Deadline (uren)';

  @override
  String get enterNumberAboveZero => 'Voer een getal groter dan 0 in';

  @override
  String get eventActionType => 'Soort actie';

  @override
  String get add => 'Toevoegen';

  @override
  String get eventDelete => 'Evenement verwijderen';

  @override
  String deleteConfirmBody(Object name) {
    return '\"$name\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get remove => 'Verwijderen';

  @override
  String get deleteError => 'Kon niet verwijderen. Probeer het opnieuw.';

  @override
  String get eventEdit => 'Evenement bewerken';

  @override
  String get name => 'Naam';

  @override
  String get eventNameHint => 'bijv. Jaarvergadering';

  @override
  String get requiredField => 'Verplicht';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Elk jaar';

  @override
  String get eventOneOff => 'Eenmalig';

  @override
  String get eventsSearchNow => 'Nu evenementen zoeken';

  @override
  String eventsSearchDone(int count) {
    return 'Gevonden voorgestelde evenementen: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Voeg eerst een doel toe om gerelateerde evenementen te zoeken.';

  @override
  String get eventsSearchLimit =>
      'Je hebt de zoeklimiet voor evenementen bereikt. Probeer het later opnieuw.';

  @override
  String get settingsEventLocation => 'Locatie voor evenementen';

  @override
  String get settingsCity => 'Stad';

  @override
  String get settingsCityHint => 'bijv. Amsterdam';

  @override
  String get settingsOnlineOnly => 'Alleen online evenementen';

  @override
  String get eventsSearchError =>
      'Kon geen evenementen zoeken. Probeer het opnieuw.';

  @override
  String get eventsSuggested => 'Voorgesteld';

  @override
  String get eventsSuggestedAdd => 'Toevoegen';

  @override
  String get eventsSuggestedAdded => 'Evenement toegevoegd aan je evenementen';

  @override
  String get eventsSuggestedAddError =>
      'Het evenement kon niet worden toegevoegd.';

  @override
  String get eventsSuggestedOpenLink => 'Link openen';

  @override
  String get eventsSuggestedOpenError => 'De link kon niet worden geopend.';

  @override
  String get eventSlot => 'Deel van de dag';

  @override
  String get eventSlotHelper => 'Blokkeert dat deel van de dag in het plan.';

  @override
  String get eventNoSlot => 'Geen deel van de dag';

  @override
  String get duration => 'Duur';

  @override
  String get eventDurationHelper =>
      'Die tijd wordt gereserveerd in het dagplan. Zonder duur: jij zoekt de tijd.';

  @override
  String get noDuration => 'Geen duur';

  @override
  String get eventDurationCustom => 'Aangepast…';

  @override
  String get durationHoursLabel => 'Uren';

  @override
  String get durationMinutesLabel => 'Minuten';

  @override
  String get eventDurationInvalid => 'Voer een duur in tussen 1 min en 24 u';

  @override
  String get eventPrepDaysLabel => 'Voorbereidingsdagen';

  @override
  String get enterNumberAtLeastZero => 'Voer een getal ≥ 0 in';

  @override
  String get moreOptions => 'Meer opties';

  @override
  String get goalColor => 'Kleur van het doel';

  @override
  String get eventMinActivation => 'Minimaal activatieniveau';

  @override
  String get eventNoMinimum => 'Geen minimum';

  @override
  String get notes => 'Notities';

  @override
  String get eventPostActions => 'Vervolgacties';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours u erna';
  }

  @override
  String get eventDeletePostAction => 'Vervolgactie verwijderen';

  @override
  String get eventAddPostAction => 'Vervolgactie toevoegen';

  @override
  String get upcomingLoadError =>
      'Kon de komende maanden niet laden. Probeer het opnieuw.';

  @override
  String get upcomingTitle => 'Komende maanden';

  @override
  String get upcomingLegendEvent => 'Evenement';

  @override
  String get upcomingLegendPlan => 'Opgeslagen plan';

  @override
  String get upcomingLegendFinish => 'Indicator voltooid';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Voltooit zijn herhalingen op $date';
  }

  @override
  String get upcomingNoEvents => 'Geen evenementen deze maand';

  @override
  String get builderNoneFound =>
      'Ik vond geen doelen in de tekst. Vertel iets meer over elk doel.';

  @override
  String get builderIntro =>
      'Schrijf je doelen zoals ze in je opkomen: één per regel of alles samen. De AI maakt elk doel met zijn indicatoren.';

  @override
  String get builderHint =>
      '5 kg afvallen voor de zomer\nDit jaar 12 boeken lezen\nBorstcrawl leren zwemmen';

  @override
  String get builderCreating => 'Aanmaken…';

  @override
  String get builderCreate => 'Doelen aanmaken';

  @override
  String get builderReviewIntro =>
      'Verwijder de doelen die je niet wilt. Je kunt ze later bewerken.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doelen aanmaken',
      one: '$count doel aanmaken',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Opnieuw schrijven';

  @override
  String get builderRemove => 'Doel verwijderen';

  @override
  String untilDate(Object date) {
    return 'tot $date';
  }

  @override
  String get stepByStep => 'Stap voor stap';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Deadline verstreken — je hebt nog $amount nodig van \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Je hebt $amount/dag nodig voor \"$name\" om op tijd te zijn.';
  }

  @override
  String get reloadError => 'Kon niet herladen. Probeer het opnieuw.';

  @override
  String get valueLogged => 'Waarde vastgelegd';

  @override
  String get invalidNumber => 'Ongeldig getal';

  @override
  String get indicatorUpdated => 'Indicator bijgewerkt';

  @override
  String get objectiveDelete => 'Doel verwijderen';

  @override
  String objectiveDeleteBody(Object name) {
    return '\"$name\", de indicatoren en de hele geschiedenis verwijderen?';
  }

  @override
  String get objectiveEdit => 'Doel bewerken';

  @override
  String get logProgress => 'Voortgang vastleggen';

  @override
  String get value => 'Waarde';

  @override
  String get enterValue => 'Voer een waarde in';

  @override
  String get noteOptional => 'Notitie (optioneel)';

  @override
  String get indicators => 'Indicatoren';

  @override
  String stepNumber(Object number) {
    return 'Stap $number';
  }

  @override
  String get currentLabel => 'Huidig:';

  @override
  String get history => 'Geschiedenis';

  @override
  String get noEntriesYet => 'Nog geen invoer';

  @override
  String get currentValue => 'Huidige waarde';

  @override
  String afterStep(Object name) {
    return 'Na: $name';
  }

  @override
  String get completed => 'Voltooid';

  @override
  String get currentStep => 'Huidige stap';

  @override
  String otherwiseDelays(Object name) {
    return 'Anders vertraagt het \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'De deadline van de indicator mag niet na die van het doel liggen';

  @override
  String get addAtLeastOneIndicator =>
      'Voeg minstens één indicator toe om het doel op te slaan';

  @override
  String get duplicateIndicatorNames =>
      'Sommige indicatoren hebben dezelfde naam';

  @override
  String get fillBeforeGenerating =>
      'Vul naam, eenheid en doel in voordat je genereert.';

  @override
  String get goalMustBeNumber => 'Het doel moet een geldig getal zijn.';

  @override
  String get replaceIndicatorsTitle => 'Indicatoren vervangen?';

  @override
  String get replaceIndicatorsBody =>
      'De huidige indicatoren worden vervangen door die van de AI.';

  @override
  String get replace => 'Vervangen';

  @override
  String get theGoal => 'Het doel';

  @override
  String get objectiveNameHint => 'Een sixpack, € 50k, Een partner…';

  @override
  String get objectiveDescriptionHint => 'Wat verandert dit doel in je leven?';

  @override
  String get unit => 'Eenheid';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Doel';

  @override
  String get mustBeAboveZero => 'Moet groter zijn dan 0';

  @override
  String get deadline => 'Deadline';

  @override
  String get initialValue => 'Beginwaarde';

  @override
  String get initialValueHint => 'Optioneel — leg nu het startpunt vast.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Acties die het bereiken van je doel onvermijdelijk maken.';

  @override
  String get noIndicatorsWarning =>
      'Geen indicatoren — het plan weet niet wat het moet inplannen.';

  @override
  String get stepByStepHint =>
      'Na elkaar, in deze volgorde: de volgende begint als de vorige klaar is.';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get createGoal => 'Doel aanmaken';

  @override
  String indicatorNumber(Object number) {
    return 'Indicator $number';
  }

  @override
  String get moveStepUp => 'Stap omhoog';

  @override
  String get moveStepDown => 'Stap omlaag';

  @override
  String get deleteIndicator => 'Indicator verwijderen';

  @override
  String get indicatorNameHint => '10.000 schaakpuzzels';

  @override
  String get actionDescription => 'Beschrijving van de actie';

  @override
  String get actionDescriptionHint => 'Tactiekpuzzels oplossen op Lichess';

  @override
  String get indicatorUnitHint => 'puzzels, boeken…';

  @override
  String get total => 'Totaal';

  @override
  String get invalid => 'Ongeldig';

  @override
  String get current => 'Huidig';

  @override
  String get minutesPerUnit => 'Minuten per eenheid';

  @override
  String get minutesPerUnitHint => 'bijv. 3 min per puzzel';

  @override
  String get indicatorDeadline => 'Deadline van de indicator';

  @override
  String get oncePerDay => 'Eén keer per dag';

  @override
  String get oncePerDayHint =>
      'Hooguit één herhaling per dag, voor dagelijkse gewoontes zoals 2 l water drinken';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingWelcomeTitle => 'Welkom bij Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Introductie bekijken';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSignedOut =>
      'Optioneel. Nodig voor Premium, zodat het op al je apparaten werkt.';

  @override
  String get accountSignIn => 'Inloggen';

  @override
  String get accountSignOut => 'Uitloggen';

  @override
  String get accountDelete => 'Account verwijderen';

  @override
  String get accountDeleteConfirm =>
      'Je account verwijderen? Een lopend Premium-abonnement wordt opgezegd en je account wordt van de server verwijderd. Je plannen blijven op dit apparaat.';

  @override
  String get accountDeleted => 'Account verwijderd.';

  @override
  String get accountDeleteError =>
      'Kan het account niet verwijderen. Probeer het opnieuw.';

  @override
  String accountSignedInAs(Object email) {
    return 'Ingelogd als $email';
  }

  @override
  String get signInIntro =>
      'Log in met je e-mail en wachtwoord. Nieuw hier? Kies een wachtwoord van minstens 8 tekens en maak je account aan.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Code versturen';

  @override
  String signInCodeSent(Object email) {
    return 'We hebben een code van 6 cijfers naar $email gestuurd. Vul hem hieronder in.';
  }

  @override
  String get signInCode => 'Code van 6 cijfers';

  @override
  String get signInResend => 'Nieuwe code versturen';

  @override
  String get signInChangeEmail => 'Ander e-mailadres gebruiken';

  @override
  String get signInErrorEmail => 'Vul een geldig e-mailadres in.';

  @override
  String get signInErrorCode => 'Die code is onjuist of verlopen.';

  @override
  String get signInErrorTooSoon =>
      'Wacht een minuut voordat je een nieuwe code vraagt.';

  @override
  String get signInErrorTooMany =>
      'Te veel pogingen. Vraag later een nieuwe code.';

  @override
  String get signInErrorUnavailable =>
      'Inloggen is nu niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get signInErrorNetwork =>
      'Kan de server niet bereiken. Controleer je verbinding.';

  @override
  String get signInPassword => 'Wachtwoord';

  @override
  String get signInCreateAccount => 'Account aanmaken';

  @override
  String get signInUseCode => 'Stuur me liever een code per e-mail';

  @override
  String get signInErrorPassword => 'Verkeerd e-mailadres of wachtwoord.';

  @override
  String get signInErrorPasswordLength =>
      'Het wachtwoord moet minstens 8 tekens hebben.';

  @override
  String get signInErrorExists =>
      'Er is al een account met dit e-mailadres. Log in met het wachtwoord ervan.';

  @override
  String get premiumSignInNeeded =>
      'Log in om Premium te gebruiken: het blijft bij je account, op al je apparaten.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella plant je dag op basis van je doelen, je datums, je routine en je energie. Voor je planningen gebruikt de app AI.';

  @override
  String get howtoWelcomeText =>
      'Zo gebruik je de app, in 3 snelle stappen: schrijf je doelen op, vul je vaste week in en voeg je gebeurtenissen van het jaar toe. Daarna plant de app elke dag voor je.';

  @override
  String get howtoObjectivesTitle => '1. Schrijf je doelen op';

  @override
  String howtoObjectivesText(Object tab) {
    return 'In ‘$tab’ schrijf je op wat je wilt bereiken en wanneer, bijvoorbeeld ‘12 boeken lezen vóór december’. De app berekent hoeveel je elke dag moet doen.';
  }

  @override
  String get howtoWeekTitle => '2. Vul je vaste week in';

  @override
  String howtoWeekText(Object tab) {
    return 'In ‘$tab’ vul je je vaste week in: werk, lessen, sport, familie… Elk dagplan houdt rekening met die uren.';
  }

  @override
  String get howtoEventsTitle => '3. Voeg je gebeurtenissen van het jaar toe';

  @override
  String howtoEventsText(Object tab) {
    return 'In ‘$tab’ voeg je verjaardagen, examens of verlengingen toe. De app bereidt je vooraf voor en herinnert je aan wat daarna komt.';
  }

  @override
  String get howtoTodayTitle => 'Je plan, elke dag';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'In ‘$tab’ krijg je het dagplan: tik op ‘$button’, vink elk blok af en pas het aan als je plannen veranderen.';
  }

  @override
  String get howtoNotifTitle => 'Herinneringen';

  @override
  String get howtoNotifText =>
      'Sta meldingen toe en de app laat je weten wanneer elk blok van je plan begint.';

  @override
  String get howtoNotifAllow => 'Meldingen toestaan';

  @override
  String get howtoNotifAllowed => 'Meldingen toegestaan.';

  @override
  String get howtoNotifLater =>
      'Je kunt herinneringen later aanzetten in Instellingen.';

  @override
  String get howtoAccountTitle => 'Je account (optioneel)';

  @override
  String get howtoAccountText =>
      'Je kunt de app zonder account gebruiken. Voor Premium (AI-plannen en echte evenementen voor je doelen) maak je een gratis account met Google of je e-mail.';

  @override
  String get howtoStartSetup => 'Begin met instellen';

  @override
  String guideStepOf(int n, int total) {
    return 'Stap $n van $total';
  }

  @override
  String get guideObjectivesTitle => 'Schrijf hier je doelen op';

  @override
  String get guideObjectivesText =>
      'Tik bovenaan op + en schrijf op wat je wilt bereiken en wanneer.';

  @override
  String get guideEventsTitle => 'Voeg hier je gebeurtenissen van het jaar toe';

  @override
  String get guideEventsText =>
      'Tik bovenaan op + en voeg verjaardagen, examens of verlengingen toe.';

  @override
  String get guideTodayStepTitle => 'Maak je dag';

  @override
  String guideTodayStepText(String button) {
    return 'Tik op ‘$button’ en de app maakt het plan van vandaag met alles wat je hebt ingesteld.';
  }

  @override
  String get guideTodayTitle => 'Alles klaar!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Dit is ‘$tab’: tik op ‘$button’ voor het plan van vandaag. Je krijgt een herinnering als elk onderdeel begint.';
  }

  @override
  String get guideWaiting => 'Voeg er minstens één toe om verder te gaan.';

  @override
  String get guideSkipStep => 'Overslaan';

  @override
  String get guideDone => 'Klaar';

  @override
  String get guideExit => 'Gids sluiten';

  @override
  String get settingsWakeTime => 'Opstaan';

  @override
  String get settingsBedTime => 'Bedtijd';

  @override
  String get settingsPlanFrom => 'Plannen vanaf';

  @override
  String get settingsPlanUntil => 'Plannen tot';

  @override
  String get settingsWindowOutsideDay =>
      'De planbare uren moeten tussen je opstaantijd en bedtijd liggen.';

  @override
  String get guideObjectivesWaiting =>
      'Voeg een doel met een deadline en een meetwaarde toe om verder te gaan.';

  @override
  String get settingsNotifications => 'Herinneringen';

  @override
  String get settingsNotificationsHint =>
      'Een melding als elk blok van je plan begint.';

  @override
  String get settingsCalendarSync => 'Agenda-synchronisatie';

  @override
  String get settingsCalendarSyncHint =>
      'Standaard uit. Gebruikt de Google-, Apple- of Outlook-agenda\'s op deze telefoon.';

  @override
  String get settingsCalendarRead => 'Mijn agenda\'s lezen';

  @override
  String get settingsCalendarReadHint =>
      'Je plan overlapt nooit met je afspraken.';

  @override
  String get settingsCalendarWrite => 'Het plan in een DuaStella-agenda zetten';

  @override
  String get settingsCalendarCleanupTitle => 'De DuaStella-agenda verwijderen?';

  @override
  String get settingsCalendarCleanupBody =>
      'Het plan wordt er niet meer in geschreven. De DuaStella-agenda en de afspraken erin van deze telefoon verwijderen? Je andere agenda\'s worden niet gewijzigd.';

  @override
  String get settingsCalendarCleanupKeep => 'Behouden';

  @override
  String get settingsCalendarWriteHint =>
      'Je andere agenda\'s worden nooit gewijzigd.';

  @override
  String get settingsCalendarPick => 'Agenda\'s om te controleren';

  @override
  String get settingsCalendarNoAccess =>
      'Geen toegang tot je agenda\'s. Tik om het toe te staan.';

  @override
  String get todayExternalEventLabel => 'Agenda-afspraak';

  @override
  String get blockEventLabel => 'Afspraak';

  @override
  String get todayExternalEventBusy => 'Bezet';

  @override
  String get settingsCoachMode => 'Zachte coach';

  @override
  String get settingsCoachModeHint =>
      'Voor als beginnen moeilijk is: een seintje 5 minuten voor elk blok en een \"Nog bezig?\" als het afloopt.';

  @override
  String get syncKeyTitle => 'Versleuteling van synchronisatie';

  @override
  String get syncKeySignedOut =>
      'Log in om end-to-end versleutelde synchronisatie tussen je apparaten in te stellen.';

  @override
  String get syncKeyNone =>
      'Je gegevens worden op dit apparaat versleuteld voordat ze worden gesynchroniseerd, met een sleutel die alleen je apparaten hebben. Maak de sleutel op je eerste apparaat en voer dezelfde in op de andere.';

  @override
  String get syncKeyCreate => 'Sleutel maken';

  @override
  String get syncKeyEnter => 'Ik heb al een sleutel';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Sleutel ingesteld op dit apparaat · vingerafdruk $fingerprint. Elk apparaat met dezelfde sleutel toont dezelfde vingerafdruk.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Dit apparaat kon de sleutel niet veilig opslaan. Voer hem opnieuw in nadat je de app opnieuw hebt gestart.';

  @override
  String get syncKeyOffline =>
      'Offline. De sleutel blijft op dit apparaat en wordt gebruikt zodra je weer online bent.';

  @override
  String get syncKeyRemove => 'Sleutel van dit apparaat verwijderen';

  @override
  String get syncKeyRemoveConfirm =>
      'Synchronisatie stopt op dit apparaat tot je de sleutel opnieuw invoert. Je gegevens hier worden niet verwijderd.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Dit is je herstelcode. Schrijf hem op of bewaar hem in een wachtwoordmanager: je hebt hem nodig op je andere apparaten, en niemand, ook wij niet, kan hem herstellen. Je kunt hem vervangen door een eigen wachtzin van minstens $count tekens.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Voer de herstelcode of wachtzin in die je op je eerste apparaat hebt gemaakt.';

  @override
  String get syncKeyField => 'Herstelcode of wachtzin';

  @override
  String get syncKeyCopy => 'Kopiëren';

  @override
  String get syncKeyCopied => 'Gekopieerd';

  @override
  String get syncKeySavedCheck => 'Ik heb hem veilig bewaard';

  @override
  String syncKeyTooShort(Object count) {
    return 'Gebruik minstens $count tekens.';
  }

  @override
  String get syncKeyDeriving => 'Sleutel wordt gemaakt…';

  @override
  String get syncKeyError =>
      'De sleutel kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String get syncTitle => 'Synchronisatie';

  @override
  String get syncSwitchHint =>
      'Versleutel je plannen, doelen, afspraken en instellingen op dit apparaat en synchroniseer ze met je andere apparaten.';

  @override
  String get syncNever => 'Nog niet gesynchroniseerd';

  @override
  String syncLastSync(Object time) {
    return 'Laatst gesynchroniseerd: $time';
  }

  @override
  String get syncSyncing => 'Synchroniseren…';

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String syncPending(Object count) {
    return 'Wijzigingen die nog verzonden moeten worden: $count';
  }

  @override
  String get syncSignedOut =>
      'Log in om tussen je apparaten te synchroniseren.';

  @override
  String get syncNeedsKey =>
      'Stel hieronder de synchronisatiesleutel in om te beginnen.';

  @override
  String get syncOffline =>
      'Offline. Je wijzigingen zijn op dit apparaat opgeslagen en worden verzonden zodra je weer online bent.';

  @override
  String syncWrongKey(Object count) {
    return 'Wijzigingen van een ander apparaat die niet ontsleuteld konden worden: $count. Controleer of alle apparaten dezelfde sleutelvingerafdruk tonen.';
  }

  @override
  String get syncStorageFull =>
      'De synchronisatieopslag van je account is vol.';

  @override
  String get syncServerError =>
      'Synchronisatie mislukt. Er wordt zo opnieuw geprobeerd.';

  @override
  String get privacyHeadline => 'Jouw gegevens blijven van jou';

  @override
  String get privacyOfflineTitle => 'Werkt offline';

  @override
  String get privacyOfflineText =>
      'De hele app draait op je apparaat. Plan je dag, bewerk doelen en krijg herinneringen zonder verbinding; wijzigingen worden gesynchroniseerd zodra je weer online bent.';

  @override
  String get privacySyncTitle => 'Synchroniseert privé';

  @override
  String get privacySyncText =>
      'Je telefoon, computer en browser delen dezelfde plannen, end-to-end versleuteld met een sleutel die alleen je apparaten hebben. Onze server bewaart gegevens die hij niet kan lezen.';

  @override
  String get privacyKeyTitle => 'Je AI-sleutel verlaat nooit je apparaat';

  @override
  String get privacyKeyText =>
      'Gebruik je eigen AI-sleutel: die blijft in de beveiligde opslag van je apparaat en gaat alleen naar je AI-aanbieder, nooit naar onze server en nooit mee in de synchronisatie.';

  @override
  String get signInTitle => 'Inloggen of account maken';

  @override
  String get signInAccountIntro =>
      'Een account maken en inloggen is dezelfde stap: de eerste keer wordt je account gemaakt. Je plannen blijven op deze telefoon.';

  @override
  String get signInWithGoogle => 'Doorgaan met Google';

  @override
  String get signInOr => 'of';

  @override
  String get signInWithEmail => 'Doorgaan met e-mail';

  @override
  String get notifChannelName => 'Planherinneringen';

  @override
  String get notifChannelDescription =>
      'Een melding als elk blok van je dagplan begint.';

  @override
  String get notifDefaultTitle => 'Tijd voor je volgende blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Nu: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Begint over 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Nog mee bezig?';

  @override
  String get notifActionDone => 'Klaar';

  @override
  String get notifActionMoveLater => 'Naar later verplaatsen';

  @override
  String get progressAndDate => 'Voortgang en datum';

  @override
  String get planLoadError => 'Kon het plan niet laden. Probeer het opnieuw.';

  @override
  String get pickDay => 'Kies een dag';

  @override
  String get blockStateSaveError =>
      'Kon de status van het blok niet opslaan. Probeer het opnieuw.';

  @override
  String get indicatorProgressSaveError =>
      'Kon de voortgang van de indicator niet opslaan. Probeer het opnieuw.';

  @override
  String get dataLoadError =>
      'Kon de gegevens niet laden. Probeer het opnieuw.';

  @override
  String get generatePlanToday => 'Plan voor vandaag genereren';

  @override
  String generatePlanForDate(Object date) {
    return 'Plan voor $date genereren';
  }

  @override
  String get activationLevel => 'Activatieniveau';

  @override
  String get noWeekTemplate => 'Geen weeksjabloon';

  @override
  String get restrictionsToday => 'Beperkingen van vandaag (optioneel)';

  @override
  String restrictionsForDate(Object date) {
    return 'Beperkingen voor $date (optioneel)';
  }

  @override
  String get restrictionsHint =>
      'Bijv.: Geen vergaderingen voor 10 uur… (gelezen door de AI)';

  @override
  String get generatePlan => 'Plan genereren';

  @override
  String get startOverTitle => 'Opnieuw beginnen?';

  @override
  String get startOverBody => 'Het huidige plan wordt vervangen.';

  @override
  String get previousDay => 'Vorige dag';

  @override
  String get nextDay => 'Volgende dag';

  @override
  String get noPlanToday => 'Geen plan voor vandaag';

  @override
  String noPlanForDate(Object date) {
    return 'Geen plan voor $date';
  }

  @override
  String get noPlanHint =>
      'Genereer een persoonlijk plan\nom je dag te beginnen.';

  @override
  String get generating => 'Genereren…';

  @override
  String get generateMyPlanToday => 'Mijn plan voor vandaag genereren';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Mijn plan voor $date genereren';
  }

  @override
  String timeRemaining(Object time) {
    return 'Nog $time van het plan';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done van $total blokken',
      one: '$done van $total blok',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Past vandaag niet';

  @override
  String get addError => 'Kon niet toevoegen. Probeer het opnieuw.';

  @override
  String get onlyTodayBlocks =>
      'Je kunt alleen de blokken van vandaag afvinken.';

  @override
  String get howThisScheduleWasMade => 'Hoe dit schema is gemaakt';

  @override
  String get adjusting => 'Aanpassen…';

  @override
  String get adjustPlan => 'Plan aanpassen';

  @override
  String get adjustHint => 'Bijv.: Sport naar de middag, een dutje toevoegen…';

  @override
  String get applyAdjustment => 'Aanpassing toepassen';

  @override
  String get startOver => 'Opnieuw beginnen';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Een blok overlapte de vaste verplichting (\"$description\", $time) en is verwijderd.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Een vaste verplichting (\"$description\", $time) is door de AI verplaatst, ingekort of verwijderd; ze is automatisch hersteld.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Je agenda zit vandaag vol: zoek een moment voor \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokken die geen indicatoren waren, zijn verwijderd.',
      one: '$count blok dat geen van je indicatoren was, is verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Er is geen API-sleutel ingesteld voor $provider. Voeg hem toe in Instellingen om plannen met AI te genereren.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'De AI gaf een antwoord in een onverwacht formaat. Probeer het opnieuw.';

  @override
  String errorAiService(Object code) {
    return 'De AI-dienst gaf een fout (code $code). Probeer het over een paar minuten opnieuw.';
  }

  @override
  String get errorAiUnreadable =>
      'De AI gaf een antwoord dat niet te begrijpen was. Probeer het opnieuw.';

  @override
  String get errorAiTimeout =>
      'Het AI-verzoek duurde te lang. Probeer het opnieuw.';

  @override
  String get errorAiConnection =>
      'Kon geen verbinding maken met de AI-dienst. Controleer je internetverbinding en probeer het opnieuw.';

  @override
  String get errorUnexpected =>
      'Er is een onverwachte fout opgetreden. Probeer het opnieuw.';

  @override
  String warnActivationRaised(Object level) {
    return 'Activatieniveau verhoogd naar \"$level\" vanwege een komend evenement.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'De indicatoren hebben vandaag $needed min nodig, maar er is maar $available min beschikbaar; $missing min tekort.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Contextwisselingen: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Actieve tijd ($active min) onder het minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Actieve tijd ($active min) boven het maximum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Schema gemaakt in de app, zonder AI: eerst je vaste verplichtingen en evenementen; daarna elk doel in één aaneengesloten blok, het verst achterlopende eerst';

  @override
  String localPlanPeak(Object time) {
    return ', denkwerk in je energiepiek ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' en sport in je energiedal ($time)';
  }

  @override
  String get templateAiButton => 'Mijn rooster schrijven';

  @override
  String get templateAiTitle => 'Beschrijf je vaste rooster';

  @override
  String get templateAiHint =>
      'Bijv.: Werk 8:00–17:00 maandag tot vrijdag, sportschool dinsdag en donderdag 19:00–20:30';

  @override
  String get templateAiCreate => 'Blokken maken';

  @override
  String templateAiAdded(int count) {
    return 'Toegevoegde blokken: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Niet toegevoegd omdat ze overlappen: $count';
  }

  @override
  String get templateAiNone =>
      'Geen rooster gevonden. Probeer het met dagen en tijden.';

  @override
  String get templateAiOrImage =>
      'Of voeg een foto of screenshot van je rooster toe.';

  @override
  String get templateAiGallery => 'Galerij';

  @override
  String get templateAiCamera => 'Camera';

  @override
  String get templateAiImageAdded => 'Afbeelding toegevoegd';

  @override
  String get templateAiImageRemove => 'Afbeelding verwijderen';

  @override
  String get eventsSearchPremiumOnly =>
      'Je hebt Premium nodig om deze functie te gebruiken. Premium vindt echte evenementen bij jou in de buurt die bij je doelen passen.';

  @override
  String get eventsSearchSeePremium => 'Bekijk Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Evenementen voor je doelen';

  @override
  String get eventsPremiumTeaserText =>
      'Met Premium ontdek je alle echte evenementen die bij je doelen passen (toernooien, taaluitwisselingen, hardloopwedstrijden…) bij jou in de buurt of online, met datum en link, en voeg je ze met één tik toe aan je plan.';

  @override
  String get aiChoiceTitle => 'Welke AI wil je gebruiken?';

  @override
  String get aiChoiceText =>
      'Je kunt dit altijd wijzigen in Instellingen → AI.';

  @override
  String get aiModeDuaStella => 'DuaStella-AI';

  @override
  String get aiModeDuaStellaText =>
      'Niets in te stellen: de AI draait op onze server. Vereist een account en Premium.';

  @override
  String get aiModeOwnKey => 'Mijn eigen sleutel';

  @override
  String get aiModeOwnKeyText =>
      'Plak je Anthropic- of OpenAI-sleutel. Jij betaalt ervoor, en hij wordt alleen op deze telefoon bewaard.';

  @override
  String get aiModeLater => 'Later';

  @override
  String get aiModeLaterText =>
      'De app werkt zonder AI, met plannen volgens regels. Je kunt dit wijzigen in Instellingen → AI.';

  @override
  String get aiKeyCheck => 'Controleren en opslaan';

  @override
  String get aiKeyChecking => 'Controleren…';

  @override
  String get aiKeyValid => 'De sleutel werkt en is opgeslagen';

  @override
  String get aiKeyInvalid =>
      'Die sleutel werkt niet. Controleer hem en probeer het opnieuw.';

  @override
  String get errorAiOff =>
      'Geen AI gekozen. Kies er een in Instellingen → AI om dit te gebruiken.';

  @override
  String get errorAiNeedsAccount =>
      'De DuaStella-AI vereist een account. Log in via Instellingen.';

  @override
  String get errorAiNeedsPremium =>
      'De DuaStella-AI hoort bij Premium. Neem Premium of gebruik je eigen sleutel in Instellingen → AI.';

  @override
  String get notNow => 'Niet nu';

  @override
  String get planFree => 'Gratis';

  @override
  String get planFreeDetail =>
      'Doelen, routines, jaardata, dagplannen en herinneringen, voor altijd gratis. Plannen volgens regels of met je eigen sleutel.';

  @override
  String get onboardingAccountRequiredTitle => 'Je account';

  @override
  String get onboardingAccountRequiredText =>
      'De DuaStella-AI draait op onze server, dus er is een account nodig. Log in met Google of met je e-mail.';

  @override
  String get onboardingPlansTitle => 'Kies je abonnement';

  @override
  String get onboardingFreeNeedsPremium =>
      'De DuaStella-AI heeft Premium nodig. Kies een andere AI-optie.';

  @override
  String get onboardingSignInTitle => 'Maak je account aan';

  @override
  String get onboardingSignInText =>
      'Log in om te beginnen. Je eerste AI-voorbeeld is van ons.';

  @override
  String get demoTitle => 'Wat is een doel dat je hebt?';

  @override
  String get demoText =>
      'Alles mag: groot, klein of een beetje gek. Schrijf het op en zie hoe DuaStella het waar zou maken.';

  @override
  String get demoHint => 'bv. Italiaans spreken voor de zomer';

  @override
  String get demoButton => 'Laat zien';

  @override
  String get demoLoading => 'Je doel wordt gepland…';

  @override
  String demoBy(String date) {
    return 'Uiterlijk $date';
  }

  @override
  String get demoMetricsTitle => 'Meetbare acties';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min per keer';
  }

  @override
  String get demoStepsTitle => 'Stappen';

  @override
  String get demoSavedForLater =>
      'Als je je doelen instelt, staat dit doel klaar om op te slaan.';

  @override
  String get demoUsed => 'Je hebt je gratis voorbeeld al gebruikt.';

  @override
  String get demoError =>
      'We konden je voorbeeld niet maken. Probeer het opnieuw of schrijf je doel anders op.';

  @override
  String get demoSkip => 'Overslaan';

  @override
  String get starterTitle => 'Begin met een sjabloon';

  @override
  String get starterHint =>
      'Eén tik en het is ingevuld. Pas aan wat je wilt en sla op.';

  @override
  String get starterHoursApplied => 'Ingevuld. Controleer de tijden en sla op.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Kantoor 9–17';

  @override
  String get starterShift => 'Ploegendienst (6–14)';

  @override
  String get starterFreelancer => 'Zzp\'er';

  @override
  String get starterBlockClasses => 'Lessen';

  @override
  String get starterBlockShift => 'Dienst';

  @override
  String get starterObjLanguage => 'Een taal leren';

  @override
  String get starterObjRun => '10 km hardlopen';

  @override
  String get starterObjExam => 'Voor een examen slagen';

  @override
  String get starterObjReading => '6 boeken lezen';

  @override
  String get starterMetricLessons => 'Taallessen';

  @override
  String get starterMetricRuns => 'Trainingslopen';

  @override
  String get starterMetricStudy => 'Studiesessies';

  @override
  String get starterMetricReading => 'Leessessies';

  @override
  String get starterUnitLessons => 'lessen';

  @override
  String get starterUnitRuns => 'loopjes';

  @override
  String get starterUnitSessions => 'sessies';

  @override
  String get starterUnitBooks => 'boeken';

  @override
  String get guideFreeTimeTotal => 'per week voor je doelen';

  @override
  String get guideFitTitle => 'Passen je doelen?';

  @override
  String get guideFitFits =>
      'Ze passen. Je plannen verdelen het werk over je vrije tijd.';

  @override
  String get guideFitTight =>
      'Het is krap. Het kan, maar met weinig marge: elke verloren dag telt.';

  @override
  String get guideFitNoFit =>
      'Zo passen ze niet. Schuif een deadline op, verlaag een doel of verwijder een doel.';

  @override
  String get guideFitReview => 'Doelen bekijken';

  @override
  String get guideContinueAnyway => 'Toch doorgaan';

  @override
  String get demoUnavailable =>
      'Het AI-voorbeeld is nu niet beschikbaar. Tik op Overslaan om verder te gaan: je doelen kun je later instellen.';

  @override
  String get demoBusy =>
      'De AI is nu bezet. Probeer het over een minuut opnieuw of tik op Overslaan.';

  @override
  String get demoLoadingProfile =>
      'Ik stel me iemand voor die het al bereikt heeft…';

  @override
  String get demoLoadingActions =>
      'Ik maak er acties van die je kunt herhalen en meten…';

  @override
  String get demoLoadingSteps => 'Ik zet de stappen op volgorde…';

  @override
  String get introHoursTitle => 'Wanneer begint en eindigt je dag?';

  @override
  String get introHoursText =>
      'Tik om in te stellen wanneer je opstaat en wanneer je gaat slapen.';

  @override
  String get introHoursAwake => 'wakker per dag';

  @override
  String get introHoursNote =>
      'Je plannen beginnen 30 minuten na het opstaan en eindigen 30 minuten voor het slapengaan. Je kunt dit verfijnen in Instellingen.';

  @override
  String get introHoursTooShort =>
      'Laat minstens 2 uur tussen opstaan en slapengaan.';

  @override
  String get introWeekTitle => 'Hoe ziet je gewone week eruit?';

  @override
  String introWeekText(String tab) {
    return 'Kies de week die het meest op die van jou lijkt. Elk blok kun je later aanpassen in ‘$tab’.';
  }

  @override
  String get introWeekExisting =>
      'Je hebt al een vaste week. Je kunt de blokken hier of later aanpassen.';

  @override
  String get introWeekAdjust => 'Blokken aanpassen';

  @override
  String introGoalNeeds(String goal, String time) {
    return '‘$goal’ vraagt ongeveer $time per week.';
  }

  @override
  String get introGoalFits => 'Het past, met ruimte over.';

  @override
  String get introGoalTight => 'Het past, maar net: elke verloren dag telt.';

  @override
  String get introGoalNoFit =>
      'Zo past het niet. Bij het opslaan kun je de deadline opschuiven of het doel verlagen.';

  @override
  String get aiRecommended => 'Aanbevolen';

  @override
  String get recapTitle => 'Je vooruitgang van gisteren';

  @override
  String get recapIntro =>
      'Dit deed je gisteren en zoveel dichterbij bracht het je:';

  @override
  String recapReps(String done, String progress) {
    return '$done gisteren · nu $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · doel $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% dichter bij het doel';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% dichter bij het doel van deze indicator';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Doel · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Aan de slag';

  @override
  String get catchUpTitle => 'Bijwerken';

  @override
  String get catchUpIntro =>
      'Hoe gingen deze blokken van de afgelopen dagen? Je voortgang wordt gecorrigeerd voordat vandaag wordt gepland.';

  @override
  String get catchUpDone => 'Gedaan';

  @override
  String get catchUpPart => 'Deels';

  @override
  String get catchUpSkipped => 'Overgeslagen';

  @override
  String catchUpReps(String count) {
    return '$count herhalingen gepland';
  }

  @override
  String get catchUpRepsDone => 'Gedane herhalingen';

  @override
  String get catchUpContinue => 'Vandaag plannen';

  @override
  String get reviewChip => 'Indicatoren klaar · hoe ging het?';

  @override
  String get reviewAchievedChip => 'Behaald';

  @override
  String get reviewMissedChip => 'Niet behaald';

  @override
  String get reviewTitle => 'Alle indicatoren klaar 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Heb je „$goal” behaald?';
  }

  @override
  String get reviewYes => 'Ja, behaald';

  @override
  String get reviewNo => 'Niet helemaal';

  @override
  String get reviewWhatWrong => 'Wat ging er mis?';

  @override
  String get reviewWhatWrongHint =>
      'Bijv. ik heb alle lessen gedaan maar kan nog steeds geen gesprek voeren';

  @override
  String get reviewNewWithAi => 'Nieuw doel met AI';

  @override
  String get reviewRetry => 'Zelf opnieuw proberen';

  @override
  String get reviewJustSave => 'Alleen opslaan';

  @override
  String get reviewCongrats => 'Gefeliciteerd! Doel behaald.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mijn doel was „$goal”. Ik heb alle indicatoren gehaald maar het doel niet. Wat er misging: $note. Maak een nieuw doel voor me dat dat oplost.';
  }

  @override
  String get getsFasterWithPractice => 'Gaat sneller met oefening';

  @override
  String get getsFasterWithPracticeHint =>
      'Elke herhaling duurt iets korter dan de vorige (tot de helft), dus er passen er meer in een dag';

  @override
  String get eventsLocationAsk =>
      'Waar zoeken we naar evenementen? We gebruiken het alleen om evenementen te zoeken; je kunt het wijzigen in Instellingen.';

  @override
  String get eventsUseMyLocation => 'Mijn locatie gebruiken';

  @override
  String get eventsLocationFailed =>
      'Je locatie kon niet worden bepaald. Typ je stad.';

  @override
  String get eventsSearching =>
      'Het web doorzoeken naar evenementen voor je doelen… dit kan tot een minuut duren.';

  @override
  String get settingsGroupDay => 'Jouw dag';

  @override
  String get settingsGroupNotifications => 'Meldingen';

  @override
  String get settingsGroupCalendar => 'Agenda en evenementen';

  @override
  String get settingsGroupAccount => 'Account en synchronisatie';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Evenementen zoeken';

  @override
  String get eventFinderSearch => 'Zoeken';

  @override
  String get eventFinderAllGoals => 'Alle doelen';

  @override
  String get eventFinderWhen => 'Wanneer';

  @override
  String get eventFinderWhere => 'Waar';

  @override
  String get eventFinderAnyDay => 'Elke dag';

  @override
  String get eventFinderWeekdays => 'Dagen van de week';

  @override
  String get eventFinderPeriod => 'Datums';

  @override
  String get eventFinderThisWeekend => 'Dit weekend';

  @override
  String get eventFinderNext2Weeks => 'Komende 2 weken';

  @override
  String get eventFinderThisMonth => 'Deze maand';

  @override
  String get eventFinderNext3Months => 'Komende 3 maanden';

  @override
  String get eventFinderDistance => 'Afstand';

  @override
  String get eventFinderAnyDistance => 'Elke afstand';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Lijst';

  @override
  String get eventFinderMap => 'Kaart';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Kies wanneer, waar en welke doelen, en tik dan op Zoeken.';

  @override
  String get eventFinderNoMatch =>
      'Geen evenementen die bij deze filters passen.';

  @override
  String eventFinderAway(int km) {
    return '$km km verderop';
  }

  @override
  String get eventFinderApply => 'Toepassen';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online of niet op de kaart: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Nog geen evenementen voor dit doel. Tik op Zoeken om ze te vinden.';

  @override
  String get eventFinderSeeAll => 'Alles bekijken';

  @override
  String get generateMonth => 'Maand genereren';

  @override
  String generateMonthTitle(String month) {
    return '$month plannen';
  }

  @override
  String get generateMonthIntro =>
      'Elke dag van vandaag tot het einde van de maand wordt gepland zoals één dag: je uren, de herhalingen die nodig zijn, evenementen en je weeksjabloon. Elke dag telt de herhalingen van de dagen ervoor mee.';

  @override
  String get generateMonthKeepExisting => 'Al geplande dagen behouden';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Dag $done van $total plannen…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Geplande dagen: $count';
  }

  @override
  String get generateMonthNothing => 'Elke dag van deze maand had al een plan.';

  @override
  String get settingsWhatsNew => 'Wat is er nieuw';

  @override
  String get changelogLoadError =>
      'Het nieuws kon niet worden geladen. Probeer het opnieuw.';

  @override
  String get changelogViewOnWebsite => 'Bekijk op de website';

  @override
  String get settingsFeedback => 'Feedback sturen / Probleem melden';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Probleem';

  @override
  String get feedbackMessage => 'Bericht';

  @override
  String get feedbackMessageRequired => 'Schrijf een bericht.';

  @override
  String get feedbackEmail => 'E-mail voor een antwoord (optioneel)';

  @override
  String get feedbackSend => 'Versturen';

  @override
  String get feedbackSent => 'Bedankt! Je bericht is verstuurd.';

  @override
  String get feedbackSendError =>
      'Je bericht kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get feedbackAttachSettings =>
      'Mijn planinstellingen bijvoegen (geanonimiseerd)';

  @override
  String get feedbackAttachedPreview => 'Wordt met je bericht meegestuurd:';

  @override
  String get eventAiButton => 'Mijn evenement schrijven';

  @override
  String get eventAiTitle => 'Beschrijf je evenement';

  @override
  String get eventAiHint =>
      'Bijv. Stadsmarathon op 15 maart om 9:00, ik heb een maand nodig om me voor te bereiden. Tandarts volgende vrijdag om 17:00.';

  @override
  String get eventAiFilled => 'Ingevuld. Controleer het en sla op.';

  @override
  String get eventAiNoDate =>
      'Ingevuld, maar er was geen datum: kies er een en sla op.';

  @override
  String get eventAiNone =>
      'Geen evenement gevonden. Probeer het met een naam en een datum.';

  @override
  String get eventAiManyTitle => 'Deze evenementen toevoegen?';

  @override
  String eventAiAdded(int count) {
    return 'Evenementen toegevoegd: $count';
  }

  @override
  String get eventAiChooseDate => 'Kies een datum';

  @override
  String get eventAiManual => 'Handmatig invullen';

  @override
  String get eventAiOneTitle => 'Deze gebeurtenis toevoegen?';

  @override
  String get eventAiEdit => 'Bewerken';

  @override
  String get catchUpAllDone => 'Alles gedaan';

  @override
  String get catchUpAllSkipped => 'Alles overgeslagen';

  @override
  String get indicatorWhen => 'Wanneer';

  @override
  String get indicatorWhenHint => 'Het plan zet het alleen in deze uren.';

  @override
  String get whenAnyTime => 'Op elk moment';

  @override
  String get whenMorning => 'Ochtend';

  @override
  String get whenAfternoon => 'Middag';

  @override
  String get whenEvening => 'Avond';

  @override
  String get whenCustom => 'Eigen tijden';

  @override
  String get indicatorWhenTooShort =>
      'Deze uren zijn korter dan één herhaling.';

  @override
  String get indicatorPriority => 'Prioriteit in dit doel';

  @override
  String get indicatorPriorityHint =>
      'Het komt vóór de andere indicatoren van dit doel en gebruikt eerst de vrije tijd ervan. Andere doelen veranderen niet.';

  @override
  String get settingsSameDay => 'Elke dag hetzelfde';

  @override
  String get settingsSameDayHint =>
      'Nieuwe plannen houden elke indicator op dezelfde tijd als je laatste vergelijkbare dag. Als er een klaar is, neemt een andere van dat doel zijn plaats in.';

  @override
  String get settingsTheme => 'Weergave';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsContactHint =>
      'Werkt er iets niet, of heb je een idee? Ik lees elk bericht.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Liever per e-mail? Schrijf naar $email';
  }

  @override
  String get feedbackSendByEmail => 'Verstuur per e-mail';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Geen e-mailapp gevonden. Het adres $email is gekopieerd.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Doelboom';

  @override
  String get goalTreeOpen => 'Bekijk de doelboom';

  @override
  String get goalTreeOpenHint =>
      'Waar je naartoe gaat en wat je al hebt bereikt';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Bereikt';

  @override
  String get goalTreeHere => 'Je bent hier';

  @override
  String get goalTreeAhead => 'Komt eraan';

  @override
  String get goalTreeLocked => 'Komt na de huidige stap';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done van $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Nog $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% van de weg';
  }

  @override
  String get goalTreeHint =>
      'Sleep om te bewegen, knijp om te zoomen. Tik op een stap om hem te zien.';

  @override
  String get goalTreeRecenter => 'Ga naar waar je bent';

  @override
  String get goalTreeShowAll => 'Toon de hele boom';

  @override
  String get goalTreeNoPath =>
      'Sommige indicatoren hebben nog geen pad, dus hun tak toont alleen de indicator.';

  @override
  String get goalTreeNoJoins =>
      'Je indicatoren komen nog niet samen, dus elke wortel loopt rechtstreeks naar het doel.';

  @override
  String get goalTreeGenerate => 'Pad maken';

  @override
  String get goalTreeGenerated => 'Pad gemaakt';

  @override
  String get goalTreeRegenerate => 'Pad opnieuw maken';

  @override
  String get goalTreeFixHint => 'Past dit deel bij je?';

  @override
  String get goalTreeAlreadyDone => 'Al gedaan';

  @override
  String get goalTreeTooVague => 'Te vaag, splits het';

  @override
  String get goalTreeNotForMe => 'Niet voor mij, andere manier';

  @override
  String get goalTreeUpdated => 'Boom bijgewerkt';

  @override
  String get goalTreeRebuildTitle => 'Doel opnieuw opdelen?';

  @override
  String get goalTreeRebuildBody =>
      'De AI maakt de boom opnieuw, zo makkelijk als het kan, en de delen vervangen de indicatoren van dit doel. Gelogde voortgang gaat verloren.';

  @override
  String get planGoalsChanged =>
      'Je doelen zijn veranderd sinds dit plan is gemaakt, dus sommige blokken zijn voor stappen die niet meer bestaan.';

  @override
  String get planGoalsChangedRemake => 'Plan van vandaag opnieuw maken';

  @override
  String indicatorBy(String date) {
    return 'vóór $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent% achter';
  }
}
