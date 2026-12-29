// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Kažkas nepavyko. Bandyk dar kartą.';

  @override
  String get offlineBadge =>
      'Neprisijungta · tavo duomenys išsaugoti šiame įrenginyje';

  @override
  String get activationRecovery => 'Atsigavimo diena';

  @override
  String get activationSoft => 'Ramus tempas';

  @override
  String get activationNormal => 'Įprasta diena';

  @override
  String get activationIntense => 'Intensyvi diena';

  @override
  String get activationSprint => 'Sprinto režimas';

  @override
  String get actionWork => 'Darbas';

  @override
  String get actionMeeting => 'Susitikimas';

  @override
  String get actionExercise => 'Sportas';

  @override
  String get actionMeal => 'Valgis';

  @override
  String get actionLearning => 'Mokymasis';

  @override
  String get actionAdmin => 'Administravimas';

  @override
  String get actionCreative => 'Kūryba';

  @override
  String get actionRest => 'Poilsis';

  @override
  String get actionFree => 'Laisva';

  @override
  String get actionCommute => 'Kelionė';

  @override
  String get actionPersonal => 'Asmeniniai reikalai';

  @override
  String get slotMorning => 'Visą rytą';

  @override
  String get slotAfternoon => 'Visą popietę';

  @override
  String get slotEvening => 'Visą vakarą';

  @override
  String get slotAllDay => 'Visą dieną';

  @override
  String get navToday => 'Šiandien';

  @override
  String get navObjectives => 'Tikslai';

  @override
  String get navEvents => 'Įvykiai';

  @override
  String get navWeek => 'Savaitė';

  @override
  String get navSettings => 'Nustatymai';

  @override
  String get discardChangesTitle => 'Atmesti pakeitimus?';

  @override
  String get discardChangesBody => 'Neišsaugoti pakeitimai bus prarasti.';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get discard => 'Atmesti';

  @override
  String get difficultyEasy => 'Lengva';

  @override
  String get difficultyModerate => 'Vidutiniška';

  @override
  String get difficultyHard => 'Sunku';

  @override
  String get difficultyVeryHard => 'Labai sunku';

  @override
  String get difficultyUnreachable => 'Nepasiekiama';

  @override
  String get difficultyTitle => 'Sudėtingumas';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rodiklių terminas praėjo, o jie nebaigti.',
      few: '$count rodiklių terminas praėjo, o jie nebaigti.',
      one: '$count rodiklio terminas praėjo, o jis nebaigtas.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Iki $date nebeturi laisvo laiko.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Iki $date tau reikia $pct % laisvo laiko: netelpa.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Iki $date išnaudosi $pct % laisvo laiko.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count įvykių iki terminų',
      few: '$count įvykiai iki terminų',
      one: '$count įvykis iki terminų',
      zero: 'Iki terminų įvykių nėra',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count įvykių iki terminų ($time rezervuota)',
      few: '$count įvykiai iki terminų ($time rezervuota)',
      one: '$count įvykis iki terminų ($time rezervuota)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Tau reikia $time per dieną';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Po pastovaus grafiko per dieną turi $time laisvo laiko';
  }

  @override
  String perDay(Object amount) {
    return '$amount/d.';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/d.²';
  }

  @override
  String get ofGoal => 'tikslo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dienų',
      few: '$count dienos',
      one: '$count diena',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Pažangos greitis: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Pažangos pagreitis: $value';
  }

  @override
  String get requiredLabel => 'Reikia:';

  @override
  String get onTrack => 'Pagal planą';

  @override
  String get behind => 'Atsiliekama';

  @override
  String get breakdownTitle => 'Šiandienos planas';

  @override
  String breakdownShort(Object time) {
    return 'Trūksta $time · pirmiausia skubiausi';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Tau reikia $needed iš $free laisvo laiko';
  }

  @override
  String get breakdownStepTime => 'Turimas laikas';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: daugiausia $time aktyviai';
  }

  @override
  String get breakdownStepReps => 'Šiandienos pakartojimai';

  @override
  String get breakdownNothingDue => 'Šiandien nieko';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (liko $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Reikalingas laikas';

  @override
  String breakdownTotal(Object time) {
    return 'Iš viso: $time';
  }

  @override
  String get breakdownStepEvents => 'Įvykiai';

  @override
  String get breakdownNoEvents => 'Šiandien nėra';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervuota';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: be trukmės, laiką randi pats';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pasiruošk: $name (po $count d.)',
      one: 'Pasiruošk: $name (po $count dienos)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Laukiantys veiksmai: $name';
  }

  @override
  String get breakdownStepFixed => 'Pastovus grafikas';

  @override
  String get breakdownNoFixed => 'Be pastovaus grafiko';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'terminas buvo $date';
  }

  @override
  String get breakdownDeadlineToday => 'terminas šiandien';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'iki $date, $count dienų',
      few: 'iki $date, $count dienos',
      one: 'iki $date, $count diena',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Laisva rodikliams';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time įvykiai';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time pastovūs';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Neužtenka laiko: trūksta $time, skubiausi eina pirmi';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Viskas telpa, lieka $time';
  }

  @override
  String get blockMarkDone => 'Pažymėti kaip atliktą';

  @override
  String get blockMoveLater => 'Perkelti vėliau';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Perkelk \"$label\" vėliau';
  }

  @override
  String get blockSkip => 'Praleisti šį bloką';

  @override
  String blockSkipRequest(Object label) {
    return 'Pašalink bloką \"$label\" ir užpildyk tarpą';
  }

  @override
  String get templatesLoadError =>
      'Nepavyko įkelti savaitės šablonų. Bandyk dar kartą.';

  @override
  String get templatesTitle => 'Savaitės šablonas';

  @override
  String get templatesSubtitle => 'Tavo pavyzdinė savaitė';

  @override
  String get templatesNew => 'Naujas savaitės šablonas';

  @override
  String get templatesEmpty => 'Savaitės šablonų nėra.';

  @override
  String get templatesEmptyHint =>
      'Pažymėk savo pastovius įsipareigojimus; dienos planas jų niekada neuždengs.';

  @override
  String get objectivesLoadError => 'Nepavyko įkelti tikslų. Bandyk dar kartą.';

  @override
  String get objectivesCreateWithAi => 'Sukurti su DI';

  @override
  String get objectivesNew => 'Naujas tikslas';

  @override
  String get objectivesEmpty => 'Tikslų dar nėra.';

  @override
  String get objectivesEmptyHint => 'Išsikelk išmatuojamą tikslą su terminu.';

  @override
  String get objectivesWriteSeveralWithAi => 'Parašyti kelis su DI';

  @override
  String get planMonthly => 'Mėnesinis';

  @override
  String get planMonthlyPrice => '4,99 € / mėn.';

  @override
  String get planMonthlyDetail => 'Atšauk bet kada.';

  @override
  String get planYearly => 'Metinis';

  @override
  String get planYearlyPrice => '39,99 € / metai';

  @override
  String get planYearlyDetail => 'Išeina 3,33 € per mėnesį.';

  @override
  String get planYearlyBadge => 'Sutaupyk 33 %';

  @override
  String get planLifetime => 'Visam laikui';

  @override
  String get planLifetimePrice => '99,99 € vienkartinai';

  @override
  String get planLifetimeDetail => 'Vienas mokėjimas, be atnaujinimų.';

  @override
  String get premiumBenefit1 => 'Neriboti dienos planai su DI';

  @override
  String get premiumBenefit2 => 'Pasiūlymai, kai tikslas atsilieka';

  @override
  String get premiumFreePromise =>
      'Visas planavimas ir priminimai lieka nemokami visam laikui. Premium apima tik DuaStella talpinamą DI.';

  @override
  String get premiumActivated => 'Premium aktyvuotas! Ačiū.';

  @override
  String get premiumNoPaymentYet =>
      'Mokėjimas dar nerastas. Jei ką tik sumokėjai, palauk kelias sekundes.';

  @override
  String get premiumCheckFailed =>
      'Nepavyko patikrinti prenumeratos. Patikrink ryšį.';

  @override
  String get premiumCompleteInBrowser =>
      'Užbaik mokėjimą naršyklėje ir grįžk į programėlę, kad jį aktyvuotum.';

  @override
  String get premiumLinkCopied =>
      'Nepavyko atidaryti naršyklės. Mokėjimo nuoroda nukopijuota į iškarpinę.';

  @override
  String get premiumPaymentFailed =>
      'Nepavyko užbaigti mokėjimo. Bandyk dar kartą.';

  @override
  String get premiumPending =>
      'Google Play laukia mokėjimo. Premium įsijungs, kai tik jis bus atliktas.';

  @override
  String get premiumOtherAccount =>
      'Šis pirkinys priklauso kitai DuaStella paskyrai. Prisijunk su ta paskyra, kad juo naudotumeisi.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play šiame įrenginyje nepasiekiamas.';

  @override
  String get premiumManage => 'Tvarkyti';

  @override
  String get premiumActive => 'Premium aktyvus';

  @override
  String get premiumThanks => 'Ačiū, kad remi Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Planas $plan. Ačiū, kad remi Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Paversk savo tikslus kasdieniais pakartojimais.';

  @override
  String get processing => 'Apdorojama…';

  @override
  String get continueLabel => 'Tęsti';

  @override
  String get checking => 'Tikrinama…';

  @override
  String get premiumAlreadyPaid => 'Jau sumokėjau: patikrinti prenumeratą';

  @override
  String get aiModelEmpty => 'Modelis negali būti tuščias.';

  @override
  String get aiSavedMissingKey =>
      'Nustatymai išsaugoti. Norint naudoti DI, dar reikia API rakto.';

  @override
  String get settingsSaved => 'Nustatymai išsaugoti';

  @override
  String get saveError => 'Nepavyko išsaugoti. Bandyk dar kartą.';

  @override
  String get settingsLoadError => 'Nepavyko įkelti nustatymų.';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get aiProviderTitle => 'DI teikėjas';

  @override
  String get saving => 'Saugoma…';

  @override
  String get save => 'Išsaugoti';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API raktas';
  }

  @override
  String get aiModelLabel => 'Modelis';

  @override
  String get settingsWindowError => 'Dienos pabaiga turi būti po jos pradžios.';

  @override
  String get settingsUsableHours => 'Naudojamos valandos';

  @override
  String get settingsDefaultActivation => 'Numatytoji aktyvacija';

  @override
  String get settingsAdvanced => 'Išplėstinės parinktys';

  @override
  String get settingsContextSwitches => 'Konteksto keitimai';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Daugiausia per dieną: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Perėjimo atsarga: $minutes min.';
  }

  @override
  String get settingsEnergy => 'Energija';

  @override
  String get settingsPeakStart => 'Piko pradžia';

  @override
  String get settingsPeakEnd => 'Piko pabaiga';

  @override
  String get settingsValleyStart => 'Nuosmukio pradžia';

  @override
  String get settingsValleyEnd => 'Nuosmukio pabaiga';

  @override
  String get active => 'Aktyvu';

  @override
  String get templateWhatTitle => 'Ką darysi?';

  @override
  String get templateWhatHint => 'pvz., Mokytis egzaminui';

  @override
  String get next => 'Toliau';

  @override
  String get category => 'Kategorija';

  @override
  String get back => 'Atgal';

  @override
  String get templateWhenTitle => 'Kelintą valandą?';

  @override
  String get start => 'Pradžia';

  @override
  String get end => 'Pabaiga';

  @override
  String get endAfterStart => 'Pabaigos laikas turi būti po pradžios';

  @override
  String templateOverlaps(Object days) {
    return 'Persidengia su esamu bloku: $days';
  }

  @override
  String get templateRepeatOn => 'Kartoti:';

  @override
  String get confirm => 'Patvirtinti';

  @override
  String get templateNameRequired => 'Savaitės šablono pavadinimas privalomas.';

  @override
  String get templateDeleteTitle => 'Ištrinti savaitę?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" ir visi jo blokai bus ištrinti visam laikui.';
  }

  @override
  String get delete => 'Ištrinti';

  @override
  String get templateDeleteError =>
      'Nepavyko ištrinti savaitės šablono. Bandyk dar kartą.';

  @override
  String get templateNameHint => 'Savaitės šablono pavadinimas…';

  @override
  String get templateDeleteTooltip => 'Ištrinti savaitės šabloną';

  @override
  String get templateNoBlocks => 'Šią dieną blokų nėra';

  @override
  String get templateNoBlocksHint =>
      'Bakstelėk \"Naujas blokas\", kad pridėtum pastovius įsipareigojimus.';

  @override
  String get templateDeleteBlock => 'Ištrinti bloką';

  @override
  String get templateNewBlock => 'Naujas blokas';

  @override
  String get eventsLoadError => 'Nepavyko įkelti įvykių. Bandyk dar kartą.';

  @override
  String get eventsSubtitle => 'Svarbios metų datos';

  @override
  String get eventsNew => 'Naujas įvykis';

  @override
  String get eventsEmpty => 'Kasmetinių įvykių nėra';

  @override
  String get eventsEmptyHint =>
      'Pridėk gimtadienius, jubiliejus\nir kitas pasikartojančias datas.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasiruošimo dienų',
      few: '$count pasiruošimo dienos',
      one: '$count pasiruošimo diena',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veiksmų',
      few: '$count veiksmai',
      one: '$count veiksmas',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Naujas tolesnis veiksmas';

  @override
  String get description => 'Aprašymas';

  @override
  String get eventPostActionHint => 'pvz., Išsiųsti padėką';

  @override
  String get eventDeadlineHours => 'Terminas (valandos)';

  @override
  String get enterNumberAboveZero => 'Įvesk skaičių, didesnį už 0';

  @override
  String get eventActionType => 'Veiksmo tipas';

  @override
  String get add => 'Pridėti';

  @override
  String get eventDelete => 'Ištrinti įvykį';

  @override
  String deleteConfirmBody(Object name) {
    return 'Ištrinti \"$name\"? To nebus galima atšaukti.';
  }

  @override
  String get remove => 'Ištrinti';

  @override
  String get deleteError => 'Nepavyko ištrinti. Bandyk dar kartą.';

  @override
  String get eventEdit => 'Redaguoti įvykį';

  @override
  String get name => 'Pavadinimas';

  @override
  String get eventNameHint => 'pvz., Metinis susirinkimas';

  @override
  String get requiredField => 'Privaloma';

  @override
  String get eventDate => 'Data';

  @override
  String get eventAnnual => 'Kasmet';

  @override
  String get eventOneOff => 'Tik kartą';

  @override
  String get eventsSearchNow => 'Ieškoti renginių dabar';

  @override
  String eventsSearchDone(int count) {
    return 'Rasti siūlomi renginiai: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Pirmiausia pridėkite tikslą, kad galėtumėte ieškoti susijusių renginių.';

  @override
  String get eventsSearchLimit =>
      'Pasiekėte renginių paieškų limitą. Bandykite vėliau.';

  @override
  String get settingsEventLocation => 'Renginių vieta';

  @override
  String get settingsCity => 'Miestas';

  @override
  String get settingsCityHint => 'pvz., Vilnius';

  @override
  String get settingsOnlineOnly => 'Tik internetiniai renginiai';

  @override
  String get eventsSearchError =>
      'Nepavyko ieškoti renginių. Bandykite dar kartą.';

  @override
  String get eventsSuggested => 'Siūlomi';

  @override
  String get eventsSuggestedAdd => 'Pridėti';

  @override
  String get eventsSuggestedAdded => 'Renginys pridėtas prie jūsų renginių';

  @override
  String get eventsSuggestedAddError => 'Nepavyko pridėti renginio.';

  @override
  String get eventsSuggestedOpenLink => 'Atidaryti nuorodą';

  @override
  String get eventsSuggestedOpenError => 'Nepavyko atidaryti nuorodos.';

  @override
  String get eventSlot => 'Dienos dalis';

  @override
  String get eventSlotHelper => 'Plane užblokuoja šią dienos dalį.';

  @override
  String get eventNoSlot => 'Be dienos dalies';

  @override
  String get duration => 'Trukmė';

  @override
  String get eventDurationHelper =>
      'Šis laikas rezervuojamas dienos plane. Be trukmės: laiką randi pats.';

  @override
  String get noDuration => 'Be trukmės';

  @override
  String get eventDurationCustom => 'Kita…';

  @override
  String get durationHoursLabel => 'Valandos';

  @override
  String get durationMinutesLabel => 'Minutės';

  @override
  String get eventDurationInvalid => 'Įveskite trukmę nuo 1 min iki 24 val.';

  @override
  String get eventPrepDaysLabel => 'Pasiruošimo dienos';

  @override
  String get enterNumberAtLeastZero => 'Įvesk skaičių ≥ 0';

  @override
  String get moreOptions => 'Daugiau parinkčių';

  @override
  String get goalColor => 'Tikslo spalva';

  @override
  String get eventMinActivation => 'Mažiausias aktyvacijos lygis';

  @override
  String get eventNoMinimum => 'Be minimumo';

  @override
  String get notes => 'Pastabos';

  @override
  String get eventPostActions => 'Tolesni veiksmai';

  @override
  String eventHoursAfter(Object hours) {
    return 'Po $hours val.';
  }

  @override
  String get eventDeletePostAction => 'Ištrinti tolesnį veiksmą';

  @override
  String get eventAddPostAction => 'Pridėti tolesnį veiksmą';

  @override
  String get upcomingLoadError =>
      'Nepavyko įkelti artimiausių mėnesių. Bandyk dar kartą.';

  @override
  String get upcomingTitle => 'Artimiausi mėnesiai';

  @override
  String get upcomingLegendEvent => 'Įvykis';

  @override
  String get upcomingLegendPlan => 'Išsaugotas planas';

  @override
  String get upcomingLegendFinish => 'Rodiklis įvykdytas';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Pakartojimus baigia $date';
  }

  @override
  String get upcomingNoEvents => 'Šį mėnesį įvykių nėra';

  @override
  String get builderNoneFound =>
      'Tekste neradau tikslų. Pabandyk apie kiekvieną papasakoti šiek tiek daugiau.';

  @override
  String get builderIntro =>
      'Surašyk savo tikslus, kaip ateina į galvą: po vieną eilutėje arba visus kartu. DI sukurs kiekvieną su jo rodikliais.';

  @override
  String get builderHint =>
      'Numesti 5 kg iki vasaros\nPerskaityti 12 knygų šiais metais\nIšmokti plaukti kraulu';

  @override
  String get builderCreating => 'Kuriama…';

  @override
  String get builderCreate => 'Sukurti tikslus';

  @override
  String get builderReviewIntro =>
      'Pašalink tuos, kurių nenori. Kiekvieną galėsi redaguoti vėliau.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sukurti $count tikslų',
      few: 'Sukurti $count tikslus',
      one: 'Sukurti $count tikslą',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Rašyti iš naujo';

  @override
  String get builderRemove => 'Pašalinti tikslą';

  @override
  String untilDate(Object date) {
    return 'iki $date';
  }

  @override
  String get stepByStep => 'Žingsnis po žingsnio';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Terminas praėjo — \"$name\": dar trūksta $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return '\"$name\": tau reikia $amount/d., kad spėtum laiku.';
  }

  @override
  String get reloadError => 'Nepavyko įkelti iš naujo. Bandyk dar kartą.';

  @override
  String get valueLogged => 'Reikšmė užregistruota';

  @override
  String get invalidNumber => 'Netinkamas skaičius';

  @override
  String get indicatorUpdated => 'Rodiklis atnaujintas';

  @override
  String get objectiveDelete => 'Ištrinti tikslą';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Ištrinti \"$name\", jo rodiklius ir visą istoriją?';
  }

  @override
  String get objectiveEdit => 'Redaguoti tikslą';

  @override
  String get logProgress => 'Registruoti pažangą';

  @override
  String get value => 'Reikšmė';

  @override
  String get enterValue => 'Įvesk reikšmę';

  @override
  String get noteOptional => 'Pastaba (nebūtina)';

  @override
  String get indicators => 'Rodikliai';

  @override
  String stepNumber(Object number) {
    return '$number žingsnis';
  }

  @override
  String get currentLabel => 'Dabar:';

  @override
  String get history => 'Istorija';

  @override
  String get noEntriesYet => 'Įrašų dar nėra';

  @override
  String get currentValue => 'Dabartinė reikšmė';

  @override
  String afterStep(Object name) {
    return 'Po: $name';
  }

  @override
  String get completed => 'Įvykdyta';

  @override
  String get currentStep => 'Dabartinis žingsnis';

  @override
  String otherwiseDelays(Object name) {
    return 'Kitaip vėluos \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Rodiklio terminas negali būti vėlesnis nei tikslo';

  @override
  String get addAtLeastOneIndicator =>
      'Kad išsaugotum tikslą, pridėk bent vieną rodiklį';

  @override
  String get duplicateIndicatorNames =>
      'Kai kurie rodikliai turi tą patį pavadinimą';

  @override
  String get fillBeforeGenerating =>
      'Prieš generuodamas užpildyk pavadinimą, vienetą ir tikslinę reikšmę.';

  @override
  String get goalMustBeNumber =>
      'Tikslinė reikšmė turi būti tinkamas skaičius.';

  @override
  String get replaceIndicatorsTitle => 'Pakeisti rodiklius?';

  @override
  String get replaceIndicatorsBody =>
      'Dabartiniai rodikliai bus pakeisti DI pasiūlytais.';

  @override
  String get replace => 'Pakeisti';

  @override
  String get theGoal => 'Tikslas';

  @override
  String get objectiveNameHint => 'Pilvo presas, 50 000 €, Partneris…';

  @override
  String get objectiveDescriptionHint => 'Ką šis tikslas pakeis tavo gyvenime?';

  @override
  String get unit => 'Vienetas';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Tikslinė reikšmė';

  @override
  String get mustBeAboveZero => 'Turi būti didesnis už 0';

  @override
  String get deadline => 'Terminas';

  @override
  String get initialValue => 'Pradinė reikšmė';

  @override
  String get initialValueHint => 'Nebūtina — užregistruok pradinį tašką dabar.';

  @override
  String get ai => 'DI';

  @override
  String get indicatorsHint =>
      'Veiksmai, dėl kurių tikslo pasiekimas tampa neišvengiamas.';

  @override
  String get noIndicatorsWarning =>
      'Rodiklių nėra — planas nežinos, ką suplanuoti.';

  @override
  String get stepByStepHint =>
      'Vienas po kito, šia tvarka: kitas prasideda, kai baigiasi ankstesnis.';

  @override
  String get saveChanges => 'Išsaugoti pakeitimus';

  @override
  String get createGoal => 'Sukurti tikslą';

  @override
  String indicatorNumber(Object number) {
    return '$number rodiklis';
  }

  @override
  String get moveStepUp => 'Perkelti žingsnį aukštyn';

  @override
  String get moveStepDown => 'Perkelti žingsnį žemyn';

  @override
  String get deleteIndicator => 'Ištrinti rodiklį';

  @override
  String get indicatorNameHint => '10 000 šachmatų uždavinių';

  @override
  String get actionDescription => 'Veiksmo aprašymas';

  @override
  String get actionDescriptionHint => 'Spręsti taktikos uždavinius Lichess';

  @override
  String get indicatorUnitHint => 'uždaviniai, knygos…';

  @override
  String get total => 'Iš viso';

  @override
  String get invalid => 'Netinkama';

  @override
  String get current => 'Dabar';

  @override
  String get minutesPerUnit => 'Minutės vienetui';

  @override
  String get minutesPerUnitHint => 'pvz., 3 min. uždaviniui';

  @override
  String get indicatorDeadline => 'Rodiklio terminas';

  @override
  String get oncePerDay => 'Kartą per dieną';

  @override
  String get oncePerDayHint =>
      'Daugiausia vienas pakartojimas per dieną, kasdieniams įpročiams, pvz., išgerti 2 l vandens';

  @override
  String get onboardingSkip => 'Praleisti';

  @override
  String get onboardingNext => 'Toliau';

  @override
  String get onboardingWelcomeTitle => 'Sveiki atvykę į Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Rodyti įvadą';

  @override
  String get accountTitle => 'Paskyra';

  @override
  String get accountSignedOut =>
      'Nebūtina. Reikia Premium, kad veiktų visuose tavo įrenginiuose.';

  @override
  String get accountSignIn => 'Prisijungti';

  @override
  String get accountSignOut => 'Atsijungti';

  @override
  String get accountDelete => 'Ištrinti paskyrą';

  @override
  String get accountDeleteConfirm =>
      'Ištrinti paskyrą? Aktyvi Premium prenumerata bus atšaukta, o paskyra pašalinta iš serverio. Tavo planai liks šiame įrenginyje.';

  @override
  String get accountDeleted => 'Paskyra ištrinta.';

  @override
  String get accountDeleteError =>
      'Nepavyko ištrinti paskyros. Bandyk dar kartą.';

  @override
  String accountSignedInAs(Object email) {
    return 'Prisijungta kaip $email';
  }

  @override
  String get signInIntro =>
      'Prisijunk el. paštu ir slaptažodžiu. Esi naujas? Pasirink bent 8 simbolių slaptažodį ir susikurk paskyrą.';

  @override
  String get signInEmail => 'El. paštas';

  @override
  String get signInSendCode => 'Siųsti kodą';

  @override
  String signInCodeSent(Object email) {
    return 'Išsiuntėme 6 skaitmenų kodą adresu $email. Įvesk jį žemiau.';
  }

  @override
  String get signInCode => '6 skaitmenų kodas';

  @override
  String get signInResend => 'Siųsti naują kodą';

  @override
  String get signInChangeEmail => 'Naudoti kitą el. paštą';

  @override
  String get signInErrorEmail => 'Įvesk tinkamą el. paštą.';

  @override
  String get signInErrorCode => 'Kodas neteisingas arba nebegalioja.';

  @override
  String get signInErrorTooSoon => 'Palauk minutę prieš prašydamas kito kodo.';

  @override
  String get signInErrorTooMany =>
      'Per daug bandymų. Vėliau paprašyk naujo kodo.';

  @override
  String get signInErrorUnavailable =>
      'Prisijungti šiuo metu negalima. Bandyk vėliau.';

  @override
  String get signInErrorNetwork =>
      'Nepavyko pasiekti serverio. Patikrink ryšį.';

  @override
  String get signInPassword => 'Slaptažodis';

  @override
  String get signInCreateAccount => 'Sukurti paskyrą';

  @override
  String get signInUseCode => 'Verčiau atsiųsk kodą el. paštu';

  @override
  String get signInErrorPassword => 'Neteisingas el. paštas arba slaptažodis.';

  @override
  String get signInErrorPasswordLength =>
      'Slaptažodį turi sudaryti bent 8 simboliai.';

  @override
  String get signInErrorExists =>
      'Paskyra su šiuo el. paštu jau yra. Prisijunk jos slaptažodžiu.';

  @override
  String get premiumSignInNeeded =>
      'Prisijunk, kad naudotum Premium: jis lieka tavo paskyroje, visuose tavo įrenginiuose.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella sudėlioja jūsų dieną pagal jūsų tikslus, datas, rutiną ir energiją. Planams kurti ji naudoja DI.';

  @override
  String get howtoWelcomeText =>
      'Štai kaip ja naudotis, 3 greitais žingsniais: užrašyk savo tikslus, įrašyk savo pastovią savaitę ir pridėk metų įvykius. Tada programėlė suplanuos kiekvieną tavo dieną.';

  @override
  String get howtoObjectivesTitle => '1. Užrašyk savo tikslus';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Skiltyje „$tab“ užrašai, ką nori pasiekti ir iki kada, pvz., „perskaityti 12 knygų iki gruodžio“. Programėlė apskaičiuoja, kiek daryti kasdien.';
  }

  @override
  String get howtoWeekTitle => '2. Įrašyk pastovią savaitę';

  @override
  String howtoWeekText(Object tab) {
    return 'Skiltyje „$tab“ įrašai savo pastovią savaitę: darbas, paskaitos, sporto salė, šeima… Kiekvienas dienos planas paiso tų valandų.';
  }

  @override
  String get howtoEventsTitle => '3. Pridėk metų įvykius';

  @override
  String howtoEventsText(Object tab) {
    return 'Skiltyje „$tab“ pridedi gimtadienius, egzaminus ar atnaujinimus. Programėlė tave paruošia iš anksto ir primena, kas bus po to.';
  }

  @override
  String get howtoTodayTitle => 'Tavo planas kasdien';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Skiltyje „$tab“ gauni dienos planą: paliesk „$button“, pažymėk kiekvieną atliktą bloką ir koreguok, kai planai keičiasi.';
  }

  @override
  String get howtoNotifTitle => 'Priminimai';

  @override
  String get howtoNotifText =>
      'Leisk pranešimus, ir programėlė praneš, kai prasidės kiekvienas tavo plano blokas.';

  @override
  String get howtoNotifAllow => 'Leisti pranešimus';

  @override
  String get howtoNotifAllowed => 'Pranešimai leidžiami.';

  @override
  String get howtoNotifLater =>
      'Priminimus galėsi įjungti vėliau nustatymuose.';

  @override
  String get howtoAccountTitle => 'Tavo paskyra (nebūtina)';

  @override
  String get howtoAccountText =>
      'Programėle gali naudotis be paskyros. Premium (DI planams ir tikriems renginiams tavo tikslams) susikurk nemokamą paskyrą su „Google“ arba el. paštu.';

  @override
  String get howtoStartSetup => 'Pradėti sąranką';

  @override
  String guideStepOf(int n, int total) {
    return '$n žingsnis iš $total';
  }

  @override
  String get guideObjectivesTitle => 'Čia užrašyk savo tikslus';

  @override
  String get guideObjectivesText =>
      'Paliesk + viršuje ir užrašyk, ką nori pasiekti ir iki kada.';

  @override
  String get guideEventsTitle => 'Čia pridėk metų įvykius';

  @override
  String get guideEventsText =>
      'Paliesk + viršuje ir pridėk gimtadienius, egzaminus ar atnaujinimus.';

  @override
  String get guideTodayStepTitle => 'Susikurk savo dieną';

  @override
  String guideTodayStepText(String button) {
    return 'Bakstelėk „$button“, ir programėlė sudarys šiandienos planą iš visko, ką nustatei.';
  }

  @override
  String get guideTodayTitle => 'Viskas paruošta!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Tai skiltis „$tab“: paliesk „$button“ ir gausi šiandienos planą. Gausi priminimą, kai kas nors prasidės.';
  }

  @override
  String get guideWaiting => 'Norėdamas tęsti, pridėk bent vieną.';

  @override
  String get guideSkipStep => 'Praleisti';

  @override
  String get guideDone => 'Atlikta';

  @override
  String get guideExit => 'Uždaryti vedlį';

  @override
  String get settingsWakeTime => 'Kėlimosi laikas';

  @override
  String get settingsBedTime => 'Miego laikas';

  @override
  String get settingsPlanFrom => 'Planuoti nuo';

  @override
  String get settingsPlanUntil => 'Planuoti iki';

  @override
  String get settingsWindowOutsideDay =>
      'Planuojamos valandos turi būti tarp kėlimosi ir miego laiko.';

  @override
  String get guideObjectivesWaiting =>
      'Norėdami tęsti, pridėkite tikslą su terminu ir rodikliu.';

  @override
  String get settingsNotifications => 'Priminimai';

  @override
  String get settingsNotificationsHint =>
      'Pranešimas, kai prasideda kiekvienas tavo plano blokas.';

  @override
  String get settingsCalendarSync => 'Kalendorių sinchronizavimas';

  @override
  String get settingsCalendarSyncHint =>
      'Pagal numatytuosius nustatymus išjungta. Naudoja šio telefono Google, Apple arba Outlook kalendorius.';

  @override
  String get settingsCalendarRead => 'Skaityti mano kalendorius';

  @override
  String get settingsCalendarReadHint =>
      'Tavo planas niekada nesutampa su tavo susitikimais.';

  @override
  String get settingsCalendarWrite => 'Rašyti planą į DuaStella kalendorių';

  @override
  String get settingsCalendarCleanupTitle => 'Ištrinti DuaStella kalendorių?';

  @override
  String get settingsCalendarCleanupBody =>
      'Planas į jį nebėra rašomas. Ištrinti DuaStella kalendorių ir jo įvykius iš šio telefono? Kiti tavo kalendoriai nekeičiami.';

  @override
  String get settingsCalendarCleanupKeep => 'Palikti';

  @override
  String get settingsCalendarWriteHint =>
      'Kiti tavo kalendoriai niekada nekeičiami.';

  @override
  String get settingsCalendarPick => 'Tikrinami kalendoriai';

  @override
  String get settingsCalendarNoAccess =>
      'Nėra prieigos prie tavo kalendorių. Bakstelėk, kad leistum.';

  @override
  String get todayExternalEventLabel => 'Kalendoriaus įvykis';

  @override
  String get blockEventLabel => 'Įvykis';

  @override
  String get todayExternalEventBusy => 'Užimta';

  @override
  String get settingsCoachMode => 'Švelnus treneris';

  @override
  String get settingsCoachModeHint =>
      'Kai sunku pradėti: priminimas 5 minutės prieš kiekvieną bloką ir „Vis dar užsiėmęs?“, kai jis baigiasi.';

  @override
  String get syncKeyTitle => 'Sinchronizavimo šifravimas';

  @override
  String get syncKeySignedOut =>
      'Prisijunk, kad nustatytum visapusiškai šifruotą sinchronizavimą tarp savo įrenginių.';

  @override
  String get syncKeyNone =>
      'Tavo duomenys šiame įrenginyje užšifruojami prieš sinchronizuojant, raktu, kurį turi tik tavo įrenginiai. Sukurk raktą pirmajame įrenginyje, tada įvesk tą patį kituose.';

  @override
  String get syncKeyCreate => 'Sukurti raktą';

  @override
  String get syncKeyEnter => 'Jau turiu raktą';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Raktas nustatytas šiame įrenginyje · kontrolinis kodas $fingerprint. Visi įrenginiai su tuo pačiu raktu rodo tą patį kontrolinį kodą.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Šis įrenginys negalėjo saugiai išsaugoti rakto. Įvesk jį dar kartą iš naujo paleidęs programėlę.';

  @override
  String get syncKeyOffline =>
      'Neprisijungta. Raktas lieka šiame įrenginyje ir bus naudojamas, kai vėl būsi prisijungęs.';

  @override
  String get syncKeyRemove => 'Pašalinti raktą iš šio įrenginio';

  @override
  String get syncKeyRemoveConfirm =>
      'Sinchronizavimas šiame įrenginyje sustoja, kol vėl įvesi raktą. Tavo duomenys čia neištrinami.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Tai tavo atkūrimo kodas. Užsirašyk jį arba laikyk slaptažodžių tvarkyklėje: jo reikės kituose tavo įrenginiuose, ir niekas, net mes, negali jo atkurti. Gali jį pakeisti savo slaptafraze, turinčia bent $count simbolių.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Įvesk atkūrimo kodą arba slaptafrazę, kurią sukūrei pirmajame įrenginyje.';

  @override
  String get syncKeyField => 'Atkūrimo kodas arba slaptafrazė';

  @override
  String get syncKeyCopy => 'Kopijuoti';

  @override
  String get syncKeyCopied => 'Nukopijuota';

  @override
  String get syncKeySavedCheck => 'Išsaugojau jį saugioje vietoje';

  @override
  String syncKeyTooShort(Object count) {
    return 'Naudok bent $count simbolių.';
  }

  @override
  String get syncKeyDeriving => 'Kuriamas raktas…';

  @override
  String get syncKeyError => 'Nepavyko sukurti rakto. Bandyk dar kartą.';

  @override
  String get syncTitle => 'Sinchronizavimas';

  @override
  String get syncSwitchHint =>
      'Šifruok savo planus, tikslus, įvykius ir nustatymus šiame įrenginyje ir sinchronizuok juos su kitais savo įrenginiais.';

  @override
  String get syncNever => 'Dar nesinchronizuota';

  @override
  String syncLastSync(Object time) {
    return 'Paskutinį kartą sinchronizuota: $time';
  }

  @override
  String get syncSyncing => 'Sinchronizuojama…';

  @override
  String get syncNow => 'Sinchronizuoti dabar';

  @override
  String syncPending(Object count) {
    return 'Išsiųsti laukiantys pakeitimai: $count';
  }

  @override
  String get syncSignedOut =>
      'Prisijunk, kad galėtum sinchronizuoti savo įrenginius.';

  @override
  String get syncNeedsKey =>
      'Kad pradėtum, žemiau nustatyk sinchronizavimo raktą.';

  @override
  String get syncOffline =>
      'Neprisijungta. Pakeitimai išsaugoti šiame įrenginyje ir bus išsiųsti, kai vėl prisijungsi.';

  @override
  String syncWrongKey(Object count) {
    return 'Pakeitimai iš kito įrenginio, kurių nepavyko iššifruoti: $count. Patikrink, ar visi įrenginiai rodo tą patį rakto kontrolinį kodą.';
  }

  @override
  String get syncStorageFull => 'Tavo paskyros sinchronizavimo saugykla pilna.';

  @override
  String get syncServerError =>
      'Sinchronizuoti nepavyko. Netrukus bus bandoma dar kartą.';

  @override
  String get privacyHeadline => 'Tavo duomenys priklauso tau';

  @override
  String get privacyOfflineTitle => 'Veikia be interneto';

  @override
  String get privacyOfflineText =>
      'Visa programėlė veikia tavo įrenginyje. Planuok dieną, redaguok tikslus ir gauk priminimus be ryšio; pakeitimai sinchronizuojami, kai vėl prisijungi.';

  @override
  String get privacySyncTitle => 'Sinchronizuoja privačiai';

  @override
  String get privacySyncText =>
      'Telefonas, kompiuteris ir naršyklė dalijasi tais pačiais planais, užšifruotais nuo galo iki galo raktu, kurį turi tik tavo įrenginiai. Mūsų serveris saugo duomenis, kurių negali perskaityti.';

  @override
  String get privacyKeyTitle =>
      'Tavo DI raktas niekada nepalieka tavo įrenginio';

  @override
  String get privacyKeyText =>
      'Naudok savo DI raktą: jis lieka saugioje tavo įrenginio saugykloje ir siunčiamas tik tavo DI paslaugų teikėjui, niekada mūsų serveriui ir niekada į sinchronizavimą.';

  @override
  String get signInTitle => 'Prisijungti arba sukurti paskyrą';

  @override
  String get signInAccountIntro =>
      'Paskyros sukūrimas ir prisijungimas yra tas pats žingsnis: pirmą kartą sukuriama tavo paskyra. Tavo planai lieka šiame telefone.';

  @override
  String get signInWithGoogle => 'Tęsti su „Google“';

  @override
  String get signInOr => 'arba';

  @override
  String get signInWithEmail => 'Tęsti su el. paštu';

  @override
  String get notifChannelName => 'Plano priminimai';

  @override
  String get notifChannelDescription =>
      'Pranešimas, kai prasideda kiekvienas tavo dienos plano blokas.';

  @override
  String get notifDefaultTitle => 'Laikas kitam blokui';

  @override
  String notifBody(Object start, Object end) {
    return 'Dabar: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Prasideda po 5 min.: $task';
  }

  @override
  String get notifStillOnItTitle => 'Vis dar dirbi?';

  @override
  String get notifActionDone => 'Atlikta';

  @override
  String get notifActionMoveLater => 'Perkelti vėliau';

  @override
  String get progressAndDate => 'Pažanga ir data';

  @override
  String get planLoadError => 'Nepavyko įkelti plano. Bandyk dar kartą.';

  @override
  String get pickDay => 'Pasirink dieną';

  @override
  String get blockStateSaveError =>
      'Nepavyko išsaugoti bloko būsenos. Bandyk dar kartą.';

  @override
  String get indicatorProgressSaveError =>
      'Nepavyko išsaugoti rodiklio pažangos. Bandyk dar kartą.';

  @override
  String get dataLoadError => 'Nepavyko įkelti duomenų. Bandyk dar kartą.';

  @override
  String get generatePlanToday => 'Generuoti šiandienos planą';

  @override
  String generatePlanForDate(Object date) {
    return 'Generuoti planą: $date';
  }

  @override
  String get activationLevel => 'Aktyvacijos lygis';

  @override
  String get noWeekTemplate => 'Be savaitės šablono';

  @override
  String get restrictionsToday => 'Šiandienos apribojimai (nebūtina)';

  @override
  String restrictionsForDate(Object date) {
    return 'Apribojimai: $date (nebūtina)';
  }

  @override
  String get restrictionsHint => 'Pvz.: Jokių susitikimų iki 10… (skaito DI)';

  @override
  String get generatePlan => 'Generuoti planą';

  @override
  String get startOverTitle => 'Pradėti iš naujo?';

  @override
  String get startOverBody => 'Dabartinis planas bus pakeistas.';

  @override
  String get previousDay => 'Ankstesnė diena';

  @override
  String get nextDay => 'Kita diena';

  @override
  String get noPlanToday => 'Šiandienai plano nėra';

  @override
  String noPlanForDate(Object date) {
    return 'Plano nėra: $date';
  }

  @override
  String get noPlanHint => 'Sugeneruok asmeninį planą\nir pradėk savo dieną.';

  @override
  String get generating => 'Generuojama…';

  @override
  String get generateMyPlanToday => 'Generuoti mano šiandienos planą';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generuoti mano planą: $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Plano liko $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done iš $total blokų',
      one: '$done iš $total bloko',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Šiandien netelpa';

  @override
  String get addError => 'Nepavyko pridėti. Bandyk dar kartą.';

  @override
  String get onlyTodayBlocks => 'Pažymėti gali tik šiandienos blokus.';

  @override
  String get howThisScheduleWasMade => 'Kaip sudarytas šis grafikas';

  @override
  String get adjusting => 'Koreguojama…';

  @override
  String get adjustPlan => 'Koreguoti planą';

  @override
  String get adjustHint => 'Pvz.: Perkelk sportą į popietę, pridėk pogulį…';

  @override
  String get applyAdjustment => 'Taikyti pakeitimą';

  @override
  String get startOver => 'Pradėti iš naujo';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blokas persidengė su pastoviu įsipareigojimu (\"$description\", $time) ir buvo pašalintas.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'DI perkėlė, sutrumpino arba pašalino pastovų įsipareigojimą (\"$description\", $time); jis atkurtas automatiškai.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tavo grafikas šiandien pilnas: rask laiko \"$name\" ($minutes min.).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pašalinta $count blokų, kurie nebuvo tavo rodikliai.',
      few: 'Pašalinti $count blokai, kurie nebuvo tavo rodikliai.',
      one: 'Pašalintas $count blokas, kuris nebuvo tavo rodiklis.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return '$provider API raktas nenustatytas. Pridėk jį Nustatymuose, kad galėtum generuoti planus su DI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'DI grąžino netikėto formato atsakymą. Bandyk dar kartą.';

  @override
  String errorAiService(Object code) {
    return 'DI paslauga grąžino klaidą (kodas $code). Bandyk dar kartą po kelių minučių.';
  }

  @override
  String get errorAiUnreadable =>
      'DI grąžino atsakymą, kurio nepavyko suprasti. Bandyk dar kartą.';

  @override
  String get errorAiTimeout => 'DI užklausa truko per ilgai. Bandyk dar kartą.';

  @override
  String get errorAiConnection =>
      'Nepavyko prisijungti prie DI paslaugos. Patikrink interneto ryšį ir bandyk dar kartą.';

  @override
  String get errorUnexpected => 'Įvyko netikėta klaida. Bandyk dar kartą.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktyvacijos lygis padidintas iki \"$level\" dėl artėjančio įvykio.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Rodikliams šiandien reikia $needed min., bet turima tik $available min.; trūksta $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Konteksto keitimai: $count (daugiausia $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktyvus laikas ($active min.) mažesnis už minimumą ($min min.).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktyvus laikas ($active min.) didesnis už maksimumą ($max min.).';
  }

  @override
  String get localPlanReasoning =>
      'Grafikas sudarytas programėlėje, be DI: pirmiausia pastovūs įsipareigojimai ir įvykiai; tada kiekvienas tikslas viename ištisiniame bloke, labiausiai atsiliekantis pirmas';

  @override
  String localPlanPeak(Object time) {
    return ', protinis darbas energijos piko metu ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' ir sportas energijos nuosmukio metu ($time)';
  }

  @override
  String get templateAiButton => 'Parašyk mano tvarkaraštį';

  @override
  String get templateAiTitle => 'Aprašyk savo pastovų tvarkaraštį';

  @override
  String get templateAiHint =>
      'Pvz.: Darbas 8:00–17:00 nuo pirmadienio iki penktadienio, sporto salė antradienį ir ketvirtadienį 19:00–20:30';

  @override
  String get templateAiCreate => 'Kurti blokus';

  @override
  String templateAiAdded(int count) {
    return 'Pridėta blokų: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nepridėta, nes persidengia: $count';
  }

  @override
  String get templateAiNone =>
      'Tvarkaraščio nerasta. Pabandyk nurodyti dienas ir laikus.';

  @override
  String get templateAiOrImage =>
      'Arba pridėk savo tvarkaraščio nuotrauką ar ekrano kopiją.';

  @override
  String get templateAiGallery => 'Galerija';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Vaizdas pridėtas';

  @override
  String get templateAiImageRemove => 'Pašalinti vaizdą';

  @override
  String get eventsSearchPremiumOnly =>
      'Šiai funkcijai reikia Premium. Premium suranda tikrus renginius šalia tavęs, susijusius su tavo tikslais.';

  @override
  String get eventsSearchSeePremium => 'Peržiūrėti Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Renginiai tavo tikslams';

  @override
  String get eventsPremiumTeaserText =>
      'Su Premium sužinai apie visus tikrus renginius, susijusius su tavo tikslais (turnyrus, kalbų mainus, bėgimus…), šalia tavęs ar internete, su data ir nuoroda, ir vienu bakstelėjimu pridedi juos prie plano.';

  @override
  String get aiChoiceTitle => 'Kurį DI norite naudoti?';

  @override
  String get aiChoiceText => 'Bet kada galite pakeisti: Nustatymai → DI.';

  @override
  String get aiModeDuaStella => 'DuaStella DI';

  @override
  String get aiModeDuaStellaText =>
      'Nieko nereikia nustatyti: DI veikia mūsų serveryje. Reikia paskyros ir Premium.';

  @override
  String get aiModeOwnKey => 'Mano raktas';

  @override
  String get aiModeOwnKeyText =>
      'Įklijuokite savo Anthropic arba OpenAI raktą. Už jį mokate jūs, ir jis saugomas tik šiame telefone.';

  @override
  String get aiModeLater => 'Vėliau';

  @override
  String get aiModeLaterText =>
      'Programėlė veikia ir be DI, su taisyklėmis paremtais planais. Galite pakeisti: Nustatymai → DI.';

  @override
  String get aiKeyCheck => 'Patikrinti ir išsaugoti';

  @override
  String get aiKeyChecking => 'Tikrinama…';

  @override
  String get aiKeyValid => 'Raktas veikia ir išsaugotas';

  @override
  String get aiKeyInvalid =>
      'Šis raktas neveikia. Patikrinkite jį ir bandykite dar kartą.';

  @override
  String get errorAiOff => 'DI nepasirinktas. Pasirinkite jį: Nustatymai → DI.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStella DI reikia paskyros. Prisijunkite nustatymuose.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStella DI yra Premium dalis. Įsigykite Premium arba naudokite savo raktą: Nustatymai → DI.';

  @override
  String get notNow => 'Ne dabar';

  @override
  String get planFree => 'Nemokamai';

  @override
  String get planFreeDetail =>
      'Tikslai, rutinos, metų datos, dienos planai ir priminimai, nemokamai visam laikui. Planai pagal taisykles arba su jūsų raktu.';

  @override
  String get onboardingAccountRequiredTitle => 'Jūsų paskyra';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStella DI veikia per mūsų serverį, todėl reikia paskyros. Prisijunkite su Google arba el. paštu.';

  @override
  String get onboardingPlansTitle => 'Pasirinkite planą';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStella DI reikia Premium. Pasirinkite kitą DI parinktį.';

  @override
  String get onboardingSignInTitle => 'Susikurkite paskyrą';

  @override
  String get onboardingSignInText =>
      'Prisijunkite, kad pradėtumėte. Pirmasis DI pavyzdys – mūsų dovana.';

  @override
  String get demoTitle => 'Koks jūsų tikslas?';

  @override
  String get demoText =>
      'Bet koks: didelis, mažas ar šiek tiek kvailas. Parašykite jį ir pažiūrėkite, kaip DuaStella jį įgyvendintų.';

  @override
  String get demoHint => 'pvz. Iki vasaros kalbėti itališkai';

  @override
  String get demoButton => 'Parodykite';

  @override
  String get demoLoading => 'Planuoju jūsų tikslą…';

  @override
  String demoBy(String date) {
    return 'Iki $date';
  }

  @override
  String get demoMetricsTitle => 'Išmatuojami veiksmai';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · po $minutes min';
  }

  @override
  String get demoStepsTitle => 'Etapai';

  @override
  String get demoSavedForLater =>
      'Kai nustatysite tikslus, šis bus paruoštas išsaugoti.';

  @override
  String get demoUsed => 'Nemokamą pavyzdį jau panaudojote.';

  @override
  String get demoError =>
      'Nepavyko sukurti pavyzdžio. Bandykite dar kartą arba aprašykite tikslą kitaip.';

  @override
  String get demoSkip => 'Praleisti';

  @override
  String get starterTitle => 'Pradėti nuo šablono';

  @override
  String get starterHint =>
      'Vienas palietimas ir viskas užpildyta. Pakeiskite, ką norite, ir išsaugokite.';

  @override
  String get starterHoursApplied =>
      'Užpildyta. Patikrinkite laikus ir išsaugokite.';

  @override
  String get starterStudent => 'Studentas';

  @override
  String get starterOffice => 'Biuras 9–17';

  @override
  String get starterShift => 'Pamaininis darbas (6–14)';

  @override
  String get starterFreelancer => 'Laisvai samdomas';

  @override
  String get starterBlockClasses => 'Pamokos';

  @override
  String get starterBlockShift => 'Pamaina';

  @override
  String get starterObjLanguage => 'Išmokti kalbą';

  @override
  String get starterObjRun => 'Nubėgti 10 km';

  @override
  String get starterObjExam => 'Išlaikyti egzaminą';

  @override
  String get starterObjReading => 'Perskaityti 6 knygas';

  @override
  String get starterMetricLessons => 'Kalbos pamokos';

  @override
  String get starterMetricRuns => 'Treniruočių bėgimai';

  @override
  String get starterMetricStudy => 'Mokymosi sesijos';

  @override
  String get starterMetricReading => 'Skaitymo sesijos';

  @override
  String get starterUnitLessons => 'pamokos';

  @override
  String get starterUnitRuns => 'bėgimai';

  @override
  String get starterUnitSessions => 'sesijos';

  @override
  String get starterUnitBooks => 'knygos';

  @override
  String get guideFreeTimeTotal => 'per savaitę tavo tikslams';

  @override
  String get guideFitTitle => 'Ar tavo tikslai telpa?';

  @override
  String get guideFitFits =>
      'Telpa. Planai paskirstys darbą tavo laisvam laikui.';

  @override
  String get guideFitTight =>
      'Ankšta. Įmanoma, bet su maža atsarga: kiekviena prarasta diena jausis.';

  @override
  String get guideFitNoFit =>
      'Taip netelpa. Atidėk terminą, sumažink tikslą arba pašalink vieną tikslą.';

  @override
  String get guideFitReview => 'Peržiūrėti tikslus';

  @override
  String get guideContinueAnyway => 'Vis tiek tęsti';

  @override
  String get demoUnavailable =>
      'DI pavyzdys šiuo metu nepasiekiamas. Bakstelėk Praleisti ir tęsk: tikslus galėsi nustatyti vėliau.';

  @override
  String get demoBusy =>
      'DI šiuo metu užimtas. Bandyk dar kartą po minutės arba bakstelėk Praleisti.';

  @override
  String get demoLoadingProfile => 'Įsivaizduoju žmogų, kuris jau to pasiekė…';

  @override
  String get demoLoadingActions =>
      'Paverčiu tai veiksmais, kuriuos gali kartoti ir matuoti…';

  @override
  String get demoLoadingSteps => 'Sudėlioju žingsnius iš eilės…';

  @override
  String get introHoursTitle => 'Kada tavo diena prasideda ir baigiasi?';

  @override
  String get introHoursText =>
      'Bakstelėk ir nustatyk, kada keliesi ir kada eini miegoti.';

  @override
  String get introHoursAwake => 'budrus kasdien';

  @override
  String get introHoursNote =>
      'Tavo planai prasideda praėjus 30 minučių po kėlimosi ir baigiasi likus 30 minučių iki miego. Tai gali patikslinti Nustatymuose.';

  @override
  String get introHoursTooShort =>
      'Palik bent 2 valandas tarp kėlimosi ir ėjimo miegoti.';

  @override
  String get introWeekTitle => 'Kokia tavo įprasta savaitė?';

  @override
  String introWeekText(String tab) {
    return 'Pasirink tą, kuri labiausiai panaši į tavo. Kiekvieną bloką vėliau galėsi pakeisti skiltyje „$tab“.';
  }

  @override
  String get introWeekExisting =>
      'Jau turi pastovią savaitę. Jos blokus gali pritaikyti čia arba vėliau.';

  @override
  String get introWeekAdjust => 'Pritaikyti blokus';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal“ reikia maždaug $time per savaitę.';
  }

  @override
  String get introGoalFits => 'Telpa, su atsarga.';

  @override
  String get introGoalTight =>
      'Telpa, bet vos vos: kiekviena prarasta diena jausis.';

  @override
  String get introGoalNoFit =>
      'Taip netelpa. Išsaugodamas gali atidėti terminą arba sumažinti tikslą.';

  @override
  String get aiRecommended => 'Rekomenduojama';

  @override
  String get recapTitle => 'Vakarykštė pažanga';

  @override
  String get recapIntro => 'Štai ką vakar padarėte ir kiek tai jus priartino:';

  @override
  String recapReps(String done, String progress) {
    return '$done vakar · dabar $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · tikslas $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % arčiau tikslo';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % arčiau šio rodiklio tikslo';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Tikslas · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Pirmyn';

  @override
  String get catchUpTitle => 'Pasivijimas';

  @override
  String get catchUpIntro =>
      'Kaip sekėsi šie pastarųjų dienų blokai? Tavo pažanga pataisoma prieš planuojant šiandieną.';

  @override
  String get catchUpDone => 'Atlikta';

  @override
  String get catchUpPart => 'Iš dalies';

  @override
  String get catchUpSkipped => 'Praleista';

  @override
  String catchUpReps(String count) {
    return 'Suplanuota kartojimų: $count';
  }

  @override
  String get catchUpRepsDone => 'Atlikti kartojimai';

  @override
  String get catchUpContinue => 'Planuoti šiandieną';

  @override
  String get reviewChip => 'Rodikliai įvykdyti · kaip sekėsi?';

  @override
  String get reviewAchievedChip => 'Pasiekta';

  @override
  String get reviewMissedChip => 'Nepasiekta';

  @override
  String get reviewTitle => 'Visi rodikliai įvykdyti 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Ar pasiekėte „$goal“?';
  }

  @override
  String get reviewYes => 'Taip, pasiekiau';

  @override
  String get reviewNo => 'Ne visai';

  @override
  String get reviewWhatWrong => 'Kas nepavyko?';

  @override
  String get reviewWhatWrongHint =>
      'Pvz., atlikau visas pamokas, bet vis dar negaliu kalbėtis';

  @override
  String get reviewNewWithAi => 'Naujas tikslas su DI';

  @override
  String get reviewRetry => 'Bandysiu pats iš naujo';

  @override
  String get reviewJustSave => 'Tik išsaugoti';

  @override
  String get reviewCongrats => 'Sveikiname! Tikslas pasiektas.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mano tikslas buvo „$goal“. Įvykdžiau visus jo rodiklius, bet jo nepasiekiau. Kas nepavyko: $note. Sukurk man naują tikslą, kuris tai ištaisytų.';
  }

  @override
  String get getsFasterWithPractice => 'Su praktika greitėja';

  @override
  String get getsFasterWithPracticeHint =>
      'Kiekvienas kartojimas trunka šiek tiek trumpiau nei ankstesnis (iki pusės), tad per dieną telpa daugiau';

  @override
  String get eventsLocationAsk =>
      'Kur ieškoti renginių? Naudojame tai tik renginių paieškai; galite pakeisti Nustatymuose.';

  @override
  String get eventsUseMyLocation => 'Naudoti mano vietą';

  @override
  String get eventsLocationFailed =>
      'Nepavyko nustatyti vietos. Įrašykite savo miestą.';

  @override
  String get eventsSearching =>
      'Ieškome internete renginių jūsų tikslams… tai gali užtrukti iki minutės.';

  @override
  String get settingsGroupDay => 'Tavo diena';

  @override
  String get settingsGroupNotifications => 'Pranešimai';

  @override
  String get settingsGroupCalendar => 'Kalendorius ir renginiai';

  @override
  String get settingsGroupAccount => 'Paskyra ir sinchronizavimas';

  @override
  String get settingsGroupApp => 'Programa';

  @override
  String get eventFinderTitle => 'Rasti renginius';

  @override
  String get eventFinderSearch => 'Ieškoti';

  @override
  String get eventFinderAllGoals => 'Visi tikslai';

  @override
  String get eventFinderWhen => 'Kada';

  @override
  String get eventFinderWhere => 'Kur';

  @override
  String get eventFinderAnyDay => 'Bet kuri diena';

  @override
  String get eventFinderWeekdays => 'Savaitės dienos';

  @override
  String get eventFinderPeriod => 'Datos';

  @override
  String get eventFinderThisWeekend => 'Šį savaitgalį';

  @override
  String get eventFinderNext2Weeks => 'Artimiausios 2 savaitės';

  @override
  String get eventFinderThisMonth => 'Šį mėnesį';

  @override
  String get eventFinderNext3Months => 'Artimiausi 3 mėnesiai';

  @override
  String get eventFinderDistance => 'Atstumas';

  @override
  String get eventFinderAnyDistance => 'Bet koks atstumas';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Sąrašas';

  @override
  String get eventFinderMap => 'Žemėlapis';

  @override
  String get eventFinderOnline => 'Internete';

  @override
  String get eventFinderEmpty =>
      'Pasirinkite kada, kur ir kokius tikslus, tada palieskite Ieškoti.';

  @override
  String get eventFinderNoMatch => 'Nėra renginių, atitinkančių šiuos filtrus.';

  @override
  String eventFinderAway(int km) {
    return 'Už $km km';
  }

  @override
  String get eventFinderApply => 'Taikyti';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Internete arba ne žemėlapyje: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Šiam tikslui renginių dar nėra. Palieskite Ieškoti, kad rastumėte.';

  @override
  String get eventFinderSeeAll => 'Žiūrėti visus';

  @override
  String get generateMonth => 'Sukurti mėnesį';

  @override
  String generateMonthTitle(String month) {
    return 'Planuoti $month';
  }

  @override
  String get generateMonthIntro =>
      'Kiekviena diena nuo šiandien iki mėnesio pabaigos planuojama kaip atskira diena: tavo valandos, reikiami kartojimai, renginiai ir tavo savaitės šablonas. Kiekviena diena įskaito ankstesnių dienų kartojimus.';

  @override
  String get generateMonthKeepExisting => 'Palikti jau suplanuotas dienas';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planuojama $done diena iš $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Suplanuota dienų: $count';
  }

  @override
  String get generateMonthNothing =>
      'Kiekviena šio mėnesio diena jau turėjo planą.';

  @override
  String get settingsWhatsNew => 'Kas naujo';

  @override
  String get changelogLoadError =>
      'Nepavyko įkelti naujienų. Bandykite dar kartą.';

  @override
  String get changelogViewOnWebsite => 'Žiūrėti svetainėje';

  @override
  String get settingsFeedback => 'Siųsti atsiliepimą / Pranešti apie problemą';

  @override
  String get feedbackTypeFeedback => 'Atsiliepimas';

  @override
  String get feedbackTypeProblem => 'Problema';

  @override
  String get feedbackMessage => 'Žinutė';

  @override
  String get feedbackMessageRequired => 'Parašykite žinutę.';

  @override
  String get feedbackEmail => 'El. paštas atsakymui (neprivaloma)';

  @override
  String get feedbackSend => 'Siųsti';

  @override
  String get feedbackSent => 'Ačiū! Jūsų žinutė išsiųsta.';

  @override
  String get feedbackSendError =>
      'Nepavyko išsiųsti žinutės. Bandykite dar kartą.';

  @override
  String get feedbackAttachSettings =>
      'Pridėti mano plano nustatymus (anonimiškai)';

  @override
  String get feedbackAttachedPreview => 'Siunčiama kartu su žinute:';

  @override
  String get eventAiButton => 'Aprašyti mano renginį';

  @override
  String get eventAiTitle => 'Aprašyk savo renginį';

  @override
  String get eventAiHint =>
      'Pvz., miesto maratonas kovo 15 d. 9:00, pasiruošti reikia mėnesio. Odontologas kitą penktadienį 17:00.';

  @override
  String get eventAiFilled => 'Užpildyta. Patikrink ir išsaugok.';

  @override
  String get eventAiNoDate =>
      'Užpildyta, bet nebuvo datos: pasirink ją ir išsaugok.';

  @override
  String get eventAiNone =>
      'Renginys nerastas. Pabandyk su pavadinimu ir data.';

  @override
  String get eventAiManyTitle => 'Pridėti šiuos renginius?';

  @override
  String eventAiAdded(int count) {
    return 'Pridėta renginių: $count';
  }

  @override
  String get eventAiChooseDate => 'Pasirink datą';

  @override
  String get eventAiManual => 'Užpildyti rankiniu būdu';

  @override
  String get eventAiOneTitle => 'Pridėti šį įvykį?';

  @override
  String get eventAiEdit => 'Redaguoti';

  @override
  String get catchUpAllDone => 'Viskas atlikta';

  @override
  String get catchUpAllSkipped => 'Viskas praleista';

  @override
  String get indicatorWhen => 'Kada';

  @override
  String get indicatorWhenHint => 'Planas tai deda tik į šias valandas.';

  @override
  String get whenAnyTime => 'Bet kada';

  @override
  String get whenMorning => 'Rytą';

  @override
  String get whenAfternoon => 'Po pietų';

  @override
  String get whenEvening => 'Vakare';

  @override
  String get whenCustom => 'Pasirinktos valandos';

  @override
  String get indicatorWhenTooShort =>
      'Šios valandos trumpesnės už vieną pakartojimą.';

  @override
  String get indicatorPriority => 'Prioritetas šiame tiksle';

  @override
  String get indicatorPriorityHint =>
      'Eina prieš kitus šio tikslo rodiklius ir pirmas naudoja jo laisvą laiką. Kiti tikslai nesikeičia.';

  @override
  String get settingsSameDay => 'Kasdien ta pati diena';

  @override
  String get settingsSameDayHint =>
      'Nauji planai kiekvieną rodiklį palieka tuo pačiu laiku kaip paskutinę panašią dieną. Kai vienas baigiamas, jo vietą užima kitas to paties tikslo rodiklis.';

  @override
  String get settingsTheme => 'Išvaizda';

  @override
  String get settingsThemeDark => 'Tamsi';

  @override
  String get settingsThemeLight => 'Šviesi';

  @override
  String get settingsContactHint =>
      'Kažkas neveikia ar turite idėją? Perskaitau kiekvieną žinutę.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Mieliau el. paštu? Rašykite $email';
  }

  @override
  String get feedbackSendByEmail => 'Siųsti el. paštu';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nerasta el. pašto programėlė. Adresas $email nukopijuotas.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: atsiliepimas';

  @override
  String get goalTreeTitle => 'Tikslo medis';

  @override
  String get goalTreeOpen => 'Peržiūrėti tikslo medį';

  @override
  String get goalTreeOpenHint => 'Kur eini ir ką jau pasiekei';

  @override
  String get goalTreeStart => 'Pradžia';

  @override
  String get goalTreeReached => 'Pasiekta';

  @override
  String get goalTreeHere => 'Tu čia';

  @override
  String get goalTreeAhead => 'Laukia';

  @override
  String get goalTreeLocked => 'Eina po dabartinio žingsnio';

  @override
  String goalTreeIndicator(String name) {
    return 'Rodiklis: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done iš $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Liko $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % kelio';
  }

  @override
  String get goalTreeHint =>
      'Vilk, kad judėtum, suimk pirštais, kad priartintum. Paliesk žingsnį, kad jį pamatytum.';

  @override
  String get goalTreeRecenter => 'Eiti ten, kur esi';

  @override
  String get goalTreeShowAll => 'Rodyti visą medį';

  @override
  String get goalTreeNoPath =>
      'Kai kurie rodikliai dar neturi kelio, todėl jų šaka rodo tik rodiklį.';

  @override
  String get goalTreeNoJoins =>
      'Jūsų rodikliai dar nesusijungia, todėl kiekviena šaknis eina tiesiai į tikslą.';

  @override
  String get goalTreeGenerate => 'Sukurti kelią';

  @override
  String get goalTreeGenerated => 'Kelias sukurtas';

  @override
  String get goalTreeRegenerate => 'Sukurti kelią iš naujo';

  @override
  String get goalTreeFixHint => 'Ar ši dalis tau tinka?';

  @override
  String get goalTreeAlreadyDone => 'Jau padaryta';

  @override
  String get goalTreeTooVague => 'Per miglota, padalink';

  @override
  String get goalTreeNotForMe => 'Ne man, kitas būdas';

  @override
  String get goalTreeUpdated => 'Medis atnaujintas';

  @override
  String get goalTreeRebuildTitle => 'Vėl išskaidyti tikslą?';

  @override
  String get goalTreeRebuildBody =>
      'DI vėl sukuria medį kuo paprasčiau, o jo dalys pakeičia šio tikslo rodiklius. Užfiksuota pažanga prarandama.';

  @override
  String get planGoalsChanged =>
      'Tavo tikslai pasikeitė nuo šio plano sudarymo, todėl kai kurie blokai skirti žingsniams, kurių nebėra.';

  @override
  String get planGoalsChangedRemake => 'Sudaryti šiandienos planą iš naujo';

  @override
  String indicatorBy(String date) {
    return 'iki $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Atsilieka $percent %';
  }
}
