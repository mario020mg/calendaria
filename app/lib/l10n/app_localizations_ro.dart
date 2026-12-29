// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Ceva n-a mers bine. Încearcă din nou.';

  @override
  String get offlineBadge =>
      'Offline · datele tale sunt salvate pe acest dispozitiv';

  @override
  String get activationRecovery => 'Zi de recuperare';

  @override
  String get activationSoft => 'Ritm lejer';

  @override
  String get activationNormal => 'Zi normală';

  @override
  String get activationIntense => 'Zi intensă';

  @override
  String get activationSprint => 'Mod sprint';

  @override
  String get actionWork => 'Muncă';

  @override
  String get actionMeeting => 'Întâlnire';

  @override
  String get actionExercise => 'Sport';

  @override
  String get actionMeal => 'Masă';

  @override
  String get actionLearning => 'Învățare';

  @override
  String get actionAdmin => 'Administrativ';

  @override
  String get actionCreative => 'Creativ';

  @override
  String get actionRest => 'Odihnă';

  @override
  String get actionFree => 'Liber';

  @override
  String get actionCommute => 'Deplasare';

  @override
  String get actionPersonal => 'Personal';

  @override
  String get slotMorning => 'Toată dimineața';

  @override
  String get slotAfternoon => 'Toată după-amiaza';

  @override
  String get slotEvening => 'Toată seara';

  @override
  String get slotAllDay => 'Toată ziua';

  @override
  String get navToday => 'Azi';

  @override
  String get navObjectives => 'Obiective';

  @override
  String get navEvents => 'Evenimente';

  @override
  String get navWeek => 'Săptămână';

  @override
  String get navSettings => 'Setări';

  @override
  String get discardChangesTitle => 'Renunți la modificări?';

  @override
  String get discardChangesBody => 'Modificările nesalvate se vor pierde.';

  @override
  String get cancel => 'Anulează';

  @override
  String get discard => 'Renunță';

  @override
  String get difficultyEasy => 'Ușor';

  @override
  String get difficultyModerate => 'Moderat';

  @override
  String get difficultyHard => 'Greu';

  @override
  String get difficultyVeryHard => 'Foarte greu';

  @override
  String get difficultyUnreachable => 'Imposibil';

  @override
  String get difficultyTitle => 'Dificultate';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de indicatori au depășit termenul fără să fie terminați.',
      few: '$count indicatori au depășit termenul fără să fie terminați.',
      one: '$count indicator a depășit termenul fără să fie terminat.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Nu mai ai timp liber înainte de $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Până la $date ai nevoie de $pct% din timpul liber: nu încape.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Până la $date vei folosi $pct% din timpul liber.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de evenimente înainte de termene',
      few: '$count evenimente înainte de termene',
      one: '$count eveniment înainte de termene',
      zero: 'Niciun eveniment înainte de termene',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de evenimente înainte de termene ($time rezervat)',
      few: '$count evenimente înainte de termene ($time rezervat)',
      one: '$count eveniment înainte de termene ($time rezervat)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Ai nevoie de $time pe zi';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Ai $time liber pe zi după programul fix';
  }

  @override
  String perDay(Object amount) {
    return '$amount/zi';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/zi²';
  }

  @override
  String get ofGoal => 'din obiectiv';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de zile',
      few: '$count zile',
      one: '$count zi',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Viteza progresului: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Accelerarea progresului: $value';
  }

  @override
  String get requiredLabel => 'Necesar:';

  @override
  String get onTrack => 'În grafic';

  @override
  String get behind => 'În urmă';

  @override
  String get breakdownTitle => 'Planul de azi';

  @override
  String breakdownShort(Object time) {
    return 'Lipsesc $time · întâi cel mai urgent';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Ai nevoie de $needed din $free liber';
  }

  @override
  String get breakdownStepTime => 'Timp disponibil';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time activ';
  }

  @override
  String get breakdownStepReps => 'Repetările de azi';

  @override
  String get breakdownNothingDue => 'Nimic pentru azi';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (mai rămân $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Timp necesar';

  @override
  String breakdownTotal(Object time) {
    return 'Total: $time';
  }

  @override
  String get breakdownStepEvents => 'Evenimente';

  @override
  String get breakdownNoEvents => 'Niciunul azi';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervat';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: fără durată, găsești tu timpul';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pregătește $name (peste $count de zile)',
      few: 'Pregătește $name (peste $count zile)',
      one: 'Pregătește $name (peste $count zi)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Acțiuni în așteptare pentru $name';
  }

  @override
  String get breakdownStepFixed => 'Program fix';

  @override
  String get breakdownNoFixed => 'Fără program fix';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'termenul era $date';
  }

  @override
  String get breakdownDeadlineToday => 'termen azi';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'până la $date, $count de zile',
      few: 'până la $date, $count zile',
      one: 'până la $date, $count zi',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Liber pentru indicatori';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time evenimente';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fix';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Timp insuficient: lipsesc $time, cel mai urgent merge primul';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Totul încape, rămân $time';
  }

  @override
  String get blockMarkDone => 'Marchează ca făcut';

  @override
  String get blockMoveLater => 'Mută mai târziu';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Mută \"$label\" mai târziu';
  }

  @override
  String get blockSkip => 'Sari peste acest bloc';

  @override
  String blockSkipRequest(Object label) {
    return 'Elimină blocul \"$label\" și umple golul';
  }

  @override
  String get templatesLoadError =>
      'Șabloanele de săptămână nu s-au putut încărca. Încearcă din nou.';

  @override
  String get templatesTitle => 'Șablon de săptămână';

  @override
  String get templatesSubtitle => 'Săptămâna ta de referință';

  @override
  String get templatesNew => 'Șablon nou de săptămână';

  @override
  String get templatesEmpty => 'Niciun șablon de săptămână.';

  @override
  String get templatesEmptyHint =>
      'Marchează-ți angajamentele fixe; planul zilnic nu se va suprapune niciodată peste ele.';

  @override
  String get objectivesLoadError =>
      'Obiectivele nu s-au putut încărca. Încearcă din nou.';

  @override
  String get objectivesCreateWithAi => 'Creează cu IA';

  @override
  String get objectivesNew => 'Obiectiv nou';

  @override
  String get objectivesEmpty => 'Încă nu ai obiective.';

  @override
  String get objectivesEmptyHint =>
      'Stabilește un obiectiv măsurabil cu termen.';

  @override
  String get objectivesWriteSeveralWithAi => 'Scrie mai multe cu IA';

  @override
  String get planMonthly => 'Lunar';

  @override
  String get planMonthlyPrice => '4,99 € / lună';

  @override
  String get planMonthlyDetail => 'Anulezi oricând.';

  @override
  String get planYearly => 'Anual';

  @override
  String get planYearlyPrice => '39,99 € / an';

  @override
  String get planYearlyDetail => 'Revine la 3,33 € pe lună.';

  @override
  String get planYearlyBadge => 'Economisești 33%';

  @override
  String get planLifetime => 'Pe viață';

  @override
  String get planLifetimePrice => '99,99 € o singură dată';

  @override
  String get planLifetimeDetail => 'O singură plată, fără reînnoiri.';

  @override
  String get premiumBenefit1 => 'Planuri zilnice cu IA nelimitate';

  @override
  String get premiumBenefit2 => 'Sugestii când un obiectiv rămâne în urmă';

  @override
  String get premiumFreePromise =>
      'Toată planificarea și mementourile rămân gratuite pentru totdeauna. Premium acoperă doar IA găzduită de DuaStella.';

  @override
  String get premiumActivated => 'Premium activat! Mulțumim.';

  @override
  String get premiumNoPaymentYet =>
      'Încă nu s-a găsit plata. Dacă tocmai ai plătit, așteaptă câteva secunde.';

  @override
  String get premiumCheckFailed =>
      'Abonamentul nu a putut fi verificat. Verifică-ți conexiunea.';

  @override
  String get premiumCompleteInBrowser =>
      'Finalizează plata în browser și revino în aplicație pentru a o activa.';

  @override
  String get premiumLinkCopied =>
      'Browserul nu s-a putut deschide. Linkul de plată a fost copiat în clipboard.';

  @override
  String get premiumPaymentFailed =>
      'Plata nu a putut fi finalizată. Încearcă din nou.';

  @override
  String get premiumPending =>
      'Google Play așteaptă plata. Premium se activează imediat ce este finalizată.';

  @override
  String get premiumOtherAccount =>
      'Această achiziție aparține altui cont DuaStella. Autentifică-te cu acel cont ca s-o folosești.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play nu este disponibil pe acest dispozitiv.';

  @override
  String get premiumManage => 'Gestionează';

  @override
  String get premiumActive => 'Premium activ';

  @override
  String get premiumThanks => 'Mulțumim că susții Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Planul $plan. Mulțumim că susții Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Transformă-ți obiectivele în repetări zilnice.';

  @override
  String get processing => 'Se procesează…';

  @override
  String get continueLabel => 'Continuă';

  @override
  String get checking => 'Se verifică…';

  @override
  String get premiumAlreadyPaid => 'Am plătit deja: verifică abonamentul';

  @override
  String get aiModelEmpty => 'Modelul nu poate fi gol.';

  @override
  String get aiSavedMissingKey =>
      'Setări salvate. Pentru a folosi IA mai ai nevoie de o cheie API.';

  @override
  String get settingsSaved => 'Setări salvate';

  @override
  String get saveError => 'Nu s-a putut salva. Încearcă din nou.';

  @override
  String get settingsLoadError => 'Setările nu s-au putut încărca.';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get aiProviderTitle => 'Furnizor IA';

  @override
  String get saving => 'Se salvează…';

  @override
  String get save => 'Salvează';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Cheie API $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'Sfârșitul zilei trebuie să fie după începutul ei.';

  @override
  String get settingsUsableHours => 'Ore utile';

  @override
  String get settingsDefaultActivation => 'Activare implicită';

  @override
  String get settingsAdvanced => 'Opțiuni avansate';

  @override
  String get settingsContextSwitches => 'Schimbări de context';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. pe zi: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Marjă de tranziție: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energie';

  @override
  String get settingsPeakStart => 'Început vârf';

  @override
  String get settingsPeakEnd => 'Sfârșit vârf';

  @override
  String get settingsValleyStart => 'Început scădere';

  @override
  String get settingsValleyEnd => 'Sfârșit scădere';

  @override
  String get active => 'Activ';

  @override
  String get templateWhatTitle => 'Ce vei face?';

  @override
  String get templateWhatHint => 'ex. Învăț pentru examen';

  @override
  String get next => 'Înainte';

  @override
  String get category => 'Categorie';

  @override
  String get back => 'Înapoi';

  @override
  String get templateWhenTitle => 'La ce oră?';

  @override
  String get start => 'Început';

  @override
  String get end => 'Sfârșit';

  @override
  String get endAfterStart => 'Ora de sfârșit trebuie să fie după început';

  @override
  String templateOverlaps(Object days) {
    return 'Se suprapune cu un bloc existent: $days';
  }

  @override
  String get templateRepeatOn => 'Repetă în:';

  @override
  String get confirm => 'Confirmă';

  @override
  String get templateNameRequired =>
      'Numele șablonului de săptămână este obligatoriu.';

  @override
  String get templateDeleteTitle => 'Ștergi săptămâna?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" și toate blocurile sale vor fi șterse definitiv.';
  }

  @override
  String get delete => 'Șterge';

  @override
  String get templateDeleteError =>
      'Șablonul de săptămână nu a putut fi șters. Încearcă din nou.';

  @override
  String get templateNameHint => 'Numele șablonului de săptămână…';

  @override
  String get templateDeleteTooltip => 'Șterge șablonul de săptămână';

  @override
  String get templateNoBlocks => 'Niciun bloc în această zi';

  @override
  String get templateNoBlocksHint =>
      'Atinge \"Bloc nou\" pentru a adăuga angajamentele fixe.';

  @override
  String get templateDeleteBlock => 'Șterge blocul';

  @override
  String get templateNewBlock => 'Bloc nou';

  @override
  String get eventsLoadError =>
      'Evenimentele nu s-au putut încărca. Încearcă din nou.';

  @override
  String get eventsSubtitle => 'Datele importante ale anului';

  @override
  String get eventsNew => 'Eveniment nou';

  @override
  String get eventsEmpty => 'Niciun eveniment anual';

  @override
  String get eventsEmptyHint =>
      'Adaugă zile de naștere, aniversări\nși alte date recurente.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de zile de pregătire',
      few: '$count zile de pregătire',
      one: '$count zi de pregătire',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de acțiuni',
      few: '$count acțiuni',
      one: '$count acțiune',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Acțiune ulterioară nouă';

  @override
  String get description => 'Descriere';

  @override
  String get eventPostActionHint => 'ex. Trimite un mesaj de mulțumire';

  @override
  String get eventDeadlineHours => 'Termen (ore)';

  @override
  String get enterNumberAboveZero => 'Introdu un număr mai mare decât 0';

  @override
  String get eventActionType => 'Tip de acțiune';

  @override
  String get add => 'Adaugă';

  @override
  String get eventDelete => 'Șterge evenimentul';

  @override
  String deleteConfirmBody(Object name) {
    return 'Ștergi \"$name\"? Acțiunea nu poate fi anulată.';
  }

  @override
  String get remove => 'Șterge';

  @override
  String get deleteError => 'Nu s-a putut șterge. Încearcă din nou.';

  @override
  String get eventEdit => 'Editează evenimentul';

  @override
  String get name => 'Nume';

  @override
  String get eventNameHint => 'ex. Ședința anuală';

  @override
  String get requiredField => 'Obligatoriu';

  @override
  String get eventDate => 'Dată';

  @override
  String get eventAnnual => 'În fiecare an';

  @override
  String get eventOneOff => 'O singură dată';

  @override
  String get eventsSearchNow => 'Caută evenimente acum';

  @override
  String eventsSearchDone(int count) {
    return 'Evenimente sugerate găsite: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Adaugă mai întâi un obiectiv pentru a căuta evenimente legate de el.';

  @override
  String get eventsSearchLimit =>
      'Ai atins limita de căutări de evenimente. Încearcă mai târziu.';

  @override
  String get settingsEventLocation => 'Locația pentru evenimente';

  @override
  String get settingsCity => 'Oraș';

  @override
  String get settingsCityHint => 'ex. București';

  @override
  String get settingsOnlineOnly => 'Doar evenimente online';

  @override
  String get eventsSearchError =>
      'Nu s-au putut căuta evenimente. Încearcă din nou.';

  @override
  String get eventsSuggested => 'Sugerate';

  @override
  String get eventsSuggestedAdd => 'Adaugă';

  @override
  String get eventsSuggestedAdded =>
      'Evenimentul a fost adăugat la evenimentele tale';

  @override
  String get eventsSuggestedAddError => 'Evenimentul nu a putut fi adăugat.';

  @override
  String get eventsSuggestedOpenLink => 'Deschide linkul';

  @override
  String get eventsSuggestedOpenError => 'Linkul nu a putut fi deschis.';

  @override
  String get eventSlot => 'Parte a zilei';

  @override
  String get eventSlotHelper => 'Blochează acea parte a zilei în plan.';

  @override
  String get eventNoSlot => 'Fără parte a zilei';

  @override
  String get duration => 'Durată';

  @override
  String get eventDurationHelper =>
      'Acel timp se rezervă în planul zilei. Fără durată: găsești tu timpul.';

  @override
  String get noDuration => 'Fără durată';

  @override
  String get eventDurationCustom => 'Personalizată…';

  @override
  String get durationHoursLabel => 'Ore';

  @override
  String get durationMinutesLabel => 'Minute';

  @override
  String get eventDurationInvalid => 'Introdu o durată între 1 min și 24 h';

  @override
  String get eventPrepDaysLabel => 'Zile de pregătire';

  @override
  String get enterNumberAtLeastZero => 'Introdu un număr ≥ 0';

  @override
  String get moreOptions => 'Mai multe opțiuni';

  @override
  String get goalColor => 'Culoarea obiectivului';

  @override
  String get eventMinActivation => 'Nivel minim de activare';

  @override
  String get eventNoMinimum => 'Fără minim';

  @override
  String get notes => 'Note';

  @override
  String get eventPostActions => 'Acțiuni ulterioare';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h după';
  }

  @override
  String get eventDeletePostAction => 'Șterge acțiunea ulterioară';

  @override
  String get eventAddPostAction => 'Adaugă acțiune ulterioară';

  @override
  String get upcomingLoadError =>
      'Lunile următoare nu s-au putut încărca. Încearcă din nou.';

  @override
  String get upcomingTitle => 'Lunile următoare';

  @override
  String get upcomingLegendEvent => 'Eveniment';

  @override
  String get upcomingLegendPlan => 'Plan salvat';

  @override
  String get upcomingLegendFinish => 'Indicator finalizat';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Își termină repetările pe $date';
  }

  @override
  String get upcomingNoEvents => 'Niciun eveniment luna aceasta';

  @override
  String get builderNoneFound =>
      'N-am găsit obiective în text. Încearcă să spui puțin mai multe despre fiecare.';

  @override
  String get builderIntro =>
      'Scrie-ți obiectivele cum îți vin: câte unul pe rând sau toate împreună. IA creează fiecare obiectiv cu indicatorii săi.';

  @override
  String get builderHint =>
      'Să slăbesc 5 kg până la vară\nSă citesc 12 cărți anul acesta\nSă învăț să înot craul';

  @override
  String get builderCreating => 'Se creează…';

  @override
  String get builderCreate => 'Creează obiectivele';

  @override
  String get builderReviewIntro =>
      'Elimină-le pe cele pe care nu le vrei. Le poți edita pe fiecare mai târziu.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Creează $count de obiective',
      few: 'Creează $count obiective',
      one: 'Creează $count obiectiv',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Scrie din nou';

  @override
  String get builderRemove => 'Elimină obiectivul';

  @override
  String untilDate(Object date) {
    return 'până la $date';
  }

  @override
  String get stepByStep => 'Pas cu pas';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Termen depășit — încă îți lipsesc $amount din \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Ai nevoie de $amount/zi la \"$name\" ca să ajungi la timp.';
  }

  @override
  String get reloadError => 'Nu s-a putut reîncărca. Încearcă din nou.';

  @override
  String get valueLogged => 'Valoare înregistrată';

  @override
  String get invalidNumber => 'Număr invalid';

  @override
  String get indicatorUpdated => 'Indicator actualizat';

  @override
  String get objectiveDelete => 'Șterge obiectivul';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Ștergi \"$name\", indicatorii săi și tot istoricul?';
  }

  @override
  String get objectiveEdit => 'Editează obiectivul';

  @override
  String get logProgress => 'Înregistrează progresul';

  @override
  String get value => 'Valoare';

  @override
  String get enterValue => 'Introdu o valoare';

  @override
  String get noteOptional => 'Notă (opțional)';

  @override
  String get indicators => 'Indicatori';

  @override
  String stepNumber(Object number) {
    return 'Pasul $number';
  }

  @override
  String get currentLabel => 'Actual:';

  @override
  String get history => 'Istoric';

  @override
  String get noEntriesYet => 'Încă nicio înregistrare';

  @override
  String get currentValue => 'Valoare actuală';

  @override
  String afterStep(Object name) {
    return 'După: $name';
  }

  @override
  String get completed => 'Finalizat';

  @override
  String get currentStep => 'Pasul curent';

  @override
  String otherwiseDelays(Object name) {
    return 'Altfel întârzie \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Termenul indicatorului nu poate fi după cel al obiectivului';

  @override
  String get addAtLeastOneIndicator =>
      'Adaugă cel puțin un indicator pentru a salva obiectivul';

  @override
  String get duplicateIndicatorNames => 'Unii indicatori au același nume';

  @override
  String get fillBeforeGenerating =>
      'Completează numele, unitatea și ținta înainte de a genera.';

  @override
  String get goalMustBeNumber => 'Ținta trebuie să fie un număr valid.';

  @override
  String get replaceIndicatorsTitle => 'Înlocuiești indicatorii?';

  @override
  String get replaceIndicatorsBody =>
      'Indicatorii actuali vor fi înlocuiți cu cei sugerați de IA.';

  @override
  String get replace => 'Înlocuiește';

  @override
  String get theGoal => 'Obiectivul';

  @override
  String get objectiveNameHint => 'Abdomen lucrat, 50.000 €, Un partener…';

  @override
  String get objectiveDescriptionHint =>
      'Ce schimbă acest obiectiv în viața ta?';

  @override
  String get unit => 'Unitate';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Țintă';

  @override
  String get mustBeAboveZero => 'Trebuie să fie mai mare decât 0';

  @override
  String get deadline => 'Termen';

  @override
  String get initialValue => 'Valoare inițială';

  @override
  String get initialValueHint =>
      'Opțional — înregistrează acum punctul de plecare.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Acțiuni care fac inevitabilă atingerea obiectivului.';

  @override
  String get noIndicatorsWarning =>
      'Fără indicatori — planul nu va ști ce să programeze.';

  @override
  String get stepByStepHint =>
      'Unul după altul, în această ordine: următorul începe când se termină cel anterior.';

  @override
  String get saveChanges => 'Salvează modificările';

  @override
  String get createGoal => 'Creează obiectivul';

  @override
  String indicatorNumber(Object number) {
    return 'Indicatorul $number';
  }

  @override
  String get moveStepUp => 'Mută pasul în sus';

  @override
  String get moveStepDown => 'Mută pasul în jos';

  @override
  String get deleteIndicator => 'Șterge indicatorul';

  @override
  String get indicatorNameHint => '10.000 de probleme de șah';

  @override
  String get actionDescription => 'Descrierea acțiunii';

  @override
  String get actionDescriptionHint => 'Rezolvă probleme tactice pe Lichess';

  @override
  String get indicatorUnitHint => 'probleme, cărți…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Invalid';

  @override
  String get current => 'Actual';

  @override
  String get minutesPerUnit => 'Minute pe unitate';

  @override
  String get minutesPerUnitHint => 'ex. 3 min pe problemă';

  @override
  String get indicatorDeadline => 'Termenul indicatorului';

  @override
  String get oncePerDay => 'O dată pe zi';

  @override
  String get oncePerDayHint =>
      'Cel mult o repetare pe zi, pentru obiceiuri zilnice precum băutul a 2 l de apă';

  @override
  String get onboardingSkip => 'Sari peste';

  @override
  String get onboardingNext => 'Înainte';

  @override
  String get onboardingWelcomeTitle => 'Bun venit în Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Vezi introducerea';

  @override
  String get accountTitle => 'Cont';

  @override
  String get accountSignedOut =>
      'Opțional. Necesar pentru Premium, ca să funcționeze pe toate dispozitivele tale.';

  @override
  String get accountSignIn => 'Autentifică-te';

  @override
  String get accountSignOut => 'Deconectează-te';

  @override
  String get accountDelete => 'Șterge contul';

  @override
  String get accountDeleteConfirm =>
      'Ștergi contul? Un abonament Premium activ este anulat, iar contul este șters de pe server. Planurile tale rămân pe acest dispozitiv.';

  @override
  String get accountDeleted => 'Cont șters.';

  @override
  String get accountDeleteError =>
      'Contul nu a putut fi șters. Încearcă din nou.';

  @override
  String accountSignedInAs(Object email) {
    return 'Autentificat ca $email';
  }

  @override
  String get signInIntro =>
      'Autentifică-te cu e-mailul și parola. Ești nou? Alege o parolă de cel puțin 8 caractere și creează-ți contul.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Trimite codul';

  @override
  String signInCodeSent(Object email) {
    return 'Am trimis un cod din 6 cifre la $email. Introdu-l mai jos.';
  }

  @override
  String get signInCode => 'Cod din 6 cifre';

  @override
  String get signInResend => 'Trimite un cod nou';

  @override
  String get signInChangeEmail => 'Folosește alt e-mail';

  @override
  String get signInErrorEmail => 'Introdu un e-mail valid.';

  @override
  String get signInErrorCode => 'Codul este greșit sau a expirat.';

  @override
  String get signInErrorTooSoon => 'Așteaptă un minut înainte să ceri alt cod.';

  @override
  String get signInErrorTooMany =>
      'Prea multe încercări. Cere un cod nou mai târziu.';

  @override
  String get signInErrorUnavailable =>
      'Autentificarea nu este disponibilă acum. Încearcă mai târziu.';

  @override
  String get signInErrorNetwork =>
      'Serverul nu a putut fi contactat. Verifică-ți conexiunea.';

  @override
  String get signInPassword => 'Parolă';

  @override
  String get signInCreateAccount => 'Creează cont';

  @override
  String get signInUseCode => 'Mai bine trimite-mi un cod pe e-mail';

  @override
  String get signInErrorPassword => 'E-mail sau parolă greșite.';

  @override
  String get signInErrorPasswordLength =>
      'Parola trebuie să aibă cel puțin 8 caractere.';

  @override
  String get signInErrorExists =>
      'Există deja un cont cu acest e-mail. Autentifică-te cu parola lui.';

  @override
  String get premiumSignInNeeded =>
      'Autentifică-te ca să folosești Premium: rămâne în contul tău, pe toate dispozitivele tale.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella îți organizează ziua pornind de la obiectivele, datele, rutina și energia ta. Folosește AI pentru a-ți crea planurile.';

  @override
  String get howtoWelcomeText =>
      'Iată cum se folosește, în 3 pași rapizi: scrie-ți obiectivele, pune-ți săptămâna fixă și adaugă evenimentele anului. Apoi aplicația îți planifică fiecare zi.';

  @override
  String get howtoObjectivesTitle => '1. Scrie-ți obiectivele';

  @override
  String howtoObjectivesText(Object tab) {
    return 'În „$tab” scrii ce vrei să obții și până când, de exemplu „citesc 12 cărți până în decembrie”. Aplicația calculează cât să faci în fiecare zi.';
  }

  @override
  String get howtoWeekTitle => '2. Pune-ți săptămâna fixă';

  @override
  String howtoWeekText(Object tab) {
    return 'În „$tab” îți pui săptămâna fixă: muncă, cursuri, sală, familie… Fiecare plan al zilei respectă acele ore.';
  }

  @override
  String get howtoEventsTitle => '3. Adaugă evenimentele anului';

  @override
  String howtoEventsText(Object tab) {
    return 'În „$tab” adaugi zile de naștere, examene sau reînnoiri. Aplicația te pregătește dinainte și îți amintește ce urmează după.';
  }

  @override
  String get howtoTodayTitle => 'Planul tău, în fiecare zi';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'În „$tab” primești planul zilei: atinge „$button”, bifează fiecare bloc terminat și ajustează-l când se schimbă planurile.';
  }

  @override
  String get howtoNotifTitle => 'Mementouri';

  @override
  String get howtoNotifText =>
      'Permite notificările și aplicația te va anunța când începe fiecare bloc din planul tău.';

  @override
  String get howtoNotifAllow => 'Permite notificările';

  @override
  String get howtoNotifAllowed => 'Notificări permise.';

  @override
  String get howtoNotifLater =>
      'Poți activa mementourile mai târziu din Setări.';

  @override
  String get howtoAccountTitle => 'Contul tău (opțional)';

  @override
  String get howtoAccountText =>
      'Poți folosi aplicația fără cont. Pentru Premium (planuri cu IA și evenimente reale pentru obiectivele tale) creează un cont gratuit cu Google sau cu e-mailul.';

  @override
  String get howtoStartSetup => 'Începe configurarea';

  @override
  String guideStepOf(int n, int total) {
    return 'Pasul $n din $total';
  }

  @override
  String get guideObjectivesTitle => 'Scrie aici obiectivele tale';

  @override
  String get guideObjectivesText =>
      'Atinge + sus și scrie ce vrei să obții și până când.';

  @override
  String get guideEventsTitle => 'Pune aici evenimentele anului';

  @override
  String get guideEventsText =>
      'Atinge + sus și adaugă zile de naștere, examene sau reînnoiri.';

  @override
  String get guideTodayStepTitle => 'Creează-ți ziua';

  @override
  String guideTodayStepText(String button) {
    return 'Apasă „$button” și aplicația va face planul de azi din tot ce ai configurat.';
  }

  @override
  String get guideTodayTitle => 'Totul e gata!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Acesta este „$tab”: atinge „$button” ca să primești planul de azi. Vei primi un memento când începe fiecare lucru.';
  }

  @override
  String get guideWaiting => 'Adaugă cel puțin unul ca să continui.';

  @override
  String get guideSkipStep => 'Sari peste';

  @override
  String get guideDone => 'Gata';

  @override
  String get guideExit => 'Închide ghidul';

  @override
  String get settingsWakeTime => 'Ora de trezire';

  @override
  String get settingsBedTime => 'Ora de culcare';

  @override
  String get settingsPlanFrom => 'Planifică de la';

  @override
  String get settingsPlanUntil => 'Planifică până la';

  @override
  String get settingsWindowOutsideDay =>
      'Orele planificabile trebuie să fie între ora de trezire și ora de culcare.';

  @override
  String get guideObjectivesWaiting =>
      'Adaugă un obiectiv cu termen și indicator pentru a continua.';

  @override
  String get settingsNotifications => 'Mementouri';

  @override
  String get settingsNotificationsHint =>
      'O notificare când începe fiecare bloc din plan.';

  @override
  String get settingsCalendarSync => 'Sincronizarea calendarelor';

  @override
  String get settingsCalendarSyncHint =>
      'Dezactivată implicit. Folosește calendarele Google, Apple sau Outlook de pe acest telefon.';

  @override
  String get settingsCalendarRead => 'Citește calendarele mele';

  @override
  String get settingsCalendarReadHint =>
      'Planul tău nu se suprapune niciodată cu întâlnirile tale.';

  @override
  String get settingsCalendarWrite => 'Scrie planul într-un calendar DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Ștergi calendarul DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Planul nu mai este scris în el. Ștergi calendarul DuaStella și evenimentele lui de pe acest telefon? Celelalte calendare ale tale nu se modifică.';

  @override
  String get settingsCalendarCleanupKeep => 'Păstrează-l';

  @override
  String get settingsCalendarWriteHint =>
      'Celelalte calendare ale tale nu sunt modificate niciodată.';

  @override
  String get settingsCalendarPick => 'Calendare de verificat';

  @override
  String get settingsCalendarNoAccess =>
      'Nu există acces la calendarele tale. Atinge pentru a-l permite.';

  @override
  String get todayExternalEventLabel => 'Eveniment din calendar';

  @override
  String get blockEventLabel => 'Eveniment';

  @override
  String get todayExternalEventBusy => 'Ocupat';

  @override
  String get settingsCoachMode => 'Antrenor blând';

  @override
  String get settingsCoachModeHint =>
      'Când e greu să începi: o atenționare cu 5 minute înainte de fiecare bloc și un „Încă la asta?” la final.';

  @override
  String get syncKeyTitle => 'Criptarea sincronizării';

  @override
  String get syncKeySignedOut =>
      'Conectează-te ca să configurezi sincronizarea criptată end-to-end între dispozitivele tale.';

  @override
  String get syncKeyNone =>
      'Datele tale sunt criptate pe acest dispozitiv înainte de sincronizare, cu o cheie pe care o au doar dispozitivele tale. Creează cheia pe primul dispozitiv, apoi introdu aceeași cheie pe celelalte.';

  @override
  String get syncKeyCreate => 'Creează cheia';

  @override
  String get syncKeyEnter => 'Am deja o cheie';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Cheie setată pe acest dispozitiv · amprentă $fingerprint. Toate dispozitivele cu aceeași cheie arată aceeași amprentă.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Acest dispozitiv nu a putut salva cheia în siguranță. Introdu-o din nou după repornirea aplicației.';

  @override
  String get syncKeyOffline =>
      'Offline. Cheia rămâne pe acest dispozitiv și este folosită când revii online.';

  @override
  String get syncKeyRemove => 'Elimină cheia de pe acest dispozitiv';

  @override
  String get syncKeyRemoveConfirm =>
      'Sincronizarea se oprește pe acest dispozitiv până când introduci din nou cheia. Datele tale de aici nu sunt șterse.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Acesta este codul tău de recuperare. Notează-l sau păstrează-l într-un manager de parole: vei avea nevoie de el pe celelalte dispozitive și nimeni, nici măcar noi, nu îl poate recupera. Îl poți înlocui cu propria frază de acces de cel puțin $count caractere.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Introdu codul de recuperare sau fraza de acces creată pe primul dispozitiv.';

  @override
  String get syncKeyField => 'Cod de recuperare sau frază de acces';

  @override
  String get syncKeyCopy => 'Copiază';

  @override
  String get syncKeyCopied => 'Copiat';

  @override
  String get syncKeySavedCheck => 'L-am salvat într-un loc sigur';

  @override
  String syncKeyTooShort(Object count) {
    return 'Folosește cel puțin $count caractere.';
  }

  @override
  String get syncKeyDeriving => 'Se creează cheia…';

  @override
  String get syncKeyError => 'Cheia nu a putut fi creată. Încearcă din nou.';

  @override
  String get syncTitle => 'Sincronizare';

  @override
  String get syncSwitchHint =>
      'Criptează planurile, obiectivele, evenimentele și setările pe acest dispozitiv și sincronizează-le cu celelalte dispozitive.';

  @override
  String get syncNever => 'Încă nesincronizat';

  @override
  String syncLastSync(Object time) {
    return 'Ultima sincronizare: $time';
  }

  @override
  String get syncSyncing => 'Se sincronizează…';

  @override
  String get syncNow => 'Sincronizează acum';

  @override
  String syncPending(Object count) {
    return 'Modificări care așteaptă să fie trimise: $count';
  }

  @override
  String get syncSignedOut =>
      'Conectează-te pentru a sincroniza între dispozitive.';

  @override
  String get syncNeedsKey =>
      'Configurează mai jos cheia de sincronizare pentru a începe.';

  @override
  String get syncOffline =>
      'Offline. Modificările sunt salvate pe acest dispozitiv și vor fi trimise când revii online.';

  @override
  String syncWrongKey(Object count) {
    return 'Modificări de pe alt dispozitiv care nu au putut fi decriptate: $count. Verifică dacă toate dispozitivele arată aceeași amprentă a cheii.';
  }

  @override
  String get syncStorageFull =>
      'Spațiul de sincronizare al contului tău este plin.';

  @override
  String get syncServerError =>
      'Sincronizarea a eșuat. Se va reîncerca în curând.';

  @override
  String get privacyHeadline => 'Datele tale rămân ale tale';

  @override
  String get privacyOfflineTitle => 'Funcționează offline';

  @override
  String get privacyOfflineText =>
      'Toată aplicația rulează pe dispozitivul tău. Planifică-ți ziua, editează obiectivele și primește mementouri fără conexiune; modificările se sincronizează când revii online.';

  @override
  String get privacySyncTitle => 'Se sincronizează privat';

  @override
  String get privacySyncText =>
      'Telefonul, computerul și browserul tău au aceleași planuri, criptate end-to-end cu o cheie pe care o au doar dispozitivele tale. Serverul nostru stochează date pe care nu le poate citi.';

  @override
  String get privacyKeyTitle =>
      'Cheia ta de IA nu părăsește niciodată dispozitivul tău';

  @override
  String get privacyKeyText =>
      'Folosește-ți propria cheie de IA: rămâne în stocarea securizată a dispozitivului tău și ajunge doar la furnizorul tău de IA, niciodată la serverul nostru și niciodată în sincronizare.';

  @override
  String get signInTitle => 'Autentifică-te sau creează cont';

  @override
  String get signInAccountIntro =>
      'Crearea contului și autentificarea sunt același pas: prima dată, contul tău este creat. Planurile rămân pe acest telefon.';

  @override
  String get signInWithGoogle => 'Continuă cu Google';

  @override
  String get signInOr => 'sau';

  @override
  String get signInWithEmail => 'Continuă cu e-mail';

  @override
  String get notifChannelName => 'Mementouri pentru plan';

  @override
  String get notifChannelDescription =>
      'O notificare când începe fiecare bloc din planul zilei.';

  @override
  String get notifDefaultTitle => 'E timpul pentru următorul bloc';

  @override
  String notifBody(Object start, Object end) {
    return 'Acum: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Începe în 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Încă lucrezi la asta?';

  @override
  String get notifActionDone => 'Gata';

  @override
  String get notifActionMoveLater => 'Mută mai târziu';

  @override
  String get progressAndDate => 'Progres și dată';

  @override
  String get planLoadError => 'Planul nu s-a putut încărca. Încearcă din nou.';

  @override
  String get pickDay => 'Alege o zi';

  @override
  String get blockStateSaveError =>
      'Starea blocului nu s-a putut salva. Încearcă din nou.';

  @override
  String get indicatorProgressSaveError =>
      'Progresul indicatorului nu s-a putut salva. Încearcă din nou.';

  @override
  String get dataLoadError => 'Datele nu s-au putut încărca. Încearcă din nou.';

  @override
  String get generatePlanToday => 'Generează planul de azi';

  @override
  String generatePlanForDate(Object date) {
    return 'Generează planul pentru $date';
  }

  @override
  String get activationLevel => 'Nivel de activare';

  @override
  String get noWeekTemplate => 'Fără șablon de săptămână';

  @override
  String get restrictionsToday => 'Restricțiile de azi (opțional)';

  @override
  String restrictionsForDate(Object date) {
    return 'Restricții pentru $date (opțional)';
  }

  @override
  String get restrictionsHint =>
      'Ex.: Fără întâlniri înainte de 10… (citit de IA)';

  @override
  String get generatePlan => 'Generează planul';

  @override
  String get startOverTitle => 'O iei de la capăt?';

  @override
  String get startOverBody => 'Planul actual va fi înlocuit.';

  @override
  String get previousDay => 'Ziua anterioară';

  @override
  String get nextDay => 'Ziua următoare';

  @override
  String get noPlanToday => 'Niciun plan pentru azi';

  @override
  String noPlanForDate(Object date) {
    return 'Niciun plan pentru $date';
  }

  @override
  String get noPlanHint =>
      'Generează un plan personalizat\nca să-ți începi ziua.';

  @override
  String get generating => 'Se generează…';

  @override
  String get generateMyPlanToday => 'Generează-mi planul de azi';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generează-mi planul pentru $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Mai sunt $time din plan';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done din $total blocuri',
      one: '$done din $total bloc',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Nu încape azi';

  @override
  String get addError => 'Nu s-a putut adăuga. Încearcă din nou.';

  @override
  String get onlyTodayBlocks => 'Poți bifa doar blocurile de azi.';

  @override
  String get howThisScheduleWasMade => 'Cum a fost făcut acest program';

  @override
  String get adjusting => 'Se ajustează…';

  @override
  String get adjustPlan => 'Ajustează planul';

  @override
  String get adjustHint =>
      'Ex.: Mută sportul după-amiază, adaugă un pui de somn…';

  @override
  String get applyAdjustment => 'Aplică ajustarea';

  @override
  String get startOver => 'Ia-o de la capăt';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Un bloc se suprapunea peste angajamentul fix (\"$description\", $time) și a fost eliminat.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'IA a mutat, scurtat sau eliminat un angajament fix (\"$description\", $time); a fost restaurat automat.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Programul tău e plin azi: găsește timp pentru \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Au fost eliminate $count blocuri care nu erau indicatorii tăi.',
      one:
          'A fost eliminat $count bloc care nu era unul dintre indicatorii tăi.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Nu există nicio cheie API setată pentru $provider. Adaug-o în Setări pentru a genera planuri cu IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'IA a returnat un răspuns într-un format neașteptat. Încearcă din nou.';

  @override
  String errorAiService(Object code) {
    return 'Serviciul IA a returnat o eroare (cod $code). Încearcă din nou peste câteva minute.';
  }

  @override
  String get errorAiUnreadable =>
      'IA a returnat un răspuns care nu a putut fi înțeles. Încearcă din nou.';

  @override
  String get errorAiTimeout =>
      'Cererea către IA a durat prea mult. Încearcă din nou.';

  @override
  String get errorAiConnection =>
      'Nu s-a putut conecta la serviciul IA. Verifică-ți conexiunea la internet și încearcă din nou.';

  @override
  String get errorUnexpected =>
      'A apărut o eroare neașteptată. Încearcă din nou.';

  @override
  String warnActivationRaised(Object level) {
    return 'Nivelul de activare a fost ridicat la \"$level\" din cauza unui eveniment apropiat.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Indicatorii au nevoie azi de $needed min, dar sunt disponibile doar $available min; lipsesc $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Schimbări de context: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Timp activ ($active min) sub minim ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Timp activ ($active min) peste maxim ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Program făcut în aplicație, fără IA: întâi angajamentele fixe și evenimentele; apoi fiecare obiectiv într-un singur bloc continuu, cel mai rămas în urmă primul';

  @override
  String localPlanPeak(Object time) {
    return ', munca mentală în vârful de energie ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' și sportul în scăderea de energie ($time)';
  }

  @override
  String get templateAiButton => 'Scrie programul meu';

  @override
  String get templateAiTitle => 'Descrie programul tău fix';

  @override
  String get templateAiHint =>
      'Ex.: Muncă 8:00–17:00 de luni până vineri, sală marți și joi 19:00–20:30';

  @override
  String get templateAiCreate => 'Creează blocuri';

  @override
  String templateAiAdded(int count) {
    return 'Blocuri adăugate: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Neadăugate din cauza suprapunerii: $count';
  }

  @override
  String get templateAiNone =>
      'Nu am găsit niciun program. Încearcă cu zile și ore.';

  @override
  String get templateAiOrImage =>
      'Sau adaugă o fotografie sau o captură de ecran a programului tău.';

  @override
  String get templateAiGallery => 'Galerie';

  @override
  String get templateAiCamera => 'Cameră';

  @override
  String get templateAiImageAdded => 'Imagine adăugată';

  @override
  String get templateAiImageRemove => 'Elimină imaginea';

  @override
  String get eventsSearchPremiumOnly =>
      'Ai nevoie de Premium pentru a folosi această funcție. Premium găsește evenimente reale în apropiere, legate de obiectivele tale.';

  @override
  String get eventsSearchSeePremium => 'Vezi Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Evenimente pentru obiectivele tale';

  @override
  String get eventsPremiumTeaserText =>
      'Cu Premium afli de toate evenimentele reale legate de obiectivele tale (turnee, schimburi de limbă, curse…) aproape de tine sau online, cu dată și link, și le adaugi în plan cu o singură atingere.';

  @override
  String get aiChoiceTitle => 'Ce IA vrei să folosești?';

  @override
  String get aiChoiceText => 'O poți schimba oricând din Setări → IA.';

  @override
  String get aiModeDuaStella => 'IA DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nimic de configurat: IA rulează pe serverul nostru. Necesită cont și Premium.';

  @override
  String get aiModeOwnKey => 'Cheia mea';

  @override
  String get aiModeOwnKeyText =>
      'Lipește cheia ta Anthropic sau OpenAI. O plătești tu și se păstrează doar pe acest telefon.';

  @override
  String get aiModeLater => 'Mai târziu';

  @override
  String get aiModeLaterText =>
      'Aplicația funcționează fără IA, cu planuri făcute după reguli. Poți schimba asta din Setări → IA.';

  @override
  String get aiKeyCheck => 'Verifică și salvează';

  @override
  String get aiKeyChecking => 'Se verifică…';

  @override
  String get aiKeyValid => 'Cheia funcționează și a fost salvată';

  @override
  String get aiKeyInvalid =>
      'Cheia nu funcționează. Verific-o și încearcă din nou.';

  @override
  String get errorAiOff =>
      'Nicio IA aleasă. Alege una din Setări → IA pentru a folosi asta.';

  @override
  String get errorAiNeedsAccount =>
      'IA DuaStella necesită un cont. Conectează-te din Setări.';

  @override
  String get errorAiNeedsPremium =>
      'IA DuaStella face parte din Premium. Treci la Premium sau folosește-ți cheia din Setări → IA.';

  @override
  String get notNow => 'Nu acum';

  @override
  String get planFree => 'Gratuit';

  @override
  String get planFreeDetail =>
      'Obiective, rutine, date din an, planuri zilnice și mementouri, gratuit pentru totdeauna. Planuri după reguli sau cu propria ta cheie.';

  @override
  String get onboardingAccountRequiredTitle => 'Contul tău';

  @override
  String get onboardingAccountRequiredText =>
      'IA DuaStella rulează pe serverul nostru, deci are nevoie de un cont. Conectează-te cu Google sau cu e-mailul tău.';

  @override
  String get onboardingPlansTitle => 'Alege-ți planul';

  @override
  String get onboardingFreeNeedsPremium =>
      'IA DuaStella necesită Premium. Alege altă opțiune de IA.';

  @override
  String get onboardingSignInTitle => 'Creează-ți contul';

  @override
  String get onboardingSignInText =>
      'Conectează-te ca să începi. Primul tău exemplu cu IA e din partea noastră.';

  @override
  String get demoTitle => 'Care e un obiectiv al tău?';

  @override
  String get demoText =>
      'Orice: mare, mic sau puțin trăsnit. Scrie-l și vezi cum l-ar transforma DuaStella în realitate.';

  @override
  String get demoHint => 'ex. Să vorbesc italiană înainte de vară';

  @override
  String get demoButton => 'Arată-mi';

  @override
  String get demoLoading => 'Îți planific obiectivul…';

  @override
  String demoBy(String date) {
    return 'Până pe $date';
  }

  @override
  String get demoMetricsTitle => 'Indicatori concreți';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · câte $minutes min';
  }

  @override
  String get demoStepsTitle => 'Etape';

  @override
  String get demoSavedForLater =>
      'Când îți configurezi obiectivele, acesta va fi gata de salvat.';

  @override
  String get demoUsed => 'Ți-ai folosit deja exemplul gratuit.';

  @override
  String get demoError =>
      'Nu am putut crea exemplul. Încearcă din nou sau scrie obiectivul altfel.';

  @override
  String get demoSkip => 'Omite';

  @override
  String get starterTitle => 'Începe cu un șablon';

  @override
  String get starterHint =>
      'O atingere și totul e completat. Schimbă ce vrei și salvează.';

  @override
  String get starterHoursApplied => 'Completat. Verifică orele și salvează.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Birou 9–17';

  @override
  String get starterShift => 'Lucru în ture (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Cursuri';

  @override
  String get starterBlockShift => 'Tură';

  @override
  String get starterObjLanguage => 'Să învăț o limbă';

  @override
  String get starterObjRun => 'Să alerg 10 km';

  @override
  String get starterObjExam => 'Să iau un examen';

  @override
  String get starterObjReading => 'Să citesc 6 cărți';

  @override
  String get starterMetricLessons => 'Lecții de limbă';

  @override
  String get starterMetricRuns => 'Alergări de antrenament';

  @override
  String get starterMetricStudy => 'Sesiuni de studiu';

  @override
  String get starterMetricReading => 'Sesiuni de lectură';

  @override
  String get starterUnitLessons => 'lecții';

  @override
  String get starterUnitRuns => 'alergări';

  @override
  String get starterUnitSessions => 'sesiuni';

  @override
  String get starterUnitBooks => 'cărți';

  @override
  String get guideFreeTimeTotal => 'pe săptămână pentru obiectivele tale';

  @override
  String get guideFitTitle => 'Încap obiectivele tale?';

  @override
  String get guideFitFits =>
      'Încap. Planurile vor împărți munca în timpul tău liber.';

  @override
  String get guideFitTight =>
      'E strâns. Se poate, dar cu puțină marjă: fiecare zi pierdută va conta.';

  @override
  String get guideFitNoFit =>
      'Așa nu încap. Amână un termen, scade o țintă sau elimină un obiectiv.';

  @override
  String get guideFitReview => 'Revizuiește obiectivele';

  @override
  String get guideContinueAnyway => 'Continuă oricum';

  @override
  String get demoUnavailable =>
      'Exemplul cu AI nu este disponibil acum. Atinge Omite pentru a continua: îți poți crea obiectivele mai târziu.';

  @override
  String get demoBusy =>
      'AI-ul este ocupat acum. Încearcă din nou peste un minut sau atinge Omite.';

  @override
  String get demoLoadingProfile => 'Îmi imaginez pe cineva care a reușit deja…';

  @override
  String get demoLoadingActions =>
      'Îl transform în acțiuni pe care le poți repeta și măsura…';

  @override
  String get demoLoadingSteps => 'Pun pașii în ordine…';

  @override
  String get introHoursTitle => 'Când începe și când se termină ziua ta?';

  @override
  String get introHoursText =>
      'Atinge pentru a seta când te trezești și când te culci.';

  @override
  String get introHoursAwake => 'treaz în fiecare zi';

  @override
  String get introHoursNote =>
      'Planurile tale încep la 30 de minute după trezire și se termină cu 30 de minute înainte de culcare. Le poți ajusta în Setări.';

  @override
  String get introHoursTooShort =>
      'Lasă cel puțin 2 ore între trezire și culcare.';

  @override
  String get introWeekTitle => 'Cum arată săptămâna ta obișnuită?';

  @override
  String introWeekText(String tab) {
    return 'Alege-o pe cea mai asemănătoare cu a ta. Poți schimba fiecare bloc mai târziu în „$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Ai deja o săptămână fixă. Îi poți ajusta blocurile aici sau mai târziu.';

  @override
  String get introWeekAdjust => 'Ajustează blocurile';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal” are nevoie de aproximativ $time pe săptămână.';
  }

  @override
  String get introGoalFits => 'Încape, cu marjă.';

  @override
  String get introGoalTight =>
      'Încape, dar la limită: fiecare zi pierdută va conta.';

  @override
  String get introGoalNoFit =>
      'Așa nu încape. Când îl salvezi poți amâna termenul sau scădea ținta.';

  @override
  String get aiRecommended => 'Recomandată';

  @override
  String get recapTitle => 'Progresul tău de ieri';

  @override
  String get recapIntro =>
      'Iată ce ai făcut ieri și cât de mult te-a apropiat:';

  @override
  String recapReps(String done, String progress) {
    return '$done ieri · acum $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · obiectiv $goal';
  }

  @override
  String recapCloser(String percent) {
    return 'cu $percent% mai aproape de obiectiv';
  }

  @override
  String recapCloserIndicator(String percent) {
    return 'cu $percent% mai aproape de ținta acestui indicator';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Obiectiv · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Să mergem';

  @override
  String get catchUpTitle => 'Recuperare';

  @override
  String get catchUpIntro =>
      'Cum au mers aceste blocuri din ultimele zile? Progresul tău este corectat înainte de a planifica ziua de azi.';

  @override
  String get catchUpDone => 'Făcut';

  @override
  String get catchUpPart => 'Parțial';

  @override
  String get catchUpSkipped => 'Sărit';

  @override
  String catchUpReps(String count) {
    return '$count repetări planificate';
  }

  @override
  String get catchUpRepsDone => 'Repetări făcute';

  @override
  String get catchUpContinue => 'Planifică azi';

  @override
  String get reviewChip => 'Indicatori îndepliniți · cum a mers?';

  @override
  String get reviewAchievedChip => 'Atins';

  @override
  String get reviewMissedChip => 'Neatins';

  @override
  String get reviewTitle => 'Toți indicatorii îndepliniți 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Ai atins „$goal”?';
  }

  @override
  String get reviewYes => 'Da, l-am atins';

  @override
  String get reviewNo => 'Nu chiar';

  @override
  String get reviewWhatWrong => 'Ce n-a mers?';

  @override
  String get reviewWhatWrongHint =>
      'De ex. am făcut toate lecțiile, dar tot nu pot purta o conversație';

  @override
  String get reviewNewWithAi => 'Obiectiv nou cu IA';

  @override
  String get reviewRetry => 'Încerc din nou singur';

  @override
  String get reviewJustSave => 'Doar salvează';

  @override
  String get reviewCongrats => 'Felicitări! Obiectiv atins.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Obiectivul meu era „$goal”. Am îndeplinit toți indicatorii, dar nu l-am atins. Ce n-a mers: $note. Fă-mi un obiectiv nou care să corecteze asta.';
  }

  @override
  String get getsFasterWithPractice => 'Devine mai rapid cu exercițiul';

  @override
  String get getsFasterWithPracticeHint =>
      'Fiecare repetare durează puțin mai puțin decât cea de dinainte (până la jumătate), deci încap mai multe într-o zi';

  @override
  String get eventsLocationAsk =>
      'Unde căutăm evenimente? Îl folosim doar pentru căutarea evenimentelor; îl poți schimba în Setări.';

  @override
  String get eventsUseMyLocation => 'Folosește locația mea';

  @override
  String get eventsLocationFailed =>
      'Nu am putut afla locația. Scrie orașul tău.';

  @override
  String get eventsSearching =>
      'Căutăm pe web evenimente pentru obiectivele tale… poate dura până la un minut.';

  @override
  String get settingsGroupDay => 'Ziua ta';

  @override
  String get settingsGroupNotifications => 'Notificări';

  @override
  String get settingsGroupCalendar => 'Calendar și evenimente';

  @override
  String get settingsGroupAccount => 'Cont și sincronizare';

  @override
  String get settingsGroupApp => 'Aplicație';

  @override
  String get eventFinderTitle => 'Găsește evenimente';

  @override
  String get eventFinderSearch => 'Caută';

  @override
  String get eventFinderAllGoals => 'Toate obiectivele';

  @override
  String get eventFinderWhen => 'Când';

  @override
  String get eventFinderWhere => 'Unde';

  @override
  String get eventFinderAnyDay => 'Orice zi';

  @override
  String get eventFinderWeekdays => 'Zilele săptămânii';

  @override
  String get eventFinderPeriod => 'Date';

  @override
  String get eventFinderThisWeekend => 'Weekendul acesta';

  @override
  String get eventFinderNext2Weeks => 'Următoarele 2 săptămâni';

  @override
  String get eventFinderThisMonth => 'Luna aceasta';

  @override
  String get eventFinderNext3Months => 'Următoarele 3 luni';

  @override
  String get eventFinderDistance => 'Distanță';

  @override
  String get eventFinderAnyDistance => 'Orice distanță';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Listă';

  @override
  String get eventFinderMap => 'Hartă';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Alege când, unde și ce obiective, apoi atinge Caută.';

  @override
  String get eventFinderNoMatch =>
      'Niciun eveniment nu se potrivește acestor filtre.';

  @override
  String eventFinderAway(int km) {
    return 'La $km km';
  }

  @override
  String get eventFinderApply => 'Aplică';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online sau în afara hărții: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Încă nu există evenimente pentru acest obiectiv. Atinge Caută pentru a găsi.';

  @override
  String get eventFinderSeeAll => 'Vezi tot';

  @override
  String get generateMonth => 'Generează luna';

  @override
  String generateMonthTitle(String month) {
    return 'Planifică $month';
  }

  @override
  String get generateMonthIntro =>
      'Fiecare zi de azi până la sfârșitul lunii este planificată ca o singură zi: orele tale, repetările necesare, evenimentele și săptămâna ta tip. Fiecare zi ține cont de repetările zilelor dinainte.';

  @override
  String get generateMonthKeepExisting => 'Păstrează zilele deja planificate';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planific ziua $done din $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Zile planificate: $count';
  }

  @override
  String get generateMonthNothing =>
      'Fiecare zi din această lună avea deja un plan.';

  @override
  String get settingsWhatsNew => 'Noutăți';

  @override
  String get changelogLoadError =>
      'Noutățile nu au putut fi încărcate. Încearcă din nou.';

  @override
  String get changelogViewOnWebsite => 'Vezi pe site';

  @override
  String get settingsFeedback => 'Trimite feedback / Raportează o problemă';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problemă';

  @override
  String get feedbackMessage => 'Mesaj';

  @override
  String get feedbackMessageRequired => 'Scrie un mesaj.';

  @override
  String get feedbackEmail => 'E-mail pentru răspuns (opțional)';

  @override
  String get feedbackSend => 'Trimite';

  @override
  String get feedbackSent => 'Mulțumim! Mesajul a fost trimis.';

  @override
  String get feedbackSendError =>
      'Mesajul nu a putut fi trimis. Încearcă din nou.';

  @override
  String get feedbackAttachSettings =>
      'Atașează setările planului meu (anonimizate)';

  @override
  String get feedbackAttachedPreview => 'Se trimite împreună cu mesajul:';

  @override
  String get eventAiButton => 'Scrie evenimentul meu';

  @override
  String get eventAiTitle => 'Descrie evenimentul tău';

  @override
  String get eventAiHint =>
      'De ex. Maratonul orașului pe 15 martie la 9:00, am nevoie de o lună de pregătire. Dentist vinerea viitoare la 17:00.';

  @override
  String get eventAiFilled => 'Completat. Verifică și salvează.';

  @override
  String get eventAiNoDate =>
      'Completat, dar nu exista o dată: alege una și salvează.';

  @override
  String get eventAiNone =>
      'Nu s-a găsit niciun eveniment. Încearcă cu un nume și o dată.';

  @override
  String get eventAiManyTitle => 'Adaugi aceste evenimente?';

  @override
  String eventAiAdded(int count) {
    return 'Evenimente adăugate: $count';
  }

  @override
  String get eventAiChooseDate => 'Alege o dată';

  @override
  String get eventAiManual => 'Completează manual';

  @override
  String get eventAiOneTitle => 'Adaugi acest eveniment?';

  @override
  String get eventAiEdit => 'Editează';

  @override
  String get catchUpAllDone => 'Tot făcut';

  @override
  String get catchUpAllSkipped => 'Tot sărit';

  @override
  String get indicatorWhen => 'Când';

  @override
  String get indicatorWhenHint => 'Planul îl pune doar în aceste ore.';

  @override
  String get whenAnyTime => 'Oricând';

  @override
  String get whenMorning => 'Dimineața';

  @override
  String get whenAfternoon => 'După-amiaza';

  @override
  String get whenEvening => 'Seara';

  @override
  String get whenCustom => 'Ore alese';

  @override
  String get indicatorWhenTooShort =>
      'Aceste ore sunt mai scurte decât o repetare.';

  @override
  String get indicatorPriority => 'Prioritate în acest obiectiv';

  @override
  String get indicatorPriorityHint =>
      'Vine înaintea celorlalți indicatori ai obiectivului și folosește primul timpul lui liber. Celelalte obiective nu se schimbă.';

  @override
  String get settingsSameDay => 'Aceeași zi în fiecare zi';

  @override
  String get settingsSameDayHint =>
      'Planurile noi păstrează fiecare indicator la aceeași oră ca în ultima zi asemănătoare. Când unul e gata, îi ia locul altul din același obiectiv.';

  @override
  String get settingsTheme => 'Aspect';

  @override
  String get settingsThemeDark => 'Întunecat';

  @override
  String get settingsThemeLight => 'Luminos';

  @override
  String get settingsContactHint =>
      'Ceva nu merge sau ai o idee? Citesc fiecare mesaj.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Preferi e-mailul? Scrie la $email';
  }

  @override
  String get feedbackSendByEmail => 'Trimite prin e-mail';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nu s-a găsit nicio aplicație de e-mail. Adresa $email a fost copiată.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Arborele obiectivului';

  @override
  String get goalTreeOpen => 'Vezi arborele obiectivului';

  @override
  String get goalTreeOpenHint => 'Încotro te îndrepți și ce ai obținut deja';

  @override
  String get goalTreeStart => 'Început';

  @override
  String get goalTreeReached => 'Atins';

  @override
  String get goalTreeHere => 'Ești aici';

  @override
  String get goalTreeAhead => 'Urmează';

  @override
  String get goalTreeLocked => 'Vine după pasul curent';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done din $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Mai ai $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% din drum';
  }

  @override
  String get goalTreeHint =>
      'Trage pentru a te deplasa, ciupește pentru zoom. Atinge un pas pentru a-l vedea.';

  @override
  String get goalTreeRecenter => 'Mergi unde ești';

  @override
  String get goalTreeShowAll => 'Vezi tot arborele';

  @override
  String get goalTreeNoPath =>
      'Unii indicatori nu au încă un drum, așa că ramura lor arată doar indicatorul.';

  @override
  String get goalTreeNoJoins =>
      'Indicatorii tăi nu se unesc încă, așa că fiecare rădăcină duce direct la obiectiv.';

  @override
  String get goalTreeGenerate => 'Creează drumul';

  @override
  String get goalTreeGenerated => 'Drum creat';

  @override
  String get goalTreeRegenerate => 'Creează din nou drumul';

  @override
  String get goalTreeFixHint => 'Ți se potrivește această parte?';

  @override
  String get goalTreeAlreadyDone => 'Deja făcut';

  @override
  String get goalTreeTooVague => 'Prea vag, împarte-l';

  @override
  String get goalTreeNotForMe => 'Nu e pentru mine, alt mod';

  @override
  String get goalTreeUpdated => 'Arbore actualizat';

  @override
  String get goalTreeRebuildTitle => 'Descompui din nou obiectivul?';

  @override
  String get goalTreeRebuildBody =>
      'IA reface arborele, cât mai simplu, iar părțile lui înlocuiesc indicatorii acestui obiectiv. Progresul înregistrat se pierde.';

  @override
  String get planGoalsChanged =>
      'Obiectivele tale s-au schimbat de când a fost făcut acest plan, așa că unele blocuri sunt pentru pași care nu mai există.';

  @override
  String get planGoalsChangedRemake => 'Refă planul de azi';

  @override
  String indicatorBy(String date) {
    return 'până la $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'În urmă cu $percent%';
  }
}
