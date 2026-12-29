// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Noget gik galt. Prøv igen.';

  @override
  String get offlineBadge => 'Offline · dine data er gemt på denne enhed';

  @override
  String get activationRecovery => 'Restitutionsdag';

  @override
  String get activationSoft => 'Roligt tempo';

  @override
  String get activationNormal => 'Normal dag';

  @override
  String get activationIntense => 'Intens dag';

  @override
  String get activationSprint => 'Sprinttilstand';

  @override
  String get actionWork => 'Arbejde';

  @override
  String get actionMeeting => 'Møde';

  @override
  String get actionExercise => 'Træning';

  @override
  String get actionMeal => 'Måltid';

  @override
  String get actionLearning => 'Læring';

  @override
  String get actionAdmin => 'Administration';

  @override
  String get actionCreative => 'Kreativt';

  @override
  String get actionRest => 'Hvile';

  @override
  String get actionFree => 'Fri';

  @override
  String get actionCommute => 'Transport';

  @override
  String get actionPersonal => 'Personligt';

  @override
  String get slotMorning => 'Hele formiddagen';

  @override
  String get slotAfternoon => 'Hele eftermiddagen';

  @override
  String get slotEvening => 'Hele aftenen';

  @override
  String get slotAllDay => 'Hele dagen';

  @override
  String get navToday => 'I dag';

  @override
  String get navObjectives => 'Mål';

  @override
  String get navEvents => 'Begivenheder';

  @override
  String get navWeek => 'Uge';

  @override
  String get navSettings => 'Indstillinger';

  @override
  String get discardChangesTitle => 'Kassér ændringer?';

  @override
  String get discardChangesBody => 'Ikke-gemte ændringer går tabt.';

  @override
  String get cancel => 'Annuller';

  @override
  String get discard => 'Kassér';

  @override
  String get difficultyEasy => 'Let';

  @override
  String get difficultyModerate => 'Moderat';

  @override
  String get difficultyHard => 'Svær';

  @override
  String get difficultyVeryHard => 'Meget svær';

  @override
  String get difficultyUnreachable => 'Uopnåelig';

  @override
  String get difficultyTitle => 'Sværhedsgrad';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count indikatorer har passeret deres deadline uden at blive færdige.',
      one: '$count indikator har passeret sin deadline uden at blive færdig.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Du har ingen fritid tilbage før $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Indtil $date skal du bruge $pct % af din fritid: det kan ikke passe ind.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Indtil $date bruger du $pct % af din fritid.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count begivenheder før dine deadlines',
      one: '$count begivenhed før dine deadlines',
      zero: 'Ingen begivenheder før dine deadlines',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count begivenheder før dine deadlines ($time reserveret)',
      one: '$count begivenhed før dine deadlines ($time reserveret)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Du skal bruge $time om dagen';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Du har $time fri om dagen efter dit faste skema';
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
  String get ofGoal => 'af målet';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Fremskridtshastighed: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Fremskridtsacceleration: $value';
  }

  @override
  String get requiredLabel => 'Krævet:';

  @override
  String get onTrack => 'På sporet';

  @override
  String get behind => 'Bagud';

  @override
  String get breakdownTitle => 'Dagens plan';

  @override
  String breakdownShort(Object time) {
    return '$time mangler · det mest presserende først';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Du skal bruge $needed af $free fri';
  }

  @override
  String get breakdownStepTime => 'Tilgængelig tid';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: maks. $time aktivt';
  }

  @override
  String get breakdownStepReps => 'Dagens gentagelser';

  @override
  String get breakdownNothingDue => 'Intet i dag';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining tilbage, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Nødvendig tid';

  @override
  String breakdownTotal(Object time) {
    return 'I alt: $time';
  }

  @override
  String get breakdownStepEvents => 'Begivenheder';

  @override
  String get breakdownNoEvents => 'Ingen i dag';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reserveret';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: ingen varighed, du finder tiden';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Forbered $name (om $count dage)',
      one: 'Forbered $name (om $count dag)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Ventende handlinger for $name';
  }

  @override
  String get breakdownStepFixed => 'Fast skema';

  @override
  String get breakdownNoFixed => 'Intet fast skema';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'skulle være færdig $date';
  }

  @override
  String get breakdownDeadlineToday => 'færdig i dag';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'indtil $date, $count dage',
      one: 'indtil $date, $count dag',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Fri til indikatorer';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time begivenheder';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fast';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Ikke nok tid: $time mangler, det mest presserende kommer først';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Alt passer, $time til overs';
  }

  @override
  String get blockMarkDone => 'Markér som færdig';

  @override
  String get blockMoveLater => 'Flyt til senere';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Flyt \"$label\" til senere';
  }

  @override
  String get blockSkip => 'Spring denne blok over';

  @override
  String blockSkipRequest(Object label) {
    return 'Fjern blokken \"$label\" og udfyld hullet';
  }

  @override
  String get templatesLoadError =>
      'Kunne ikke indlæse ugeskabelonerne. Prøv igen.';

  @override
  String get templatesTitle => 'Ugeskabelon';

  @override
  String get templatesSubtitle => 'Din referenceuge';

  @override
  String get templatesNew => 'Ny ugeskabelon';

  @override
  String get templatesEmpty => 'Ingen ugeskabeloner.';

  @override
  String get templatesEmptyHint =>
      'Markér dine faste aftaler; dagsplanen overlapper dem aldrig.';

  @override
  String get objectivesLoadError => 'Kunne ikke indlæse målene. Prøv igen.';

  @override
  String get objectivesCreateWithAi => 'Opret med AI';

  @override
  String get objectivesNew => 'Nyt mål';

  @override
  String get objectivesEmpty => 'Ingen mål endnu.';

  @override
  String get objectivesEmptyHint => 'Sæt et målbart mål med en deadline.';

  @override
  String get objectivesWriteSeveralWithAi => 'Skriv flere med AI';

  @override
  String get planMonthly => 'Månedlig';

  @override
  String get planMonthlyPrice => '4,99 € / måned';

  @override
  String get planMonthlyDetail => 'Opsig når som helst.';

  @override
  String get planYearly => 'Årlig';

  @override
  String get planYearlyPrice => '39,99 € / år';

  @override
  String get planYearlyDetail => 'Svarer til 3,33 € om måneden.';

  @override
  String get planYearlyBadge => 'Spar 33 %';

  @override
  String get planLifetime => 'Livstid';

  @override
  String get planLifetimePrice => '99,99 € én gang';

  @override
  String get planLifetimeDetail => 'Én betaling, ingen fornyelser.';

  @override
  String get premiumBenefit1 => 'Ubegrænsede dagsplaner med AI';

  @override
  String get premiumBenefit2 => 'Forslag når et mål kommer bagud';

  @override
  String get premiumFreePromise =>
      'Al planlægning og alle påmindelser forbliver gratis for altid. Premium dækker kun DuaStellas hostede AI.';

  @override
  String get premiumActivated => 'Premium aktiveret! Tak.';

  @override
  String get premiumNoPaymentYet =>
      'Ingen betaling fundet endnu. Hvis du lige har betalt, så vent et par sekunder.';

  @override
  String get premiumCheckFailed =>
      'Kunne ikke tjekke abonnementet. Tjek din forbindelse.';

  @override
  String get premiumCompleteInBrowser =>
      'Gennemfør betalingen i browseren, og vend tilbage til appen for at aktivere den.';

  @override
  String get premiumLinkCopied =>
      'Kunne ikke åbne browseren. Betalingslinket er kopieret til udklipsholderen.';

  @override
  String get premiumPaymentFailed =>
      'Kunne ikke gennemføre betalingen. Prøv igen.';

  @override
  String get premiumPending =>
      'Google Play venter på betalingen. Premium aktiveres, så snart den er gennemført.';

  @override
  String get premiumOtherAccount =>
      'Dette køb tilhører en anden DuaStella-konto. Log ind med den konto for at bruge det.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play er ikke tilgængelig på denne enhed.';

  @override
  String get premiumManage => 'Administrer';

  @override
  String get premiumActive => 'Premium aktiv';

  @override
  String get premiumThanks => 'Tak fordi du støtter Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plan $plan. Tak fordi du støtter Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Gør dine mål til daglige gentagelser.';

  @override
  String get processing => 'Behandler…';

  @override
  String get continueLabel => 'Fortsæt';

  @override
  String get checking => 'Tjekker…';

  @override
  String get premiumAlreadyPaid => 'Jeg har allerede betalt: tjek abonnementet';

  @override
  String get aiModelEmpty => 'Modellen må ikke være tom.';

  @override
  String get aiSavedMissingKey =>
      'Indstillingerne er gemt. Der mangler stadig en API-nøgle for at bruge AI.';

  @override
  String get settingsSaved => 'Indstillingerne er gemt';

  @override
  String get saveError => 'Kunne ikke gemme. Prøv igen.';

  @override
  String get settingsLoadError => 'Kunne ikke indlæse indstillingerne.';

  @override
  String get retry => 'Prøv igen';

  @override
  String get aiProviderTitle => 'AI-udbyder';

  @override
  String get saving => 'Gemmer…';

  @override
  String get save => 'Gem';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API-nøgle til $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'Dagens slutning skal være efter dens start.';

  @override
  String get settingsUsableHours => 'Brugbare timer';

  @override
  String get settingsDefaultActivation => 'Standardaktivering';

  @override
  String get settingsAdvanced => 'Avancerede indstillinger';

  @override
  String get settingsContextSwitches => 'Kontekstskift';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Maks. pr. dag: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Overgangsbuffer: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energi';

  @override
  String get settingsPeakStart => 'Top starter';

  @override
  String get settingsPeakEnd => 'Top slutter';

  @override
  String get settingsValleyStart => 'Dyk starter';

  @override
  String get settingsValleyEnd => 'Dyk slutter';

  @override
  String get active => 'Aktiv';

  @override
  String get templateWhatTitle => 'Hvad skal du lave?';

  @override
  String get templateWhatHint => 'f.eks. Læse til eksamen';

  @override
  String get next => 'Næste';

  @override
  String get category => 'Kategori';

  @override
  String get back => 'Tilbage';

  @override
  String get templateWhenTitle => 'Hvornår?';

  @override
  String get start => 'Start';

  @override
  String get end => 'Slut';

  @override
  String get endAfterStart => 'Sluttidspunktet skal være efter start';

  @override
  String templateOverlaps(Object days) {
    return 'Overlapper en eksisterende blok: $days';
  }

  @override
  String get templateRepeatOn => 'Gentag på:';

  @override
  String get confirm => 'Bekræft';

  @override
  String get templateNameRequired => 'Ugeskabelonens navn er påkrævet.';

  @override
  String get templateDeleteTitle => 'Slet ugen?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" og alle dens blokke slettes for altid.';
  }

  @override
  String get delete => 'Slet';

  @override
  String get templateDeleteError =>
      'Kunne ikke slette ugeskabelonen. Prøv igen.';

  @override
  String get templateNameHint => 'Ugeskabelonens navn…';

  @override
  String get templateDeleteTooltip => 'Slet ugeskabelon';

  @override
  String get templateNoBlocks => 'Ingen blokke denne dag';

  @override
  String get templateNoBlocksHint =>
      'Tryk på \"Ny blok\" for at tilføje dine faste aftaler.';

  @override
  String get templateDeleteBlock => 'Slet blok';

  @override
  String get templateNewBlock => 'Ny blok';

  @override
  String get eventsLoadError => 'Kunne ikke indlæse begivenhederne. Prøv igen.';

  @override
  String get eventsSubtitle => 'Årets vigtige datoer';

  @override
  String get eventsNew => 'Ny begivenhed';

  @override
  String get eventsEmpty => 'Ingen årlige begivenheder';

  @override
  String get eventsEmptyHint =>
      'Tilføj fødselsdage, mærkedage\nog andre tilbagevendende datoer.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dages forberedelse',
      one: '$count dags forberedelse',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count handlinger',
      one: '$count handling',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Ny opfølgende handling';

  @override
  String get description => 'Beskrivelse';

  @override
  String get eventPostActionHint => 'f.eks. Send et takkekort';

  @override
  String get eventDeadlineHours => 'Deadline (timer)';

  @override
  String get enterNumberAboveZero => 'Indtast et tal større end 0';

  @override
  String get eventActionType => 'Handlingstype';

  @override
  String get add => 'Tilføj';

  @override
  String get eventDelete => 'Slet begivenhed';

  @override
  String deleteConfirmBody(Object name) {
    return 'Slet \"$name\"? Det kan ikke fortrydes.';
  }

  @override
  String get remove => 'Slet';

  @override
  String get deleteError => 'Kunne ikke slette. Prøv igen.';

  @override
  String get eventEdit => 'Rediger begivenhed';

  @override
  String get name => 'Navn';

  @override
  String get eventNameHint => 'f.eks. Årsmøde';

  @override
  String get requiredField => 'Påkrævet';

  @override
  String get eventDate => 'Dato';

  @override
  String get eventAnnual => 'Hvert år';

  @override
  String get eventOneOff => 'Kun én gang';

  @override
  String get eventsSearchNow => 'Søg efter begivenheder nu';

  @override
  String eventsSearchDone(int count) {
    return 'Fundne foreslåede begivenheder: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Tilføj først et mål for at søge efter relaterede begivenheder.';

  @override
  String get eventsSearchLimit =>
      'Du har nået grænsen for søgninger efter begivenheder. Prøv igen senere.';

  @override
  String get settingsEventLocation => 'Sted for begivenheder';

  @override
  String get settingsCity => 'By';

  @override
  String get settingsCityHint => 'f.eks. København';

  @override
  String get settingsOnlineOnly => 'Kun onlinebegivenheder';

  @override
  String get eventsSearchError =>
      'Kunne ikke søge efter begivenheder. Prøv igen.';

  @override
  String get eventsSuggested => 'Foreslåede';

  @override
  String get eventsSuggestedAdd => 'Tilføj';

  @override
  String get eventsSuggestedAdded =>
      'Begivenheden er føjet til dine begivenheder';

  @override
  String get eventsSuggestedAddError => 'Begivenheden kunne ikke tilføjes.';

  @override
  String get eventsSuggestedOpenLink => 'Åbn link';

  @override
  String get eventsSuggestedOpenError => 'Linket kunne ikke åbnes.';

  @override
  String get eventSlot => 'Del af dagen';

  @override
  String get eventSlotHelper => 'Blokerer den del af dagen i planen.';

  @override
  String get eventNoSlot => 'Ingen del af dagen';

  @override
  String get duration => 'Varighed';

  @override
  String get eventDurationHelper =>
      'Den tid reserveres i dagens plan. Uden varighed: du finder tiden.';

  @override
  String get noDuration => 'Ingen varighed';

  @override
  String get eventDurationCustom => 'Tilpasset…';

  @override
  String get durationHoursLabel => 'Timer';

  @override
  String get durationMinutesLabel => 'Minutter';

  @override
  String get eventDurationInvalid => 'Angiv en varighed mellem 1 min og 24 t';

  @override
  String get eventPrepDaysLabel => 'Forberedelsesdage';

  @override
  String get enterNumberAtLeastZero => 'Indtast et tal ≥ 0';

  @override
  String get moreOptions => 'Flere muligheder';

  @override
  String get goalColor => 'Målets farve';

  @override
  String get eventMinActivation => 'Minimalt aktiveringsniveau';

  @override
  String get eventNoMinimum => 'Intet minimum';

  @override
  String get notes => 'Noter';

  @override
  String get eventPostActions => 'Opfølgende handlinger';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours t efter';
  }

  @override
  String get eventDeletePostAction => 'Slet opfølgende handling';

  @override
  String get eventAddPostAction => 'Tilføj opfølgende handling';

  @override
  String get upcomingLoadError =>
      'Kunne ikke indlæse de kommende måneder. Prøv igen.';

  @override
  String get upcomingTitle => 'Kommende måneder';

  @override
  String get upcomingLegendEvent => 'Begivenhed';

  @override
  String get upcomingLegendPlan => 'Gemt plan';

  @override
  String get upcomingLegendFinish => 'Indikator fuldført';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Fuldfører sine gentagelser $date';
  }

  @override
  String get upcomingNoEvents => 'Ingen begivenheder denne måned';

  @override
  String get builderNoneFound =>
      'Jeg fandt ingen mål i teksten. Prøv at fortælle lidt mere om hvert enkelt.';

  @override
  String get builderIntro =>
      'Skriv dine mål, som de falder dig ind: ét pr. linje eller alle sammen. AI\'en opretter hvert mål med dets indikatorer.';

  @override
  String get builderHint =>
      'Tabe 5 kg før sommer\nLæse 12 bøger i år\nLære at svømme crawl';

  @override
  String get builderCreating => 'Opretter…';

  @override
  String get builderCreate => 'Opret mål';

  @override
  String get builderReviewIntro =>
      'Fjern dem, du ikke vil have. Du kan redigere hvert enkelt senere.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Opret $count mål',
      one: 'Opret $count mål',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Skriv igen';

  @override
  String get builderRemove => 'Fjern mål';

  @override
  String untilDate(Object date) {
    return 'indtil $date';
  }

  @override
  String get stepByStep => 'Trin for trin';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Deadline overskredet — du mangler stadig $amount af \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Du skal bruge $amount/dag på \"$name\" for at nå det i tide.';
  }

  @override
  String get reloadError => 'Kunne ikke genindlæse. Prøv igen.';

  @override
  String get valueLogged => 'Værdi registreret';

  @override
  String get invalidNumber => 'Ugyldigt tal';

  @override
  String get indicatorUpdated => 'Indikator opdateret';

  @override
  String get objectiveDelete => 'Slet mål';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Slet \"$name\", dets indikatorer og hele historikken?';
  }

  @override
  String get objectiveEdit => 'Rediger mål';

  @override
  String get logProgress => 'Registrér fremskridt';

  @override
  String get value => 'Værdi';

  @override
  String get enterValue => 'Indtast en værdi';

  @override
  String get noteOptional => 'Note (valgfri)';

  @override
  String get indicators => 'Indikatorer';

  @override
  String stepNumber(Object number) {
    return 'Trin $number';
  }

  @override
  String get currentLabel => 'Nuværende:';

  @override
  String get history => 'Historik';

  @override
  String get noEntriesYet => 'Ingen registreringer endnu';

  @override
  String get currentValue => 'Nuværende værdi';

  @override
  String afterStep(Object name) {
    return 'Efter: $name';
  }

  @override
  String get completed => 'Fuldført';

  @override
  String get currentStep => 'Nuværende trin';

  @override
  String otherwiseDelays(Object name) {
    return 'Ellers forsinker det \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Indikatorens deadline må ikke ligge efter målets';

  @override
  String get addAtLeastOneIndicator =>
      'Tilføj mindst én indikator for at gemme målet';

  @override
  String get duplicateIndicatorNames => 'Nogle indikatorer har samme navn';

  @override
  String get fillBeforeGenerating =>
      'Udfyld navn, enhed og mål, før du genererer.';

  @override
  String get goalMustBeNumber => 'Målet skal være et gyldigt tal.';

  @override
  String get replaceIndicatorsTitle => 'Erstat indikatorer?';

  @override
  String get replaceIndicatorsBody =>
      'De nuværende indikatorer erstattes med dem, AI\'en foreslår.';

  @override
  String get replace => 'Erstat';

  @override
  String get theGoal => 'Målet';

  @override
  String get objectiveNameHint => 'Få en sixpack, 50.000 €, En partner…';

  @override
  String get objectiveDescriptionHint => 'Hvad ændrer dette mål i dit liv?';

  @override
  String get unit => 'Enhed';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Mål';

  @override
  String get mustBeAboveZero => 'Skal være større end 0';

  @override
  String get deadline => 'Deadline';

  @override
  String get initialValue => 'Startværdi';

  @override
  String get initialValueHint => 'Valgfrit — registrér udgangspunktet nu.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Handlinger, der gør det uundgåeligt at nå dit mål.';

  @override
  String get noIndicatorsWarning =>
      'Ingen indikatorer — planen ved ikke, hvad den skal planlægge.';

  @override
  String get stepByStepHint =>
      'Én efter én, i denne rækkefølge: den næste starter, når den forrige slutter.';

  @override
  String get saveChanges => 'Gem ændringer';

  @override
  String get createGoal => 'Opret mål';

  @override
  String indicatorNumber(Object number) {
    return 'Indikator $number';
  }

  @override
  String get moveStepUp => 'Flyt trin op';

  @override
  String get moveStepDown => 'Flyt trin ned';

  @override
  String get deleteIndicator => 'Slet indikator';

  @override
  String get indicatorNameHint => '10.000 skakopgaver';

  @override
  String get actionDescription => 'Beskrivelse af handlingen';

  @override
  String get actionDescriptionHint => 'Løs taktikopgaver på Lichess';

  @override
  String get indicatorUnitHint => 'opgaver, bøger…';

  @override
  String get total => 'I alt';

  @override
  String get invalid => 'Ugyldig';

  @override
  String get current => 'Nuværende';

  @override
  String get minutesPerUnit => 'Minutter pr. enhed';

  @override
  String get minutesPerUnitHint => 'f.eks. 3 min pr. opgave';

  @override
  String get indicatorDeadline => 'Indikatorens deadline';

  @override
  String get oncePerDay => 'Én gang om dagen';

  @override
  String get oncePerDayHint =>
      'Højst én gentagelse om dagen, til daglige vaner som at drikke 2 l vand';

  @override
  String get onboardingSkip => 'Spring over';

  @override
  String get onboardingNext => 'Næste';

  @override
  String get onboardingWelcomeTitle => 'Velkommen til Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Vis introduktionen';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountSignedOut =>
      'Valgfrit. Nødvendigt for Premium, så det virker på alle dine enheder.';

  @override
  String get accountSignIn => 'Log ind';

  @override
  String get accountSignOut => 'Log ud';

  @override
  String get accountDelete => 'Slet konto';

  @override
  String get accountDeleteConfirm =>
      'Slet din konto? Et løbende Premium-abonnement bliver opsagt, og din konto bliver fjernet fra serveren. Dine planer bliver på denne enhed.';

  @override
  String get accountDeleted => 'Kontoen er slettet.';

  @override
  String get accountDeleteError => 'Kontoen kunne ikke slettes. Prøv igen.';

  @override
  String accountSignedInAs(Object email) {
    return 'Logget ind som $email';
  }

  @override
  String get signInIntro =>
      'Log ind med din e-mail og adgangskode. Ny her? Vælg en adgangskode på mindst 8 tegn, og opret din konto.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Send kode';

  @override
  String signInCodeSent(Object email) {
    return 'Vi har sendt en 6-cifret kode til $email. Skriv den nedenfor.';
  }

  @override
  String get signInCode => '6-cifret kode';

  @override
  String get signInResend => 'Send en ny kode';

  @override
  String get signInChangeEmail => 'Brug en anden e-mail';

  @override
  String get signInErrorEmail => 'Skriv en gyldig e-mail.';

  @override
  String get signInErrorCode => 'Koden er forkert eller udløbet.';

  @override
  String get signInErrorTooSoon => 'Vent et minut, før du beder om en ny kode.';

  @override
  String get signInErrorTooMany =>
      'For mange forsøg. Bed om en ny kode senere.';

  @override
  String get signInErrorUnavailable =>
      'Login er ikke tilgængeligt lige nu. Prøv igen senere.';

  @override
  String get signInErrorNetwork =>
      'Kunne ikke nå serveren. Tjek din forbindelse.';

  @override
  String get signInPassword => 'Adgangskode';

  @override
  String get signInCreateAccount => 'Opret konto';

  @override
  String get signInUseCode => 'Send mig hellere en kode på e-mail';

  @override
  String get signInErrorPassword => 'Forkert e-mail eller adgangskode.';

  @override
  String get signInErrorPasswordLength =>
      'Adgangskoden skal have mindst 8 tegn.';

  @override
  String get signInErrorExists =>
      'Der findes allerede en konto med denne e-mail. Log ind med dens adgangskode.';

  @override
  String get premiumSignInNeeded =>
      'Log ind for at bruge Premium: det følger din konto på alle dine enheder.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella planlægger din dag ud fra dine mål, dine datoer, din rutine og din energi. Den bruger AI til at lave dine planer.';

  @override
  String get howtoWelcomeText =>
      'Sådan bruger du den, i 3 hurtige trin: skriv dine mål, sæt din faste uge ind og tilføj årets begivenheder. Så planlægger appen hver dag for dig.';

  @override
  String get howtoObjectivesTitle => '1. Skriv dine mål';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Under “$tab” skriver du, hvad du vil opnå og hvornår, for eksempel “læs 12 bøger inden december”. Appen beregner, hvor meget du skal gøre hver dag.';
  }

  @override
  String get howtoWeekTitle => '2. Sæt din faste uge ind';

  @override
  String howtoWeekText(Object tab) {
    return 'Under “$tab” sætter du din faste uge ind: arbejde, undervisning, træning, familie … Hver dagsplan respekterer de tider.';
  }

  @override
  String get howtoEventsTitle => '3. Tilføj årets begivenheder';

  @override
  String howtoEventsText(Object tab) {
    return 'Under “$tab” tilføjer du fødselsdage, eksamener eller fornyelser. Appen gør dig klar før og minder dig om, hvad der kommer bagefter.';
  }

  @override
  String get howtoTodayTitle => 'Din plan, hver dag';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Under “$tab” får du dagens plan: tryk på “$button”, sæt flueben ved hver blok og tilpas den, når planerne ændrer sig.';
  }

  @override
  String get howtoNotifTitle => 'Påmindelser';

  @override
  String get howtoNotifText =>
      'Tillad notifikationer, så siger appen til, når hver blok i din plan begynder.';

  @override
  String get howtoNotifAllow => 'Tillad notifikationer';

  @override
  String get howtoNotifAllowed => 'Notifikationer tilladt.';

  @override
  String get howtoNotifLater =>
      'Du kan slå påmindelser til senere under Indstillinger.';

  @override
  String get howtoAccountTitle => 'Din konto (valgfrit)';

  @override
  String get howtoAccountText =>
      'Du kan bruge appen uden konto. Til Premium (AI-planer og rigtige begivenheder til dine mål) opretter du en gratis konto med Google eller din e-mail.';

  @override
  String get howtoStartSetup => 'Start opsætningen';

  @override
  String guideStepOf(int n, int total) {
    return 'Trin $n af $total';
  }

  @override
  String get guideObjectivesTitle => 'Skriv dine mål her';

  @override
  String get guideObjectivesText =>
      'Tryk på + øverst, og skriv, hvad du vil opnå og hvornår.';

  @override
  String get guideEventsTitle => 'Tilføj årets begivenheder her';

  @override
  String get guideEventsText =>
      'Tryk på + øverst, og tilføj fødselsdage, eksamener eller fornyelser.';

  @override
  String get guideTodayStepTitle => 'Opret din dag';

  @override
  String guideTodayStepText(String button) {
    return 'Tryk på “$button”, så laver appen dagens plan ud fra alt det, du har sat op.';
  }

  @override
  String get guideTodayTitle => 'Alt er klar!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Dette er “$tab”: tryk på “$button” for at få dagens plan. Du får en påmindelse, når hver ting begynder.';
  }

  @override
  String get guideWaiting => 'Tilføj mindst én for at fortsætte.';

  @override
  String get guideSkipStep => 'Spring over';

  @override
  String get guideDone => 'Færdig';

  @override
  String get guideExit => 'Luk guiden';

  @override
  String get settingsWakeTime => 'Opvågning';

  @override
  String get settingsBedTime => 'Sengetid';

  @override
  String get settingsPlanFrom => 'Planlæg fra';

  @override
  String get settingsPlanUntil => 'Planlæg til';

  @override
  String get settingsWindowOutsideDay =>
      'De planlægbare timer skal ligge mellem det tidspunkt, du står op, og sengetid.';

  @override
  String get guideObjectivesWaiting =>
      'Tilføj et mål med en frist og en måling for at fortsætte.';

  @override
  String get settingsNotifications => 'Påmindelser';

  @override
  String get settingsNotificationsHint =>
      'En notifikation, når hver blok i din plan begynder.';

  @override
  String get settingsCalendarSync => 'Kalendersynkronisering';

  @override
  String get settingsCalendarSyncHint =>
      'Slået fra som standard. Bruger Google-, Apple- eller Outlook-kalenderne på denne telefon.';

  @override
  String get settingsCalendarRead => 'Læs mine kalendere';

  @override
  String get settingsCalendarReadHint =>
      'Din plan overlapper aldrig dine møder.';

  @override
  String get settingsCalendarWrite => 'Skriv planen i en DuaStella-kalender';

  @override
  String get settingsCalendarCleanupTitle => 'Slet DuaStella-kalenderen?';

  @override
  String get settingsCalendarCleanupBody =>
      'Planen skrives ikke længere til den. Slet DuaStella-kalenderen og dens begivenheder fra denne telefon? Dine andre kalendere ændres ikke.';

  @override
  String get settingsCalendarCleanupKeep => 'Behold den';

  @override
  String get settingsCalendarWriteHint => 'Dine andre kalendere ændres aldrig.';

  @override
  String get settingsCalendarPick => 'Kalendere der skal tjekkes';

  @override
  String get settingsCalendarNoAccess =>
      'Ingen adgang til dine kalendere. Tryk for at tillade det.';

  @override
  String get todayExternalEventLabel => 'Kalenderbegivenhed';

  @override
  String get blockEventLabel => 'Begivenhed';

  @override
  String get todayExternalEventBusy => 'Optaget';

  @override
  String get settingsCoachMode => 'Venlig coach';

  @override
  String get settingsCoachModeHint =>
      'Når det er svært at komme i gang: en påmindelse 5 minutter før hver blok og et \"stadig i gang?\", når den slutter.';

  @override
  String get syncKeyTitle => 'Kryptering af synkronisering';

  @override
  String get syncKeySignedOut =>
      'Log ind for at slå end-to-end-krypteret synkronisering mellem dine enheder til.';

  @override
  String get syncKeyNone =>
      'Dine data krypteres på denne enhed, før de synkroniseres, med en nøgle som kun dine enheder har. Opret nøglen på din første enhed, og indtast den samme på de andre.';

  @override
  String get syncKeyCreate => 'Opret nøgle';

  @override
  String get syncKeyEnter => 'Jeg har allerede en nøgle';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Nøgle sat op på denne enhed · fingeraftryk $fingerprint. Alle enheder med samme nøgle viser samme fingeraftryk.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Denne enhed kunne ikke gemme nøglen sikkert. Indtast den igen, når du har genstartet appen.';

  @override
  String get syncKeyOffline =>
      'Offline. Nøglen gemmes på denne enhed og bruges, når du er online igen.';

  @override
  String get syncKeyRemove => 'Fjern nøglen fra denne enhed';

  @override
  String get syncKeyRemoveConfirm =>
      'Synkroniseringen stopper på denne enhed, indtil du indtaster nøglen igen. Dine data her slettes ikke.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Dette er din gendannelseskode. Skriv den ned, eller gem den i en adgangskodeadministrator: du får brug for den på dine andre enheder, og ingen, heller ikke vi, kan gendanne den. Du kan erstatte den med din egen adgangssætning på mindst $count tegn.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Indtast den gendannelseskode eller adgangssætning, du oprettede på din første enhed.';

  @override
  String get syncKeyField => 'Gendannelseskode eller adgangssætning';

  @override
  String get syncKeyCopy => 'Kopiér';

  @override
  String get syncKeyCopied => 'Kopieret';

  @override
  String get syncKeySavedCheck => 'Jeg har gemt den et sikkert sted';

  @override
  String syncKeyTooShort(Object count) {
    return 'Brug mindst $count tegn.';
  }

  @override
  String get syncKeyDeriving => 'Opretter nøglen…';

  @override
  String get syncKeyError => 'Nøglen kunne ikke oprettes. Prøv igen.';

  @override
  String get syncTitle => 'Synkronisering';

  @override
  String get syncSwitchHint =>
      'Kryptér dine planer, mål, begivenheder og indstillinger på denne enhed, og synkroniser dem med dine andre enheder.';

  @override
  String get syncNever => 'Ikke synkroniseret endnu';

  @override
  String syncLastSync(Object time) {
    return 'Senest synkroniseret: $time';
  }

  @override
  String get syncSyncing => 'Synkroniserer…';

  @override
  String get syncNow => 'Synkroniser nu';

  @override
  String syncPending(Object count) {
    return 'Ændringer, der venter på at blive sendt: $count';
  }

  @override
  String get syncSignedOut =>
      'Log ind for at synkronisere mellem dine enheder.';

  @override
  String get syncNeedsKey =>
      'Opret synkroniseringsnøglen nedenfor for at komme i gang.';

  @override
  String get syncOffline =>
      'Offline. Dine ændringer er gemt på denne enhed og sendes, når du er online igen.';

  @override
  String syncWrongKey(Object count) {
    return 'Ændringer fra en anden enhed, der ikke kunne dekrypteres: $count. Tjek, at alle enheder viser det samme nøglefingeraftryk.';
  }

  @override
  String get syncStorageFull => 'Din kontos synkroniseringslager er fuldt.';

  @override
  String get syncServerError =>
      'Synkroniseringen mislykkedes. Den prøver igen om lidt.';

  @override
  String get privacyHeadline => 'Dine data er dine';

  @override
  String get privacyOfflineTitle => 'Virker offline';

  @override
  String get privacyOfflineText =>
      'Hele appen kører på din enhed. Planlæg din dag, redigér mål og få påmindelser uden forbindelse; ændringer synkroniseres, når du er online igen.';

  @override
  String get privacySyncTitle => 'Synkroniserer privat';

  @override
  String get privacySyncText =>
      'Din telefon, computer og browser deler de samme planer, end-to-end-krypteret med en nøgle, som kun dine enheder har. Vores server gemmer data, den ikke kan læse.';

  @override
  String get privacyKeyTitle => 'Din AI-nøgle forlader aldrig din enhed';

  @override
  String get privacyKeyText =>
      'Brug din egen AI-nøgle: den ligger i din enheds sikre lager og sendes kun til din AI-udbyder, aldrig til vores server og aldrig med i synkroniseringen.';

  @override
  String get signInTitle => 'Log ind eller opret konto';

  @override
  String get signInAccountIntro =>
      'At oprette en konto og logge ind er samme trin: første gang oprettes din konto. Dine planer bliver på denne telefon.';

  @override
  String get signInWithGoogle => 'Fortsæt med Google';

  @override
  String get signInOr => 'eller';

  @override
  String get signInWithEmail => 'Fortsæt med e-mail';

  @override
  String get notifChannelName => 'Planpåmindelser';

  @override
  String get notifChannelDescription =>
      'En notifikation, når hver blok i din dagsplan begynder.';

  @override
  String get notifDefaultTitle => 'Tid til din næste blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Nu: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Starter om 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Stadig i gang?';

  @override
  String get notifActionDone => 'Færdig';

  @override
  String get notifActionMoveLater => 'Flyt til senere';

  @override
  String get progressAndDate => 'Fremskridt og dato';

  @override
  String get planLoadError => 'Kunne ikke indlæse planen. Prøv igen.';

  @override
  String get pickDay => 'Vælg en dag';

  @override
  String get blockStateSaveError =>
      'Kunne ikke gemme blokkens status. Prøv igen.';

  @override
  String get indicatorProgressSaveError =>
      'Kunne ikke gemme indikatorens fremskridt. Prøv igen.';

  @override
  String get dataLoadError => 'Kunne ikke indlæse data. Prøv igen.';

  @override
  String get generatePlanToday => 'Generér dagens plan';

  @override
  String generatePlanForDate(Object date) {
    return 'Generér plan for $date';
  }

  @override
  String get activationLevel => 'Aktiveringsniveau';

  @override
  String get noWeekTemplate => 'Ingen ugeskabelon';

  @override
  String get restrictionsToday => 'Dagens begrænsninger (valgfrit)';

  @override
  String restrictionsForDate(Object date) {
    return 'Begrænsninger for $date (valgfrit)';
  }

  @override
  String get restrictionsHint =>
      'F.eks.: Ingen møder før kl. 10… (læses af AI\'en)';

  @override
  String get generatePlan => 'Generér plan';

  @override
  String get startOverTitle => 'Start forfra?';

  @override
  String get startOverBody => 'Den nuværende plan bliver erstattet.';

  @override
  String get previousDay => 'Forrige dag';

  @override
  String get nextDay => 'Næste dag';

  @override
  String get noPlanToday => 'Ingen plan for i dag';

  @override
  String noPlanForDate(Object date) {
    return 'Ingen plan for $date';
  }

  @override
  String get noPlanHint => 'Generér en personlig plan\nfor at starte din dag.';

  @override
  String get generating => 'Genererer…';

  @override
  String get generateMyPlanToday => 'Generér min plan for i dag';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generér min plan for $date';
  }

  @override
  String timeRemaining(Object time) {
    return '$time af planen tilbage';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done af $total blokke',
      one: '$done af $total blok',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Passer ikke i dag';

  @override
  String get addError => 'Kunne ikke tilføje. Prøv igen.';

  @override
  String get onlyTodayBlocks => 'Du kan kun afkrydse dagens blokke.';

  @override
  String get howThisScheduleWasMade => 'Sådan blev dette skema lavet';

  @override
  String get adjusting => 'Justerer…';

  @override
  String get adjustPlan => 'Justér plan';

  @override
  String get adjustHint =>
      'F.eks.: Flyt træningen til eftermiddagen, tilføj en lur…';

  @override
  String get applyAdjustment => 'Anvend justering';

  @override
  String get startOver => 'Start forfra';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'En blok overlappede den faste aftale (\"$description\", $time) og blev fjernet.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'En fast aftale (\"$description\", $time) blev flyttet, forkortet eller fjernet af AI\'en; den blev gendannet automatisk.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Dit skema er fuldt i dag: find tid til \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokke, der ikke var dine indikatorer, blev fjernet.',
      one: '$count blok, der ikke var en af dine indikatorer, blev fjernet.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Der er ingen API-nøgle angivet for $provider. Tilføj den under Indstillinger for at generere planer med AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI\'en returnerede et svar i et uventet format. Prøv igen.';

  @override
  String errorAiService(Object code) {
    return 'AI-tjenesten returnerede en fejl (kode $code). Prøv igen om et par minutter.';
  }

  @override
  String get errorAiUnreadable =>
      'AI\'en returnerede et svar, der ikke kunne forstås. Prøv igen.';

  @override
  String get errorAiTimeout => 'AI-anmodningen tog for lang tid. Prøv igen.';

  @override
  String get errorAiConnection =>
      'Kunne ikke oprette forbindelse til AI-tjenesten. Tjek din internetforbindelse og prøv igen.';

  @override
  String get errorUnexpected => 'Der opstod en uventet fejl. Prøv igen.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktiveringsniveauet er hævet til \"$level\" på grund af en kommende begivenhed.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Indikatorerne kræver $needed min i dag, men der er kun $available min til rådighed; $missing min mangler.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontekstskift: $count (maks. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktiv tid ($active min) under minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktiv tid ($active min) over maksimum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Skema lavet i appen, uden AI: først dine faste aftaler og begivenheder; derefter hvert mål i én samlet blok, det mest bagud først';

  @override
  String localPlanPeak(Object time) {
    return ', tankearbejde i din energitop ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' og træning i dit energidyk ($time)';
  }

  @override
  String get templateAiButton => 'Skriv mit skema';

  @override
  String get templateAiTitle => 'Beskriv dit faste skema';

  @override
  String get templateAiHint =>
      'F.eks.: Arbejde 8:00–17:00 mandag til fredag, fitness tirsdag og torsdag 19:00–20:30';

  @override
  String get templateAiCreate => 'Opret blokke';

  @override
  String templateAiAdded(int count) {
    return 'Blokke tilføjet: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Ikke tilføjet, fordi de overlapper: $count';
  }

  @override
  String get templateAiNone =>
      'Intet skema fundet. Prøv med dage og tidspunkter.';

  @override
  String get templateAiOrImage =>
      'Eller tilføj et foto eller skærmbillede af dit skema.';

  @override
  String get templateAiGallery => 'Galleri';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Billede tilføjet';

  @override
  String get templateAiImageRemove => 'Fjern billede';

  @override
  String get eventsSearchPremiumOnly =>
      'Du skal have Premium for at bruge denne funktion. Premium finder rigtige begivenheder nær dig, der passer til dine mål.';

  @override
  String get eventsSearchSeePremium => 'Se Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Begivenheder til dine mål';

  @override
  String get eventsPremiumTeaserText =>
      'Med Premium får du kendskab til alle de rigtige begivenheder, der passer til dine mål (turneringer, sprogudveksling, motionsløb…) nær dig eller online, med dato og link, og du tilføjer dem til din plan med ét tryk.';

  @override
  String get aiChoiceTitle => 'Hvilken AI vil du bruge?';

  @override
  String get aiChoiceText => 'Du kan altid ændre det i Indstillinger → AI.';

  @override
  String get aiModeDuaStella => 'DuaStella AI';

  @override
  String get aiModeDuaStellaText =>
      'Intet at sætte op: AI\'en kører på vores server. Kræver en konto og Premium.';

  @override
  String get aiModeOwnKey => 'Min egen nøgle';

  @override
  String get aiModeOwnKeyText =>
      'Indsæt din Anthropic- eller OpenAI-nøgle. Du betaler for den, og den gemmes kun på denne telefon.';

  @override
  String get aiModeLater => 'Senere';

  @override
  String get aiModeLaterText =>
      'Appen virker uden AI, med planer lavet efter regler. Du kan ændre det i Indstillinger → AI.';

  @override
  String get aiKeyCheck => 'Tjek og gem';

  @override
  String get aiKeyChecking => 'Tjekker…';

  @override
  String get aiKeyValid => 'Nøglen virker og er gemt';

  @override
  String get aiKeyInvalid => 'Den nøgle virker ikke. Tjek den og prøv igen.';

  @override
  String get errorAiOff =>
      'Ingen AI valgt. Vælg en i Indstillinger → AI for at bruge dette.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStella AI kræver en konto. Log ind fra Indstillinger.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStella AI er en del af Premium. Få Premium, eller brug din egen nøgle i Indstillinger → AI.';

  @override
  String get notNow => 'Ikke nu';

  @override
  String get planFree => 'Gratis';

  @override
  String get planFreeDetail =>
      'Mål, rutiner, årets datoer, dagsplaner og påmindelser, gratis for altid. Planer efter regler eller med din egen nøgle.';

  @override
  String get onboardingAccountRequiredTitle => 'Din konto';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStella AI kører via vores server, så den kræver en konto. Log ind med Google eller med din e-mail.';

  @override
  String get onboardingPlansTitle => 'Vælg din plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStella AI kræver Premium. Vælg en anden AI-mulighed.';

  @override
  String get onboardingSignInTitle => 'Opret din konto';

  @override
  String get onboardingSignInText =>
      'Log ind for at starte. Dit første AI-eksempel er på os.';

  @override
  String get demoTitle => 'Hvad er et mål, du har?';

  @override
  String get demoText =>
      'Hvad som helst: stort, lille eller lidt skørt. Skriv det, og se hvordan DuaStella ville få det til at ske.';

  @override
  String get demoHint => 'fx Tale italiensk før sommer';

  @override
  String get demoButton => 'Vis mig det';

  @override
  String get demoLoading => 'Planlægger dit mål…';

  @override
  String demoBy(String date) {
    return 'Senest $date';
  }

  @override
  String get demoMetricsTitle => 'Målbare handlinger';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min hver';
  }

  @override
  String get demoStepsTitle => 'Trin';

  @override
  String get demoSavedForLater =>
      'Når du sætter dine mål op, er dette klar til at blive gemt.';

  @override
  String get demoUsed => 'Du har allerede brugt dit gratis eksempel.';

  @override
  String get demoError =>
      'Vi kunne ikke lave dit eksempel. Prøv igen, eller skriv dit mål på en anden måde.';

  @override
  String get demoSkip => 'Spring over';

  @override
  String get starterTitle => 'Start med en skabelon';

  @override
  String get starterHint =>
      'Ét tryk, og det er udfyldt. Ret hvad du vil, og gem.';

  @override
  String get starterHoursApplied => 'Udfyldt. Tjek tiderne, og gem.';

  @override
  String get starterStudent => 'Studerende';

  @override
  String get starterOffice => 'Kontor 9–17';

  @override
  String get starterShift => 'Skifteholdsarbejde (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Undervisning';

  @override
  String get starterBlockShift => 'Vagt';

  @override
  String get starterObjLanguage => 'Lære et sprog';

  @override
  String get starterObjRun => 'Løbe 10 km';

  @override
  String get starterObjExam => 'Bestå en eksamen';

  @override
  String get starterObjReading => 'Læse 6 bøger';

  @override
  String get starterMetricLessons => 'Sproglektioner';

  @override
  String get starterMetricRuns => 'Træningsture';

  @override
  String get starterMetricStudy => 'Studiesessioner';

  @override
  String get starterMetricReading => 'Læsesessioner';

  @override
  String get starterUnitLessons => 'lektioner';

  @override
  String get starterUnitRuns => 'ture';

  @override
  String get starterUnitSessions => 'sessioner';

  @override
  String get starterUnitBooks => 'bøger';

  @override
  String get guideFreeTimeTotal => 'om ugen til dine mål';

  @override
  String get guideFitTitle => 'Kan dine mål nås?';

  @override
  String get guideFitFits =>
      'De kan. Dine planer fordeler arbejdet over din fritid.';

  @override
  String get guideFitTight =>
      'Det er stramt. Det kan lade sig gøre, men med lille margen: hver tabt dag tæller.';

  @override
  String get guideFitNoFit =>
      'Sådan kan de ikke nås. Udskyd en frist, sænk et mål eller fjern et mål.';

  @override
  String get guideFitReview => 'Gennemgå mål';

  @override
  String get guideContinueAnyway => 'Fortsæt alligevel';

  @override
  String get demoUnavailable =>
      'AI-eksemplet er ikke tilgængeligt lige nu. Tryk på Spring over for at fortsætte: du kan oprette dine mål senere.';

  @override
  String get demoBusy =>
      'AI\'en er optaget lige nu. Prøv igen om et minut, eller tryk på Spring over.';

  @override
  String get demoLoadingProfile =>
      'Forestiller mig en, der allerede har nået det…';

  @override
  String get demoLoadingActions =>
      'Gør det til handlinger, du kan gentage og måle…';

  @override
  String get demoLoadingSteps => 'Sætter trinene i rækkefølge…';

  @override
  String get introHoursTitle => 'Hvornår starter og slutter din dag?';

  @override
  String get introHoursText =>
      'Tryk for at angive, hvornår du står op, og hvornår du går i seng.';

  @override
  String get introHoursAwake => 'vågen hver dag';

  @override
  String get introHoursNote =>
      'Dine planer starter 30 minutter efter, du står op, og slutter 30 minutter før sengetid. Du kan finjustere det i Indstillinger.';

  @override
  String get introHoursTooShort =>
      'Hav mindst 2 timer mellem at stå op og gå i seng.';

  @override
  String get introWeekTitle => 'Hvordan ser din normale uge ud?';

  @override
  String introWeekText(String tab) {
    return 'Vælg den, der ligner din mest. Du kan ændre hver blok senere i “$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Du har allerede en fast uge. Du kan justere dens blokke her eller senere.';

  @override
  String get introWeekAdjust => 'Juster blokke';

  @override
  String introGoalNeeds(String goal, String time) {
    return '“$goal” kræver cirka $time om ugen.';
  }

  @override
  String get introGoalFits => 'Det passer, med luft.';

  @override
  String get introGoalTight =>
      'Det passer, men lige akkurat: hver tabt dag tæller.';

  @override
  String get introGoalNoFit =>
      'Sådan passer det ikke. Når du gemmer det, kan du rykke fristen eller sænke målet.';

  @override
  String get aiRecommended => 'Anbefalet';

  @override
  String get recapTitle => 'Gårsdagens fremskridt';

  @override
  String get recapIntro =>
      'Det her gjorde du i går, og så meget tættere kom du:';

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
    return '$percent % tættere på målet';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % tættere på denne indikators mål';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Mål · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Kom så';

  @override
  String get catchUpTitle => 'Indhent';

  @override
  String get catchUpIntro =>
      'Hvordan gik disse blokke fra de seneste dage? Dine fremskridt rettes, før i dag planlægges.';

  @override
  String get catchUpDone => 'Udført';

  @override
  String get catchUpPart => 'Delvis';

  @override
  String get catchUpSkipped => 'Sprunget over';

  @override
  String catchUpReps(String count) {
    return '$count gentagelser planlagt';
  }

  @override
  String get catchUpRepsDone => 'Udførte gentagelser';

  @override
  String get catchUpContinue => 'Planlæg i dag';

  @override
  String get reviewChip => 'Indikatorer klaret · hvordan gik det?';

  @override
  String get reviewAchievedChip => 'Nået';

  @override
  String get reviewMissedChip => 'Ikke nået';

  @override
  String get reviewTitle => 'Alle indikatorer klaret 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Nåede du „$goal“?';
  }

  @override
  String get reviewYes => 'Ja, jeg nåede det';

  @override
  String get reviewNo => 'Ikke helt';

  @override
  String get reviewWhatWrong => 'Hvad gik galt?';

  @override
  String get reviewWhatWrongHint =>
      'F.eks. jeg tog alle lektionerne, men kan stadig ikke føre en samtale';

  @override
  String get reviewNewWithAi => 'Nyt mål med AI';

  @override
  String get reviewRetry => 'Prøv igen selv';

  @override
  String get reviewJustSave => 'Gem bare';

  @override
  String get reviewCongrats => 'Tillykke! Målet er nået.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mit mål var „$goal“. Jeg klarede alle indikatorerne, men nåede det ikke. Hvad gik galt: $note. Lav et nyt mål til mig, der retter op på det.';
  }

  @override
  String get getsFasterWithPractice => 'Går hurtigere med øvelse';

  @override
  String get getsFasterWithPracticeHint =>
      'Hver gentagelse tager lidt kortere tid end den forrige (ned til det halve), så flere kan nås på en dag';

  @override
  String get eventsLocationAsk =>
      'Hvor skal vi lede efter begivenheder? Vi bruger det kun til søgning efter begivenheder; du kan ændre det i Indstillinger.';

  @override
  String get eventsUseMyLocation => 'Brug min placering';

  @override
  String get eventsLocationFailed =>
      'Kunne ikke finde din placering. Skriv din by i stedet.';

  @override
  String get eventsSearching =>
      'Søger på nettet efter begivenheder til dine mål… det kan tage op til et minut.';

  @override
  String get settingsGroupDay => 'Din dag';

  @override
  String get settingsGroupNotifications => 'Notifikationer';

  @override
  String get settingsGroupCalendar => 'Kalender og begivenheder';

  @override
  String get settingsGroupAccount => 'Konto og synkronisering';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Find begivenheder';

  @override
  String get eventFinderSearch => 'Søg';

  @override
  String get eventFinderAllGoals => 'Alle mål';

  @override
  String get eventFinderWhen => 'Hvornår';

  @override
  String get eventFinderWhere => 'Hvor';

  @override
  String get eventFinderAnyDay => 'Alle dage';

  @override
  String get eventFinderWeekdays => 'Ugedage';

  @override
  String get eventFinderPeriod => 'Datoer';

  @override
  String get eventFinderThisWeekend => 'Denne weekend';

  @override
  String get eventFinderNext2Weeks => 'Næste 2 uger';

  @override
  String get eventFinderThisMonth => 'Denne måned';

  @override
  String get eventFinderNext3Months => 'Næste 3 måneder';

  @override
  String get eventFinderDistance => 'Afstand';

  @override
  String get eventFinderAnyDistance => 'Enhver afstand';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Liste';

  @override
  String get eventFinderMap => 'Kort';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Vælg hvornår, hvor og hvilke mål, og tryk så på Søg.';

  @override
  String get eventFinderNoMatch =>
      'Ingen begivenheder passer til disse filtre.';

  @override
  String eventFinderAway(int km) {
    return '$km km væk';
  }

  @override
  String get eventFinderApply => 'Anvend';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online eller ikke på kortet: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Ingen begivenheder for dette mål endnu. Tryk på Søg for at finde nogle.';

  @override
  String get eventFinderSeeAll => 'Se alle';

  @override
  String get generateMonth => 'Opret måned';

  @override
  String generateMonthTitle(String month) {
    return 'Planlæg $month';
  }

  @override
  String get generateMonthIntro =>
      'Hver dag fra i dag til slutningen af måneden planlægges som en enkelt dag: dine timer, de gentagelser der skal til, begivenheder og din ugeskabelon. Hver dag medregner gentagelserne fra dagene før.';

  @override
  String get generateMonthKeepExisting =>
      'Behold dage, der allerede er planlagt';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planlægger dag $done af $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Planlagte dage: $count';
  }

  @override
  String get generateMonthNothing =>
      'Hver dag i denne måned havde allerede en plan.';

  @override
  String get settingsWhatsNew => 'Nyheder';

  @override
  String get changelogLoadError => 'Nyhederne kunne ikke indlæses. Prøv igen.';

  @override
  String get changelogViewOnWebsite => 'Se på hjemmesiden';

  @override
  String get settingsFeedback => 'Send feedback / Rapportér et problem';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Besked';

  @override
  String get feedbackMessageRequired => 'Skriv venligst en besked.';

  @override
  String get feedbackEmail => 'E-mail til svar (valgfrit)';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSent => 'Tak! Din besked er sendt.';

  @override
  String get feedbackSendError => 'Din besked kunne ikke sendes. Prøv igen.';

  @override
  String get feedbackAttachSettings =>
      'Vedhæft mine planindstillinger (anonymiseret)';

  @override
  String get feedbackAttachedPreview => 'Sendes med din besked:';

  @override
  String get eventAiButton => 'Skriv min begivenhed';

  @override
  String get eventAiTitle => 'Beskriv din begivenhed';

  @override
  String get eventAiHint =>
      'F.eks. Bymaraton den 15. marts kl. 9:00, jeg skal bruge en måned til at forberede mig. Tandlæge næste fredag kl. 17:00.';

  @override
  String get eventAiFilled => 'Udfyldt. Tjek det, og gem.';

  @override
  String get eventAiNoDate =>
      'Udfyldt, men der var ingen dato: vælg en, og gem.';

  @override
  String get eventAiNone =>
      'Der blev ikke fundet nogen begivenhed. Prøv med et navn og en dato.';

  @override
  String get eventAiManyTitle => 'Tilføj disse begivenheder?';

  @override
  String eventAiAdded(int count) {
    return 'Begivenheder tilføjet: $count';
  }

  @override
  String get eventAiChooseDate => 'Vælg en dato';

  @override
  String get eventAiManual => 'Udfyld manuelt';

  @override
  String get eventAiOneTitle => 'Tilføj denne begivenhed?';

  @override
  String get eventAiEdit => 'Rediger';

  @override
  String get catchUpAllDone => 'Alle udført';

  @override
  String get catchUpAllSkipped => 'Alle sprunget over';

  @override
  String get indicatorWhen => 'Hvornår';

  @override
  String get indicatorWhenHint => 'Planen placerer det kun i disse timer.';

  @override
  String get whenAnyTime => 'Når som helst';

  @override
  String get whenMorning => 'Morgen';

  @override
  String get whenAfternoon => 'Eftermiddag';

  @override
  String get whenEvening => 'Aften';

  @override
  String get whenCustom => 'Bestemte timer';

  @override
  String get indicatorWhenTooShort =>
      'Disse timer er kortere end én gentagelse.';

  @override
  String get indicatorPriority => 'Prioritet i dette mål';

  @override
  String get indicatorPriorityHint =>
      'Den kommer før målets andre indikatorer og bruger først målets ledige tid. Andre mål påvirkes ikke.';

  @override
  String get settingsSameDay => 'Samme dag hver dag';

  @override
  String get settingsSameDayHint =>
      'Nye planer holder hver indikator på samme tid som din seneste lignende dag. Når en er færdig, tager en anden fra målet dens plads.';

  @override
  String get settingsTheme => 'Udseende';

  @override
  String get settingsThemeDark => 'Mørk';

  @override
  String get settingsThemeLight => 'Lys';

  @override
  String get settingsContactHint =>
      'Virker noget ikke, eller har du en idé? Jeg læser hver besked.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Foretrækker du e-mail? Skriv til $email';
  }

  @override
  String get feedbackSendByEmail => 'Send med e-mail i stedet';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Ingen e-mailapp fundet. Adressen $email er kopieret.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Måltræ';

  @override
  String get goalTreeOpen => 'Se måltræet';

  @override
  String get goalTreeOpenHint =>
      'Hvor du er på vej hen, og hvad du allerede har nået';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Nået';

  @override
  String get goalTreeHere => 'Du er her';

  @override
  String get goalTreeAhead => 'Kommer snart';

  @override
  String get goalTreeLocked => 'Kommer efter det nuværende trin';

  @override
  String goalTreeIndicator(String name) {
    return 'Indikator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done af $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return '$left $unit tilbage';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % af vejen';
  }

  @override
  String get goalTreeHint =>
      'Træk for at flytte, knib for at zoome. Tryk på et trin for at se det.';

  @override
  String get goalTreeRecenter => 'Gå til hvor du er';

  @override
  String get goalTreeShowAll => 'Se hele træet';

  @override
  String get goalTreeNoPath =>
      'Nogle indikatorer har endnu ingen vej, så deres gren viser kun indikatoren.';

  @override
  String get goalTreeNoJoins =>
      'Dine indikatorer samles ikke endnu, så hver rod går direkte til målet.';

  @override
  String get goalTreeGenerate => 'Lav vej';

  @override
  String get goalTreeGenerated => 'Vejen er lavet';

  @override
  String get goalTreeRegenerate => 'Lav vejen igen';

  @override
  String get goalTreeFixHint => 'Passer denne del til dig?';

  @override
  String get goalTreeAlreadyDone => 'Allerede gjort';

  @override
  String get goalTreeTooVague => 'For vagt, del det op';

  @override
  String get goalTreeNotForMe => 'Ikke noget for mig, en anden måde';

  @override
  String get goalTreeUpdated => 'Træet er opdateret';

  @override
  String get goalTreeRebuildTitle => 'Del målet op igen?';

  @override
  String get goalTreeRebuildBody =>
      'AI\'en laver træet igen, så let som muligt, og delene erstatter målets indikatorer. Registrerede fremskridt på dem går tabt.';

  @override
  String get planGoalsChanged =>
      'Dine mål er ændret, siden planen blev lavet, så nogle blokke hører til trin, der ikke findes længere.';

  @override
  String get planGoalsChangedRemake => 'Lav dagens plan igen';

  @override
  String indicatorBy(String date) {
    return 'senest $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % bagud';
  }
}
