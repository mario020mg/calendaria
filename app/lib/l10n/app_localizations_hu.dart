// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Valami hiba történt. Próbáld újra.';

  @override
  String get offlineBadge =>
      'Offline · az adataid ezen az eszközön vannak mentve';

  @override
  String get activationRecovery => 'Pihenőnap';

  @override
  String get activationSoft => 'Laza tempó';

  @override
  String get activationNormal => 'Átlagos nap';

  @override
  String get activationIntense => 'Intenzív nap';

  @override
  String get activationSprint => 'Hajrá mód';

  @override
  String get actionWork => 'Munka';

  @override
  String get actionMeeting => 'Megbeszélés';

  @override
  String get actionExercise => 'Edzés';

  @override
  String get actionMeal => 'Étkezés';

  @override
  String get actionLearning => 'Tanulás';

  @override
  String get actionAdmin => 'Ügyintézés';

  @override
  String get actionCreative => 'Kreatív';

  @override
  String get actionRest => 'Pihenés';

  @override
  String get actionFree => 'Szabad';

  @override
  String get actionCommute => 'Utazás';

  @override
  String get actionPersonal => 'Személyes';

  @override
  String get slotMorning => 'Egész délelőtt';

  @override
  String get slotAfternoon => 'Egész délután';

  @override
  String get slotEvening => 'Egész este';

  @override
  String get slotAllDay => 'Egész nap';

  @override
  String get navToday => 'Ma';

  @override
  String get navObjectives => 'Célok';

  @override
  String get navEvents => 'Események';

  @override
  String get navWeek => 'Hét';

  @override
  String get navSettings => 'Beállítások';

  @override
  String get discardChangesTitle => 'Elveted a módosításokat?';

  @override
  String get discardChangesBody => 'A nem mentett módosítások elvesznek.';

  @override
  String get cancel => 'Mégse';

  @override
  String get discard => 'Elvetés';

  @override
  String get difficultyEasy => 'Könnyű';

  @override
  String get difficultyModerate => 'Közepes';

  @override
  String get difficultyHard => 'Nehéz';

  @override
  String get difficultyVeryHard => 'Nagyon nehéz';

  @override
  String get difficultyUnreachable => 'Elérhetetlen';

  @override
  String get difficultyTitle => 'Nehézség';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mutató határideje lejárt, és nincsenek készen.',
      one: '$count mutató határideje lejárt, és nincs kész.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return '$date előtt már nincs szabadidőd.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'A határidőig ($date) a szabadidőd $pct%-ára van szükséged: nem fér bele.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'A határidőig ($date) a szabadidőd $pct%-át használod fel.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esemény a határidők előtt',
      one: '$count esemény a határidők előtt',
      zero: 'Nincs esemény a határidők előtt',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esemény a határidők előtt ($time lefoglalva)',
      one: '$count esemény a határidők előtt ($time lefoglalva)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Napi $time kell';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'A fix beosztás után napi $time szabadidőd van';
  }

  @override
  String perDay(Object amount) {
    return '$amount/nap';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/nap²';
  }

  @override
  String get ofGoal => 'a célból';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap',
      one: '$count nap',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Haladási sebesség: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Haladás gyorsulása: $value';
  }

  @override
  String get requiredLabel => 'Szükséges:';

  @override
  String get onTrack => 'Terv szerint';

  @override
  String get behind => 'Lemaradásban';

  @override
  String get breakdownTitle => 'A mai terv';

  @override
  String breakdownShort(Object time) {
    return '$time hiányzik · a legsürgősebb előre';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return '$needed kell a(z) $free szabadidőből';
  }

  @override
  String get breakdownStepTime => 'Rendelkezésre álló idő';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time aktív';
  }

  @override
  String get breakdownStepReps => 'Mai ismétlések';

  @override
  String get breakdownNothingDue => 'Mára nincs teendő';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining maradt, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Szükséges idő';

  @override
  String breakdownTotal(Object time) {
    return 'Összesen: $time';
  }

  @override
  String get breakdownStepEvents => 'Események';

  @override
  String get breakdownNoEvents => 'Ma nincs';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time lefoglalva';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: nincs időtartam, te találod meg az időt';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Készülj fel: $name ($count nap múlva)',
      one: 'Készülj fel: $name ($count nap múlva)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Függő teendők: $name';
  }

  @override
  String get breakdownStepFixed => 'Fix beosztás';

  @override
  String get breakdownNoFixed => 'Nincs fix beosztás';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'határidő volt: $date';
  }

  @override
  String get breakdownDeadlineToday => 'határidő ma';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'eddig: $date, $count nap',
      one: 'eddig: $date, $count nap',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Szabad a mutatókra';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time események';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fix';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nincs elég idő: $time hiányzik, a legsürgősebb megy előre';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Minden belefér, $time marad';
  }

  @override
  String get blockMarkDone => 'Megjelölés készként';

  @override
  String get blockMoveLater => 'Áthelyezés későbbre';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Tedd későbbre: \"$label\"';
  }

  @override
  String get blockSkip => 'Blokk kihagyása';

  @override
  String blockSkipRequest(Object label) {
    return 'Töröld a(z) \"$label\" blokkot, és töltsd ki a helyét';
  }

  @override
  String get templatesLoadError =>
      'Nem sikerült betölteni a hétsablonokat. Próbáld újra.';

  @override
  String get templatesTitle => 'Hétsablon';

  @override
  String get templatesSubtitle => 'A referenciaheted';

  @override
  String get templatesNew => 'Új hétsablon';

  @override
  String get templatesEmpty => 'Nincsenek hétsablonok.';

  @override
  String get templatesEmptyHint =>
      'Jelöld meg a fix elfoglaltságaidat; a napi terv soha nem fedi át őket.';

  @override
  String get objectivesLoadError =>
      'Nem sikerült betölteni a célokat. Próbáld újra.';

  @override
  String get objectivesCreateWithAi => 'Létrehozás MI-vel';

  @override
  String get objectivesNew => 'Új cél';

  @override
  String get objectivesEmpty => 'Még nincsenek célok.';

  @override
  String get objectivesEmptyHint => 'Tűzz ki egy mérhető célt határidővel.';

  @override
  String get objectivesWriteSeveralWithAi => 'Írj többet MI-vel';

  @override
  String get planMonthly => 'Havi';

  @override
  String get planMonthlyPrice => '4,99 € / hó';

  @override
  String get planMonthlyDetail => 'Bármikor lemondható.';

  @override
  String get planYearly => 'Éves';

  @override
  String get planYearlyPrice => '39,99 € / év';

  @override
  String get planYearlyDetail => 'Havi 3,33 €-nak felel meg.';

  @override
  String get planYearlyBadge => '33% megtakarítás';

  @override
  String get planLifetime => 'Örökös';

  @override
  String get planLifetimePrice => '99,99 € egyszeri';

  @override
  String get planLifetimeDetail => 'Egyszeri fizetés, megújítás nélkül.';

  @override
  String get premiumBenefit1 => 'Korlátlan MI-s napi tervek';

  @override
  String get premiumBenefit2 => 'Javaslatok, ha egy cél lemarad';

  @override
  String get premiumFreePromise =>
      'Minden tervezési és emlékeztető funkció örökre ingyenes marad. A Prémium csak a DuaStella által futtatott MI-t fedezi.';

  @override
  String get premiumActivated => 'Prémium aktiválva! Köszönjük.';

  @override
  String get premiumNoPaymentYet =>
      'Még nem találtunk fizetést. Ha most fizettél, várj néhány másodpercet.';

  @override
  String get premiumCheckFailed =>
      'Nem sikerült ellenőrizni az előfizetést. Ellenőrizd a kapcsolatot.';

  @override
  String get premiumCompleteInBrowser =>
      'Fejezd be a fizetést a böngészőben, majd térj vissza az alkalmazásba az aktiváláshoz.';

  @override
  String get premiumLinkCopied =>
      'Nem sikerült megnyitni a böngészőt. A fizetési linket a vágólapra másoltuk.';

  @override
  String get premiumPaymentFailed =>
      'Nem sikerült befejezni a fizetést. Próbáld újra.';

  @override
  String get premiumPending =>
      'A Google Play a fizetésre vár. A Premium azonnal bekapcsol, amint befejeződik.';

  @override
  String get premiumOtherAccount =>
      'Ez a vásárlás egy másik DuaStella-fiókhoz tartozik. Jelentkezz be azzal a fiókkal a használatához.';

  @override
  String get premiumStoreUnavailable =>
      'A Google Play nem érhető el ezen az eszközön.';

  @override
  String get premiumManage => 'Kezelés';

  @override
  String get premiumActive => 'Prémium aktív';

  @override
  String get premiumThanks => 'Köszönjük, hogy támogatod a Duastellát.';

  @override
  String premiumThanksPlan(Object plan) {
    return '$plan csomag. Köszönjük, hogy támogatod a Duastellát.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Váltsd a céljaidat napi ismétlésekre.';

  @override
  String get processing => 'Feldolgozás…';

  @override
  String get continueLabel => 'Tovább';

  @override
  String get checking => 'Ellenőrzés…';

  @override
  String get premiumAlreadyPaid => 'Már fizettem: előfizetés ellenőrzése';

  @override
  String get aiModelEmpty => 'A modell nem lehet üres.';

  @override
  String get aiSavedMissingKey =>
      'Beállítások mentve. Az MI használatához még API-kulcs kell.';

  @override
  String get settingsSaved => 'Beállítások mentve';

  @override
  String get saveError => 'Nem sikerült menteni. Próbáld újra.';

  @override
  String get settingsLoadError => 'Nem sikerült betölteni a beállításokat.';

  @override
  String get retry => 'Újra';

  @override
  String get aiProviderTitle => 'MI-szolgáltató';

  @override
  String get saving => 'Mentés…';

  @override
  String get save => 'Mentés';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API-kulcs';
  }

  @override
  String get aiModelLabel => 'Modell';

  @override
  String get settingsWindowError => 'A nap végének a kezdete után kell lennie.';

  @override
  String get settingsUsableHours => 'Használható órák';

  @override
  String get settingsDefaultActivation => 'Alapértelmezett aktiváltság';

  @override
  String get settingsAdvanced => 'Speciális beállítások';

  @override
  String get settingsContextSwitches => 'Kontextusváltások';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. naponta: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Átállási puffer: $minutes perc';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Csúcs kezdete';

  @override
  String get settingsPeakEnd => 'Csúcs vége';

  @override
  String get settingsValleyStart => 'Mélypont kezdete';

  @override
  String get settingsValleyEnd => 'Mélypont vége';

  @override
  String get active => 'Aktív';

  @override
  String get templateWhatTitle => 'Mit fogsz csinálni?';

  @override
  String get templateWhatHint => 'pl. Tanulás a vizsgára';

  @override
  String get next => 'Tovább';

  @override
  String get category => 'Kategória';

  @override
  String get back => 'Vissza';

  @override
  String get templateWhenTitle => 'Hány órakor?';

  @override
  String get start => 'Kezdés';

  @override
  String get end => 'Vége';

  @override
  String get endAfterStart => 'A befejezésnek a kezdés után kell lennie';

  @override
  String templateOverlaps(Object days) {
    return 'Átfed egy meglévő blokkal: $days';
  }

  @override
  String get templateRepeatOn => 'Ismétlés:';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get templateNameRequired => 'A hétsablon neve kötelező.';

  @override
  String get templateDeleteTitle => 'Törlöd a hetet?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" és minden blokkja végleg törlődik.';
  }

  @override
  String get delete => 'Törlés';

  @override
  String get templateDeleteError =>
      'Nem sikerült törölni a hétsablont. Próbáld újra.';

  @override
  String get templateNameHint => 'Hétsablon neve…';

  @override
  String get templateDeleteTooltip => 'Hétsablon törlése';

  @override
  String get templateNoBlocks => 'Ezen a napon nincs blokk';

  @override
  String get templateNoBlocksHint =>
      'Koppints az \"Új blokk\" gombra a fix elfoglaltságaid hozzáadásához.';

  @override
  String get templateDeleteBlock => 'Blokk törlése';

  @override
  String get templateNewBlock => 'Új blokk';

  @override
  String get eventsLoadError =>
      'Nem sikerült betölteni az eseményeket. Próbáld újra.';

  @override
  String get eventsSubtitle => 'Az év fontos dátumai';

  @override
  String get eventsNew => 'Új esemény';

  @override
  String get eventsEmpty => 'Nincsenek éves események';

  @override
  String get eventsEmptyHint =>
      'Adj hozzá születésnapokat, évfordulókat\nés más ismétlődő dátumokat.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap felkészülés',
      one: '$count nap felkészülés',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teendő',
      one: '$count teendő',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Új utólagos teendő';

  @override
  String get description => 'Leírás';

  @override
  String get eventPostActionHint => 'pl. Köszönőlevél küldése';

  @override
  String get eventDeadlineHours => 'Határidő (óra)';

  @override
  String get enterNumberAboveZero => 'Adj meg 0-nál nagyobb számot';

  @override
  String get eventActionType => 'Teendő típusa';

  @override
  String get add => 'Hozzáadás';

  @override
  String get eventDelete => 'Esemény törlése';

  @override
  String deleteConfirmBody(Object name) {
    return 'Törlöd ezt: \"$name\"? Ez nem vonható vissza.';
  }

  @override
  String get remove => 'Törlés';

  @override
  String get deleteError => 'Nem sikerült törölni. Próbáld újra.';

  @override
  String get eventEdit => 'Esemény szerkesztése';

  @override
  String get name => 'Név';

  @override
  String get eventNameHint => 'pl. Éves értekezlet';

  @override
  String get requiredField => 'Kötelező';

  @override
  String get eventDate => 'Dátum';

  @override
  String get eventAnnual => 'Minden évben';

  @override
  String get eventOneOff => 'Csak egyszer';

  @override
  String get eventsSearchNow => 'Események keresése most';

  @override
  String eventsSearchDone(int count) {
    return 'Talált javasolt események: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Előbb adj hozzá egy célt a kapcsolódó események kereséséhez.';

  @override
  String get eventsSearchLimit =>
      'Elérted az eseménykeresések korlátját. Próbáld újra később.';

  @override
  String get settingsEventLocation => 'Események helyszíne';

  @override
  String get settingsCity => 'Város';

  @override
  String get settingsCityHint => 'pl. Budapest';

  @override
  String get settingsOnlineOnly => 'Csak online események';

  @override
  String get eventsSearchError =>
      'Nem sikerült eseményeket keresni. Próbáld újra.';

  @override
  String get eventsSuggested => 'Javasolt';

  @override
  String get eventsSuggestedAdd => 'Hozzáadás';

  @override
  String get eventsSuggestedAdded => 'Az esemény bekerült az eseményeid közé';

  @override
  String get eventsSuggestedAddError => 'Nem sikerült hozzáadni az eseményt.';

  @override
  String get eventsSuggestedOpenLink => 'Link megnyitása';

  @override
  String get eventsSuggestedOpenError => 'Nem sikerült megnyitni a linket.';

  @override
  String get eventSlot => 'Napszak';

  @override
  String get eventSlotHelper => 'Lefoglalja ezt a napszakot a tervben.';

  @override
  String get eventNoSlot => 'Nincs napszak';

  @override
  String get duration => 'Időtartam';

  @override
  String get eventDurationHelper =>
      'Ez az idő lefoglalódik a napi tervben. Időtartam nélkül: te találod meg az időt.';

  @override
  String get noDuration => 'Nincs időtartam';

  @override
  String get eventDurationCustom => 'Egyéni…';

  @override
  String get durationHoursLabel => 'Óra';

  @override
  String get durationMinutesLabel => 'Perc';

  @override
  String get eventDurationInvalid =>
      'Adj meg 1 perc és 24 óra közötti időtartamot';

  @override
  String get eventPrepDaysLabel => 'Felkészülési napok';

  @override
  String get enterNumberAtLeastZero => 'Adj meg ≥ 0 számot';

  @override
  String get moreOptions => 'További lehetőségek';

  @override
  String get goalColor => 'A cél színe';

  @override
  String get eventMinActivation => 'Minimális aktiváltsági szint';

  @override
  String get eventNoMinimum => 'Nincs minimum';

  @override
  String get notes => 'Jegyzetek';

  @override
  String get eventPostActions => 'Utólagos teendők';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours órával utána';
  }

  @override
  String get eventDeletePostAction => 'Utólagos teendő törlése';

  @override
  String get eventAddPostAction => 'Utólagos teendő hozzáadása';

  @override
  String get upcomingLoadError =>
      'Nem sikerült betölteni a következő hónapokat. Próbáld újra.';

  @override
  String get upcomingTitle => 'Következő hónapok';

  @override
  String get upcomingLegendEvent => 'Esemény';

  @override
  String get upcomingLegendPlan => 'Mentett terv';

  @override
  String get upcomingLegendFinish => 'Mutató teljesítve';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Ismétlései elkészülnek: $date';
  }

  @override
  String get upcomingNoEvents => 'Ebben a hónapban nincs esemény';

  @override
  String get builderNoneFound =>
      'Nem találtam célokat a szövegben. Írj egy kicsit többet mindegyikről.';

  @override
  String get builderIntro =>
      'Írd le a céljaidat, ahogy eszedbe jutnak: soronként egyet vagy mindet együtt. Az MI mindegyiket létrehozza a mutatóival.';

  @override
  String get builderHint =>
      'Lefogyni 5 kg-ot nyárig\nElolvasni 12 könyvet idén\nMegtanulni gyorsúszni';

  @override
  String get builderCreating => 'Létrehozás…';

  @override
  String get builderCreate => 'Célok létrehozása';

  @override
  String get builderReviewIntro =>
      'Töröld azokat, amelyeket nem szeretnél. Később mindegyiket szerkesztheted.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cél létrehozása',
      one: '$count cél létrehozása',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Újraírás';

  @override
  String get builderRemove => 'Cél eltávolítása';

  @override
  String untilDate(Object date) {
    return 'eddig: $date';
  }

  @override
  String get stepByStep => 'Lépésről lépésre';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'A határidő lejárt — \"$name\": még $amount hiányzik.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return '\"$name\": napi $amount kell, hogy időben elkészülj.';
  }

  @override
  String get reloadError => 'Nem sikerült újratölteni. Próbáld újra.';

  @override
  String get valueLogged => 'Érték rögzítve';

  @override
  String get invalidNumber => 'Érvénytelen szám';

  @override
  String get indicatorUpdated => 'Mutató frissítve';

  @override
  String get objectiveDelete => 'Cél törlése';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Törlöd ezt: \"$name\", a mutatóit és a teljes előzményt?';
  }

  @override
  String get objectiveEdit => 'Cél szerkesztése';

  @override
  String get logProgress => 'Haladás rögzítése';

  @override
  String get value => 'Érték';

  @override
  String get enterValue => 'Adj meg egy értéket';

  @override
  String get noteOptional => 'Megjegyzés (nem kötelező)';

  @override
  String get indicators => 'Mutatók';

  @override
  String stepNumber(Object number) {
    return '$number. lépés';
  }

  @override
  String get currentLabel => 'Jelenleg:';

  @override
  String get history => 'Előzmények';

  @override
  String get noEntriesYet => 'Még nincs bejegyzés';

  @override
  String get currentValue => 'Jelenlegi érték';

  @override
  String afterStep(Object name) {
    return 'Ezután: $name';
  }

  @override
  String get completed => 'Teljesítve';

  @override
  String get currentStep => 'Aktuális lépés';

  @override
  String otherwiseDelays(Object name) {
    return 'Különben késik: \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'A mutató határideje nem lehet a cél határideje után';

  @override
  String get addAtLeastOneIndicator =>
      'A cél mentéséhez adj hozzá legalább egy mutatót';

  @override
  String get duplicateIndicatorNames => 'Néhány mutatónak azonos a neve';

  @override
  String get fillBeforeGenerating =>
      'Generálás előtt add meg a nevet, a mértékegységet és a célértéket.';

  @override
  String get goalMustBeNumber => 'A célértéknek érvényes számnak kell lennie.';

  @override
  String get replaceIndicatorsTitle => 'Lecseréled a mutatókat?';

  @override
  String get replaceIndicatorsBody =>
      'A jelenlegi mutatókat az MI által javasoltak váltják fel.';

  @override
  String get replace => 'Csere';

  @override
  String get theGoal => 'A cél';

  @override
  String get objectiveNameHint => 'Kockás has, 50 000 €, Egy társ…';

  @override
  String get objectiveDescriptionHint => 'Mit változtat ez a cél az életedben?';

  @override
  String get unit => 'Mértékegység';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Célérték';

  @override
  String get mustBeAboveZero => '0-nál nagyobbnak kell lennie';

  @override
  String get deadline => 'Határidő';

  @override
  String get initialValue => 'Kezdőérték';

  @override
  String get initialValueHint =>
      'Nem kötelező — rögzítsd most a kiindulópontot.';

  @override
  String get ai => 'MI';

  @override
  String get indicatorsHint =>
      'Tevékenységek, amelyek elkerülhetetlenné teszik a cél elérését.';

  @override
  String get noIndicatorsWarning =>
      'Nincsenek mutatók — a terv nem fogja tudni, mit ütemezzen.';

  @override
  String get stepByStepHint =>
      'Egymás után, ebben a sorrendben: a következő akkor kezdődik, amikor az előző véget ér.';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get createGoal => 'Cél létrehozása';

  @override
  String indicatorNumber(Object number) {
    return '$number. mutató';
  }

  @override
  String get moveStepUp => 'Lépés feljebb';

  @override
  String get moveStepDown => 'Lépés lejjebb';

  @override
  String get deleteIndicator => 'Mutató törlése';

  @override
  String get indicatorNameHint => '10 000 sakkfeladvány';

  @override
  String get actionDescription => 'Tevékenység leírása';

  @override
  String get actionDescriptionHint =>
      'Taktikai feladványok megoldása a Lichessen';

  @override
  String get indicatorUnitHint => 'feladvány, könyv…';

  @override
  String get total => 'Összesen';

  @override
  String get invalid => 'Érvénytelen';

  @override
  String get current => 'Jelenlegi';

  @override
  String get minutesPerUnit => 'Perc egységenként';

  @override
  String get minutesPerUnitHint => 'pl. 3 perc feladványonként';

  @override
  String get indicatorDeadline => 'A mutató határideje';

  @override
  String get oncePerDay => 'Naponta egyszer';

  @override
  String get oncePerDayHint =>
      'Legfeljebb egy ismétlés naponta, napi szokásokhoz, például 2 l víz megivásához';

  @override
  String get onboardingSkip => 'Kihagyás';

  @override
  String get onboardingNext => 'Tovább';

  @override
  String get onboardingWelcomeTitle => 'Üdv a Calendaria Duastellában';

  @override
  String get settingsShowIntro => 'Bevezető megtekintése';

  @override
  String get accountTitle => 'Fiók';

  @override
  String get accountSignedOut =>
      'Nem kötelező. A Premiumhoz kell, hogy minden eszközödön működjön.';

  @override
  String get accountSignIn => 'Bejelentkezés';

  @override
  String get accountSignOut => 'Kijelentkezés';

  @override
  String get accountDelete => 'Fiók törlése';

  @override
  String get accountDeleteConfirm =>
      'Törlöd a fiókodat? A futó Premium-előfizetés megszűnik, a fiókod pedig törlődik a szerverről. A terveid ezen az eszközön maradnak.';

  @override
  String get accountDeleted => 'Fiók törölve.';

  @override
  String get accountDeleteError =>
      'Nem sikerült törölni a fiókot. Próbáld újra.';

  @override
  String accountSignedInAs(Object email) {
    return 'Bejelentkezve: $email';
  }

  @override
  String get signInIntro =>
      'Jelentkezz be az e-mail-címeddel és a jelszavaddal. Új vagy? Válassz legalább 8 karakteres jelszót, és hozd létre a fiókodat.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Kód küldése';

  @override
  String signInCodeSent(Object email) {
    return 'Küldtünk egy 6 jegyű kódot ide: $email. Írd be lent.';
  }

  @override
  String get signInCode => '6 jegyű kód';

  @override
  String get signInResend => 'Új kód küldése';

  @override
  String get signInChangeEmail => 'Másik e-mail-cím használata';

  @override
  String get signInErrorEmail => 'Adj meg érvényes e-mail-címet.';

  @override
  String get signInErrorCode => 'A kód hibás vagy lejárt.';

  @override
  String get signInErrorTooSoon => 'Várj egy percet, mielőtt új kódot kérsz.';

  @override
  String get signInErrorTooMany => 'Túl sok próbálkozás. Később kérj új kódot.';

  @override
  String get signInErrorUnavailable =>
      'A bejelentkezés most nem érhető el. Próbáld később.';

  @override
  String get signInErrorNetwork =>
      'Nem érhető el a szerver. Ellenőrizd a kapcsolatot.';

  @override
  String get signInPassword => 'Jelszó';

  @override
  String get signInCreateAccount => 'Fiók létrehozása';

  @override
  String get signInUseCode => 'Inkább kérek kódot e-mailben';

  @override
  String get signInErrorPassword => 'Hibás e-mail-cím vagy jelszó.';

  @override
  String get signInErrorPasswordLength =>
      'A jelszónak legalább 8 karakterből kell állnia.';

  @override
  String get signInErrorExists =>
      'Ezzel az e-mail-címmel már van fiók. Jelentkezz be a jelszavával.';

  @override
  String get premiumSignInNeeded =>
      'Jelentkezz be a Premium használatához: a fiókodhoz tartozik, minden eszközödön.';

  @override
  String get onboardingWelcomeText =>
      'A DuaStella a céljaid, dátumaid, napirended és energiád alapján szervezi meg a napodat. A tervek elkészítéséhez MI-t használ.';

  @override
  String get howtoWelcomeText =>
      'Így kell használni, 3 gyors lépésben: írd le a céljaidat, add meg a fix hetedet, és vedd fel az év eseményeit. Ezután az alkalmazás minden napodat megtervezi.';

  @override
  String get howtoObjectivesTitle => '1. Írd le a céljaidat';

  @override
  String howtoObjectivesText(Object tab) {
    return 'A(z) „$tab” részben leírod, mit és mikorra szeretnél elérni, például „12 könyv elolvasása decemberig”. Az alkalmazás kiszámolja, mennyit kell naponta haladnod.';
  }

  @override
  String get howtoWeekTitle => '2. Add meg a fix hetedet';

  @override
  String howtoWeekText(Object tab) {
    return 'A(z) „$tab” részben megadod a fix hetedet: munka, órák, edzés, család… Minden napi terv igazodik ezekhez az időpontokhoz.';
  }

  @override
  String get howtoEventsTitle => '3. Vedd fel az év eseményeit';

  @override
  String howtoEventsText(Object tab) {
    return 'A(z) „$tab” részben felveszed a születésnapokat, vizsgákat vagy megújításokat. Az alkalmazás előre felkészít, és emlékeztet arra, ami utána jön.';
  }

  @override
  String get howtoTodayTitle => 'A terved, minden nap';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'A(z) „$tab” részben kapod meg a napi tervet: koppints a(z) „$button” gombra, pipáld ki a kész blokkokat, és módosítsd, ha változnak a terveid.';
  }

  @override
  String get howtoNotifTitle => 'Emlékeztetők';

  @override
  String get howtoNotifText =>
      'Engedélyezd az értesítéseket, és az alkalmazás szól, amikor a terved egy-egy blokkja elkezdődik.';

  @override
  String get howtoNotifAllow => 'Értesítések engedélyezése';

  @override
  String get howtoNotifAllowed => 'Értesítések engedélyezve.';

  @override
  String get howtoNotifLater =>
      'Az emlékeztetőket később a Beállításokban is bekapcsolhatod.';

  @override
  String get howtoAccountTitle => 'A fiókod (nem kötelező)';

  @override
  String get howtoAccountText =>
      'Az alkalmazást fiók nélkül is használhatod. A Premiumhoz (MI-tervek és valódi események a céljaidhoz) hozz létre ingyenes fiókot Google-lel vagy e-maillel.';

  @override
  String get howtoStartSetup => 'Beállítás indítása';

  @override
  String guideStepOf(int n, int total) {
    return '$n/$total. lépés';
  }

  @override
  String get guideObjectivesTitle => 'Itt írd le a céljaidat';

  @override
  String get guideObjectivesText =>
      'Koppints fent a + gombra, és írd le, mit és mikorra szeretnél elérni.';

  @override
  String get guideEventsTitle => 'Itt vedd fel az év eseményeit';

  @override
  String get guideEventsText =>
      'Koppints fent a + gombra, és vedd fel a születésnapokat, vizsgákat vagy megújításokat.';

  @override
  String get guideTodayStepTitle => 'Hozd létre a napodat';

  @override
  String guideTodayStepText(String button) {
    return 'Koppints a(z) „$button” gombra, és az app mindabból, amit beállítottál, elkészíti a mai tervet.';
  }

  @override
  String get guideTodayTitle => 'Minden kész!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Ez a(z) „$tab”: koppints a(z) „$button” gombra, és megkapod a mai tervet. Emlékeztetőt kapsz, amikor valami kezdődik.';
  }

  @override
  String get guideWaiting => 'A folytatáshoz adj hozzá legalább egyet.';

  @override
  String get guideSkipStep => 'Kihagyás';

  @override
  String get guideDone => 'Kész';

  @override
  String get guideExit => 'Útmutató bezárása';

  @override
  String get settingsWakeTime => 'Ébredés';

  @override
  String get settingsBedTime => 'Lefekvés';

  @override
  String get settingsPlanFrom => 'Tervezés ettől';

  @override
  String get settingsPlanUntil => 'Tervezés eddig';

  @override
  String get settingsWindowOutsideDay =>
      'A tervezhető óráknak az ébredés és a lefekvés közé kell esniük.';

  @override
  String get guideObjectivesWaiting =>
      'A folytatáshoz adj hozzá egy célt határidővel és mérőszámmal.';

  @override
  String get settingsNotifications => 'Emlékeztetők';

  @override
  String get settingsNotificationsHint =>
      'Értesítés, amikor a terved egy blokkja kezdődik.';

  @override
  String get settingsCalendarSync => 'Naptárszinkronizálás';

  @override
  String get settingsCalendarSyncHint =>
      'Alapból kikapcsolva. A telefonon lévő Google-, Apple- vagy Outlook-naptárakat használja.';

  @override
  String get settingsCalendarRead => 'Naptáraim olvasása';

  @override
  String get settingsCalendarReadHint =>
      'A terved soha nem ütközik a megbeszéléseiddel.';

  @override
  String get settingsCalendarWrite => 'A terv írása egy DuaStella naptárba';

  @override
  String get settingsCalendarCleanupTitle => 'Törlöd a DuaStella naptárt?';

  @override
  String get settingsCalendarCleanupBody =>
      'A terv már nem kerül bele. Törlöd a DuaStella naptárt és az eseményeit erről a telefonról? A többi naptárad nem változik.';

  @override
  String get settingsCalendarCleanupKeep => 'Megtartom';

  @override
  String get settingsCalendarWriteHint =>
      'A többi naptáradat soha nem módosítja.';

  @override
  String get settingsCalendarPick => 'Ellenőrizendő naptárak';

  @override
  String get settingsCalendarNoAccess =>
      'Nincs hozzáférés a naptáraidhoz. Koppints az engedélyezéshez.';

  @override
  String get todayExternalEventLabel => 'Naptáresemény';

  @override
  String get blockEventLabel => 'Esemény';

  @override
  String get todayExternalEventBusy => 'Foglalt';

  @override
  String get settingsCoachMode => 'Kedves edző';

  @override
  String get settingsCoachModeHint =>
      'Amikor nehéz elkezdeni: figyelmeztetés 5 perccel minden blokk előtt, és egy „Még rajta vagy?” a végén.';

  @override
  String get syncKeyTitle => 'Szinkronizálás titkosítása';

  @override
  String get syncKeySignedOut =>
      'Jelentkezz be, hogy beállítsd a végpontok közötti titkosítású szinkronizálást az eszközeid között.';

  @override
  String get syncKeyNone =>
      'Az adataidat ez az eszköz titkosítja a szinkronizálás előtt, egy olyan kulccsal, amely csak az eszközeidnél van meg. Hozd létre a kulcsot az első eszközödön, majd add meg ugyanazt a többin.';

  @override
  String get syncKeyCreate => 'Kulcs létrehozása';

  @override
  String get syncKeyEnter => 'Már van kulcsom';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Kulcs beállítva ezen az eszközön · ujjlenyomat: $fingerprint. Minden azonos kulcsú eszköz ugyanazt az ujjlenyomatot mutatja.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Ez az eszköz nem tudta biztonságosan menteni a kulcsot. Az alkalmazás újraindítása után add meg újra.';

  @override
  String get syncKeyOffline =>
      'Offline. A kulcs ezen az eszközön marad, és onnan lesz használva, amint újra online vagy.';

  @override
  String get syncKeyRemove => 'Kulcs eltávolítása erről az eszközről';

  @override
  String get syncKeyRemoveConfirm =>
      'A szinkronizálás leáll ezen az eszközön, amíg újra meg nem adod a kulcsot. Az itteni adataid nem törlődnek.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Ez a helyreállítási kódod. Írd le, vagy tárold jelszókezelőben: szükséged lesz rá a többi eszközödön, és senki, még mi sem tudjuk visszaállítani. Lecserélheted egy legalább $count karakteres saját jelmondatra.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Add meg a helyreállítási kódot vagy jelmondatot, amelyet az első eszközödön hoztál létre.';

  @override
  String get syncKeyField => 'Helyreállítási kód vagy jelmondat';

  @override
  String get syncKeyCopy => 'Másolás';

  @override
  String get syncKeyCopied => 'Másolva';

  @override
  String get syncKeySavedCheck => 'Biztonságos helyre mentettem';

  @override
  String syncKeyTooShort(Object count) {
    return 'Használj legalább $count karaktert.';
  }

  @override
  String get syncKeyDeriving => 'Kulcs létrehozása…';

  @override
  String get syncKeyError => 'Nem sikerült létrehozni a kulcsot. Próbáld újra.';

  @override
  String get syncTitle => 'Szinkronizálás';

  @override
  String get syncSwitchHint =>
      'Titkosítsd a terveidet, céljaidat, eseményeidet és beállításaidat ezen az eszközön, és szinkronizáld őket a többi eszközöddel.';

  @override
  String get syncNever => 'Még nincs szinkronizálva';

  @override
  String syncLastSync(Object time) {
    return 'Utolsó szinkronizálás: $time';
  }

  @override
  String get syncSyncing => 'Szinkronizálás…';

  @override
  String get syncNow => 'Szinkronizálás most';

  @override
  String syncPending(Object count) {
    return 'Küldésre váró módosítások: $count';
  }

  @override
  String get syncSignedOut =>
      'Jelentkezz be az eszközeid közötti szinkronizáláshoz.';

  @override
  String get syncNeedsKey =>
      'A kezdéshez állítsd be lent a szinkronizálási kulcsot.';

  @override
  String get syncOffline =>
      'Offline. A módosítások ezen az eszközön vannak mentve, és elküldjük őket, amint újra online leszel.';

  @override
  String syncWrongKey(Object count) {
    return 'Egy másik eszközről érkezett, vissza nem fejthető módosítások: $count. Ellenőrizd, hogy minden eszköz ugyanazt a kulcsujjlenyomatot mutatja-e.';
  }

  @override
  String get syncStorageFull => 'A fiókod szinkronizálási tárhelye megtelt.';

  @override
  String get syncServerError =>
      'A szinkronizálás nem sikerült. Hamarosan újrapróbáljuk.';

  @override
  String get privacyHeadline => 'Az adataid a tieid';

  @override
  String get privacyOfflineTitle => 'Offline is működik';

  @override
  String get privacyOfflineText =>
      'Az egész alkalmazás az eszközödön fut. Tervezd meg a napod, szerkeszd a céljaidat és kapj emlékeztetőket kapcsolat nélkül; a módosítások szinkronizálódnak, amint újra online vagy.';

  @override
  String get privacySyncTitle => 'Privát módon szinkronizál';

  @override
  String get privacySyncText =>
      'A telefonod, a számítógéped és a böngésződ ugyanazokat a terveket látja, végpontok közötti titkosítással, olyan kulccsal, amely csak a te eszközeidnél van. A szerverünk olyan adatokat tárol, amelyeket nem tud elolvasni.';

  @override
  String get privacyKeyTitle => 'Az MI-kulcsod sosem hagyja el az eszközödet';

  @override
  String get privacyKeyText =>
      'Használd a saját MI-kulcsodat: az eszközöd biztonságos tárhelyén marad, és csak az MI-szolgáltatódhoz jut el, soha nem a szerverünkre és soha nem a szinkronizálásba.';

  @override
  String get signInTitle => 'Bejelentkezés vagy fiók létrehozása';

  @override
  String get signInAccountIntro =>
      'A fiók létrehozása és a bejelentkezés ugyanaz a lépés: első alkalommal létrejön a fiókod. A terveid ezen a telefonon maradnak.';

  @override
  String get signInWithGoogle => 'Folytatás Google-lel';

  @override
  String get signInOr => 'vagy';

  @override
  String get signInWithEmail => 'Folytatás e-maillel';

  @override
  String get notifChannelName => 'Terv-emlékeztetők';

  @override
  String get notifChannelDescription =>
      'Értesítés, amikor a napi terved egy blokkja kezdődik.';

  @override
  String get notifDefaultTitle => 'Itt a következő blokk ideje';

  @override
  String notifBody(Object start, Object end) {
    return 'Most: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return '5 perc múlva kezdődik: $task';
  }

  @override
  String get notifStillOnItTitle => 'Még rajta vagy?';

  @override
  String get notifActionDone => 'Kész';

  @override
  String get notifActionMoveLater => 'Áthelyezés későbbre';

  @override
  String get progressAndDate => 'Haladás és dátum';

  @override
  String get planLoadError => 'Nem sikerült betölteni a tervet. Próbáld újra.';

  @override
  String get pickDay => 'Válassz napot';

  @override
  String get blockStateSaveError =>
      'Nem sikerült menteni a blokk állapotát. Próbáld újra.';

  @override
  String get indicatorProgressSaveError =>
      'Nem sikerült menteni a mutató haladását. Próbáld újra.';

  @override
  String get dataLoadError =>
      'Nem sikerült betölteni az adatokat. Próbáld újra.';

  @override
  String get generatePlanToday => 'Mai terv készítése';

  @override
  String generatePlanForDate(Object date) {
    return 'Terv készítése: $date';
  }

  @override
  String get activationLevel => 'Aktiváltsági szint';

  @override
  String get noWeekTemplate => 'Nincs hétsablon';

  @override
  String get restrictionsToday => 'Mai korlátozások (nem kötelező)';

  @override
  String restrictionsForDate(Object date) {
    return 'Korlátozások: $date (nem kötelező)';
  }

  @override
  String get restrictionsHint =>
      'Pl.: Nincs megbeszélés 10 előtt… (az MI olvassa)';

  @override
  String get generatePlan => 'Terv készítése';

  @override
  String get startOverTitle => 'Újrakezded?';

  @override
  String get startOverBody => 'A jelenlegi terv lecserélődik.';

  @override
  String get previousDay => 'Előző nap';

  @override
  String get nextDay => 'Következő nap';

  @override
  String get noPlanToday => 'Mára nincs terv';

  @override
  String noPlanForDate(Object date) {
    return 'Nincs terv: $date';
  }

  @override
  String get noPlanHint =>
      'Készíts személyre szabott tervet\na napod elkezdéséhez.';

  @override
  String get generating => 'Készítés…';

  @override
  String get generateMyPlanToday => 'Mai tervem elkészítése';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Tervem elkészítése: $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'A tervből $time van hátra';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done/$total blokk',
      one: '$done/$total blokk',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Ma nem fér bele';

  @override
  String get addError => 'Nem sikerült hozzáadni. Próbáld újra.';

  @override
  String get onlyTodayBlocks => 'Csak a mai blokkokat pipálhatod ki.';

  @override
  String get howThisScheduleWasMade => 'Hogyan készült ez a beosztás';

  @override
  String get adjusting => 'Igazítás…';

  @override
  String get adjustPlan => 'Terv módosítása';

  @override
  String get adjustHint =>
      'Pl.: Tedd az edzést délutánra, adj hozzá egy szunyókálást…';

  @override
  String get applyAdjustment => 'Módosítás alkalmazása';

  @override
  String get startOver => 'Újrakezdés';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Egy blokk átfedett a fix elfoglaltsággal (\"$description\", $time), ezért eltávolítottuk.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Az MI áthelyezett, lerövidített vagy törölt egy fix elfoglaltságot (\"$description\", $time); automatikusan visszaállítottuk.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Ma tele van a beosztásod: keress időt erre: \"$name\" ($minutes perc).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Eltávolítottunk $count blokkot, amelyek nem voltak a mutatóid között.',
      one: 'Eltávolítottunk $count blokkot, amely nem volt a mutatóid között.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Nincs beállítva API-kulcs ehhez: $provider. Add meg a Beállításokban, hogy MI-vel készíthess terveket.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Az MI váratlan formátumú választ adott. Próbáld újra.';

  @override
  String errorAiService(Object code) {
    return 'Az MI-szolgáltatás hibát adott vissza (kód: $code). Próbáld újra néhány perc múlva.';
  }

  @override
  String get errorAiUnreadable =>
      'Az MI érthetetlen választ adott. Próbáld újra.';

  @override
  String get errorAiTimeout => 'Az MI-kérés túl sokáig tartott. Próbáld újra.';

  @override
  String get errorAiConnection =>
      'Nem sikerült csatlakozni az MI-szolgáltatáshoz. Ellenőrizd az internetkapcsolatot, és próbáld újra.';

  @override
  String get errorUnexpected => 'Váratlan hiba történt. Próbáld újra.';

  @override
  String warnActivationRaised(Object level) {
    return 'Az aktiváltsági szint egy közelgő esemény miatt erre emelkedett: \"$level\".';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'A mutatóknak ma $needed perc kell, de csak $available perc áll rendelkezésre; $missing perc hiányzik.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontextusváltások: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktív idő ($active perc) a minimum ($min perc) alatt.';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktív idő ($active perc) a maximum ($max perc) felett.';
  }

  @override
  String get localPlanReasoning =>
      'Az alkalmazásban, MI nélkül készült beosztás: először a fix elfoglaltságok és események; aztán minden cél egyetlen összefüggő blokkban, a leginkább lemaradó elöl';

  @override
  String localPlanPeak(Object time) {
    return ', szellemi munka az energiacsúcsban ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' és edzés az energia-mélypontban ($time)';
  }

  @override
  String get templateAiButton => 'Írd meg a beosztásom';

  @override
  String get templateAiTitle => 'Írd le az állandó beosztásod';

  @override
  String get templateAiHint =>
      'Pl.: Munka 8:00–17:00 hétfőtől péntekig, edzőterem kedden és csütörtökön 19:00–20:30';

  @override
  String get templateAiCreate => 'Blokkok létrehozása';

  @override
  String templateAiAdded(int count) {
    return 'Hozzáadott blokkok: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Átfedés miatt nem lett hozzáadva: $count';
  }

  @override
  String get templateAiNone =>
      'Nem találtam beosztást. Próbáld napokkal és időpontokkal.';

  @override
  String get templateAiOrImage =>
      'Vagy adj hozzá egy fotót vagy képernyőképet a beosztásodról.';

  @override
  String get templateAiGallery => 'Galéria';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Kép hozzáadva';

  @override
  String get templateAiImageRemove => 'Kép eltávolítása';

  @override
  String get eventsSearchPremiumOnly =>
      'Ehhez a funkcióhoz Premium szükséges. A Premium valódi eseményeket talál a közeledben, amelyek a céljaidhoz kapcsolódnak.';

  @override
  String get eventsSearchSeePremium => 'Premium megtekintése';

  @override
  String get eventsPremiumTeaserTitle => 'Események a céljaidhoz';

  @override
  String get eventsPremiumTeaserText =>
      'A Premiummal megismered az összes valódi eseményt, ami a céljaidhoz kapcsolódik (versenyek, nyelvi tandemek, futóversenyek…) a közeledben vagy online, dátummal és linkkel, és egy koppintással hozzáadod őket a tervedhez.';

  @override
  String get aiChoiceTitle => 'Melyik MI-t szeretnéd használni?';

  @override
  String get aiChoiceText => 'Bármikor módosíthatod: Beállítások → MI.';

  @override
  String get aiModeDuaStella => 'DuaStella MI';

  @override
  String get aiModeDuaStellaText =>
      'Nincs mit beállítani: az MI a szerverünkön fut. Fiók és Premium kell hozzá.';

  @override
  String get aiModeOwnKey => 'Saját kulcs';

  @override
  String get aiModeOwnKeyText =>
      'Illeszd be az Anthropic vagy OpenAI kulcsodat. Te fizetsz érte, és csak ezen a telefonon tároljuk.';

  @override
  String get aiModeLater => 'Később';

  @override
  String get aiModeLaterText =>
      'Az app MI nélkül is működik, szabályok alapján készült tervekkel. Módosíthatod: Beállítások → MI.';

  @override
  String get aiKeyCheck => 'Ellenőrzés és mentés';

  @override
  String get aiKeyChecking => 'Ellenőrzés…';

  @override
  String get aiKeyValid => 'A kulcs működik és mentve';

  @override
  String get aiKeyInvalid =>
      'Ez a kulcs nem működik. Ellenőrizd, és próbáld újra.';

  @override
  String get errorAiOff =>
      'Nincs kiválasztott MI. Válassz egyet: Beállítások → MI.';

  @override
  String get errorAiNeedsAccount =>
      'A DuaStella MI-hez fiók kell. Jelentkezz be a Beállításokban.';

  @override
  String get errorAiNeedsPremium =>
      'A DuaStella MI a Premium része. Válts Premiumra, vagy használd a saját kulcsodat: Beállítások → MI.';

  @override
  String get notNow => 'Most nem';

  @override
  String get planFree => 'Ingyenes';

  @override
  String get planFreeDetail =>
      'Célok, rutinok, éves dátumok, napi tervek és emlékeztetők, örökre ingyen. Szabályok szerinti tervek vagy a saját kulcsoddal.';

  @override
  String get onboardingAccountRequiredTitle => 'A fiókod';

  @override
  String get onboardingAccountRequiredText =>
      'A DuaStella MI a szerverünkön fut, ezért fiók kell hozzá. Jelentkezz be Google-lel vagy az e-mail-címeddel.';

  @override
  String get onboardingPlansTitle => 'Válassz csomagot';

  @override
  String get onboardingFreeNeedsPremium =>
      'A DuaStella MI-hez Premium kell. Válassz másik MI-lehetőséget.';

  @override
  String get onboardingSignInTitle => 'Hozd létre a fiókodat';

  @override
  String get onboardingSignInText =>
      'A kezdéshez jelentkezz be. Az első MI-példád a mi vendégünk.';

  @override
  String get demoTitle => 'Mi az egyik célod?';

  @override
  String get demoText =>
      'Bármi lehet: nagy, kicsi vagy kicsit bolondos. Írd le, és nézd meg, hogyan valósítaná meg a DuaStella.';

  @override
  String get demoHint => 'pl. Nyárig megtanulni olaszul beszélni';

  @override
  String get demoButton => 'Mutasd';

  @override
  String get demoLoading => 'Tervezem a célodat…';

  @override
  String demoBy(String date) {
    return 'Határidő: $date';
  }

  @override
  String get demoMetricsTitle => 'Mérhető lépések';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · egyenként $minutes perc';
  }

  @override
  String get demoStepsTitle => 'Szakaszok';

  @override
  String get demoSavedForLater =>
      'Amikor beállítod a céljaidat, ez már mentésre készen vár.';

  @override
  String get demoUsed => 'Az ingyenes példádat már felhasználtad.';

  @override
  String get demoError =>
      'Nem sikerült elkészíteni a példát. Próbáld újra, vagy fogalmazd meg másképp a célodat.';

  @override
  String get demoSkip => 'Kihagyás';

  @override
  String get starterTitle => 'Kezdés sablonnal';

  @override
  String get starterHint =>
      'Egy koppintás, és minden ki van töltve. Módosíts, amit szeretnél, és ments.';

  @override
  String get starterHoursApplied =>
      'Kitöltve. Ellenőrizd az időpontokat, és ments.';

  @override
  String get starterStudent => 'Diák';

  @override
  String get starterOffice => 'Iroda 9–17';

  @override
  String get starterShift => 'Műszakos munka (6–14)';

  @override
  String get starterFreelancer => 'Szabadúszó';

  @override
  String get starterBlockClasses => 'Órák';

  @override
  String get starterBlockShift => 'Műszak';

  @override
  String get starterObjLanguage => 'Megtanulni egy nyelvet';

  @override
  String get starterObjRun => 'Lefutni 10 km-t';

  @override
  String get starterObjExam => 'Letenni egy vizsgát';

  @override
  String get starterObjReading => 'Elolvasni 6 könyvet';

  @override
  String get starterMetricLessons => 'Nyelvórák';

  @override
  String get starterMetricRuns => 'Edzésfutások';

  @override
  String get starterMetricStudy => 'Tanulási alkalmak';

  @override
  String get starterMetricReading => 'Olvasási alkalmak';

  @override
  String get starterUnitLessons => 'óra';

  @override
  String get starterUnitRuns => 'futás';

  @override
  String get starterUnitSessions => 'alkalom';

  @override
  String get starterUnitBooks => 'könyv';

  @override
  String get guideFreeTimeTotal => 'hetente a céljaidra';

  @override
  String get guideFitTitle => 'Beférnek a céljaid?';

  @override
  String get guideFitFits =>
      'Beférnek. A terveid elosztják a munkát a szabadidődben.';

  @override
  String get guideFitTight =>
      'Szoros. Megoldható, de kevés a tartalék: minden elvesztett nap számít.';

  @override
  String get guideFitNoFit =>
      'Így nem férnek be. Tolj ki egy határidőt, csökkents egy célértéket vagy törölj egy célt.';

  @override
  String get guideFitReview => 'Célok áttekintése';

  @override
  String get guideContinueAnyway => 'Folytatás mégis';

  @override
  String get demoUnavailable =>
      'Az MI-s példa most nem érhető el. Koppints a Kihagyásra a folytatáshoz: a céljaidat később is beállíthatod.';

  @override
  String get demoBusy =>
      'Az MI most foglalt. Próbáld újra egy perc múlva, vagy koppints a Kihagyásra.';

  @override
  String get demoLoadingProfile => 'Elképzelek valakit, aki már elérte…';

  @override
  String get demoLoadingActions =>
      'Ismételhető, mérhető tevékenységekké alakítom…';

  @override
  String get demoLoadingSteps => 'Sorba rendezem a lépéseket…';

  @override
  String get introHoursTitle => 'Mikor kezdődik és mikor ér véget a napod?';

  @override
  String get introHoursText =>
      'Koppints, és állítsd be, mikor kelsz és mikor fekszel le.';

  @override
  String get introHoursAwake => 'ébren naponta';

  @override
  String get introHoursNote =>
      'A terveid 30 perccel ébredés után kezdődnek, és 30 perccel lefekvés előtt érnek véget. A Beállításokban finomhangolhatod.';

  @override
  String get introHoursTooShort =>
      'Hagyj legalább 2 órát a kelés és a lefekvés között.';

  @override
  String get introWeekTitle => 'Milyen a szokásos heted?';

  @override
  String introWeekText(String tab) {
    return 'Válaszd azt, amelyik a legjobban hasonlít a tiédre. Minden blokkot később módosíthatsz itt: „$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Már van fix heted. A blokkjait itt vagy később módosíthatod.';

  @override
  String get introWeekAdjust => 'Blokkok módosítása';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal” hetente kb. $time időt igényel.';
  }

  @override
  String get introGoalFits => 'Belefér, bőven.';

  @override
  String get introGoalTight =>
      'Belefér, de épphogy: minden elvesztett nap számít.';

  @override
  String get introGoalNoFit =>
      'Így nem fér bele. Mentéskor kitolhatod a határidőt vagy csökkentheted a célt.';

  @override
  String get aiRecommended => 'Ajánlott';

  @override
  String get recapTitle => 'A tegnapi haladásod';

  @override
  String get recapIntro =>
      'Ezt csináltad tegnap, és ennyivel kerültél közelebb:';

  @override
  String recapReps(String done, String progress) {
    return '$done tegnap · most $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cél $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent%-kal közelebb a célhoz';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent%-kal közelebb ennek a mutatónak a céljához';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cél · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Gyerünk';

  @override
  String get catchUpTitle => 'Pótlás';

  @override
  String get catchUpIntro =>
      'Hogyan mentek az elmúlt napok blokkjai? A haladásodat még a mai nap tervezése előtt kijavítjuk.';

  @override
  String get catchUpDone => 'Kész';

  @override
  String get catchUpPart => 'Részben';

  @override
  String get catchUpSkipped => 'Kihagyva';

  @override
  String catchUpReps(String count) {
    return '$count ismétlés tervezve';
  }

  @override
  String get catchUpRepsDone => 'Elvégzett ismétlések';

  @override
  String get catchUpContinue => 'Mai nap tervezése';

  @override
  String get reviewChip => 'Mutatók kész · hogy sikerült?';

  @override
  String get reviewAchievedChip => 'Elérve';

  @override
  String get reviewMissedChip => 'Nem sikerült';

  @override
  String get reviewTitle => 'Minden mutató kész 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Elérted ezt: „$goal”?';
  }

  @override
  String get reviewYes => 'Igen, elértem';

  @override
  String get reviewNo => 'Nem egészen';

  @override
  String get reviewWhatWrong => 'Mi csúszott félre?';

  @override
  String get reviewWhatWrongHint =>
      'Pl. minden leckét megcsináltam, de még mindig nem tudok beszélgetni';

  @override
  String get reviewNewWithAi => 'Új cél MI-vel';

  @override
  String get reviewRetry => 'Újrapróbálom magam';

  @override
  String get reviewJustSave => 'Csak mentés';

  @override
  String get reviewCongrats => 'Gratulálunk! A cél teljesült.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'A célom ez volt: „$goal”. Minden mutatóját teljesítettem, de nem értem el. Mi csúszott félre: $note. Készíts nekem egy új célt, ami ezt kijavítja.';
  }

  @override
  String get getsFasterWithPractice => 'Gyakorlással gyorsul';

  @override
  String get getsFasterWithPracticeHint =>
      'Minden ismétlés kicsit kevesebb ideig tart, mint az előző (a feléig), így több fér bele egy napba';

  @override
  String get eventsLocationAsk =>
      'Hol keressünk eseményeket? Csak eseménykereséshez használjuk; a Beállításokban módosíthatod.';

  @override
  String get eventsUseMyLocation => 'Saját helyzetem használata';

  @override
  String get eventsLocationFailed =>
      'Nem sikerült meghatározni a helyzetedet. Írd be a városod.';

  @override
  String get eventsSearching =>
      'Események keresése a weben a céljaidhoz… ez akár egy percig is tarthat.';

  @override
  String get settingsGroupDay => 'A napod';

  @override
  String get settingsGroupNotifications => 'Értesítések';

  @override
  String get settingsGroupCalendar => 'Naptár és események';

  @override
  String get settingsGroupAccount => 'Fiók és szinkronizálás';

  @override
  String get settingsGroupApp => 'Alkalmazás';

  @override
  String get eventFinderTitle => 'Események keresése';

  @override
  String get eventFinderSearch => 'Keresés';

  @override
  String get eventFinderAllGoals => 'Minden cél';

  @override
  String get eventFinderWhen => 'Mikor';

  @override
  String get eventFinderWhere => 'Hol';

  @override
  String get eventFinderAnyDay => 'Bármely nap';

  @override
  String get eventFinderWeekdays => 'A hét napjai';

  @override
  String get eventFinderPeriod => 'Dátumok';

  @override
  String get eventFinderThisWeekend => 'Ezen a hétvégén';

  @override
  String get eventFinderNext2Weeks => 'Következő 2 hét';

  @override
  String get eventFinderThisMonth => 'Ebben a hónapban';

  @override
  String get eventFinderNext3Months => 'Következő 3 hónap';

  @override
  String get eventFinderDistance => 'Távolság';

  @override
  String get eventFinderAnyDistance => 'Bármilyen távolság';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Lista';

  @override
  String get eventFinderMap => 'Térkép';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Válaszd ki, mikor, hol és mely célokhoz, majd koppints a Keresés gombra.';

  @override
  String get eventFinderNoMatch =>
      'Egy esemény sem felel meg ezeknek a szűrőknek.';

  @override
  String eventFinderAway(int km) {
    return '$km km-re';
  }

  @override
  String get eventFinderApply => 'Alkalmaz';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online vagy nincs a térképen: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Ehhez a célhoz még nincs esemény. Koppints a Keresés gombra.';

  @override
  String get eventFinderSeeAll => 'Összes megtekintése';

  @override
  String get generateMonth => 'Hónap létrehozása';

  @override
  String generateMonthTitle(String month) {
    return '$month megtervezése';
  }

  @override
  String get generateMonthIntro =>
      'A mai naptól a hónap végéig minden nap úgy készül, mint egyetlen nap: az óráid, az esedékes ismétlések, az események és a heti sablonod. Minden nap beszámítja az előző napok ismétléseit.';

  @override
  String get generateMonthKeepExisting => 'A már megtervezett napok megtartása';

  @override
  String generateMonthProgress(int done, int total) {
    return '$done/$total. nap tervezése…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Megtervezett napok: $count';
  }

  @override
  String get generateMonthNothing => 'A hónap minden napjának már volt terve.';

  @override
  String get settingsWhatsNew => 'Újdonságok';

  @override
  String get changelogLoadError =>
      'Nem sikerült betölteni az újdonságokat. Próbáld újra.';

  @override
  String get changelogViewOnWebsite => 'Megtekintés a weboldalon';

  @override
  String get settingsFeedback => 'Visszajelzés küldése / Probléma bejelentése';

  @override
  String get feedbackTypeFeedback => 'Visszajelzés';

  @override
  String get feedbackTypeProblem => 'Probléma';

  @override
  String get feedbackMessage => 'Üzenet';

  @override
  String get feedbackMessageRequired => 'Kérjük, írj egy üzenetet.';

  @override
  String get feedbackEmail => 'E-mail a válaszhoz (nem kötelező)';

  @override
  String get feedbackSend => 'Küldés';

  @override
  String get feedbackSent => 'Köszönjük! Az üzenetedet elküldtük.';

  @override
  String get feedbackSendError =>
      'Nem sikerült elküldeni az üzenetet. Próbáld újra.';

  @override
  String get feedbackAttachSettings =>
      'A tervbeállításaim csatolása (névtelenítve)';

  @override
  String get feedbackAttachedPreview => 'Az üzenettel együtt elküldjük:';

  @override
  String get eventAiButton => 'Eseményem megírása';

  @override
  String get eventAiTitle => 'Írd le az eseményedet';

  @override
  String get eventAiHint =>
      'Pl. Városi maraton március 15-én 9:00-kor, egy hónap kell a felkészüléshez. Fogorvos jövő pénteken 17:00-kor.';

  @override
  String get eventAiFilled => 'Kitöltve. Ellenőrizd és mentsd.';

  @override
  String get eventAiNoDate =>
      'Kitöltve, de nem volt dátum: válassz egyet és mentsd.';

  @override
  String get eventAiNone =>
      'Nem található esemény. Próbáld névvel és dátummal.';

  @override
  String get eventAiManyTitle => 'Hozzáadod ezeket az eseményeket?';

  @override
  String eventAiAdded(int count) {
    return 'Hozzáadott események: $count';
  }

  @override
  String get eventAiChooseDate => 'Válassz dátumot';

  @override
  String get eventAiManual => 'Kitöltés kézzel';

  @override
  String get eventAiOneTitle => 'Hozzáadod ezt az eseményt?';

  @override
  String get eventAiEdit => 'Szerkesztés';

  @override
  String get catchUpAllDone => 'Mind kész';

  @override
  String get catchUpAllSkipped => 'Mind kihagyva';

  @override
  String get indicatorWhen => 'Mikor';

  @override
  String get indicatorWhenHint => 'A terv csak ezekre az órákra teszi.';

  @override
  String get whenAnyTime => 'Bármikor';

  @override
  String get whenMorning => 'Reggel';

  @override
  String get whenAfternoon => 'Délután';

  @override
  String get whenEvening => 'Este';

  @override
  String get whenCustom => 'Egyéni időpont';

  @override
  String get indicatorWhenTooShort => 'Ez az időszak rövidebb egy ismétlésnél.';

  @override
  String get indicatorPriority => 'Prioritás ebben a célban';

  @override
  String get indicatorPriorityHint =>
      'A cél többi mutatója előtt kerül sorra, és először ez használja a cél szabad idejét. A többi cél nem változik.';

  @override
  String get settingsSameDay => 'Minden nap ugyanaz';

  @override
  String get settingsSameDayHint =>
      'Az új tervek minden mutatót ugyanarra az időre teszik, mint a legutóbbi hasonló napodon. Ha egy elkészül, a cél egy másik mutatója veszi át a helyét.';

  @override
  String get settingsTheme => 'Megjelenés';

  @override
  String get settingsThemeDark => 'Sötét';

  @override
  String get settingsThemeLight => 'Világos';

  @override
  String get settingsContactHint =>
      'Valami nem működik, vagy van egy ötleted? Minden üzenetet elolvasok.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Inkább e-mailben? Írj ide: $email';
  }

  @override
  String get feedbackSendByEmail => 'Küldés e-mailben';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nem található levelezőalkalmazás. A(z) $email cím ki lett másolva.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: visszajelzés';

  @override
  String get goalTreeTitle => 'Célfa';

  @override
  String get goalTreeOpen => 'Célfa megtekintése';

  @override
  String get goalTreeOpenHint => 'Merre tartasz, és mit értél már el';

  @override
  String get goalTreeStart => 'Kezdet';

  @override
  String get goalTreeReached => 'Elérve';

  @override
  String get goalTreeHere => 'Itt tartasz';

  @override
  String get goalTreeAhead => 'Következik';

  @override
  String get goalTreeLocked => 'A jelenlegi lépés után jön';

  @override
  String goalTreeIndicator(String name) {
    return 'Mutató: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done / $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Még $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return 'Az út $percent%-a';
  }

  @override
  String get goalTreeHint =>
      'Húzd a mozgáshoz, csippentsd a nagyításhoz. Koppints egy lépésre a részletekért.';

  @override
  String get goalTreeRecenter => 'Ugrás oda, ahol tartasz';

  @override
  String get goalTreeShowAll => 'Az egész fa mutatása';

  @override
  String get goalTreeNoPath =>
      'Néhány mutatónak még nincs útja, ezért az ága csak a mutatót mutatja.';

  @override
  String get goalTreeNoJoins =>
      'A mutatóid még nem kapcsolódnak össze, ezért minden gyökér egyenesen a célhoz fut.';

  @override
  String get goalTreeGenerate => 'Út létrehozása';

  @override
  String get goalTreeGenerated => 'Az út elkészült';

  @override
  String get goalTreeRegenerate => 'Út újbóli létrehozása';

  @override
  String get goalTreeFixHint => 'Megfelel neked ez a rész?';

  @override
  String get goalTreeAlreadyDone => 'Már kész';

  @override
  String get goalTreeTooVague => 'Túl homályos, bontsd fel';

  @override
  String get goalTreeNotForMe => 'Nem nekem való, más mód';

  @override
  String get goalTreeUpdated => 'Fa frissítve';

  @override
  String get goalTreeRebuildTitle => 'Újra lebontod a célt?';

  @override
  String get goalTreeRebuildBody =>
      'Az MI újra elkészíti a fát, a lehető legegyszerűbben, és részei lecserélik a cél mutatóit. A rajtuk rögzített haladás elvész.';

  @override
  String get planGoalsChanged =>
      'A céljaid megváltoztak a terv elkészítése óta, ezért néhány blokk már nem létező lépésekhez tartozik.';

  @override
  String get planGoalsChangedRemake => 'A mai terv újrakészítése';

  @override
  String indicatorBy(String date) {
    return '$date-ig';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent% lemaradás';
  }
}
