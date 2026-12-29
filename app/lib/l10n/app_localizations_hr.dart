// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Nešto je pošlo po zlu. Pokušaj ponovno.';

  @override
  String get offlineBadge =>
      'Izvan mreže · tvoji su podaci spremljeni na ovom uređaju';

  @override
  String get activationRecovery => 'Dan oporavka';

  @override
  String get activationSoft => 'Lagani tempo';

  @override
  String get activationNormal => 'Uobičajen dan';

  @override
  String get activationIntense => 'Intenzivan dan';

  @override
  String get activationSprint => 'Način sprinta';

  @override
  String get actionWork => 'Posao';

  @override
  String get actionMeeting => 'Sastanak';

  @override
  String get actionExercise => 'Vježbanje';

  @override
  String get actionMeal => 'Obrok';

  @override
  String get actionLearning => 'Učenje';

  @override
  String get actionAdmin => 'Administracija';

  @override
  String get actionCreative => 'Kreativno';

  @override
  String get actionRest => 'Odmor';

  @override
  String get actionFree => 'Slobodno';

  @override
  String get actionCommute => 'Putovanje';

  @override
  String get actionPersonal => 'Osobno';

  @override
  String get slotMorning => 'Cijelo jutro';

  @override
  String get slotAfternoon => 'Cijelo poslijepodne';

  @override
  String get slotEvening => 'Cijelu večer';

  @override
  String get slotAllDay => 'Cijeli dan';

  @override
  String get navToday => 'Danas';

  @override
  String get navObjectives => 'Ciljevi';

  @override
  String get navEvents => 'Događaji';

  @override
  String get navWeek => 'Tjedan';

  @override
  String get navSettings => 'Postavke';

  @override
  String get discardChangesTitle => 'Odbaciti promjene?';

  @override
  String get discardChangesBody => 'Nespremljene promjene bit će izgubljene.';

  @override
  String get cancel => 'Odustani';

  @override
  String get discard => 'Odbaci';

  @override
  String get difficultyEasy => 'Lako';

  @override
  String get difficultyModerate => 'Umjereno';

  @override
  String get difficultyHard => 'Teško';

  @override
  String get difficultyVeryHard => 'Vrlo teško';

  @override
  String get difficultyUnreachable => 'Nedostižno';

  @override
  String get difficultyTitle => 'Težina';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pokazatelja prešlo je rok nedovršeno.',
      few: '$count pokazatelja prešla su rok nedovršena.',
      one: '$count pokazatelj prešao je rok nedovršen.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Prije $date više nemaš slobodnog vremena.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Do $date trebaš $pct % slobodnog vremena: ne stane.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Do $date iskoristit ćeš $pct % slobodnog vremena.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count događaja prije rokova',
      few: '$count događaja prije rokova',
      one: '$count događaj prije rokova',
      zero: 'Nema događaja prije rokova',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count događaja prije rokova ($time rezervirano)',
      one: '$count događaj prije rokova ($time rezervirano)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Trebaš $time dnevno';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Nakon stalnog rasporeda imaš $time slobodno dnevno';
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
  String get ofGoal => 'od cilja';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Brzina napretka: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Ubrzanje napretka: $value';
  }

  @override
  String get requiredLabel => 'Potrebno:';

  @override
  String get onTrack => 'Prema planu';

  @override
  String get behind => 'Kasni';

  @override
  String get breakdownTitle => 'Današnji plan';

  @override
  String breakdownShort(Object time) {
    return 'Nedostaje $time · najhitnije prvo';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Trebaš $needed od $free slobodnog';
  }

  @override
  String get breakdownStepTime => 'Dostupno vrijeme';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: najv. $time aktivno';
  }

  @override
  String get breakdownStepReps => 'Današnja ponavljanja';

  @override
  String get breakdownNothingDue => 'Danas ništa';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (preostaje $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Potrebno vrijeme';

  @override
  String breakdownTotal(Object time) {
    return 'Ukupno: $time';
  }

  @override
  String get breakdownStepEvents => 'Događaji';

  @override
  String get breakdownNoEvents => 'Danas nema';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervirano';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: bez trajanja, ti pronalaziš vrijeme';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pripremi $name (za $count dana)',
      one: 'Pripremi $name (za $count dan)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Akcije na čekanju: $name';
  }

  @override
  String get breakdownStepFixed => 'Stalni raspored';

  @override
  String get breakdownNoFixed => 'Bez stalnog rasporeda';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'rok je bio $date';
  }

  @override
  String get breakdownDeadlineToday => 'rok danas';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'do $date, $count dana',
      one: 'do $date, $count dan',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Slobodno za pokazatelje';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time događaji';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time stalno';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nema dovoljno vremena: nedostaje $time, najhitnije ide prvo';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Sve stane, preostaje $time';
  }

  @override
  String get blockMarkDone => 'Označi kao gotovo';

  @override
  String get blockMoveLater => 'Premjesti na kasnije';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Premjesti \"$label\" na kasnije';
  }

  @override
  String get blockSkip => 'Preskoči ovaj blok';

  @override
  String blockSkipRequest(Object label) {
    return 'Ukloni blok \"$label\" i popuni prazninu';
  }

  @override
  String get templatesLoadError =>
      'Nije moguće učitati tjedne predloške. Pokušaj ponovno.';

  @override
  String get templatesTitle => 'Tjedni predložak';

  @override
  String get templatesSubtitle => 'Tvoj referentni tjedan';

  @override
  String get templatesNew => 'Novi tjedni predložak';

  @override
  String get templatesEmpty => 'Nema tjednih predložaka.';

  @override
  String get templatesEmptyHint =>
      'Označi svoje stalne obveze; dnevni plan ih nikada neće preklapati.';

  @override
  String get objectivesLoadError =>
      'Nije moguće učitati ciljeve. Pokušaj ponovno.';

  @override
  String get objectivesCreateWithAi => 'Izradi s AI-jem';

  @override
  String get objectivesNew => 'Novi cilj';

  @override
  String get objectivesEmpty => 'Još nema ciljeva.';

  @override
  String get objectivesEmptyHint => 'Postavi mjerljiv cilj s rokom.';

  @override
  String get objectivesWriteSeveralWithAi => 'Napiši više njih s AI-jem';

  @override
  String get planMonthly => 'Mjesečno';

  @override
  String get planMonthlyPrice => '4,99 € / mjesec';

  @override
  String get planMonthlyDetail => 'Otkaži bilo kada.';

  @override
  String get planYearly => 'Godišnje';

  @override
  String get planYearlyPrice => '39,99 € / godina';

  @override
  String get planYearlyDetail => 'Ispada 3,33 € mjesečno.';

  @override
  String get planYearlyBadge => 'Uštedi 33 %';

  @override
  String get planLifetime => 'Doživotni';

  @override
  String get planLifetimePrice => '99,99 € jednokratno';

  @override
  String get planLifetimeDetail => 'Jedno plaćanje, bez obnavljanja.';

  @override
  String get premiumBenefit1 => 'Neograničeni dnevni planovi s AI-jem';

  @override
  String get premiumBenefit2 => 'Prijedlozi kad cilj zaostaje';

  @override
  String get premiumFreePromise =>
      'Svo planiranje i podsjetnici ostaju zauvijek besplatni. Premium pokriva samo hostiranu UI DuaStella.';

  @override
  String get premiumActivated => 'Premium aktiviran! Hvala.';

  @override
  String get premiumNoPaymentYet =>
      'Uplata još nije pronađena. Ako si upravo platio, pričekaj nekoliko sekundi.';

  @override
  String get premiumCheckFailed =>
      'Nije moguće provjeriti pretplatu. Provjeri vezu.';

  @override
  String get premiumCompleteInBrowser =>
      'Dovrši plaćanje u pregledniku i vrati se u aplikaciju da ga aktiviraš.';

  @override
  String get premiumLinkCopied =>
      'Nije moguće otvoriti preglednik. Poveznica za plaćanje kopirana je u međuspremnik.';

  @override
  String get premiumPaymentFailed =>
      'Nije moguće dovršiti plaćanje. Pokušaj ponovno.';

  @override
  String get premiumPending =>
      'Google Play čeka uplatu. Premium se uključuje čim bude dovršena.';

  @override
  String get premiumOtherAccount =>
      'Ova kupnja pripada drugom DuaStella računu. Prijavi se tim računom da bi je koristio.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play nije dostupan na ovom uređaju.';

  @override
  String get premiumManage => 'Upravljaj';

  @override
  String get premiumActive => 'Premium aktivan';

  @override
  String get premiumThanks => 'Hvala što podržavaš Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Paket $plan. Hvala što podržavaš Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Pretvori svoje ciljeve u dnevna ponavljanja.';

  @override
  String get processing => 'Obrada…';

  @override
  String get continueLabel => 'Nastavi';

  @override
  String get checking => 'Provjera…';

  @override
  String get premiumAlreadyPaid => 'Već sam platio: provjeri pretplatu';

  @override
  String get aiModelEmpty => 'Model ne smije biti prazan.';

  @override
  String get aiSavedMissingKey =>
      'Postavke spremljene. Za korištenje AI-ja još je potreban API ključ.';

  @override
  String get settingsSaved => 'Postavke spremljene';

  @override
  String get saveError => 'Spremanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get settingsLoadError => 'Nije moguće učitati postavke.';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get aiProviderTitle => 'Pružatelj AI-ja';

  @override
  String get saving => 'Spremanje…';

  @override
  String get save => 'Spremi';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API ključ za $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'Kraj dana mora biti nakon njegova početka.';

  @override
  String get settingsUsableHours => 'Korisni sati';

  @override
  String get settingsDefaultActivation => 'Zadana aktivacija';

  @override
  String get settingsAdvanced => 'Napredne opcije';

  @override
  String get settingsContextSwitches => 'Promjene konteksta';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Najv. dnevno: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Rezerva za prijelaz: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energija';

  @override
  String get settingsPeakStart => 'Početak vrhunca';

  @override
  String get settingsPeakEnd => 'Kraj vrhunca';

  @override
  String get settingsValleyStart => 'Početak pada';

  @override
  String get settingsValleyEnd => 'Kraj pada';

  @override
  String get active => 'Aktivno';

  @override
  String get templateWhatTitle => 'Što ćeš raditi?';

  @override
  String get templateWhatHint => 'npr. Učenje za ispit';

  @override
  String get next => 'Dalje';

  @override
  String get category => 'Kategorija';

  @override
  String get back => 'Natrag';

  @override
  String get templateWhenTitle => 'U koliko sati?';

  @override
  String get start => 'Početak';

  @override
  String get end => 'Kraj';

  @override
  String get endAfterStart => 'Vrijeme završetka mora biti nakon početka';

  @override
  String templateOverlaps(Object days) {
    return 'Preklapa se s postojećim blokom: $days';
  }

  @override
  String get templateRepeatOn => 'Ponavljaj:';

  @override
  String get confirm => 'Potvrdi';

  @override
  String get templateNameRequired => 'Naziv tjednog predloška je obavezan.';

  @override
  String get templateDeleteTitle => 'Izbrisati tjedan?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" i svi njegovi blokovi bit će trajno izbrisani.';
  }

  @override
  String get delete => 'Izbriši';

  @override
  String get templateDeleteError =>
      'Nije moguće izbrisati tjedni predložak. Pokušaj ponovno.';

  @override
  String get templateNameHint => 'Naziv tjednog predloška…';

  @override
  String get templateDeleteTooltip => 'Izbriši tjedni predložak';

  @override
  String get templateNoBlocks => 'Nema blokova ovog dana';

  @override
  String get templateNoBlocksHint =>
      'Dodirni \"Novi blok\" da dodaš stalne obveze.';

  @override
  String get templateDeleteBlock => 'Izbriši blok';

  @override
  String get templateNewBlock => 'Novi blok';

  @override
  String get eventsLoadError =>
      'Nije moguće učitati događaje. Pokušaj ponovno.';

  @override
  String get eventsSubtitle => 'Važni datumi u godini';

  @override
  String get eventsNew => 'Novi događaj';

  @override
  String get eventsEmpty => 'Nema godišnjih događaja';

  @override
  String get eventsEmptyHint =>
      'Dodaj rođendane, godišnjice\ni druge datume koji se ponavljaju.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana pripreme',
      one: '$count dan pripreme',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akcija',
      few: '$count akcije',
      one: '$count akcija',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nova naknadna akcija';

  @override
  String get description => 'Opis';

  @override
  String get eventPostActionHint => 'npr. Pošalji zahvalnicu';

  @override
  String get eventDeadlineHours => 'Rok (sati)';

  @override
  String get enterNumberAboveZero => 'Unesi broj veći od 0';

  @override
  String get eventActionType => 'Vrsta akcije';

  @override
  String get add => 'Dodaj';

  @override
  String get eventDelete => 'Izbriši događaj';

  @override
  String deleteConfirmBody(Object name) {
    return 'Izbrisati \"$name\"? To se ne može poništiti.';
  }

  @override
  String get remove => 'Izbriši';

  @override
  String get deleteError => 'Brisanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get eventEdit => 'Uredi događaj';

  @override
  String get name => 'Naziv';

  @override
  String get eventNameHint => 'npr. Godišnji sastanak';

  @override
  String get requiredField => 'Obavezno';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Svake godine';

  @override
  String get eventOneOff => 'Samo jednom';

  @override
  String get eventsSearchNow => 'Traži događaje sada';

  @override
  String eventsSearchDone(int count) {
    return 'Pronađeni predloženi događaji: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Najprije dodajte cilj kako biste tražili povezane događaje.';

  @override
  String get eventsSearchLimit =>
      'Dosegnuli ste ograničenje pretraživanja događaja. Pokušajte kasnije.';

  @override
  String get settingsEventLocation => 'Lokacija za događaje';

  @override
  String get settingsCity => 'Grad';

  @override
  String get settingsCityHint => 'npr. Zagreb';

  @override
  String get settingsOnlineOnly => 'Samo online događaji';

  @override
  String get eventsSearchError =>
      'Pretraživanje događaja nije uspjelo. Pokušajte ponovno.';

  @override
  String get eventsSuggested => 'Predloženi';

  @override
  String get eventsSuggestedAdd => 'Dodaj';

  @override
  String get eventsSuggestedAdded => 'Događaj je dodan u vaše događaje';

  @override
  String get eventsSuggestedAddError => 'Događaj nije moguće dodati.';

  @override
  String get eventsSuggestedOpenLink => 'Otvori poveznicu';

  @override
  String get eventsSuggestedOpenError => 'Poveznicu nije moguće otvoriti.';

  @override
  String get eventSlot => 'Dio dana';

  @override
  String get eventSlotHelper => 'Blokira taj dio dana u planu.';

  @override
  String get eventNoSlot => 'Bez dijela dana';

  @override
  String get duration => 'Trajanje';

  @override
  String get eventDurationHelper =>
      'To vrijeme rezervira se u planu dana. Bez trajanja: ti pronalaziš vrijeme.';

  @override
  String get noDuration => 'Bez trajanja';

  @override
  String get eventDurationCustom => 'Prilagođeno…';

  @override
  String get durationHoursLabel => 'Sati';

  @override
  String get durationMinutesLabel => 'Minute';

  @override
  String get eventDurationInvalid => 'Unesite trajanje od 1 min do 24 h';

  @override
  String get eventPrepDaysLabel => 'Dani pripreme';

  @override
  String get enterNumberAtLeastZero => 'Unesi broj ≥ 0';

  @override
  String get moreOptions => 'Više opcija';

  @override
  String get goalColor => 'Boja cilja';

  @override
  String get eventMinActivation => 'Najniža razina aktivacije';

  @override
  String get eventNoMinimum => 'Bez minimuma';

  @override
  String get notes => 'Bilješke';

  @override
  String get eventPostActions => 'Naknadne akcije';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h nakon';
  }

  @override
  String get eventDeletePostAction => 'Izbriši naknadnu akciju';

  @override
  String get eventAddPostAction => 'Dodaj naknadnu akciju';

  @override
  String get upcomingLoadError =>
      'Nije moguće učitati nadolazeće mjesece. Pokušaj ponovno.';

  @override
  String get upcomingTitle => 'Nadolazeći mjeseci';

  @override
  String get upcomingLegendEvent => 'Događaj';

  @override
  String get upcomingLegendPlan => 'Spremljeni plan';

  @override
  String get upcomingLegendFinish => 'Pokazatelj dovršen';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Dovršava ponavljanja $date';
  }

  @override
  String get upcomingNoEvents => 'Nema događaja ovaj mjesec';

  @override
  String get builderNoneFound =>
      'Nisam pronašao ciljeve u tekstu. Pokušaj reći malo više o svakom.';

  @override
  String get builderIntro =>
      'Napiši svoje ciljeve kako ti padnu na pamet: jedan po retku ili sve zajedno. AI izrađuje svaki s njegovim pokazateljima.';

  @override
  String get builderHint =>
      'Smršaviti 5 kg do ljeta\nPročitati 12 knjiga ove godine\nNaučiti plivati kraul';

  @override
  String get builderCreating => 'Izrada…';

  @override
  String get builderCreate => 'Izradi ciljeve';

  @override
  String get builderReviewIntro =>
      'Ukloni one koje ne želiš. Svaki možeš kasnije urediti.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izradi $count ciljeva',
      few: 'Izradi $count cilja',
      one: 'Izradi $count cilj',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Napiši ponovno';

  @override
  String get builderRemove => 'Ukloni cilj';

  @override
  String untilDate(Object date) {
    return 'do $date';
  }

  @override
  String get stepByStep => 'Korak po korak';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Rok je prošao — za \"$name\" još ti treba $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Za \"$name\" trebaš $amount/dan da stigneš na vrijeme.';
  }

  @override
  String get reloadError => 'Ponovno učitavanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get valueLogged => 'Vrijednost zabilježena';

  @override
  String get invalidNumber => 'Neispravan broj';

  @override
  String get indicatorUpdated => 'Pokazatelj ažuriran';

  @override
  String get objectiveDelete => 'Izbriši cilj';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Izbrisati \"$name\", njegove pokazatelje i svu povijest?';
  }

  @override
  String get objectiveEdit => 'Uredi cilj';

  @override
  String get logProgress => 'Zabilježi napredak';

  @override
  String get value => 'Vrijednost';

  @override
  String get enterValue => 'Unesi vrijednost';

  @override
  String get noteOptional => 'Bilješka (neobavezno)';

  @override
  String get indicators => 'Pokazatelji';

  @override
  String stepNumber(Object number) {
    return 'Korak $number';
  }

  @override
  String get currentLabel => 'Trenutno:';

  @override
  String get history => 'Povijest';

  @override
  String get noEntriesYet => 'Još nema unosa';

  @override
  String get currentValue => 'Trenutna vrijednost';

  @override
  String afterStep(Object name) {
    return 'Nakon: $name';
  }

  @override
  String get completed => 'Dovršeno';

  @override
  String get currentStep => 'Trenutni korak';

  @override
  String otherwiseDelays(Object name) {
    return 'Inače kasni \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Rok pokazatelja ne može biti nakon roka cilja';

  @override
  String get addAtLeastOneIndicator =>
      'Dodaj barem jedan pokazatelj da spremiš cilj';

  @override
  String get duplicateIndicatorNames => 'Neki pokazatelji imaju isti naziv';

  @override
  String get fillBeforeGenerating =>
      'Prije generiranja ispuni naziv, jedinicu i ciljnu vrijednost.';

  @override
  String get goalMustBeNumber => 'Ciljna vrijednost mora biti ispravan broj.';

  @override
  String get replaceIndicatorsTitle => 'Zamijeniti pokazatelje?';

  @override
  String get replaceIndicatorsBody =>
      'Trenutni pokazatelji bit će zamijenjeni onima koje predloži AI.';

  @override
  String get replace => 'Zamijeni';

  @override
  String get theGoal => 'Cilj';

  @override
  String get objectiveNameHint => 'Trbušnjaci, 50 tisuća €, Partner…';

  @override
  String get objectiveDescriptionHint => 'Što ovaj cilj mijenja u tvom životu?';

  @override
  String get unit => 'Jedinica';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Ciljna vrijednost';

  @override
  String get mustBeAboveZero => 'Mora biti veće od 0';

  @override
  String get deadline => 'Rok';

  @override
  String get initialValue => 'Početna vrijednost';

  @override
  String get initialValueHint => 'Neobavezno — zabilježi početnu točku sada.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint => 'Radnje koje postizanje cilja čine neizbježnim.';

  @override
  String get noIndicatorsWarning =>
      'Nema pokazatelja — plan neće znati što zakazati.';

  @override
  String get stepByStepHint =>
      'Jedan za drugim, ovim redoslijedom: sljedeći počinje kad prethodni završi.';

  @override
  String get saveChanges => 'Spremi promjene';

  @override
  String get createGoal => 'Izradi cilj';

  @override
  String indicatorNumber(Object number) {
    return 'Pokazatelj $number';
  }

  @override
  String get moveStepUp => 'Pomakni korak gore';

  @override
  String get moveStepDown => 'Pomakni korak dolje';

  @override
  String get deleteIndicator => 'Izbriši pokazatelj';

  @override
  String get indicatorNameHint => '10.000 šahovskih zadataka';

  @override
  String get actionDescription => 'Opis radnje';

  @override
  String get actionDescriptionHint => 'Rješavaj taktičke zadatke na Lichessu';

  @override
  String get indicatorUnitHint => 'zadaci, knjige…';

  @override
  String get total => 'Ukupno';

  @override
  String get invalid => 'Neispravno';

  @override
  String get current => 'Trenutno';

  @override
  String get minutesPerUnit => 'Minute po jedinici';

  @override
  String get minutesPerUnitHint => 'npr. 3 min po zadatku';

  @override
  String get indicatorDeadline => 'Rok pokazatelja';

  @override
  String get oncePerDay => 'Jednom dnevno';

  @override
  String get oncePerDayHint =>
      'Najviše jedno ponavljanje dnevno, za dnevne navike poput pijenja 2 l vode';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingWelcomeTitle => 'Dobro došao u Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Prikaži uvod';

  @override
  String get accountTitle => 'Račun';

  @override
  String get accountSignedOut =>
      'Neobavezno. Potrebno za Premium, da radi na svim tvojim uređajima.';

  @override
  String get accountSignIn => 'Prijava';

  @override
  String get accountSignOut => 'Odjava';

  @override
  String get accountDelete => 'Izbriši račun';

  @override
  String get accountDeleteConfirm =>
      'Izbrisati račun? Aktivna pretplata Premium bit će otkazana, a račun uklonjen s poslužitelja. Tvoji planovi ostaju na ovom uređaju.';

  @override
  String get accountDeleted => 'Račun izbrisan.';

  @override
  String get accountDeleteError =>
      'Račun nije moguće izbrisati. Pokušaj ponovno.';

  @override
  String accountSignedInAs(Object email) {
    return 'Prijavljen kao $email';
  }

  @override
  String get signInIntro =>
      'Prijavi se e-poštom i lozinkom. Novi si? Odaberi lozinku od najmanje 8 znakova i izradi račun.';

  @override
  String get signInEmail => 'E-pošta';

  @override
  String get signInSendCode => 'Pošalji kôd';

  @override
  String signInCodeSent(Object email) {
    return 'Poslali smo 6-znamenkasti kôd na $email. Upiši ga ispod.';
  }

  @override
  String get signInCode => '6-znamenkasti kôd';

  @override
  String get signInResend => 'Pošalji novi kôd';

  @override
  String get signInChangeEmail => 'Koristi drugu e-poštu';

  @override
  String get signInErrorEmail => 'Upiši valjanu e-poštu.';

  @override
  String get signInErrorCode => 'Kôd je pogrešan ili je istekao.';

  @override
  String get signInErrorTooSoon =>
      'Pričekaj minutu prije nego zatražiš novi kôd.';

  @override
  String get signInErrorTooMany =>
      'Previše pokušaja. Zatraži novi kôd kasnije.';

  @override
  String get signInErrorUnavailable =>
      'Prijava trenutačno nije dostupna. Pokušaj kasnije.';

  @override
  String get signInErrorNetwork => 'Poslužitelj nije dostupan. Provjeri vezu.';

  @override
  String get signInPassword => 'Lozinka';

  @override
  String get signInCreateAccount => 'Izradi račun';

  @override
  String get signInUseCode => 'Radije mi pošalji kôd e-poštom';

  @override
  String get signInErrorPassword => 'Pogrešna e-pošta ili lozinka.';

  @override
  String get signInErrorPasswordLength =>
      'Lozinka mora imati najmanje 8 znakova.';

  @override
  String get signInErrorExists =>
      'Račun s ovom e-poštom već postoji. Prijavi se njegovom lozinkom.';

  @override
  String get premiumSignInNeeded =>
      'Prijavi se za Premium: ostaje na tvom računu, na svim tvojim uređajima.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizira tvoj dan prema tvojim ciljevima, datumima, rutini i energiji. Za izradu planova koristi umjetnu inteligenciju.';

  @override
  String get howtoWelcomeText =>
      'Ovako se koristi, u 3 brza koraka: zapiši svoje ciljeve, unesi svoj stalni tjedan i dodaj događaje u godini. Zatim ti aplikacija planira svaki dan.';

  @override
  String get howtoObjectivesTitle => '1. Zapiši svoje ciljeve';

  @override
  String howtoObjectivesText(Object tab) {
    return 'U odjeljku „$tab” zapišeš što želiš postići i do kada, npr. „pročitati 12 knjiga do prosinca”. Aplikacija izračunava koliko raditi svaki dan.';
  }

  @override
  String get howtoWeekTitle => '2. Unesi svoj stalni tjedan';

  @override
  String howtoWeekText(Object tab) {
    return 'U odjeljku „$tab” uneseš svoj stalni tjedan: posao, predavanja, teretanu, obitelj… Svaki dnevni plan poštuje te sate.';
  }

  @override
  String get howtoEventsTitle => '3. Dodaj događaje u godini';

  @override
  String howtoEventsText(Object tab) {
    return 'U odjeljku „$tab” dodaješ rođendane, ispite ili obnove. Aplikacija te pripremi unaprijed i podsjeti što slijedi poslije.';
  }

  @override
  String get howtoTodayTitle => 'Tvoj plan, svaki dan';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'U odjeljku „$tab” dobiješ plan dana: dodirni „$button”, označi svaki gotov blok i prilagodi ga kad se planovi promijene.';
  }

  @override
  String get howtoNotifTitle => 'Podsjetnici';

  @override
  String get howtoNotifText =>
      'Dopusti obavijesti i aplikacija će ti javiti kad počinje svaki blok tvog plana.';

  @override
  String get howtoNotifAllow => 'Dopusti obavijesti';

  @override
  String get howtoNotifAllowed => 'Obavijesti dopuštene.';

  @override
  String get howtoNotifLater =>
      'Podsjetnike možeš uključiti kasnije u Postavkama.';

  @override
  String get howtoAccountTitle => 'Tvoj račun (neobavezno)';

  @override
  String get howtoAccountText =>
      'Aplikaciju možeš koristiti bez računa. Za Premium (planovi s UI i stvarni događaji za tvoje ciljeve) napravi besplatni račun s Googleom ili e-poštom.';

  @override
  String get howtoStartSetup => 'Započni postavljanje';

  @override
  String guideStepOf(int n, int total) {
    return 'Korak $n od $total';
  }

  @override
  String get guideObjectivesTitle => 'Ovdje zapiši svoje ciljeve';

  @override
  String get guideObjectivesText =>
      'Dodirni + gore i zapiši što želiš postići i do kada.';

  @override
  String get guideEventsTitle => 'Ovdje dodaj događaje u godini';

  @override
  String get guideEventsText =>
      'Dodirni + gore i dodaj rođendane, ispite ili obnove.';

  @override
  String get guideTodayStepTitle => 'Napravi svoj dan';

  @override
  String guideTodayStepText(String button) {
    return 'Dodirni „$button” i aplikacija će od svega što si postavio/la složiti današnji plan.';
  }

  @override
  String get guideTodayTitle => 'Sve je spremno!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Ovo je „$tab”: dodirni „$button” i dobit ćeš današnji plan. Dobit ćeš podsjetnik kad nešto počinje.';
  }

  @override
  String get guideWaiting => 'Za nastavak dodaj barem jedan.';

  @override
  String get guideSkipStep => 'Preskoči';

  @override
  String get guideDone => 'Gotovo';

  @override
  String get guideExit => 'Zatvori vodič';

  @override
  String get settingsWakeTime => 'Vrijeme buđenja';

  @override
  String get settingsBedTime => 'Vrijeme odlaska na spavanje';

  @override
  String get settingsPlanFrom => 'Planiraj od';

  @override
  String get settingsPlanUntil => 'Planiraj do';

  @override
  String get settingsWindowOutsideDay =>
      'Sati za planiranje moraju biti između vremena buđenja i odlaska na spavanje.';

  @override
  String get guideObjectivesWaiting =>
      'Dodajte cilj s rokom i mjerilom za nastavak.';

  @override
  String get settingsNotifications => 'Podsjetnici';

  @override
  String get settingsNotificationsHint =>
      'Obavijest kad počinje svaki blok tvog plana.';

  @override
  String get settingsCalendarSync => 'Sinkronizacija kalendara';

  @override
  String get settingsCalendarSyncHint =>
      'Isključeno prema zadanim postavkama. Koristi Google, Apple ili Outlook kalendare na ovom mobitelu.';

  @override
  String get settingsCalendarRead => 'Čitaj moje kalendare';

  @override
  String get settingsCalendarReadHint =>
      'Tvoj se plan nikad ne preklapa s tvojim sastancima.';

  @override
  String get settingsCalendarWrite => 'Upisuj plan u kalendar DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Izbrisati kalendar DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plan se više ne zapisuje u njega. Izbrisati kalendar DuaStella i njegove događaje s ovog telefona? Tvoji ostali kalendari se ne mijenjaju.';

  @override
  String get settingsCalendarCleanupKeep => 'Zadrži ga';

  @override
  String get settingsCalendarWriteHint =>
      'Tvoji ostali kalendari nikad se ne mijenjaju.';

  @override
  String get settingsCalendarPick => 'Kalendari za provjeru';

  @override
  String get settingsCalendarNoAccess =>
      'Nema pristupa tvojim kalendarima. Dodirni da ga dopustiš.';

  @override
  String get todayExternalEventLabel => 'Događaj iz kalendara';

  @override
  String get blockEventLabel => 'Događaj';

  @override
  String get todayExternalEventBusy => 'Zauzeto';

  @override
  String get settingsCoachMode => 'Blagi trener';

  @override
  String get settingsCoachModeHint =>
      'Kad je teško započeti: upozorenje 5 minuta prije svakog bloka i „Još si na tome?” kad završi.';

  @override
  String get syncKeyTitle => 'Šifriranje sinkronizacije';

  @override
  String get syncKeySignedOut =>
      'Prijavi se kako bi postavio sinkronizaciju između svojih uređaja s potpunim šifriranjem.';

  @override
  String get syncKeyNone =>
      'Tvoji se podaci šifriraju na ovom uređaju prije sinkronizacije, ključem koji imaju samo tvoji uređaji. Izradi ključ na prvom uređaju, a zatim unesi isti na ostalima.';

  @override
  String get syncKeyCreate => 'Izradi ključ';

  @override
  String get syncKeyEnter => 'Već imam ključ';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Ključ postavljen na ovom uređaju · otisak $fingerprint. Svaki uređaj s istim ključem pokazuje isti otisak.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Ovaj uređaj nije mogao sigurno spremiti ključ. Unesi ga ponovno nakon ponovnog pokretanja aplikacije.';

  @override
  String get syncKeyOffline =>
      'Izvan mreže. Ključ ostaje na ovom uređaju i koristi se kad ponovno budeš na mreži.';

  @override
  String get syncKeyRemove => 'Ukloni ključ s ovog uređaja';

  @override
  String get syncKeyRemoveConfirm =>
      'Sinkronizacija na ovom uređaju staje dok ponovno ne uneseš ključ. Tvoji podaci ovdje se ne brišu.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Ovo je tvoj kod za oporavak. Zapiši ga ili ga spremi u upravitelj lozinki: trebat će ti na ostalim uređajima i nitko, pa ni mi, ne može ga vratiti. Možeš ga zamijeniti vlastitom lozinkom od najmanje $count znakova.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Unesi kod za oporavak ili lozinku koju si izradio na prvom uređaju.';

  @override
  String get syncKeyField => 'Kod za oporavak ili lozinka';

  @override
  String get syncKeyCopy => 'Kopiraj';

  @override
  String get syncKeyCopied => 'Kopirano';

  @override
  String get syncKeySavedCheck => 'Spremio sam ga na sigurno mjesto';

  @override
  String syncKeyTooShort(Object count) {
    return 'Upotrijebi najmanje $count znakova.';
  }

  @override
  String get syncKeyDeriving => 'Izrada ključa…';

  @override
  String get syncKeyError => 'Ključ nije moguće izraditi. Pokušaj ponovno.';

  @override
  String get syncTitle => 'Sinkronizacija';

  @override
  String get syncSwitchHint =>
      'Šifriraj planove, ciljeve, događaje i postavke na ovom uređaju i sinkroniziraj ih s ostalim uređajima.';

  @override
  String get syncNever => 'Još nije sinkronizirano';

  @override
  String syncLastSync(Object time) {
    return 'Zadnja sinkronizacija: $time';
  }

  @override
  String get syncSyncing => 'Sinkronizacija…';

  @override
  String get syncNow => 'Sinkroniziraj sada';

  @override
  String syncPending(Object count) {
    return 'Promjene koje čekaju slanje: $count';
  }

  @override
  String get syncSignedOut => 'Prijavi se za sinkronizaciju između uređaja.';

  @override
  String get syncNeedsKey =>
      'Za početak postavi ključ za sinkronizaciju u nastavku.';

  @override
  String get syncOffline =>
      'Izvan mreže. Promjene su spremljene na ovom uređaju i bit će poslane kad ponovno budeš na mreži.';

  @override
  String syncWrongKey(Object count) {
    return 'Promjene s drugog uređaja koje se nisu mogle dešifrirati: $count. Provjeri prikazuju li svi uređaji isti otisak ključa.';
  }

  @override
  String get syncStorageFull => 'Prostor za sinkronizaciju tvog računa je pun.';

  @override
  String get syncServerError =>
      'Sinkronizacija nije uspjela. Uskoro će se pokušati ponovno.';

  @override
  String get privacyHeadline => 'Tvoji podaci su tvoji';

  @override
  String get privacyOfflineTitle => 'Radi bez interneta';

  @override
  String get privacyOfflineText =>
      'Cijela aplikacija radi na tvom uređaju. Planiraj dan, uređuj ciljeve i primaj podsjetnike bez veze; promjene se sinkroniziraju čim si ponovno na mreži.';

  @override
  String get privacySyncTitle => 'Sinkronizira privatno';

  @override
  String get privacySyncText =>
      'Mobitel, računalo i preglednik dijele iste planove, šifrirane s kraja na kraj ključem koji imaju samo tvoji uređaji. Naš poslužitelj sprema podatke koje ne može pročitati.';

  @override
  String get privacyKeyTitle => 'Tvoj ključ za AI nikad ne napušta tvoj uređaj';

  @override
  String get privacyKeyText =>
      'Koristi vlastiti ključ za AI: ostaje u sigurnoj pohrani tvog uređaja i ide samo tvom pružatelju AI-ja, nikad na naš poslužitelj ni u sinkronizaciju.';

  @override
  String get signInTitle => 'Prijava ili novi račun';

  @override
  String get signInAccountIntro =>
      'Izrada računa i prijava isti su korak: prvi put se tvoj račun izradi. Tvoji planovi ostaju na ovom telefonu.';

  @override
  String get signInWithGoogle => 'Nastavi s Googleom';

  @override
  String get signInOr => 'ili';

  @override
  String get signInWithEmail => 'Nastavi s e-poštom';

  @override
  String get notifChannelName => 'Podsjetnici plana';

  @override
  String get notifChannelDescription =>
      'Obavijest kad počinje svaki blok tvog dnevnog plana.';

  @override
  String get notifDefaultTitle => 'Vrijeme za sljedeći blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Sada: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Počinje za 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Još si na tome?';

  @override
  String get notifActionDone => 'Gotovo';

  @override
  String get notifActionMoveLater => 'Premjesti na kasnije';

  @override
  String get progressAndDate => 'Napredak i datum';

  @override
  String get planLoadError => 'Nije moguće učitati plan. Pokušaj ponovno.';

  @override
  String get pickDay => 'Odaberi dan';

  @override
  String get blockStateSaveError =>
      'Nije moguće spremiti stanje bloka. Pokušaj ponovno.';

  @override
  String get indicatorProgressSaveError =>
      'Nije moguće spremiti napredak pokazatelja. Pokušaj ponovno.';

  @override
  String get dataLoadError => 'Nije moguće učitati podatke. Pokušaj ponovno.';

  @override
  String get generatePlanToday => 'Generiraj današnji plan';

  @override
  String generatePlanForDate(Object date) {
    return 'Generiraj plan za $date';
  }

  @override
  String get activationLevel => 'Razina aktivacije';

  @override
  String get noWeekTemplate => 'Bez tjednog predloška';

  @override
  String get restrictionsToday => 'Današnja ograničenja (neobavezno)';

  @override
  String restrictionsForDate(Object date) {
    return 'Ograničenja za $date (neobavezno)';
  }

  @override
  String get restrictionsHint => 'Npr.: Bez sastanaka prije 10… (čita AI)';

  @override
  String get generatePlan => 'Generiraj plan';

  @override
  String get startOverTitle => 'Početi ispočetka?';

  @override
  String get startOverBody => 'Trenutni plan bit će zamijenjen.';

  @override
  String get previousDay => 'Prethodni dan';

  @override
  String get nextDay => 'Sljedeći dan';

  @override
  String get noPlanToday => 'Nema plana za danas';

  @override
  String noPlanForDate(Object date) {
    return 'Nema plana za $date';
  }

  @override
  String get noPlanHint => 'Generiraj osobni plan\nza početak dana.';

  @override
  String get generating => 'Generiranje…';

  @override
  String get generateMyPlanToday => 'Generiraj moj plan za danas';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generiraj moj plan za $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Od plana preostaje $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done od $total blokova',
      one: '$done od $total bloka',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Danas ne stane';

  @override
  String get addError => 'Dodavanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get onlyTodayBlocks => 'Možeš označiti samo današnje blokove.';

  @override
  String get howThisScheduleWasMade => 'Kako je nastao ovaj raspored';

  @override
  String get adjusting => 'Prilagođavanje…';

  @override
  String get adjustPlan => 'Prilagodi plan';

  @override
  String get adjustHint =>
      'Npr.: Premjesti vježbanje na poslijepodne, dodaj drijemež…';

  @override
  String get applyAdjustment => 'Primijeni prilagodbu';

  @override
  String get startOver => 'Počni ispočetka';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blok se preklapao sa stalnom obvezom (\"$description\", $time) i uklonjen je.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'AI je premjestio, skratio ili uklonio stalnu obvezu (\"$description\", $time); automatski je vraćena.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Raspored ti je danas pun: pronađi vrijeme za \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uklonjeno je $count blokova koji nisu bili tvoji pokazatelji.',
      one: 'Uklonjen je $count blok koji nije bio tvoj pokazatelj.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Za $provider nije postavljen API ključ. Dodaj ga u Postavkama da generiraš planove s AI-jem.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI je vratio odgovor u neočekivanom formatu. Pokušaj ponovno.';

  @override
  String errorAiService(Object code) {
    return 'AI usluga vratila je pogrešku (kod $code). Pokušaj ponovno za nekoliko minuta.';
  }

  @override
  String get errorAiUnreadable =>
      'AI je vratio odgovor koji nije bilo moguće razumjeti. Pokušaj ponovno.';

  @override
  String get errorAiTimeout =>
      'Zahtjev prema AI-ju trajao je predugo. Pokušaj ponovno.';

  @override
  String get errorAiConnection =>
      'Nije moguće povezati se s AI uslugom. Provjeri internetsku vezu i pokušaj ponovno.';

  @override
  String get errorUnexpected =>
      'Došlo je do neočekivane pogreške. Pokušaj ponovno.';

  @override
  String warnActivationRaised(Object level) {
    return 'Razina aktivacije podignuta je na \"$level\" zbog nadolazećeg događaja.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Pokazateljima danas treba $needed min, a dostupno je samo $available min; nedostaje $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Promjene konteksta: $count (najv. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktivno vrijeme ($active min) ispod minimuma ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktivno vrijeme ($active min) iznad maksimuma ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Raspored izrađen u aplikaciji, bez AI-ja: najprije stalne obveze i događaji; zatim svaki cilj u jednom neprekinutom bloku, onaj koji najviše kasni prvi';

  @override
  String localPlanPeak(Object time) {
    return ', mentalni rad u vrhuncu energije ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' i vježbanje u padu energije ($time)';
  }

  @override
  String get templateAiButton => 'Napiši moj raspored';

  @override
  String get templateAiTitle => 'Opiši svoj stalni raspored';

  @override
  String get templateAiHint =>
      'Npr.: Posao 8:00–17:00 od ponedjeljka do petka, teretana utorak i četvrtak 19:00–20:30';

  @override
  String get templateAiCreate => 'Stvori blokove';

  @override
  String templateAiAdded(int count) {
    return 'Dodani blokovi: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nisu dodani jer se preklapaju: $count';
  }

  @override
  String get templateAiNone =>
      'Nije pronađen raspored. Pokušaj s danima i satima.';

  @override
  String get templateAiOrImage =>
      'Ili dodaj fotografiju ili snimku zaslona svog rasporeda.';

  @override
  String get templateAiGallery => 'Galerija';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Slika dodana';

  @override
  String get templateAiImageRemove => 'Ukloni sliku';

  @override
  String get eventsSearchPremiumOnly =>
      'Za ovu značajku trebaš Premium. Premium pronalazi stvarne događaje u tvojoj blizini povezane s tvojim ciljevima.';

  @override
  String get eventsSearchSeePremium => 'Pogledaj Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Događaji za tvoje ciljeve';

  @override
  String get eventsPremiumTeaserText =>
      'S Premiumom saznaješ za sve stvarne događaje povezane s tvojim ciljevima (turniri, jezične razmjene, utrke…) u blizini ili online, s datumom i poveznicom, i jednim ih dodirom dodaješ u plan.';

  @override
  String get aiChoiceTitle => 'Koju UI želite koristiti?';

  @override
  String get aiChoiceText => 'Možete je promijeniti bilo kada u Postavke → UI.';

  @override
  String get aiModeDuaStella => 'UI DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Ništa za postavljanje: UI radi na našem poslužitelju. Potrebni su račun i Premium.';

  @override
  String get aiModeOwnKey => 'Moj vlastiti ključ';

  @override
  String get aiModeOwnKeyText =>
      'Zalijepite svoj Anthropic ili OpenAI ključ. Vi ga plaćate i sprema se samo na ovom mobitelu.';

  @override
  String get aiModeLater => 'Kasnije';

  @override
  String get aiModeLaterText =>
      'Aplikacija radi i bez UI, s planovima po pravilima. To možete promijeniti u Postavke → UI.';

  @override
  String get aiKeyCheck => 'Provjeri i spremi';

  @override
  String get aiKeyChecking => 'Provjeravam…';

  @override
  String get aiKeyValid => 'Ključ radi i spremljen je';

  @override
  String get aiKeyInvalid =>
      'Taj ključ ne radi. Provjerite ga i pokušajte ponovno.';

  @override
  String get errorAiOff => 'Nije odabrana UI. Odaberite je u Postavke → UI.';

  @override
  String get errorAiNeedsAccount =>
      'UI DuaStella traži račun. Prijavite se u Postavkama.';

  @override
  String get errorAiNeedsPremium =>
      'UI DuaStella dio je Premiuma. Uzmite Premium ili koristite svoj ključ u Postavke → UI.';

  @override
  String get notNow => 'Ne sada';

  @override
  String get planFree => 'Besplatno';

  @override
  String get planFreeDetail =>
      'Ciljevi, rutine, datumi u godini, dnevni planovi i podsjetnici, zauvijek besplatno. Planovi po pravilima ili s vašim vlastitim ključem.';

  @override
  String get onboardingAccountRequiredTitle => 'Vaš račun';

  @override
  String get onboardingAccountRequiredText =>
      'UI DuaStella radi preko našeg poslužitelja, pa treba račun. Prijavite se Googleom ili e-poštom.';

  @override
  String get onboardingPlansTitle => 'Odaberite plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'UI DuaStella treba Premium. Odaberite drugu opciju UI.';

  @override
  String get onboardingSignInTitle => 'Izradite račun';

  @override
  String get onboardingSignInText =>
      'Za početak se prijavite. Prvi primjer s UI-jem je na nama.';

  @override
  String get demoTitle => 'Koji cilj imate?';

  @override
  String get demoText =>
      'Bilo što: velik, malen ili pomalo lud. Napišite ga i pogledajte kako bi ga DuaStella ostvarila.';

  @override
  String get demoHint => 'npr. Govoriti talijanski do ljeta';

  @override
  String get demoButton => 'Pokažite mi';

  @override
  String get demoLoading => 'Planiram vaš cilj…';

  @override
  String demoBy(String date) {
    return 'Do $date';
  }

  @override
  String get demoMetricsTitle => 'Mjerljive radnje';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · po $minutes min';
  }

  @override
  String get demoStepsTitle => 'Koraci';

  @override
  String get demoSavedForLater =>
      'Kad budete postavljali ciljeve, ovaj će biti spreman za spremanje.';

  @override
  String get demoUsed => 'Već ste iskoristili besplatni primjer.';

  @override
  String get demoError =>
      'Nismo uspjeli izraditi primjer. Pokušajte ponovno ili cilj napišite drukčije.';

  @override
  String get demoSkip => 'Preskoči';

  @override
  String get starterTitle => 'Počnite s predloškom';

  @override
  String get starterHint =>
      'Jedan dodir i sve je ispunjeno. Promijenite što želite i spremite.';

  @override
  String get starterHoursApplied => 'Ispunjeno. Provjerite vremena i spremite.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Ured 9–17';

  @override
  String get starterShift => 'Rad u smjenama (6–14)';

  @override
  String get starterFreelancer => 'Slobodnjak';

  @override
  String get starterBlockClasses => 'Nastava';

  @override
  String get starterBlockShift => 'Smjena';

  @override
  String get starterObjLanguage => 'Naučiti jezik';

  @override
  String get starterObjRun => 'Istrčati 10 km';

  @override
  String get starterObjExam => 'Položiti ispit';

  @override
  String get starterObjReading => 'Pročitati 6 knjiga';

  @override
  String get starterMetricLessons => 'Sati jezika';

  @override
  String get starterMetricRuns => 'Trening trčanja';

  @override
  String get starterMetricStudy => 'Blokovi učenja';

  @override
  String get starterMetricReading => 'Čitanje';

  @override
  String get starterUnitLessons => 'sati';

  @override
  String get starterUnitRuns => 'trčanja';

  @override
  String get starterUnitSessions => 'blokova';

  @override
  String get starterUnitBooks => 'knjiga';

  @override
  String get guideFreeTimeTotal => 'tjedno za tvoje ciljeve';

  @override
  String get guideFitTitle => 'Stanu li tvoji ciljevi?';

  @override
  String get guideFitFits =>
      'Stanu. Planovi će rasporediti posao po tvom slobodnom vremenu.';

  @override
  String get guideFitTight =>
      'Tijesno je. Može, ali s malo prostora: svaki izgubljeni dan će se osjetiti.';

  @override
  String get guideFitNoFit =>
      'Ovako ne stanu. Pomakni rok, smanji cilj ili ukloni jedan cilj.';

  @override
  String get guideFitReview => 'Pregledaj ciljeve';

  @override
  String get guideContinueAnyway => 'Ipak nastavi';

  @override
  String get demoUnavailable =>
      'Primjer s AI-jem trenutno nije dostupan. Dodirni Preskoči za nastavak: ciljeve možeš postaviti kasnije.';

  @override
  String get demoBusy =>
      'AI je trenutno zauzet. Pokušaj ponovno za minutu ili dodirni Preskoči.';

  @override
  String get demoLoadingProfile => 'Zamišljam nekoga tko je to već postigao…';

  @override
  String get demoLoadingActions =>
      'Pretvaram to u radnje koje možeš ponavljati i mjeriti…';

  @override
  String get demoLoadingSteps => 'Slažem korake redom…';

  @override
  String get introHoursTitle => 'Kada ti dan počinje i završava?';

  @override
  String get introHoursText =>
      'Dodirni i postavi kada ustaješ i kada ideš spavati.';

  @override
  String get introHoursAwake => 'budan svaki dan';

  @override
  String get introHoursNote =>
      'Tvoji planovi počinju 30 minuta nakon buđenja i završavaju 30 minuta prije spavanja. Možeš ih dotjerati u Postavkama.';

  @override
  String get introHoursTooShort =>
      'Ostavi barem 2 sata između ustajanja i spavanja.';

  @override
  String get introWeekTitle => 'Kako izgleda tvoj uobičajeni tjedan?';

  @override
  String introWeekText(String tab) {
    return 'Odaberi onaj koji je najsličniji tvojem. Svaki blok kasnije možeš promijeniti u „$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Već imaš stalni tjedan. Njegove blokove možeš prilagoditi ovdje ili kasnije.';

  @override
  String get introWeekAdjust => 'Prilagodi blokove';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal” treba otprilike $time tjedno.';
  }

  @override
  String get introGoalFits => 'Stane, s rezervom.';

  @override
  String get introGoalTight =>
      'Stane, ali tijesno: svaki izgubljeni dan će se osjetiti.';

  @override
  String get introGoalNoFit =>
      'Ovako ne stane. Kod spremanja možeš pomaknuti rok ili smanjiti cilj.';

  @override
  String get aiRecommended => 'Preporučeno';

  @override
  String get recapTitle => 'Jučerašnji napredak';

  @override
  String get recapIntro =>
      'Ovo ste jučer napravili i toliko vas je to približilo:';

  @override
  String recapReps(String done, String progress) {
    return '$done jučer · sada $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cilj $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % bliže cilju';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % bliže cilju ovog pokazatelja';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cilj · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Idemo';

  @override
  String get catchUpTitle => 'Nadoknadi';

  @override
  String get catchUpIntro =>
      'Kako su prošli ovi blokovi iz posljednjih dana? Tvoj napredak se ispravlja prije planiranja današnjeg dana.';

  @override
  String get catchUpDone => 'Gotovo';

  @override
  String get catchUpPart => 'Djelomično';

  @override
  String get catchUpSkipped => 'Preskočeno';

  @override
  String catchUpReps(String count) {
    return 'Planirana ponavljanja: $count';
  }

  @override
  String get catchUpRepsDone => 'Odrađena ponavljanja';

  @override
  String get catchUpContinue => 'Planiraj danas';

  @override
  String get reviewChip => 'Pokazatelji gotovi · kako je prošlo?';

  @override
  String get reviewAchievedChip => 'Ostvareno';

  @override
  String get reviewMissedChip => 'Nije ostvareno';

  @override
  String get reviewTitle => 'Svi pokazatelji gotovi 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Jeste li ostvarili „$goal”?';
  }

  @override
  String get reviewYes => 'Da, ostvario/la sam';

  @override
  String get reviewNo => 'Ne baš';

  @override
  String get reviewWhatWrong => 'Što je pošlo po zlu?';

  @override
  String get reviewWhatWrongHint =>
      'Npr. odradio/la sam sve lekcije, ali još ne mogu voditi razgovor';

  @override
  String get reviewNewWithAi => 'Novi cilj s UI';

  @override
  String get reviewRetry => 'Pokušat ću ponovno sam/a';

  @override
  String get reviewJustSave => 'Samo spremi';

  @override
  String get reviewCongrats => 'Čestitamo! Cilj ostvaren.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Moj cilj bio je „$goal”. Završio/la sam sve pokazatelje, ali ga nisam ostvario/la. Što je pošlo po zlu: $note. Napravi mi novi cilj koji to ispravlja.';
  }

  @override
  String get getsFasterWithPractice => 'S vježbom ide brže';

  @override
  String get getsFasterWithPracticeHint =>
      'Svako ponavljanje traje malo kraće od prethodnog (do pola), pa ih u dan stane više';

  @override
  String get eventsLocationAsk =>
      'Gdje tražiti događaje? Koristimo to samo za traženje događaja; možete promijeniti u Postavkama.';

  @override
  String get eventsUseMyLocation => 'Koristi moju lokaciju';

  @override
  String get eventsLocationFailed =>
      'Lokacija nije dostupna. Upišite svoj grad.';

  @override
  String get eventsSearching =>
      'Tražimo na webu događaje za vaše ciljeve… može potrajati do minute.';

  @override
  String get settingsGroupDay => 'Tvoj dan';

  @override
  String get settingsGroupNotifications => 'Obavijesti';

  @override
  String get settingsGroupCalendar => 'Kalendar i događaji';

  @override
  String get settingsGroupAccount => 'Račun i sinkronizacija';

  @override
  String get settingsGroupApp => 'Aplikacija';

  @override
  String get eventFinderTitle => 'Pronađi događaje';

  @override
  String get eventFinderSearch => 'Traži';

  @override
  String get eventFinderAllGoals => 'Svi ciljevi';

  @override
  String get eventFinderWhen => 'Kada';

  @override
  String get eventFinderWhere => 'Gdje';

  @override
  String get eventFinderAnyDay => 'Bilo koji dan';

  @override
  String get eventFinderWeekdays => 'Dani u tjednu';

  @override
  String get eventFinderPeriod => 'Datumi';

  @override
  String get eventFinderThisWeekend => 'Ovaj vikend';

  @override
  String get eventFinderNext2Weeks => 'Sljedeća 2 tjedna';

  @override
  String get eventFinderThisMonth => 'Ovaj mjesec';

  @override
  String get eventFinderNext3Months => 'Sljedeća 3 mjeseca';

  @override
  String get eventFinderDistance => 'Udaljenost';

  @override
  String get eventFinderAnyDistance => 'Bilo koja udaljenost';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Popis';

  @override
  String get eventFinderMap => 'Karta';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Odaberite kada, gdje i koje ciljeve pa dodirnite Traži.';

  @override
  String get eventFinderNoMatch => 'Nijedan događaj ne odgovara ovim filtrima.';

  @override
  String eventFinderAway(int km) {
    return 'Udaljeno $km km';
  }

  @override
  String get eventFinderApply => 'Primijeni';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online ili izvan karte: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Još nema događaja za ovaj cilj. Dodirnite Traži da ih pronađete.';

  @override
  String get eventFinderSeeAll => 'Prikaži sve';

  @override
  String get generateMonth => 'Izradi mjesec';

  @override
  String generateMonthTitle(String month) {
    return 'Isplaniraj $month';
  }

  @override
  String get generateMonthIntro =>
      'Svaki dan od danas do kraja mjeseca planira se kao pojedinačni dan: tvoji sati, potrebna ponavljanja, događaji i tvoj predložak tjedna. Svaki dan uračunava ponavljanja prethodnih dana.';

  @override
  String get generateMonthKeepExisting => 'Zadrži već isplanirane dane';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planiram dan $done od $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Isplanirani dani: $count';
  }

  @override
  String get generateMonthNothing => 'Svaki dan ovog mjeseca već je imao plan.';

  @override
  String get settingsWhatsNew => 'Što je novo';

  @override
  String get changelogLoadError =>
      'Novosti se nisu mogle učitati. Pokušajte ponovno.';

  @override
  String get changelogViewOnWebsite => 'Pogledajte na web-stranici';

  @override
  String get settingsFeedback =>
      'Pošaljite povratne informacije / Prijavite problem';

  @override
  String get feedbackTypeFeedback => 'Povratne informacije';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Poruka';

  @override
  String get feedbackMessageRequired => 'Napišite poruku.';

  @override
  String get feedbackEmail => 'E-pošta za odgovor (neobavezno)';

  @override
  String get feedbackSend => 'Pošalji';

  @override
  String get feedbackSent => 'Hvala! Vaša poruka je poslana.';

  @override
  String get feedbackSendError =>
      'Poruku nije moguće poslati. Pokušajte ponovno.';

  @override
  String get feedbackAttachSettings =>
      'Priloži postavke mog plana (anonimizirano)';

  @override
  String get feedbackAttachedPreview => 'Šalje se uz poruku:';

  @override
  String get eventAiButton => 'Napiši moj događaj';

  @override
  String get eventAiTitle => 'Opiši svoj događaj';

  @override
  String get eventAiHint =>
      'Npr. Gradski maraton 15. ožujka u 9:00, treba mi mjesec dana za pripremu. Zubar idući petak u 17:00.';

  @override
  String get eventAiFilled => 'Ispunjeno. Provjeri i spremi.';

  @override
  String get eventAiNoDate =>
      'Ispunjeno, ali nije bilo datuma: odaberi ga i spremi.';

  @override
  String get eventAiNone =>
      'Događaj nije pronađen. Pokušaj s nazivom i datumom.';

  @override
  String get eventAiManyTitle => 'Dodati ove događaje?';

  @override
  String eventAiAdded(int count) {
    return 'Dodani događaji: $count';
  }

  @override
  String get eventAiChooseDate => 'Odaberi datum';

  @override
  String get eventAiManual => 'Ispuni ručno';

  @override
  String get eventAiOneTitle => 'Dodati ovaj događaj?';

  @override
  String get eventAiEdit => 'Uredi';

  @override
  String get catchUpAllDone => 'Sve gotovo';

  @override
  String get catchUpAllSkipped => 'Sve preskočeno';

  @override
  String get indicatorWhen => 'Kada';

  @override
  String get indicatorWhenHint => 'Plan to smješta samo u ove sate.';

  @override
  String get whenAnyTime => 'Bilo kada';

  @override
  String get whenMorning => 'Ujutro';

  @override
  String get whenAfternoon => 'Poslijepodne';

  @override
  String get whenEvening => 'Navečer';

  @override
  String get whenCustom => 'Odabrani sati';

  @override
  String get indicatorWhenTooShort =>
      'Ovi su sati kraći od jednog ponavljanja.';

  @override
  String get indicatorPriority => 'Prioritet u ovom cilju';

  @override
  String get indicatorPriorityHint =>
      'Ide prije ostalih pokazatelja ovog cilja i prvi koristi njegovo slobodno vrijeme. Ostali ciljevi se ne mijenjaju.';

  @override
  String get settingsSameDay => 'Svaki dan isti';

  @override
  String get settingsSameDayHint =>
      'Novi planovi drže svaki pokazatelj u isto vrijeme kao vaš zadnji sličan dan. Kad je jedan gotov, njegovo mjesto preuzima drugi iz istog cilja.';

  @override
  String get settingsTheme => 'Izgled';

  @override
  String get settingsThemeDark => 'Tamna';

  @override
  String get settingsThemeLight => 'Svijetla';

  @override
  String get settingsContactHint =>
      'Nešto ne radi ili imate ideju? Čitam svaku poruku.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Radije e-poštom? Pišite na $email';
  }

  @override
  String get feedbackSendByEmail => 'Pošalji e-poštom';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nije pronađena aplikacija za e-poštu. Adresa $email je kopirana.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: povratne informacije';

  @override
  String get goalTreeTitle => 'Stablo cilja';

  @override
  String get goalTreeOpen => 'Pogledaj stablo cilja';

  @override
  String get goalTreeOpenHint => 'Kamo ideš i što si već postigao';

  @override
  String get goalTreeStart => 'Početak';

  @override
  String get goalTreeReached => 'Postignuto';

  @override
  String get goalTreeHere => 'Ovdje si';

  @override
  String get goalTreeAhead => 'Slijedi';

  @override
  String get goalTreeLocked => 'Dolazi nakon trenutnog koraka';

  @override
  String goalTreeIndicator(String name) {
    return 'Pokazatelj: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done od $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Preostalo $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % puta';
  }

  @override
  String get goalTreeHint =>
      'Povuci za kretanje, stisni prste za zumiranje. Dodirni korak da ga vidiš.';

  @override
  String get goalTreeRecenter => 'Idi tamo gdje jesi';

  @override
  String get goalTreeShowAll => 'Prikaži cijelo stablo';

  @override
  String get goalTreeNoPath =>
      'Neki pokazatelji još nemaju put, pa njihova grana prikazuje samo pokazatelj.';

  @override
  String get goalTreeNoJoins =>
      'Vaši se pokazatelji još ne spajaju, pa svaki korijen vodi ravno do cilja.';

  @override
  String get goalTreeGenerate => 'Stvori put';

  @override
  String get goalTreeGenerated => 'Put je stvoren';

  @override
  String get goalTreeRegenerate => 'Ponovno stvori put';

  @override
  String get goalTreeFixHint => 'Odgovara li ti ovaj dio?';

  @override
  String get goalTreeAlreadyDone => 'Već gotovo';

  @override
  String get goalTreeTooVague => 'Previše nejasno, podijeli';

  @override
  String get goalTreeNotForMe => 'Nije za mene, drugi način';

  @override
  String get goalTreeUpdated => 'Stablo ažurirano';

  @override
  String get goalTreeRebuildTitle => 'Ponovno rastaviti cilj?';

  @override
  String get goalTreeRebuildBody =>
      'UI ponovno izrađuje stablo, što jednostavnije može, a njegovi dijelovi zamjenjuju pokazatelje ovog cilja. Zabilježeni napredak se gubi.';

  @override
  String get planGoalsChanged =>
      'Tvoji ciljevi su se promijenili otkad je napravljen ovaj plan, pa su neki blokovi za korake koji više ne postoje.';

  @override
  String get planGoalsChangedRemake => 'Ponovno napravi današnji plan';

  @override
  String indicatorBy(String date) {
    return 'do $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Kašnjenje $percent %';
  }
}
