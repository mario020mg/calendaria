// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Prišlo je do napake. Poskusi znova.';

  @override
  String get offlineBadge =>
      'Brez povezave · tvoji podatki so shranjeni v tej napravi';

  @override
  String get activationRecovery => 'Dan za regeneracijo';

  @override
  String get activationSoft => 'Umirjen tempo';

  @override
  String get activationNormal => 'Običajen dan';

  @override
  String get activationIntense => 'Intenziven dan';

  @override
  String get activationSprint => 'Način šprinta';

  @override
  String get actionWork => 'Delo';

  @override
  String get actionMeeting => 'Sestanek';

  @override
  String get actionExercise => 'Vadba';

  @override
  String get actionMeal => 'Obrok';

  @override
  String get actionLearning => 'Učenje';

  @override
  String get actionAdmin => 'Administracija';

  @override
  String get actionCreative => 'Ustvarjalno';

  @override
  String get actionRest => 'Počitek';

  @override
  String get actionFree => 'Prosto';

  @override
  String get actionCommute => 'Pot';

  @override
  String get actionPersonal => 'Osebno';

  @override
  String get slotMorning => 'Vse dopoldne';

  @override
  String get slotAfternoon => 'Vse popoldne';

  @override
  String get slotEvening => 'Ves večer';

  @override
  String get slotAllDay => 'Ves dan';

  @override
  String get navToday => 'Danes';

  @override
  String get navObjectives => 'Cilji';

  @override
  String get navEvents => 'Dogodki';

  @override
  String get navWeek => 'Teden';

  @override
  String get navSettings => 'Nastavitve';

  @override
  String get discardChangesTitle => 'Zavržem spremembe?';

  @override
  String get discardChangesBody => 'Neshranjene spremembe bodo izgubljene.';

  @override
  String get cancel => 'Prekliči';

  @override
  String get discard => 'Zavrzi';

  @override
  String get difficultyEasy => 'Lahko';

  @override
  String get difficultyModerate => 'Zmerno';

  @override
  String get difficultyHard => 'Težko';

  @override
  String get difficultyVeryHard => 'Zelo težko';

  @override
  String get difficultyUnreachable => 'Nedosegljivo';

  @override
  String get difficultyTitle => 'Težavnost';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kazalnikov je preseglo rok nedokončanih.',
      few: '$count kazalniki so presegli rok nedokončani.',
      two: '$count kazalnika sta presegla rok nedokončana.',
      one: '$count kazalnik je presegel rok nedokončan.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Pred $date nimaš več prostega časa.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Do $date potrebuješ $pct % prostega časa: ne gre.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Do $date boš porabil $pct % prostega časa.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dogodkov pred roki',
      few: '$count dogodki pred roki',
      two: '$count dogodka pred roki',
      one: '$count dogodek pred roki',
      zero: 'Pred roki ni dogodkov',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dogodkov pred roki ($time rezervirano)',
      few: '$count dogodki pred roki ($time rezervirano)',
      two: '$count dogodka pred roki ($time rezervirano)',
      one: '$count dogodek pred roki ($time rezervirano)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Potrebuješ $time na dan';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Po stalnem urniku imaš na dan $time prostega';
  }

  @override
  String perDay(Object amount) {
    return '$amount/dan';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/dan²';
  }

  @override
  String get ofGoal => 'cilja';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      few: '$count dnevi',
      two: '$count dneva',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Hitrost napredka: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Pospešek napredka: $value';
  }

  @override
  String get requiredLabel => 'Potrebno:';

  @override
  String get onTrack => 'Po načrtu';

  @override
  String get behind => 'Zaostaja';

  @override
  String get breakdownTitle => 'Današnji načrt';

  @override
  String breakdownShort(Object time) {
    return 'Manjka $time · najnujnejše najprej';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Potrebuješ $needed od $free prostega';
  }

  @override
  String get breakdownStepTime => 'Razpoložljiv čas';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: najv. $time aktivno';
  }

  @override
  String get breakdownStepReps => 'Današnje ponovitve';

  @override
  String get breakdownNothingDue => 'Danes nič';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (ostane $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Potreben čas';

  @override
  String breakdownTotal(Object time) {
    return 'Skupaj: $time';
  }

  @override
  String get breakdownStepEvents => 'Dogodki';

  @override
  String get breakdownNoEvents => 'Danes nobenega';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervirano';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: brez trajanja, čas najdeš sam';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pripravi $name (čez $count dni)',
      two: 'Pripravi $name (čez $count dneva)',
      one: 'Pripravi $name (čez $count dan)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Čakajoča dejanja: $name';
  }

  @override
  String get breakdownStepFixed => 'Stalni urnik';

  @override
  String get breakdownNoFixed => 'Brez stalnega urnika';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'rok je bil $date';
  }

  @override
  String get breakdownDeadlineToday => 'rok danes';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'do $date, $count dni',
      two: 'do $date, $count dneva',
      one: 'do $date, $count dan',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Prosto za kazalnike';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time dogodki';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time stalno';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Premalo časa: manjka $time, najnujnejše gre najprej';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Vse gre, ostane $time';
  }

  @override
  String get blockMarkDone => 'Označi kot opravljeno';

  @override
  String get blockMoveLater => 'Premakni na pozneje';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Premakni \"$label\" na pozneje';
  }

  @override
  String get blockSkip => 'Preskoči ta blok';

  @override
  String blockSkipRequest(Object label) {
    return 'Odstrani blok \"$label\" in zapolni vrzel';
  }

  @override
  String get templatesLoadError =>
      'Tedenskih predlog ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get templatesTitle => 'Tedenska predloga';

  @override
  String get templatesSubtitle => 'Tvoj referenčni teden';

  @override
  String get templatesNew => 'Nova tedenska predloga';

  @override
  String get templatesEmpty => 'Ni tedenskih predlog.';

  @override
  String get templatesEmptyHint =>
      'Označi svoje stalne obveznosti; dnevni načrt se z njimi nikoli ne prekriva.';

  @override
  String get objectivesLoadError =>
      'Ciljev ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get objectivesCreateWithAi => 'Ustvari z UI';

  @override
  String get objectivesNew => 'Nov cilj';

  @override
  String get objectivesEmpty => 'Še ni ciljev.';

  @override
  String get objectivesEmptyHint => 'Določi merljiv cilj z rokom.';

  @override
  String get objectivesWriteSeveralWithAi => 'Napiši več z UI';

  @override
  String get planMonthly => 'Mesečno';

  @override
  String get planMonthlyPrice => '4,99 € / mesec';

  @override
  String get planMonthlyDetail => 'Prekliči kadar koli.';

  @override
  String get planYearly => 'Letno';

  @override
  String get planYearlyPrice => '39,99 € / leto';

  @override
  String get planYearlyDetail => 'To je 3,33 € na mesec.';

  @override
  String get planYearlyBadge => 'Prihrani 33 %';

  @override
  String get planLifetime => 'Doživljenjski';

  @override
  String get planLifetimePrice => '99,99 € enkratno';

  @override
  String get planLifetimeDetail => 'Eno plačilo, brez podaljšanj.';

  @override
  String get premiumBenefit1 => 'Neomejeni dnevni načrti z UI';

  @override
  String get premiumBenefit2 => 'Predlogi, ko cilj zaostaja';

  @override
  String get premiumFreePromise =>
      'Vse načrtovanje in opomniki ostanejo za vedno brezplačni. Premium pokriva samo gostovano UI DuaStella.';

  @override
  String get premiumActivated => 'Premium aktiviran! Hvala.';

  @override
  String get premiumNoPaymentYet =>
      'Plačila še ni. Če si pravkar plačal, počakaj nekaj sekund.';

  @override
  String get premiumCheckFailed =>
      'Naročnine ni bilo mogoče preveriti. Preveri povezavo.';

  @override
  String get premiumCompleteInBrowser =>
      'Dokončaj plačilo v brskalniku in se vrni v aplikacijo, da ga aktiviraš.';

  @override
  String get premiumLinkCopied =>
      'Brskalnika ni bilo mogoče odpreti. Povezava za plačilo je kopirana v odložišče.';

  @override
  String get premiumPaymentFailed =>
      'Plačila ni bilo mogoče dokončati. Poskusi znova.';

  @override
  String get premiumPending =>
      'Google Play čaka na plačilo. Premium se vklopi takoj, ko bo zaključeno.';

  @override
  String get premiumOtherAccount =>
      'Ta nakup pripada drugemu računu DuaStella. Prijavi se s tem računom, da ga boš lahko uporabljal.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play v tej napravi ni na voljo.';

  @override
  String get premiumManage => 'Upravljaj';

  @override
  String get premiumActive => 'Premium aktiven';

  @override
  String get premiumThanks => 'Hvala, ker podpiraš Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Paket $plan. Hvala, ker podpiraš Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Spremeni svoje cilje v dnevne ponovitve.';

  @override
  String get processing => 'Obdelujem…';

  @override
  String get continueLabel => 'Nadaljuj';

  @override
  String get checking => 'Preverjam…';

  @override
  String get premiumAlreadyPaid => 'Že sem plačal: preveri naročnino';

  @override
  String get aiModelEmpty => 'Model ne sme biti prazen.';

  @override
  String get aiSavedMissingKey =>
      'Nastavitve shranjene. Za uporabo UI je potreben še ključ API.';

  @override
  String get settingsSaved => 'Nastavitve shranjene';

  @override
  String get saveError => 'Shranjevanje ni uspelo. Poskusi znova.';

  @override
  String get settingsLoadError => 'Nastavitev ni bilo mogoče naložiti.';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get aiProviderTitle => 'Ponudnik UI';

  @override
  String get saving => 'Shranjujem…';

  @override
  String get save => 'Shrani';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Ključ API za $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'Konec dneva mora biti za njegovim začetkom.';

  @override
  String get settingsUsableHours => 'Uporabne ure';

  @override
  String get settingsDefaultActivation => 'Privzeta aktivacija';

  @override
  String get settingsAdvanced => 'Napredne možnosti';

  @override
  String get settingsContextSwitches => 'Preklopi konteksta';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Najv. na dan: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Rezerva za prehod: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energija';

  @override
  String get settingsPeakStart => 'Začetek vrha';

  @override
  String get settingsPeakEnd => 'Konec vrha';

  @override
  String get settingsValleyStart => 'Začetek padca';

  @override
  String get settingsValleyEnd => 'Konec padca';

  @override
  String get active => 'Aktivno';

  @override
  String get templateWhatTitle => 'Kaj boš počel?';

  @override
  String get templateWhatHint => 'npr. Učenje za izpit';

  @override
  String get next => 'Naprej';

  @override
  String get category => 'Kategorija';

  @override
  String get back => 'Nazaj';

  @override
  String get templateWhenTitle => 'Ob kateri uri?';

  @override
  String get start => 'Začetek';

  @override
  String get end => 'Konec';

  @override
  String get endAfterStart => 'Čas konca mora biti za začetkom';

  @override
  String templateOverlaps(Object days) {
    return 'Prekriva obstoječi blok: $days';
  }

  @override
  String get templateRepeatOn => 'Ponavljaj ob:';

  @override
  String get confirm => 'Potrdi';

  @override
  String get templateNameRequired => 'Ime tedenske predloge je obvezno.';

  @override
  String get templateDeleteTitle => 'Izbrišem teden?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" in vsi njegovi bloki bodo trajno izbrisani.';
  }

  @override
  String get delete => 'Izbriši';

  @override
  String get templateDeleteError =>
      'Tedenske predloge ni bilo mogoče izbrisati. Poskusi znova.';

  @override
  String get templateNameHint => 'Ime tedenske predloge…';

  @override
  String get templateDeleteTooltip => 'Izbriši tedensko predlogo';

  @override
  String get templateNoBlocks => 'Ta dan ni blokov';

  @override
  String get templateNoBlocksHint =>
      'Tapni \"Nov blok\", da dodaš stalne obveznosti.';

  @override
  String get templateDeleteBlock => 'Izbriši blok';

  @override
  String get templateNewBlock => 'Nov blok';

  @override
  String get eventsLoadError =>
      'Dogodkov ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get eventsSubtitle => 'Pomembni datumi v letu';

  @override
  String get eventsNew => 'Nov dogodek';

  @override
  String get eventsEmpty => 'Ni letnih dogodkov';

  @override
  String get eventsEmptyHint =>
      'Dodaj rojstne dneve, obletnice\nin druge ponavljajoče se datume.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni priprav',
      two: '$count dneva priprav',
      one: '$count dan priprav',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dejanj',
      few: '$count dejanja',
      two: '$count dejanji',
      one: '$count dejanje',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Novo nadaljnje dejanje';

  @override
  String get description => 'Opis';

  @override
  String get eventPostActionHint => 'npr. Pošlji zahvalo';

  @override
  String get eventDeadlineHours => 'Rok (ure)';

  @override
  String get enterNumberAboveZero => 'Vnesi število, večje od 0';

  @override
  String get eventActionType => 'Vrsta dejanja';

  @override
  String get add => 'Dodaj';

  @override
  String get eventDelete => 'Izbriši dogodek';

  @override
  String deleteConfirmBody(Object name) {
    return 'Izbrišem \"$name\"? Tega ni mogoče razveljaviti.';
  }

  @override
  String get remove => 'Izbriši';

  @override
  String get deleteError => 'Brisanje ni uspelo. Poskusi znova.';

  @override
  String get eventEdit => 'Uredi dogodek';

  @override
  String get name => 'Ime';

  @override
  String get eventNameHint => 'npr. Letni sestanek';

  @override
  String get requiredField => 'Obvezno';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Vsako leto';

  @override
  String get eventOneOff => 'Samo enkrat';

  @override
  String get eventsSearchNow => 'Išči dogodke zdaj';

  @override
  String eventsSearchDone(int count) {
    return 'Najdeni predlagani dogodki: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Najprej dodajte cilj, da poiščete povezane dogodke.';

  @override
  String get eventsSearchLimit =>
      'Dosegli ste omejitev iskanj dogodkov. Poskusite pozneje.';

  @override
  String get settingsEventLocation => 'Lokacija za dogodke';

  @override
  String get settingsCity => 'Mesto';

  @override
  String get settingsCityHint => 'npr. Ljubljana';

  @override
  String get settingsOnlineOnly => 'Samo spletni dogodki';

  @override
  String get eventsSearchError =>
      'Dogodkov ni bilo mogoče poiskati. Poskusite znova.';

  @override
  String get eventsSuggested => 'Predlagani';

  @override
  String get eventsSuggestedAdd => 'Dodaj';

  @override
  String get eventsSuggestedAdded => 'Dogodek je dodan med vaše dogodke';

  @override
  String get eventsSuggestedAddError => 'Dogodka ni bilo mogoče dodati.';

  @override
  String get eventsSuggestedOpenLink => 'Odpri povezavo';

  @override
  String get eventsSuggestedOpenError => 'Povezave ni bilo mogoče odpreti.';

  @override
  String get eventSlot => 'Del dneva';

  @override
  String get eventSlotHelper => 'Blokira ta del dneva v načrtu.';

  @override
  String get eventNoSlot => 'Brez dela dneva';

  @override
  String get duration => 'Trajanje';

  @override
  String get eventDurationHelper =>
      'Ta čas se rezervira v dnevnem načrtu. Brez trajanja: čas najdeš sam.';

  @override
  String get noDuration => 'Brez trajanja';

  @override
  String get eventDurationCustom => 'Po meri…';

  @override
  String get durationHoursLabel => 'Ure';

  @override
  String get durationMinutesLabel => 'Minute';

  @override
  String get eventDurationInvalid => 'Vnesite trajanje med 1 min in 24 h';

  @override
  String get eventPrepDaysLabel => 'Dnevi priprav';

  @override
  String get enterNumberAtLeastZero => 'Vnesi število ≥ 0';

  @override
  String get moreOptions => 'Več možnosti';

  @override
  String get goalColor => 'Barva cilja';

  @override
  String get eventMinActivation => 'Najnižja raven aktivacije';

  @override
  String get eventNoMinimum => 'Brez minimuma';

  @override
  String get notes => 'Opombe';

  @override
  String get eventPostActions => 'Nadaljnja dejanja';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h pozneje';
  }

  @override
  String get eventDeletePostAction => 'Izbriši nadaljnje dejanje';

  @override
  String get eventAddPostAction => 'Dodaj nadaljnje dejanje';

  @override
  String get upcomingLoadError =>
      'Prihodnjih mesecev ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get upcomingTitle => 'Prihodnji meseci';

  @override
  String get upcomingLegendEvent => 'Dogodek';

  @override
  String get upcomingLegendPlan => 'Shranjen načrt';

  @override
  String get upcomingLegendFinish => 'Kazalnik dokončan';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Ponovitve dokonča $date';
  }

  @override
  String get upcomingNoEvents => 'Ta mesec ni dogodkov';

  @override
  String get builderNoneFound =>
      'V besedilu nisem našel ciljev. Poskusi o vsakem povedati malo več.';

  @override
  String get builderIntro =>
      'Napiši svoje cilje, kot ti pridejo na misel: enega v vrstico ali vse skupaj. UI ustvari vsakega z njegovimi kazalniki.';

  @override
  String get builderHint =>
      'Shujšati 5 kg do poletja\nLetos prebrati 12 knjig\nNaučiti se plavati kravl';

  @override
  String get builderCreating => 'Ustvarjam…';

  @override
  String get builderCreate => 'Ustvari cilje';

  @override
  String get builderReviewIntro =>
      'Odstrani tiste, ki jih ne želiš. Vsakega lahko pozneje urediš.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ustvari $count ciljev',
      few: 'Ustvari $count cilje',
      two: 'Ustvari $count cilja',
      one: 'Ustvari $count cilj',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Napiši znova';

  @override
  String get builderRemove => 'Odstrani cilj';

  @override
  String untilDate(Object date) {
    return 'do $date';
  }

  @override
  String get stepByStep => 'Korak za korakom';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Rok je potekel — pri \"$name\" ti manjka še $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Pri \"$name\" potrebuješ $amount/dan, da ujameš rok.';
  }

  @override
  String get reloadError => 'Ponovno nalaganje ni uspelo. Poskusi znova.';

  @override
  String get valueLogged => 'Vrednost zabeležena';

  @override
  String get invalidNumber => 'Neveljavno število';

  @override
  String get indicatorUpdated => 'Kazalnik posodobljen';

  @override
  String get objectiveDelete => 'Izbriši cilj';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Izbrišem \"$name\", njegove kazalnike in vso zgodovino?';
  }

  @override
  String get objectiveEdit => 'Uredi cilj';

  @override
  String get logProgress => 'Zabeleži napredek';

  @override
  String get value => 'Vrednost';

  @override
  String get enterValue => 'Vnesi vrednost';

  @override
  String get noteOptional => 'Opomba (neobvezno)';

  @override
  String get indicators => 'Kazalniki';

  @override
  String stepNumber(Object number) {
    return 'Korak $number';
  }

  @override
  String get currentLabel => 'Trenutno:';

  @override
  String get history => 'Zgodovina';

  @override
  String get noEntriesYet => 'Še ni vnosov';

  @override
  String get currentValue => 'Trenutna vrednost';

  @override
  String afterStep(Object name) {
    return 'Po: $name';
  }

  @override
  String get completed => 'Dokončano';

  @override
  String get currentStep => 'Trenutni korak';

  @override
  String otherwiseDelays(Object name) {
    return 'Sicer zamuja \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Rok kazalnika ne sme biti po roku cilja';

  @override
  String get addAtLeastOneIndicator =>
      'Za shranjevanje cilja dodaj vsaj en kazalnik';

  @override
  String get duplicateIndicatorNames => 'Nekateri kazalniki imajo enako ime';

  @override
  String get fillBeforeGenerating =>
      'Pred ustvarjanjem izpolni ime, enoto in ciljno vrednost.';

  @override
  String get goalMustBeNumber => 'Ciljna vrednost mora biti veljavno število.';

  @override
  String get replaceIndicatorsTitle => 'Zamenjam kazalnike?';

  @override
  String get replaceIndicatorsBody =>
      'Trenutni kazalniki bodo zamenjani s tistimi, ki jih predlaga UI.';

  @override
  String get replace => 'Zamenjaj';

  @override
  String get theGoal => 'Cilj';

  @override
  String get objectiveNameHint => 'Trebušne mišice, 50 tisoč €, Partner…';

  @override
  String get objectiveDescriptionHint =>
      'Kaj ta cilj spremeni v tvojem življenju?';

  @override
  String get unit => 'Enota';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Ciljna vrednost';

  @override
  String get mustBeAboveZero => 'Mora biti večje od 0';

  @override
  String get deadline => 'Rok';

  @override
  String get initialValue => 'Začetna vrednost';

  @override
  String get initialValueHint => 'Neobvezno — zabeleži izhodišče zdaj.';

  @override
  String get ai => 'UI';

  @override
  String get indicatorsHint =>
      'Dejanja, ki naredijo doseganje cilja neizogibno.';

  @override
  String get noIndicatorsWarning =>
      'Ni kazalnikov — načrt ne bo vedel, kaj načrtovati.';

  @override
  String get stepByStepHint =>
      'Drug za drugim, v tem vrstnem redu: naslednji se začne, ko se prejšnji konča.';

  @override
  String get saveChanges => 'Shrani spremembe';

  @override
  String get createGoal => 'Ustvari cilj';

  @override
  String indicatorNumber(Object number) {
    return 'Kazalnik $number';
  }

  @override
  String get moveStepUp => 'Premakni korak gor';

  @override
  String get moveStepDown => 'Premakni korak dol';

  @override
  String get deleteIndicator => 'Izbriši kazalnik';

  @override
  String get indicatorNameHint => '10.000 šahovskih problemov';

  @override
  String get actionDescription => 'Opis dejanja';

  @override
  String get actionDescriptionHint =>
      'Reševanje taktičnih problemov na Lichess';

  @override
  String get indicatorUnitHint => 'problemi, knjige…';

  @override
  String get total => 'Skupaj';

  @override
  String get invalid => 'Neveljavno';

  @override
  String get current => 'Trenutno';

  @override
  String get minutesPerUnit => 'Minute na enoto';

  @override
  String get minutesPerUnitHint => 'npr. 3 min na problem';

  @override
  String get indicatorDeadline => 'Rok kazalnika';

  @override
  String get oncePerDay => 'Enkrat na dan';

  @override
  String get oncePerDayHint =>
      'Največ ena ponovitev na dan, za dnevne navade, kot je pitje 2 l vode';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingNext => 'Naprej';

  @override
  String get onboardingWelcomeTitle => 'Dobrodošel v Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Pokaži uvod';

  @override
  String get accountTitle => 'Račun';

  @override
  String get accountSignedOut =>
      'Neobvezno. Potrebno za Premium, da deluje na vseh tvojih napravah.';

  @override
  String get accountSignIn => 'Prijava';

  @override
  String get accountSignOut => 'Odjava';

  @override
  String get accountDelete => 'Izbriši račun';

  @override
  String get accountDeleteConfirm =>
      'Izbrisati račun? Aktivna naročnina Premium bo preklicana, račun pa izbrisan s strežnika. Tvoji načrti ostanejo na tej napravi.';

  @override
  String get accountDeleted => 'Račun izbrisan.';

  @override
  String get accountDeleteError =>
      'Računa ni bilo mogoče izbrisati. Poskusi znova.';

  @override
  String accountSignedInAs(Object email) {
    return 'Prijavljen kot $email';
  }

  @override
  String get signInIntro =>
      'Prijavi se z e-pošto in geslom. Si nov? Izberi geslo z vsaj 8 znaki in ustvari račun.';

  @override
  String get signInEmail => 'E-pošta';

  @override
  String get signInSendCode => 'Pošlji kodo';

  @override
  String signInCodeSent(Object email) {
    return 'Na $email smo poslali 6-mestno kodo. Vnesi jo spodaj.';
  }

  @override
  String get signInCode => '6-mestna koda';

  @override
  String get signInResend => 'Pošlji novo kodo';

  @override
  String get signInChangeEmail => 'Uporabi drug e-poštni naslov';

  @override
  String get signInErrorEmail => 'Vnesi veljaven e-poštni naslov.';

  @override
  String get signInErrorCode => 'Koda je napačna ali je potekla.';

  @override
  String get signInErrorTooSoon => 'Počakaj minuto, preden zahtevaš novo kodo.';

  @override
  String get signInErrorTooMany =>
      'Preveč poskusov. Novo kodo zahtevaj pozneje.';

  @override
  String get signInErrorUnavailable =>
      'Prijava trenutno ni na voljo. Poskusi pozneje.';

  @override
  String get signInErrorNetwork =>
      'Strežnika ni mogoče doseči. Preveri povezavo.';

  @override
  String get signInPassword => 'Geslo';

  @override
  String get signInCreateAccount => 'Ustvari račun';

  @override
  String get signInUseCode => 'Raje mi pošlji kodo po e-pošti';

  @override
  String get signInErrorPassword => 'Napačen e-poštni naslov ali geslo.';

  @override
  String get signInErrorPasswordLength => 'Geslo mora imeti vsaj 8 znakov.';

  @override
  String get signInErrorExists =>
      'Račun s tem e-poštnim naslovom že obstaja. Prijavi se z njegovim geslom.';

  @override
  String get premiumSignInNeeded =>
      'Prijavi se, da boš lahko uporabljal Premium: ostane na tvojem računu, na vseh tvojih napravah.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizira tvoj dan glede na tvoje cilje, datume, rutino in energijo. Za izdelavo načrtov uporablja UI.';

  @override
  String get howtoWelcomeText =>
      'Tako jo uporabljaš, v 3 hitrih korakih: zapiši svoje cilje, vnesi svoj stalni teden in dodaj dogodke v letu. Nato ti aplikacija načrtuje vsak dan.';

  @override
  String get howtoObjectivesTitle => '1. Zapiši svoje cilje';

  @override
  String howtoObjectivesText(Object tab) {
    return 'V razdelku »$tab« zapišeš, kaj želiš doseči in do kdaj, na primer »prebrati 12 knjig do decembra«. Aplikacija izračuna, koliko narediti vsak dan.';
  }

  @override
  String get howtoWeekTitle => '2. Vnesi svoj stalni teden';

  @override
  String howtoWeekText(Object tab) {
    return 'V razdelku »$tab« vneseš svoj stalni teden: služba, predavanja, telovadnica, družina … Vsak dnevni načrt upošteva te ure.';
  }

  @override
  String get howtoEventsTitle => '3. Dodaj dogodke v letu';

  @override
  String howtoEventsText(Object tab) {
    return 'V razdelku »$tab« dodaš rojstne dneve, izpite ali podaljšanja. Aplikacija te pripravi vnaprej in te spomni, kaj sledi.';
  }

  @override
  String get howtoTodayTitle => 'Tvoj načrt vsak dan';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'V razdelku »$tab« dobiš načrt dneva: tapni »$button«, odkljukaj vsak opravljen blok in ga prilagodi, ko se načrti spremenijo.';
  }

  @override
  String get howtoNotifTitle => 'Opomniki';

  @override
  String get howtoNotifText =>
      'Dovoli obvestila in aplikacija ti bo sporočila, ko se začne vsak blok tvojega načrta.';

  @override
  String get howtoNotifAllow => 'Dovoli obvestila';

  @override
  String get howtoNotifAllowed => 'Obvestila dovoljena.';

  @override
  String get howtoNotifLater => 'Opomnike lahko vklopiš pozneje v Nastavitvah.';

  @override
  String get howtoAccountTitle => 'Tvoj račun (neobvezno)';

  @override
  String get howtoAccountText =>
      'Aplikacijo lahko uporabljaš brez računa. Za Premium (načrti z UI in resnični dogodki za tvoje cilje) ustvari brezplačen račun z Googlom ali e-pošto.';

  @override
  String get howtoStartSetup => 'Začni nastavitev';

  @override
  String guideStepOf(int n, int total) {
    return 'Korak $n od $total';
  }

  @override
  String get guideObjectivesTitle => 'Tukaj zapiši svoje cilje';

  @override
  String get guideObjectivesText =>
      'Tapni + zgoraj in zapiši, kaj želiš doseči in do kdaj.';

  @override
  String get guideEventsTitle => 'Tukaj dodaj dogodke v letu';

  @override
  String get guideEventsText =>
      'Tapni + zgoraj in dodaj rojstne dneve, izpite ali podaljšanja.';

  @override
  String get guideTodayStepTitle => 'Ustvari svoj dan';

  @override
  String guideTodayStepText(String button) {
    return 'Tapni »$button« in aplikacija bo iz vsega, kar si nastavil(-a), sestavila današnji načrt.';
  }

  @override
  String get guideTodayTitle => 'Vse je pripravljeno!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'To je »$tab«: tapni »$button« in dobiš današnji načrt. Ko se kaj začne, dobiš opomnik.';
  }

  @override
  String get guideWaiting => 'Za nadaljevanje dodaj vsaj enega.';

  @override
  String get guideSkipStep => 'Preskoči';

  @override
  String get guideDone => 'Končano';

  @override
  String get guideExit => 'Zapri vodnik';

  @override
  String get settingsWakeTime => 'Čas vstajanja';

  @override
  String get settingsBedTime => 'Čas spanja';

  @override
  String get settingsPlanFrom => 'Načrtuj od';

  @override
  String get settingsPlanUntil => 'Načrtuj do';

  @override
  String get settingsWindowOutsideDay =>
      'Ure za načrtovanje morajo biti med časom vstajanja in časom spanja.';

  @override
  String get guideObjectivesWaiting =>
      'Za nadaljevanje dodajte cilj z rokom in meritvijo.';

  @override
  String get settingsNotifications => 'Opomniki';

  @override
  String get settingsNotificationsHint =>
      'Obvestilo, ko se začne vsak blok tvojega načrta.';

  @override
  String get settingsCalendarSync => 'Sinhronizacija koledarjev';

  @override
  String get settingsCalendarSyncHint =>
      'Privzeto izklopljeno. Uporablja koledarje Google, Apple ali Outlook v tem telefonu.';

  @override
  String get settingsCalendarRead => 'Beri moje koledarje';

  @override
  String get settingsCalendarReadHint =>
      'Tvoj načrt se nikoli ne prekriva s sestanki.';

  @override
  String get settingsCalendarWrite => 'Zapisuj načrt v koledar DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Izbrišem koledar DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Načrt se vanj ne zapisuje več. Izbrišem koledar DuaStella in njegove dogodke s tega telefona? Drugi koledarji se ne spremenijo.';

  @override
  String get settingsCalendarCleanupKeep => 'Obdrži ga';

  @override
  String get settingsCalendarWriteHint =>
      'Drugi koledarji se nikoli ne spremenijo.';

  @override
  String get settingsCalendarPick => 'Koledarji za preverjanje';

  @override
  String get settingsCalendarNoAccess =>
      'Ni dostopa do tvojih koledarjev. Tapni, da ga dovoliš.';

  @override
  String get todayExternalEventLabel => 'Dogodek v koledarju';

  @override
  String get blockEventLabel => 'Dogodek';

  @override
  String get todayExternalEventBusy => 'Zasedeno';

  @override
  String get settingsCoachMode => 'Nežen trener';

  @override
  String get settingsCoachModeHint =>
      'Ko je težko začeti: opomnik 5 minut pred vsakim blokom in »Še vedno pri tem?«, ko se konča.';

  @override
  String get syncKeyTitle => 'Šifriranje sinhronizacije';

  @override
  String get syncKeySignedOut =>
      'Prijavi se, da nastaviš sinhronizacijo med svojimi napravami s celovitim šifriranjem.';

  @override
  String get syncKeyNone =>
      'Tvoji podatki se pred sinhronizacijo šifrirajo na tej napravi s ključem, ki ga imajo samo tvoje naprave. Ustvari ključ na prvi napravi, nato vnesi istega na drugih.';

  @override
  String get syncKeyCreate => 'Ustvari ključ';

  @override
  String get syncKeyEnter => 'Ključ že imam';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Ključ nastavljen na tej napravi · prstni odtis $fingerprint. Vsaka naprava z istim ključem pokaže isti prstni odtis.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Ta naprava ključa ni mogla varno shraniti. Po ponovnem zagonu aplikacije ga vnesi znova.';

  @override
  String get syncKeyOffline =>
      'Brez povezave. Ključ ostane v tej napravi in se uporabi, ko boš spet na spletu.';

  @override
  String get syncKeyRemove => 'Odstrani ključ s te naprave';

  @override
  String get syncKeyRemoveConfirm =>
      'Sinhronizacija se na tej napravi ustavi, dokler ključa ne vneseš znova. Tvoji podatki tukaj se ne izbrišejo.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'To je tvoja koda za obnovitev. Zapiši si jo ali jo shrani v upravitelja gesel: potreboval jo boš na drugih napravah in nihče, niti mi, je ne more obnoviti. Lahko jo zamenjaš s svojim geslom z vsaj $count znaki.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Vnesi kodo za obnovitev ali geslo, ki si ga ustvaril na prvi napravi.';

  @override
  String get syncKeyField => 'Koda za obnovitev ali geslo';

  @override
  String get syncKeyCopy => 'Kopiraj';

  @override
  String get syncKeyCopied => 'Kopirano';

  @override
  String get syncKeySavedCheck => 'Shranil sem jo na varno mesto';

  @override
  String syncKeyTooShort(Object count) {
    return 'Uporabi vsaj $count znakov.';
  }

  @override
  String get syncKeyDeriving => 'Ustvarjanje ključa…';

  @override
  String get syncKeyError => 'Ključa ni bilo mogoče ustvariti. Poskusi znova.';

  @override
  String get syncTitle => 'Sinhronizacija';

  @override
  String get syncSwitchHint =>
      'Šifriraj načrte, cilje, dogodke in nastavitve v tej napravi ter jih sinhroniziraj z drugimi napravami.';

  @override
  String get syncNever => 'Še ni sinhronizirano';

  @override
  String syncLastSync(Object time) {
    return 'Zadnja sinhronizacija: $time';
  }

  @override
  String get syncSyncing => 'Sinhroniziranje…';

  @override
  String get syncNow => 'Sinhroniziraj zdaj';

  @override
  String syncPending(Object count) {
    return 'Spremembe, ki čakajo na pošiljanje: $count';
  }

  @override
  String get syncSignedOut => 'Prijavi se za sinhronizacijo med napravami.';

  @override
  String get syncNeedsKey =>
      'Spodaj nastavi ključ za sinhronizacijo, da začneš.';

  @override
  String get syncOffline =>
      'Brez povezave. Spremembe so shranjene v tej napravi in bodo poslane, ko boš spet na spletu.';

  @override
  String syncWrongKey(Object count) {
    return 'Spremembe iz druge naprave, ki jih ni bilo mogoče dešifrirati: $count. Preveri, ali vse naprave prikazujejo enak prstni odtis ključa.';
  }

  @override
  String get syncStorageFull =>
      'Prostor za sinhronizacijo tvojega računa je poln.';

  @override
  String get syncServerError =>
      'Sinhronizacija ni uspela. Kmalu bo poskusila znova.';

  @override
  String get privacyHeadline => 'Tvoji podatki so tvoji';

  @override
  String get privacyOfflineTitle => 'Deluje brez povezave';

  @override
  String get privacyOfflineText =>
      'Celotna aplikacija teče v tvoji napravi. Načrtuj dan, urejaj cilje in prejemaj opomnike brez povezave; spremembe se sinhronizirajo, ko si spet na spletu.';

  @override
  String get privacySyncTitle => 'Sinhronizira zasebno';

  @override
  String get privacySyncText =>
      'Telefon, računalnik in brskalnik si delijo iste načrte, šifrirane od konca do konca s ključem, ki ga imajo samo tvoje naprave. Naš strežnik hrani podatke, ki jih ne more prebrati.';

  @override
  String get privacyKeyTitle =>
      'Tvoj ključ za UI nikoli ne zapusti tvoje naprave';

  @override
  String get privacyKeyText =>
      'Uporabi svoj ključ za UI: ostane v varni shrambi tvoje naprave in gre samo k tvojemu ponudniku UI, nikoli na naš strežnik in nikoli v sinhronizacijo.';

  @override
  String get signInTitle => 'Prijava ali nov račun';

  @override
  String get signInAccountIntro =>
      'Ustvarjanje računa in prijava sta isti korak: prvič se tvoj račun ustvari. Tvoji načrti ostanejo na tem telefonu.';

  @override
  String get signInWithGoogle => 'Nadaljuj z Googlom';

  @override
  String get signInOr => 'ali';

  @override
  String get signInWithEmail => 'Nadaljuj z e-pošto';

  @override
  String get notifChannelName => 'Opomniki načrta';

  @override
  String get notifChannelDescription =>
      'Obvestilo, ko se začne vsak blok tvojega dnevnega načrta.';

  @override
  String get notifDefaultTitle => 'Čas za naslednji blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Zdaj: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Začne se čez 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Še vedno delaš na tem?';

  @override
  String get notifActionDone => 'Opravljeno';

  @override
  String get notifActionMoveLater => 'Premakni na pozneje';

  @override
  String get progressAndDate => 'Napredek in datum';

  @override
  String get planLoadError => 'Načrta ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get pickDay => 'Izberi dan';

  @override
  String get blockStateSaveError =>
      'Stanja bloka ni bilo mogoče shraniti. Poskusi znova.';

  @override
  String get indicatorProgressSaveError =>
      'Napredka kazalnika ni bilo mogoče shraniti. Poskusi znova.';

  @override
  String get dataLoadError =>
      'Podatkov ni bilo mogoče naložiti. Poskusi znova.';

  @override
  String get generatePlanToday => 'Ustvari današnji načrt';

  @override
  String generatePlanForDate(Object date) {
    return 'Ustvari načrt za $date';
  }

  @override
  String get activationLevel => 'Raven aktivacije';

  @override
  String get noWeekTemplate => 'Brez tedenske predloge';

  @override
  String get restrictionsToday => 'Današnje omejitve (neobvezno)';

  @override
  String restrictionsForDate(Object date) {
    return 'Omejitve za $date (neobvezno)';
  }

  @override
  String get restrictionsHint => 'Npr.: Brez sestankov pred 10… (prebere UI)';

  @override
  String get generatePlan => 'Ustvari načrt';

  @override
  String get startOverTitle => 'Začnem znova?';

  @override
  String get startOverBody => 'Trenutni načrt bo zamenjan.';

  @override
  String get previousDay => 'Prejšnji dan';

  @override
  String get nextDay => 'Naslednji dan';

  @override
  String get noPlanToday => 'Za danes ni načrta';

  @override
  String noPlanForDate(Object date) {
    return 'Ni načrta za $date';
  }

  @override
  String get noPlanHint => 'Ustvari osebni načrt\nin začni svoj dan.';

  @override
  String get generating => 'Ustvarjam…';

  @override
  String get generateMyPlanToday => 'Ustvari moj načrt za danes';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Ustvari moj načrt za $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Od načrta ostane še $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done od $total blokov',
      one: '$done od $total bloka',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Danes ne gre';

  @override
  String get addError => 'Dodajanje ni uspelo. Poskusi znova.';

  @override
  String get onlyTodayBlocks => 'Odkljukaš lahko samo današnje bloke.';

  @override
  String get howThisScheduleWasMade => 'Kako je nastal ta urnik';

  @override
  String get adjusting => 'Prilagajam…';

  @override
  String get adjustPlan => 'Prilagodi načrt';

  @override
  String get adjustHint => 'Npr.: Premakni vadbo na popoldne, dodaj dremež…';

  @override
  String get applyAdjustment => 'Uporabi prilagoditev';

  @override
  String get startOver => 'Začni znova';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blok je prekrival stalno obveznost (\"$description\", $time) in je bil odstranjen.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'UI je premaknila, skrajšala ali odstranila stalno obveznost (\"$description\", $time); samodejno je bila obnovljena.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tvoj urnik je danes poln: najdi čas za \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Odstranjenih je bilo $count blokov, ki niso bili tvoji kazalniki.',
      one: 'Odstranjen je bil $count blok, ki ni bil tvoj kazalnik.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Za $provider ni nastavljenega ključa API. Dodaj ga v Nastavitvah, da boš ustvarjal načrte z UI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'UI je vrnila odgovor v nepričakovani obliki. Poskusi znova.';

  @override
  String errorAiService(Object code) {
    return 'Storitev UI je vrnila napako (koda $code). Poskusi znova čez nekaj minut.';
  }

  @override
  String get errorAiUnreadable =>
      'UI je vrnila odgovor, ki ga ni bilo mogoče razumeti. Poskusi znova.';

  @override
  String get errorAiTimeout =>
      'Zahteva za UI je trajala predolgo. Poskusi znova.';

  @override
  String get errorAiConnection =>
      'Povezava s storitvijo UI ni uspela. Preveri internetno povezavo in poskusi znova.';

  @override
  String get errorUnexpected =>
      'Prišlo je do nepričakovane napake. Poskusi znova.';

  @override
  String warnActivationRaised(Object level) {
    return 'Raven aktivacije je zvišana na \"$level\" zaradi bližnjega dogodka.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Kazalniki danes potrebujejo $needed min, na voljo pa je le $available min; manjka $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Preklopi konteksta: $count (najv. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktivni čas ($active min) pod minimumom ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktivni čas ($active min) nad maksimumom ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Urnik je narejen v aplikaciji, brez UI: najprej stalne obveznosti in dogodki; nato vsak cilj v enem neprekinjenem bloku, najbolj zaostali najprej';

  @override
  String localPlanPeak(Object time) {
    return ', miselno delo v vrhu energije ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' in vadba v padcu energije ($time)';
  }

  @override
  String get templateAiButton => 'Napiši moj urnik';

  @override
  String get templateAiTitle => 'Opiši svoj stalni urnik';

  @override
  String get templateAiHint =>
      'Npr.: Delo 8:00–17:00 od ponedeljka do petka, fitnes torek in četrtek 19:00–20:30';

  @override
  String get templateAiCreate => 'Ustvari bloke';

  @override
  String templateAiAdded(int count) {
    return 'Dodani bloki: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Niso dodani zaradi prekrivanja: $count';
  }

  @override
  String get templateAiNone =>
      'Urnika ni bilo mogoče najti. Poskusi z dnevi in urami.';

  @override
  String get templateAiOrImage =>
      'Ali dodaj fotografijo ali posnetek zaslona svojega urnika.';

  @override
  String get templateAiGallery => 'Galerija';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Slika dodana';

  @override
  String get templateAiImageRemove => 'Odstrani sliko';

  @override
  String get eventsSearchPremiumOnly =>
      'Za to funkcijo potrebuješ Premium. Premium poišče resnične dogodke v tvoji bližini, povezane s tvojimi cilji.';

  @override
  String get eventsSearchSeePremium => 'Poglej Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Dogodki za tvoje cilje';

  @override
  String get eventsPremiumTeaserText =>
      'S Premium izveš za vse resnične dogodke, povezane s tvojimi cilji (turnirji, jezikovne izmenjave, tekaške prireditve…), v bližini ali na spletu, z datumom in povezavo, in jih z enim dotikom dodaš v načrt.';

  @override
  String get aiChoiceTitle => 'Katero UI želite uporabljati?';

  @override
  String get aiChoiceText =>
      'Kadar koli jo lahko spremenite v Nastavitve → UI.';

  @override
  String get aiModeDuaStella => 'UI DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nič za nastavljanje: UI teče na našem strežniku. Potrebna sta račun in Premium.';

  @override
  String get aiModeOwnKey => 'Moj ključ';

  @override
  String get aiModeOwnKeyText =>
      'Prilepite svoj ključ Anthropic ali OpenAI. Plačate ga vi in shrani se samo v tem telefonu.';

  @override
  String get aiModeLater => 'Pozneje';

  @override
  String get aiModeLaterText =>
      'Aplikacija deluje tudi brez UI, z načrti po pravilih. To lahko spremenite v Nastavitve → UI.';

  @override
  String get aiKeyCheck => 'Preveri in shrani';

  @override
  String get aiKeyChecking => 'Preverjanje…';

  @override
  String get aiKeyValid => 'Ključ deluje in je shranjen';

  @override
  String get aiKeyInvalid =>
      'Ta ključ ne deluje. Preverite ga in poskusite znova.';

  @override
  String get errorAiOff => 'UI ni izbrana. Izberite jo v Nastavitve → UI.';

  @override
  String get errorAiNeedsAccount =>
      'UI DuaStella potrebuje račun. Prijavite se v Nastavitvah.';

  @override
  String get errorAiNeedsPremium =>
      'UI DuaStella je del Premium. Pridobite Premium ali uporabite svoj ključ v Nastavitve → UI.';

  @override
  String get notNow => 'Ne zdaj';

  @override
  String get planFree => 'Brezplačno';

  @override
  String get planFreeDetail =>
      'Cilji, rutine, datumi v letu, dnevni načrti in opomniki, za vedno brezplačno. Načrti po pravilih ali z vašim lastnim ključem.';

  @override
  String get onboardingAccountRequiredTitle => 'Vaš račun';

  @override
  String get onboardingAccountRequiredText =>
      'UI DuaStella deluje prek našega strežnika, zato potrebuje račun. Prijavite se z Googlom ali e-pošto.';

  @override
  String get onboardingPlansTitle => 'Izberite paket';

  @override
  String get onboardingFreeNeedsPremium =>
      'UI DuaStella potrebuje Premium. Izberite drugo možnost UI.';

  @override
  String get onboardingSignInTitle => 'Ustvarite račun';

  @override
  String get onboardingSignInText =>
      'Za začetek se prijavite. Prvi primer z UI je na naš račun.';

  @override
  String get demoTitle => 'Kateri cilj imate?';

  @override
  String get demoText =>
      'Karkoli: velik, majhen ali malo nor. Zapišite ga in poglejte, kako bi ga DuaStella uresničila.';

  @override
  String get demoHint => 'npr. Govoriti italijansko do poletja';

  @override
  String get demoButton => 'Pokažite mi';

  @override
  String get demoLoading => 'Načrtujem vaš cilj…';

  @override
  String demoBy(String date) {
    return 'Do $date';
  }

  @override
  String get demoMetricsTitle => 'Merljiva dejanja';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · po $minutes min';
  }

  @override
  String get demoStepsTitle => 'Koraki';

  @override
  String get demoSavedForLater =>
      'Ko boste nastavljali cilje, bo ta pripravljen za shranjevanje.';

  @override
  String get demoUsed => 'Brezplačni primer ste že porabili.';

  @override
  String get demoError =>
      'Primera nismo mogli ustvariti. Poskusite znova ali cilj zapišite drugače.';

  @override
  String get demoSkip => 'Preskoči';

  @override
  String get starterTitle => 'Začni s predlogo';

  @override
  String get starterHint =>
      'En dotik in vse je izpolnjeno. Spremenite, kar želite, in shranite.';

  @override
  String get starterHoursApplied => 'Izpolnjeno. Preverite ure in shranite.';

  @override
  String get starterStudent => 'Študent';

  @override
  String get starterOffice => 'Pisarna 9–17';

  @override
  String get starterShift => 'Izmensko delo (6–14)';

  @override
  String get starterFreelancer => 'Samozaposlen';

  @override
  String get starterBlockClasses => 'Pouk';

  @override
  String get starterBlockShift => 'Izmena';

  @override
  String get starterObjLanguage => 'Naučiti se jezika';

  @override
  String get starterObjRun => 'Preteči 10 km';

  @override
  String get starterObjExam => 'Opraviti izpit';

  @override
  String get starterObjReading => 'Prebrati 6 knjig';

  @override
  String get starterMetricLessons => 'Ure jezika';

  @override
  String get starterMetricRuns => 'Vadbeni teki';

  @override
  String get starterMetricStudy => 'Učni bloki';

  @override
  String get starterMetricReading => 'Branje';

  @override
  String get starterUnitLessons => 'ur';

  @override
  String get starterUnitRuns => 'tekov';

  @override
  String get starterUnitSessions => 'blokov';

  @override
  String get starterUnitBooks => 'knjig';

  @override
  String get guideFreeTimeTotal => 'na teden za tvoje cilje';

  @override
  String get guideFitTitle => 'Ali gredo tvoji cilji noter?';

  @override
  String get guideFitFits =>
      'Gredo. Načrti bodo delo razporedili po tvojem prostem času.';

  @override
  String get guideFitTight =>
      'Tesno je. Gre, a z malo rezerve: vsak izgubljen dan se bo poznal.';

  @override
  String get guideFitNoFit =>
      'Tako ne gredo. Prestavi rok, znižaj cilj ali odstrani en cilj.';

  @override
  String get guideFitReview => 'Preglej cilje';

  @override
  String get guideContinueAnyway => 'Vseeno nadaljuj';

  @override
  String get demoUnavailable =>
      'Primer z UI trenutno ni na voljo. Tapni Preskoči za nadaljevanje: cilje lahko nastaviš pozneje.';

  @override
  String get demoBusy =>
      'UI je trenutno zasedena. Poskusi znova čez minuto ali tapni Preskoči.';

  @override
  String get demoLoadingProfile =>
      'Predstavljam si nekoga, ki mu je že uspelo…';

  @override
  String get demoLoadingActions =>
      'Spreminjam to v dejanja, ki jih lahko ponavljaš in meriš…';

  @override
  String get demoLoadingSteps => 'Razvrščam korake…';

  @override
  String get introHoursTitle => 'Kdaj se tvoj dan začne in konča?';

  @override
  String get introHoursText =>
      'Tapni in nastavi, kdaj vstaneš in kdaj greš spat.';

  @override
  String get introHoursAwake => 'buden vsak dan';

  @override
  String get introHoursNote =>
      'Tvoji načrti se začnejo 30 minut po vstajanju in končajo 30 minut pred spanjem. Natančneje to nastaviš v Nastavitvah.';

  @override
  String get introHoursTooShort =>
      'Med vstajanjem in spanjem pusti vsaj 2 uri.';

  @override
  String get introWeekTitle => 'Kakšen je tvoj običajen teden?';

  @override
  String introWeekText(String tab) {
    return 'Izberi tistega, ki je najbolj podoben tvojemu. Vsak blok lahko pozneje spremeniš v »$tab«.';
  }

  @override
  String get introWeekExisting =>
      'Stalni teden že imaš. Njegove bloke lahko prilagodiš tukaj ali pozneje.';

  @override
  String get introWeekAdjust => 'Prilagodi bloke';

  @override
  String introGoalNeeds(String goal, String time) {
    return '»$goal« potrebuje približno $time na teden.';
  }

  @override
  String get introGoalFits => 'Gre noter, z rezervo.';

  @override
  String get introGoalTight =>
      'Gre noter, a tesno: vsak izgubljen dan se bo poznal.';

  @override
  String get introGoalNoFit =>
      'Tako ne gre noter. Ob shranjevanju lahko prestaviš rok ali znižaš cilj.';

  @override
  String get aiRecommended => 'Priporočeno';

  @override
  String get recapTitle => 'Včerajšnji napredek';

  @override
  String get recapIntro =>
      'To ste naredili včeraj in toliko bližje vas je pripeljalo:';

  @override
  String recapReps(String done, String progress) {
    return '$done včeraj · zdaj $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cilj $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % bližje cilju';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % bližje cilju tega kazalnika';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cilj · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Gremo';

  @override
  String get catchUpTitle => 'Dohitevanje';

  @override
  String get catchUpIntro =>
      'Kako so šli ti bloki iz zadnjih dni? Tvoj napredek se popravi, preden se načrtuje današnji dan.';

  @override
  String get catchUpDone => 'Opravljeno';

  @override
  String get catchUpPart => 'Delno';

  @override
  String get catchUpSkipped => 'Preskočeno';

  @override
  String catchUpReps(String count) {
    return 'Načrtovane ponovitve: $count';
  }

  @override
  String get catchUpRepsDone => 'Opravljene ponovitve';

  @override
  String get catchUpContinue => 'Načrtuj danes';

  @override
  String get reviewChip => 'Kazalniki opravljeni · kako je šlo?';

  @override
  String get reviewAchievedChip => 'Doseženo';

  @override
  String get reviewMissedChip => 'Ni doseženo';

  @override
  String get reviewTitle => 'Vsi kazalniki opravljeni 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Ste dosegli »$goal«?';
  }

  @override
  String get reviewYes => 'Da, dosegel/la sem';

  @override
  String get reviewNo => 'Ne čisto';

  @override
  String get reviewWhatWrong => 'Kaj je šlo narobe?';

  @override
  String get reviewWhatWrongHint =>
      'Npr. opravil/a sem vse lekcije, a še vedno ne zmorem pogovora';

  @override
  String get reviewNewWithAi => 'Nov cilj z UI';

  @override
  String get reviewRetry => 'Poskusim znova sam/a';

  @override
  String get reviewJustSave => 'Samo shrani';

  @override
  String get reviewCongrats => 'Čestitamo! Cilj dosežen.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Moj cilj je bil »$goal«. Opravil/a sem vse kazalnike, a ga nisem dosegel/la. Kaj je šlo narobe: $note. Pripravi mi nov cilj, ki to popravi.';
  }

  @override
  String get getsFasterWithPractice => 'Z vajo gre hitreje';

  @override
  String get getsFasterWithPracticeHint =>
      'Vsaka ponovitev traja malo manj kot prejšnja (do polovice), zato jih v dan spravite več';

  @override
  String get eventsLocationAsk =>
      'Kje naj iščemo dogodke? Uporabljamo jo le za iskanje dogodkov; spremenite jo lahko v Nastavitvah.';

  @override
  String get eventsUseMyLocation => 'Uporabi mojo lokacijo';

  @override
  String get eventsLocationFailed =>
      'Lokacije ni bilo mogoče ugotoviti. Vpišite svoje mesto.';

  @override
  String get eventsSearching =>
      'Na spletu iščemo dogodke za vaše cilje… lahko traja do minute.';

  @override
  String get settingsGroupDay => 'Tvoj dan';

  @override
  String get settingsGroupNotifications => 'Obvestila';

  @override
  String get settingsGroupCalendar => 'Koledar in dogodki';

  @override
  String get settingsGroupAccount => 'Račun in sinhronizacija';

  @override
  String get settingsGroupApp => 'Aplikacija';

  @override
  String get eventFinderTitle => 'Poišči dogodke';

  @override
  String get eventFinderSearch => 'Išči';

  @override
  String get eventFinderAllGoals => 'Vsi cilji';

  @override
  String get eventFinderWhen => 'Kdaj';

  @override
  String get eventFinderWhere => 'Kje';

  @override
  String get eventFinderAnyDay => 'Kateri koli dan';

  @override
  String get eventFinderWeekdays => 'Dnevi v tednu';

  @override
  String get eventFinderPeriod => 'Datumi';

  @override
  String get eventFinderThisWeekend => 'Ta konec tedna';

  @override
  String get eventFinderNext2Weeks => 'Naslednja 2 tedna';

  @override
  String get eventFinderThisMonth => 'Ta mesec';

  @override
  String get eventFinderNext3Months => 'Naslednji 3 meseci';

  @override
  String get eventFinderDistance => 'Razdalja';

  @override
  String get eventFinderAnyDistance => 'Katera koli razdalja';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Seznam';

  @override
  String get eventFinderMap => 'Zemljevid';

  @override
  String get eventFinderOnline => 'Na spletu';

  @override
  String get eventFinderEmpty =>
      'Izberite kdaj, kje in katere cilje, nato tapnite Išči.';

  @override
  String get eventFinderNoMatch => 'Nobeden dogodek ne ustreza tem filtrom.';

  @override
  String eventFinderAway(int km) {
    return 'Oddaljeno $km km';
  }

  @override
  String get eventFinderApply => 'Uporabi';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Na spletu ali ne na zemljevidu: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Za ta cilj še ni dogodkov. Tapnite Išči, da jih najdete.';

  @override
  String get eventFinderSeeAll => 'Prikaži vse';

  @override
  String get generateMonth => 'Ustvari mesec';

  @override
  String generateMonthTitle(String month) {
    return 'Načrtuj $month';
  }

  @override
  String get generateMonthIntro =>
      'Vsak dan od danes do konca meseca se načrtuje kot posamezen dan: tvoje ure, potrebne ponovitve, dogodki in tvoja tedenska predloga. Vsak dan upošteva ponovitve prejšnjih dni.';

  @override
  String get generateMonthKeepExisting => 'Ohrani že načrtovane dneve';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Načrtujem dan $done od $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Načrtovani dnevi: $count';
  }

  @override
  String get generateMonthNothing => 'Vsak dan tega meseca je že imel načrt.';

  @override
  String get settingsWhatsNew => 'Kaj je novega';

  @override
  String get changelogLoadError =>
      'Novosti ni bilo mogoče naložiti. Poskusite znova.';

  @override
  String get changelogViewOnWebsite => 'Oglejte si na spletni strani';

  @override
  String get settingsFeedback =>
      'Pošljite povratne informacije / Prijavite težavo';

  @override
  String get feedbackTypeFeedback => 'Povratne informacije';

  @override
  String get feedbackTypeProblem => 'Težava';

  @override
  String get feedbackMessage => 'Sporočilo';

  @override
  String get feedbackMessageRequired => 'Napišite sporočilo.';

  @override
  String get feedbackEmail => 'E-pošta za odgovor (neobvezno)';

  @override
  String get feedbackSend => 'Pošlji';

  @override
  String get feedbackSent => 'Hvala! Vaše sporočilo je bilo poslano.';

  @override
  String get feedbackSendError =>
      'Sporočila ni bilo mogoče poslati. Poskusite znova.';

  @override
  String get feedbackAttachSettings =>
      'Priloži nastavitve mojega načrta (anonimizirano)';

  @override
  String get feedbackAttachedPreview => 'Pošlje se skupaj s sporočilom:';

  @override
  String get eventAiButton => 'Napiši moj dogodek';

  @override
  String get eventAiTitle => 'Opiši svoj dogodek';

  @override
  String get eventAiHint =>
      'Npr. Mestni maraton 15. marca ob 9:00, za pripravo potrebujem mesec dni. Zobozdravnik naslednji petek ob 17:00.';

  @override
  String get eventAiFilled => 'Izpolnjeno. Preveri in shrani.';

  @override
  String get eventAiNoDate =>
      'Izpolnjeno, a datuma ni bilo: izberi ga in shrani.';

  @override
  String get eventAiNone =>
      'Dogodka ni bilo mogoče najti. Poskusi z imenom in datumom.';

  @override
  String get eventAiManyTitle => 'Dodam te dogodke?';

  @override
  String eventAiAdded(int count) {
    return 'Dodani dogodki: $count';
  }

  @override
  String get eventAiChooseDate => 'Izberi datum';

  @override
  String get eventAiManual => 'Izpolni ročno';

  @override
  String get eventAiOneTitle => 'Dodam ta dogodek?';

  @override
  String get eventAiEdit => 'Uredi';

  @override
  String get catchUpAllDone => 'Vse opravljeno';

  @override
  String get catchUpAllSkipped => 'Vse preskočeno';

  @override
  String get indicatorWhen => 'Kdaj';

  @override
  String get indicatorWhenHint => 'Načrt to umesti samo v te ure.';

  @override
  String get whenAnyTime => 'Kadar koli';

  @override
  String get whenMorning => 'Zjutraj';

  @override
  String get whenAfternoon => 'Popoldne';

  @override
  String get whenEvening => 'Zvečer';

  @override
  String get whenCustom => 'Izbrane ure';

  @override
  String get indicatorWhenTooShort => 'Te ure so krajše od ene ponovitve.';

  @override
  String get indicatorPriority => 'Prednost v tem cilju';

  @override
  String get indicatorPriorityHint =>
      'Pride pred drugimi kazalniki tega cilja in prvi uporabi njegov prosti čas. Drugi cilji se ne spremenijo.';

  @override
  String get settingsSameDay => 'Vsak dan enako';

  @override
  String get settingsSameDayHint =>
      'Novi načrti ohranijo vsak kazalnik ob isti uri kot na vaš zadnji podoben dan. Ko je eden končan, njegovo mesto prevzame drug iz istega cilja.';

  @override
  String get settingsTheme => 'Videz';

  @override
  String get settingsThemeDark => 'Temna';

  @override
  String get settingsThemeLight => 'Svetla';

  @override
  String get settingsContactHint =>
      'Nekaj ne deluje ali imate idejo? Preberem vsako sporočilo.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Raje po e-pošti? Pišite na $email';
  }

  @override
  String get feedbackSendByEmail => 'Pošlji po e-pošti';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Ni aplikacije za e-pošto. Naslov $email je bil kopiran.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: povratne informacije';

  @override
  String get goalTreeTitle => 'Drevo cilja';

  @override
  String get goalTreeOpen => 'Poglej drevo cilja';

  @override
  String get goalTreeOpenHint => 'Kam greš in kaj si že dosegel';

  @override
  String get goalTreeStart => 'Začetek';

  @override
  String get goalTreeReached => 'Doseženo';

  @override
  String get goalTreeHere => 'Tukaj si';

  @override
  String get goalTreeAhead => 'Prihaja';

  @override
  String get goalTreeLocked => 'Pride po trenutnem koraku';

  @override
  String goalTreeIndicator(String name) {
    return 'Kazalnik: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done od $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Še $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % poti';
  }

  @override
  String get goalTreeHint =>
      'Povleci za premikanje, uščipni za povečavo. Tapni korak, da ga vidiš.';

  @override
  String get goalTreeRecenter => 'Pojdi tja, kjer si';

  @override
  String get goalTreeShowAll => 'Pokaži celo drevo';

  @override
  String get goalTreeNoPath =>
      'Nekateri kazalniki še nimajo poti, zato njihova veja kaže samo kazalnik.';

  @override
  String get goalTreeNoJoins =>
      'Vaši kazalniki se še ne združujejo, zato vsaka korenina vodi naravnost do cilja.';

  @override
  String get goalTreeGenerate => 'Ustvari pot';

  @override
  String get goalTreeGenerated => 'Pot ustvarjena';

  @override
  String get goalTreeRegenerate => 'Znova ustvari pot';

  @override
  String get goalTreeFixHint => 'Ti ta del ustreza?';

  @override
  String get goalTreeAlreadyDone => 'Že narejeno';

  @override
  String get goalTreeTooVague => 'Preveč nejasno, razdeli';

  @override
  String get goalTreeNotForMe => 'Ni zame, drug način';

  @override
  String get goalTreeUpdated => 'Drevo posodobljeno';

  @override
  String get goalTreeRebuildTitle => 'Znova razčleniti cilj?';

  @override
  String get goalTreeRebuildBody =>
      'UI znova naredi drevo, kar se da preprosto, njegovi deli pa nadomestijo kazalnike tega cilja. Zabeleženi napredek se izgubi.';

  @override
  String get planGoalsChanged =>
      'Tvoji cilji so se spremenili, odkar je bil narejen ta načrt, zato so nekateri bloki za korake, ki ne obstajajo več.';

  @override
  String get planGoalsChangedRemake => 'Znova naredi današnji načrt';

  @override
  String indicatorBy(String date) {
    return 'do $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Zaostanek $percent %';
  }
}
