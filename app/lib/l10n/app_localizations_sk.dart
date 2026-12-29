// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String get offlineBadge =>
      'Offline · tvoje údaje sú uložené v tomto zariadení';

  @override
  String get activationRecovery => 'Deň regenerácie';

  @override
  String get activationSoft => 'Pokojné tempo';

  @override
  String get activationNormal => 'Bežný deň';

  @override
  String get activationIntense => 'Intenzívny deň';

  @override
  String get activationSprint => 'Režim šprintu';

  @override
  String get actionWork => 'Práca';

  @override
  String get actionMeeting => 'Stretnutie';

  @override
  String get actionExercise => 'Cvičenie';

  @override
  String get actionMeal => 'Jedlo';

  @override
  String get actionLearning => 'Učenie';

  @override
  String get actionAdmin => 'Administratíva';

  @override
  String get actionCreative => 'Kreatívne';

  @override
  String get actionRest => 'Oddych';

  @override
  String get actionFree => 'Voľno';

  @override
  String get actionCommute => 'Dochádzanie';

  @override
  String get actionPersonal => 'Osobné';

  @override
  String get slotMorning => 'Celé dopoludnie';

  @override
  String get slotAfternoon => 'Celé popoludnie';

  @override
  String get slotEvening => 'Celý večer';

  @override
  String get slotAllDay => 'Celý deň';

  @override
  String get navToday => 'Dnes';

  @override
  String get navObjectives => 'Ciele';

  @override
  String get navEvents => 'Udalosti';

  @override
  String get navWeek => 'Týždeň';

  @override
  String get navSettings => 'Nastavenia';

  @override
  String get discardChangesTitle => 'Zahodiť zmeny?';

  @override
  String get discardChangesBody => 'Neuložené zmeny sa stratia.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get discard => 'Zahodiť';

  @override
  String get difficultyEasy => 'Ľahké';

  @override
  String get difficultyModerate => 'Stredné';

  @override
  String get difficultyHard => 'Ťažké';

  @override
  String get difficultyVeryHard => 'Veľmi ťažké';

  @override
  String get difficultyUnreachable => 'Nedosiahnuteľné';

  @override
  String get difficultyTitle => 'Náročnosť';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukazovateľov prekročilo termín nedokončených.',
      few: '$count ukazovatele prekročili termín nedokončené.',
      one: '$count ukazovateľ prekročil termín nedokončený.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Pred $date už nemáš žiadny voľný čas.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Do $date potrebuješ $pct % svojho voľného času: nezmestí sa to.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Do $date využiješ $pct % svojho voľného času.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udalostí pred termínmi',
      few: '$count udalosti pred termínmi',
      one: '$count udalosť pred termínmi',
      zero: 'Pred termínmi nie sú žiadne udalosti',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udalostí pred termínmi ($time rezervované)',
      few: '$count udalosti pred termínmi ($time rezervované)',
      one: '$count udalosť pred termínmi ($time rezervované)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Potrebuješ $time denne';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Po pevnom rozvrhu máš denne $time voľna';
  }

  @override
  String perDay(Object amount) {
    return '$amount/deň';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/deň²';
  }

  @override
  String get ofGoal => 'z cieľa';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      few: '$count dni',
      one: '$count deň',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Rýchlosť pokroku: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Zrýchlenie pokroku: $value';
  }

  @override
  String get requiredLabel => 'Potrebné:';

  @override
  String get onTrack => 'Podľa plánu';

  @override
  String get behind => 'Pozadu';

  @override
  String get breakdownTitle => 'Dnešný plán';

  @override
  String breakdownShort(Object time) {
    return 'Chýba $time · najnaliehavejšie prvé';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Potrebuješ $needed z $free voľna';
  }

  @override
  String get breakdownStepTime => 'Dostupný čas';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time aktívne';
  }

  @override
  String get breakdownStepReps => 'Dnešné opakovania';

  @override
  String get breakdownNothingDue => 'Na dnes nič';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (zostáva $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Potrebný čas';

  @override
  String breakdownTotal(Object time) {
    return 'Spolu: $time';
  }

  @override
  String get breakdownStepEvents => 'Udalosti';

  @override
  String get breakdownNoEvents => 'Dnes žiadne';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervované';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: bez dĺžky, čas si nájdeš sám';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Priprav $name (o $count dní)',
      few: 'Priprav $name (o $count dni)',
      one: 'Priprav $name (o $count deň)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Čakajúce kroky: $name';
  }

  @override
  String get breakdownStepFixed => 'Pevný rozvrh';

  @override
  String get breakdownNoFixed => 'Bez pevného rozvrhu';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'termín bol $date';
  }

  @override
  String get breakdownDeadlineToday => 'termín dnes';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'do $date, $count dní',
      few: 'do $date, $count dni',
      one: 'do $date, $count deň',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Voľno pre ukazovatele';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time udalosti';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time pevné';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nedostatok času: chýba $time, najnaliehavejšie ide prvé';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Všetko sa zmestí, zostáva $time';
  }

  @override
  String get blockMarkDone => 'Označiť ako hotové';

  @override
  String get blockMoveLater => 'Presunúť na neskôr';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Presuň \"$label\" na neskôr';
  }

  @override
  String get blockSkip => 'Preskočiť tento blok';

  @override
  String blockSkipRequest(Object label) {
    return 'Odstráň blok \"$label\" a vyplň medzeru';
  }

  @override
  String get templatesLoadError =>
      'Šablóny týždňa sa nepodarilo načítať. Skús to znova.';

  @override
  String get templatesTitle => 'Šablóna týždňa';

  @override
  String get templatesSubtitle => 'Tvoj referenčný týždeň';

  @override
  String get templatesNew => 'Nová šablóna týždňa';

  @override
  String get templatesEmpty => 'Žiadne šablóny týždňa.';

  @override
  String get templatesEmptyHint =>
      'Označ svoje pevné záväzky; denný plán sa s nimi nikdy neprekryje.';

  @override
  String get objectivesLoadError =>
      'Ciele sa nepodarilo načítať. Skús to znova.';

  @override
  String get objectivesCreateWithAi => 'Vytvoriť s AI';

  @override
  String get objectivesNew => 'Nový cieľ';

  @override
  String get objectivesEmpty => 'Zatiaľ žiadne ciele.';

  @override
  String get objectivesEmptyHint => 'Stanov si merateľný cieľ s termínom.';

  @override
  String get objectivesWriteSeveralWithAi => 'Napísať niekoľko s AI';

  @override
  String get planMonthly => 'Mesačný';

  @override
  String get planMonthlyPrice => '4,99 € / mesiac';

  @override
  String get planMonthlyDetail => 'Zrušíš kedykoľvek.';

  @override
  String get planYearly => 'Ročný';

  @override
  String get planYearlyPrice => '39,99 € / rok';

  @override
  String get planYearlyDetail => 'Vychádza na 3,33 € mesačne.';

  @override
  String get planYearlyBadge => 'Ušetri 33 %';

  @override
  String get planLifetime => 'Doživotný';

  @override
  String get planLifetimePrice => '99,99 € jednorazovo';

  @override
  String get planLifetimeDetail => 'Jedna platba, žiadne obnovovanie.';

  @override
  String get premiumBenefit1 => 'Neobmedzené denné plány s AI';

  @override
  String get premiumBenefit2 => 'Návrhy, keď cieľ zaostáva';

  @override
  String get premiumFreePromise =>
      'Celé plánovanie a pripomienky zostanú navždy zadarmo. Premium pokrýva len hostovanú AI DuaStella.';

  @override
  String get premiumActivated => 'Premium aktivované! Ďakujeme.';

  @override
  String get premiumNoPaymentYet =>
      'Platba sa zatiaľ nenašla. Ak si práve zaplatil, počkaj pár sekúnd.';

  @override
  String get premiumCheckFailed =>
      'Predplatné sa nepodarilo overiť. Skontroluj pripojenie.';

  @override
  String get premiumCompleteInBrowser =>
      'Dokonči platbu v prehliadači a vráť sa do aplikácie, aby si ju aktivoval.';

  @override
  String get premiumLinkCopied =>
      'Prehliadač sa nepodarilo otvoriť. Odkaz na platbu bol skopírovaný do schránky.';

  @override
  String get premiumPaymentFailed =>
      'Platbu sa nepodarilo dokončiť. Skús to znova.';

  @override
  String get premiumPending =>
      'Google Play čaká na platbu. Premium sa zapne hneď, ako bude dokončená.';

  @override
  String get premiumOtherAccount =>
      'Tento nákup patrí inému účtu DuaStella. Prihlás sa týmto účtom, aby si ho mohol používať.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play nie je na tomto zariadení dostupný.';

  @override
  String get premiumManage => 'Spravovať';

  @override
  String get premiumActive => 'Premium aktívne';

  @override
  String get premiumThanks => 'Ďakujeme, že podporuješ Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plán $plan. Ďakujeme, že podporuješ Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Premeň svoje ciele na denné opakovania.';

  @override
  String get processing => 'Spracúvam…';

  @override
  String get continueLabel => 'Pokračovať';

  @override
  String get checking => 'Overujem…';

  @override
  String get premiumAlreadyPaid => 'Už som zaplatil: overiť predplatné';

  @override
  String get aiModelEmpty => 'Model nemôže byť prázdny.';

  @override
  String get aiSavedMissingKey =>
      'Nastavenia uložené. Na používanie AI je ešte potrebný kľúč API.';

  @override
  String get settingsSaved => 'Nastavenia uložené';

  @override
  String get saveError => 'Uloženie zlyhalo. Skús to znova.';

  @override
  String get settingsLoadError => 'Nastavenia sa nepodarilo načítať.';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get aiProviderTitle => 'Poskytovateľ AI';

  @override
  String get saving => 'Ukladám…';

  @override
  String get save => 'Uložiť';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Kľúč API pre $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError => 'Koniec dňa musí byť po jeho začiatku.';

  @override
  String get settingsUsableHours => 'Využiteľné hodiny';

  @override
  String get settingsDefaultActivation => 'Predvolená aktivácia';

  @override
  String get settingsAdvanced => 'Rozšírené možnosti';

  @override
  String get settingsContextSwitches => 'Prepínanie kontextu';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. denne: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Rezerva na prechod: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Začiatok vrcholu';

  @override
  String get settingsPeakEnd => 'Koniec vrcholu';

  @override
  String get settingsValleyStart => 'Začiatok útlmu';

  @override
  String get settingsValleyEnd => 'Koniec útlmu';

  @override
  String get active => 'Aktívne';

  @override
  String get templateWhatTitle => 'Čo budeš robiť?';

  @override
  String get templateWhatHint => 'napr. Učenie na skúšku';

  @override
  String get next => 'Ďalej';

  @override
  String get category => 'Kategória';

  @override
  String get back => 'Späť';

  @override
  String get templateWhenTitle => 'O koľkej?';

  @override
  String get start => 'Začiatok';

  @override
  String get end => 'Koniec';

  @override
  String get endAfterStart => 'Čas konca musí byť po začiatku';

  @override
  String templateOverlaps(Object days) {
    return 'Prekrýva existujúci blok: $days';
  }

  @override
  String get templateRepeatOn => 'Opakovať v:';

  @override
  String get confirm => 'Potvrdiť';

  @override
  String get templateNameRequired => 'Názov šablóny týždňa je povinný.';

  @override
  String get templateDeleteTitle => 'Odstrániť týždeň?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" a všetky jeho bloky budú natrvalo odstránené.';
  }

  @override
  String get delete => 'Odstrániť';

  @override
  String get templateDeleteError =>
      'Šablónu týždňa sa nepodarilo odstrániť. Skús to znova.';

  @override
  String get templateNameHint => 'Názov šablóny týždňa…';

  @override
  String get templateDeleteTooltip => 'Odstrániť šablónu týždňa';

  @override
  String get templateNoBlocks => 'V tento deň žiadne bloky';

  @override
  String get templateNoBlocksHint =>
      'Ťukni na \"Nový blok\" a pridaj svoje pevné záväzky.';

  @override
  String get templateDeleteBlock => 'Odstrániť blok';

  @override
  String get templateNewBlock => 'Nový blok';

  @override
  String get eventsLoadError =>
      'Udalosti sa nepodarilo načítať. Skús to znova.';

  @override
  String get eventsSubtitle => 'Dôležité dátumy roka';

  @override
  String get eventsNew => 'Nová udalosť';

  @override
  String get eventsEmpty => 'Žiadne výročné udalosti';

  @override
  String get eventsEmptyHint =>
      'Pridaj narodeniny, výročia\na ďalšie opakujúce sa dátumy.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní prípravy',
      few: '$count dni prípravy',
      one: '$count deň prípravy',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krokov',
      few: '$count kroky',
      one: '$count krok',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nový následný krok';

  @override
  String get description => 'Popis';

  @override
  String get eventPostActionHint => 'napr. Poslať poďakovanie';

  @override
  String get eventDeadlineHours => 'Termín (hodiny)';

  @override
  String get enterNumberAboveZero => 'Zadaj číslo väčšie ako 0';

  @override
  String get eventActionType => 'Typ kroku';

  @override
  String get add => 'Pridať';

  @override
  String get eventDelete => 'Odstrániť udalosť';

  @override
  String deleteConfirmBody(Object name) {
    return 'Odstrániť \"$name\"? Túto akciu nemožno vrátiť.';
  }

  @override
  String get remove => 'Odstrániť';

  @override
  String get deleteError => 'Odstránenie zlyhalo. Skús to znova.';

  @override
  String get eventEdit => 'Upraviť udalosť';

  @override
  String get name => 'Názov';

  @override
  String get eventNameHint => 'napr. Výročná schôdza';

  @override
  String get requiredField => 'Povinné';

  @override
  String get eventDate => 'Dátum';

  @override
  String get eventAnnual => 'Každý rok';

  @override
  String get eventOneOff => 'Iba raz';

  @override
  String get eventsSearchNow => 'Hľadať podujatia teraz';

  @override
  String eventsSearchDone(int count) {
    return 'Nájdené navrhované podujatia: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Najprv pridajte cieľ, aby ste mohli hľadať súvisiace podujatia.';

  @override
  String get eventsSearchLimit =>
      'Dosiahli ste limit vyhľadávania podujatí. Skúste to neskôr.';

  @override
  String get settingsEventLocation => 'Miesto pre podujatia';

  @override
  String get settingsCity => 'Mesto';

  @override
  String get settingsCityHint => 'napr. Bratislava';

  @override
  String get settingsOnlineOnly => 'Iba online podujatia';

  @override
  String get eventsSearchError =>
      'Podujatia sa nepodarilo vyhľadať. Skúste to znova.';

  @override
  String get eventsSuggested => 'Navrhované';

  @override
  String get eventsSuggestedAdd => 'Pridať';

  @override
  String get eventsSuggestedAdded =>
      'Podujatie bolo pridané medzi vaše podujatia';

  @override
  String get eventsSuggestedAddError => 'Podujatie sa nepodarilo pridať.';

  @override
  String get eventsSuggestedOpenLink => 'Otvoriť odkaz';

  @override
  String get eventsSuggestedOpenError => 'Odkaz sa nepodarilo otvoriť.';

  @override
  String get eventSlot => 'Časť dňa';

  @override
  String get eventSlotHelper => 'Blokuje túto časť dňa v pláne.';

  @override
  String get eventNoSlot => 'Bez časti dňa';

  @override
  String get duration => 'Dĺžka';

  @override
  String get eventDurationHelper =>
      'Tento čas sa rezervuje v pláne dňa. Bez dĺžky: čas si nájdeš sám.';

  @override
  String get noDuration => 'Bez dĺžky';

  @override
  String get eventDurationCustom => 'Vlastné…';

  @override
  String get durationHoursLabel => 'Hodiny';

  @override
  String get durationMinutesLabel => 'Minúty';

  @override
  String get eventDurationInvalid => 'Zadajte trvanie od 1 min do 24 h';

  @override
  String get eventPrepDaysLabel => 'Dni prípravy';

  @override
  String get enterNumberAtLeastZero => 'Zadaj číslo ≥ 0';

  @override
  String get moreOptions => 'Ďalšie možnosti';

  @override
  String get goalColor => 'Farba cieľa';

  @override
  String get eventMinActivation => 'Minimálna úroveň aktivácie';

  @override
  String get eventNoMinimum => 'Bez minima';

  @override
  String get notes => 'Poznámky';

  @override
  String get eventPostActions => 'Následné kroky';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h potom';
  }

  @override
  String get eventDeletePostAction => 'Odstrániť následný krok';

  @override
  String get eventAddPostAction => 'Pridať následný krok';

  @override
  String get upcomingLoadError =>
      'Nadchádzajúce mesiace sa nepodarilo načítať. Skús to znova.';

  @override
  String get upcomingTitle => 'Nadchádzajúce mesiace';

  @override
  String get upcomingLegendEvent => 'Udalosť';

  @override
  String get upcomingLegendPlan => 'Uložený plán';

  @override
  String get upcomingLegendFinish => 'Ukazovateľ dokončený';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Dokončí opakovania $date';
  }

  @override
  String get upcomingNoEvents => 'Tento mesiac žiadne udalosti';

  @override
  String get builderNoneFound =>
      'V texte som nenašiel žiadne ciele. Skús o každom napísať trochu viac.';

  @override
  String get builderIntro =>
      'Napíš svoje ciele, ako ťa napadnú: jeden na riadok alebo všetky spolu. AI vytvorí každý aj s jeho ukazovateľmi.';

  @override
  String get builderHint =>
      'Schudnúť 5 kg do leta\nPrečítať tento rok 12 kníh\nNaučiť sa plávať kraul';

  @override
  String get builderCreating => 'Vytváram…';

  @override
  String get builderCreate => 'Vytvoriť ciele';

  @override
  String get builderReviewIntro =>
      'Odstráň tie, ktoré nechceš. Každý môžeš neskôr upraviť.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vytvoriť $count cieľov',
      few: 'Vytvoriť $count ciele',
      one: 'Vytvoriť $count cieľ',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Napísať znova';

  @override
  String get builderRemove => 'Odstrániť cieľ';

  @override
  String untilDate(Object date) {
    return 'do $date';
  }

  @override
  String get stepByStep => 'Krok za krokom';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Termín uplynul — pri \"$name\" ti ešte chýba $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Pri \"$name\" potrebuješ $amount/deň, aby si to stihol včas.';
  }

  @override
  String get reloadError => 'Nepodarilo sa znova načítať. Skús to znova.';

  @override
  String get valueLogged => 'Hodnota zaznamenaná';

  @override
  String get invalidNumber => 'Neplatné číslo';

  @override
  String get indicatorUpdated => 'Ukazovateľ aktualizovaný';

  @override
  String get objectiveDelete => 'Odstrániť cieľ';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Odstrániť \"$name\", jeho ukazovatele a celú históriu?';
  }

  @override
  String get objectiveEdit => 'Upraviť cieľ';

  @override
  String get logProgress => 'Zaznamenať pokrok';

  @override
  String get value => 'Hodnota';

  @override
  String get enterValue => 'Zadaj hodnotu';

  @override
  String get noteOptional => 'Poznámka (voliteľné)';

  @override
  String get indicators => 'Ukazovatele';

  @override
  String stepNumber(Object number) {
    return 'Krok $number';
  }

  @override
  String get currentLabel => 'Aktuálne:';

  @override
  String get history => 'História';

  @override
  String get noEntriesYet => 'Zatiaľ žiadne záznamy';

  @override
  String get currentValue => 'Aktuálna hodnota';

  @override
  String afterStep(Object name) {
    return 'Po: $name';
  }

  @override
  String get completed => 'Dokončené';

  @override
  String get currentStep => 'Aktuálny krok';

  @override
  String otherwiseDelays(Object name) {
    return 'Inak sa oneskorí \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Termín ukazovateľa nemôže byť po termíne cieľa';

  @override
  String get addAtLeastOneIndicator =>
      'Na uloženie cieľa pridaj aspoň jeden ukazovateľ';

  @override
  String get duplicateIndicatorNames =>
      'Niektoré ukazovatele majú rovnaký názov';

  @override
  String get fillBeforeGenerating =>
      'Pred generovaním vyplň názov, jednotku a cieľovú hodnotu.';

  @override
  String get goalMustBeNumber => 'Cieľová hodnota musí byť platné číslo.';

  @override
  String get replaceIndicatorsTitle => 'Nahradiť ukazovatele?';

  @override
  String get replaceIndicatorsBody =>
      'Súčasné ukazovatele sa nahradia tými, ktoré navrhne AI.';

  @override
  String get replace => 'Nahradiť';

  @override
  String get theGoal => 'Cieľ';

  @override
  String get objectiveNameHint => 'Mať brušáky, 50 tis. €, Partnera…';

  @override
  String get objectiveDescriptionHint => 'Čo tento cieľ zmení v tvojom živote?';

  @override
  String get unit => 'Jednotka';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Cieľová hodnota';

  @override
  String get mustBeAboveZero => 'Musí byť väčšie ako 0';

  @override
  String get deadline => 'Termín';

  @override
  String get initialValue => 'Počiatočná hodnota';

  @override
  String get initialValueHint =>
      'Voliteľné — zaznamenaj východiskový bod hneď.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Činnosti, vďaka ktorým bude dosiahnutie cieľa nevyhnutné.';

  @override
  String get noIndicatorsWarning =>
      'Žiadne ukazovatele — plán nebude vedieť, čo naplánovať.';

  @override
  String get stepByStepHint =>
      'Jeden po druhom, v tomto poradí: ďalší začne, keď predchádzajúci skončí.';

  @override
  String get saveChanges => 'Uložiť zmeny';

  @override
  String get createGoal => 'Vytvoriť cieľ';

  @override
  String indicatorNumber(Object number) {
    return 'Ukazovateľ $number';
  }

  @override
  String get moveStepUp => 'Posunúť krok nahor';

  @override
  String get moveStepDown => 'Posunúť krok nadol';

  @override
  String get deleteIndicator => 'Odstrániť ukazovateľ';

  @override
  String get indicatorNameHint => '10 000 šachových úloh';

  @override
  String get actionDescription => 'Popis činnosti';

  @override
  String get actionDescriptionHint => 'Riešiť taktické úlohy na Lichess';

  @override
  String get indicatorUnitHint => 'úlohy, knihy…';

  @override
  String get total => 'Spolu';

  @override
  String get invalid => 'Neplatné';

  @override
  String get current => 'Aktuálne';

  @override
  String get minutesPerUnit => 'Minúty na jednotku';

  @override
  String get minutesPerUnitHint => 'napr. 3 min na úlohu';

  @override
  String get indicatorDeadline => 'Termín ukazovateľa';

  @override
  String get oncePerDay => 'Raz denne';

  @override
  String get oncePerDayHint =>
      'Najviac jedno opakovanie denne, pre denné návyky ako vypiť 2 l vody';

  @override
  String get onboardingSkip => 'Preskočiť';

  @override
  String get onboardingNext => 'Ďalej';

  @override
  String get onboardingWelcomeTitle => 'Vitaj v Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Zobraziť úvod';

  @override
  String get accountTitle => 'Účet';

  @override
  String get accountSignedOut =>
      'Voliteľné. Potrebné pre Premium, aby fungovalo na všetkých tvojich zariadeniach.';

  @override
  String get accountSignIn => 'Prihlásiť sa';

  @override
  String get accountSignOut => 'Odhlásiť sa';

  @override
  String get accountDelete => 'Odstrániť účet';

  @override
  String get accountDeleteConfirm =>
      'Odstrániť účet? Aktívne predplatné Premium sa zruší a účet sa vymaže zo servera. Tvoje plány zostanú v tomto zariadení.';

  @override
  String get accountDeleted => 'Účet odstránený.';

  @override
  String get accountDeleteError =>
      'Účet sa nepodarilo odstrániť. Skús to znova.';

  @override
  String accountSignedInAs(Object email) {
    return 'Prihlásený ako $email';
  }

  @override
  String get signInIntro =>
      'Prihlás sa e-mailom a heslom. Si tu nový? Zvoľ heslo s aspoň 8 znakmi a vytvor si účet.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Poslať kód';

  @override
  String signInCodeSent(Object email) {
    return 'Poslali sme šesťmiestny kód na $email. Zadaj ho nižšie.';
  }

  @override
  String get signInCode => 'Šesťmiestny kód';

  @override
  String get signInResend => 'Poslať nový kód';

  @override
  String get signInChangeEmail => 'Použiť iný e-mail';

  @override
  String get signInErrorEmail => 'Zadaj platný e-mail.';

  @override
  String get signInErrorCode => 'Kód je nesprávny alebo vypršal.';

  @override
  String get signInErrorTooSoon => 'Počkaj minútu, kým požiadaš o ďalší kód.';

  @override
  String get signInErrorTooMany =>
      'Príliš veľa pokusov. Požiadaj o nový kód neskôr.';

  @override
  String get signInErrorUnavailable =>
      'Prihlásenie teraz nie je dostupné. Skús to neskôr.';

  @override
  String get signInErrorNetwork =>
      'Server nie je dostupný. Skontroluj pripojenie.';

  @override
  String get signInPassword => 'Heslo';

  @override
  String get signInCreateAccount => 'Vytvoriť účet';

  @override
  String get signInUseCode => 'Radšej mi pošli kód e-mailom';

  @override
  String get signInErrorPassword => 'Nesprávny e-mail alebo heslo.';

  @override
  String get signInErrorPasswordLength => 'Heslo musí mať aspoň 8 znakov.';

  @override
  String get signInErrorExists =>
      'Účet s týmto e-mailom už existuje. Prihlás sa jeho heslom.';

  @override
  String get premiumSignInNeeded =>
      'Prihlás sa, aby si mohol používať Premium: zostane pri tvojom účte, na všetkých tvojich zariadeniach.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizuje váš deň podľa vašich cieľov, termínov, rutiny a energie. Na tvorbu plánov používa AI.';

  @override
  String get howtoWelcomeText =>
      'Takto sa používa, v 3 rýchlych krokoch: napíš svoje ciele, zadaj svoj pevný týždeň a pridaj udalosti roka. Potom ti aplikácia naplánuje každý deň.';

  @override
  String get howtoObjectivesTitle => '1. Napíš svoje ciele';

  @override
  String howtoObjectivesText(Object tab) {
    return 'V sekcii „$tab“ napíšeš, čo chceš dosiahnuť a do kedy, napríklad „prečítať 12 kníh do decembra“. Aplikácia vypočíta, koľko robiť každý deň.';
  }

  @override
  String get howtoWeekTitle => '2. Zadaj svoj pevný týždeň';

  @override
  String howtoWeekText(Object tab) {
    return 'V sekcii „$tab“ zadáš svoj pevný týždeň: prácu, vyučovanie, posilňovňu, rodinu… Každý denný plán tieto časy dodrží.';
  }

  @override
  String get howtoEventsTitle => '3. Pridaj udalosti roka';

  @override
  String howtoEventsText(Object tab) {
    return 'V sekcii „$tab“ pridáš narodeniny, skúšky alebo predĺženia. Aplikácia ťa pripraví vopred a pripomenie, čo príde potom.';
  }

  @override
  String get howtoTodayTitle => 'Tvoj plán na každý deň';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'V sekcii „$tab“ máš plán dňa: ťukni na „$button“, odškrtávaj hotové bloky a uprav ho, keď sa plány zmenia.';
  }

  @override
  String get howtoNotifTitle => 'Pripomienky';

  @override
  String get howtoNotifText =>
      'Povoľ upozornenia a aplikácia ti dá vedieť, keď sa začne každý blok tvojho plánu.';

  @override
  String get howtoNotifAllow => 'Povoliť upozornenia';

  @override
  String get howtoNotifAllowed => 'Upozornenia povolené.';

  @override
  String get howtoNotifLater =>
      'Pripomienky môžeš zapnúť neskôr v Nastaveniach.';

  @override
  String get howtoAccountTitle => 'Tvoj účet (voliteľné)';

  @override
  String get howtoAccountText =>
      'Aplikáciu môžeš používať bez účtu. Pre Premium (plány s AI a skutočné podujatia pre tvoje ciele) si vytvor bezplatný účet cez Google alebo e-mail.';

  @override
  String get howtoStartSetup => 'Začať nastavenie';

  @override
  String guideStepOf(int n, int total) {
    return 'Krok $n z $total';
  }

  @override
  String get guideObjectivesTitle => 'Sem napíš svoje ciele';

  @override
  String get guideObjectivesText =>
      'Ťukni hore na + a napíš, čo chceš dosiahnuť a do kedy.';

  @override
  String get guideEventsTitle => 'Sem pridaj udalosti roka';

  @override
  String get guideEventsText =>
      'Ťukni hore na + a pridaj narodeniny, skúšky alebo predĺženia.';

  @override
  String get guideTodayStepTitle => 'Vytvor si deň';

  @override
  String guideTodayStepText(String button) {
    return 'Ťukni na „$button“ a aplikácia zostaví dnešný plán zo všetkého, čo si nastavil(a).';
  }

  @override
  String get guideTodayTitle => 'Všetko pripravené!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Toto je „$tab“: ťukni na „$button“ a dostaneš dnešný plán. Pripomenieme ti, keď niečo začína.';
  }

  @override
  String get guideWaiting => 'Na pokračovanie pridaj aspoň jednu položku.';

  @override
  String get guideSkipStep => 'Preskočiť';

  @override
  String get guideDone => 'Hotovo';

  @override
  String get guideExit => 'Zavrieť sprievodcu';

  @override
  String get settingsWakeTime => 'Čas vstávania';

  @override
  String get settingsBedTime => 'Čas spánku';

  @override
  String get settingsPlanFrom => 'Plánovať od';

  @override
  String get settingsPlanUntil => 'Plánovať do';

  @override
  String get settingsWindowOutsideDay =>
      'Plánovateľné hodiny musia byť medzi časom vstávania a časom spánku.';

  @override
  String get guideObjectivesWaiting =>
      'Na pokračovanie pridajte cieľ s termínom a metrikou.';

  @override
  String get settingsNotifications => 'Pripomienky';

  @override
  String get settingsNotificationsHint =>
      'Upozornenie, keď začína každý blok tvojho plánu.';

  @override
  String get settingsCalendarSync => 'Synchronizácia kalendárov';

  @override
  String get settingsCalendarSyncHint =>
      'Predvolene vypnutá. Používa kalendáre Google, Apple alebo Outlook v tomto telefóne.';

  @override
  String get settingsCalendarRead => 'Čítať moje kalendáre';

  @override
  String get settingsCalendarReadHint =>
      'Tvoj plán sa nikdy neprekrýva so stretnutiami.';

  @override
  String get settingsCalendarWrite => 'Zapisovať plán do kalendára DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Odstrániť kalendár DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plán sa doň už nezapisuje. Odstrániť kalendár DuaStella a jeho udalosti z tohto telefónu? Ostatné kalendáre sa nemenia.';

  @override
  String get settingsCalendarCleanupKeep => 'Ponechať';

  @override
  String get settingsCalendarWriteHint => 'Ostatné kalendáre sa nikdy nemenia.';

  @override
  String get settingsCalendarPick => 'Kalendáre na kontrolu';

  @override
  String get settingsCalendarNoAccess =>
      'Žiadny prístup ku kalendárom. Ťukni a povoľ ho.';

  @override
  String get todayExternalEventLabel => 'Udalosť z kalendára';

  @override
  String get blockEventLabel => 'Udalosť';

  @override
  String get todayExternalEventBusy => 'Obsadené';

  @override
  String get settingsCoachMode => 'Láskavý kouč';

  @override
  String get settingsCoachModeHint =>
      'Keď je ťažké začať: upozornenie 5 minút pred každým blokom a „Stále na tom?“, keď skončí.';

  @override
  String get syncKeyTitle => 'Šifrovanie synchronizácie';

  @override
  String get syncKeySignedOut =>
      'Prihlás sa a nastav synchronizáciu medzi svojimi zariadeniami šifrovanú end-to-end.';

  @override
  String get syncKeyNone =>
      'Tvoje údaje sa pred synchronizáciou šifrujú na tomto zariadení kľúčom, ktorý majú len tvoje zariadenia. Vytvor kľúč na prvom zariadení a na ostatných zadaj ten istý.';

  @override
  String get syncKeyCreate => 'Vytvoriť kľúč';

  @override
  String get syncKeyEnter => 'Už mám kľúč';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Kľúč nastavený na tomto zariadení · odtlačok $fingerprint. Každé zariadenie s rovnakým kľúčom ukazuje rovnaký odtlačok.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Toto zariadenie nemohlo kľúč bezpečne uložiť. Po reštarte aplikácie ho zadaj znova.';

  @override
  String get syncKeyOffline =>
      'Offline. Kľúč zostáva na tomto zariadení a použije sa, keď budeš znova online.';

  @override
  String get syncKeyRemove => 'Odstrániť kľúč z tohto zariadenia';

  @override
  String get syncKeyRemoveConfirm =>
      'Synchronizácia sa na tomto zariadení zastaví, kým kľúč znova nezadáš. Tvoje údaje tu sa nevymažú.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Toto je tvoj kód na obnovenie. Zapíš si ho alebo ho ulož do správcu hesiel: budeš ho potrebovať na ostatných zariadeniach a nikto, ani my, ho nedokáže obnoviť. Môžeš ho nahradiť vlastnou heslovou frázou s aspoň $count znakmi.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Zadaj kód na obnovenie alebo heslovú frázu, ktorú si vytvoril na prvom zariadení.';

  @override
  String get syncKeyField => 'Kód na obnovenie alebo heslová fráza';

  @override
  String get syncKeyCopy => 'Kopírovať';

  @override
  String get syncKeyCopied => 'Skopírované';

  @override
  String get syncKeySavedCheck => 'Uložil som ho na bezpečné miesto';

  @override
  String syncKeyTooShort(Object count) {
    return 'Použi aspoň $count znakov.';
  }

  @override
  String get syncKeyDeriving => 'Vytvára sa kľúč…';

  @override
  String get syncKeyError => 'Kľúč sa nepodarilo vytvoriť. Skús to znova.';

  @override
  String get syncTitle => 'Synchronizácia';

  @override
  String get syncSwitchHint =>
      'Šifruj plány, ciele, udalosti a nastavenia na tomto zariadení a synchronizuj ich s ostatnými zariadeniami.';

  @override
  String get syncNever => 'Zatiaľ nesynchronizované';

  @override
  String syncLastSync(Object time) {
    return 'Naposledy synchronizované: $time';
  }

  @override
  String get syncSyncing => 'Synchronizuje sa…';

  @override
  String get syncNow => 'Synchronizovať teraz';

  @override
  String syncPending(Object count) {
    return 'Zmeny čakajúce na odoslanie: $count';
  }

  @override
  String get syncSignedOut =>
      'Na synchronizáciu medzi zariadeniami sa prihlás.';

  @override
  String get syncNeedsKey =>
      'Na spustenie synchronizácie nastav nižšie synchronizačný kľúč.';

  @override
  String get syncOffline =>
      'Offline. Zmeny sú uložené v tomto zariadení a odošlú sa, keď budeš znova online.';

  @override
  String syncWrongKey(Object count) {
    return 'Zmeny z iného zariadenia, ktoré sa nepodarilo dešifrovať: $count. Skontroluj, či všetky zariadenia ukazujú rovnaký odtlačok kľúča.';
  }

  @override
  String get syncStorageFull => 'Úložisko synchronizácie tvojho účtu je plné.';

  @override
  String get syncServerError =>
      'Synchronizácia zlyhala. Čoskoro sa skúsi znova.';

  @override
  String get privacyHeadline => 'Tvoje údaje patria tebe';

  @override
  String get privacyOfflineTitle => 'Funguje offline';

  @override
  String get privacyOfflineText =>
      'Celá aplikácia beží v tvojom zariadení. Plánuj deň, upravuj ciele a dostávaj pripomienky bez pripojenia; zmeny sa zosynchronizujú, keď budeš znova online.';

  @override
  String get privacySyncTitle => 'Synchronizuje súkromne';

  @override
  String get privacySyncText =>
      'Telefón, počítač aj prehliadač zdieľajú rovnaké plány, šifrované end-to-end kľúčom, ktorý majú len tvoje zariadenia. Náš server ukladá údaje, ktoré nedokáže prečítať.';

  @override
  String get privacyKeyTitle =>
      'Tvoj kľúč k AI nikdy neopustí tvoje zariadenie';

  @override
  String get privacyKeyText =>
      'Použi vlastný kľúč k AI: zostáva v zabezpečenom úložisku tvojho zariadenia a ide len k tvojmu poskytovateľovi AI, nikdy na náš server ani do synchronizácie.';

  @override
  String get signInTitle => 'Prihlásiť sa alebo vytvoriť účet';

  @override
  String get signInAccountIntro =>
      'Vytvorenie účtu a prihlásenie je ten istý krok: prvýkrát sa tvoj účet vytvorí. Tvoje plány zostanú v tomto telefóne.';

  @override
  String get signInWithGoogle => 'Pokračovať cez Google';

  @override
  String get signInOr => 'alebo';

  @override
  String get signInWithEmail => 'Pokračovať e-mailom';

  @override
  String get notifChannelName => 'Pripomienky plánu';

  @override
  String get notifChannelDescription =>
      'Upozornenie, keď začína každý blok tvojho denného plánu.';

  @override
  String get notifDefaultTitle => 'Čas na ďalší blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Teraz: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Začína o 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Stále na tom?';

  @override
  String get notifActionDone => 'Hotovo';

  @override
  String get notifActionMoveLater => 'Presunúť na neskôr';

  @override
  String get progressAndDate => 'Pokrok a dátum';

  @override
  String get planLoadError => 'Plán sa nepodarilo načítať. Skús to znova.';

  @override
  String get pickDay => 'Vyber deň';

  @override
  String get blockStateSaveError =>
      'Stav bloku sa nepodarilo uložiť. Skús to znova.';

  @override
  String get indicatorProgressSaveError =>
      'Pokrok ukazovateľa sa nepodarilo uložiť. Skús to znova.';

  @override
  String get dataLoadError => 'Údaje sa nepodarilo načítať. Skús to znova.';

  @override
  String get generatePlanToday => 'Vygenerovať dnešný plán';

  @override
  String generatePlanForDate(Object date) {
    return 'Vygenerovať plán na $date';
  }

  @override
  String get activationLevel => 'Úroveň aktivácie';

  @override
  String get noWeekTemplate => 'Bez šablóny týždňa';

  @override
  String get restrictionsToday => 'Dnešné obmedzenia (voliteľné)';

  @override
  String restrictionsForDate(Object date) {
    return 'Obmedzenia na $date (voliteľné)';
  }

  @override
  String get restrictionsHint => 'Napr.: Žiadne stretnutia pred 10… (číta AI)';

  @override
  String get generatePlan => 'Vygenerovať plán';

  @override
  String get startOverTitle => 'Začať odznova?';

  @override
  String get startOverBody => 'Súčasný plán bude nahradený.';

  @override
  String get previousDay => 'Predchádzajúci deň';

  @override
  String get nextDay => 'Ďalší deň';

  @override
  String get noPlanToday => 'Na dnes žiadny plán';

  @override
  String noPlanForDate(Object date) {
    return 'Žiadny plán na $date';
  }

  @override
  String get noPlanHint => 'Vygeneruj si osobný plán\na začni svoj deň.';

  @override
  String get generating => 'Generujem…';

  @override
  String get generateMyPlanToday => 'Vygenerovať môj plán na dnes';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Vygenerovať môj plán na $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Z plánu zostáva $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done z $total blokov',
      one: '$done z $total bloku',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Dnes sa nezmestí';

  @override
  String get addError => 'Pridanie zlyhalo. Skús to znova.';

  @override
  String get onlyTodayBlocks => 'Odškrtávať môžeš len dnešné bloky.';

  @override
  String get howThisScheduleWasMade => 'Ako tento rozvrh vznikol';

  @override
  String get adjusting => 'Upravujem…';

  @override
  String get adjustPlan => 'Upraviť plán';

  @override
  String get adjustHint =>
      'Napr.: Presuň cvičenie na popoludnie, pridaj šlofík…';

  @override
  String get applyAdjustment => 'Použiť úpravu';

  @override
  String get startOver => 'Začať odznova';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blok prekrýval pevný záväzok (\"$description\", $time) a bol odstránený.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'AI presunula, skrátila alebo odstránila pevný záväzok (\"$description\", $time); bol automaticky obnovený.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tvoj rozvrh je dnes plný: nájdi čas na \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bolo odstránených $count blokov, ktoré neboli tvojimi ukazovateľmi.',
      few: 'Boli odstránené $count bloky, ktoré neboli tvojimi ukazovateľmi.',
      one: 'Bol odstránený $count blok, ktorý nebol tvojím ukazovateľom.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Pre $provider nie je nastavený kľúč API. Pridaj ho v Nastaveniach, aby si mohol generovať plány s AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI vrátila odpoveď v neočakávanom formáte. Skús to znova.';

  @override
  String errorAiService(Object code) {
    return 'Služba AI vrátila chybu (kód $code). Skús to znova o pár minút.';
  }

  @override
  String get errorAiUnreadable =>
      'AI vrátila odpoveď, ktorej nebolo možné porozumieť. Skús to znova.';

  @override
  String get errorAiTimeout =>
      'Požiadavka na AI trvala príliš dlho. Skús to znova.';

  @override
  String get errorAiConnection =>
      'Nepodarilo sa pripojiť k službe AI. Skontroluj pripojenie na internet a skús to znova.';

  @override
  String get errorUnexpected => 'Vyskytla sa neočakávaná chyba. Skús to znova.';

  @override
  String warnActivationRaised(Object level) {
    return 'Úroveň aktivácie zvýšená na \"$level\" pre blížiacu sa udalosť.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Ukazovatele dnes potrebujú $needed min, ale k dispozícii je len $available min; chýba $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Prepínanie kontextu: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktívny čas ($active min) pod minimom ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktívny čas ($active min) nad maximom ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Rozvrh zostavený v aplikácii, bez AI: najprv pevné záväzky a udalosti; potom každý cieľ v jednom súvislom bloku, najviac zaostávajúci prvý';

  @override
  String localPlanPeak(Object time) {
    return ', duševná práca vo vrchole energie ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' a cvičenie v útlme energie ($time)';
  }

  @override
  String get templateAiButton => 'Napísať môj rozvrh';

  @override
  String get templateAiTitle => 'Opíš svoj pevný rozvrh';

  @override
  String get templateAiHint =>
      'Napr.: Práca 8:00–17:00 od pondelka do piatku, posilňovňa utorok a štvrtok 19:00–20:30';

  @override
  String get templateAiCreate => 'Vytvoriť bloky';

  @override
  String templateAiAdded(int count) {
    return 'Pridané bloky: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nepridané pre prekrývanie: $count';
  }

  @override
  String get templateAiNone =>
      'Nenašiel sa žiadny rozvrh. Skús to s dňami a časmi.';

  @override
  String get templateAiOrImage =>
      'Alebo pridaj fotku či snímku obrazovky svojho rozvrhu.';

  @override
  String get templateAiGallery => 'Galéria';

  @override
  String get templateAiCamera => 'Fotoaparát';

  @override
  String get templateAiImageAdded => 'Obrázok pridaný';

  @override
  String get templateAiImageRemove => 'Odstrániť obrázok';

  @override
  String get eventsSearchPremiumOnly =>
      'Na použitie tejto funkcie potrebuješ Premium. Premium nájde skutočné podujatia v tvojom okolí súvisiace s tvojimi cieľmi.';

  @override
  String get eventsSearchSeePremium => 'Zobraziť Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Podujatia pre tvoje ciele';

  @override
  String get eventsPremiumTeaserText =>
      'S Premium sa dozvieš o všetkých skutočných podujatiach súvisiacich s tvojimi cieľmi (turnaje, jazykové výmeny, bežecké preteky…) v tvojom okolí alebo online, s dátumom a odkazom, a jedným ťuknutím si ich pridáš do plánu.';

  @override
  String get aiChoiceTitle => 'Ktorú AI chcete používať?';

  @override
  String get aiChoiceText => 'Kedykoľvek ju môžete zmeniť v Nastavenia → AI.';

  @override
  String get aiModeDuaStella => 'AI DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nič nenastavujete: AI beží na našom serveri. Vyžaduje účet a Premium.';

  @override
  String get aiModeOwnKey => 'Vlastný kľúč';

  @override
  String get aiModeOwnKeyText =>
      'Vložte svoj kľúč Anthropic alebo OpenAI. Platíte ho vy a uloží sa len v tomto telefóne.';

  @override
  String get aiModeLater => 'Neskôr';

  @override
  String get aiModeLaterText =>
      'Aplikácia funguje aj bez AI, s plánmi podľa pravidiel. Zmeníte to v Nastavenia → AI.';

  @override
  String get aiKeyCheck => 'Overiť a uložiť';

  @override
  String get aiKeyChecking => 'Overujem…';

  @override
  String get aiKeyValid => 'Kľúč funguje a je uložený';

  @override
  String get aiKeyInvalid =>
      'Tento kľúč nefunguje. Skontrolujte ho a skúste to znova.';

  @override
  String get errorAiOff =>
      'Nie je vybraná žiadna AI. Vyberte ju v Nastavenia → AI.';

  @override
  String get errorAiNeedsAccount =>
      'AI DuaStella vyžaduje účet. Prihláste sa v Nastaveniach.';

  @override
  String get errorAiNeedsPremium =>
      'AI DuaStella je súčasťou Premium. Získajte Premium alebo použite vlastný kľúč v Nastavenia → AI.';

  @override
  String get notNow => 'Teraz nie';

  @override
  String get planFree => 'Zadarmo';

  @override
  String get planFreeDetail =>
      'Ciele, rutiny, dátumy v roku, denné plány a pripomienky, navždy zadarmo. Plány podľa pravidiel alebo s vaším vlastným kľúčom.';

  @override
  String get onboardingAccountRequiredTitle => 'Váš účet';

  @override
  String get onboardingAccountRequiredText =>
      'AI DuaStella beží cez náš server, preto potrebuje účet. Prihláste sa cez Google alebo e-mailom.';

  @override
  String get onboardingPlansTitle => 'Vyberte si plán';

  @override
  String get onboardingFreeNeedsPremium =>
      'AI DuaStella vyžaduje Premium. Vyberte inú možnosť AI.';

  @override
  String get onboardingSignInTitle => 'Vytvorte si účet';

  @override
  String get onboardingSignInText =>
      'Na začiatok sa prihláste. Prvý príklad s AI je na nás.';

  @override
  String get demoTitle => 'Aký máte cieľ?';

  @override
  String get demoText =>
      'Čokoľvek: veľký, malý alebo trochu bláznivý. Napíšte ho a pozrite sa, ako by ho DuaStella uskutočnila.';

  @override
  String get demoHint => 'napr. Hovoriť po taliansky do leta';

  @override
  String get demoButton => 'Ukážte mi to';

  @override
  String get demoLoading => 'Plánujem váš cieľ…';

  @override
  String demoBy(String date) {
    return 'Do $date';
  }

  @override
  String get demoMetricsTitle => 'Merateľné kroky';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min každé';
  }

  @override
  String get demoStepsTitle => 'Etapy';

  @override
  String get demoSavedForLater =>
      'Keď budete nastavovať ciele, tento bude pripravený na uloženie.';

  @override
  String get demoUsed => 'Svoj príklad zadarmo ste už využili.';

  @override
  String get demoError =>
      'Príklad sa nepodarilo vytvoriť. Skúste to znova alebo napíšte cieľ inak.';

  @override
  String get demoSkip => 'Preskočiť';

  @override
  String get starterTitle => 'Začať so šablónou';

  @override
  String get starterHint =>
      'Jedno ťuknutie všetko vyplní. Zmeňte, čo chcete, a uložte.';

  @override
  String get starterHoursApplied => 'Vyplnené. Skontrolujte časy a uložte.';

  @override
  String get starterStudent => 'Študent';

  @override
  String get starterOffice => 'Kancelária 9–17';

  @override
  String get starterShift => 'Zmenová práca (6–14)';

  @override
  String get starterFreelancer => 'Živnostník';

  @override
  String get starterBlockClasses => 'Vyučovanie';

  @override
  String get starterBlockShift => 'Zmena';

  @override
  String get starterObjLanguage => 'Naučiť sa jazyk';

  @override
  String get starterObjRun => 'Zabehnúť 10 km';

  @override
  String get starterObjExam => 'Urobiť skúšku';

  @override
  String get starterObjReading => 'Prečítať 6 kníh';

  @override
  String get starterMetricLessons => 'Jazykové lekcie';

  @override
  String get starterMetricRuns => 'Tréningové behy';

  @override
  String get starterMetricStudy => 'Študijné bloky';

  @override
  String get starterMetricReading => 'Čítanie';

  @override
  String get starterUnitLessons => 'lekcií';

  @override
  String get starterUnitRuns => 'behov';

  @override
  String get starterUnitSessions => 'blokov';

  @override
  String get starterUnitBooks => 'kníh';

  @override
  String get guideFreeTimeTotal => 'týždenne na tvoje ciele';

  @override
  String get guideFitTitle => 'Zmestia sa tvoje ciele?';

  @override
  String get guideFitFits =>
      'Zmestia sa. Plány rozložia prácu do tvojho voľného času.';

  @override
  String get guideFitTight =>
      'Je to tesné. Dá sa to, ale s malou rezervou: každý stratený deň sa prejaví.';

  @override
  String get guideFitNoFit =>
      'Takto sa nezmestia. Posuň termín, zníž cieľ alebo jeden cieľ odober.';

  @override
  String get guideFitReview => 'Skontrolovať ciele';

  @override
  String get guideContinueAnyway => 'Aj tak pokračovať';

  @override
  String get demoUnavailable =>
      'Ukážka s AI teraz nie je dostupná. Ťukni na Preskočiť a pokračuj: ciele si nastavíš neskôr.';

  @override
  String get demoBusy =>
      'AI je teraz vyťažená. Skús to znova o minútu alebo ťukni na Preskočiť.';

  @override
  String get demoLoadingProfile =>
      'Predstavujem si niekoho, kto to už dokázal…';

  @override
  String get demoLoadingActions =>
      'Mením to na činnosti, ktoré môžeš opakovať a merať…';

  @override
  String get demoLoadingSteps => 'Radím kroky…';

  @override
  String get introHoursTitle => 'Kedy sa tvoj deň začína a končí?';

  @override
  String get introHoursText => 'Ťukni a nastav, kedy vstávaš a kedy ideš spať.';

  @override
  String get introHoursAwake => 'hore každý deň';

  @override
  String get introHoursNote =>
      'Tvoje plány začínajú 30 minút po zobudení a končia 30 minút pred spaním. Doladiť to môžeš v Nastaveniach.';

  @override
  String get introHoursTooShort =>
      'Nechaj medzi vstávaním a spaním aspoň 2 hodiny.';

  @override
  String get introWeekTitle => 'Ako vyzerá tvoj bežný týždeň?';

  @override
  String introWeekText(String tab) {
    return 'Vyber ten, ktorý sa najviac podobá tvojmu. Každý blok môžeš neskôr zmeniť v „$tab“.';
  }

  @override
  String get introWeekExisting =>
      'Už máš pevný týždeň. Jeho bloky môžeš upraviť tu alebo neskôr.';

  @override
  String get introWeekAdjust => 'Upraviť bloky';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal“ potrebuje asi $time týždenne.';
  }

  @override
  String get introGoalFits => 'Zmestí sa, s rezervou.';

  @override
  String get introGoalTight =>
      'Zmestí sa, ale tesne: každý stratený deň sa prejaví.';

  @override
  String get introGoalNoFit =>
      'Takto sa nezmestí. Pri ukladaní môžeš posunúť termín alebo znížiť cieľ.';

  @override
  String get aiRecommended => 'Odporúčané';

  @override
  String get recapTitle => 'Včerajší pokrok';

  @override
  String get recapIntro =>
      'Toto ste včera urobili a o koľko bližšie vás to posunulo:';

  @override
  String recapReps(String done, String progress) {
    return '$done včera · teraz $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cieľ $goal';
  }

  @override
  String recapCloser(String percent) {
    return 'o $percent % bližšie k cieľu';
  }

  @override
  String recapCloserIndicator(String percent) {
    return 'o $percent % bližšie k cieľu tohto ukazovateľa';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cieľ · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Ideme na to';

  @override
  String get catchUpTitle => 'Doplnenie';

  @override
  String get catchUpIntro =>
      'Ako dopadli tieto bloky z posledných dní? Tvoj pokrok sa opraví skôr, než sa naplánuje dnešok.';

  @override
  String get catchUpDone => 'Hotovo';

  @override
  String get catchUpPart => 'Časť';

  @override
  String get catchUpSkipped => 'Preskočené';

  @override
  String catchUpReps(String count) {
    return 'Plánované opakovania: $count';
  }

  @override
  String get catchUpRepsDone => 'Hotové opakovania';

  @override
  String get catchUpContinue => 'Naplánovať dnešok';

  @override
  String get reviewChip => 'Ukazovatele splnené · ako to dopadlo?';

  @override
  String get reviewAchievedChip => 'Splnené';

  @override
  String get reviewMissedChip => 'Nesplnené';

  @override
  String get reviewTitle => 'Všetky ukazovatele splnené 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Dosiahli ste „$goal“?';
  }

  @override
  String get reviewYes => 'Áno, dosiahol/la som ho';

  @override
  String get reviewNo => 'Nie celkom';

  @override
  String get reviewWhatWrong => 'Čo sa pokazilo?';

  @override
  String get reviewWhatWrongHint =>
      'Napr. urobil/a som všetky lekcie, ale stále nezvládnem rozhovor';

  @override
  String get reviewNewWithAi => 'Nový cieľ s AI';

  @override
  String get reviewRetry => 'Skúsim znova sám/sama';

  @override
  String get reviewJustSave => 'Len uložiť';

  @override
  String get reviewCongrats => 'Gratulujeme! Cieľ splnený.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Môj cieľ bol „$goal“. Splnil/a som všetky ukazovatele, ale cieľ som nedosiahol/la. Čo sa pokazilo: $note. Navrhni mi nový cieľ, ktorý to napraví.';
  }

  @override
  String get getsFasterWithPractice => 'S praxou to ide rýchlejšie';

  @override
  String get getsFasterWithPracticeHint =>
      'Každé opakovanie trvá o niečo kratšie ako predchádzajúce (až na polovicu), takže sa ich za deň zmestí viac';

  @override
  String get eventsLocationAsk =>
      'Kde máme hľadať podujatia? Používame to len na hľadanie podujatí; zmeniť to môžete v Nastaveniach.';

  @override
  String get eventsUseMyLocation => 'Použiť moju polohu';

  @override
  String get eventsLocationFailed =>
      'Polohu sa nepodarilo zistiť. Napíšte svoje mesto.';

  @override
  String get eventsSearching =>
      'Hľadáme na webe podujatia pre vaše ciele… môže to trvať až minútu.';

  @override
  String get settingsGroupDay => 'Tvoj deň';

  @override
  String get settingsGroupNotifications => 'Upozornenia';

  @override
  String get settingsGroupCalendar => 'Kalendár a podujatia';

  @override
  String get settingsGroupAccount => 'Účet a synchronizácia';

  @override
  String get settingsGroupApp => 'Aplikácia';

  @override
  String get eventFinderTitle => 'Nájsť podujatia';

  @override
  String get eventFinderSearch => 'Hľadať';

  @override
  String get eventFinderAllGoals => 'Všetky ciele';

  @override
  String get eventFinderWhen => 'Kedy';

  @override
  String get eventFinderWhere => 'Kde';

  @override
  String get eventFinderAnyDay => 'Ktorýkoľvek deň';

  @override
  String get eventFinderWeekdays => 'Dni v týždni';

  @override
  String get eventFinderPeriod => 'Dátumy';

  @override
  String get eventFinderThisWeekend => 'Tento víkend';

  @override
  String get eventFinderNext2Weeks => 'Najbližšie 2 týždne';

  @override
  String get eventFinderThisMonth => 'Tento mesiac';

  @override
  String get eventFinderNext3Months => 'Najbližšie 3 mesiace';

  @override
  String get eventFinderDistance => 'Vzdialenosť';

  @override
  String get eventFinderAnyDistance => 'Akákoľvek vzdialenosť';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Zoznam';

  @override
  String get eventFinderMap => 'Mapa';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Vyberte kedy, kde a ktoré ciele a ťuknite na Hľadať.';

  @override
  String get eventFinderNoMatch =>
      'Týmto filtrom nezodpovedá žiadne podujatie.';

  @override
  String eventFinderAway(int km) {
    return '$km km ďaleko';
  }

  @override
  String get eventFinderApply => 'Použiť';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online alebo mimo mapy: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Pre tento cieľ zatiaľ nie sú žiadne podujatia. Ťuknite na Hľadať.';

  @override
  String get eventFinderSeeAll => 'Zobraziť všetko';

  @override
  String get generateMonth => 'Vytvoriť mesiac';

  @override
  String generateMonthTitle(String month) {
    return 'Naplánovať $month';
  }

  @override
  String get generateMonthIntro =>
      'Každý deň od dnes do konca mesiaca sa naplánuje ako samostatný deň: tvoje hodiny, potrebné opakovania, udalosti a tvoja šablóna týždňa. Každý deň počíta s opakovaniami predchádzajúcich dní.';

  @override
  String get generateMonthKeepExisting => 'Ponechať už naplánované dni';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Plánujem deň $done z $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Naplánované dni: $count';
  }

  @override
  String get generateMonthNothing => 'Každý deň tohto mesiaca už mal plán.';

  @override
  String get settingsWhatsNew => 'Čo je nové';

  @override
  String get changelogLoadError =>
      'Novinky sa nepodarilo načítať. Skúste to znova.';

  @override
  String get changelogViewOnWebsite => 'Zobraziť na webe';

  @override
  String get settingsFeedback => 'Odoslať spätnú väzbu / Nahlásiť problém';

  @override
  String get feedbackTypeFeedback => 'Spätná väzba';

  @override
  String get feedbackTypeProblem => 'Problém';

  @override
  String get feedbackMessage => 'Správa';

  @override
  String get feedbackMessageRequired => 'Napíšte správu.';

  @override
  String get feedbackEmail => 'E-mail na odpoveď (nepovinné)';

  @override
  String get feedbackSend => 'Odoslať';

  @override
  String get feedbackSent => 'Ďakujeme! Vaša správa bola odoslaná.';

  @override
  String get feedbackSendError =>
      'Správu sa nepodarilo odoslať. Skúste to znova.';

  @override
  String get feedbackAttachSettings =>
      'Priložiť nastavenia môjho plánu (anonymizovane)';

  @override
  String get feedbackAttachedPreview => 'Odošle sa spolu so správou:';

  @override
  String get eventAiButton => 'Napísať moju udalosť';

  @override
  String get eventAiTitle => 'Opíš svoju udalosť';

  @override
  String get eventAiHint =>
      'Napr. Mestský maratón 15. marca o 9:00, na prípravu potrebujem mesiac. Zubár budúci piatok o 17:00.';

  @override
  String get eventAiFilled => 'Vyplnené. Skontroluj a ulož.';

  @override
  String get eventAiNoDate => 'Vyplnené, ale chýbal dátum: vyber ho a ulož.';

  @override
  String get eventAiNone => 'Nenašla sa žiadna udalosť. Skús názov a dátum.';

  @override
  String get eventAiManyTitle => 'Pridať tieto udalosti?';

  @override
  String eventAiAdded(int count) {
    return 'Pridané udalosti: $count';
  }

  @override
  String get eventAiChooseDate => 'Vyber dátum';

  @override
  String get eventAiManual => 'Vyplniť ručne';

  @override
  String get eventAiOneTitle => 'Pridať túto udalosť?';

  @override
  String get eventAiEdit => 'Upraviť';

  @override
  String get catchUpAllDone => 'Všetko hotovo';

  @override
  String get catchUpAllSkipped => 'Všetko preskočené';

  @override
  String get indicatorWhen => 'Kedy';

  @override
  String get indicatorWhenHint => 'Plán to zaradí len do týchto hodín.';

  @override
  String get whenAnyTime => 'Kedykoľvek';

  @override
  String get whenMorning => 'Ráno';

  @override
  String get whenAfternoon => 'Popoludní';

  @override
  String get whenEvening => 'Večer';

  @override
  String get whenCustom => 'Vlastné hodiny';

  @override
  String get indicatorWhenTooShort =>
      'Tieto hodiny sú kratšie ako jedno opakovanie.';

  @override
  String get indicatorPriority => 'Priorita v tomto cieli';

  @override
  String get indicatorPriorityHint =>
      'Ide pred ostatné ukazovatele tohto cieľa a ako prvý využíva jeho voľný čas. Ostatné ciele sa nemenia.';

  @override
  String get settingsSameDay => 'Každý deň rovnaký';

  @override
  String get settingsSameDayHint =>
      'Nové plány nechávajú každý ukazovateľ v rovnakom čase ako váš posledný podobný deň. Keď je jeden hotový, nahradí ho iný z rovnakého cieľa.';

  @override
  String get settingsTheme => 'Vzhľad';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsThemeLight => 'Svetlý';

  @override
  String get settingsContactHint =>
      'Niečo nefunguje alebo máte nápad? Čítam každú správu.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Radšej e-mailom? Napíšte na $email';
  }

  @override
  String get feedbackSendByEmail => 'Poslať e-mailom';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nenašla sa e-mailová aplikácia. Adresa $email bola skopírovaná.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: spätná väzba';

  @override
  String get goalTreeTitle => 'Strom cieľa';

  @override
  String get goalTreeOpen => 'Zobraziť strom cieľa';

  @override
  String get goalTreeOpenHint => 'Kam smeruješ a čo si už dosiahol';

  @override
  String get goalTreeStart => 'Štart';

  @override
  String get goalTreeReached => 'Splnené';

  @override
  String get goalTreeHere => 'Tu si';

  @override
  String get goalTreeAhead => 'Čaká ťa';

  @override
  String get goalTreeLocked => 'Príde po aktuálnom kroku';

  @override
  String goalTreeIndicator(String name) {
    return 'Ukazovateľ: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done z $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Zostáva $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % cesty';
  }

  @override
  String get goalTreeHint =>
      'Ťahaj na pohyb, roztiahni prsty na priblíženie. Ťukni na krok a uvidíš ho.';

  @override
  String get goalTreeRecenter => 'Prejsť tam, kde si';

  @override
  String get goalTreeShowAll => 'Zobraziť celý strom';

  @override
  String get goalTreeNoPath =>
      'Niektoré ukazovatele ešte nemajú cestu, takže ich vetva ukazuje len ukazovateľ.';

  @override
  String get goalTreeNoJoins =>
      'Vaše ukazovatele sa zatiaľ nespájajú, takže každý koreň vedie rovno k cieľu.';

  @override
  String get goalTreeGenerate => 'Vytvoriť cestu';

  @override
  String get goalTreeGenerated => 'Cesta vytvorená';

  @override
  String get goalTreeRegenerate => 'Vytvoriť cestu znova';

  @override
  String get goalTreeFixHint => 'Hodí sa ti táto časť?';

  @override
  String get goalTreeAlreadyDone => 'Už hotové';

  @override
  String get goalTreeTooVague => 'Príliš vágne, rozdeľ to';

  @override
  String get goalTreeNotForMe => 'Nie je pre mňa, iný spôsob';

  @override
  String get goalTreeUpdated => 'Strom aktualizovaný';

  @override
  String get goalTreeRebuildTitle => 'Rozložiť cieľ znova?';

  @override
  String get goalTreeRebuildBody =>
      'AI vytvorí strom znova, čo najjednoduchšie, a jeho časti nahradia ukazovatele tohto cieľa. Zaznamenaný pokrok sa stratí.';

  @override
  String get planGoalsChanged =>
      'Tvoje ciele sa od vytvorenia tohto plánu zmenili, takže niektoré bloky patria ku krokom, ktoré už neexistujú.';

  @override
  String get planGoalsChangedRemake => 'Vytvoriť dnešný plán znova';

  @override
  String indicatorBy(String date) {
    return 'do $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Meškanie $percent %';
  }
}
