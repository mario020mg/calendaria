// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Midagi läks valesti. Proovi uuesti.';

  @override
  String get offlineBadge =>
      'Võrguühenduseta · sinu andmed on salvestatud selles seadmes';

  @override
  String get activationRecovery => 'Taastumispäev';

  @override
  String get activationSoft => 'Rahulik tempo';

  @override
  String get activationNormal => 'Tavaline päev';

  @override
  String get activationIntense => 'Intensiivne päev';

  @override
  String get activationSprint => 'Spurdirežiim';

  @override
  String get actionWork => 'Töö';

  @override
  String get actionMeeting => 'Koosolek';

  @override
  String get actionExercise => 'Treening';

  @override
  String get actionMeal => 'Söögikord';

  @override
  String get actionLearning => 'Õppimine';

  @override
  String get actionAdmin => 'Haldus';

  @override
  String get actionCreative => 'Loominguline';

  @override
  String get actionRest => 'Puhkus';

  @override
  String get actionFree => 'Vaba';

  @override
  String get actionCommute => 'Sõit';

  @override
  String get actionPersonal => 'Isiklik';

  @override
  String get slotMorning => 'Terve hommikupoolik';

  @override
  String get slotAfternoon => 'Terve pärastlõuna';

  @override
  String get slotEvening => 'Terve õhtu';

  @override
  String get slotAllDay => 'Terve päev';

  @override
  String get navToday => 'Täna';

  @override
  String get navObjectives => 'Eesmärgid';

  @override
  String get navEvents => 'Sündmused';

  @override
  String get navWeek => 'Nädal';

  @override
  String get navSettings => 'Seaded';

  @override
  String get discardChangesTitle => 'Kas loobuda muudatustest?';

  @override
  String get discardChangesBody => 'Salvestamata muudatused lähevad kaotsi.';

  @override
  String get cancel => 'Tühista';

  @override
  String get discard => 'Loobu';

  @override
  String get difficultyEasy => 'Lihtne';

  @override
  String get difficultyModerate => 'Mõõdukas';

  @override
  String get difficultyHard => 'Raske';

  @override
  String get difficultyVeryHard => 'Väga raske';

  @override
  String get difficultyUnreachable => 'Kättesaamatu';

  @override
  String get difficultyTitle => 'Raskusaste';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count näitaja tähtaeg on möödas ja need on lõpetamata.',
      one: '$count näitaja tähtaeg on möödas ja see on lõpetamata.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Sul pole enne $date vaba aega jäänud.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Kuni $date vajad $pct% oma vabast ajast: see ei mahu.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Kuni $date kasutad $pct% oma vabast ajast.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sündmust enne tähtaegu',
      one: '$count sündmus enne tähtaegu',
      zero: 'Enne tähtaegu sündmusi pole',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sündmust enne tähtaegu ($time reserveeritud)',
      one: '$count sündmus enne tähtaegu ($time reserveeritud)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Vajad $time päevas';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Sul on pärast püsigraafikut $time päevas vaba';
  }

  @override
  String perDay(Object amount) {
    return '$amount/päev';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/päev²';
  }

  @override
  String get ofGoal => 'eesmärgist';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päeva',
      one: '$count päev',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Edenemise kiirus: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Edenemise kiirendus: $value';
  }

  @override
  String get requiredLabel => 'Vajalik:';

  @override
  String get onTrack => 'Graafikus';

  @override
  String get behind => 'Maas';

  @override
  String get breakdownTitle => 'Tänane plaan';

  @override
  String breakdownShort(Object time) {
    return '$time puudu · kiireim enne';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Vajad $needed vabast ajast $free';
  }

  @override
  String get breakdownStepTime => 'Saadaolev aeg';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max $time aktiivset';
  }

  @override
  String get breakdownStepReps => 'Tänased kordused';

  @override
  String get breakdownNothingDue => 'Täna pole midagi teha';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining jäänud, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Vajalik aeg';

  @override
  String breakdownTotal(Object time) {
    return 'Kokku: $time';
  }

  @override
  String get breakdownStepEvents => 'Sündmused';

  @override
  String get breakdownNoEvents => 'Täna pole';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reserveeritud';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: kestuseta, sina leiad aja';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valmista ette: $name ($count päeva pärast)',
      one: 'Valmista ette: $name ($count päeva pärast)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Ootel toimingud: $name';
  }

  @override
  String get breakdownStepFixed => 'Püsigraafik';

  @override
  String get breakdownNoFixed => 'Püsigraafikut pole';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'tähtaeg oli $date';
  }

  @override
  String get breakdownDeadlineToday => 'tähtaeg täna';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kuni $date, $count päeva',
      one: 'kuni $date, $count päev',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Vaba näitajate jaoks';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time sündmused';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time püsiv';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Aega pole piisavalt: $time puudu, kiireim läheb enne';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Kõik mahub, $time üle';
  }

  @override
  String get blockMarkDone => 'Märgi tehtuks';

  @override
  String get blockMoveLater => 'Lükka hilisemaks';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Lükka \"$label\" hilisemaks';
  }

  @override
  String get blockSkip => 'Jäta see plokk vahele';

  @override
  String blockSkipRequest(Object label) {
    return 'Eemalda plokk \"$label\" ja täida tühimik';
  }

  @override
  String get templatesLoadError =>
      'Nädalamallide laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get templatesTitle => 'Nädalamall';

  @override
  String get templatesSubtitle => 'Sinu võrdlusnädal';

  @override
  String get templatesNew => 'Uus nädalamall';

  @override
  String get templatesEmpty => 'Nädalamalle pole.';

  @override
  String get templatesEmptyHint =>
      'Märgi oma püsikohustused; päevaplaan ei kattu nendega kunagi.';

  @override
  String get objectivesLoadError =>
      'Eesmärkide laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get objectivesCreateWithAi => 'Loo tehisintellektiga';

  @override
  String get objectivesNew => 'Uus eesmärk';

  @override
  String get objectivesEmpty => 'Eesmärke veel pole.';

  @override
  String get objectivesEmptyHint => 'Sea mõõdetav eesmärk koos tähtajaga.';

  @override
  String get objectivesWriteSeveralWithAi => 'Kirjuta mitu tehisintellektiga';

  @override
  String get planMonthly => 'Igakuine';

  @override
  String get planMonthlyPrice => '4,99 € / kuu';

  @override
  String get planMonthlyDetail => 'Tühista igal ajal.';

  @override
  String get planYearly => 'Iga-aastane';

  @override
  String get planYearlyPrice => '39,99 € / aasta';

  @override
  String get planYearlyDetail => 'Teeb 3,33 € kuus.';

  @override
  String get planYearlyBadge => 'Säästa 33%';

  @override
  String get planLifetime => 'Eluaegne';

  @override
  String get planLifetimePrice => '99,99 € ühekordselt';

  @override
  String get planLifetimeDetail => 'Üks makse, ilma uuendusteta.';

  @override
  String get premiumBenefit1 => 'Piiramatult tehisintellekti päevaplaane';

  @override
  String get premiumBenefit2 => 'Soovitused, kui eesmärk jääb maha';

  @override
  String get premiumFreePromise =>
      'Kogu planeerimine ja meeldetuletused jäävad igaveseks tasuta. Premium katab ainult DuaStella majutatud TI.';

  @override
  String get premiumActivated => 'Premium aktiveeritud! Aitäh.';

  @override
  String get premiumNoPaymentYet =>
      'Makset veel ei leitud. Kui just maksid, oota mõni sekund.';

  @override
  String get premiumCheckFailed =>
      'Tellimuse kontrollimine ebaõnnestus. Kontrolli ühendust.';

  @override
  String get premiumCompleteInBrowser =>
      'Lõpeta makse brauseris ja tule aktiveerimiseks rakendusse tagasi.';

  @override
  String get premiumLinkCopied =>
      'Brauserit ei õnnestunud avada. Maksulink kopeeriti lõikelauale.';

  @override
  String get premiumPaymentFailed =>
      'Makset ei õnnestunud lõpule viia. Proovi uuesti.';

  @override
  String get premiumPending =>
      'Google Play ootab makset. Premium lülitub sisse kohe, kui see on tehtud.';

  @override
  String get premiumOtherAccount =>
      'See ost kuulub teisele DuaStella kontole. Logi selle kontoga sisse, et seda kasutada.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play pole selles seadmes saadaval.';

  @override
  String get premiumManage => 'Halda';

  @override
  String get premiumActive => 'Premium aktiivne';

  @override
  String get premiumThanks => 'Aitäh, et toetad Calendaria Duastellat.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Pakett $plan. Aitäh, et toetad Calendaria Duastellat.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Muuda oma eesmärgid igapäevasteks kordusteks.';

  @override
  String get processing => 'Töötlemine…';

  @override
  String get continueLabel => 'Jätka';

  @override
  String get checking => 'Kontrollimine…';

  @override
  String get premiumAlreadyPaid => 'Olen juba maksnud: kontrolli tellimust';

  @override
  String get aiModelEmpty => 'Mudel ei tohi olla tühi.';

  @override
  String get aiSavedMissingKey =>
      'Seaded salvestati. Tehisintellekti kasutamiseks on veel vaja API-võtit.';

  @override
  String get settingsSaved => 'Seaded salvestati';

  @override
  String get saveError => 'Salvestamine ebaõnnestus. Proovi uuesti.';

  @override
  String get settingsLoadError => 'Seadete laadimine ebaõnnestus.';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get aiProviderTitle => 'Tehisintellekti pakkuja';

  @override
  String get saving => 'Salvestamine…';

  @override
  String get save => 'Salvesta';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API-võti';
  }

  @override
  String get aiModelLabel => 'Mudel';

  @override
  String get settingsWindowError =>
      'Päeva lõpp peab olema pärast selle algust.';

  @override
  String get settingsUsableHours => 'Kasutatavad tunnid';

  @override
  String get settingsDefaultActivation => 'Vaikimisi aktiveeritus';

  @override
  String get settingsAdvanced => 'Täpsemad valikud';

  @override
  String get settingsContextSwitches => 'Kontekstivahetused';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max päevas: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Ülemineku puhver: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Tipu algus';

  @override
  String get settingsPeakEnd => 'Tipu lõpp';

  @override
  String get settingsValleyStart => 'Madalseisu algus';

  @override
  String get settingsValleyEnd => 'Madalseisu lõpp';

  @override
  String get active => 'Aktiivne';

  @override
  String get templateWhatTitle => 'Mida sa teed?';

  @override
  String get templateWhatHint => 'nt Eksamiks õppimine';

  @override
  String get next => 'Edasi';

  @override
  String get category => 'Kategooria';

  @override
  String get back => 'Tagasi';

  @override
  String get templateWhenTitle => 'Mis kell?';

  @override
  String get start => 'Algus';

  @override
  String get end => 'Lõpp';

  @override
  String get endAfterStart => 'Lõpuaeg peab olema pärast algust';

  @override
  String templateOverlaps(Object days) {
    return 'Kattub olemasoleva plokiga: $days';
  }

  @override
  String get templateRepeatOn => 'Korda:';

  @override
  String get confirm => 'Kinnita';

  @override
  String get templateNameRequired => 'Nädalamalli nimi on kohustuslik.';

  @override
  String get templateDeleteTitle => 'Kas kustutada nädal?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" ja kõik selle plokid kustutatakse jäädavalt.';
  }

  @override
  String get delete => 'Kustuta';

  @override
  String get templateDeleteError =>
      'Nädalamalli kustutamine ebaõnnestus. Proovi uuesti.';

  @override
  String get templateNameHint => 'Nädalamalli nimi…';

  @override
  String get templateDeleteTooltip => 'Kustuta nädalamall';

  @override
  String get templateNoBlocks => 'Sel päeval plokke pole';

  @override
  String get templateNoBlocksHint =>
      'Puuduta \"Uus plokk\", et lisada oma püsikohustused.';

  @override
  String get templateDeleteBlock => 'Kustuta plokk';

  @override
  String get templateNewBlock => 'Uus plokk';

  @override
  String get eventsLoadError =>
      'Sündmuste laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get eventsSubtitle => 'Aasta olulised kuupäevad';

  @override
  String get eventsNew => 'Uus sündmus';

  @override
  String get eventsEmpty => 'Iga-aastaseid sündmusi pole';

  @override
  String get eventsEmptyHint =>
      'Lisa sünnipäevad, aastapäevad\nja muud korduvad kuupäevad.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päeva ettevalmistust',
      one: '$count päev ettevalmistust',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toimingut',
      one: '$count toiming',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Uus järeltoiming';

  @override
  String get description => 'Kirjeldus';

  @override
  String get eventPostActionHint => 'nt Saada tänukaart';

  @override
  String get eventDeadlineHours => 'Tähtaeg (tundi)';

  @override
  String get enterNumberAboveZero => 'Sisesta arv, mis on suurem kui 0';

  @override
  String get eventActionType => 'Toimingu tüüp';

  @override
  String get add => 'Lisa';

  @override
  String get eventDelete => 'Kustuta sündmus';

  @override
  String deleteConfirmBody(Object name) {
    return 'Kas kustutada \"$name\"? Seda ei saa tagasi võtta.';
  }

  @override
  String get remove => 'Kustuta';

  @override
  String get deleteError => 'Kustutamine ebaõnnestus. Proovi uuesti.';

  @override
  String get eventEdit => 'Muuda sündmust';

  @override
  String get name => 'Nimi';

  @override
  String get eventNameHint => 'nt Aastakoosolek';

  @override
  String get requiredField => 'Kohustuslik';

  @override
  String get eventDate => 'Kuupäev';

  @override
  String get eventAnnual => 'Igal aastal';

  @override
  String get eventOneOff => 'Ainult üks kord';

  @override
  String get eventsSearchNow => 'Otsi sündmusi kohe';

  @override
  String eventsSearchDone(int count) {
    return 'Leitud soovitatud sündmused: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Lisa kõigepealt eesmärk, et otsida sellega seotud sündmusi.';

  @override
  String get eventsSearchLimit =>
      'Oled jõudnud sündmuste otsingute piirini. Proovi hiljem uuesti.';

  @override
  String get settingsEventLocation => 'Ürituste asukoht';

  @override
  String get settingsCity => 'Linn';

  @override
  String get settingsCityHint => 'nt Tallinn';

  @override
  String get settingsOnlineOnly => 'Ainult veebiüritused';

  @override
  String get eventsSearchError =>
      'Sündmusi ei õnnestunud otsida. Proovi uuesti.';

  @override
  String get eventsSuggested => 'Soovitatud';

  @override
  String get eventsSuggestedAdd => 'Lisa';

  @override
  String get eventsSuggestedAdded => 'Sündmus lisati sinu sündmuste hulka';

  @override
  String get eventsSuggestedAddError => 'Sündmust ei õnnestunud lisada.';

  @override
  String get eventsSuggestedOpenLink => 'Ava link';

  @override
  String get eventsSuggestedOpenError => 'Linki ei õnnestunud avada.';

  @override
  String get eventSlot => 'Päeva osa';

  @override
  String get eventSlotHelper => 'Blokeerib plaanis selle päeva osa.';

  @override
  String get eventNoSlot => 'Päeva osa puudub';

  @override
  String get duration => 'Kestus';

  @override
  String get eventDurationHelper =>
      'See aeg reserveeritakse päevaplaanis. Kestuseta: sina leiad aja.';

  @override
  String get noDuration => 'Kestuseta';

  @override
  String get eventDurationCustom => 'Kohandatud…';

  @override
  String get durationHoursLabel => 'Tunnid';

  @override
  String get durationMinutesLabel => 'Minutid';

  @override
  String get eventDurationInvalid => 'Sisesta kestus vahemikus 1 min kuni 24 h';

  @override
  String get eventPrepDaysLabel => 'Ettevalmistuspäevad';

  @override
  String get enterNumberAtLeastZero => 'Sisesta arv ≥ 0';

  @override
  String get moreOptions => 'Rohkem valikuid';

  @override
  String get goalColor => 'Eesmärgi värv';

  @override
  String get eventMinActivation => 'Minimaalne aktiveerituse tase';

  @override
  String get eventNoMinimum => 'Miinimumita';

  @override
  String get notes => 'Märkmed';

  @override
  String get eventPostActions => 'Järeltoimingud';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h pärast';
  }

  @override
  String get eventDeletePostAction => 'Kustuta järeltoiming';

  @override
  String get eventAddPostAction => 'Lisa järeltoiming';

  @override
  String get upcomingLoadError =>
      'Tulevaste kuude laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get upcomingTitle => 'Tulevased kuud';

  @override
  String get upcomingLegendEvent => 'Sündmus';

  @override
  String get upcomingLegendPlan => 'Salvestatud plaan';

  @override
  String get upcomingLegendFinish => 'Näitaja lõpetatud';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Kordused valmivad: $date';
  }

  @override
  String get upcomingNoEvents => 'Sel kuul sündmusi pole';

  @override
  String get builderNoneFound =>
      'Ma ei leidnud tekstist eesmärke. Kirjelda igaüht veidi täpsemalt.';

  @override
  String get builderIntro =>
      'Kirjuta oma eesmärgid nii, nagu need pähe tulevad: üks rea kohta või kõik koos. Tehisintellekt loob igaühe koos näitajatega.';

  @override
  String get builderHint =>
      'Kaotada enne suve 5 kg\nLugeda sel aastal 12 raamatut\nÕppida krooli ujuma';

  @override
  String get builderCreating => 'Loomine…';

  @override
  String get builderCreate => 'Loo eesmärgid';

  @override
  String get builderReviewIntro =>
      'Eemalda need, mida sa ei soovi. Igaüht saad hiljem muuta.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Loo $count eesmärki',
      one: 'Loo $count eesmärk',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Kirjuta uuesti';

  @override
  String get builderRemove => 'Eemalda eesmärk';

  @override
  String untilDate(Object date) {
    return 'kuni $date';
  }

  @override
  String get stepByStep => 'Samm-sammult';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Tähtaeg möödas — \"$name\": vaja on veel $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return '\"$name\": õigeks ajaks valmimiseks vajad $amount/päev.';
  }

  @override
  String get reloadError => 'Uuesti laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get valueLogged => 'Väärtus salvestatud';

  @override
  String get invalidNumber => 'Vigane arv';

  @override
  String get indicatorUpdated => 'Näitaja uuendatud';

  @override
  String get objectiveDelete => 'Kustuta eesmärk';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Kas kustutada \"$name\", selle näitajad ja kogu ajalugu?';
  }

  @override
  String get objectiveEdit => 'Muuda eesmärki';

  @override
  String get logProgress => 'Salvesta edenemine';

  @override
  String get value => 'Väärtus';

  @override
  String get enterValue => 'Sisesta väärtus';

  @override
  String get noteOptional => 'Märkus (valikuline)';

  @override
  String get indicators => 'Näitajad';

  @override
  String stepNumber(Object number) {
    return 'Samm $number';
  }

  @override
  String get currentLabel => 'Praegu:';

  @override
  String get history => 'Ajalugu';

  @override
  String get noEntriesYet => 'Kirjeid veel pole';

  @override
  String get currentValue => 'Praegune väärtus';

  @override
  String afterStep(Object name) {
    return 'Pärast: $name';
  }

  @override
  String get completed => 'Lõpetatud';

  @override
  String get currentStep => 'Praegune samm';

  @override
  String otherwiseDelays(Object name) {
    return 'Muidu lükkub edasi \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Näitaja tähtaeg ei tohi olla hilisem kui eesmärgi oma';

  @override
  String get addAtLeastOneIndicator =>
      'Eesmärgi salvestamiseks lisa vähemalt üks näitaja';

  @override
  String get duplicateIndicatorNames => 'Mõnel näitajal on sama nimi';

  @override
  String get fillBeforeGenerating =>
      'Enne loomist täida nimi, ühik ja sihtväärtus.';

  @override
  String get goalMustBeNumber => 'Sihtväärtus peab olema kehtiv arv.';

  @override
  String get replaceIndicatorsTitle => 'Kas asendada näitajad?';

  @override
  String get replaceIndicatorsBody =>
      'Praegused näitajad asendatakse tehisintellekti soovitatutega.';

  @override
  String get replace => 'Asenda';

  @override
  String get theGoal => 'Eesmärk';

  @override
  String get objectiveNameHint => 'Kõhulihased, 50 000 €, Elukaaslane…';

  @override
  String get objectiveDescriptionHint => 'Mida see eesmärk sinu elus muudab?';

  @override
  String get unit => 'Ühik';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Sihtväärtus';

  @override
  String get mustBeAboveZero => 'Peab olema suurem kui 0';

  @override
  String get deadline => 'Tähtaeg';

  @override
  String get initialValue => 'Algväärtus';

  @override
  String get initialValueHint => 'Valikuline — salvesta lähtepunkt kohe.';

  @override
  String get ai => 'TI';

  @override
  String get indicatorsHint =>
      'Tegevused, mis muudavad eesmärgi saavutamise vältimatuks.';

  @override
  String get noIndicatorsWarning =>
      'Näitajaid pole — plaan ei tea, mida ajastada.';

  @override
  String get stepByStepHint =>
      'Üksteise järel selles järjekorras: järgmine algab, kui eelmine lõpeb.';

  @override
  String get saveChanges => 'Salvesta muudatused';

  @override
  String get createGoal => 'Loo eesmärk';

  @override
  String indicatorNumber(Object number) {
    return 'Näitaja $number';
  }

  @override
  String get moveStepUp => 'Liiguta samm üles';

  @override
  String get moveStepDown => 'Liiguta samm alla';

  @override
  String get deleteIndicator => 'Kustuta näitaja';

  @override
  String get indicatorNameHint => '10 000 maleülesannet';

  @override
  String get actionDescription => 'Tegevuse kirjeldus';

  @override
  String get actionDescriptionHint => 'Lahenda Lichessis taktikaülesandeid';

  @override
  String get indicatorUnitHint => 'ülesanded, raamatud…';

  @override
  String get total => 'Kokku';

  @override
  String get invalid => 'Vigane';

  @override
  String get current => 'Praegune';

  @override
  String get minutesPerUnit => 'Minutit ühiku kohta';

  @override
  String get minutesPerUnitHint => 'nt 3 min ülesande kohta';

  @override
  String get indicatorDeadline => 'Näitaja tähtaeg';

  @override
  String get oncePerDay => 'Kord päevas';

  @override
  String get oncePerDayHint =>
      'Kõige rohkem üks kordus päevas, igapäevaste harjumuste jaoks nagu 2 l vee joomine';

  @override
  String get onboardingSkip => 'Jäta vahele';

  @override
  String get onboardingNext => 'Edasi';

  @override
  String get onboardingWelcomeTitle => 'Tere tulemast Calendaria Duastellasse';

  @override
  String get settingsShowIntro => 'Näita tutvustust';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountSignedOut =>
      'Vabatahtlik. Vajalik Premiumi jaoks, et see töötaks kõigis sinu seadmetes.';

  @override
  String get accountSignIn => 'Logi sisse';

  @override
  String get accountSignOut => 'Logi välja';

  @override
  String get accountDelete => 'Kustuta konto';

  @override
  String get accountDeleteConfirm =>
      'Kas kustutada konto? Kehtiv Premiumi tellimus tühistatakse ja konto eemaldatakse serverist. Sinu plaanid jäävad sellesse seadmesse.';

  @override
  String get accountDeleted => 'Konto kustutatud.';

  @override
  String get accountDeleteError =>
      'Kontot ei õnnestunud kustutada. Proovi uuesti.';

  @override
  String accountSignedInAs(Object email) {
    return 'Sisse logitud: $email';
  }

  @override
  String get signInIntro =>
      'Logi sisse oma e-posti ja parooliga. Oled uus? Vali vähemalt 8-märgiline parool ja loo konto.';

  @override
  String get signInEmail => 'E-post';

  @override
  String get signInSendCode => 'Saada kood';

  @override
  String signInCodeSent(Object email) {
    return 'Saatsime 6-kohalise koodi aadressile $email. Sisesta see allpool.';
  }

  @override
  String get signInCode => '6-kohaline kood';

  @override
  String get signInResend => 'Saada uus kood';

  @override
  String get signInChangeEmail => 'Kasuta teist e-posti';

  @override
  String get signInErrorEmail => 'Sisesta kehtiv e-post.';

  @override
  String get signInErrorCode => 'Kood on vale või aegunud.';

  @override
  String get signInErrorTooSoon => 'Oota minut, enne kui uut koodi küsid.';

  @override
  String get signInErrorTooMany => 'Liiga palju katseid. Küsi hiljem uus kood.';

  @override
  String get signInErrorUnavailable =>
      'Sisselogimine pole praegu saadaval. Proovi hiljem uuesti.';

  @override
  String get signInErrorNetwork =>
      'Serveriga ei saanud ühendust. Kontrolli ühendust.';

  @override
  String get signInPassword => 'Parool';

  @override
  String get signInCreateAccount => 'Loo konto';

  @override
  String get signInUseCode => 'Saada mulle hoopis kood e-postiga';

  @override
  String get signInErrorPassword => 'Vale e-post või parool.';

  @override
  String get signInErrorPasswordLength => 'Parool peab olema vähemalt 8 märki.';

  @override
  String get signInErrorExists =>
      'Selle e-postiga konto on juba olemas. Logi sisse selle parooliga.';

  @override
  String get premiumSignInNeeded =>
      'Logi sisse, et Premiumit kasutada: see jääb sinu kontole, kõigis sinu seadmetes.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella korraldab su päeva sinu eesmärkide, kuupäevade, rutiini ja energia põhjal. Plaanide koostamiseks kasutab see tehisintellekti.';

  @override
  String get howtoWelcomeText =>
      'Nii seda kasutatakse, kolme kiire sammuga: kirjuta oma eesmärgid, lisa oma kindel nädal ja aasta sündmused. Siis planeerib rakendus iga päeva sinu eest.';

  @override
  String get howtoObjectivesTitle => '1. Kirjuta oma eesmärgid';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Jaotises „$tab“ kirjutad, mida tahad saavutada ja mis ajaks, näiteks „loe detsembriks 12 raamatut“. Rakendus arvutab, kui palju igal päeval teha.';
  }

  @override
  String get howtoWeekTitle => '2. Lisa oma kindel nädal';

  @override
  String howtoWeekText(Object tab) {
    return 'Jaotises „$tab“ lisad oma kindla nädala: töö, tunnid, jõusaal, pere… Iga päevaplaan arvestab nende aegadega.';
  }

  @override
  String get howtoEventsTitle => '3. Lisa aasta sündmused';

  @override
  String howtoEventsText(Object tab) {
    return 'Jaotises „$tab“ lisad sünnipäevad, eksamid või uuendused. Rakendus valmistab sind ette ja tuletab meelde, mis tuleb pärast.';
  }

  @override
  String get howtoTodayTitle => 'Sinu plaan iga päev';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Jaotises „$tab“ saad päeva plaani: puuduta „$button“, märgi iga plokk tehtuks ja muuda plaani, kui asjad muutuvad.';
  }

  @override
  String get howtoNotifTitle => 'Meeldetuletused';

  @override
  String get howtoNotifText =>
      'Luba teavitused ja rakendus annab teada, kui sinu plaani iga plokk algab.';

  @override
  String get howtoNotifAllow => 'Luba teavitused';

  @override
  String get howtoNotifAllowed => 'Teavitused lubatud.';

  @override
  String get howtoNotifLater =>
      'Meeldetuletused saad hiljem sisse lülitada seadetes.';

  @override
  String get howtoAccountTitle => 'Sinu konto (vabatahtlik)';

  @override
  String get howtoAccountText =>
      'Rakendust saad kasutada ka ilma kontota. Premiumi jaoks (tehisintellekti plaanid ja päris sündmused sinu eesmärkideks) loo tasuta konto Google’i või oma e-postiga.';

  @override
  String get howtoStartSetup => 'Alusta seadistamist';

  @override
  String guideStepOf(int n, int total) {
    return 'Samm $n/$total';
  }

  @override
  String get guideObjectivesTitle => 'Kirjuta siia oma eesmärgid';

  @override
  String get guideObjectivesText =>
      'Puuduta üleval + ja kirjuta, mida tahad saavutada ja mis ajaks.';

  @override
  String get guideEventsTitle => 'Lisa siia aasta sündmused';

  @override
  String get guideEventsText =>
      'Puuduta üleval + ja lisa sünnipäevad, eksamid või uuendused.';

  @override
  String get guideTodayStepTitle => 'Loo oma päev';

  @override
  String guideTodayStepText(String button) {
    return 'Puuduta „$button” ja rakendus koostab tänase plaani kõigest, mille oled seadistanud.';
  }

  @override
  String get guideTodayTitle => 'Kõik valmis!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'See on „$tab“: puuduta „$button“, et saada tänane plaan. Saad meeldetuletuse, kui mõni asi algab.';
  }

  @override
  String get guideWaiting => 'Lisa jätkamiseks vähemalt üks.';

  @override
  String get guideSkipStep => 'Jäta vahele';

  @override
  String get guideDone => 'Valmis';

  @override
  String get guideExit => 'Sulge juhend';

  @override
  String get settingsWakeTime => 'Ärkamisaeg';

  @override
  String get settingsBedTime => 'Magamaminekuaeg';

  @override
  String get settingsPlanFrom => 'Planeeri alates';

  @override
  String get settingsPlanUntil => 'Planeeri kuni';

  @override
  String get settingsWindowOutsideDay =>
      'Planeeritavad tunnid peavad jääma ärkamis- ja magamaminekuaja vahele.';

  @override
  String get guideObjectivesWaiting =>
      'Jätkamiseks lisa eesmärk tähtaja ja mõõdikuga.';

  @override
  String get settingsNotifications => 'Meeldetuletused';

  @override
  String get settingsNotificationsHint =>
      'Teavitus, kui sinu plaani mõni plokk algab.';

  @override
  String get settingsCalendarSync => 'Kalendrite sünkroonimine';

  @override
  String get settingsCalendarSyncHint =>
      'Vaikimisi väljas. Kasutab selle telefoni Google\'i, Apple\'i või Outlooki kalendreid.';

  @override
  String get settingsCalendarRead => 'Loe minu kalendreid';

  @override
  String get settingsCalendarReadHint =>
      'Sinu plaan ei kattu kunagi su kohtumistega.';

  @override
  String get settingsCalendarWrite => 'Kirjuta plaan DuaStella kalendrisse';

  @override
  String get settingsCalendarCleanupTitle =>
      'Kas kustutada DuaStella kalender?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plaani sinna enam ei kirjutata. Kas kustutada DuaStella kalender ja selle sündmused sellest telefonist? Sinu teisi kalendreid ei muudeta.';

  @override
  String get settingsCalendarCleanupKeep => 'Jäta alles';

  @override
  String get settingsCalendarWriteHint =>
      'Sinu teisi kalendreid ei muudeta kunagi.';

  @override
  String get settingsCalendarPick => 'Kontrollitavad kalendrid';

  @override
  String get settingsCalendarNoAccess =>
      'Puudub ligipääs sinu kalendritele. Puuduta, et lubada.';

  @override
  String get todayExternalEventLabel => 'Kalendrisündmus';

  @override
  String get blockEventLabel => 'Sündmus';

  @override
  String get todayExternalEventBusy => 'Hõivatud';

  @override
  String get settingsCoachMode => 'Leebe treener';

  @override
  String get settingsCoachModeHint =>
      'Kui alustamine on raske: meeldetuletus 5 minutit enne iga plokki ja „Ikka veel sellega?“, kui see lõpeb.';

  @override
  String get syncKeyTitle => 'Sünkroonimise krüpteerimine';

  @override
  String get syncKeySignedOut =>
      'Logi sisse, et seadistada otspunktkrüpteeritud sünkroonimine oma seadmete vahel.';

  @override
  String get syncKeyNone =>
      'Sinu andmed krüpteeritakse selles seadmes enne sünkroonimist võtmega, mis on ainult sinu seadmetel. Loo võti oma esimeses seadmes ja sisesta sama võti teistes.';

  @override
  String get syncKeyCreate => 'Loo võti';

  @override
  String get syncKeyEnter => 'Mul on juba võti';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Võti on selles seadmes seadistatud · sõrmejälg $fingerprint. Iga sama võtmega seade näitab sama sõrmejälge.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'See seade ei saanud võtit turvaliselt salvestada. Sisesta see pärast rakenduse taaskäivitamist uuesti.';

  @override
  String get syncKeyOffline =>
      'Võrguühenduseta. Võti jääb sellesse seadmesse ja kasutatakse seda, kui oled taas võrgus.';

  @override
  String get syncKeyRemove => 'Eemalda võti sellest seadmest';

  @override
  String get syncKeyRemoveConfirm =>
      'Sünkroonimine peatub selles seadmes, kuni sisestad võtme uuesti. Sinu andmeid siin ei kustutata.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'See on sinu taastekood. Kirjuta see üles või hoia seda paroolihalduris: vajad seda oma teistes seadmetes ja keegi, isegi mitte meie, ei saa seda taastada. Võid selle asendada oma paroolifraasiga, milles on vähemalt $count märki.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Sisesta taastekood või paroolifraas, mille lõid oma esimeses seadmes.';

  @override
  String get syncKeyField => 'Taastekood või paroolifraas';

  @override
  String get syncKeyCopy => 'Kopeeri';

  @override
  String get syncKeyCopied => 'Kopeeritud';

  @override
  String get syncKeySavedCheck => 'Olen selle turvalisse kohta salvestanud';

  @override
  String syncKeyTooShort(Object count) {
    return 'Kasuta vähemalt $count märki.';
  }

  @override
  String get syncKeyDeriving => 'Võtme loomine…';

  @override
  String get syncKeyError => 'Võtit ei õnnestunud luua. Proovi uuesti.';

  @override
  String get syncTitle => 'Sünkroonimine';

  @override
  String get syncSwitchHint =>
      'Krüpteeri oma plaanid, eesmärgid, sündmused ja seaded selles seadmes ning sünkrooni need oma teiste seadmetega.';

  @override
  String get syncNever => 'Pole veel sünkroonitud';

  @override
  String syncLastSync(Object time) {
    return 'Viimati sünkroonitud: $time';
  }

  @override
  String get syncSyncing => 'Sünkroonimine…';

  @override
  String get syncNow => 'Sünkrooni kohe';

  @override
  String syncPending(Object count) {
    return 'Saatmist ootavad muudatused: $count';
  }

  @override
  String get syncSignedOut => 'Logi sisse, et seadmete vahel sünkroonida.';

  @override
  String get syncNeedsKey => 'Alustamiseks seadista allpool sünkroonimisvõti.';

  @override
  String get syncOffline =>
      'Võrguühenduseta. Muudatused on selles seadmes salvestatud ja saadetakse, kui oled taas võrgus.';

  @override
  String syncWrongKey(Object count) {
    return 'Teisest seadmest pärit muudatused, mida ei õnnestunud dekrüpteerida: $count. Kontrolli, et kõik seadmed näitaksid sama võtme sõrmejälge.';
  }

  @override
  String get syncStorageFull => 'Sinu konto sünkroonimisruum on täis.';

  @override
  String get syncServerError =>
      'Sünkroonimine ebaõnnestus. Seda proovitakse peagi uuesti.';

  @override
  String get privacyHeadline => 'Sinu andmed on sinu omad';

  @override
  String get privacyOfflineTitle => 'Töötab võrguta';

  @override
  String get privacyOfflineText =>
      'Kogu rakendus töötab sinu seadmes. Planeeri päeva, muuda eesmärke ja saa meeldetuletusi ilma ühenduseta; muudatused sünkroonitakse, kui oled jälle võrgus.';

  @override
  String get privacySyncTitle => 'Sünkroonib privaatselt';

  @override
  String get privacySyncText =>
      'Sinu telefon, arvuti ja brauser jagavad samu plaane, otsast lõpuni krüpteerituna võtmega, mis on ainult sinu seadmetel. Meie server hoiab andmeid, mida ta lugeda ei saa.';

  @override
  String get privacyKeyTitle =>
      'Sinu tehisintellekti võti ei lahku kunagi sinu seadmest';

  @override
  String get privacyKeyText =>
      'Kasuta oma tehisintellekti võtit: see jääb sinu seadme turvalisse hoidlasse ja läheb ainult sinu tehisintellekti teenusepakkujale, mitte kunagi meie serverisse ega sünkrooni.';

  @override
  String get signInTitle => 'Logi sisse või loo konto';

  @override
  String get signInAccountIntro =>
      'Konto loomine ja sisselogimine on sama samm: esimesel korral luuakse sinu konto. Sinu plaanid jäävad sellesse telefoni.';

  @override
  String get signInWithGoogle => 'Jätka Google’iga';

  @override
  String get signInOr => 'või';

  @override
  String get signInWithEmail => 'Jätka e-postiga';

  @override
  String get notifChannelName => 'Plaani meeldetuletused';

  @override
  String get notifChannelDescription =>
      'Teavitus, kui sinu päevaplaani mõni plokk algab.';

  @override
  String get notifDefaultTitle => 'Järgmise ploki aeg';

  @override
  String notifBody(Object start, Object end) {
    return 'Nüüd: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Algab 5 min pärast: $task';
  }

  @override
  String get notifStillOnItTitle => 'Ikka selle kallal?';

  @override
  String get notifActionDone => 'Tehtud';

  @override
  String get notifActionMoveLater => 'Lükka hilisemaks';

  @override
  String get progressAndDate => 'Edenemine ja kuupäev';

  @override
  String get planLoadError => 'Plaani laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get pickDay => 'Vali päev';

  @override
  String get blockStateSaveError =>
      'Ploki oleku salvestamine ebaõnnestus. Proovi uuesti.';

  @override
  String get indicatorProgressSaveError =>
      'Näitaja edenemise salvestamine ebaõnnestus. Proovi uuesti.';

  @override
  String get dataLoadError => 'Andmete laadimine ebaõnnestus. Proovi uuesti.';

  @override
  String get generatePlanToday => 'Loo tänane plaan';

  @override
  String generatePlanForDate(Object date) {
    return 'Loo plaan: $date';
  }

  @override
  String get activationLevel => 'Aktiveerituse tase';

  @override
  String get noWeekTemplate => 'Nädalamallita';

  @override
  String get restrictionsToday => 'Tänased piirangud (valikuline)';

  @override
  String restrictionsForDate(Object date) {
    return 'Piirangud: $date (valikuline)';
  }

  @override
  String get restrictionsHint =>
      'Nt: Enne kella 10 koosolekuid pole… (TI loeb seda)';

  @override
  String get generatePlan => 'Loo plaan';

  @override
  String get startOverTitle => 'Kas alustada otsast?';

  @override
  String get startOverBody => 'Praegune plaan asendatakse.';

  @override
  String get previousDay => 'Eelmine päev';

  @override
  String get nextDay => 'Järgmine päev';

  @override
  String get noPlanToday => 'Tänaseks plaani pole';

  @override
  String noPlanForDate(Object date) {
    return 'Plaani pole: $date';
  }

  @override
  String get noPlanHint => 'Loo isikupärastatud plaan,\net oma päeva alustada.';

  @override
  String get generating => 'Loomine…';

  @override
  String get generateMyPlanToday => 'Loo minu tänane plaan';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Loo minu plaan: $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Plaanist jäänud $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done/$total plokki',
      one: '$done/$total plokk',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Täna ei mahu';

  @override
  String get addError => 'Lisamine ebaõnnestus. Proovi uuesti.';

  @override
  String get onlyTodayBlocks => 'Saad märkida ainult tänaseid plokke.';

  @override
  String get howThisScheduleWasMade => 'Kuidas see ajakava koostati';

  @override
  String get adjusting => 'Kohandamine…';

  @override
  String get adjustPlan => 'Kohanda plaani';

  @override
  String get adjustHint => 'Nt: Vii treening pärastlõunasse, lisa uinak…';

  @override
  String get applyAdjustment => 'Rakenda kohandus';

  @override
  String get startOver => 'Alusta otsast';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Plokk kattus püsikohustusega (\"$description\", $time) ja eemaldati.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Tehisintellekt liigutas, lühendas või eemaldas püsikohustuse (\"$description\", $time); see taastati automaatselt.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Sinu ajakava on täna täis: leia aeg tegevusele \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eemaldati $count plokki, mis polnud sinu näitajad.',
      one: 'Eemaldati $count plokk, mis polnud sinu näitaja.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Pakkujale $provider pole API-võtit määratud. Lisa see seadetes, et TI-ga plaane luua.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Tehisintellekt andis ootamatus vormingus vastuse. Proovi uuesti.';

  @override
  String errorAiService(Object code) {
    return 'TI-teenus tagastas vea (kood $code). Proovi mõne minuti pärast uuesti.';
  }

  @override
  String get errorAiUnreadable =>
      'Tehisintellekt andis vastuse, millest ei saanud aru. Proovi uuesti.';

  @override
  String get errorAiTimeout =>
      'TI-päring võttis liiga kaua aega. Proovi uuesti.';

  @override
  String get errorAiConnection =>
      'TI-teenusega ei õnnestunud ühendust luua. Kontrolli internetiühendust ja proovi uuesti.';

  @override
  String get errorUnexpected => 'Tekkis ootamatu viga. Proovi uuesti.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktiveerituse tase tõsteti tasemele \"$level\" eelseisva sündmuse tõttu.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Näitajad vajavad täna $needed min, kuid saadaval on ainult $available min; $missing min puudu.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontekstivahetused: $count (max $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktiivne aeg ($active min) alla miinimumi ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktiivne aeg ($active min) üle maksimumi ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Ajakava koostati rakenduses ilma TI-ta: esmalt püsikohustused ja sündmused; seejärel iga eesmärk ühe katkematu plokina, enim maha jäänud esimesena';

  @override
  String localPlanPeak(Object time) {
    return ', vaimne töö energiatipus ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' ja treening energia madalseisus ($time)';
  }

  @override
  String get templateAiButton => 'Kirjuta minu ajakava';

  @override
  String get templateAiTitle => 'Kirjelda oma püsivat ajakava';

  @override
  String get templateAiHint =>
      'Nt: Töö 8:00–17:00 esmaspäevast reedeni, jõusaal teisipäeval ja neljapäeval 19:00–20:30';

  @override
  String get templateAiCreate => 'Loo plokid';

  @override
  String templateAiAdded(int count) {
    return 'Lisatud plokke: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Kattumise tõttu lisamata: $count';
  }

  @override
  String get templateAiNone =>
      'Ajakava ei leitud. Proovi päevade ja kellaaegadega.';

  @override
  String get templateAiOrImage =>
      'Või lisa foto või ekraanipilt oma ajakavast.';

  @override
  String get templateAiGallery => 'Galerii';

  @override
  String get templateAiCamera => 'Kaamera';

  @override
  String get templateAiImageAdded => 'Pilt lisatud';

  @override
  String get templateAiImageRemove => 'Eemalda pilt';

  @override
  String get eventsSearchPremiumOnly =>
      'Selle funktsiooni kasutamiseks on vaja Premiumit. Premium leiab sinu lähedalt päris üritusi, mis on seotud sinu eesmärkidega.';

  @override
  String get eventsSearchSeePremium => 'Vaata Premiumit';

  @override
  String get eventsPremiumTeaserTitle => 'Sündmused sinu eesmärkidele';

  @override
  String get eventsPremiumTeaserText =>
      'Premiumiga saad teada kõigist sinu eesmärkidega seotud päris sündmustest (turniirid, keelevahetused, rahvajooksud…) sinu lähedal või veebis, koos kuupäeva ja lingiga, ja lisad need ühe puudutusega oma plaani.';

  @override
  String get aiChoiceTitle => 'Millist tehisintellekti soovid kasutada?';

  @override
  String get aiChoiceText => 'Saad seda igal ajal muuta: Seaded → TI.';

  @override
  String get aiModeDuaStella => 'DuaStella TI';

  @override
  String get aiModeDuaStellaText =>
      'Midagi pole vaja seadistada: TI töötab meie serveris. Vajab kontot ja Premiumit.';

  @override
  String get aiModeOwnKey => 'Minu oma võti';

  @override
  String get aiModeOwnKeyText =>
      'Kleebi oma Anthropicu või OpenAI võti. Maksad selle eest ise ja see salvestatakse ainult selles telefonis.';

  @override
  String get aiModeLater => 'Hiljem';

  @override
  String get aiModeLaterText =>
      'Rakendus töötab ka ilma TI-ta, reeglite põhjal tehtud plaanidega. Saad seda muuta: Seaded → TI.';

  @override
  String get aiKeyCheck => 'Kontrolli ja salvesta';

  @override
  String get aiKeyChecking => 'Kontrollin…';

  @override
  String get aiKeyValid => 'Võti töötab ja on salvestatud';

  @override
  String get aiKeyInvalid =>
      'See võti ei tööta. Kontrolli seda ja proovi uuesti.';

  @override
  String get errorAiOff => 'TI pole valitud. Vali see jaotises Seaded → TI.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStella TI vajab kontot. Logi sisse seadetest.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStella TI on osa Premiumist. Hangi Premium või kasuta oma võtit: Seaded → TI.';

  @override
  String get notNow => 'Mitte praegu';

  @override
  String get planFree => 'Tasuta';

  @override
  String get planFreeDetail =>
      'Eesmärgid, rutiinid, aasta kuupäevad, päevaplaanid ja meeldetuletused, igaveseks tasuta. Plaanid reeglite järgi või sinu oma võtmega.';

  @override
  String get onboardingAccountRequiredTitle => 'Sinu konto';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStella TI töötab meie serveri kaudu, seega on vaja kontot. Logi sisse Google\'i või oma e-postiga.';

  @override
  String get onboardingPlansTitle => 'Vali oma pakett';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStella TI vajab Premiumit. Vali mõni muu TI valik.';

  @override
  String get onboardingSignInTitle => 'Loo oma konto';

  @override
  String get onboardingSignInText =>
      'Alustamiseks logi sisse. Sinu esimene TI näide on meie kulul.';

  @override
  String get demoTitle => 'Mis on üks sinu eesmärk?';

  @override
  String get demoText =>
      'Ükskõik mis: suur, väike või natuke naljakas. Kirjuta see ja vaata, kuidas DuaStella selle teoks teeks.';

  @override
  String get demoHint => 'nt Rääkida enne suve itaalia keelt';

  @override
  String get demoButton => 'Näita';

  @override
  String get demoLoading => 'Planeerin sinu eesmärki…';

  @override
  String demoBy(String date) {
    return 'Hiljemalt $date';
  }

  @override
  String get demoMetricsTitle => 'Mõõdetavad tegevused';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · igaüks $minutes min';
  }

  @override
  String get demoStepsTitle => 'Etapid';

  @override
  String get demoSavedForLater =>
      'Kui seadistad oma eesmärke, on see salvestamiseks valmis.';

  @override
  String get demoUsed => 'Oled oma tasuta näite juba kasutanud.';

  @override
  String get demoError =>
      'Me ei saanud sinu näidet luua. Proovi uuesti või kirjuta eesmärk teisiti.';

  @override
  String get demoSkip => 'Jäta vahele';

  @override
  String get starterTitle => 'Alusta mallist';

  @override
  String get starterHint =>
      'Üks puudutus täidab kõik. Muuda, mida tahad, ja salvesta.';

  @override
  String get starterHoursApplied => 'Täidetud. Kontrolli aegu ja salvesta.';

  @override
  String get starterStudent => 'Õpilane';

  @override
  String get starterOffice => 'Kontor 9–17';

  @override
  String get starterShift => 'Vahetustega töö (6–14)';

  @override
  String get starterFreelancer => 'Vabakutseline';

  @override
  String get starterBlockClasses => 'Tunnid';

  @override
  String get starterBlockShift => 'Vahetus';

  @override
  String get starterObjLanguage => 'Õppida keelt';

  @override
  String get starterObjRun => 'Joosta 10 km';

  @override
  String get starterObjExam => 'Sooritada eksam';

  @override
  String get starterObjReading => 'Lugeda 6 raamatut';

  @override
  String get starterMetricLessons => 'Keeletunnid';

  @override
  String get starterMetricRuns => 'Treeningjooksud';

  @override
  String get starterMetricStudy => 'Õppimiskorrad';

  @override
  String get starterMetricReading => 'Lugemiskorrad';

  @override
  String get starterUnitLessons => 'tundi';

  @override
  String get starterUnitRuns => 'jooksu';

  @override
  String get starterUnitSessions => 'korda';

  @override
  String get starterUnitBooks => 'raamatut';

  @override
  String get guideFreeTimeTotal => 'nädalas sinu eesmärkide jaoks';

  @override
  String get guideFitTitle => 'Kas sinu eesmärgid mahuvad?';

  @override
  String get guideFitFits =>
      'Mahuvad. Plaanid jaotavad töö sinu vaba aja peale.';

  @override
  String get guideFitTight =>
      'On tihe. Saab, aga väikese varuga: iga kaotatud päev annab tunda.';

  @override
  String get guideFitNoFit =>
      'Nii need ei mahu. Lükka tähtaeg edasi, vähenda sihti või eemalda üks eesmärk.';

  @override
  String get guideFitReview => 'Vaata eesmärgid üle';

  @override
  String get guideContinueAnyway => 'Jätka ikkagi';

  @override
  String get demoUnavailable =>
      'Tehisaru näide pole praegu saadaval. Puuduta Jäta vahele, et jätkata: eesmärgid saad seada hiljem.';

  @override
  String get demoBusy =>
      'Tehisaru on praegu hõivatud. Proovi minuti pärast uuesti või puuduta Jäta vahele.';

  @override
  String get demoLoadingProfile =>
      'Kujutan ette kedagi, kes on selle juba saavutanud…';

  @override
  String get demoLoadingActions =>
      'Teen sellest tegevused, mida saad korrata ja mõõta…';

  @override
  String get demoLoadingSteps => 'Sean sammud järjekorda…';

  @override
  String get introHoursTitle => 'Millal su päev algab ja lõpeb?';

  @override
  String get introHoursText =>
      'Puuduta, et määrata, millal ärkad ja millal magama lähed.';

  @override
  String get introHoursAwake => 'ärkvel iga päev';

  @override
  String get introHoursNote =>
      'Sinu plaanid algavad 30 minutit pärast ärkamist ja lõpevad 30 minutit enne magamaminekut. Seadetes saad seda täpsustada.';

  @override
  String get introHoursTooShort =>
      'Jäta ärkamise ja magamamineku vahele vähemalt 2 tundi.';

  @override
  String get introWeekTitle => 'Milline on sinu tavaline nädal?';

  @override
  String introWeekText(String tab) {
    return 'Vali see, mis on sinu omale kõige sarnasem. Iga plokki saad hiljem muuta jaotises „$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Sul on juba püsinädal. Selle plokke saad kohandada siin või hiljem.';

  @override
  String get introWeekAdjust => 'Kohanda plokke';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal” vajab umbes $time nädalas.';
  }

  @override
  String get introGoalFits => 'Mahub, varuga.';

  @override
  String get introGoalTight =>
      'Mahub, aga napilt: iga kaotatud päev annab tunda.';

  @override
  String get introGoalNoFit =>
      'Nii see ei mahu. Salvestades saad tähtaega edasi lükata või sihti vähendada.';

  @override
  String get aiRecommended => 'Soovitatud';

  @override
  String get recapTitle => 'Eilne edasiminek';

  @override
  String get recapIntro =>
      'Seda tegid eile ja nii palju lähemale see sind viis:';

  @override
  String recapReps(String done, String progress) {
    return '$done eile · nüüd $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · eesmärk $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% eesmärgile lähemal';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% selle näitaja sihile lähemal';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Eesmärk · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Läheme';

  @override
  String get catchUpTitle => 'Järele jõudmine';

  @override
  String get catchUpIntro =>
      'Kuidas läksid need viimaste päevade plokid? Sinu edenemine parandatakse enne tänase päeva planeerimist.';

  @override
  String get catchUpDone => 'Tehtud';

  @override
  String get catchUpPart => 'Osaliselt';

  @override
  String get catchUpSkipped => 'Vahele jäetud';

  @override
  String catchUpReps(String count) {
    return 'Plaanis $count kordust';
  }

  @override
  String get catchUpRepsDone => 'Tehtud kordused';

  @override
  String get catchUpContinue => 'Planeeri täna';

  @override
  String get reviewChip => 'Näitajad tehtud · kuidas läks?';

  @override
  String get reviewAchievedChip => 'Saavutatud';

  @override
  String get reviewMissedChip => 'Saavutamata';

  @override
  String get reviewTitle => 'Kõik näitajad tehtud 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Kas saavutasid eesmärgi „$goal“?';
  }

  @override
  String get reviewYes => 'Jah, saavutasin';

  @override
  String get reviewNo => 'Mitte päris';

  @override
  String get reviewWhatWrong => 'Mis läks valesti?';

  @override
  String get reviewWhatWrongHint =>
      'Nt tegin kõik tunnid läbi, aga ei suuda ikka vestlust pidada';

  @override
  String get reviewNewWithAi => 'Uus eesmärk AI-ga';

  @override
  String get reviewRetry => 'Proovin ise uuesti';

  @override
  String get reviewJustSave => 'Lihtsalt salvesta';

  @override
  String get reviewCongrats => 'Palju õnne! Eesmärk saavutatud.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Minu eesmärk oli „$goal“. Tegin kõik näitajad ära, aga ei saavutanud seda. Mis läks valesti: $note. Koosta mulle uus eesmärk, mis selle parandab.';
  }

  @override
  String get getsFasterWithPractice => 'Harjutades läheb kiiremini';

  @override
  String get getsFasterWithPracticeHint =>
      'Iga kordus võtab veidi vähem aega kui eelmine (kuni poole), nii mahub päeva rohkem';

  @override
  String get eventsLocationAsk =>
      'Kust sündmusi otsida? Kasutame seda ainult sündmuste otsinguks; saad seda muuta seadetes.';

  @override
  String get eventsUseMyLocation => 'Kasuta minu asukohta';

  @override
  String get eventsLocationFailed =>
      'Asukohta ei õnnestunud leida. Kirjuta oma linn.';

  @override
  String get eventsSearching =>
      'Otsime veebist sündmusi sinu eesmärkide jaoks… see võib võtta kuni minuti.';

  @override
  String get settingsGroupDay => 'Sinu päev';

  @override
  String get settingsGroupNotifications => 'Teavitused';

  @override
  String get settingsGroupCalendar => 'Kalender ja sündmused';

  @override
  String get settingsGroupAccount => 'Konto ja sünkroonimine';

  @override
  String get settingsGroupApp => 'Rakendus';

  @override
  String get eventFinderTitle => 'Leia üritusi';

  @override
  String get eventFinderSearch => 'Otsi';

  @override
  String get eventFinderAllGoals => 'Kõik eesmärgid';

  @override
  String get eventFinderWhen => 'Millal';

  @override
  String get eventFinderWhere => 'Kus';

  @override
  String get eventFinderAnyDay => 'Iga päev';

  @override
  String get eventFinderWeekdays => 'Nädalapäevad';

  @override
  String get eventFinderPeriod => 'Kuupäevad';

  @override
  String get eventFinderThisWeekend => 'See nädalavahetus';

  @override
  String get eventFinderNext2Weeks => 'Järgmised 2 nädalat';

  @override
  String get eventFinderThisMonth => 'See kuu';

  @override
  String get eventFinderNext3Months => 'Järgmised 3 kuud';

  @override
  String get eventFinderDistance => 'Kaugus';

  @override
  String get eventFinderAnyDistance => 'Iga kaugus';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Loend';

  @override
  String get eventFinderMap => 'Kaart';

  @override
  String get eventFinderOnline => 'Veebis';

  @override
  String get eventFinderEmpty =>
      'Vali millal, kus ja millised eesmärgid ning puuduta Otsi.';

  @override
  String get eventFinderNoMatch => 'Nende filtritega üritusi ei leitud.';

  @override
  String eventFinderAway(int km) {
    return '$km km kaugusel';
  }

  @override
  String get eventFinderApply => 'Rakenda';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Veebis või kaardilt puudu: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Selle eesmärgi jaoks pole veel üritusi. Puuduta Otsi, et neid leida.';

  @override
  String get eventFinderSeeAll => 'Vaata kõiki';

  @override
  String get generateMonth => 'Loo kuu';

  @override
  String generateMonthTitle(String month) {
    return 'Planeeri $month';
  }

  @override
  String get generateMonthIntro =>
      'Iga päev tänasest kuu lõpuni planeeritakse nagu üksik päev: sinu tunnid, vajalikud kordused, sündmused ja sinu nädalamall. Iga päev arvestab eelmiste päevade kordusi.';

  @override
  String get generateMonthKeepExisting => 'Jäta juba planeeritud päevad alles';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planeerin päeva $done/$total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Planeeritud päevi: $count';
  }

  @override
  String get generateMonthNothing => 'Selle kuu igal päeval oli juba plaan.';

  @override
  String get settingsWhatsNew => 'Mis on uut';

  @override
  String get changelogLoadError =>
      'Uudiseid ei õnnestunud laadida. Proovi uuesti.';

  @override
  String get changelogViewOnWebsite => 'Vaata veebisaidil';

  @override
  String get settingsFeedback => 'Saada tagasisidet / Teata probleemist';

  @override
  String get feedbackTypeFeedback => 'Tagasiside';

  @override
  String get feedbackTypeProblem => 'Probleem';

  @override
  String get feedbackMessage => 'Sõnum';

  @override
  String get feedbackMessageRequired => 'Palun kirjuta sõnum.';

  @override
  String get feedbackEmail => 'E-post vastuseks (valikuline)';

  @override
  String get feedbackSend => 'Saada';

  @override
  String get feedbackSent => 'Aitäh! Sinu sõnum on saadetud.';

  @override
  String get feedbackSendError => 'Sõnumit ei õnnestunud saata. Proovi uuesti.';

  @override
  String get feedbackAttachSettings => 'Lisa minu plaani seaded (anonüümselt)';

  @override
  String get feedbackAttachedPreview => 'Saadetakse koos sõnumiga:';

  @override
  String get eventAiButton => 'Kirjuta minu sündmus';

  @override
  String get eventAiTitle => 'Kirjelda oma sündmust';

  @override
  String get eventAiHint =>
      'Nt linnamaraton 15. märtsil kell 9:00, ettevalmistuseks kulub kuu. Hambaarst järgmisel reedel kell 17:00.';

  @override
  String get eventAiFilled => 'Täidetud. Kontrolli ja salvesta.';

  @override
  String get eventAiNoDate =>
      'Täidetud, kuid kuupäev puudus: vali see ja salvesta.';

  @override
  String get eventAiNone => 'Sündmust ei leitud. Proovi nime ja kuupäevaga.';

  @override
  String get eventAiManyTitle => 'Kas lisada need sündmused?';

  @override
  String eventAiAdded(int count) {
    return 'Lisatud sündmusi: $count';
  }

  @override
  String get eventAiChooseDate => 'Vali kuupäev';

  @override
  String get eventAiManual => 'Täida käsitsi';

  @override
  String get eventAiOneTitle => 'Kas lisada see sündmus?';

  @override
  String get eventAiEdit => 'Muuda';

  @override
  String get catchUpAllDone => 'Kõik tehtud';

  @override
  String get catchUpAllSkipped => 'Kõik vahele jäetud';

  @override
  String get indicatorWhen => 'Millal';

  @override
  String get indicatorWhenHint =>
      'Plaan paigutab selle ainult nendele tundidele.';

  @override
  String get whenAnyTime => 'Igal ajal';

  @override
  String get whenMorning => 'Hommikul';

  @override
  String get whenAfternoon => 'Pärastlõunal';

  @override
  String get whenEvening => 'Õhtul';

  @override
  String get whenCustom => 'Kindlad tunnid';

  @override
  String get indicatorWhenTooShort => 'Need tunnid on lühemad kui üks kordus.';

  @override
  String get indicatorPriority => 'Prioriteet selles eesmärgis';

  @override
  String get indicatorPriorityHint =>
      'See tuleb enne selle eesmärgi teisi näitajaid ja kasutab esimesena selle vaba aega. Teised eesmärgid ei muutu.';

  @override
  String get settingsSameDay => 'Iga päev sama';

  @override
  String get settingsSameDayHint =>
      'Uued plaanid hoiavad iga näitaja samal ajal nagu sinu viimasel sarnasel päeval. Kui üks saab valmis, võtab selle koha sama eesmärgi teine näitaja.';

  @override
  String get settingsTheme => 'Välimus';

  @override
  String get settingsThemeDark => 'Tume';

  @override
  String get settingsThemeLight => 'Hele';

  @override
  String get settingsContactHint =>
      'Midagi ei tööta või on sul idee? Loen iga sõnumit.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Eelistad e-posti? Kirjuta aadressil $email';
  }

  @override
  String get feedbackSendByEmail => 'Saada hoopis e-postiga';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'E-posti rakendust ei leitud. Aadress $email kopeeriti.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: tagasiside';

  @override
  String get goalTreeTitle => 'Eesmärgipuu';

  @override
  String get goalTreeOpen => 'Vaata eesmärgipuud';

  @override
  String get goalTreeOpenHint => 'Kuhu sa liigud ja mida oled juba saavutanud';

  @override
  String get goalTreeStart => 'Algus';

  @override
  String get goalTreeReached => 'Saavutatud';

  @override
  String get goalTreeHere => 'Sa oled siin';

  @override
  String get goalTreeAhead => 'Tulekul';

  @override
  String get goalTreeLocked => 'Tuleb pärast praegust sammu';

  @override
  String goalTreeIndicator(String name) {
    return 'Näitaja: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done / $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Jäänud $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% teest';
  }

  @override
  String get goalTreeHint =>
      'Lohista liikumiseks, näpista suumimiseks. Puuduta sammu, et seda näha.';

  @override
  String get goalTreeRecenter => 'Mine sinna, kus oled';

  @override
  String get goalTreeShowAll => 'Vaata kogu puud';

  @override
  String get goalTreeNoPath =>
      'Mõnel näitajal pole veel teed, nii et nende haru näitab ainult näitajat.';

  @override
  String get goalTreeNoJoins =>
      'Sinu näitajad ei liitu veel, nii et iga juur viib otse eesmärgini.';

  @override
  String get goalTreeGenerate => 'Loo tee';

  @override
  String get goalTreeGenerated => 'Tee on loodud';

  @override
  String get goalTreeRegenerate => 'Loo tee uuesti';

  @override
  String get goalTreeFixHint => 'Kas see osa sobib sulle?';

  @override
  String get goalTreeAlreadyDone => 'Juba tehtud';

  @override
  String get goalTreeTooVague => 'Liiga ähmane, jaga see';

  @override
  String get goalTreeNotForMe => 'Pole minu jaoks, muu viis';

  @override
  String get goalTreeUpdated => 'Puu uuendatud';

  @override
  String get goalTreeRebuildTitle => 'Kas jagada eesmärk uuesti osadeks?';

  @override
  String get goalTreeRebuildBody =>
      'AI teeb puu uuesti, nii lihtsalt kui saab, ja selle osad asendavad selle eesmärgi näitajad. Neile kirja pandud edenemine kaob.';

  @override
  String get planGoalsChanged =>
      'Sinu eesmärgid on pärast selle plaani tegemist muutunud, seega on mõned plokid sammude jaoks, mida enam pole.';

  @override
  String get planGoalsChangedRemake => 'Tee tänane plaan uuesti';

  @override
  String indicatorBy(String date) {
    return '$date-ks';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent% maas';
  }
}
