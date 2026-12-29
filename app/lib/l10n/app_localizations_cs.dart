// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get offlineBadge =>
      'Offline · tvoje data jsou uložena v tomto zařízení';

  @override
  String get activationRecovery => 'Den regenerace';

  @override
  String get activationSoft => 'Klidné tempo';

  @override
  String get activationNormal => 'Běžný den';

  @override
  String get activationIntense => 'Intenzivní den';

  @override
  String get activationSprint => 'Režim sprintu';

  @override
  String get actionWork => 'Práce';

  @override
  String get actionMeeting => 'Schůzka';

  @override
  String get actionExercise => 'Cvičení';

  @override
  String get actionMeal => 'Jídlo';

  @override
  String get actionLearning => 'Učení';

  @override
  String get actionAdmin => 'Administrativa';

  @override
  String get actionCreative => 'Kreativní';

  @override
  String get actionRest => 'Odpočinek';

  @override
  String get actionFree => 'Volno';

  @override
  String get actionCommute => 'Dojíždění';

  @override
  String get actionPersonal => 'Osobní';

  @override
  String get slotMorning => 'Celé dopoledne';

  @override
  String get slotAfternoon => 'Celé odpoledne';

  @override
  String get slotEvening => 'Celý večer';

  @override
  String get slotAllDay => 'Celý den';

  @override
  String get navToday => 'Dnes';

  @override
  String get navObjectives => 'Cíle';

  @override
  String get navEvents => 'Události';

  @override
  String get navWeek => 'Týden';

  @override
  String get navSettings => 'Nastavení';

  @override
  String get discardChangesTitle => 'Zahodit změny?';

  @override
  String get discardChangesBody => 'Neuložené změny budou ztraceny.';

  @override
  String get cancel => 'Zrušit';

  @override
  String get discard => 'Zahodit';

  @override
  String get difficultyEasy => 'Snadné';

  @override
  String get difficultyModerate => 'Střední';

  @override
  String get difficultyHard => 'Těžké';

  @override
  String get difficultyVeryHard => 'Velmi těžké';

  @override
  String get difficultyUnreachable => 'Nedosažitelné';

  @override
  String get difficultyTitle => 'Obtížnost';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukazatelů překročilo termín nedokončených.',
      few: '$count ukazatele překročily termín nedokončené.',
      one: '$count ukazatel překročil termín nedokončený.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Před $date už nemáš žádný volný čas.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Do $date potřebuješ $pct % svého volného času: nevejde se to.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Do $date využiješ $pct % svého volného času.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count událostí před termíny',
      few: '$count události před termíny',
      one: '$count událost před termíny',
      zero: 'Před termíny nejsou žádné události',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count událostí před termíny ($time rezervováno)',
      few: '$count události před termíny ($time rezervováno)',
      one: '$count událost před termíny ($time rezervováno)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Potřebuješ $time denně';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Po pevném rozvrhu máš denně $time volna';
  }

  @override
  String perDay(Object amount) {
    return '$amount/den';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/den²';
  }

  @override
  String get ofGoal => 'z cíle';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      few: '$count dny',
      one: '$count den',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Rychlost postupu: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Zrychlení postupu: $value';
  }

  @override
  String get requiredLabel => 'Potřeba:';

  @override
  String get onTrack => 'Podle plánu';

  @override
  String get behind => 'Pozadu';

  @override
  String get breakdownTitle => 'Dnešní plán';

  @override
  String breakdownShort(Object time) {
    return 'Chybí $time · nejnaléhavější první';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Potřebuješ $needed z $free volna';
  }

  @override
  String get breakdownStepTime => 'Dostupný čas';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time aktivně';
  }

  @override
  String get breakdownStepReps => 'Dnešní opakování';

  @override
  String get breakdownNothingDue => 'Na dnes nic';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (zbývá $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Potřebný čas';

  @override
  String breakdownTotal(Object time) {
    return 'Celkem: $time';
  }

  @override
  String get breakdownStepEvents => 'Události';

  @override
  String get breakdownNoEvents => 'Dnes žádné';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time rezervováno';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: bez délky, čas si najdeš sám';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Připrav $name (za $count dní)',
      few: 'Připrav $name (za $count dny)',
      one: 'Připrav $name (za $count den)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Čekající kroky: $name';
  }

  @override
  String get breakdownStepFixed => 'Pevný rozvrh';

  @override
  String get breakdownNoFixed => 'Bez pevného rozvrhu';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'termín byl $date';
  }

  @override
  String get breakdownDeadlineToday => 'termín dnes';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'do $date, $count dní',
      few: 'do $date, $count dny',
      one: 'do $date, $count den',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Volno pro ukazatele';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time události';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time pevné';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Nedostatek času: chybí $time, nejnaléhavější jde první';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Vše se vejde, zbývá $time';
  }

  @override
  String get blockMarkDone => 'Označit jako hotové';

  @override
  String get blockMoveLater => 'Přesunout na později';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Přesuň \"$label\" na později';
  }

  @override
  String get blockSkip => 'Přeskočit tento blok';

  @override
  String blockSkipRequest(Object label) {
    return 'Odstraň blok \"$label\" a vyplň mezeru';
  }

  @override
  String get templatesLoadError =>
      'Šablony týdne se nepodařilo načíst. Zkus to znovu.';

  @override
  String get templatesTitle => 'Šablona týdne';

  @override
  String get templatesSubtitle => 'Tvůj referenční týden';

  @override
  String get templatesNew => 'Nová šablona týdne';

  @override
  String get templatesEmpty => 'Žádné šablony týdne.';

  @override
  String get templatesEmptyHint =>
      'Označ své pevné závazky; denní plán se s nimi nikdy nepřekryje.';

  @override
  String get objectivesLoadError => 'Cíle se nepodařilo načíst. Zkus to znovu.';

  @override
  String get objectivesCreateWithAi => 'Vytvořit s AI';

  @override
  String get objectivesNew => 'Nový cíl';

  @override
  String get objectivesEmpty => 'Zatím žádné cíle.';

  @override
  String get objectivesEmptyHint => 'Stanov si měřitelný cíl s termínem.';

  @override
  String get objectivesWriteSeveralWithAi => 'Napsat několik s AI';

  @override
  String get planMonthly => 'Měsíční';

  @override
  String get planMonthlyPrice => '4,99 € / měsíc';

  @override
  String get planMonthlyDetail => 'Zrušíš kdykoli.';

  @override
  String get planYearly => 'Roční';

  @override
  String get planYearlyPrice => '39,99 € / rok';

  @override
  String get planYearlyDetail => 'Vychází na 3,33 € měsíčně.';

  @override
  String get planYearlyBadge => 'Ušetři 33 %';

  @override
  String get planLifetime => 'Doživotní';

  @override
  String get planLifetimePrice => '99,99 € jednorázově';

  @override
  String get planLifetimeDetail => 'Jedna platba, žádné obnovování.';

  @override
  String get premiumBenefit1 => 'Neomezené denní plány s AI';

  @override
  String get premiumBenefit2 => 'Návrhy, když cíl zaostává';

  @override
  String get premiumFreePromise =>
      'Veškeré plánování a připomínky zůstanou navždy zdarma. Premium pokrývá jen hostovanou AI DuaStella.';

  @override
  String get premiumActivated => 'Premium aktivováno! Děkujeme.';

  @override
  String get premiumNoPaymentYet =>
      'Platba zatím nenalezena. Pokud jsi právě zaplatil, počkej pár sekund.';

  @override
  String get premiumCheckFailed =>
      'Předplatné se nepodařilo ověřit. Zkontroluj připojení.';

  @override
  String get premiumCompleteInBrowser =>
      'Dokonči platbu v prohlížeči a vrať se do aplikace, abys ji aktivoval.';

  @override
  String get premiumLinkCopied =>
      'Prohlížeč se nepodařilo otevřít. Odkaz na platbu byl zkopírován do schránky.';

  @override
  String get premiumPaymentFailed =>
      'Platbu se nepodařilo dokončit. Zkus to znovu.';

  @override
  String get premiumPending =>
      'Google Play čeká na platbu. Premium se zapne, jakmile bude dokončena.';

  @override
  String get premiumOtherAccount =>
      'Tento nákup patří jinému účtu DuaStella. Přihlas se tím účtem, abys ho mohl používat.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play není na tomto zařízení dostupný.';

  @override
  String get premiumManage => 'Spravovat';

  @override
  String get premiumActive => 'Premium aktivní';

  @override
  String get premiumThanks => 'Děkujeme, že podporuješ Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Tarif $plan. Děkujeme, že podporuješ Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Proměň své cíle v denní opakování.';

  @override
  String get processing => 'Zpracovávám…';

  @override
  String get continueLabel => 'Pokračovat';

  @override
  String get checking => 'Ověřuji…';

  @override
  String get premiumAlreadyPaid => 'Už jsem zaplatil: ověřit předplatné';

  @override
  String get aiModelEmpty => 'Model nemůže být prázdný.';

  @override
  String get aiSavedMissingKey =>
      'Nastavení uloženo. K používání AI je ještě potřeba klíč API.';

  @override
  String get settingsSaved => 'Nastavení uloženo';

  @override
  String get saveError => 'Uložení se nezdařilo. Zkus to znovu.';

  @override
  String get settingsLoadError => 'Nastavení se nepodařilo načíst.';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get aiProviderTitle => 'Poskytovatel AI';

  @override
  String get saving => 'Ukládám…';

  @override
  String get save => 'Uložit';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Klíč API pro $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError => 'Konec dne musí být po jeho začátku.';

  @override
  String get settingsUsableHours => 'Využitelné hodiny';

  @override
  String get settingsDefaultActivation => 'Výchozí aktivace';

  @override
  String get settingsAdvanced => 'Pokročilé možnosti';

  @override
  String get settingsContextSwitches => 'Přepínání kontextu';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max. denně: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Rezerva na přechod: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energie';

  @override
  String get settingsPeakStart => 'Začátek vrcholu';

  @override
  String get settingsPeakEnd => 'Konec vrcholu';

  @override
  String get settingsValleyStart => 'Začátek útlumu';

  @override
  String get settingsValleyEnd => 'Konec útlumu';

  @override
  String get active => 'Aktivní';

  @override
  String get templateWhatTitle => 'Co budeš dělat?';

  @override
  String get templateWhatHint => 'např. Učení na zkoušku';

  @override
  String get next => 'Další';

  @override
  String get category => 'Kategorie';

  @override
  String get back => 'Zpět';

  @override
  String get templateWhenTitle => 'V kolik?';

  @override
  String get start => 'Začátek';

  @override
  String get end => 'Konec';

  @override
  String get endAfterStart => 'Čas konce musí být po začátku';

  @override
  String templateOverlaps(Object days) {
    return 'Překrývá existující blok: $days';
  }

  @override
  String get templateRepeatOn => 'Opakovat v:';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get templateNameRequired => 'Název šablony týdne je povinný.';

  @override
  String get templateDeleteTitle => 'Smazat týden?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" a všechny jeho bloky budou natrvalo smazány.';
  }

  @override
  String get delete => 'Smazat';

  @override
  String get templateDeleteError =>
      'Šablonu týdne se nepodařilo smazat. Zkus to znovu.';

  @override
  String get templateNameHint => 'Název šablony týdne…';

  @override
  String get templateDeleteTooltip => 'Smazat šablonu týdne';

  @override
  String get templateNoBlocks => 'Tento den žádné bloky';

  @override
  String get templateNoBlocksHint =>
      'Klepni na \"Nový blok\" a přidej své pevné závazky.';

  @override
  String get templateDeleteBlock => 'Smazat blok';

  @override
  String get templateNewBlock => 'Nový blok';

  @override
  String get eventsLoadError => 'Události se nepodařilo načíst. Zkus to znovu.';

  @override
  String get eventsSubtitle => 'Důležitá data roku';

  @override
  String get eventsNew => 'Nová událost';

  @override
  String get eventsEmpty => 'Žádné výroční události';

  @override
  String get eventsEmptyHint =>
      'Přidej narozeniny, výročí\na další opakující se data.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní přípravy',
      few: '$count dny přípravy',
      one: '$count den přípravy',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kroků',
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
  String get eventPostActionHint => 'např. Poslat poděkování';

  @override
  String get eventDeadlineHours => 'Termín (hodiny)';

  @override
  String get enterNumberAboveZero => 'Zadej číslo větší než 0';

  @override
  String get eventActionType => 'Typ kroku';

  @override
  String get add => 'Přidat';

  @override
  String get eventDelete => 'Smazat událost';

  @override
  String deleteConfirmBody(Object name) {
    return 'Smazat \"$name\"? Tuto akci nelze vrátit.';
  }

  @override
  String get remove => 'Smazat';

  @override
  String get deleteError => 'Smazání se nezdařilo. Zkus to znovu.';

  @override
  String get eventEdit => 'Upravit událost';

  @override
  String get name => 'Název';

  @override
  String get eventNameHint => 'např. Výroční schůze';

  @override
  String get requiredField => 'Povinné';

  @override
  String get eventDate => 'Datum';

  @override
  String get eventAnnual => 'Každý rok';

  @override
  String get eventOneOff => 'Jednorázově';

  @override
  String get eventsSearchNow => 'Hledat události teď';

  @override
  String eventsSearchDone(int count) {
    return 'Nalezené navrhované události: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Nejprve přidejte cíl, abyste mohli hledat související události.';

  @override
  String get eventsSearchLimit =>
      'Dosáhli jste limitu vyhledávání událostí. Zkuste to později.';

  @override
  String get settingsEventLocation => 'Místo pro události';

  @override
  String get settingsCity => 'Město';

  @override
  String get settingsCityHint => 'např. Praha';

  @override
  String get settingsOnlineOnly => 'Pouze online události';

  @override
  String get eventsSearchError =>
      'Události se nepodařilo vyhledat. Zkuste to znovu.';

  @override
  String get eventsSuggested => 'Navržené';

  @override
  String get eventsSuggestedAdd => 'Přidat';

  @override
  String get eventsSuggestedAdded => 'Událost byla přidána mezi vaše události';

  @override
  String get eventsSuggestedAddError => 'Událost se nepodařilo přidat.';

  @override
  String get eventsSuggestedOpenLink => 'Otevřít odkaz';

  @override
  String get eventsSuggestedOpenError => 'Odkaz se nepodařilo otevřít.';

  @override
  String get eventSlot => 'Část dne';

  @override
  String get eventSlotHelper => 'Blokuje tuto část dne v plánu.';

  @override
  String get eventNoSlot => 'Bez části dne';

  @override
  String get duration => 'Délka';

  @override
  String get eventDurationHelper =>
      'Tento čas se rezervuje v plánu dne. Bez délky: čas si najdeš sám.';

  @override
  String get noDuration => 'Bez délky';

  @override
  String get eventDurationCustom => 'Vlastní…';

  @override
  String get durationHoursLabel => 'Hodiny';

  @override
  String get durationMinutesLabel => 'Minuty';

  @override
  String get eventDurationInvalid => 'Zadejte délku od 1 min do 24 h';

  @override
  String get eventPrepDaysLabel => 'Dny přípravy';

  @override
  String get enterNumberAtLeastZero => 'Zadej číslo ≥ 0';

  @override
  String get moreOptions => 'Další možnosti';

  @override
  String get goalColor => 'Barva cíle';

  @override
  String get eventMinActivation => 'Minimální úroveň aktivace';

  @override
  String get eventNoMinimum => 'Bez minima';

  @override
  String get notes => 'Poznámky';

  @override
  String get eventPostActions => 'Následné kroky';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h poté';
  }

  @override
  String get eventDeletePostAction => 'Smazat následný krok';

  @override
  String get eventAddPostAction => 'Přidat následný krok';

  @override
  String get upcomingLoadError =>
      'Nadcházející měsíce se nepodařilo načíst. Zkus to znovu.';

  @override
  String get upcomingTitle => 'Nadcházející měsíce';

  @override
  String get upcomingLegendEvent => 'Událost';

  @override
  String get upcomingLegendPlan => 'Uložený plán';

  @override
  String get upcomingLegendFinish => 'Ukazatel dokončen';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Dokončí opakování $date';
  }

  @override
  String get upcomingNoEvents => 'Tento měsíc žádné události';

  @override
  String get builderNoneFound =>
      'V textu jsem nenašel žádné cíle. Zkus o každém napsat trochu víc.';

  @override
  String get builderIntro =>
      'Napiš své cíle, jak tě napadnou: jeden na řádek nebo všechny dohromady. AI vytvoří každý i s jeho ukazateli.';

  @override
  String get builderHint =>
      'Zhubnout 5 kg do léta\nPřečíst letos 12 knih\nNaučit se plavat kraul';

  @override
  String get builderCreating => 'Vytvářím…';

  @override
  String get builderCreate => 'Vytvořit cíle';

  @override
  String get builderReviewIntro =>
      'Odstraň ty, které nechceš. Každý můžeš později upravit.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vytvořit $count cílů',
      few: 'Vytvořit $count cíle',
      one: 'Vytvořit $count cíl',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Napsat znovu';

  @override
  String get builderRemove => 'Odstranit cíl';

  @override
  String untilDate(Object date) {
    return 'do $date';
  }

  @override
  String get stepByStep => 'Krok za krokem';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Termín uplynul — u \"$name\" ti ještě chybí $amount.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'U \"$name\" potřebuješ $amount/den, abys to stihl včas.';
  }

  @override
  String get reloadError => 'Nepodařilo se znovu načíst. Zkus to znovu.';

  @override
  String get valueLogged => 'Hodnota zaznamenána';

  @override
  String get invalidNumber => 'Neplatné číslo';

  @override
  String get indicatorUpdated => 'Ukazatel aktualizován';

  @override
  String get objectiveDelete => 'Smazat cíl';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Smazat \"$name\", jeho ukazatele a celou historii?';
  }

  @override
  String get objectiveEdit => 'Upravit cíl';

  @override
  String get logProgress => 'Zaznamenat pokrok';

  @override
  String get value => 'Hodnota';

  @override
  String get enterValue => 'Zadej hodnotu';

  @override
  String get noteOptional => 'Poznámka (volitelné)';

  @override
  String get indicators => 'Ukazatele';

  @override
  String stepNumber(Object number) {
    return 'Krok $number';
  }

  @override
  String get currentLabel => 'Aktuálně:';

  @override
  String get history => 'Historie';

  @override
  String get noEntriesYet => 'Zatím žádné záznamy';

  @override
  String get currentValue => 'Aktuální hodnota';

  @override
  String afterStep(Object name) {
    return 'Po: $name';
  }

  @override
  String get completed => 'Dokončeno';

  @override
  String get currentStep => 'Aktuální krok';

  @override
  String otherwiseDelays(Object name) {
    return 'Jinak se zpozdí \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Termín ukazatele nemůže být po termínu cíle';

  @override
  String get addAtLeastOneIndicator =>
      'Pro uložení cíle přidej alespoň jeden ukazatel';

  @override
  String get duplicateIndicatorNames => 'Některé ukazatele mají stejný název';

  @override
  String get fillBeforeGenerating =>
      'Před generováním vyplň název, jednotku a cílovou hodnotu.';

  @override
  String get goalMustBeNumber => 'Cílová hodnota musí být platné číslo.';

  @override
  String get replaceIndicatorsTitle => 'Nahradit ukazatele?';

  @override
  String get replaceIndicatorsBody =>
      'Současné ukazatele budou nahrazeny těmi, které navrhne AI.';

  @override
  String get replace => 'Nahradit';

  @override
  String get theGoal => 'Cíl';

  @override
  String get objectiveNameHint => 'Mít břišáky, 50 tis. €, Partnera…';

  @override
  String get objectiveDescriptionHint => 'Co tento cíl změní v tvém životě?';

  @override
  String get unit => 'Jednotka';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Cílová hodnota';

  @override
  String get mustBeAboveZero => 'Musí být větší než 0';

  @override
  String get deadline => 'Termín';

  @override
  String get initialValue => 'Počáteční hodnota';

  @override
  String get initialValueHint => 'Volitelné — zaznamenej výchozí bod hned.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Činnosti, díky kterým dosažení cíle bude nevyhnutelné.';

  @override
  String get noIndicatorsWarning =>
      'Žádné ukazatele — plán nebude vědět, co naplánovat.';

  @override
  String get stepByStepHint =>
      'Jeden po druhém, v tomto pořadí: další začne, když předchozí skončí.';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get createGoal => 'Vytvořit cíl';

  @override
  String indicatorNumber(Object number) {
    return 'Ukazatel $number';
  }

  @override
  String get moveStepUp => 'Posunout krok nahoru';

  @override
  String get moveStepDown => 'Posunout krok dolů';

  @override
  String get deleteIndicator => 'Smazat ukazatel';

  @override
  String get indicatorNameHint => '10 000 šachových úloh';

  @override
  String get actionDescription => 'Popis činnosti';

  @override
  String get actionDescriptionHint => 'Řešit taktické úlohy na Lichess';

  @override
  String get indicatorUnitHint => 'úlohy, knihy…';

  @override
  String get total => 'Celkem';

  @override
  String get invalid => 'Neplatné';

  @override
  String get current => 'Aktuálně';

  @override
  String get minutesPerUnit => 'Minut na jednotku';

  @override
  String get minutesPerUnitHint => 'např. 3 min na úlohu';

  @override
  String get indicatorDeadline => 'Termín ukazatele';

  @override
  String get oncePerDay => 'Jednou denně';

  @override
  String get oncePerDayHint =>
      'Nejvýše jedno opakování denně, pro denní návyky jako vypít 2 l vody';

  @override
  String get onboardingSkip => 'Přeskočit';

  @override
  String get onboardingNext => 'Další';

  @override
  String get onboardingWelcomeTitle => 'Vítej v Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Zobrazit úvod';

  @override
  String get accountTitle => 'Účet';

  @override
  String get accountSignedOut =>
      'Volitelné. Potřeba pro Premium, aby fungovalo na všech tvých zařízeních.';

  @override
  String get accountSignIn => 'Přihlásit se';

  @override
  String get accountSignOut => 'Odhlásit se';

  @override
  String get accountDelete => 'Smazat účet';

  @override
  String get accountDeleteConfirm =>
      'Smazat účet? Běžící předplatné Premium se zruší a účet se odstraní ze serveru. Tvé plány zůstanou v tomto zařízení.';

  @override
  String get accountDeleted => 'Účet smazán.';

  @override
  String get accountDeleteError => 'Účet se nepodařilo smazat. Zkus to znovu.';

  @override
  String accountSignedInAs(Object email) {
    return 'Přihlášen jako $email';
  }

  @override
  String get signInIntro =>
      'Přihlas se e-mailem a heslem. Jsi tu nový? Zvol heslo o alespoň 8 znacích a vytvoř si účet.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Poslat kód';

  @override
  String signInCodeSent(Object email) {
    return 'Poslali jsme šestimístný kód na $email. Zadej ho níže.';
  }

  @override
  String get signInCode => 'Šestimístný kód';

  @override
  String get signInResend => 'Poslat nový kód';

  @override
  String get signInChangeEmail => 'Použít jiný e-mail';

  @override
  String get signInErrorEmail => 'Zadej platný e-mail.';

  @override
  String get signInErrorCode => 'Kód je špatný nebo vypršel.';

  @override
  String get signInErrorTooSoon => 'Počkej minutu, než si řekneš o další kód.';

  @override
  String get signInErrorTooMany =>
      'Příliš mnoho pokusů. Požádej o nový kód později.';

  @override
  String get signInErrorUnavailable =>
      'Přihlášení teď není k dispozici. Zkus to později.';

  @override
  String get signInErrorNetwork =>
      'Server není dostupný. Zkontroluj připojení.';

  @override
  String get signInPassword => 'Heslo';

  @override
  String get signInCreateAccount => 'Vytvořit účet';

  @override
  String get signInUseCode => 'Raději mi pošli kód e-mailem';

  @override
  String get signInErrorPassword => 'Špatný e-mail nebo heslo.';

  @override
  String get signInErrorPasswordLength => 'Heslo musí mít alespoň 8 znaků.';

  @override
  String get signInErrorExists =>
      'Účet s tímto e-mailem už existuje. Přihlas se jeho heslem.';

  @override
  String get premiumSignInNeeded =>
      'Přihlas se, abys mohl používat Premium: zůstane u tvého účtu, na všech tvých zařízeních.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizuje váš den podle vašich cílů, termínů, rutiny a energie. K tvorbě plánů používá AI.';

  @override
  String get howtoWelcomeText =>
      'Takhle se používá, ve 3 rychlých krocích: napiš své cíle, zadej svůj pevný týden a přidej události roku. Pak ti aplikace naplánuje každý den.';

  @override
  String get howtoObjectivesTitle => '1. Napiš své cíle';

  @override
  String howtoObjectivesText(Object tab) {
    return 'V sekci „$tab“ napíšeš, čeho chceš dosáhnout a do kdy, třeba „přečíst 12 knih do prosince“. Aplikace spočítá, kolik dělat každý den.';
  }

  @override
  String get howtoWeekTitle => '2. Zadej svůj pevný týden';

  @override
  String howtoWeekText(Object tab) {
    return 'V sekci „$tab“ zadáš svůj pevný týden: práci, výuku, posilovnu, rodinu… Každý denní plán ty časy dodrží.';
  }

  @override
  String get howtoEventsTitle => '3. Přidej události roku';

  @override
  String howtoEventsText(Object tab) {
    return 'V sekci „$tab“ přidáš narozeniny, zkoušky nebo prodloužení. Aplikace tě připraví předem a připomene, co přijde potom.';
  }

  @override
  String get howtoTodayTitle => 'Tvůj plán na každý den';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'V sekci „$tab“ máš plán dne: klepni na „$button“, odškrtávej hotové bloky a uprav ho, když se plány změní.';
  }

  @override
  String get howtoNotifTitle => 'Připomenutí';

  @override
  String get howtoNotifText =>
      'Povol oznámení a aplikace ti dá vědět, když začne každý blok tvého plánu.';

  @override
  String get howtoNotifAllow => 'Povolit oznámení';

  @override
  String get howtoNotifAllowed => 'Oznámení povolena.';

  @override
  String get howtoNotifLater =>
      'Připomenutí můžeš zapnout později v Nastavení.';

  @override
  String get howtoAccountTitle => 'Tvůj účet (volitelné)';

  @override
  String get howtoAccountText =>
      'Aplikaci můžeš používat bez účtu. Pro Premium (plány s AI a skutečné akce pro tvé cíle) si vytvoř bezplatný účet přes Google nebo e-mail.';

  @override
  String get howtoStartSetup => 'Začít nastavení';

  @override
  String guideStepOf(int n, int total) {
    return 'Krok $n z $total';
  }

  @override
  String get guideObjectivesTitle => 'Sem napiš své cíle';

  @override
  String get guideObjectivesText =>
      'Klepni nahoře na + a napiš, čeho chceš dosáhnout a do kdy.';

  @override
  String get guideEventsTitle => 'Sem přidej události roku';

  @override
  String get guideEventsText =>
      'Klepni nahoře na + a přidej narozeniny, zkoušky nebo prodloužení.';

  @override
  String get guideTodayStepTitle => 'Vytvoř si den';

  @override
  String guideTodayStepText(String button) {
    return 'Klepni na „$button“ a aplikace sestaví dnešní plán ze všeho, co jsi nastavil(a).';
  }

  @override
  String get guideTodayTitle => 'Vše připraveno!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Tohle je „$tab“: klepni na „$button“ a dostaneš dnešní plán. Připomeneme ti, když něco začíná.';
  }

  @override
  String get guideWaiting => 'Pro pokračování přidej aspoň jednu položku.';

  @override
  String get guideSkipStep => 'Přeskočit';

  @override
  String get guideDone => 'Hotovo';

  @override
  String get guideExit => 'Zavřít průvodce';

  @override
  String get settingsWakeTime => 'Čas vstávání';

  @override
  String get settingsBedTime => 'Čas spánku';

  @override
  String get settingsPlanFrom => 'Plánovat od';

  @override
  String get settingsPlanUntil => 'Plánovat do';

  @override
  String get settingsWindowOutsideDay =>
      'Plánovatelné hodiny musí být mezi časem vstávání a časem spánku.';

  @override
  String get guideObjectivesWaiting =>
      'Pro pokračování přidejte cíl s termínem a metrikou.';

  @override
  String get settingsNotifications => 'Připomenutí';

  @override
  String get settingsNotificationsHint =>
      'Oznámení, když začíná každý blok tvého plánu.';

  @override
  String get settingsCalendarSync => 'Synchronizace kalendářů';

  @override
  String get settingsCalendarSyncHint =>
      'Ve výchozím stavu vypnuto. Používá kalendáře Google, Apple nebo Outlook v tomto telefonu.';

  @override
  String get settingsCalendarRead => 'Číst mé kalendáře';

  @override
  String get settingsCalendarReadHint =>
      'Tvůj plán se nikdy nepřekrývá se schůzkami.';

  @override
  String get settingsCalendarWrite => 'Zapisovat plán do kalendáře DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Smazat kalendář DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plán se do něj už nezapisuje. Smazat kalendář DuaStella a jeho události z tohoto telefonu? Ostatní kalendáře se nemění.';

  @override
  String get settingsCalendarCleanupKeep => 'Ponechat';

  @override
  String get settingsCalendarWriteHint => 'Ostatní kalendáře se nikdy nemění.';

  @override
  String get settingsCalendarPick => 'Kalendáře ke kontrole';

  @override
  String get settingsCalendarNoAccess =>
      'Žádný přístup ke kalendářům. Klepni a povol ho.';

  @override
  String get todayExternalEventLabel => 'Událost z kalendáře';

  @override
  String get blockEventLabel => 'Událost';

  @override
  String get todayExternalEventBusy => 'Obsazeno';

  @override
  String get settingsCoachMode => 'Laskavý kouč';

  @override
  String get settingsCoachModeHint =>
      'Když je těžké začít: upozornění 5 minut před každým blokem a „Pořád na tom?“, když skončí.';

  @override
  String get syncKeyTitle => 'Šifrování synchronizace';

  @override
  String get syncKeySignedOut =>
      'Přihlas se a nastav synchronizaci mezi svými zařízeními šifrovanou end-to-end.';

  @override
  String get syncKeyNone =>
      'Tvoje data se před synchronizací šifrují na tomto zařízení klíčem, který mají jen tvoje zařízení. Vytvoř klíč na prvním zařízení a na ostatních zadej ten stejný.';

  @override
  String get syncKeyCreate => 'Vytvořit klíč';

  @override
  String get syncKeyEnter => 'Už mám klíč';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Klíč nastaven na tomto zařízení · otisk $fingerprint. Každé zařízení se stejným klíčem ukazuje stejný otisk.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Toto zařízení nemohlo klíč bezpečně uložit. Po restartu aplikace ho zadej znovu.';

  @override
  String get syncKeyOffline =>
      'Offline. Klíč zůstává na tomto zařízení a použije se, až budeš znovu online.';

  @override
  String get syncKeyRemove => 'Odebrat klíč z tohoto zařízení';

  @override
  String get syncKeyRemoveConfirm =>
      'Synchronizace se na tomto zařízení zastaví, dokud klíč znovu nezadáš. Tvoje data tady se nesmažou.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Toto je tvůj kód pro obnovení. Zapiš si ho nebo ho ulož do správce hesel: budeš ho potřebovat na ostatních zařízeních a nikdo, ani my, ho nedokáže obnovit. Můžeš ho nahradit vlastní heslovou frází o délce aspoň $count znaků.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Zadej kód pro obnovení nebo heslovou frázi, kterou jsi vytvořil na prvním zařízení.';

  @override
  String get syncKeyField => 'Kód pro obnovení nebo heslová fráze';

  @override
  String get syncKeyCopy => 'Kopírovat';

  @override
  String get syncKeyCopied => 'Zkopírováno';

  @override
  String get syncKeySavedCheck => 'Uložil jsem ho na bezpečné místo';

  @override
  String syncKeyTooShort(Object count) {
    return 'Použij aspoň $count znaků.';
  }

  @override
  String get syncKeyDeriving => 'Vytváření klíče…';

  @override
  String get syncKeyError => 'Klíč se nepodařilo vytvořit. Zkus to znovu.';

  @override
  String get syncTitle => 'Synchronizace';

  @override
  String get syncSwitchHint =>
      'Šifruj plány, cíle, události a nastavení na tomto zařízení a synchronizuj je s ostatními zařízeními.';

  @override
  String get syncNever => 'Zatím nesynchronizováno';

  @override
  String syncLastSync(Object time) {
    return 'Naposledy synchronizováno: $time';
  }

  @override
  String get syncSyncing => 'Synchronizace…';

  @override
  String get syncNow => 'Synchronizovat nyní';

  @override
  String syncPending(Object count) {
    return 'Změny čekající na odeslání: $count';
  }

  @override
  String get syncSignedOut => 'Pro synchronizaci mezi zařízeními se přihlas.';

  @override
  String get syncNeedsKey =>
      'Pro zahájení synchronizace nastav níže synchronizační klíč.';

  @override
  String get syncOffline =>
      'Offline. Změny jsou uložené v tomto zařízení a odešlou se, až budeš znovu online.';

  @override
  String syncWrongKey(Object count) {
    return 'Změny z jiného zařízení, které nešlo dešifrovat: $count. Zkontroluj, že všechna zařízení ukazují stejný otisk klíče.';
  }

  @override
  String get syncStorageFull => 'Úložiště synchronizace tvého účtu je plné.';

  @override
  String get syncServerError => 'Synchronizace selhala. Brzy se zkusí znovu.';

  @override
  String get privacyHeadline => 'Tvoje data patří tobě';

  @override
  String get privacyOfflineTitle => 'Funguje offline';

  @override
  String get privacyOfflineText =>
      'Celá aplikace běží v tvém zařízení. Plánuj den, upravuj cíle a dostávej připomínky bez připojení; změny se synchronizují, jakmile budeš znovu online.';

  @override
  String get privacySyncTitle => 'Synchronizuje soukromě';

  @override
  String get privacySyncText =>
      'Telefon, počítač i prohlížeč sdílejí stejné plány, šifrované end-to-end klíčem, který mají jen tvoje zařízení. Náš server ukládá data, která nedokáže přečíst.';

  @override
  String get privacyKeyTitle => 'Tvůj klíč k AI nikdy neopustí tvoje zařízení';

  @override
  String get privacyKeyText =>
      'Použij vlastní klíč k AI: zůstává v zabezpečeném úložišti tvého zařízení a jde jen k tvému poskytovateli AI, nikdy na náš server ani do synchronizace.';

  @override
  String get signInTitle => 'Přihlásit se nebo vytvořit účet';

  @override
  String get signInAccountIntro =>
      'Vytvoření účtu a přihlášení je stejný krok: poprvé se tvůj účet vytvoří. Tvé plány zůstanou v tomto telefonu.';

  @override
  String get signInWithGoogle => 'Pokračovat přes Google';

  @override
  String get signInOr => 'nebo';

  @override
  String get signInWithEmail => 'Pokračovat e-mailem';

  @override
  String get notifChannelName => 'Připomenutí plánu';

  @override
  String get notifChannelDescription =>
      'Oznámení, když začíná každý blok tvého denního plánu.';

  @override
  String get notifDefaultTitle => 'Čas na další blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Teď: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Začíná za 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Pořád na tom?';

  @override
  String get notifActionDone => 'Hotovo';

  @override
  String get notifActionMoveLater => 'Přesunout na později';

  @override
  String get progressAndDate => 'Pokrok a datum';

  @override
  String get planLoadError => 'Plán se nepodařilo načíst. Zkus to znovu.';

  @override
  String get pickDay => 'Vyber den';

  @override
  String get blockStateSaveError =>
      'Stav bloku se nepodařilo uložit. Zkus to znovu.';

  @override
  String get indicatorProgressSaveError =>
      'Pokrok ukazatele se nepodařilo uložit. Zkus to znovu.';

  @override
  String get dataLoadError => 'Data se nepodařilo načíst. Zkus to znovu.';

  @override
  String get generatePlanToday => 'Vygenerovat dnešní plán';

  @override
  String generatePlanForDate(Object date) {
    return 'Vygenerovat plán na $date';
  }

  @override
  String get activationLevel => 'Úroveň aktivace';

  @override
  String get noWeekTemplate => 'Bez šablony týdne';

  @override
  String get restrictionsToday => 'Dnešní omezení (volitelné)';

  @override
  String restrictionsForDate(Object date) {
    return 'Omezení na $date (volitelné)';
  }

  @override
  String get restrictionsHint => 'Např.: Žádné schůzky před 10… (čte AI)';

  @override
  String get generatePlan => 'Vygenerovat plán';

  @override
  String get startOverTitle => 'Začít znovu?';

  @override
  String get startOverBody => 'Současný plán bude nahrazen.';

  @override
  String get previousDay => 'Předchozí den';

  @override
  String get nextDay => 'Další den';

  @override
  String get noPlanToday => 'Na dnes žádný plán';

  @override
  String noPlanForDate(Object date) {
    return 'Žádný plán na $date';
  }

  @override
  String get noPlanHint => 'Vygeneruj si osobní plán\na začni svůj den.';

  @override
  String get generating => 'Generuji…';

  @override
  String get generateMyPlanToday => 'Vygenerovat můj plán na dnes';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Vygenerovat můj plán na $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Z plánu zbývá $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done z $total bloků',
      one: '$done z $total bloku',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Dnes se nevejde';

  @override
  String get addError => 'Přidání se nezdařilo. Zkus to znovu.';

  @override
  String get onlyTodayBlocks => 'Odškrtávat můžeš jen dnešní bloky.';

  @override
  String get howThisScheduleWasMade => 'Jak tento rozvrh vznikl';

  @override
  String get adjusting => 'Upravuji…';

  @override
  String get adjustPlan => 'Upravit plán';

  @override
  String get adjustHint =>
      'Např.: Přesuň cvičení na odpoledne, přidej šlofíka…';

  @override
  String get applyAdjustment => 'Použít úpravu';

  @override
  String get startOver => 'Začít znovu';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blok překrýval pevný závazek (\"$description\", $time) a byl odstraněn.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'AI přesunula, zkrátila nebo odstranila pevný závazek (\"$description\", $time); byl automaticky obnoven.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tvůj rozvrh je dnes plný: najdi čas na \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bylo odstraněno $count bloků, které nebyly tvými ukazateli.',
      few: 'Byly odstraněny $count bloky, které nebyly tvými ukazateli.',
      one: 'Byl odstraněn $count blok, který nebyl tvým ukazatelem.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Pro $provider není nastaven klíč API. Přidej ho v Nastavení, abys mohl generovat plány s AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI vrátila odpověď v neočekávaném formátu. Zkus to znovu.';

  @override
  String errorAiService(Object code) {
    return 'Služba AI vrátila chybu (kód $code). Zkus to znovu za pár minut.';
  }

  @override
  String get errorAiUnreadable =>
      'AI vrátila odpověď, které nebylo možné porozumět. Zkus to znovu.';

  @override
  String get errorAiTimeout =>
      'Požadavek na AI trval příliš dlouho. Zkus to znovu.';

  @override
  String get errorAiConnection =>
      'Nepodařilo se připojit ke službě AI. Zkontroluj připojení k internetu a zkus to znovu.';

  @override
  String get errorUnexpected => 'Došlo k neočekávané chybě. Zkus to znovu.';

  @override
  String warnActivationRaised(Object level) {
    return 'Úroveň aktivace zvýšena na \"$level\" kvůli blížící se události.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Ukazatele dnes potřebují $needed min, ale k dispozici je jen $available min; chybí $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Přepínání kontextu: $count (max. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktivní čas ($active min) pod minimem ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktivní čas ($active min) nad maximem ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Rozvrh sestavený v aplikaci, bez AI: nejprve pevné závazky a události; pak každý cíl v jednom souvislém bloku, nejvíce zaostávající první';

  @override
  String localPlanPeak(Object time) {
    return ', duševní práce ve vrcholu energie ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' a cvičení v útlumu energie ($time)';
  }

  @override
  String get templateAiButton => 'Napsat můj rozvrh';

  @override
  String get templateAiTitle => 'Popiš svůj pevný rozvrh';

  @override
  String get templateAiHint =>
      'Např.: Práce 8:00–17:00 od pondělí do pátku, posilovna úterý a čtvrtek 19:00–20:30';

  @override
  String get templateAiCreate => 'Vytvořit bloky';

  @override
  String templateAiAdded(int count) {
    return 'Přidané bloky: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nepřidáno kvůli překryvu: $count';
  }

  @override
  String get templateAiNone => 'Žádný rozvrh nenalezen. Zkus to se dny a časy.';

  @override
  String get templateAiOrImage =>
      'Nebo přidej fotku či snímek obrazovky svého rozvrhu.';

  @override
  String get templateAiGallery => 'Galerie';

  @override
  String get templateAiCamera => 'Fotoaparát';

  @override
  String get templateAiImageAdded => 'Obrázek přidán';

  @override
  String get templateAiImageRemove => 'Odebrat obrázek';

  @override
  String get eventsSearchPremiumOnly =>
      'K použití této funkce potřebuješ Premium. Premium najde skutečné akce ve tvém okolí související s tvými cíli.';

  @override
  String get eventsSearchSeePremium => 'Zobrazit Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Akce pro tvé cíle';

  @override
  String get eventsPremiumTeaserText =>
      'S Premium se dozvíš o všech skutečných akcích souvisejících s tvými cíli (turnaje, jazykové výměny, běžecké závody…) ve tvém okolí nebo online, s datem a odkazem, a jedním klepnutím si je přidáš do plánu.';

  @override
  String get aiChoiceTitle => 'Kterou AI chcete používat?';

  @override
  String get aiChoiceText => 'Kdykoli ji můžete změnit v Nastavení → AI.';

  @override
  String get aiModeDuaStella => 'AI DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nic nenastavujete: AI běží na našem serveru. Vyžaduje účet a Premium.';

  @override
  String get aiModeOwnKey => 'Vlastní klíč';

  @override
  String get aiModeOwnKeyText =>
      'Vložte svůj klíč Anthropic nebo OpenAI. Platíte ho vy a uloží se jen v tomto telefonu.';

  @override
  String get aiModeLater => 'Později';

  @override
  String get aiModeLaterText =>
      'Aplikace funguje i bez AI, s plány podle pravidel. Změníte to v Nastavení → AI.';

  @override
  String get aiKeyCheck => 'Ověřit a uložit';

  @override
  String get aiKeyChecking => 'Ověřuji…';

  @override
  String get aiKeyValid => 'Klíč funguje a je uložen';

  @override
  String get aiKeyInvalid =>
      'Tento klíč nefunguje. Zkontrolujte ho a zkuste to znovu.';

  @override
  String get errorAiOff =>
      'Není vybrána žádná AI. Vyberte ji v Nastavení → AI.';

  @override
  String get errorAiNeedsAccount =>
      'AI DuaStella vyžaduje účet. Přihlaste se v Nastavení.';

  @override
  String get errorAiNeedsPremium =>
      'AI DuaStella je součástí Premium. Pořiďte si Premium nebo použijte vlastní klíč v Nastavení → AI.';

  @override
  String get notNow => 'Teď ne';

  @override
  String get planFree => 'Zdarma';

  @override
  String get planFreeDetail =>
      'Cíle, rutiny, data v roce, denní plány a připomínky, navždy zdarma. Plány podle pravidel nebo s vaším vlastním klíčem.';

  @override
  String get onboardingAccountRequiredTitle => 'Váš účet';

  @override
  String get onboardingAccountRequiredText =>
      'AI DuaStella běží přes náš server, proto potřebuje účet. Přihlaste se přes Google nebo e-mailem.';

  @override
  String get onboardingPlansTitle => 'Vyberte si plán';

  @override
  String get onboardingFreeNeedsPremium =>
      'AI DuaStella vyžaduje Premium. Vyberte jinou možnost AI.';

  @override
  String get onboardingSignInTitle => 'Vytvořte si účet';

  @override
  String get onboardingSignInText =>
      'Pro začátek se přihlaste. První příklad s AI je na nás.';

  @override
  String get demoTitle => 'Jaký máte cíl?';

  @override
  String get demoText =>
      'Cokoli: velký, malý nebo trochu bláznivý. Napište ho a podívejte se, jak by ho DuaStella uskutečnila.';

  @override
  String get demoHint => 'např. Mluvit italsky do léta';

  @override
  String get demoButton => 'Ukažte mi to';

  @override
  String get demoLoading => 'Plánuji váš cíl…';

  @override
  String demoBy(String date) {
    return 'Do $date';
  }

  @override
  String get demoMetricsTitle => 'Měřitelné kroky';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min každé';
  }

  @override
  String get demoStepsTitle => 'Etapy';

  @override
  String get demoSavedForLater =>
      'Až budete nastavovat cíle, tento bude připravený k uložení.';

  @override
  String get demoUsed => 'Svůj příklad zdarma jste už využili.';

  @override
  String get demoError =>
      'Příklad se nepodařilo vytvořit. Zkuste to znovu nebo cíl napište jinak.';

  @override
  String get demoSkip => 'Přeskočit';

  @override
  String get starterTitle => 'Začít se šablonou';

  @override
  String get starterHint =>
      'Jedno klepnutí vše vyplní. Změňte, co chcete, a uložte.';

  @override
  String get starterHoursApplied => 'Vyplněno. Zkontrolujte časy a uložte.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Kancelář 9–17';

  @override
  String get starterShift => 'Směnný provoz (6–14)';

  @override
  String get starterFreelancer => 'Na volné noze';

  @override
  String get starterBlockClasses => 'Výuka';

  @override
  String get starterBlockShift => 'Směna';

  @override
  String get starterObjLanguage => 'Naučit se jazyk';

  @override
  String get starterObjRun => 'Uběhnout 10 km';

  @override
  String get starterObjExam => 'Složit zkoušku';

  @override
  String get starterObjReading => 'Přečíst 6 knih';

  @override
  String get starterMetricLessons => 'Jazykové lekce';

  @override
  String get starterMetricRuns => 'Tréninkové běhy';

  @override
  String get starterMetricStudy => 'Studijní bloky';

  @override
  String get starterMetricReading => 'Čtení';

  @override
  String get starterUnitLessons => 'lekcí';

  @override
  String get starterUnitRuns => 'běhů';

  @override
  String get starterUnitSessions => 'bloků';

  @override
  String get starterUnitBooks => 'knih';

  @override
  String get guideFreeTimeTotal => 'týdně na tvé cíle';

  @override
  String get guideFitTitle => 'Vejdou se tvé cíle?';

  @override
  String get guideFitFits =>
      'Vejdou se. Plány rozloží práci do tvého volného času.';

  @override
  String get guideFitTight =>
      'Je to těsné. Jde to, ale s malou rezervou: každý ztracený den bude znát.';

  @override
  String get guideFitNoFit =>
      'Takto se nevejdou. Posuň termín, sniž cíl nebo jeden cíl odeber.';

  @override
  String get guideFitReview => 'Zkontrolovat cíle';

  @override
  String get guideContinueAnyway => 'Přesto pokračovat';

  @override
  String get demoUnavailable =>
      'Ukázka s AI teď není k dispozici. Klepni na Přeskočit a pokračuj: cíle si nastavíš později.';

  @override
  String get demoBusy =>
      'AI je teď vytížená. Zkus to znovu za minutu nebo klepni na Přeskočit.';

  @override
  String get demoLoadingProfile => 'Představuji si někoho, kdo už to dokázal…';

  @override
  String get demoLoadingActions =>
      'Měním to na činnosti, které můžeš opakovat a měřit…';

  @override
  String get demoLoadingSteps => 'Řadím kroky…';

  @override
  String get introHoursTitle => 'Kdy tvůj den začíná a končí?';

  @override
  String get introHoursText => 'Klepni a nastav, kdy vstáváš a kdy jdeš spát.';

  @override
  String get introHoursAwake => 'vzhůru každý den';

  @override
  String get introHoursNote =>
      'Tvé plány začínají 30 minut po probuzení a končí 30 minut před spaním. Doladit to můžeš v Nastavení.';

  @override
  String get introHoursTooShort =>
      'Nech mezi vstáváním a spaním aspoň 2 hodiny.';

  @override
  String get introWeekTitle => 'Jak vypadá tvůj běžný týden?';

  @override
  String introWeekText(String tab) {
    return 'Vyber ten, který se nejvíc podobá tvému. Každý blok můžeš později změnit v „$tab“.';
  }

  @override
  String get introWeekExisting =>
      'Už máš pevný týden. Jeho bloky můžeš upravit tady nebo později.';

  @override
  String get introWeekAdjust => 'Upravit bloky';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal“ potřebuje asi $time týdně.';
  }

  @override
  String get introGoalFits => 'Vejde se, s rezervou.';

  @override
  String get introGoalTight =>
      'Vejde se, ale těsně: každý ztracený den bude znát.';

  @override
  String get introGoalNoFit =>
      'Takto se nevejde. Při ukládání můžeš posunout termín nebo snížit cíl.';

  @override
  String get aiRecommended => 'Doporučeno';

  @override
  String get recapTitle => 'Včerejší pokrok';

  @override
  String get recapIntro =>
      'Tohle jste včera udělali a o kolik blíž vás to posunulo:';

  @override
  String recapReps(String done, String progress) {
    return '$done včera · teď $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cíl $goal';
  }

  @override
  String recapCloser(String percent) {
    return 'o $percent % blíž k cíli';
  }

  @override
  String recapCloserIndicator(String percent) {
    return 'o $percent % blíž k cíli tohoto ukazatele';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cíl · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Jdeme na to';

  @override
  String get catchUpTitle => 'Doplnění';

  @override
  String get catchUpIntro =>
      'Jak dopadly tyto bloky z posledních dnů? Tvůj pokrok se opraví dřív, než se naplánuje dnešek.';

  @override
  String get catchUpDone => 'Hotovo';

  @override
  String get catchUpPart => 'Část';

  @override
  String get catchUpSkipped => 'Přeskočeno';

  @override
  String catchUpReps(String count) {
    return 'Plánovaná opakování: $count';
  }

  @override
  String get catchUpRepsDone => 'Hotová opakování';

  @override
  String get catchUpContinue => 'Naplánovat dnešek';

  @override
  String get reviewChip => 'Ukazatele splněny · jak to dopadlo?';

  @override
  String get reviewAchievedChip => 'Splněno';

  @override
  String get reviewMissedChip => 'Nesplněno';

  @override
  String get reviewTitle => 'Všechny ukazatele splněny 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Dosáhli jste cíle „$goal“?';
  }

  @override
  String get reviewYes => 'Ano, dosáhl/a jsem ho';

  @override
  String get reviewNo => 'Ne tak úplně';

  @override
  String get reviewWhatWrong => 'Co se pokazilo?';

  @override
  String get reviewWhatWrongHint =>
      'Např. udělal/a jsem všechny lekce, ale pořád nezvládnu konverzaci';

  @override
  String get reviewNewWithAi => 'Nový cíl s AI';

  @override
  String get reviewRetry => 'Zkusit znovu sám/sama';

  @override
  String get reviewJustSave => 'Jen uložit';

  @override
  String get reviewCongrats => 'Gratulujeme! Cíl splněn.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Můj cíl byl „$goal“. Splnil/a jsem všechny ukazatele, ale cíle jsem nedosáhl/a. Co se pokazilo: $note. Navrhni mi nový cíl, který to napraví.';
  }

  @override
  String get getsFasterWithPractice => 'S praxí jde rychleji';

  @override
  String get getsFasterWithPracticeHint =>
      'Každé opakování zabere o něco méně času než předchozí (až na polovinu), takže se jich za den vejde víc';

  @override
  String get eventsLocationAsk =>
      'Kde máme hledat akce? Používáme to jen pro hledání akcí; změnit to můžete v Nastavení.';

  @override
  String get eventsUseMyLocation => 'Použít moji polohu';

  @override
  String get eventsLocationFailed =>
      'Polohu se nepodařilo zjistit. Napište své město.';

  @override
  String get eventsSearching =>
      'Hledáme na webu akce pro vaše cíle… může to trvat až minutu.';

  @override
  String get settingsGroupDay => 'Tvůj den';

  @override
  String get settingsGroupNotifications => 'Oznámení';

  @override
  String get settingsGroupCalendar => 'Kalendář a akce';

  @override
  String get settingsGroupAccount => 'Účet a synchronizace';

  @override
  String get settingsGroupApp => 'Aplikace';

  @override
  String get eventFinderTitle => 'Najít akce';

  @override
  String get eventFinderSearch => 'Hledat';

  @override
  String get eventFinderAllGoals => 'Všechny cíle';

  @override
  String get eventFinderWhen => 'Kdy';

  @override
  String get eventFinderWhere => 'Kde';

  @override
  String get eventFinderAnyDay => 'Kterýkoli den';

  @override
  String get eventFinderWeekdays => 'Dny v týdnu';

  @override
  String get eventFinderPeriod => 'Data';

  @override
  String get eventFinderThisWeekend => 'Tento víkend';

  @override
  String get eventFinderNext2Weeks => 'Příští 2 týdny';

  @override
  String get eventFinderThisMonth => 'Tento měsíc';

  @override
  String get eventFinderNext3Months => 'Příští 3 měsíce';

  @override
  String get eventFinderDistance => 'Vzdálenost';

  @override
  String get eventFinderAnyDistance => 'Jakákoli vzdálenost';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Seznam';

  @override
  String get eventFinderMap => 'Mapa';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Vyberte kdy, kde a které cíle a klepněte na Hledat.';

  @override
  String get eventFinderNoMatch => 'Těmto filtrům neodpovídá žádná akce.';

  @override
  String eventFinderAway(int km) {
    return '$km km daleko';
  }

  @override
  String get eventFinderApply => 'Použít';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online nebo mimo mapu: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Pro tento cíl zatím nejsou žádné akce. Klepněte na Hledat.';

  @override
  String get eventFinderSeeAll => 'Zobrazit vše';

  @override
  String get generateMonth => 'Vytvořit měsíc';

  @override
  String generateMonthTitle(String month) {
    return 'Naplánovat $month';
  }

  @override
  String get generateMonthIntro =>
      'Každý den od dneška do konce měsíce se naplánuje jako jednotlivý den: tvoje hodiny, potřebná opakování, události a tvoje šablona týdne. Každý den počítá s opakováními dnů před ním.';

  @override
  String get generateMonthKeepExisting => 'Ponechat již naplánované dny';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Plánuji den $done z $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Naplánované dny: $count';
  }

  @override
  String get generateMonthNothing => 'Každý den tohoto měsíce už měl plán.';

  @override
  String get settingsWhatsNew => 'Co je nového';

  @override
  String get changelogLoadError =>
      'Novinky se nepodařilo načíst. Zkuste to znovu.';

  @override
  String get changelogViewOnWebsite => 'Zobrazit na webu';

  @override
  String get settingsFeedback => 'Odeslat zpětnou vazbu / Nahlásit problém';

  @override
  String get feedbackTypeFeedback => 'Zpětná vazba';

  @override
  String get feedbackTypeProblem => 'Problém';

  @override
  String get feedbackMessage => 'Zpráva';

  @override
  String get feedbackMessageRequired => 'Napište prosím zprávu.';

  @override
  String get feedbackEmail => 'E-mail pro odpověď (nepovinné)';

  @override
  String get feedbackSend => 'Odeslat';

  @override
  String get feedbackSent => 'Děkujeme! Vaše zpráva byla odeslána.';

  @override
  String get feedbackSendError =>
      'Zprávu se nepodařilo odeslat. Zkuste to znovu.';

  @override
  String get feedbackAttachSettings =>
      'Přiložit nastavení mého plánu (anonymizovaně)';

  @override
  String get feedbackAttachedPreview => 'Odešle se se zprávou:';

  @override
  String get eventAiButton => 'Napsat moji událost';

  @override
  String get eventAiTitle => 'Popiš svou událost';

  @override
  String get eventAiHint =>
      'Např. Městský maraton 15. března v 9:00, na přípravu potřebuji měsíc. Zubař příští pátek v 17:00.';

  @override
  String get eventAiFilled => 'Vyplněno. Zkontroluj a ulož.';

  @override
  String get eventAiNoDate => 'Vyplněno, ale chybělo datum: vyber ho a ulož.';

  @override
  String get eventAiNone =>
      'Žádná událost nebyla nalezena. Zkus název a datum.';

  @override
  String get eventAiManyTitle => 'Přidat tyto události?';

  @override
  String eventAiAdded(int count) {
    return 'Přidané události: $count';
  }

  @override
  String get eventAiChooseDate => 'Vyber datum';

  @override
  String get eventAiManual => 'Vyplnit ručně';

  @override
  String get eventAiOneTitle => 'Přidat tuto událost?';

  @override
  String get eventAiEdit => 'Upravit';

  @override
  String get catchUpAllDone => 'Vše hotovo';

  @override
  String get catchUpAllSkipped => 'Vše přeskočeno';

  @override
  String get indicatorWhen => 'Kdy';

  @override
  String get indicatorWhenHint => 'Plán to zařadí jen do těchto hodin.';

  @override
  String get whenAnyTime => 'Kdykoli';

  @override
  String get whenMorning => 'Ráno';

  @override
  String get whenAfternoon => 'Odpoledne';

  @override
  String get whenEvening => 'Večer';

  @override
  String get whenCustom => 'Vlastní hodiny';

  @override
  String get indicatorWhenTooShort =>
      'Tyto hodiny jsou kratší než jedno opakování.';

  @override
  String get indicatorPriority => 'Priorita v tomto cíli';

  @override
  String get indicatorPriorityHint =>
      'Jde před ostatní ukazatele tohoto cíle a jako první využívá jeho volný čas. Ostatní cíle se nemění.';

  @override
  String get settingsSameDay => 'Každý den stejný';

  @override
  String get settingsSameDayHint =>
      'Nové plány nechávají každý ukazatel ve stejný čas jako váš poslední podobný den. Když je jeden hotový, nahradí ho jiný ze stejného cíle.';

  @override
  String get settingsTheme => 'Vzhled';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsThemeLight => 'Světlý';

  @override
  String get settingsContactHint =>
      'Něco nefunguje, nebo máte nápad? Čtu každou zprávu.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Raději e-mailem? Napište na $email';
  }

  @override
  String get feedbackSendByEmail => 'Poslat e-mailem';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nebyla nalezena e-mailová aplikace. Adresa $email byla zkopírována.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: zpětná vazba';

  @override
  String get goalTreeTitle => 'Strom cíle';

  @override
  String get goalTreeOpen => 'Zobrazit strom cíle';

  @override
  String get goalTreeOpenHint => 'Kam směřuješ a čeho už jsi dosáhl';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Splněno';

  @override
  String get goalTreeHere => 'Tady jsi';

  @override
  String get goalTreeAhead => 'Čeká tě';

  @override
  String get goalTreeLocked => 'Přijde po aktuálním kroku';

  @override
  String goalTreeIndicator(String name) {
    return 'Ukazatel: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done z $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Zbývá $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % cesty';
  }

  @override
  String get goalTreeHint =>
      'Táhni pro pohyb, roztáhni prsty pro přiblížení. Klepni na krok pro detail.';

  @override
  String get goalTreeRecenter => 'Přejít tam, kde jsi';

  @override
  String get goalTreeShowAll => 'Zobrazit celý strom';

  @override
  String get goalTreeNoPath =>
      'Některé ukazatele ještě nemají cestu, takže jejich větev ukazuje jen ukazatel.';

  @override
  String get goalTreeNoJoins =>
      'Vaše ukazatele se zatím nespojují, takže každý kořen vede rovnou k cíli.';

  @override
  String get goalTreeGenerate => 'Vytvořit cestu';

  @override
  String get goalTreeGenerated => 'Cesta vytvořena';

  @override
  String get goalTreeRegenerate => 'Vytvořit cestu znovu';

  @override
  String get goalTreeFixHint => 'Hodí se ti tato část?';

  @override
  String get goalTreeAlreadyDone => 'Už hotovo';

  @override
  String get goalTreeTooVague => 'Příliš vágní, rozděl to';

  @override
  String get goalTreeNotForMe => 'Není pro mě, jiný způsob';

  @override
  String get goalTreeUpdated => 'Strom aktualizován';

  @override
  String get goalTreeRebuildTitle => 'Rozložit cíl znovu?';

  @override
  String get goalTreeRebuildBody =>
      'AI vytvoří strom znovu, co nejjednodušeji, a jeho části nahradí ukazatele tohoto cíle. Zaznamenaný pokrok se ztratí.';

  @override
  String get planGoalsChanged =>
      'Tvé cíle se od vytvoření tohoto plánu změnily, takže některé bloky patří ke krokům, které už neexistují.';

  @override
  String get planGoalsChangedRemake => 'Vytvořit dnešní plán znovu';

  @override
  String indicatorBy(String date) {
    return 'do $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Zpoždění $percent %';
  }
}
