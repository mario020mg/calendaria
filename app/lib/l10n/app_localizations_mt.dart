// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maltese (`mt`).
class AppLocalizationsMt extends AppLocalizations {
  AppLocalizationsMt([String locale = 'mt']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Xi ħaġa marret ħażin. Erġa\' pprova.';

  @override
  String get offlineBadge =>
      'Offline · id-data tiegħek hija salvata fuq dan l-apparat';

  @override
  String get activationRecovery => 'Jum ta\' rkupru';

  @override
  String get activationSoft => 'Pass ħafif';

  @override
  String get activationNormal => 'Jum normali';

  @override
  String get activationIntense => 'Jum intensiv';

  @override
  String get activationSprint => 'Modalità sprint';

  @override
  String get actionWork => 'Xogħol';

  @override
  String get actionMeeting => 'Laqgħa';

  @override
  String get actionExercise => 'Eżerċizzju';

  @override
  String get actionMeal => 'Ikla';

  @override
  String get actionLearning => 'Tagħlim';

  @override
  String get actionAdmin => 'Amministrazzjoni';

  @override
  String get actionCreative => 'Kreattiv';

  @override
  String get actionRest => 'Mistrieħ';

  @override
  String get actionFree => 'Liberu';

  @override
  String get actionCommute => 'Vjaġġ';

  @override
  String get actionPersonal => 'Personali';

  @override
  String get slotMorning => 'Il-għodwa kollha';

  @override
  String get slotAfternoon => 'Wara nofsinhar kollu';

  @override
  String get slotEvening => 'Il-lejla kollha';

  @override
  String get slotAllDay => 'Il-jum kollu';

  @override
  String get navToday => 'Illum';

  @override
  String get navObjectives => 'Għanijiet';

  @override
  String get navEvents => 'Avvenimenti';

  @override
  String get navWeek => 'Ġimgħa';

  @override
  String get navSettings => 'Settings';

  @override
  String get discardChangesTitle => 'Twarrab il-bidliet?';

  @override
  String get discardChangesBody => 'Il-bidliet mhux salvati jintilfu.';

  @override
  String get cancel => 'Ikkanċella';

  @override
  String get discard => 'Warrab';

  @override
  String get difficultyEasy => 'Faċli';

  @override
  String get difficultyModerate => 'Moderat';

  @override
  String get difficultyHard => 'Diffiċli';

  @override
  String get difficultyVeryHard => 'Diffiċli ħafna';

  @override
  String get difficultyUnreachable => 'Impossibbli';

  @override
  String get difficultyTitle => 'Diffikultà';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indikaturi qabżu l-iskadenza tagħhom mingħajr ma tlestew.',
      one: '$count indikatur qabeż l-iskadenza tiegħu mingħajr ma tlesta.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'M\'għandekx aktar ħin liberu qabel $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Sa $date għandek bżonn $pct% tal-ħin liberu tiegħek: ma jidħolx.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Sa $date se tuża $pct% tal-ħin liberu tiegħek.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvenimenti qabel l-iskadenzi tiegħek',
      one: '$count avveniment qabel l-iskadenzi tiegħek',
      zero: 'L-ebda avveniment qabel l-iskadenzi tiegħek',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvenimenti qabel l-iskadenzi tiegħek ($time riżervat)',
      one: '$count avveniment qabel l-iskadenzi tiegħek ($time riżervat)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Għandek bżonn $time kuljum';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Għandek $time liberu kuljum wara l-iskeda fissa tiegħek';
  }

  @override
  String perDay(Object amount) {
    return '$amount/jum';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/jum²';
  }

  @override
  String get ofGoal => 'tal-għan';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ijiem',
      one: '$count jum',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Veloċità tal-progress: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Aċċelerazzjoni tal-progress: $value';
  }

  @override
  String get requiredLabel => 'Meħtieġ:';

  @override
  String get onTrack => 'Fil-ħin';

  @override
  String get behind => 'Lura';

  @override
  String get breakdownTitle => 'Il-pjan tal-lum';

  @override
  String breakdownShort(Object time) {
    return 'Jonqos $time · l-aktar urġenti l-ewwel';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Għandek bżonn $needed minn $free liberu';
  }

  @override
  String get breakdownStepTime => 'Ħin disponibbli';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: mass. $time attiv';
  }

  @override
  String get breakdownStepReps => 'Ir-repetizzjonijiet tal-lum';

  @override
  String get breakdownNothingDue => 'Xejn għal-lum';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (fadal $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Ħin meħtieġ';

  @override
  String breakdownTotal(Object time) {
    return 'Total: $time';
  }

  @override
  String get breakdownStepEvents => 'Avvenimenti';

  @override
  String get breakdownNoEvents => 'Xejn illum';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time riżervat';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: mingħajr tul, issib il-ħin int';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ipprepara $name (f\'$count ijiem)',
      one: 'Ipprepara $name (f\'$count jum)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Azzjonijiet pendenti għal $name';
  }

  @override
  String get breakdownStepFixed => 'Skeda fissa';

  @override
  String get breakdownNoFixed => 'L-ebda skeda fissa';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'kien skadut fl-$date';
  }

  @override
  String get breakdownDeadlineToday => 'jiskadi llum';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sa $date, $count ijiem',
      one: 'sa $date, $count jum',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Liberu għall-indikaturi';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time avvenimenti';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fiss';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'M\'hemmx ħin biżżejjed: jonqos $time, l-aktar urġenti jmur l-ewwel';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Kollox jidħol, fadal $time';
  }

  @override
  String get blockMarkDone => 'Immarka bħala lest';

  @override
  String get blockMoveLater => 'Ċaqlaq aktar tard';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Ċaqlaq \"$label\" aktar tard';
  }

  @override
  String get blockSkip => 'Aqbeż dan il-blokk';

  @override
  String blockSkipRequest(Object label) {
    return 'Neħħi l-blokk \"$label\" u imla l-vojt';
  }

  @override
  String get templatesLoadError =>
      'Ma setgħux jitgħabbew il-mudelli tal-ġimgħa. Erġa\' pprova.';

  @override
  String get templatesTitle => 'Mudell tal-ġimgħa';

  @override
  String get templatesSubtitle => 'Il-ġimgħa ta\' referenza tiegħek';

  @override
  String get templatesNew => 'Mudell ġdid tal-ġimgħa';

  @override
  String get templatesEmpty => 'L-ebda mudell tal-ġimgħa.';

  @override
  String get templatesEmptyHint =>
      'Immarka l-impenji fissi tiegħek; il-pjan ta\' kuljum qatt ma jikkoinċidi magħhom.';

  @override
  String get objectivesLoadError =>
      'Ma setgħux jitgħabbew l-għanijiet. Erġa\' pprova.';

  @override
  String get objectivesCreateWithAi => 'Oħloq bl-IA';

  @override
  String get objectivesNew => 'Għan ġdid';

  @override
  String get objectivesEmpty => 'L-ebda għan s\'issa.';

  @override
  String get objectivesEmptyHint =>
      'Issettja għan li jista\' jitkejjel b\'skadenza.';

  @override
  String get objectivesWriteSeveralWithAi => 'Ikteb diversi bl-IA';

  @override
  String get planMonthly => 'Kull xahar';

  @override
  String get planMonthlyPrice => '€4.99 / xahar';

  @override
  String get planMonthlyDetail => 'Ikkanċella meta trid.';

  @override
  String get planYearly => 'Kull sena';

  @override
  String get planYearlyPrice => '€39.99 / sena';

  @override
  String get planYearlyDetail => 'Jiġi €3.33 fix-xahar.';

  @override
  String get planYearlyBadge => 'Iffranka 33%';

  @override
  String get planLifetime => 'Għal dejjem';

  @override
  String get planLifetimePrice => '€99.99 darba waħda';

  @override
  String get planLifetimeDetail => 'Ħlas wieħed, mingħajr tiġdid.';

  @override
  String get premiumBenefit1 => 'Pjanijiet ta\' kuljum bl-IA mingħajr limitu';

  @override
  String get premiumBenefit2 => 'Suġġerimenti meta għan jibqa\' lura';

  @override
  String get premiumFreePromise =>
      'L-ippjanar kollu u t-tfakkiriet jibqgħu b\'xejn għal dejjem. Premium ikopri biss l-IA ospitata ta\' DuaStella.';

  @override
  String get premiumActivated => 'Premium attivat! Grazzi.';

  @override
  String get premiumNoPaymentYet =>
      'Għadu ma nstab l-ebda ħlas. Jekk għadek kif ħallast, stenna ftit sekondi.';

  @override
  String get premiumCheckFailed =>
      'L-abbonament ma setax jiġi ċċekkjat. Iċċekkja l-konnessjoni tiegħek.';

  @override
  String get premiumCompleteInBrowser =>
      'Lesti l-ħlas fil-browser u erġa\' lura fl-app biex tattivah.';

  @override
  String get premiumLinkCopied =>
      'Il-browser ma setax jinfetaħ. Il-link tal-ħlas ġiet ikkupjata fil-clipboard.';

  @override
  String get premiumPaymentFailed =>
      'Il-ħlas ma setax jitlesta. Erġa\' pprova.';

  @override
  String get premiumPending =>
      'Google Play qed jistenna l-ħlas. Premium jinxtegħel hekk kif jitlesta.';

  @override
  String get premiumOtherAccount =>
      'Dan ix-xiri jappartjeni għal kont ieħor ta’ DuaStella. Idħol b’dak il-kont biex tużah.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play mhuwiex disponibbli fuq dan l-apparat.';

  @override
  String get premiumManage => 'Immaniġġja';

  @override
  String get premiumActive => 'Premium attiv';

  @override
  String get premiumThanks =>
      'Grazzi talli tappoġġja lil Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Pjan $plan. Grazzi talli tappoġġja lil Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Ibdel l-għanijiet tiegħek f\'repetizzjonijiet ta\' kuljum.';

  @override
  String get processing => 'Qed jiġi pproċessat…';

  @override
  String get continueLabel => 'Kompli';

  @override
  String get checking => 'Qed niċċekkja…';

  @override
  String get premiumAlreadyPaid => 'Diġà ħallast: iċċekkja l-abbonament';

  @override
  String get aiModelEmpty => 'Il-mudell ma jistax ikun vojt.';

  @override
  String get aiSavedMissingKey =>
      'Is-settings ġew salvati. Għadha meħtieġa ċavetta API biex tuża l-IA.';

  @override
  String get settingsSaved => 'Is-settings ġew salvati';

  @override
  String get saveError => 'Ma setax jiġi salvat. Erġa\' pprova.';

  @override
  String get settingsLoadError => 'Is-settings ma setgħux jitgħabbew.';

  @override
  String get retry => 'Erġa\' pprova';

  @override
  String get aiProviderTitle => 'Fornitur tal-IA';

  @override
  String get saving => 'Qed jiġi salvat…';

  @override
  String get save => 'Issalva';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Ċavetta API ta\' $provider';
  }

  @override
  String get aiModelLabel => 'Mudell';

  @override
  String get settingsWindowError =>
      'Tmiem il-jum irid ikun wara l-bidu tiegħu.';

  @override
  String get settingsUsableHours => 'Sigħat użabbli';

  @override
  String get settingsDefaultActivation => 'Attivazzjoni awtomatika';

  @override
  String get settingsAdvanced => 'Għażliet avvanzati';

  @override
  String get settingsContextSwitches => 'Bidliet ta\' kuntest';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Mass. kuljum: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Marġni ta\' tranżizzjoni: $minutes min';
  }

  @override
  String get settingsEnergy => 'Enerġija';

  @override
  String get settingsPeakStart => 'Bidu tal-quċċata';

  @override
  String get settingsPeakEnd => 'Tmiem il-quċċata';

  @override
  String get settingsValleyStart => 'Bidu tal-waqgħa';

  @override
  String get settingsValleyEnd => 'Tmiem il-waqgħa';

  @override
  String get active => 'Attiv';

  @override
  String get templateWhatTitle => 'X\'se tagħmel?';

  @override
  String get templateWhatHint => 'eż. Studju għall-eżami';

  @override
  String get next => 'Li jmiss';

  @override
  String get category => 'Kategorija';

  @override
  String get back => 'Lura';

  @override
  String get templateWhenTitle => 'X\'ħin?';

  @override
  String get start => 'Bidu';

  @override
  String get end => 'Tmiem';

  @override
  String get endAfterStart => 'Il-ħin tat-tmiem irid ikun wara l-bidu';

  @override
  String templateOverlaps(Object days) {
    return 'Jikkoinċidi ma\' blokk eżistenti: $days';
  }

  @override
  String get templateRepeatOn => 'Irrepeti f\':';

  @override
  String get confirm => 'Ikkonferma';

  @override
  String get templateNameRequired =>
      'L-isem tal-mudell tal-ġimgħa huwa meħtieġ.';

  @override
  String get templateDeleteTitle => 'Tħassar il-ġimgħa?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" u l-blokki kollha tiegħu jitħassru għal dejjem.';
  }

  @override
  String get delete => 'Ħassar';

  @override
  String get templateDeleteError =>
      'Il-mudell tal-ġimgħa ma setax jitħassar. Erġa\' pprova.';

  @override
  String get templateNameHint => 'Isem il-mudell tal-ġimgħa…';

  @override
  String get templateDeleteTooltip => 'Ħassar il-mudell tal-ġimgħa';

  @override
  String get templateNoBlocks => 'L-ebda blokk f\'dan il-jum';

  @override
  String get templateNoBlocksHint =>
      'Agħfas \"Blokk ġdid\" biex iżżid l-impenji fissi tiegħek.';

  @override
  String get templateDeleteBlock => 'Ħassar il-blokk';

  @override
  String get templateNewBlock => 'Blokk ġdid';

  @override
  String get eventsLoadError =>
      'L-avvenimenti ma setgħux jitgħabbew. Erġa\' pprova.';

  @override
  String get eventsSubtitle => 'Dati importanti tas-sena';

  @override
  String get eventsNew => 'Avveniment ġdid';

  @override
  String get eventsEmpty => 'L-ebda avveniment annwali';

  @override
  String get eventsEmptyHint =>
      'Żid għeluq snin, anniversarji\nu dati oħra li jirrepetu ruħhom.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ijiem ta\' preparazzjoni',
      one: '$count jum ta\' preparazzjoni',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count azzjonijiet',
      one: '$count azzjoni',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Azzjoni ta\' segwitu ġdida';

  @override
  String get description => 'Deskrizzjoni';

  @override
  String get eventPostActionHint => 'eż. Ibgħat nota ta\' ringrazzjament';

  @override
  String get eventDeadlineHours => 'Skadenza (sigħat)';

  @override
  String get enterNumberAboveZero => 'Daħħal numru akbar minn 0';

  @override
  String get eventActionType => 'Tip ta\' azzjoni';

  @override
  String get add => 'Żid';

  @override
  String get eventDelete => 'Ħassar l-avveniment';

  @override
  String deleteConfirmBody(Object name) {
    return 'Tħassar \"$name\"? Dan ma jistax jitreġġa\' lura.';
  }

  @override
  String get remove => 'Ħassar';

  @override
  String get deleteError => 'Ma setax jitħassar. Erġa\' pprova.';

  @override
  String get eventEdit => 'Editja l-avveniment';

  @override
  String get name => 'Isem';

  @override
  String get eventNameHint => 'eż. Laqgħa annwali';

  @override
  String get requiredField => 'Meħtieġ';

  @override
  String get eventDate => 'Data';

  @override
  String get eventAnnual => 'Kull sena';

  @override
  String get eventOneOff => 'Darba biss';

  @override
  String get eventsSearchNow => 'Fittex avvenimenti issa';

  @override
  String eventsSearchDone(int count) {
    return 'Avvenimenti suġġeriti li nstabu: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Żid għan l-ewwel biex tfittex avvenimenti relatati.';

  @override
  String get eventsSearchLimit =>
      'Lħaqt il-limitu tat-tfittxijiet tal-avvenimenti. Erġa\' pprova aktar tard.';

  @override
  String get settingsEventLocation => 'Post għall-avvenimenti';

  @override
  String get settingsCity => 'Belt';

  @override
  String get settingsCityHint => 'eż. Valletta';

  @override
  String get settingsOnlineOnly => 'Avvenimenti online biss';

  @override
  String get eventsSearchError =>
      'Ma setgħux jiġu mfittxija avvenimenti. Erġa\' pprova.';

  @override
  String get eventsSuggested => 'Issuġġeriti';

  @override
  String get eventsSuggestedAdd => 'Żid';

  @override
  String get eventsSuggestedAdded =>
      'L-avveniment żdied mal-avvenimenti tiegħek';

  @override
  String get eventsSuggestedAddError => 'Ma setax jiżdied l-avveniment.';

  @override
  String get eventsSuggestedOpenLink => 'Iftaħ il-link';

  @override
  String get eventsSuggestedOpenError => 'Ma setax jinfetaħ il-link.';

  @override
  String get eventSlot => 'Parti tal-jum';

  @override
  String get eventSlotHelper => 'Jimblokka dik il-parti tal-jum fil-pjan.';

  @override
  String get eventNoSlot => 'L-ebda parti tal-jum';

  @override
  String get duration => 'Tul';

  @override
  String get eventDurationHelper =>
      'Dak il-ħin jiġi riżervat fil-pjan tal-jum. Mingħajr tul: issib il-ħin int.';

  @override
  String get noDuration => 'Mingħajr tul';

  @override
  String get eventDurationCustom => 'Personalizzat…';

  @override
  String get durationHoursLabel => 'Siegħat';

  @override
  String get durationMinutesLabel => 'Minuti';

  @override
  String get eventDurationInvalid => 'Daħħal tul bejn minuta u 24 siegħa';

  @override
  String get eventPrepDaysLabel => 'Ijiem ta\' preparazzjoni';

  @override
  String get enterNumberAtLeastZero => 'Daħħal numru ≥ 0';

  @override
  String get moreOptions => 'Aktar għażliet';

  @override
  String get goalColor => 'Kulur tal-għan';

  @override
  String get eventMinActivation => 'Livell minimu ta\' attivazzjoni';

  @override
  String get eventNoMinimum => 'L-ebda minimu';

  @override
  String get notes => 'Noti';

  @override
  String get eventPostActions => 'Azzjonijiet ta\' segwitu';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours siegħa wara';
  }

  @override
  String get eventDeletePostAction => 'Ħassar l-azzjoni ta\' segwitu';

  @override
  String get eventAddPostAction => 'Żid azzjoni ta\' segwitu';

  @override
  String get upcomingLoadError =>
      'Ix-xhur li ġejjin ma setgħux jitgħabbew. Erġa\' pprova.';

  @override
  String get upcomingTitle => 'Ix-xhur li ġejjin';

  @override
  String get upcomingLegendEvent => 'Avveniment';

  @override
  String get upcomingLegendPlan => 'Pjan salvat';

  @override
  String get upcomingLegendFinish => 'Indikatur lest';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Itemm ir-repetizzjonijiet tiegħu fl-$date';
  }

  @override
  String get upcomingNoEvents => 'L-ebda avveniment dan ix-xahar';

  @override
  String get builderNoneFound =>
      'Ma sibt l-ebda għan fit-test. Ipprova għid ftit aktar dwar kull wieħed.';

  @override
  String get builderIntro =>
      'Ikteb l-għanijiet tiegħek kif jiġuk: wieħed f\'kull linja jew kollha flimkien. L-IA toħloq kull wieħed bl-indikaturi tiegħu.';

  @override
  String get builderHint =>
      'Nitlef 5 kg qabel is-sajf\nNaqra 12-il ktieb din is-sena\nNitgħallem ngħum crawl';

  @override
  String get builderCreating => 'Qed jinħolqu…';

  @override
  String get builderCreate => 'Oħloq l-għanijiet';

  @override
  String get builderReviewIntro =>
      'Neħħi dawk li ma tridx. Tista\' teditja kull wieħed aktar tard.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oħloq $count għanijiet',
      one: 'Oħloq $count għan',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Ikteb mill-ġdid';

  @override
  String get builderRemove => 'Neħħi l-għan';

  @override
  String untilDate(Object date) {
    return 'sa $date';
  }

  @override
  String get stepByStep => 'Pass pass';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'L-iskadenza għaddiet — għad għandek bżonn $amount ta\' \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Għandek bżonn $amount/jum fuq \"$name\" biex tasal fil-ħin.';
  }

  @override
  String get reloadError => 'Ma setax jerġa\' jitgħabba. Erġa\' pprova.';

  @override
  String get valueLogged => 'Valur irreġistrat';

  @override
  String get invalidNumber => 'Numru invalidu';

  @override
  String get indicatorUpdated => 'Indikatur aġġornat';

  @override
  String get objectiveDelete => 'Ħassar l-għan';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Tħassar \"$name\", l-indikaturi tiegħu u l-istorja kollha?';
  }

  @override
  String get objectiveEdit => 'Editja l-għan';

  @override
  String get logProgress => 'Irreġistra l-progress';

  @override
  String get value => 'Valur';

  @override
  String get enterValue => 'Daħħal valur';

  @override
  String get noteOptional => 'Nota (mhux obbligatorja)';

  @override
  String get indicators => 'Indikaturi';

  @override
  String stepNumber(Object number) {
    return 'Pass $number';
  }

  @override
  String get currentLabel => 'Bħalissa:';

  @override
  String get history => 'Storja';

  @override
  String get noEntriesYet => 'L-ebda entrata s\'issa';

  @override
  String get currentValue => 'Valur attwali';

  @override
  String afterStep(Object name) {
    return 'Wara: $name';
  }

  @override
  String get completed => 'Lest';

  @override
  String get currentStep => 'Pass attwali';

  @override
  String otherwiseDelays(Object name) {
    return 'Inkella jdewwem \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'L-iskadenza tal-indikatur ma tistax tkun wara dik tal-għan';

  @override
  String get addAtLeastOneIndicator =>
      'Żid mill-inqas indikatur wieħed biex tissalva l-għan';

  @override
  String get duplicateIndicatorNames => 'Xi indikaturi għandhom l-istess isem';

  @override
  String get fillBeforeGenerating =>
      'Imla l-isem, l-unità u l-mira qabel ma tiġġenera.';

  @override
  String get goalMustBeNumber => 'Il-mira trid tkun numru validu.';

  @override
  String get replaceIndicatorsTitle => 'Tibdel l-indikaturi?';

  @override
  String get replaceIndicatorsBody =>
      'L-indikaturi attwali jinbidlu b\'dawk li tissuġġerixxi l-IA.';

  @override
  String get replace => 'Ibdel';

  @override
  String get theGoal => 'L-għan';

  @override
  String get objectiveNameHint => 'Muskoli taż-żaqq, €50k, Sieħeb…';

  @override
  String get objectiveDescriptionHint => 'X\'jibdel dan l-għan f\'ħajtek?';

  @override
  String get unit => 'Unità';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Mira';

  @override
  String get mustBeAboveZero => 'Irid ikun akbar minn 0';

  @override
  String get deadline => 'Skadenza';

  @override
  String get initialValue => 'Valur inizjali';

  @override
  String get initialValueHint =>
      'Mhux obbligatorju — irreġistra l-punt tat-tluq issa.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Azzjonijiet li jagħmlu l-kisba tal-għan tiegħek inevitabbli.';

  @override
  String get noIndicatorsWarning =>
      'L-ebda indikatur — il-pjan mhux se jkun jaf x\'jippjana.';

  @override
  String get stepByStepHint =>
      'Wieħed wara l-ieħor, f\'din l-ordni: li jmiss jibda meta jispiċċa ta\' qablu.';

  @override
  String get saveChanges => 'Issalva l-bidliet';

  @override
  String get createGoal => 'Oħloq għan';

  @override
  String indicatorNumber(Object number) {
    return 'Indikatur $number';
  }

  @override
  String get moveStepUp => 'Ċaqlaq il-pass \'il fuq';

  @override
  String get moveStepDown => 'Ċaqlaq il-pass \'l isfel';

  @override
  String get deleteIndicator => 'Ħassar l-indikatur';

  @override
  String get indicatorNameHint => '10,000 puzzle tal-chess';

  @override
  String get actionDescription => 'Deskrizzjoni tal-azzjoni';

  @override
  String get actionDescriptionHint => 'Solvi problemi tattiċi fuq Lichess';

  @override
  String get indicatorUnitHint => 'problemi, kotba…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Invalidu';

  @override
  String get current => 'Attwali';

  @override
  String get minutesPerUnit => 'Minuti għal kull unità';

  @override
  String get minutesPerUnitHint => 'eż. 3 min għal kull problema';

  @override
  String get indicatorDeadline => 'Skadenza tal-indikatur';

  @override
  String get oncePerDay => 'Darba kuljum';

  @override
  String get oncePerDayHint =>
      'L-iktar ripetizzjoni waħda kuljum, għal drawwiet ta\' kuljum bħal tixrob 2 l ilma';

  @override
  String get onboardingSkip => 'Aqbeż';

  @override
  String get onboardingNext => 'Li jmiss';

  @override
  String get onboardingWelcomeTitle => 'Merħba f’Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Uri l-introduzzjoni';

  @override
  String get accountTitle => 'Kont';

  @override
  String get accountSignedOut =>
      'Mhux obbligatorju. Meħtieġ għal Premium, biex jaħdem fuq l-apparati kollha tiegħek.';

  @override
  String get accountSignIn => 'Idħol';

  @override
  String get accountSignOut => 'Oħroġ';

  @override
  String get accountDelete => 'Ħassar il-kont';

  @override
  String get accountDeleteConfirm =>
      'Tħassar il-kont tiegħek? Abbonament Premium attiv jiġi kkanċellat u l-kont jitneħħa mis-server. Il-pjanijiet tiegħek jibqgħu fuq dan l-apparat.';

  @override
  String get accountDeleted => 'Il-kont tħassar.';

  @override
  String get accountDeleteError => 'Ma setax jitħassar il-kont. Erġa’ pprova.';

  @override
  String accountSignedInAs(Object email) {
    return 'Dħalt bħala $email';
  }

  @override
  String get signInIntro =>
      'Idħol bl-email u l-password tiegħek. Ġdid hawn? Agħżel password ta’ mill-inqas 8 karattri u oħloq il-kont tiegħek.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Ibgħat kodiċi';

  @override
  String signInCodeSent(Object email) {
    return 'Bgħatna kodiċi ta’ 6 ċifri lil $email. Daħħlu hawn taħt.';
  }

  @override
  String get signInCode => 'Kodiċi ta’ 6 ċifri';

  @override
  String get signInResend => 'Ibgħat kodiċi ġdid';

  @override
  String get signInChangeEmail => 'Uża email oħra';

  @override
  String get signInErrorEmail => 'Daħħal email valida.';

  @override
  String get signInErrorCode => 'Il-kodiċi huwa ħażin jew skada.';

  @override
  String get signInErrorTooSoon =>
      'Stenna minuta qabel ma titlob kodiċi ieħor.';

  @override
  String get signInErrorTooMany =>
      'Wisq tentattivi. Itlob kodiċi ġdid aktar tard.';

  @override
  String get signInErrorUnavailable =>
      'Id-dħul mhuwiex disponibbli bħalissa. Erġa’ pprova aktar tard.';

  @override
  String get signInErrorNetwork =>
      'Ma stajniex nilħqu s-server. Iċċekkja l-konnessjoni tiegħek.';

  @override
  String get signInPassword => 'Password';

  @override
  String get signInCreateAccount => 'Oħloq kont';

  @override
  String get signInUseCode => 'Ibgħatli kodiċi bl-email minflok';

  @override
  String get signInErrorPassword => 'Email jew password ħżiena.';

  @override
  String get signInErrorPasswordLength =>
      'Il-password trid ikollha mill-inqas 8 karattri.';

  @override
  String get signInErrorExists =>
      'Diġà hemm kont b’din l-email. Idħol bil-password tiegħu.';

  @override
  String get premiumSignInNeeded =>
      'Idħol biex tuża Premium: jibqa’ fil-kont tiegħek, fuq l-apparati kollha tiegħek.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella torganizza l-jum tiegħek skont l-għanijiet, id-dati, ir-rutina u l-enerġija tiegħek. Tuża l-IA biex toħloq il-pjanijiet tiegħek.';

  @override
  String get howtoWelcomeText =>
      'Hekk tużaha, fi 3 passi malajr: ikteb l-għanijiet tiegħek, daħħal il-ġimgħa fissa tiegħek u żid l-avvenimenti tas-sena. Imbagħad l-app tippjanalek kull jum.';

  @override
  String get howtoObjectivesTitle => '1. Ikteb l-għanijiet tiegħek';

  @override
  String howtoObjectivesText(Object tab) {
    return 'F’“$tab” tikteb x’trid tikseb u sa meta, pereżempju “naqra 12-il ktieb sa Diċembru”. L-app tikkalkula kemm għandek tagħmel kuljum.';
  }

  @override
  String get howtoWeekTitle => '2. Daħħal il-ġimgħa fissa tiegħek';

  @override
  String howtoWeekText(Object tab) {
    return 'F’“$tab” iddaħħal il-ġimgħa fissa tiegħek: xogħol, lezzjonijiet, ġinnasju, familja… Kull pjan tal-jum jirrispetta dawk is-sigħat.';
  }

  @override
  String get howtoEventsTitle => '3. Żid l-avvenimenti tas-sena';

  @override
  String howtoEventsText(Object tab) {
    return 'F’“$tab” iżżid għeluq snin, eżamijiet jew tiġdid. L-app tħejjik minn qabel u tfakkrek x’jiġi wara.';
  }

  @override
  String get howtoTodayTitle => 'Il-pjan tiegħek, kuljum';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'F’“$tab” ikollok il-pjan tal-jum: agħfas “$button”, immarka kull blokk lest u bdlu meta l-pjanijiet jinbidlu.';
  }

  @override
  String get howtoNotifTitle => 'Tfakkiriet';

  @override
  String get howtoNotifText =>
      'Ippermetti n-notifiki u l-app tgħidlek meta jibda kull blokk tal-pjan tiegħek.';

  @override
  String get howtoNotifAllow => 'Ippermetti n-notifiki';

  @override
  String get howtoNotifAllowed => 'Notifiki permessi.';

  @override
  String get howtoNotifLater =>
      'Tista’ tixgħel it-tfakkiriet aktar tard fis-Settings.';

  @override
  String get howtoAccountTitle => 'Il-kont tiegħek (mhux obbligatorju)';

  @override
  String get howtoAccountText =>
      'Tista’ tuża l-app mingħajr kont. Għal Premium (pjanijiet bl-IA u avvenimenti veri għall-għanijiet tiegħek), oħloq kont b’xejn b’Google jew bl-email tiegħek.';

  @override
  String get howtoStartSetup => 'Ibda s-setup';

  @override
  String guideStepOf(int n, int total) {
    return 'Pass $n minn $total';
  }

  @override
  String get guideObjectivesTitle => 'Ikteb l-għanijiet tiegħek hawn';

  @override
  String get guideObjectivesText =>
      'Agħfas + fuq nett u ikteb x’trid tikseb u sa meta.';

  @override
  String get guideEventsTitle => 'Żid l-avvenimenti tas-sena hawn';

  @override
  String get guideEventsText =>
      'Agħfas + fuq nett u żid għeluq snin, eżamijiet jew tiġdid.';

  @override
  String get guideTodayStepTitle => 'Oħloq il-ġurnata tiegħek';

  @override
  String guideTodayStepText(String button) {
    return 'Agħfas “$button” u l-app tagħmel il-pjan tal-lum minn dak kollu li ssettjajt.';
  }

  @override
  String get guideTodayTitle => 'Kollox lest!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Dan huwa “$tab”: agħfas “$button” biex ikollok il-pjan tal-lum. Tirċievi tfakkira meta tibda kull ħaġa.';
  }

  @override
  String get guideWaiting => 'Żid mill-inqas wieħed biex tkompli.';

  @override
  String get guideSkipStep => 'Aqbeż';

  @override
  String get guideDone => 'Lest';

  @override
  String get guideExit => 'Agħlaq il-gwida';

  @override
  String get settingsWakeTime => 'Ħin tal-qawmien';

  @override
  String get settingsBedTime => 'Ħin tal-irqad';

  @override
  String get settingsPlanFrom => 'Ippjana minn';

  @override
  String get settingsPlanUntil => 'Ippjana sa';

  @override
  String get settingsWindowOutsideDay =>
      'Is-sigħat li jistgħu jiġu ppjanati għandhom ikunu bejn il-ħin tal-qawmien u l-ħin tal-irqad.';

  @override
  String get guideObjectivesWaiting =>
      'Żid għan b\'data tal-għeluq u metrika biex tkompli.';

  @override
  String get settingsNotifications => 'Tfakkiriet';

  @override
  String get settingsNotificationsHint =>
      'Notifika meta jibda kull blokk tal-pjan tiegħek.';

  @override
  String get settingsCalendarSync => 'Sinkronizzazzjoni tal-kalendarji';

  @override
  String get settingsCalendarSyncHint =>
      'Mitfi b\'mod awtomatiku. Juża l-kalendarji ta\' Google, Apple jew Outlook fuq dan il-mowbajl.';

  @override
  String get settingsCalendarRead => 'Aqra l-kalendarji tiegħi';

  @override
  String get settingsCalendarReadHint =>
      'Il-pjan tiegħek qatt ma jaħbat mal-laqgħat tiegħek.';

  @override
  String get settingsCalendarWrite => 'Ikteb il-pjan f\'kalendarju DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Tħassar il-kalendarju DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Il-pjan m\'għadux jinkiteb fih. Tħassar il-kalendarju DuaStella u l-avvenimenti tiegħu minn dan it-telefon? Il-kalendarji l-oħra tiegħek ma jinbidlux.';

  @override
  String get settingsCalendarCleanupKeep => 'Żommu';

  @override
  String get settingsCalendarWriteHint =>
      'Il-kalendarji l-oħra tiegħek qatt ma jinbidlu.';

  @override
  String get settingsCalendarPick => 'Kalendarji biex jiġu ċċekkjati';

  @override
  String get settingsCalendarNoAccess =>
      'M\'hemmx aċċess għall-kalendarji tiegħek. Agħfas biex tippermettih.';

  @override
  String get todayExternalEventLabel => 'Avveniment tal-kalendarju';

  @override
  String get blockEventLabel => 'Avveniment';

  @override
  String get todayExternalEventBusy => 'Okkupat';

  @override
  String get settingsCoachMode => 'Kowċ ġentili';

  @override
  String get settingsCoachModeHint =>
      'Meta jkun diffiċli tibda: twissija 5 minuti qabel kull blokk u \"Għadek fuqu?\" meta jispiċċa.';

  @override
  String get syncKeyTitle => 'Kriptaġġ tas-sinkronizzazzjoni';

  @override
  String get syncKeySignedOut =>
      'Idħol biex twaqqaf sinkronizzazzjoni kriptata minn tarf għal tarf bejn l-apparati tiegħek.';

  @override
  String get syncKeyNone =>
      'Id-data tiegħek tiġi kriptata fuq dan l-apparat qabel ma tiġi sinkronizzata, b’ċavetta li għandhom biss l-apparati tiegħek. Oħloq iċ-ċavetta fuq l-ewwel apparat tiegħek, imbagħad daħħal l-istess waħda fuq l-oħrajn.';

  @override
  String get syncKeyCreate => 'Oħloq ċavetta';

  @override
  String get syncKeyEnter => 'Diġà għandi ċavetta';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Ċavetta mwaqqfa fuq dan l-apparat · marka $fingerprint. Kull apparat bl-istess ċavetta juri l-istess marka.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Dan l-apparat ma setax jaħżen iċ-ċavetta b’mod sigur. Erġa’ daħħalha wara li terġa’ tibda l-app.';

  @override
  String get syncKeyOffline =>
      'Offline. Iċ-ċavetta tibqa’ fuq dan l-apparat u tintuża meta terġa’ tkun online.';

  @override
  String get syncKeyRemove => 'Neħħi ċ-ċavetta minn dan l-apparat';

  @override
  String get syncKeyRemoveConfirm =>
      'Is-sinkronizzazzjoni tieqaf fuq dan l-apparat sakemm terġa’ ddaħħal iċ-ċavetta. Id-data tiegħek hawn ma titħassarx.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Dan hu l-kodiċi ta’ rkupru tiegħek. Iktbu jew żommu f’maniġer tal-passwords: ser ikollok bżonnu fuq l-apparati l-oħra tiegħek, u ħadd, lanqas aħna, ma jista’ jirkupraħ. Tista’ tibdlu b’frażi sigrieta tiegħek ta’ mill-inqas $count karattru.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Daħħal il-kodiċi ta’ rkupru jew il-frażi sigrieta li ħloqt fuq l-ewwel apparat tiegħek.';

  @override
  String get syncKeyField => 'Kodiċi ta’ rkupru jew frażi sigrieta';

  @override
  String get syncKeyCopy => 'Ikkopja';

  @override
  String get syncKeyCopied => 'Ikkupjat';

  @override
  String get syncKeySavedCheck => 'Ħżintu f’post sigur';

  @override
  String syncKeyTooShort(Object count) {
    return 'Uża mill-inqas $count karattru.';
  }

  @override
  String get syncKeyDeriving => 'Qed tinħoloq iċ-ċavetta…';

  @override
  String get syncKeyError => 'Iċ-ċavetta ma setgħetx tinħoloq. Erġa’ pprova.';

  @override
  String get syncTitle => 'Sinkronizzazzjoni';

  @override
  String get syncSwitchHint =>
      'Ikkripta l-pjanijiet, l-għanijiet, l-avvenimenti u s-settings tiegħek fuq dan l-apparat u sinkronizzahom mal-apparati l-oħra tiegħek.';

  @override
  String get syncNever => 'Għadu mhux sinkronizzat';

  @override
  String syncLastSync(Object time) {
    return 'L-aħħar sinkronizzazzjoni: $time';
  }

  @override
  String get syncSyncing => 'Qed jissinkronizza…';

  @override
  String get syncNow => 'Issinkronizza issa';

  @override
  String syncPending(Object count) {
    return 'Bidliet li qed jistennew jintbagħtu: $count';
  }

  @override
  String get syncSignedOut =>
      'Idħol biex tissinkronizza bejn l-apparati tiegħek.';

  @override
  String get syncNeedsKey =>
      'Issettja ċ-ċavetta tas-sinkronizzazzjoni hawn taħt biex tibda.';

  @override
  String get syncOffline =>
      'Offline. Il-bidliet tiegħek huma salvati fuq dan l-apparat u jintbagħtu meta terġa’ tkun online.';

  @override
  String syncWrongKey(Object count) {
    return 'Bidliet minn apparat ieħor li ma setgħux jiġu dekriptati: $count. Iċċekkja li l-apparati kollha juru l-istess marka tas-swaba’ taċ-ċavetta.';
  }

  @override
  String get syncStorageFull =>
      'L-ispazju tas-sinkronizzazzjoni tal-kont tiegħek huwa mimli.';

  @override
  String get syncServerError =>
      'Is-sinkronizzazzjoni falliet. Se terġa’ tipprova dalwaqt.';

  @override
  String get privacyHeadline => 'Id-data tiegħek hija tiegħek';

  @override
  String get privacyOfflineTitle => 'Jaħdem offline';

  @override
  String get privacyOfflineText =>
      'L-app kollha taħdem fuq l-apparat tiegħek. Ippjana l-ġurnata, editja l-għanijiet u irċievi tfakkiriet mingħajr konnessjoni; il-bidliet jiġu sinkronizzati meta terġa’ tkun online.';

  @override
  String get privacySyncTitle => 'Jissinkronizza b’mod privat';

  @override
  String get privacySyncText =>
      'It-telefon, il-kompjuter u l-browser tiegħek jaqsmu l-istess pjanijiet, ikkriptati minn tarf sa tarf b’ċavetta li għandhom biss l-apparati tiegħek. Is-server tagħna jaħżen data li ma jistax jaqra.';

  @override
  String get privacyKeyTitle =>
      'Iċ-ċavetta tal-IA tiegħek qatt ma titlaq mill-apparat tiegħek';

  @override
  String get privacyKeyText =>
      'Uża ċ-ċavetta tal-IA tiegħek: tibqa’ fil-ħażna sigura tal-apparat tiegħek u tmur biss għand il-fornitur tal-IA tiegħek, qatt fuq is-server tagħna u qatt fis-sinkronizzazzjoni.';

  @override
  String get signInTitle => 'Idħol jew oħloq kont';

  @override
  String get signInAccountIntro =>
      'Il-ħolqien tal-kont u d-dħul huma l-istess pass: l-ewwel darba, il-kont tiegħek jinħoloq. Il-pjanijiet tiegħek jibqgħu fuq dan it-telefon.';

  @override
  String get signInWithGoogle => 'Kompli b’Google';

  @override
  String get signInOr => 'jew';

  @override
  String get signInWithEmail => 'Kompli bl-email';

  @override
  String get notifChannelName => 'Tfakkiriet tal-pjan';

  @override
  String get notifChannelDescription =>
      'Notifika meta jibda kull blokk tal-pjan tal-jum tiegħek.';

  @override
  String get notifDefaultTitle => 'Wasal il-ħin għall-blokk li jmiss';

  @override
  String notifBody(Object start, Object end) {
    return 'Issa: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Jibda fi 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Għadek fuqha?';

  @override
  String get notifActionDone => 'Lest';

  @override
  String get notifActionMoveLater => 'Ċaqlaq aktar tard';

  @override
  String get progressAndDate => 'Progress u data';

  @override
  String get planLoadError => 'Il-pjan ma setax jitgħabba. Erġa\' pprova.';

  @override
  String get pickDay => 'Agħżel jum';

  @override
  String get blockStateSaveError =>
      'L-istat tal-blokk ma setax jiġi salvat. Erġa\' pprova.';

  @override
  String get indicatorProgressSaveError =>
      'Il-progress tal-indikatur ma setax jiġi salvat. Erġa\' pprova.';

  @override
  String get dataLoadError => 'Id-data ma setgħetx titgħabba. Erġa\' pprova.';

  @override
  String get generatePlanToday => 'Iġġenera l-pjan tal-lum';

  @override
  String generatePlanForDate(Object date) {
    return 'Iġġenera pjan għal $date';
  }

  @override
  String get activationLevel => 'Livell ta\' attivazzjoni';

  @override
  String get noWeekTemplate => 'L-ebda mudell tal-ġimgħa';

  @override
  String get restrictionsToday =>
      'Ir-restrizzjonijiet tal-lum (mhux obbligatorji)';

  @override
  String restrictionsForDate(Object date) {
    return 'Restrizzjonijiet għal $date (mhux obbligatorji)';
  }

  @override
  String get restrictionsHint => 'Eż.: L-ebda laqgħa qabel l-10… (taqrah l-IA)';

  @override
  String get generatePlan => 'Iġġenera pjan';

  @override
  String get startOverTitle => 'Tibda mill-ġdid?';

  @override
  String get startOverBody => 'Il-pjan attwali se jinbidel.';

  @override
  String get previousDay => 'Il-jum ta\' qabel';

  @override
  String get nextDay => 'Il-jum ta\' wara';

  @override
  String get noPlanToday => 'L-ebda pjan għal-lum';

  @override
  String noPlanForDate(Object date) {
    return 'L-ebda pjan għal $date';
  }

  @override
  String get noPlanHint =>
      'Iġġenera pjan personalizzat\nbiex tibda l-jum tiegħek.';

  @override
  String get generating => 'Qed jiġi ġġenerat…';

  @override
  String get generateMyPlanToday => 'Iġġenera l-pjan tiegħi għal-lum';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Iġġenera l-pjan tiegħi għal $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Fadal $time mill-pjan';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done minn $total blokki',
      one: '$done minn $total blokk',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Ma jidħolx illum';

  @override
  String get addError => 'Ma setax jiżdied. Erġa\' pprova.';

  @override
  String get onlyTodayBlocks => 'Tista\' timmarka biss il-blokki tal-lum.';

  @override
  String get howThisScheduleWasMade => 'Kif saret din l-iskeda';

  @override
  String get adjusting => 'Qed jiġi aġġustat…';

  @override
  String get adjustPlan => 'Aġġusta l-pjan';

  @override
  String get adjustHint =>
      'Eż.: Ċaqlaq l-eżerċizzju għal wara nofsinhar, żid sieqa…';

  @override
  String get applyAdjustment => 'Applika l-aġġustament';

  @override
  String get startOver => 'Ibda mill-ġdid';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blokk kien jikkoinċidi mal-impenn fiss (\"$description\", $time) u tneħħa.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'L-IA ċaqilqet, qassret jew neħħiet impenn fiss (\"$description\", $time); reġa\' ġie restawrat awtomatikament.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'L-iskeda tiegħek hija mimlija llum: sib ħin għal \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tneħħew $count blokki li ma kinux indikaturi tiegħek.',
      one: 'Tneħħa $count blokk li ma kienx wieħed mill-indikaturi tiegħek.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'M\'hemm l-ebda ċavetta API għal $provider. Żidha fis-Settings biex tiġġenera pjanijiet bl-IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'L-IA tat tweġiba f\'format mhux mistenni. Erġa\' pprova.';

  @override
  String errorAiService(Object code) {
    return 'Is-servizz tal-IA ta żball (kodiċi $code). Erġa\' pprova fi ftit minuti.';
  }

  @override
  String get errorAiUnreadable =>
      'L-IA tat tweġiba li ma setgħetx tinftiehem. Erġa\' pprova.';

  @override
  String get errorAiTimeout =>
      'It-talba lill-IA ħadet wisq żmien. Erġa\' pprova.';

  @override
  String get errorAiConnection =>
      'Ma setax isir kuntatt mas-servizz tal-IA. Iċċekkja l-konnessjoni tal-internet u erġa\' pprova.';

  @override
  String get errorUnexpected => 'Seħħ żball mhux mistenni. Erġa\' pprova.';

  @override
  String warnActivationRaised(Object level) {
    return 'Il-livell ta\' attivazzjoni żdied għal \"$level\" minħabba avveniment li ġej.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'L-indikaturi għandhom bżonn $needed min illum iżda hemm biss $available min disponibbli; jonqsu $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Bidliet ta\' kuntest: $count (mass. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Ħin attiv ($active min) taħt il-minimu ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Ħin attiv ($active min) \'il fuq mill-massimu ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Skeda magħmula fl-app, mingħajr IA: l-ewwel l-impenji fissi u l-avvenimenti tiegħek; imbagħad kull għan fi blokk kontinwu wieħed, l-aktar wieħed lura l-ewwel';

  @override
  String localPlanPeak(Object time) {
    return ', xogħol mentali fil-quċċata tal-enerġija tiegħek ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' u eżerċizzju fil-waqgħa tal-enerġija tiegħek ($time)';
  }

  @override
  String get templateAiButton => 'Ikteb l-iskeda tiegħi';

  @override
  String get templateAiTitle => 'Iddeskrivi l-iskeda fissa tiegħek';

  @override
  String get templateAiHint =>
      'Eż.: Xogħol 8:00–17:00 mit-Tnejn sal-Ġimgħa, gym it-Tlieta u l-Ħamis 19:00–20:30';

  @override
  String get templateAiCreate => 'Oħloq blokki';

  @override
  String templateAiAdded(int count) {
    return 'Blokki miżjuda: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Mhux miżjuda għax jikkoinċidu: $count';
  }

  @override
  String get templateAiNone =>
      'Ma nstabet l-ebda skeda. Ipprova b\'jiem u ħinijiet.';

  @override
  String get templateAiOrImage =>
      'Jew żid ritratt jew screenshot tal-iskeda tiegħek.';

  @override
  String get templateAiGallery => 'Gallerija';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Immaġni miżjuda';

  @override
  String get templateAiImageRemove => 'Neħħi l-immaġni';

  @override
  String get eventsSearchPremiumOnly =>
      'Għandek bżonn Premium biex tuża din il-funzjoni. Premium isib avvenimenti reali qribek relatati mal-għanijiet tiegħek.';

  @override
  String get eventsSearchSeePremium => 'Ara Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Avvenimenti għall-għanijiet tiegħek';

  @override
  String get eventsPremiumTeaserText =>
      'Bi Premium issir taf bl-avvenimenti reali kollha relatati mal-għanijiet tiegħek (tournaments, skambji tal-lingwi, tiġrijiet…) qrib tiegħek jew online, bid-data u l-link, u żżidhom mal-pjan tiegħek b’mess wieħed.';

  @override
  String get aiChoiceTitle => 'Liema IA trid tuża?';

  @override
  String get aiChoiceText => 'Tista\' tibdilha meta trid f\'Settings → IA.';

  @override
  String get aiModeDuaStella => 'IA ta\' DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'M\'hemm xejn x\'tissettja: l-IA taħdem fuq is-server tagħna. Teħtieġ kont u Premium.';

  @override
  String get aiModeOwnKey => 'Iċ-ċavetta tiegħi';

  @override
  String get aiModeOwnKeyText =>
      'Waħħal iċ-ċavetta tiegħek ta\' Anthropic jew OpenAI. Int tħallas għaliha, u tinħażen biss fuq dan il-mowbajl.';

  @override
  String get aiModeLater => 'Aktar tard';

  @override
  String get aiModeLaterText =>
      'L-app taħdem mingħajr IA, bi pjanijiet magħmula minn regoli. Tista\' tibdilha f\'Settings → IA.';

  @override
  String get aiKeyCheck => 'Iċċekkja u ssejvja';

  @override
  String get aiKeyChecking => 'Qed jiċċekkja…';

  @override
  String get aiKeyValid => 'Iċ-ċavetta taħdem u ġiet issejvjata';

  @override
  String get aiKeyInvalid =>
      'Dik iċ-ċavetta ma taħdimx. Iċċekkjaha u erġa\' pprova.';

  @override
  String get errorAiOff =>
      'L-ebda IA magħżula. Agħżel waħda f\'Settings → IA biex tuża dan.';

  @override
  String get errorAiNeedsAccount =>
      'L-IA ta\' DuaStella teħtieġ kont. Idħol minn Settings.';

  @override
  String get errorAiNeedsPremium =>
      'L-IA ta\' DuaStella hija parti minn Premium. Ħu Premium jew uża ċ-ċavetta tiegħek f\'Settings → IA.';

  @override
  String get notNow => 'Mhux issa';

  @override
  String get planFree => 'B\'xejn';

  @override
  String get planFreeDetail =>
      'Għanijiet, rutini, dati tas-sena, pjanijiet ta\' kuljum u tfakkiriet, b\'xejn għal dejjem. Pjanijiet b\'regoli jew biċ-ċavetta tiegħek.';

  @override
  String get onboardingAccountRequiredTitle => 'Il-kont tiegħek';

  @override
  String get onboardingAccountRequiredText =>
      'L-IA ta\' DuaStella taħdem fuq is-server tagħna, għalhekk teħtieġ kont. Idħol b\'Google jew bl-email tiegħek.';

  @override
  String get onboardingPlansTitle => 'Agħżel il-pjan tiegħek';

  @override
  String get onboardingFreeNeedsPremium =>
      'L-IA ta\' DuaStella teħtieġ Premium. Agħżel għażla oħra ta\' IA.';

  @override
  String get onboardingSignInTitle => 'Oħloq il-kont tiegħek';

  @override
  String get onboardingSignInText =>
      'Idħol biex tibda. L-ewwel eżempju tiegħek bl-IA huwa fuqna.';

  @override
  String get demoTitle => 'X\'inhu għan wieħed li għandek?';

  @override
  String get demoText =>
      'Kwalunkwe ħaġa: kbira, żgħira jew ftit ċajta. Iktbu u ara kif DuaStella kienet twettqu.';

  @override
  String get demoHint => 'eż. Nitkellem bit-Taljan qabel is-sajf';

  @override
  String get demoButton => 'Urini';

  @override
  String get demoLoading => 'Qed nippjana l-għan tiegħek…';

  @override
  String demoBy(String date) {
    return 'Sa $date';
  }

  @override
  String get demoMetricsTitle => 'Metriċi li tista\' taġixxi fuqhom';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min kull waħda';
  }

  @override
  String get demoStepsTitle => 'Passi';

  @override
  String get demoSavedForLater =>
      'Meta tissettja l-għanijiet tiegħek, dan ikun lest biex jinħażen.';

  @override
  String get demoUsed => 'Diġà użajt l-eżempju b\'xejn tiegħek.';

  @override
  String get demoError =>
      'Ma stajniex noħolqu l-eżempju tiegħek. Erġa\' pprova, jew ikteb l-għan b\'mod ieħor.';

  @override
  String get demoSkip => 'Aqbeż';

  @override
  String get starterTitle => 'Ibda minn mudell';

  @override
  String get starterHint =>
      'Tmiss waħda u jimtela. Ibdel li trid, imbagħad issejvja.';

  @override
  String get starterHoursApplied => 'Mimli. Iċċekkja l-ħinijiet u ssejvja.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Uffiċċju 9–17';

  @override
  String get starterShift => 'Xogħol bix-xift (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Lezzjonijiet';

  @override
  String get starterBlockShift => 'Xift';

  @override
  String get starterObjLanguage => 'Nitgħallem lingwa';

  @override
  String get starterObjRun => 'Niġri 10 km';

  @override
  String get starterObjExam => 'Ngħaddi eżami';

  @override
  String get starterObjReading => 'Naqra 6 kotba';

  @override
  String get starterMetricLessons => 'Lezzjonijiet tal-lingwa';

  @override
  String get starterMetricRuns => 'Ġirjiet ta\' taħriġ';

  @override
  String get starterMetricStudy => 'Sessjonijiet ta\' studju';

  @override
  String get starterMetricReading => 'Sessjonijiet ta\' qari';

  @override
  String get starterUnitLessons => 'lezzjonijiet';

  @override
  String get starterUnitRuns => 'ġirjiet';

  @override
  String get starterUnitSessions => 'sessjonijiet';

  @override
  String get starterUnitBooks => 'kotba';

  @override
  String get guideFreeTimeTotal => 'fil-ġimgħa għall-għanijiet tiegħek';

  @override
  String get guideFitTitle => 'L-għanijiet tiegħek jidħlu?';

  @override
  String get guideFitFits =>
      'Jidħlu. Il-pjanijiet tiegħek jaqsmu x-xogħol fil-ħin liberu tiegħek.';

  @override
  String get guideFitTight =>
      'Hu strett. Jista\' jsir, imma b\'ftit marġni: kull jum mitluf jinħass.';

  @override
  String get guideFitNoFit =>
      'Hekk ma jidħlux. Ipposponi skadenza, naqqas mira jew neħħi għan.';

  @override
  String get guideFitReview => 'Irrevedi l-għanijiet';

  @override
  String get guideContinueAnyway => 'Kompli xorta';

  @override
  String get demoUnavailable =>
      'L-eżempju bl-IA mhux disponibbli bħalissa. Agħfas Aqbeż biex tkompli: tista\' tissettja l-għanijiet tiegħek wara.';

  @override
  String get demoBusy =>
      'L-IA hija okkupata bħalissa. Erġa\' pprova f\'minuta jew agħfas Aqbeż.';

  @override
  String get demoLoadingProfile => 'Qed nimmaġina lil xi ħadd li diġà laħqu…';

  @override
  String get demoLoadingActions =>
      'Qed nibdlu f\'azzjonijiet li tista\' tirrepeti u tkejjel…';

  @override
  String get demoLoadingSteps => 'Qed inqiegħed il-passi f\'ordni…';

  @override
  String get introHoursTitle => 'Meta jibda u jispiċċa jumek?';

  @override
  String get introHoursText =>
      'Agħfas biex tissettja meta tqum u meta tmur torqod.';

  @override
  String get introHoursAwake => 'imqajjem kuljum';

  @override
  String get introHoursNote =>
      'Il-pjanijiet tiegħek jibdew 30 minuta wara li tqum u jispiċċaw 30 minuta qabel torqod. Tista\' tirfinahom fis-Settings.';

  @override
  String get introHoursTooShort =>
      'Ħalli mill-inqas sagħtejn bejn meta tqum u meta tmur torqod.';

  @override
  String get introWeekTitle => 'Kif inhi l-ġimgħa normali tiegħek?';

  @override
  String introWeekText(String tab) {
    return 'Agħżel dik l-aktar simili għal tiegħek. Kull blokk tista\' tibdlu wara f\'“$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Diġà għandek ġimgħa fissa. Tista\' taġġusta l-blokki tagħha hawn jew wara.';

  @override
  String get introWeekAdjust => 'Aġġusta l-blokki';

  @override
  String introGoalNeeds(String goal, String time) {
    return '“$goal” jeħtieġ madwar $time fil-ġimgħa.';
  }

  @override
  String get introGoalFits => 'Jidħol, b\'marġni.';

  @override
  String get introGoalTight => 'Jidħol, imma bilkemm: kull jum mitluf jinħass.';

  @override
  String get introGoalNoFit =>
      'Hekk ma jidħolx. Meta tissejvjah tista\' tipposponi l-iskadenza jew tnaqqas il-mira.';

  @override
  String get aiRecommended => 'Rakkomandata';

  @override
  String get recapTitle => 'Il-progress tiegħek ilbieraħ';

  @override
  String get recapIntro => 'Dan hu dak li għamilt ilbieraħ u kemm qarrbek:';

  @override
  String recapReps(String done, String progress) {
    return '$done ilbieraħ · issa $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · għan $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% eqreb lejn l-għan';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% eqreb lejn il-mira ta\' dan l-indikatur';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Għan · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Ejja';

  @override
  String get catchUpTitle => 'Lħuq';

  @override
  String get catchUpIntro =>
      'Kif marru dawn il-blokki tal-aħħar jiem? Il-progress tiegħek jiġi kkoreġut qabel ma jiġi ppjanat illum.';

  @override
  String get catchUpDone => 'Lest';

  @override
  String get catchUpPart => 'Parti';

  @override
  String get catchUpSkipped => 'Maqbuż';

  @override
  String catchUpReps(String count) {
    return '$count ripetizzjonijiet ippjanati';
  }

  @override
  String get catchUpRepsDone => 'Ripetizzjonijiet magħmula';

  @override
  String get catchUpContinue => 'Ippjana llum';

  @override
  String get reviewChip => 'Indikaturi lesti · kif mort?';

  @override
  String get reviewAchievedChip => 'Milħuq';

  @override
  String get reviewMissedChip => 'Mhux milħuq';

  @override
  String get reviewTitle => 'L-indikaturi kollha lesti 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Lħaqt “$goal”?';
  }

  @override
  String get reviewYes => 'Iva, lħaqtu';

  @override
  String get reviewNo => 'Mhux eżatt';

  @override
  String get reviewWhatWrong => 'X\'mar ħażin?';

  @override
  String get reviewWhatWrongHint =>
      'Eż. għamilt il-lezzjonijiet kollha imma għadni ma nistax inżomm konversazzjoni';

  @override
  String get reviewNewWithAi => 'Għan ġdid bl-IA';

  @override
  String get reviewRetry => 'Nerġa\' nipprova jien';

  @override
  String get reviewJustSave => 'Issejvja biss';

  @override
  String get reviewCongrats => 'Prosit! Għan milħuq.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'L-għan tiegħi kien “$goal”. Lestejt l-indikaturi kollha tiegħu imma ma lħaqtux. X\'mar ħażin: $note. Agħmilli għan ġdid li jirranġa dan.';
  }

  @override
  String get getsFasterWithPractice => 'Isir aktar mgħaġġel bil-prattika';

  @override
  String get getsFasterWithPracticeHint =>
      'Kull ripetizzjoni tieħu ftit inqas ħin minn ta\' qabilha (sa nofs), għalhekk jidħlu aktar f\'ġurnata';

  @override
  String get eventsLocationAsk =>
      'Fejn għandna nfittxu avvenimenti? Nużawh biss biex infittxu avvenimenti; tista\' tibdlu fis-Settings.';

  @override
  String get eventsUseMyLocation => 'Uża l-post tiegħi';

  @override
  String get eventsLocationFailed =>
      'Ma stajniex insibu fejn int. Ikteb il-belt tiegħek.';

  @override
  String get eventsSearching =>
      'Qed infittxu fuq il-web avvenimenti għall-għanijiet tiegħek… jista\' jieħu sa minuta.';

  @override
  String get settingsGroupDay => 'Il-jum tiegħek';

  @override
  String get settingsGroupNotifications => 'Notifiki';

  @override
  String get settingsGroupCalendar => 'Kalendarju u avvenimenti';

  @override
  String get settingsGroupAccount => 'Kont u sinkronizzazzjoni';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Sib avvenimenti';

  @override
  String get eventFinderSearch => 'Fittex';

  @override
  String get eventFinderAllGoals => 'L-għanijiet kollha';

  @override
  String get eventFinderWhen => 'Meta';

  @override
  String get eventFinderWhere => 'Fejn';

  @override
  String get eventFinderAnyDay => 'Kwalunkwe jum';

  @override
  String get eventFinderWeekdays => 'Il-ġranet tal-ġimgħa';

  @override
  String get eventFinderPeriod => 'Dati';

  @override
  String get eventFinderThisWeekend => 'Dan il-weekend';

  @override
  String get eventFinderNext2Weeks => 'Il-ġimagħtejn li ġejjin';

  @override
  String get eventFinderThisMonth => 'Dan ix-xahar';

  @override
  String get eventFinderNext3Months => 'It-3 xhur li ġejjin';

  @override
  String get eventFinderDistance => 'Distanza';

  @override
  String get eventFinderAnyDistance => 'Kwalunkwe distanza';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Lista';

  @override
  String get eventFinderMap => 'Mappa';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Agħżel meta, fejn u liema għanijiet, imbagħad agħfas Fittex.';

  @override
  String get eventFinderNoMatch =>
      'L-ebda avveniment ma jaqbel ma\' dawn il-filtri.';

  @override
  String eventFinderAway(int km) {
    return '$km km \'il bogħod';
  }

  @override
  String get eventFinderApply => 'Applika';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online jew mhux fuq il-mappa: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Għad m\'hemmx avvenimenti għal dan l-għan. Agħfas Fittex biex issib xi wħud.';

  @override
  String get eventFinderSeeAll => 'Ara kollha';

  @override
  String get generateMonth => 'Oħloq ix-xahar';

  @override
  String generateMonthTitle(String month) {
    return 'Ippjana $month';
  }

  @override
  String get generateMonthIntro =>
      'Kull jum mil-lum sa tmiem ix-xahar jiġi ppjanat bħal jum wieħed: is-sigħat tiegħek, ir-repetizzjonijiet meħtieġa, l-avvenimenti u l-mudell tal-ġimgħa tiegħek. Kull jum jgħodd ir-repetizzjonijiet tal-jiem ta\' qablu.';

  @override
  String get generateMonthKeepExisting => 'Żomm il-jiem diġà ppjanati';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Qed nippjana jum $done minn $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Jiem ippjanati: $count';
  }

  @override
  String get generateMonthNothing =>
      'Kull jum ta\' dan ix-xahar diġà kellu pjan.';

  @override
  String get settingsWhatsNew => 'X\'hemm ġdid';

  @override
  String get changelogLoadError =>
      'Ma setax jitgħabba x\'hemm ġdid. Erġa\' pprova.';

  @override
  String get changelogViewOnWebsite => 'Ara fuq is-sit web';

  @override
  String get settingsFeedback => 'Ibgħat feedback / Irrapporta problema';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problema';

  @override
  String get feedbackMessage => 'Messaġġ';

  @override
  String get feedbackMessageRequired => 'Jekk jogħġbok ikteb messaġġ.';

  @override
  String get feedbackEmail => 'Email għat-tweġiba (mhux obbligatorja)';

  @override
  String get feedbackSend => 'Ibgħat';

  @override
  String get feedbackSent => 'Grazzi! Il-messaġġ tiegħek intbagħat.';

  @override
  String get feedbackSendError =>
      'Il-messaġġ ma setax jintbagħat. Erġa\' pprova.';

  @override
  String get feedbackAttachSettings =>
      'Ehmeż is-settings tal-pjan tiegħi (anonimizzati)';

  @override
  String get feedbackAttachedPreview => 'Jintbagħat mal-messaġġ tiegħek:';

  @override
  String get eventAiButton => 'Ikteb l-avveniment tiegħi';

  @override
  String get eventAiTitle => 'Iddeskrivi l-avveniment tiegħek';

  @override
  String get eventAiHint =>
      'Eż. Maratona tal-belt fil-15 ta’ Marzu fid-9:00, għandi bżonn xahar biex nipprepara. Dentist il-Ġimgħa d-dieħla fil-17:00.';

  @override
  String get eventAiFilled => 'Mimli. Iċċekkjah u ssejvja.';

  @override
  String get eventAiNoDate =>
      'Mimli, imma ma kienx hemm data: agħżel waħda u ssejvja.';

  @override
  String get eventAiNone =>
      'Ma nstab l-ebda avveniment. Ipprova b’isem u data.';

  @override
  String get eventAiManyTitle => 'Trid iżżid dawn l-avvenimenti?';

  @override
  String eventAiAdded(int count) {
    return 'Avvenimenti miżjuda: $count';
  }

  @override
  String get eventAiChooseDate => 'Agħżel data';

  @override
  String get eventAiManual => 'Imla manwalment';

  @override
  String get eventAiOneTitle => 'Iżżid dan l-avveniment?';

  @override
  String get eventAiEdit => 'Editja';

  @override
  String get catchUpAllDone => 'Kollox lest';

  @override
  String get catchUpAllSkipped => 'Kollox maqbuż';

  @override
  String get indicatorWhen => 'Meta';

  @override
  String get indicatorWhenHint => 'Il-pjan ipoġġih biss f’dawn is-sigħat.';

  @override
  String get whenAnyTime => 'Fi kwalunkwe ħin';

  @override
  String get whenMorning => 'Filgħodu';

  @override
  String get whenAfternoon => 'Wara nofsinhar';

  @override
  String get whenEvening => 'Filgħaxija';

  @override
  String get whenCustom => 'Sigħat speċifiċi';

  @override
  String get indicatorWhenTooShort =>
      'Dawn is-sigħat huma iqsar minn ripetizzjoni waħda.';

  @override
  String get indicatorPriority => 'Prijorità f’dan l-għan';

  @override
  String get indicatorPriorityHint =>
      'Jiġi qabel l-indikaturi l-oħra ta’ dan l-għan u juża l-ħin liberu tiegħu l-ewwel. L-għanijiet l-oħra ma jinbidlux.';

  @override
  String get settingsSameDay => 'L-istess jum kuljum';

  @override
  String get settingsSameDayHint =>
      'Il-pjanijiet il-ġodda jżommu kull indikatur fl-istess ħin bħall-aħħar jum simili tiegħek. Meta wieħed jintemm, ieħor mill-għan tiegħu jieħu postu.';

  @override
  String get settingsTheme => 'Dehra';

  @override
  String get settingsThemeDark => 'Skur';

  @override
  String get settingsThemeLight => 'Ċar';

  @override
  String get settingsContactHint =>
      'Xi ħaġa mhix taħdem, jew għandek idea? Naqra kull messaġġ.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Tippreferi l-email? Ikteb lil $email';
  }

  @override
  String get feedbackSendByEmail => 'Ibgħat bl-email minflok';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Ma nstabet l-ebda app tal-email. L-indirizz $email ġie kkupjat.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: rispons';

  @override
  String get goalTreeTitle => 'Siġra tal-għan';

  @override
  String get goalTreeOpen => 'Ara s-siġra tal-għan';

  @override
  String get goalTreeOpenHint => 'Fejn sejjer u x\'diġà ksibt';

  @override
  String get goalTreeStart => 'Bidu';

  @override
  String get goalTreeReached => 'Milħuq';

  @override
  String get goalTreeHere => 'Inti hawn';

  @override
  String get goalTreeAhead => 'Ġej';

  @override
  String get goalTreeLocked => 'Jiġi wara l-pass attwali';

  @override
  String goalTreeIndicator(String name) {
    return 'Indikatur: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done minn $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Fadal $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% tat-triq';
  }

  @override
  String get goalTreeHint =>
      'Kaxkar biex tiċċaqlaq, oqros biex tkabbar. Agħfas pass biex tarah.';

  @override
  String get goalTreeRecenter => 'Mur fejn inti';

  @override
  String get goalTreeShowAll => 'Ara s-siġra kollha';

  @override
  String get goalTreeNoPath =>
      'Xi indikaturi għad m\'għandhomx triq, għalhekk il-fergħa tagħhom turi biss l-indikatur.';

  @override
  String get goalTreeNoJoins =>
      'L-indikaturi tiegħek għadhom ma jingħaqdux, għalhekk kull għerq imur dritt għall-għan.';

  @override
  String get goalTreeGenerate => 'Oħloq triq';

  @override
  String get goalTreeGenerated => 'Triq maħluqa';

  @override
  String get goalTreeRegenerate => 'Erġa\' oħloq it-triq';

  @override
  String get goalTreeFixHint => 'Din il-parti taqbel miegħek?';

  @override
  String get goalTreeAlreadyDone => 'Diġà magħmul';

  @override
  String get goalTreeTooVague => 'Wisq vag, aqsmu';

  @override
  String get goalTreeNotForMe => 'Mhux għalija, mod ieħor';

  @override
  String get goalTreeUpdated => 'Siġra aġġornata';

  @override
  String get goalTreeRebuildTitle => 'Terġa\' taqsam il-għan?';

  @override
  String get goalTreeRebuildBody =>
      'L-IA terġa\' tagħmel is-siġra, bl-eħfef mod possibbli, u l-partijiet tagħha jieħdu post l-indikaturi ta\' dan il-għan. Il-progress irreġistrat jintilef.';

  @override
  String get planGoalsChanged =>
      'L-għanijiet tiegħek inbidlu minn meta sar dan il-pjan, għalhekk xi blokki huma għal passi li m\'għadhomx jeżistu.';

  @override
  String get planGoalsChangedRemake => 'Erġa\' agħmel il-pjan tal-lum';

  @override
  String indicatorBy(String date) {
    return 'sa $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Lura b\'$percent%';
  }
}
