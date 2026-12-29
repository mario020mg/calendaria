// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Kaut kas nogāja greizi. Mēģini vēlreiz.';

  @override
  String get offlineBadge => 'Bezsaistē · tavi dati ir saglabāti šajā ierīcē';

  @override
  String get activationRecovery => 'Atjaunošanās diena';

  @override
  String get activationSoft => 'Mierīgs temps';

  @override
  String get activationNormal => 'Parasta diena';

  @override
  String get activationIntense => 'Intensīva diena';

  @override
  String get activationSprint => 'Sprinta režīms';

  @override
  String get actionWork => 'Darbs';

  @override
  String get actionMeeting => 'Sanāksme';

  @override
  String get actionExercise => 'Sports';

  @override
  String get actionMeal => 'Maltīte';

  @override
  String get actionLearning => 'Mācības';

  @override
  String get actionAdmin => 'Administratīvi darbi';

  @override
  String get actionCreative => 'Radoši darbi';

  @override
  String get actionRest => 'Atpūta';

  @override
  String get actionFree => 'Brīvs';

  @override
  String get actionCommute => 'Ceļš';

  @override
  String get actionPersonal => 'Personīgi';

  @override
  String get slotMorning => 'Visu rītu';

  @override
  String get slotAfternoon => 'Visu pēcpusdienu';

  @override
  String get slotEvening => 'Visu vakaru';

  @override
  String get slotAllDay => 'Visu dienu';

  @override
  String get navToday => 'Šodien';

  @override
  String get navObjectives => 'Mērķi';

  @override
  String get navEvents => 'Notikumi';

  @override
  String get navWeek => 'Nedēļa';

  @override
  String get navSettings => 'Iestatījumi';

  @override
  String get discardChangesTitle => 'Atmest izmaiņas?';

  @override
  String get discardChangesBody => 'Nesaglabātās izmaiņas tiks zaudētas.';

  @override
  String get cancel => 'Atcelt';

  @override
  String get discard => 'Atmest';

  @override
  String get difficultyEasy => 'Viegli';

  @override
  String get difficultyModerate => 'Vidēji';

  @override
  String get difficultyHard => 'Grūti';

  @override
  String get difficultyVeryHard => 'Ļoti grūti';

  @override
  String get difficultyUnreachable => 'Nesasniedzami';

  @override
  String get difficultyTitle => 'Grūtība';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rādītājiem ir beidzies termiņš, un tie nav pabeigti.',
      one: '$count rādītājam ir beidzies termiņš, un tas nav pabeigts.',
      zero: '$count rādītājiem ir beidzies termiņš, un tie nav pabeigti.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Līdz $date tev vairs nav brīvā laika.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Līdz $date tev vajag $pct% no brīvā laika: tas neietilpst.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Līdz $date tu izmantosi $pct% no brīvā laika.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notikumi pirms termiņiem',
      one: '$count notikums pirms termiņiem',
      zero: 'Pirms termiņiem nav notikumu',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notikumi pirms termiņiem ($time rezervēts)',
      one: '$count notikums pirms termiņiem ($time rezervēts)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Tev vajag $time dienā';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Pēc pastāvīgā grafika tev ir $time brīva laika dienā';
  }

  @override
  String perDay(Object amount) {
    return '$amount/dienā';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/dienā²';
  }

  @override
  String get ofGoal => 'no mērķa';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dienas',
      one: '$count diena',
      zero: '$count dienu',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Progresa ātrums: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Progresa paātrinājums: $value';
  }

  @override
  String get requiredLabel => 'Vajadzīgs:';

  @override
  String get onTrack => 'Pēc plāna';

  @override
  String get behind => 'Atpaliek';

  @override
  String get breakdownTitle => 'Šodienas plāns';

  @override
  String breakdownShort(Object time) {
    return 'Trūkst $time · vispirms steidzamākais';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Tev vajag $needed no $free brīvā laika';
  }

  @override
  String get breakdownStepTime => 'Pieejamais laiks';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: maks. $time aktīvi';
  }

  @override
  String get breakdownStepReps => 'Šodienas atkārtojumi';

  @override
  String get breakdownNothingDue => 'Šodien nekā';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (atlicis $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Vajadzīgais laiks';

  @override
  String breakdownTotal(Object time) {
    return 'Kopā: $time';
  }

  @override
  String get breakdownStepEvents => 'Notikumi';

  @override
  String get breakdownNoEvents => 'Šodien nav';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervēts';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: bez ilguma, laiku atrodi tu';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sagatavo: $name (pēc $count dienām)',
      one: 'Sagatavo: $name (pēc $count dienas)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Gaidošās darbības: $name';
  }

  @override
  String get breakdownStepFixed => 'Pastāvīgais grafiks';

  @override
  String get breakdownNoFixed => 'Nav pastāvīgā grafika';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'termiņš bija $date';
  }

  @override
  String get breakdownDeadlineToday => 'termiņš šodien';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'līdz $date, $count dienas',
      one: 'līdz $date, $count diena',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Brīvs rādītājiem';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time notikumi';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time pastāvīgie';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nepietiek laika: trūkst $time, steidzamākais iet pirmais';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Viss ietilpst, paliek $time';
  }

  @override
  String get blockMarkDone => 'Atzīmēt kā izdarītu';

  @override
  String get blockMoveLater => 'Pārcelt uz vēlāku';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Pārcel \"$label\" uz vēlāku';
  }

  @override
  String get blockSkip => 'Izlaist šo bloku';

  @override
  String blockSkipRequest(Object label) {
    return 'Noņem bloku \"$label\" un aizpildi tukšumu';
  }

  @override
  String get templatesLoadError =>
      'Neizdevās ielādēt nedēļas veidnes. Mēģini vēlreiz.';

  @override
  String get templatesTitle => 'Nedēļas veidne';

  @override
  String get templatesSubtitle => 'Tava atsauces nedēļa';

  @override
  String get templatesNew => 'Jauna nedēļas veidne';

  @override
  String get templatesEmpty => 'Nav nedēļas veidņu.';

  @override
  String get templatesEmptyHint =>
      'Atzīmē savas pastāvīgās saistības; dienas plāns tās nekad nepārklās.';

  @override
  String get objectivesLoadError => 'Neizdevās ielādēt mērķus. Mēģini vēlreiz.';

  @override
  String get objectivesCreateWithAi => 'Izveidot ar MI';

  @override
  String get objectivesNew => 'Jauns mērķis';

  @override
  String get objectivesEmpty => 'Vēl nav mērķu.';

  @override
  String get objectivesEmptyHint => 'Izvirzi izmērāmu mērķi ar termiņu.';

  @override
  String get objectivesWriteSeveralWithAi => 'Uzrakstīt vairākus ar MI';

  @override
  String get planMonthly => 'Mēneša';

  @override
  String get planMonthlyPrice => '4,99 € / mēnesī';

  @override
  String get planMonthlyDetail => 'Atcel jebkurā laikā.';

  @override
  String get planYearly => 'Gada';

  @override
  String get planYearlyPrice => '39,99 € / gadā';

  @override
  String get planYearlyDetail => 'Sanāk 3,33 € mēnesī.';

  @override
  String get planYearlyBadge => 'Ietaupi 33%';

  @override
  String get planLifetime => 'Mūža';

  @override
  String get planLifetimePrice => '99,99 € vienreiz';

  @override
  String get planLifetimeDetail => 'Viens maksājums, bez atjaunošanas.';

  @override
  String get premiumBenefit1 => 'Neierobežoti dienas plāni ar MI';

  @override
  String get premiumBenefit2 => 'Ieteikumi, kad mērķis atpaliek';

  @override
  String get premiumFreePromise =>
      'Visa plānošana un atgādinājumi paliek bez maksas uz visiem laikiem. Premium sedz tikai DuaStella mitināto MI.';

  @override
  String get premiumActivated => 'Premium aktivizēts! Paldies.';

  @override
  String get premiumNoPaymentYet =>
      'Maksājums vēl nav atrasts. Ja tikko samaksāji, pagaidi dažas sekundes.';

  @override
  String get premiumCheckFailed =>
      'Neizdevās pārbaudīt abonementu. Pārbaudi savienojumu.';

  @override
  String get premiumCompleteInBrowser =>
      'Pabeidz maksājumu pārlūkā un atgriezies lietotnē, lai to aktivizētu.';

  @override
  String get premiumLinkCopied =>
      'Neizdevās atvērt pārlūku. Maksājuma saite nokopēta starpliktuvē.';

  @override
  String get premiumPaymentFailed =>
      'Neizdevās pabeigt maksājumu. Mēģini vēlreiz.';

  @override
  String get premiumPending =>
      'Google Play gaida maksājumu. Premium ieslēgsies, tiklīdz tas būs pabeigts.';

  @override
  String get premiumOtherAccount =>
      'Šis pirkums pieder citam DuaStella kontam. Piesakies ar šo kontu, lai to izmantotu.';

  @override
  String get premiumStoreUnavailable => 'Google Play šajā ierīcē nav pieejams.';

  @override
  String get premiumManage => 'Pārvaldīt';

  @override
  String get premiumActive => 'Premium aktīvs';

  @override
  String get premiumThanks => 'Paldies, ka atbalsti Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plāns $plan. Paldies, ka atbalsti Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Pārvērt savus mērķus ikdienas atkārtojumos.';

  @override
  String get processing => 'Apstrādā…';

  @override
  String get continueLabel => 'Turpināt';

  @override
  String get checking => 'Pārbauda…';

  @override
  String get premiumAlreadyPaid => 'Jau samaksāju: pārbaudīt abonementu';

  @override
  String get aiModelEmpty => 'Modelis nedrīkst būt tukšs.';

  @override
  String get aiSavedMissingKey =>
      'Iestatījumi saglabāti. Lai izmantotu MI, vēl vajag API atslēgu.';

  @override
  String get settingsSaved => 'Iestatījumi saglabāti';

  @override
  String get saveError => 'Neizdevās saglabāt. Mēģini vēlreiz.';

  @override
  String get settingsLoadError => 'Neizdevās ielādēt iestatījumus.';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get aiProviderTitle => 'MI nodrošinātājs';

  @override
  String get saving => 'Saglabā…';

  @override
  String get save => 'Saglabāt';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API atslēga';
  }

  @override
  String get aiModelLabel => 'Modelis';

  @override
  String get settingsWindowError => 'Dienas beigām jābūt pēc tās sākuma.';

  @override
  String get settingsUsableHours => 'Izmantojamās stundas';

  @override
  String get settingsDefaultActivation => 'Noklusējuma aktivācija';

  @override
  String get settingsAdvanced => 'Papildu iespējas';

  @override
  String get settingsContextSwitches => 'Konteksta maiņas';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Maks. dienā: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Pārejas rezerve: $minutes min';
  }

  @override
  String get settingsEnergy => 'Enerģija';

  @override
  String get settingsPeakStart => 'Maksimuma sākums';

  @override
  String get settingsPeakEnd => 'Maksimuma beigas';

  @override
  String get settingsValleyStart => 'Krituma sākums';

  @override
  String get settingsValleyEnd => 'Krituma beigas';

  @override
  String get active => 'Aktīvs';

  @override
  String get templateWhatTitle => 'Ko tu darīsi?';

  @override
  String get templateWhatHint => 'piem. Mācīties eksāmenam';

  @override
  String get next => 'Tālāk';

  @override
  String get category => 'Kategorija';

  @override
  String get back => 'Atpakaļ';

  @override
  String get templateWhenTitle => 'Cikos?';

  @override
  String get start => 'Sākums';

  @override
  String get end => 'Beigas';

  @override
  String get endAfterStart => 'Beigu laikam jābūt pēc sākuma';

  @override
  String templateOverlaps(Object days) {
    return 'Pārklājas ar esošu bloku: $days';
  }

  @override
  String get templateRepeatOn => 'Atkārtot:';

  @override
  String get confirm => 'Apstiprināt';

  @override
  String get templateNameRequired => 'Nedēļas veidnes nosaukums ir obligāts.';

  @override
  String get templateDeleteTitle => 'Dzēst nedēļu?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" un visi tās bloki tiks neatgriezeniski dzēsti.';
  }

  @override
  String get delete => 'Dzēst';

  @override
  String get templateDeleteError =>
      'Neizdevās dzēst nedēļas veidni. Mēģini vēlreiz.';

  @override
  String get templateNameHint => 'Nedēļas veidnes nosaukums…';

  @override
  String get templateDeleteTooltip => 'Dzēst nedēļas veidni';

  @override
  String get templateNoBlocks => 'Šajā dienā nav bloku';

  @override
  String get templateNoBlocksHint =>
      'Pieskaries \"Jauns bloks\", lai pievienotu pastāvīgās saistības.';

  @override
  String get templateDeleteBlock => 'Dzēst bloku';

  @override
  String get templateNewBlock => 'Jauns bloks';

  @override
  String get eventsLoadError => 'Neizdevās ielādēt notikumus. Mēģini vēlreiz.';

  @override
  String get eventsSubtitle => 'Gada svarīgie datumi';

  @override
  String get eventsNew => 'Jauns notikums';

  @override
  String get eventsEmpty => 'Nav ikgadēju notikumu';

  @override
  String get eventsEmptyHint =>
      'Pievieno dzimšanas dienas, jubilejas\nun citus atkārtotus datumus.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sagatavošanās dienas',
      one: '$count sagatavošanās diena',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darbības',
      one: '$count darbība',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Jauna turpmākā darbība';

  @override
  String get description => 'Apraksts';

  @override
  String get eventPostActionHint => 'piem. Nosūtīt pateicības kartīti';

  @override
  String get eventDeadlineHours => 'Termiņš (stundas)';

  @override
  String get enterNumberAboveZero => 'Ievadi skaitli, kas lielāks par 0';

  @override
  String get eventActionType => 'Darbības veids';

  @override
  String get add => 'Pievienot';

  @override
  String get eventDelete => 'Dzēst notikumu';

  @override
  String deleteConfirmBody(Object name) {
    return 'Dzēst \"$name\"? To nevar atsaukt.';
  }

  @override
  String get remove => 'Dzēst';

  @override
  String get deleteError => 'Neizdevās dzēst. Mēģini vēlreiz.';

  @override
  String get eventEdit => 'Rediģēt notikumu';

  @override
  String get name => 'Nosaukums';

  @override
  String get eventNameHint => 'piem. Gada sapulce';

  @override
  String get requiredField => 'Obligāts';

  @override
  String get eventDate => 'Datums';

  @override
  String get eventAnnual => 'Katru gadu';

  @override
  String get eventOneOff => 'Tikai vienreiz';

  @override
  String get eventsSearchNow => 'Meklēt pasākumus tagad';

  @override
  String eventsSearchDone(int count) {
    return 'Atrastie ieteiktie pasākumi: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Vispirms pievienojiet mērķi, lai meklētu saistītus pasākumus.';

  @override
  String get eventsSearchLimit =>
      'Esat sasniedzis pasākumu meklēšanas limitu. Mēģiniet vēlāk.';

  @override
  String get settingsEventLocation => 'Pasākumu atrašanās vieta';

  @override
  String get settingsCity => 'Pilsēta';

  @override
  String get settingsCityHint => 'piem., Rīga';

  @override
  String get settingsOnlineOnly => 'Tikai tiešsaistes pasākumi';

  @override
  String get eventsSearchError =>
      'Neizdevās meklēt pasākumus. Mēģiniet vēlreiz.';

  @override
  String get eventsSuggested => 'Ieteiktie';

  @override
  String get eventsSuggestedAdd => 'Pievienot';

  @override
  String get eventsSuggestedAdded => 'Pasākums pievienots jūsu pasākumiem';

  @override
  String get eventsSuggestedAddError => 'Neizdevās pievienot pasākumu.';

  @override
  String get eventsSuggestedOpenLink => 'Atvērt saiti';

  @override
  String get eventsSuggestedOpenError => 'Neizdevās atvērt saiti.';

  @override
  String get eventSlot => 'Dienas daļa';

  @override
  String get eventSlotHelper => 'Bloķē šo dienas daļu plānā.';

  @override
  String get eventNoSlot => 'Bez dienas daļas';

  @override
  String get duration => 'Ilgums';

  @override
  String get eventDurationHelper =>
      'Šis laiks tiek rezervēts dienas plānā. Bez ilguma: laiku atrodi tu.';

  @override
  String get noDuration => 'Bez ilguma';

  @override
  String get eventDurationCustom => 'Pielāgots…';

  @override
  String get durationHoursLabel => 'Stundas';

  @override
  String get durationMinutesLabel => 'Minūtes';

  @override
  String get eventDurationInvalid => 'Ievadiet ilgumu no 1 min līdz 24 h';

  @override
  String get eventPrepDaysLabel => 'Sagatavošanās dienas';

  @override
  String get enterNumberAtLeastZero => 'Ievadi skaitli ≥ 0';

  @override
  String get moreOptions => 'Vairāk iespēju';

  @override
  String get goalColor => 'Mērķa krāsa';

  @override
  String get eventMinActivation => 'Minimālais aktivācijas līmenis';

  @override
  String get eventNoMinimum => 'Bez minimuma';

  @override
  String get notes => 'Piezīmes';

  @override
  String get eventPostActions => 'Turpmākās darbības';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h pēc';
  }

  @override
  String get eventDeletePostAction => 'Dzēst turpmāko darbību';

  @override
  String get eventAddPostAction => 'Pievienot turpmāko darbību';

  @override
  String get upcomingLoadError =>
      'Neizdevās ielādēt nākamos mēnešus. Mēģini vēlreiz.';

  @override
  String get upcomingTitle => 'Nākamie mēneši';

  @override
  String get upcomingLegendEvent => 'Notikums';

  @override
  String get upcomingLegendPlan => 'Saglabāts plāns';

  @override
  String get upcomingLegendFinish => 'Rādītājs pabeigts';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Atkārtojumus pabeidz $date';
  }

  @override
  String get upcomingNoEvents => 'Šomēnes nav notikumu';

  @override
  String get builderNoneFound =>
      'Tekstā neatradu mērķus. Pastāsti mazliet vairāk par katru.';

  @override
  String get builderIntro =>
      'Uzraksti savus mērķus, kā tie nāk prātā: pa vienam rindā vai visus kopā. MI izveido katru ar tā rādītājiem.';

  @override
  String get builderHint =>
      'Notievēt par 5 kg līdz vasarai\nIzlasīt 12 grāmatas šogad\nIemācīties peldēt kraulu';

  @override
  String get builderCreating => 'Veido…';

  @override
  String get builderCreate => 'Izveidot mērķus';

  @override
  String get builderReviewIntro =>
      'Noņem tos, kurus nevēlies. Katru vēlāk vari rediģēt.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izveidot $count mērķus',
      one: 'Izveidot $count mērķi',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Rakstīt no jauna';

  @override
  String get builderRemove => 'Noņemt mērķi';

  @override
  String untilDate(Object date) {
    return 'līdz $date';
  }

  @override
  String get stepByStep => 'Soli pa solim';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Termiņš beidzies — \"$name\": vēl trūkst $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return '\"$name\": tev vajag $amount/dienā, lai paspētu laikā.';
  }

  @override
  String get reloadError => 'Neizdevās pārlādēt. Mēģini vēlreiz.';

  @override
  String get valueLogged => 'Vērtība reģistrēta';

  @override
  String get invalidNumber => 'Nederīgs skaitlis';

  @override
  String get indicatorUpdated => 'Rādītājs atjaunināts';

  @override
  String get objectiveDelete => 'Dzēst mērķi';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Dzēst \"$name\", tā rādītājus un visu vēsturi?';
  }

  @override
  String get objectiveEdit => 'Rediģēt mērķi';

  @override
  String get logProgress => 'Reģistrēt progresu';

  @override
  String get value => 'Vērtība';

  @override
  String get enterValue => 'Ievadi vērtību';

  @override
  String get noteOptional => 'Piezīme (pēc izvēles)';

  @override
  String get indicators => 'Rādītāji';

  @override
  String stepNumber(Object number) {
    return '$number. solis';
  }

  @override
  String get currentLabel => 'Pašlaik:';

  @override
  String get history => 'Vēsture';

  @override
  String get noEntriesYet => 'Vēl nav ierakstu';

  @override
  String get currentValue => 'Pašreizējā vērtība';

  @override
  String afterStep(Object name) {
    return 'Pēc: $name';
  }

  @override
  String get completed => 'Pabeigts';

  @override
  String get currentStep => 'Pašreizējais solis';

  @override
  String otherwiseDelays(Object name) {
    return 'Citādi aizkavējas \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Rādītāja termiņš nevar būt vēlāks par mērķa termiņu';

  @override
  String get addAtLeastOneIndicator =>
      'Lai saglabātu mērķi, pievieno vismaz vienu rādītāju';

  @override
  String get duplicateIndicatorNames =>
      'Dažiem rādītājiem ir vienāds nosaukums';

  @override
  String get fillBeforeGenerating =>
      'Pirms ģenerēšanas aizpildi nosaukumu, vienību un mērķa vērtību.';

  @override
  String get goalMustBeNumber => 'Mērķa vērtībai jābūt derīgam skaitlim.';

  @override
  String get replaceIndicatorsTitle => 'Aizstāt rādītājus?';

  @override
  String get replaceIndicatorsBody =>
      'Pašreizējie rādītāji tiks aizstāti ar MI ieteiktajiem.';

  @override
  String get replace => 'Aizstāt';

  @override
  String get theGoal => 'Mērķis';

  @override
  String get objectiveNameHint => 'Vēdera muskuļi, 50 000 €, Partneris…';

  @override
  String get objectiveDescriptionHint => 'Ko šis mērķis maina tavā dzīvē?';

  @override
  String get unit => 'Vienība';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Mērķa vērtība';

  @override
  String get mustBeAboveZero => 'Jābūt lielākam par 0';

  @override
  String get deadline => 'Termiņš';

  @override
  String get initialValue => 'Sākuma vērtība';

  @override
  String get initialValueHint => 'Pēc izvēles — reģistrē sākumpunktu tagad.';

  @override
  String get ai => 'MI';

  @override
  String get indicatorsHint =>
      'Darbības, kas padara mērķa sasniegšanu neizbēgamu.';

  @override
  String get noIndicatorsWarning =>
      'Nav rādītāju — plāns nezinās, ko ieplānot.';

  @override
  String get stepByStepHint =>
      'Viens pēc otra šādā secībā: nākamais sākas, kad iepriekšējais beidzas.';

  @override
  String get saveChanges => 'Saglabāt izmaiņas';

  @override
  String get createGoal => 'Izveidot mērķi';

  @override
  String indicatorNumber(Object number) {
    return '$number. rādītājs';
  }

  @override
  String get moveStepUp => 'Pārvietot soli augšup';

  @override
  String get moveStepDown => 'Pārvietot soli lejup';

  @override
  String get deleteIndicator => 'Dzēst rādītāju';

  @override
  String get indicatorNameHint => '10 000 šaha uzdevumu';

  @override
  String get actionDescription => 'Darbības apraksts';

  @override
  String get actionDescriptionHint => 'Risināt taktikas uzdevumus Lichess';

  @override
  String get indicatorUnitHint => 'uzdevumi, grāmatas…';

  @override
  String get total => 'Kopā';

  @override
  String get invalid => 'Nederīgs';

  @override
  String get current => 'Pašlaik';

  @override
  String get minutesPerUnit => 'Minūtes uz vienību';

  @override
  String get minutesPerUnitHint => 'piem. 3 min uz uzdevumu';

  @override
  String get indicatorDeadline => 'Rādītāja termiņš';

  @override
  String get oncePerDay => 'Reizi dienā';

  @override
  String get oncePerDayHint =>
      'Ne vairāk kā viens atkārtojums dienā, ikdienas paradumiem, piemēram, izdzert 2 l ūdens';

  @override
  String get onboardingSkip => 'Izlaist';

  @override
  String get onboardingNext => 'Tālāk';

  @override
  String get onboardingWelcomeTitle => 'Laipni lūdzam Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Rādīt ievadu';

  @override
  String get accountTitle => 'Konts';

  @override
  String get accountSignedOut =>
      'Nav obligāts. Vajadzīgs Premium, lai tas darbotos visās tavās ierīcēs.';

  @override
  String get accountSignIn => 'Pieteikties';

  @override
  String get accountSignOut => 'Izrakstīties';

  @override
  String get accountDelete => 'Dzēst kontu';

  @override
  String get accountDeleteConfirm =>
      'Dzēst kontu? Aktīvs Premium abonements tiks atcelts, un konts tiks izdzēsts no servera. Tavi plāni paliks šajā ierīcē.';

  @override
  String get accountDeleted => 'Konts izdzēsts.';

  @override
  String get accountDeleteError => 'Neizdevās izdzēst kontu. Mēģini vēlreiz.';

  @override
  String accountSignedInAs(Object email) {
    return 'Pieteicies kā $email';
  }

  @override
  String get signInIntro =>
      'Piesakies ar e-pastu un paroli. Esi jauns? Izvēlies paroli ar vismaz 8 rakstzīmēm un izveido kontu.';

  @override
  String get signInEmail => 'E-pasts';

  @override
  String get signInSendCode => 'Sūtīt kodu';

  @override
  String signInCodeSent(Object email) {
    return 'Mēs nosūtījām 6 ciparu kodu uz $email. Ievadi to zemāk.';
  }

  @override
  String get signInCode => '6 ciparu kods';

  @override
  String get signInResend => 'Sūtīt jaunu kodu';

  @override
  String get signInChangeEmail => 'Izmantot citu e-pastu';

  @override
  String get signInErrorEmail => 'Ievadi derīgu e-pastu.';

  @override
  String get signInErrorCode => 'Kods ir nepareizs vai beidzies.';

  @override
  String get signInErrorTooSoon => 'Pagaidi minūti, pirms prasi citu kodu.';

  @override
  String get signInErrorTooMany =>
      'Pārāk daudz mēģinājumu. Pieprasi jaunu kodu vēlāk.';

  @override
  String get signInErrorUnavailable =>
      'Pieteikšanās pašlaik nav pieejama. Mēģini vēlāk.';

  @override
  String get signInErrorNetwork =>
      'Neizdevās sazināties ar serveri. Pārbaudi savienojumu.';

  @override
  String get signInPassword => 'Parole';

  @override
  String get signInCreateAccount => 'Izveidot kontu';

  @override
  String get signInUseCode => 'Labāk atsūti man kodu e-pastā';

  @override
  String get signInErrorPassword => 'Nepareizs e-pasts vai parole.';

  @override
  String get signInErrorPasswordLength =>
      'Parolei jābūt vismaz 8 rakstzīmes garai.';

  @override
  String get signInErrorExists =>
      'Konts ar šo e-pastu jau pastāv. Piesakies ar tā paroli.';

  @override
  String get premiumSignInNeeded =>
      'Piesakies, lai izmantotu Premium: tas paliek tavā kontā, visās tavās ierīcēs.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella plāno tavu dienu pēc taviem mērķiem, datumiem, rutīnas un enerģijas. Plānu veidošanai tā izmanto MI.';

  @override
  String get howtoWelcomeText =>
      'Lūk, kā to lietot, 3 ātros soļos: uzraksti savus mērķus, ievadi savu fiksēto nedēļu un pievieno gada notikumus. Pēc tam lietotne plāno katru tavu dienu.';

  @override
  String get howtoObjectivesTitle => '1. Uzraksti savus mērķus';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Sadaļā “$tab” tu uzraksti, ko vēlies sasniegt un līdz kuram laikam, piemēram, “izlasīt 12 grāmatas līdz decembrim”. Lietotne aprēķina, cik daudz darīt katru dienu.';
  }

  @override
  String get howtoWeekTitle => '2. Ievadi savu fiksēto nedēļu';

  @override
  String howtoWeekText(Object tab) {
    return 'Sadaļā “$tab” tu ievadi savu fiksēto nedēļu: darbs, nodarbības, sporta zāle, ģimene… Katrs dienas plāns ievēro šos laikus.';
  }

  @override
  String get howtoEventsTitle => '3. Pievieno gada notikumus';

  @override
  String howtoEventsText(Object tab) {
    return 'Sadaļā “$tab” tu pievieno dzimšanas dienas, eksāmenus vai atjaunošanas. Lietotne tevi sagatavo iepriekš un atgādina, kas sekos pēc tam.';
  }

  @override
  String get howtoTodayTitle => 'Tavs plāns katru dienu';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Sadaļā “$tab” tu saņem dienas plānu: pieskaries “$button”, atzīmē katru paveikto bloku un pielāgo plānu, kad kaut kas mainās.';
  }

  @override
  String get howtoNotifTitle => 'Atgādinājumi';

  @override
  String get howtoNotifText =>
      'Atļauj paziņojumus, un lietotne pateiks, kad sākas katrs tava plāna bloks.';

  @override
  String get howtoNotifAllow => 'Atļaut paziņojumus';

  @override
  String get howtoNotifAllowed => 'Paziņojumi atļauti.';

  @override
  String get howtoNotifLater =>
      'Atgādinājumus vari ieslēgt vēlāk iestatījumos.';

  @override
  String get howtoAccountTitle => 'Tavs konts (nav obligāts)';

  @override
  String get howtoAccountText =>
      'Lietotni vari lietot bez konta. Lai izmantotu Premium (MI plāni un īsti pasākumi taviem mērķiem), izveido bezmaksas kontu ar Google vai savu e-pastu.';

  @override
  String get howtoStartSetup => 'Sākt iestatīšanu';

  @override
  String guideStepOf(int n, int total) {
    return 'Solis $n no $total';
  }

  @override
  String get guideObjectivesTitle => 'Uzraksti šeit savus mērķus';

  @override
  String get guideObjectivesText =>
      'Pieskaries + augšā un uzraksti, ko vēlies sasniegt un līdz kuram laikam.';

  @override
  String get guideEventsTitle => 'Pievieno šeit gada notikumus';

  @override
  String get guideEventsText =>
      'Pieskaries + augšā un pievieno dzimšanas dienas, eksāmenus vai atjaunošanas.';

  @override
  String get guideTodayStepTitle => 'Izveido savu dienu';

  @override
  String guideTodayStepText(String button) {
    return 'Pieskaries “$button”, un lietotne sastādīs šodienas plānu no visa, ko esi iestatījis.';
  }

  @override
  String get guideTodayTitle => 'Viss gatavs!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Šī ir sadaļa “$tab”: pieskaries “$button”, lai saņemtu šodienas plānu. Tu saņemsi atgādinājumu, kad kaut kas sāksies.';
  }

  @override
  String get guideWaiting => 'Pievieno vismaz vienu, lai turpinātu.';

  @override
  String get guideSkipStep => 'Izlaist';

  @override
  String get guideDone => 'Gatavs';

  @override
  String get guideExit => 'Aizvērt ceļvedi';

  @override
  String get settingsWakeTime => 'Celšanās laiks';

  @override
  String get settingsBedTime => 'Gulētiešanas laiks';

  @override
  String get settingsPlanFrom => 'Plānot no';

  @override
  String get settingsPlanUntil => 'Plānot līdz';

  @override
  String get settingsWindowOutsideDay =>
      'Plānojamām stundām jābūt starp celšanās un gulētiešanas laiku.';

  @override
  String get guideObjectivesWaiting =>
      'Lai turpinātu, pievieno mērķi ar termiņu un rādītāju.';

  @override
  String get settingsNotifications => 'Atgādinājumi';

  @override
  String get settingsNotificationsHint =>
      'Paziņojums, kad sākas katrs tava plāna bloks.';

  @override
  String get settingsCalendarSync => 'Kalendāru sinhronizācija';

  @override
  String get settingsCalendarSyncHint =>
      'Pēc noklusējuma izslēgta. Izmanto šī tālruņa Google, Apple vai Outlook kalendārus.';

  @override
  String get settingsCalendarRead => 'Lasīt manus kalendārus';

  @override
  String get settingsCalendarReadHint =>
      'Tavs plāns nekad nepārklājas ar tavām sanāksmēm.';

  @override
  String get settingsCalendarWrite => 'Rakstīt plānu DuaStella kalendārā';

  @override
  String get settingsCalendarCleanupTitle => 'Dzēst DuaStella kalendāru?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plāns tajā vairs netiek rakstīts. Dzēst DuaStella kalendāru un tā notikumus no šī tālruņa? Tavi pārējie kalendāri netiek mainīti.';

  @override
  String get settingsCalendarCleanupKeep => 'Paturēt';

  @override
  String get settingsCalendarWriteHint =>
      'Tavi pārējie kalendāri nekad netiek mainīti.';

  @override
  String get settingsCalendarPick => 'Pārbaudāmie kalendāri';

  @override
  String get settingsCalendarNoAccess =>
      'Nav piekļuves taviem kalendāriem. Pieskaries, lai atļautu.';

  @override
  String get todayExternalEventLabel => 'Kalendāra notikums';

  @override
  String get blockEventLabel => 'Notikums';

  @override
  String get todayExternalEventBusy => 'Aizņemts';

  @override
  String get settingsCoachMode => 'Saudzīgs treneris';

  @override
  String get settingsCoachModeHint =>
      'Kad ir grūti sākt: atgādinājums 5 minūtes pirms katra bloka un “Vēl joprojām pie tā?”, kad tas beidzas.';

  @override
  String get syncKeyTitle => 'Sinhronizācijas šifrēšana';

  @override
  String get syncKeySignedOut =>
      'Pieslēdzies, lai iestatītu pilnībā šifrētu sinhronizāciju starp savām ierīcēm.';

  @override
  String get syncKeyNone =>
      'Tavi dati tiek šifrēti šajā ierīcē pirms sinhronizācijas ar atslēgu, kas ir tikai tavām ierīcēm. Izveido atslēgu savā pirmajā ierīcē un ievadi to pašu pārējās.';

  @override
  String get syncKeyCreate => 'Izveidot atslēgu';

  @override
  String get syncKeyEnter => 'Man jau ir atslēga';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Atslēga iestatīta šajā ierīcē · nospiedums $fingerprint. Katra ierīce ar to pašu atslēgu rāda to pašu nospiedumu.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Šī ierīce nevarēja droši saglabāt atslēgu. Ievadi to vēlreiz pēc lietotnes restartēšanas.';

  @override
  String get syncKeyOffline =>
      'Bezsaistē. Atslēga paliek šajā ierīcē un tiks izmantota, kad atkal būsi tiešsaistē.';

  @override
  String get syncKeyRemove => 'Noņemt atslēgu no šīs ierīces';

  @override
  String get syncKeyRemoveConfirm =>
      'Sinhronizācija šajā ierīcē apstājas, līdz tu atkal ievadi atslēgu. Tavi dati šeit netiek dzēsti.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Šis ir tavs atkopšanas kods. Pieraksti to vai glabā paroļu pārvaldniekā: tas būs vajadzīgs tavās citās ierīcēs, un neviens, pat ne mēs, to nevar atjaunot. Vari to aizstāt ar savu ieejas frāzi ar vismaz $count rakstzīmēm.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Ievadi atkopšanas kodu vai ieejas frāzi, ko izveidoji savā pirmajā ierīcē.';

  @override
  String get syncKeyField => 'Atkopšanas kods vai ieejas frāze';

  @override
  String get syncKeyCopy => 'Kopēt';

  @override
  String get syncKeyCopied => 'Nokopēts';

  @override
  String get syncKeySavedCheck => 'Esmu to saglabājis drošā vietā';

  @override
  String syncKeyTooShort(Object count) {
    return 'Izmanto vismaz $count rakstzīmes.';
  }

  @override
  String get syncKeyDeriving => 'Veido atslēgu…';

  @override
  String get syncKeyError => 'Neizdevās izveidot atslēgu. Mēģini vēlreiz.';

  @override
  String get syncTitle => 'Sinhronizācija';

  @override
  String get syncSwitchHint =>
      'Šifrē savus plānus, mērķus, notikumus un iestatījumus šajā ierīcē un sinhronizē tos ar citām savām ierīcēm.';

  @override
  String get syncNever => 'Vēl nav sinhronizēts';

  @override
  String syncLastSync(Object time) {
    return 'Pēdējā sinhronizācija: $time';
  }

  @override
  String get syncSyncing => 'Sinhronizē…';

  @override
  String get syncNow => 'Sinhronizēt tagad';

  @override
  String syncPending(Object count) {
    return 'Izmaiņas, kas gaida nosūtīšanu: $count';
  }

  @override
  String get syncSignedOut =>
      'Pieraksties, lai sinhronizētu starp savām ierīcēm.';

  @override
  String get syncNeedsKey =>
      'Lai sāktu, zemāk iestati sinhronizācijas atslēgu.';

  @override
  String get syncOffline =>
      'Bezsaistē. Izmaiņas ir saglabātas šajā ierīcē un tiks nosūtītas, kad atkal būsi tiešsaistē.';

  @override
  String syncWrongKey(Object count) {
    return 'Izmaiņas no citas ierīces, kuras neizdevās atšifrēt: $count. Pārbaudi, vai visas ierīces rāda vienādu atslēgas pirkstu nospiedumu.';
  }

  @override
  String get syncStorageFull => 'Tava konta sinhronizācijas krātuve ir pilna.';

  @override
  String get syncServerError =>
      'Sinhronizācija neizdevās. Drīz tiks mēģināts vēlreiz.';

  @override
  String get privacyHeadline => 'Tavi dati pieder tev';

  @override
  String get privacyOfflineTitle => 'Darbojas bezsaistē';

  @override
  String get privacyOfflineText =>
      'Visa lietotne darbojas tavā ierīcē. Plāno dienu, labo mērķus un saņem atgādinājumus bez savienojuma; izmaiņas sinhronizējas, kad atkal esi tiešsaistē.';

  @override
  String get privacySyncTitle => 'Sinhronizē privāti';

  @override
  String get privacySyncText =>
      'Tavs tālrunis, dators un pārlūks kopīgo tos pašus plānus, šifrētus no gala līdz galam ar atslēgu, kas ir tikai tavām ierīcēm. Mūsu serveris glabā datus, kurus tas nevar izlasīt.';

  @override
  String get privacyKeyTitle => 'Tava MI atslēga nekad nepamet tavu ierīci';

  @override
  String get privacyKeyText =>
      'Izmanto savu MI atslēgu: tā paliek tavas ierīces drošajā krātuvē un tiek sūtīta tikai tavam MI pakalpojumu sniedzējam, nekad mūsu serverim un nekad sinhronizācijā.';

  @override
  String get signInTitle => 'Pieteikties vai izveidot kontu';

  @override
  String get signInAccountIntro =>
      'Konta izveide un pieteikšanās ir viens un tas pats solis: pirmajā reizē tiek izveidots tavs konts. Tavi plāni paliek šajā tālrunī.';

  @override
  String get signInWithGoogle => 'Turpināt ar Google';

  @override
  String get signInOr => 'vai';

  @override
  String get signInWithEmail => 'Turpināt ar e-pastu';

  @override
  String get notifChannelName => 'Plāna atgādinājumi';

  @override
  String get notifChannelDescription =>
      'Paziņojums, kad sākas katrs tava dienas plāna bloks.';

  @override
  String get notifDefaultTitle => 'Laiks nākamajam blokam';

  @override
  String notifBody(Object start, Object end) {
    return 'Tagad: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Sākas pēc 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Joprojām pie tā?';

  @override
  String get notifActionDone => 'Izdarīts';

  @override
  String get notifActionMoveLater => 'Pārcelt uz vēlāku';

  @override
  String get progressAndDate => 'Progress un datums';

  @override
  String get planLoadError => 'Neizdevās ielādēt plānu. Mēģini vēlreiz.';

  @override
  String get pickDay => 'Izvēlies dienu';

  @override
  String get blockStateSaveError =>
      'Neizdevās saglabāt bloka stāvokli. Mēģini vēlreiz.';

  @override
  String get indicatorProgressSaveError =>
      'Neizdevās saglabāt rādītāja progresu. Mēģini vēlreiz.';

  @override
  String get dataLoadError => 'Neizdevās ielādēt datus. Mēģini vēlreiz.';

  @override
  String get generatePlanToday => 'Ģenerēt šodienas plānu';

  @override
  String generatePlanForDate(Object date) {
    return 'Ģenerēt plānu: $date';
  }

  @override
  String get activationLevel => 'Aktivācijas līmenis';

  @override
  String get noWeekTemplate => 'Bez nedēļas veidnes';

  @override
  String get restrictionsToday => 'Šodienas ierobežojumi (pēc izvēles)';

  @override
  String restrictionsForDate(Object date) {
    return 'Ierobežojumi: $date (pēc izvēles)';
  }

  @override
  String get restrictionsHint => 'Piem.: Nekādu sanāksmju pirms 10… (lasa MI)';

  @override
  String get generatePlan => 'Ģenerēt plānu';

  @override
  String get startOverTitle => 'Sākt no jauna?';

  @override
  String get startOverBody => 'Pašreizējais plāns tiks aizstāts.';

  @override
  String get previousDay => 'Iepriekšējā diena';

  @override
  String get nextDay => 'Nākamā diena';

  @override
  String get noPlanToday => 'Šodienai nav plāna';

  @override
  String noPlanForDate(Object date) {
    return 'Nav plāna: $date';
  }

  @override
  String get noPlanHint => 'Ģenerē personalizētu plānu,\nlai sāktu savu dienu.';

  @override
  String get generating => 'Ģenerē…';

  @override
  String get generateMyPlanToday => 'Ģenerēt manu šodienas plānu';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Ģenerēt manu plānu: $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'No plāna atlicis $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done no $total blokiem',
      one: '$done no $total bloka',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Šodien neietilpst';

  @override
  String get addError => 'Neizdevās pievienot. Mēģini vēlreiz.';

  @override
  String get onlyTodayBlocks => 'Atzīmēt vari tikai šodienas blokus.';

  @override
  String get howThisScheduleWasMade => 'Kā tika sastādīts šis grafiks';

  @override
  String get adjusting => 'Pielāgo…';

  @override
  String get adjustPlan => 'Pielāgot plānu';

  @override
  String get adjustHint =>
      'Piem.: Pārcel sportu uz pēcpusdienu, pievieno snaudu…';

  @override
  String get applyAdjustment => 'Lietot pielāgojumu';

  @override
  String get startOver => 'Sākt no jauna';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Bloks pārklājās ar pastāvīgajām saistībām (\"$description\", $time) un tika noņemts.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'MI pārcēla, saīsināja vai noņēma pastāvīgas saistības (\"$description\", $time); tās tika automātiski atjaunotas.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tavs grafiks šodien ir pilns: atrodi laiku \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noņemti $count bloki, kas nebija tavi rādītāji.',
      one: 'Noņemts $count bloks, kas nebija tavs rādītājs.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return '$provider nav iestatīta API atslēga. Pievieno to Iestatījumos, lai ģenerētu plānus ar MI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'MI atgrieza atbildi negaidītā formātā. Mēģini vēlreiz.';

  @override
  String errorAiService(Object code) {
    return 'MI pakalpojums atgrieza kļūdu (kods $code). Mēģini vēlreiz pēc dažām minūtēm.';
  }

  @override
  String get errorAiUnreadable =>
      'MI atgrieza atbildi, ko nevarēja saprast. Mēģini vēlreiz.';

  @override
  String get errorAiTimeout =>
      'MI pieprasījums ilga pārāk ilgi. Mēģini vēlreiz.';

  @override
  String get errorAiConnection =>
      'Neizdevās savienoties ar MI pakalpojumu. Pārbaudi interneta savienojumu un mēģini vēlreiz.';

  @override
  String get errorUnexpected => 'Radās neparedzēta kļūda. Mēģini vēlreiz.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktivācijas līmenis paaugstināts līdz \"$level\" gaidāmā notikuma dēļ.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Rādītājiem šodien vajag $needed min, bet pieejamas tikai $available min; trūkst $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Konteksta maiņas: $count (maks. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktīvais laiks ($active min) zem minimuma ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktīvais laiks ($active min) virs maksimuma ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Grafiks sastādīts lietotnē bez MI: vispirms pastāvīgās saistības un notikumi; pēc tam katrs mērķis vienā nepārtrauktā blokā, visvairāk atpalikušais pirmais';

  @override
  String localPlanPeak(Object time) {
    return ', garīgais darbs enerģijas maksimumā ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' un sports enerģijas kritumā ($time)';
  }

  @override
  String get templateAiButton => 'Uzrakstīt manu grafiku';

  @override
  String get templateAiTitle => 'Apraksti savu pastāvīgo grafiku';

  @override
  String get templateAiHint =>
      'Piem.: Darbs 8:00–17:00 no pirmdienas līdz piektdienai, sporta zāle otrdienā un ceturtdienā 19:00–20:30';

  @override
  String get templateAiCreate => 'Izveidot blokus';

  @override
  String templateAiAdded(int count) {
    return 'Pievienoti bloki: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nav pievienoti pārklāšanās dēļ: $count';
  }

  @override
  String get templateAiNone =>
      'Grafiks netika atrasts. Mēģini ar dienām un laikiem.';

  @override
  String get templateAiOrImage =>
      'Vai pievieno sava grafika fotoattēlu vai ekrānuzņēmumu.';

  @override
  String get templateAiGallery => 'Galerija';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Attēls pievienots';

  @override
  String get templateAiImageRemove => 'Noņemt attēlu';

  @override
  String get eventsSearchPremiumOnly =>
      'Lai izmantotu šo funkciju, nepieciešams Premium. Premium atrod īstus pasākumus tavā tuvumā, kas saistīti ar taviem mērķiem.';

  @override
  String get eventsSearchSeePremium => 'Skatīt Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Pasākumi taviem mērķiem';

  @override
  String get eventsPremiumTeaserText =>
      'Ar Premium tu uzzini par visiem īstajiem pasākumiem, kas saistīti ar taviem mērķiem (turnīriem, valodu apmaiņām, skrējieniem…), tuvumā vai tiešsaistē, ar datumu un saiti, un pievieno tos plānam ar vienu pieskārienu.';

  @override
  String get aiChoiceTitle => 'Kuru MI vēlaties izmantot?';

  @override
  String get aiChoiceText => 'To var mainīt jebkurā laikā: Iestatījumi → MI.';

  @override
  String get aiModeDuaStella => 'DuaStella MI';

  @override
  String get aiModeDuaStellaText =>
      'Nekas nav jāiestata: MI darbojas mūsu serverī. Nepieciešams konts un Premium.';

  @override
  String get aiModeOwnKey => 'Mana atslēga';

  @override
  String get aiModeOwnKeyText =>
      'Ielīmējiet savu Anthropic vai OpenAI atslēgu. Par to maksājat jūs, un tā tiek glabāta tikai šajā tālrunī.';

  @override
  String get aiModeLater => 'Vēlāk';

  @override
  String get aiModeLaterText =>
      'Lietotne darbojas arī bez MI, ar plāniem pēc noteikumiem. To var mainīt: Iestatījumi → MI.';

  @override
  String get aiKeyCheck => 'Pārbaudīt un saglabāt';

  @override
  String get aiKeyChecking => 'Pārbauda…';

  @override
  String get aiKeyValid => 'Atslēga darbojas un ir saglabāta';

  @override
  String get aiKeyInvalid =>
      'Šī atslēga nedarbojas. Pārbaudiet to un mēģiniet vēlreiz.';

  @override
  String get errorAiOff => 'MI nav izvēlēts. Izvēlieties to: Iestatījumi → MI.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStella MI nepieciešams konts. Piesakieties iestatījumos.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStella MI ir daļa no Premium. Iegādājieties Premium vai izmantojiet savu atslēgu: Iestatījumi → MI.';

  @override
  String get notNow => 'Ne tagad';

  @override
  String get planFree => 'Bez maksas';

  @override
  String get planFreeDetail =>
      'Mērķi, rutīnas, gada datumi, dienas plāni un atgādinājumi, bez maksas uz visiem laikiem. Plāni pēc noteikumiem vai ar jūsu atslēgu.';

  @override
  String get onboardingAccountRequiredTitle => 'Jūsu konts';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStella MI darbojas caur mūsu serveri, tāpēc vajag kontu. Pierakstieties ar Google vai e-pastu.';

  @override
  String get onboardingPlansTitle => 'Izvēlieties plānu';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStella MI vajag Premium. Izvēlieties citu MI iespēju.';

  @override
  String get onboardingSignInTitle => 'Izveidojiet kontu';

  @override
  String get onboardingSignInText =>
      'Pierakstieties, lai sāktu. Pirmais MI piemērs ir no mums.';

  @override
  String get demoTitle => 'Kāds ir jūsu mērķis?';

  @override
  String get demoText =>
      'Jebkas: liels, mazs vai mazliet traks. Uzrakstiet to un redziet, kā DuaStella to īstenotu.';

  @override
  String get demoHint => 'piem. Līdz vasarai runāt itāliski';

  @override
  String get demoButton => 'Parādiet';

  @override
  String get demoLoading => 'Plānoju jūsu mērķi…';

  @override
  String demoBy(String date) {
    return 'Līdz $date';
  }

  @override
  String get demoMetricsTitle => 'Izmērāmas darbības';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · katra $minutes min';
  }

  @override
  String get demoStepsTitle => 'Posmi';

  @override
  String get demoSavedForLater =>
      'Kad iestatīsiet mērķus, šis būs gatavs saglabāšanai.';

  @override
  String get demoUsed => 'Jūs jau izmantojāt bezmaksas piemēru.';

  @override
  String get demoError =>
      'Neizdevās izveidot piemēru. Mēģiniet vēlreiz vai uzrakstiet mērķi citādi.';

  @override
  String get demoSkip => 'Izlaist';

  @override
  String get starterTitle => 'Sākt ar veidni';

  @override
  String get starterHint =>
      'Viens pieskāriens, un viss aizpildīts. Mainiet, ko vēlaties, un saglabājiet.';

  @override
  String get starterHoursApplied =>
      'Aizpildīts. Pārbaudiet laikus un saglabājiet.';

  @override
  String get starterStudent => 'Students';

  @override
  String get starterOffice => 'Birojs 9–17';

  @override
  String get starterShift => 'Maiņu darbs (6–14)';

  @override
  String get starterFreelancer => 'Ārštata darbinieks';

  @override
  String get starterBlockClasses => 'Nodarbības';

  @override
  String get starterBlockShift => 'Maiņa';

  @override
  String get starterObjLanguage => 'Iemācīties valodu';

  @override
  String get starterObjRun => 'Noskriet 10 km';

  @override
  String get starterObjExam => 'Nokārtot eksāmenu';

  @override
  String get starterObjReading => 'Izlasīt 6 grāmatas';

  @override
  String get starterMetricLessons => 'Valodas nodarbības';

  @override
  String get starterMetricRuns => 'Treniņskrējieni';

  @override
  String get starterMetricStudy => 'Mācību sesijas';

  @override
  String get starterMetricReading => 'Lasīšanas sesijas';

  @override
  String get starterUnitLessons => 'nodarbības';

  @override
  String get starterUnitRuns => 'skrējieni';

  @override
  String get starterUnitSessions => 'sesijas';

  @override
  String get starterUnitBooks => 'grāmatas';

  @override
  String get guideFreeTimeTotal => 'nedēļā taviem mērķiem';

  @override
  String get guideFitTitle => 'Vai tavi mērķi ietilpst?';

  @override
  String get guideFitFits =>
      'Ietilpst. Plāni sadalīs darbu tavā brīvajā laikā.';

  @override
  String get guideFitTight =>
      'Ir šauri. Var izdoties, bet ar mazu rezervi: katra zaudēta diena būs jūtama.';

  @override
  String get guideFitNoFit =>
      'Tā tie neietilpst. Pārcel termiņu, samazini mērķi vai noņem vienu mērķi.';

  @override
  String get guideFitReview => 'Pārskatīt mērķus';

  @override
  String get guideContinueAnyway => 'Tomēr turpināt';

  @override
  String get demoUnavailable =>
      'MI piemērs pašlaik nav pieejams. Pieskaries Izlaist, lai turpinātu: mērķus vari iestatīt vēlāk.';

  @override
  String get demoBusy =>
      'MI pašlaik ir aizņemts. Mēģini vēlreiz pēc minūtes vai pieskaries Izlaist.';

  @override
  String get demoLoadingProfile => 'Iztēlojos kādu, kas to jau ir sasniedzis…';

  @override
  String get demoLoadingActions =>
      'Pārvēršu to darbībās, ko vari atkārtot un mērīt…';

  @override
  String get demoLoadingSteps => 'Sakārtoju soļus…';

  @override
  String get introHoursTitle => 'Kad tava diena sākas un beidzas?';

  @override
  String get introHoursText =>
      'Pieskaries, lai iestatītu, kad celies un kad ej gulēt.';

  @override
  String get introHoursAwake => 'nomodā katru dienu';

  @override
  String get introHoursNote =>
      'Tavi plāni sākas 30 minūtes pēc celšanās un beidzas 30 minūtes pirms gulētiešanas. To vari precizēt Iestatījumos.';

  @override
  String get introHoursTooShort =>
      'Atstāj vismaz 2 stundas starp celšanos un gulētiešanu.';

  @override
  String get introWeekTitle => 'Kāda ir tava parastā nedēļa?';

  @override
  String introWeekText(String tab) {
    return 'Izvēlies to, kas visvairāk līdzinās tavai. Katru bloku vēlāk vari mainīt sadaļā “$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Tev jau ir fiksēta nedēļa. Tās blokus vari pielāgot šeit vai vēlāk.';

  @override
  String get introWeekAdjust => 'Pielāgot blokus';

  @override
  String introGoalNeeds(String goal, String time) {
    return '“$goal” prasa aptuveni $time nedēļā.';
  }

  @override
  String get introGoalFits => 'Ietilpst, ar rezervi.';

  @override
  String get introGoalTight =>
      'Ietilpst, bet knapi: katra zaudēta diena būs jūtama.';

  @override
  String get introGoalNoFit =>
      'Tā neietilpst. Saglabājot vari pārcelt termiņu vai samazināt mērķi.';

  @override
  String get aiRecommended => 'Ieteicams';

  @override
  String get recapTitle => 'Vakardienas progress';

  @override
  String get recapIntro =>
      'Lūk, ko jūs vakar paveicāt un cik tuvāk tas jūs pievirzīja:';

  @override
  String recapReps(String done, String progress) {
    return '$done vakar · tagad $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · mērķis $goal';
  }

  @override
  String recapCloser(String percent) {
    return 'par $percent% tuvāk mērķim';
  }

  @override
  String recapCloserIndicator(String percent) {
    return 'par $percent% tuvāk šī rādītāja mērķim';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Mērķis · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Aiziet';

  @override
  String get catchUpTitle => 'Panākšana';

  @override
  String get catchUpIntro =>
      'Kā veicās ar šiem pēdējo dienu blokiem? Tavs progress tiek izlabots pirms šodienas plānošanas.';

  @override
  String get catchUpDone => 'Izdarīts';

  @override
  String get catchUpPart => 'Daļēji';

  @override
  String get catchUpSkipped => 'Izlaists';

  @override
  String catchUpReps(String count) {
    return 'Plānoti atkārtojumi: $count';
  }

  @override
  String get catchUpRepsDone => 'Izdarītie atkārtojumi';

  @override
  String get catchUpContinue => 'Plānot šodienu';

  @override
  String get reviewChip => 'Rādītāji izpildīti · kā gāja?';

  @override
  String get reviewAchievedChip => 'Sasniegts';

  @override
  String get reviewMissedChip => 'Nav sasniegts';

  @override
  String get reviewTitle => 'Visi rādītāji izpildīti 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Vai sasniedzāt „$goal”?';
  }

  @override
  String get reviewYes => 'Jā, sasniedzu';

  @override
  String get reviewNo => 'Ne gluži';

  @override
  String get reviewWhatWrong => 'Kas nogāja greizi?';

  @override
  String get reviewWhatWrongHint =>
      'Piem., izgāju visas nodarbības, bet joprojām nevaru sarunāties';

  @override
  String get reviewNewWithAi => 'Jauns mērķis ar MI';

  @override
  String get reviewRetry => 'Mēģināšu pats vēlreiz';

  @override
  String get reviewJustSave => 'Tikai saglabāt';

  @override
  String get reviewCongrats => 'Apsveicam! Mērķis sasniegts.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mans mērķis bija „$goal”. Izpildīju visus tā rādītājus, bet to nesasniedzu. Kas nogāja greizi: $note. Izveido man jaunu mērķi, kas to izlabo.';
  }

  @override
  String get getsFasterWithPractice => 'Ar praksi kļūst ātrāk';

  @override
  String get getsFasterWithPracticeHint =>
      'Katrs atkārtojums aizņem nedaudz mazāk laika nekā iepriekšējais (līdz pusei), tāpēc dienā ietilpst vairāk';

  @override
  String get eventsLocationAsk =>
      'Kur meklēt pasākumus? Izmantojam to tikai pasākumu meklēšanai; varat mainīt Iestatījumos.';

  @override
  String get eventsUseMyLocation => 'Izmantot manu atrašanās vietu';

  @override
  String get eventsLocationFailed =>
      'Neizdevās noteikt atrašanās vietu. Ierakstiet savu pilsētu.';

  @override
  String get eventsSearching =>
      'Meklējam tīmeklī pasākumus jūsu mērķiem… tas var aizņemt līdz minūtei.';

  @override
  String get settingsGroupDay => 'Tava diena';

  @override
  String get settingsGroupNotifications => 'Paziņojumi';

  @override
  String get settingsGroupCalendar => 'Kalendārs un notikumi';

  @override
  String get settingsGroupAccount => 'Konts un sinhronizācija';

  @override
  String get settingsGroupApp => 'Lietotne';

  @override
  String get eventFinderTitle => 'Atrast pasākumus';

  @override
  String get eventFinderSearch => 'Meklēt';

  @override
  String get eventFinderAllGoals => 'Visi mērķi';

  @override
  String get eventFinderWhen => 'Kad';

  @override
  String get eventFinderWhere => 'Kur';

  @override
  String get eventFinderAnyDay => 'Jebkura diena';

  @override
  String get eventFinderWeekdays => 'Nedēļas dienas';

  @override
  String get eventFinderPeriod => 'Datumi';

  @override
  String get eventFinderThisWeekend => 'Šajā nedēļas nogalē';

  @override
  String get eventFinderNext2Weeks => 'Nākamās 2 nedēļas';

  @override
  String get eventFinderThisMonth => 'Šajā mēnesī';

  @override
  String get eventFinderNext3Months => 'Nākamie 3 mēneši';

  @override
  String get eventFinderDistance => 'Attālums';

  @override
  String get eventFinderAnyDistance => 'Jebkurš attālums';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Saraksts';

  @override
  String get eventFinderMap => 'Karte';

  @override
  String get eventFinderOnline => 'Tiešsaistē';

  @override
  String get eventFinderEmpty =>
      'Izvēlies, kad, kur un kurus mērķus, tad pieskaries Meklēt.';

  @override
  String get eventFinderNoMatch => 'Neviens pasākums neatbilst šiem filtriem.';

  @override
  String eventFinderAway(int km) {
    return '$km km attālumā';
  }

  @override
  String get eventFinderApply => 'Lietot';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Tiešsaistē vai nav kartē: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Šim mērķim vēl nav pasākumu. Pieskaries Meklēt, lai tos atrastu.';

  @override
  String get eventFinderSeeAll => 'Skatīt visus';

  @override
  String get generateMonth => 'Izveidot mēnesi';

  @override
  String generateMonthTitle(String month) {
    return 'Plānot $month';
  }

  @override
  String get generateMonthIntro =>
      'Katra diena no šodienas līdz mēneša beigām tiek plānota kā atsevišķa diena: tavas stundas, vajadzīgie atkārtojumi, notikumi un tava nedēļas veidne. Katra diena ņem vērā iepriekšējo dienu atkārtojumus.';

  @override
  String get generateMonthKeepExisting => 'Paturēt jau plānotās dienas';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Plānoju dienu $done no $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Plānotās dienas: $count';
  }

  @override
  String get generateMonthNothing => 'Katrai šī mēneša dienai jau bija plāns.';

  @override
  String get settingsWhatsNew => 'Jaunumi';

  @override
  String get changelogLoadError =>
      'Neizdevās ielādēt jaunumus. Mēģiniet vēlreiz.';

  @override
  String get changelogViewOnWebsite => 'Skatīt tīmekļa vietnē';

  @override
  String get settingsFeedback => 'Sūtīt atsauksmi / Ziņot par problēmu';

  @override
  String get feedbackTypeFeedback => 'Atsauksme';

  @override
  String get feedbackTypeProblem => 'Problēma';

  @override
  String get feedbackMessage => 'Ziņojums';

  @override
  String get feedbackMessageRequired => 'Lūdzu, uzrakstiet ziņojumu.';

  @override
  String get feedbackEmail => 'E-pasts atbildei (neobligāti)';

  @override
  String get feedbackSend => 'Sūtīt';

  @override
  String get feedbackSent => 'Paldies! Jūsu ziņojums ir nosūtīts.';

  @override
  String get feedbackSendError =>
      'Ziņojumu neizdevās nosūtīt. Mēģiniet vēlreiz.';

  @override
  String get feedbackAttachSettings =>
      'Pievienot mana plāna iestatījumus (anonimizētus)';

  @override
  String get feedbackAttachedPreview => 'Tiek nosūtīts kopā ar ziņu:';

  @override
  String get eventAiButton => 'Aprakstīt manu notikumu';

  @override
  String get eventAiTitle => 'Apraksti savu notikumu';

  @override
  String get eventAiHint =>
      'Piem., pilsētas maratons 15. martā plkst. 9:00, sagatavošanās prasa mēnesi. Zobārsts nākamajā piektdienā plkst. 17:00.';

  @override
  String get eventAiFilled => 'Aizpildīts. Pārbaudi un saglabā.';

  @override
  String get eventAiNoDate =>
      'Aizpildīts, bet nebija datuma: izvēlies to un saglabā.';

  @override
  String get eventAiNone =>
      'Notikums netika atrasts. Mēģini ar nosaukumu un datumu.';

  @override
  String get eventAiManyTitle => 'Vai pievienot šos notikumus?';

  @override
  String eventAiAdded(int count) {
    return 'Pievienotie notikumi: $count';
  }

  @override
  String get eventAiChooseDate => 'Izvēlies datumu';

  @override
  String get eventAiManual => 'Aizpildīt manuāli';

  @override
  String get eventAiOneTitle => 'Vai pievienot šo notikumu?';

  @override
  String get eventAiEdit => 'Rediģēt';

  @override
  String get catchUpAllDone => 'Viss izdarīts';

  @override
  String get catchUpAllSkipped => 'Viss izlaists';

  @override
  String get indicatorWhen => 'Kad';

  @override
  String get indicatorWhenHint => 'Plāns to ievieto tikai šajās stundās.';

  @override
  String get whenAnyTime => 'Jebkurā laikā';

  @override
  String get whenMorning => 'No rīta';

  @override
  String get whenAfternoon => 'Pēcpusdienā';

  @override
  String get whenEvening => 'Vakarā';

  @override
  String get whenCustom => 'Izvēlētas stundas';

  @override
  String get indicatorWhenTooShort =>
      'Šīs stundas ir īsākas par vienu atkārtojumu.';

  @override
  String get indicatorPriority => 'Prioritāte šajā mērķī';

  @override
  String get indicatorPriorityHint =>
      'Tas ir pirms citiem šī mērķa rādītājiem un pirmais izmanto tā brīvo laiku. Citi mērķi nemainās.';

  @override
  String get settingsSameDay => 'Katru dienu tas pats';

  @override
  String get settingsSameDayHint =>
      'Jaunie plāni katru rādītāju patur tajā pašā laikā kā pēdējā līdzīgajā dienā. Kad viens ir pabeigts, tā vietu ieņem cits tā paša mērķa rādītājs.';

  @override
  String get settingsTheme => 'Izskats';

  @override
  String get settingsThemeDark => 'Tumšs';

  @override
  String get settingsThemeLight => 'Gaišs';

  @override
  String get settingsContactHint =>
      'Kaut kas nedarbojas vai jums ir ideja? Es izlasu katru ziņu.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Labāk e-pastā? Rakstiet uz $email';
  }

  @override
  String get feedbackSendByEmail => 'Sūtīt e-pastā';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Netika atrasta e-pasta lietotne. Adrese $email ir nokopēta.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: atsauksmes';

  @override
  String get goalTreeTitle => 'Mērķa koks';

  @override
  String get goalTreeOpen => 'Skatīt mērķa koku';

  @override
  String get goalTreeOpenHint => 'Kurp tu ej un ko jau esi sasniedzis';

  @override
  String get goalTreeStart => 'Sākums';

  @override
  String get goalTreeReached => 'Sasniegts';

  @override
  String get goalTreeHere => 'Tu esi šeit';

  @override
  String get goalTreeAhead => 'Gaidāms';

  @override
  String get goalTreeLocked => 'Nāk pēc pašreizējā soļa';

  @override
  String goalTreeIndicator(String name) {
    return 'Rādītājs: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done no $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Atlikuši $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% no ceļa';
  }

  @override
  String get goalTreeHint =>
      'Velc, lai pārvietotos, savelc pirkstus, lai tuvinātu. Pieskaries solim, lai to redzētu.';

  @override
  String get goalTreeRecenter => 'Doties uz vietu, kur esi';

  @override
  String get goalTreeShowAll => 'Skatīt visu koku';

  @override
  String get goalTreeNoPath =>
      'Dažiem rādītājiem vēl nav ceļa, tāpēc to zars rāda tikai rādītāju.';

  @override
  String get goalTreeNoJoins =>
      'Tavi rādītāji vēl nesavienojas, tāpēc katra sakne ved tieši uz mērķi.';

  @override
  String get goalTreeGenerate => 'Izveidot ceļu';

  @override
  String get goalTreeGenerated => 'Ceļš izveidots';

  @override
  String get goalTreeRegenerate => 'Izveidot ceļu no jauna';

  @override
  String get goalTreeFixHint => 'Vai šī daļa tev der?';

  @override
  String get goalTreeAlreadyDone => 'Jau izdarīts';

  @override
  String get goalTreeTooVague => 'Pārāk neskaidri, sadali';

  @override
  String get goalTreeNotForMe => 'Nav man, cits veids';

  @override
  String get goalTreeUpdated => 'Koks atjaunināts';

  @override
  String get goalTreeRebuildTitle => 'Vai sadalīt mērķi no jauna?';

  @override
  String get goalTreeRebuildBody =>
      'MI izveido koku no jauna, cik vien vienkārši var, un tā daļas aizstāj šī mērķa rādītājus. Reģistrētais progress tiek zaudēts.';

  @override
  String get planGoalsChanged =>
      'Tavi mērķi ir mainījušies kopš šī plāna izveides, tāpēc daži bloki ir soļiem, kuru vairs nav.';

  @override
  String get planGoalsChangedRemake => 'Izveidot šodienas plānu no jauna';

  @override
  String indicatorBy(String date) {
    return 'līdz $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Atpalicība $percent%';
  }
}
