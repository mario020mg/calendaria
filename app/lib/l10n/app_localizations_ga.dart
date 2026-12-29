// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Tharla earráid. Bain triail eile as.';

  @override
  String get offlineBadge =>
      'As líne · tá do chuid sonraí sábháilte ar an ngléas seo';

  @override
  String get activationRecovery => 'Lá téarnaimh';

  @override
  String get activationSoft => 'Luas réidh';

  @override
  String get activationNormal => 'Gnáthlá';

  @override
  String get activationIntense => 'Lá dian';

  @override
  String get activationSprint => 'Mód sprice';

  @override
  String get actionWork => 'Obair';

  @override
  String get actionMeeting => 'Cruinniú';

  @override
  String get actionExercise => 'Aclaíocht';

  @override
  String get actionMeal => 'Béile';

  @override
  String get actionLearning => 'Foghlaim';

  @override
  String get actionAdmin => 'Riarachán';

  @override
  String get actionCreative => 'Cruthaitheach';

  @override
  String get actionRest => 'Scíth';

  @override
  String get actionFree => 'Saor';

  @override
  String get actionCommute => 'Taisteal';

  @override
  String get actionPersonal => 'Pearsanta';

  @override
  String get slotMorning => 'An mhaidin ar fad';

  @override
  String get slotAfternoon => 'An tráthnóna ar fad';

  @override
  String get slotEvening => 'An oíche ar fad';

  @override
  String get slotAllDay => 'An lá ar fad';

  @override
  String get navToday => 'Inniu';

  @override
  String get navObjectives => 'Spriocanna';

  @override
  String get navEvents => 'Imeachtaí';

  @override
  String get navWeek => 'Seachtain';

  @override
  String get navSettings => 'Socruithe';

  @override
  String get discardChangesTitle => 'Athruithe a chaitheamh i dtraipisí?';

  @override
  String get discardChangesBody => 'Caillfear athruithe nár sábháladh.';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get discard => 'Caith uait';

  @override
  String get difficultyEasy => 'Éasca';

  @override
  String get difficultyModerate => 'Measartha';

  @override
  String get difficultyHard => 'Deacair';

  @override
  String get difficultyVeryHard => 'An-deacair';

  @override
  String get difficultyUnreachable => 'Dodhéanta';

  @override
  String get difficultyTitle => 'Deacracht';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tá $count táscaire thar a spriocdháta gan críochnú.',
      one: 'Tá $count táscaire thar a spriocdháta gan críochnú.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Níl aon am saor fágtha agat roimh $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Go dtí $date teastaíonn $pct% de d\'am saor uait: ní féidir é a chur isteach.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Go dtí $date úsáidfidh tú $pct% de d\'am saor.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imeacht roimh do spriocdhátaí',
      one: '$count imeacht roimh do spriocdhátaí',
      zero: 'Níl aon imeacht roimh do spriocdhátaí',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imeacht roimh do spriocdhátaí ($time curtha in áirithe)',
      one: '$count imeacht roimh do spriocdhátaí ($time curtha in áirithe)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Teastaíonn $time sa lá uait';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Tá $time saor agat sa lá tar éis do sceidil sheasta';
  }

  @override
  String perDay(Object amount) {
    return '$amount/lá';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/lá²';
  }

  @override
  String get ofGoal => 'den sprioc';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lá',
      one: '$count lá',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Luas dul chun cinn: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Luasghéarú dul chun cinn: $value';
  }

  @override
  String get requiredLabel => 'Riachtanach:';

  @override
  String get onTrack => 'Ar an sceideal';

  @override
  String get behind => 'Taobh thiar';

  @override
  String get breakdownTitle => 'Plean an lae inniu';

  @override
  String breakdownShort(Object time) {
    return '$time in easnamh · an rud is práinní ar dtús';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Teastaíonn $needed uait as $free saor';
  }

  @override
  String get breakdownStepTime => 'Am ar fáil';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: $time gníomhach ar a mhéad';
  }

  @override
  String get breakdownStepReps => 'Athráite an lae inniu';

  @override
  String get breakdownNothingDue => 'Faic le déanamh inniu';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining fágtha, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Am riachtanach';

  @override
  String breakdownTotal(Object time) {
    return 'Iomlán: $time';
  }

  @override
  String get breakdownStepEvents => 'Imeachtaí';

  @override
  String get breakdownNoEvents => 'Dada inniu';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time curtha in áirithe';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: gan fad, aimseoidh tú féin an t-am';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ullmhaigh $name (i gceann $count lá)',
      one: 'Ullmhaigh $name (i gceann $count lá)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Gníomhartha ar feitheamh: $name';
  }

  @override
  String get breakdownStepFixed => 'Sceideal seasta';

  @override
  String get breakdownNoFixed => 'Gan sceideal seasta';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'bhí sé le déanamh faoi $date';
  }

  @override
  String get breakdownDeadlineToday => 'le déanamh inniu';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'go dtí $date, $count lá',
      one: 'go dtí $date, $count lá',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Saor do tháscairí';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time imeachtaí';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time seasta';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Níl go leor ama: $time in easnamh, an rud is práinní ar dtús';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Oireann gach rud, $time fágtha';
  }

  @override
  String get blockMarkDone => 'Marcáil mar déanta';

  @override
  String get blockMoveLater => 'Bog níos déanaí';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Bog \"$label\" níos déanaí';
  }

  @override
  String get blockSkip => 'Scipeáil an bloc seo';

  @override
  String blockSkipRequest(Object label) {
    return 'Bain an bloc \"$label\" agus líon an bhearna';
  }

  @override
  String get templatesLoadError =>
      'Níorbh fhéidir na teimpléid seachtaine a lódáil. Bain triail eile as.';

  @override
  String get templatesTitle => 'Teimpléad seachtaine';

  @override
  String get templatesSubtitle => 'Do sheachtain thagartha';

  @override
  String get templatesNew => 'Teimpléad seachtaine nua';

  @override
  String get templatesEmpty => 'Níl aon teimpléad seachtaine ann.';

  @override
  String get templatesEmptyHint =>
      'Marcáil do thiomantais sheasta; ní bheidh an plean laethúil riamh ag forluí orthu.';

  @override
  String get objectivesLoadError =>
      'Níorbh fhéidir na spriocanna a lódáil. Bain triail eile as.';

  @override
  String get objectivesCreateWithAi => 'Cruthaigh le IS';

  @override
  String get objectivesNew => 'Sprioc nua';

  @override
  String get objectivesEmpty => 'Níl aon spriocanna fós.';

  @override
  String get objectivesEmptyHint =>
      'Socraigh sprioc intomhaiste le spriocdháta.';

  @override
  String get objectivesWriteSeveralWithAi => 'Scríobh roinnt le IS';

  @override
  String get planMonthly => 'Míosúil';

  @override
  String get planMonthlyPrice => '€4.99 / mí';

  @override
  String get planMonthlyDetail => 'Cealaigh am ar bith.';

  @override
  String get planYearly => 'Bliantúil';

  @override
  String get planYearlyPrice => '€39.99 / bliain';

  @override
  String get planYearlyDetail => 'Is ionann é agus €3.33 sa mhí.';

  @override
  String get planYearlyBadge => 'Sábháil 33%';

  @override
  String get planLifetime => 'Saolré';

  @override
  String get planLifetimePrice => '€99.99 uair amháin';

  @override
  String get planLifetimeDetail => 'Íocaíocht amháin, gan athnuachan.';

  @override
  String get premiumBenefit1 => 'Pleananna laethúla IS gan teorainn';

  @override
  String get premiumBenefit2 => 'Moltaí nuair a thiteann sprioc taobh thiar';

  @override
  String get premiumFreePromise =>
      'Fanfaidh gach pleanáil agus meabhrúchán saor in aisce go deo. Ní chlúdaíonn Premium ach IS óstáilte DuaStella.';

  @override
  String get premiumActivated =>
      'Premium gníomhachtaithe! Go raibh maith agat.';

  @override
  String get premiumNoPaymentYet =>
      'Níor aimsíodh aon íocaíocht fós. Má d\'íoc tú anois díreach, fan cúpla soicind.';

  @override
  String get premiumCheckFailed =>
      'Níorbh fhéidir an síntiús a sheiceáil. Seiceáil do nasc.';

  @override
  String get premiumCompleteInBrowser =>
      'Críochnaigh an íocaíocht sa bhrabhsálaí agus fill ar an aip chun é a ghníomhachtú.';

  @override
  String get premiumLinkCopied =>
      'Níorbh fhéidir an brabhsálaí a oscailt. Cóipeáladh an nasc íocaíochta chuig an ngearrthaisce.';

  @override
  String get premiumPaymentFailed =>
      'Níorbh fhéidir an íocaíocht a chríochnú. Bain triail eile as.';

  @override
  String get premiumPending =>
      'Tá Google Play ag fanacht leis an íocaíocht. Casfar Premium air a luaithe is a bheidh sí déanta.';

  @override
  String get premiumOtherAccount =>
      'Baineann an ceannach seo le cuntas DuaStella eile. Sínigh isteach leis an gcuntas sin chun é a úsáid.';

  @override
  String get premiumStoreUnavailable =>
      'Níl Google Play ar fáil ar an ngléas seo.';

  @override
  String get premiumManage => 'Bainistigh';

  @override
  String get premiumActive => 'Premium gníomhach';

  @override
  String get premiumThanks =>
      'Go raibh maith agat as tacú le Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plean $plan. Go raibh maith agat as tacú le Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Déan athráite laethúla de do spriocanna.';

  @override
  String get processing => 'Á phróiseáil…';

  @override
  String get continueLabel => 'Lean ar aghaidh';

  @override
  String get checking => 'Á sheiceáil…';

  @override
  String get premiumAlreadyPaid => 'D\'íoc mé cheana: seiceáil an síntiús';

  @override
  String get aiModelEmpty => 'Ní féidir leis an múnla a bheith folamh.';

  @override
  String get aiSavedMissingKey =>
      'Sábháladh na socruithe. Tá eochair API fós ag teastáil chun IS a úsáid.';

  @override
  String get settingsSaved => 'Sábháladh na socruithe';

  @override
  String get saveError => 'Níorbh fhéidir sábháil. Bain triail eile as.';

  @override
  String get settingsLoadError => 'Níorbh fhéidir na socruithe a lódáil.';

  @override
  String get retry => 'Bain triail eile as';

  @override
  String get aiProviderTitle => 'Soláthraí IS';

  @override
  String get saving => 'Á shábháil…';

  @override
  String get save => 'Sábháil';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Eochair API $provider';
  }

  @override
  String get aiModelLabel => 'Múnla';

  @override
  String get settingsWindowError =>
      'Caithfidh deireadh an lae a bheith tar éis a thosaigh.';

  @override
  String get settingsUsableHours => 'Uaireanta inúsáidte';

  @override
  String get settingsDefaultActivation => 'Gníomhachtú réamhshocraithe';

  @override
  String get settingsAdvanced => 'Ardroghanna';

  @override
  String get settingsContextSwitches => 'Athruithe comhthéacs';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Uasmhéid sa lá: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Maolán aistrithe: $minutes nóim';
  }

  @override
  String get settingsEnergy => 'Fuinneamh';

  @override
  String get settingsPeakStart => 'Tús na buaice';

  @override
  String get settingsPeakEnd => 'Deireadh na buaice';

  @override
  String get settingsValleyStart => 'Tús an ísle';

  @override
  String get settingsValleyEnd => 'Deireadh an ísle';

  @override
  String get active => 'Gníomhach';

  @override
  String get templateWhatTitle => 'Cad a dhéanfaidh tú?';

  @override
  String get templateWhatHint => 'm.sh. Staidéar don scrúdú';

  @override
  String get next => 'Ar aghaidh';

  @override
  String get category => 'Catagóir';

  @override
  String get back => 'Siar';

  @override
  String get templateWhenTitle => 'Cén t-am?';

  @override
  String get start => 'Tús';

  @override
  String get end => 'Deireadh';

  @override
  String get endAfterStart =>
      'Caithfidh an t-am críochnaithe a bheith tar éis an tús';

  @override
  String templateOverlaps(Object days) {
    return 'Forluíonn sé ar bhloc atá ann: $days';
  }

  @override
  String get templateRepeatOn => 'Athdhéan ar:';

  @override
  String get confirm => 'Deimhnigh';

  @override
  String get templateNameRequired =>
      'Tá ainm an teimpléid seachtaine riachtanach.';

  @override
  String get templateDeleteTitle => 'An tseachtain a scriosadh?';

  @override
  String templateDeleteBody(Object name) {
    return 'Scriosfar \"$name\" agus a bhloic go buan.';
  }

  @override
  String get delete => 'Scrios';

  @override
  String get templateDeleteError =>
      'Níorbh fhéidir an teimpléad seachtaine a scriosadh. Bain triail eile as.';

  @override
  String get templateNameHint => 'Ainm an teimpléid seachtaine…';

  @override
  String get templateDeleteTooltip => 'Scrios an teimpléad seachtaine';

  @override
  String get templateNoBlocks => 'Níl aon bhloc an lá seo';

  @override
  String get templateNoBlocksHint =>
      'Tapáil \"Bloc nua\" chun do thiomantais sheasta a chur leis.';

  @override
  String get templateDeleteBlock => 'Scrios an bloc';

  @override
  String get templateNewBlock => 'Bloc nua';

  @override
  String get eventsLoadError =>
      'Níorbh fhéidir na himeachtaí a lódáil. Bain triail eile as.';

  @override
  String get eventsSubtitle => 'Dátaí tábhachtacha na bliana';

  @override
  String get eventsNew => 'Imeacht nua';

  @override
  String get eventsEmpty => 'Níl aon imeachtaí bliantúla';

  @override
  String get eventsEmptyHint =>
      'Cuir breithlaethanta, cothrom lae\nagus dátaí athfhillteacha eile leis.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lá ullmhúcháin',
      one: '$count lá ullmhúcháin',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gníomh',
      one: '$count gníomh',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Gníomh leantach nua';

  @override
  String get description => 'Cur síos';

  @override
  String get eventPostActionHint => 'm.sh. Seol nóta buíochais';

  @override
  String get eventDeadlineHours => 'Spriocdháta (uaireanta)';

  @override
  String get enterNumberAboveZero => 'Cuir isteach uimhir níos mó ná 0';

  @override
  String get eventActionType => 'Cineál gnímh';

  @override
  String get add => 'Cuir leis';

  @override
  String get eventDelete => 'Scrios an t-imeacht';

  @override
  String deleteConfirmBody(Object name) {
    return '\"$name\" a scriosadh? Ní féidir é seo a chealú.';
  }

  @override
  String get remove => 'Scrios';

  @override
  String get deleteError => 'Níorbh fhéidir scriosadh. Bain triail eile as.';

  @override
  String get eventEdit => 'Cuir an t-imeacht in eagar';

  @override
  String get name => 'Ainm';

  @override
  String get eventNameHint => 'm.sh. Cruinniú bliantúil';

  @override
  String get requiredField => 'Riachtanach';

  @override
  String get eventDate => 'Dáta';

  @override
  String get eventAnnual => 'Gach bliain';

  @override
  String get eventOneOff => 'Uair amháin';

  @override
  String get eventsSearchNow => 'Cuardaigh imeachtaí anois';

  @override
  String eventsSearchDone(int count) {
    return 'Imeachtaí molta a aimsíodh: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Cuir cuspóir leis ar dtús chun imeachtaí gaolmhara a chuardach.';

  @override
  String get eventsSearchLimit =>
      'Tá teorainn na gcuardach imeachtaí sroichte agat. Bain triail eile as níos déanaí.';

  @override
  String get settingsEventLocation => 'Suíomh le haghaidh imeachtaí';

  @override
  String get settingsCity => 'Cathair';

  @override
  String get settingsCityHint => 'm.sh. Baile Átha Cliath';

  @override
  String get settingsOnlineOnly => 'Imeachtaí ar líne amháin';

  @override
  String get eventsSearchError =>
      'Níorbh fhéidir imeachtaí a chuardach. Bain triail eile as.';

  @override
  String get eventsSuggested => 'Molta';

  @override
  String get eventsSuggestedAdd => 'Cuir leis';

  @override
  String get eventsSuggestedAdded => 'Cuireadh an imeacht le d\'imeachtaí';

  @override
  String get eventsSuggestedAddError =>
      'Níorbh fhéidir an imeacht a chur leis.';

  @override
  String get eventsSuggestedOpenLink => 'Oscail an nasc';

  @override
  String get eventsSuggestedOpenError => 'Níorbh fhéidir an nasc a oscailt.';

  @override
  String get eventSlot => 'Cuid den lá';

  @override
  String get eventSlotHelper =>
      'Cuireann sé bac ar an gcuid sin den lá sa phlean.';

  @override
  String get eventNoSlot => 'Gan chuid den lá';

  @override
  String get duration => 'Fad';

  @override
  String get eventDurationHelper =>
      'Cuirtear an t-am sin in áirithe i bplean an lae. Gan fad: aimseoidh tú féin an t-am.';

  @override
  String get noDuration => 'Gan fad';

  @override
  String get eventDurationCustom => 'Saincheaptha…';

  @override
  String get durationHoursLabel => 'Uaireanta';

  @override
  String get durationMinutesLabel => 'Nóiméid';

  @override
  String get eventDurationInvalid => 'Cuir isteach fad idir 1 nóim agus 24 u';

  @override
  String get eventPrepDaysLabel => 'Laethanta ullmhúcháin';

  @override
  String get enterNumberAtLeastZero => 'Cuir isteach uimhir ≥ 0';

  @override
  String get moreOptions => 'Tuilleadh roghanna';

  @override
  String get goalColor => 'Dath an sprioc';

  @override
  String get eventMinActivation => 'Leibhéal íosta gníomhachtaithe';

  @override
  String get eventNoMinimum => 'Gan íosmhéid';

  @override
  String get notes => 'Nótaí';

  @override
  String get eventPostActions => 'Gníomhartha leantacha';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours u ina dhiaidh';
  }

  @override
  String get eventDeletePostAction => 'Scrios an gníomh leantach';

  @override
  String get eventAddPostAction => 'Cuir gníomh leantach leis';

  @override
  String get upcomingLoadError =>
      'Níorbh fhéidir na míonna atá romhainn a lódáil. Bain triail eile as.';

  @override
  String get upcomingTitle => 'Na míonna atá romhainn';

  @override
  String get upcomingLegendEvent => 'Imeacht';

  @override
  String get upcomingLegendPlan => 'Plean sábháilte';

  @override
  String get upcomingLegendFinish => 'Táscaire curtha i gcrích';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Críochnaíonn sé a athráite ar $date';
  }

  @override
  String get upcomingNoEvents => 'Níl aon imeachtaí an mhí seo';

  @override
  String get builderNoneFound =>
      'Níor aimsigh mé aon spriocanna sa téacs. Inis beagán níos mó faoi gach ceann.';

  @override
  String get builderIntro =>
      'Scríobh do spriocanna mar a thagann siad chugat: ceann in aghaidh na líne nó iad go léir le chéile. Cruthaíonn an IS gach ceann lena tháscairí.';

  @override
  String get builderHint =>
      '5 kg a chailleadh roimh an samhradh\n12 leabhar a léamh i mbliana\nSnámh tosaigh a fhoghlaim';

  @override
  String get builderCreating => 'Á chruthú…';

  @override
  String get builderCreate => 'Cruthaigh spriocanna';

  @override
  String get builderReviewIntro =>
      'Bain na cinn nach dteastaíonn uait. Is féidir gach ceann a chur in eagar níos déanaí.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cruthaigh $count sprioc',
      one: 'Cruthaigh $count sprioc',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Scríobh arís';

  @override
  String get builderRemove => 'Bain an sprioc';

  @override
  String untilDate(Object date) {
    return 'go dtí $date';
  }

  @override
  String get stepByStep => 'Céim ar chéim';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Spriocdháta caite — tá $amount de \"$name\" fós ag teastáil uait.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Teastaíonn $amount/lá ar \"$name\" uait le bheith in am.';
  }

  @override
  String get reloadError => 'Níorbh fhéidir athlódáil. Bain triail eile as.';

  @override
  String get valueLogged => 'Luach logáilte';

  @override
  String get invalidNumber => 'Uimhir neamhbhailí';

  @override
  String get indicatorUpdated => 'Táscaire nuashonraithe';

  @override
  String get objectiveDelete => 'Scrios an sprioc';

  @override
  String objectiveDeleteBody(Object name) {
    return '\"$name\", a tháscairí agus a stair ar fad a scriosadh?';
  }

  @override
  String get objectiveEdit => 'Cuir an sprioc in eagar';

  @override
  String get logProgress => 'Logáil dul chun cinn';

  @override
  String get value => 'Luach';

  @override
  String get enterValue => 'Cuir isteach luach';

  @override
  String get noteOptional => 'Nóta (roghnach)';

  @override
  String get indicators => 'Táscairí';

  @override
  String stepNumber(Object number) {
    return 'Céim $number';
  }

  @override
  String get currentLabel => 'Faoi láthair:';

  @override
  String get history => 'Stair';

  @override
  String get noEntriesYet => 'Níl aon iontráil fós';

  @override
  String get currentValue => 'Luach reatha';

  @override
  String afterStep(Object name) {
    return 'Tar éis: $name';
  }

  @override
  String get completed => 'Críochnaithe';

  @override
  String get currentStep => 'Céim reatha';

  @override
  String otherwiseDelays(Object name) {
    return 'Seachas sin cuirfidh sé moill ar \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Ní féidir spriocdháta an táscaire a bheith tar éis spriocdháta na sprice';

  @override
  String get addAtLeastOneIndicator =>
      'Cuir táscaire amháin ar a laghad leis chun an sprioc a shábháil';

  @override
  String get duplicateIndicatorNames =>
      'Tá an t-ainm céanna ar roinnt táscairí';

  @override
  String get fillBeforeGenerating =>
      'Líon isteach ainm, aonad agus sprioc sula ngineann tú.';

  @override
  String get goalMustBeNumber =>
      'Caithfidh an sprioc a bheith ina huimhir bhailí.';

  @override
  String get replaceIndicatorsTitle => 'Na táscairí a athsholáthar?';

  @override
  String get replaceIndicatorsBody =>
      'Cuirfear na táscairí a mholann an IS in ionad na dtáscairí reatha.';

  @override
  String get replace => 'Athsholáthair';

  @override
  String get theGoal => 'An sprioc';

  @override
  String get objectiveNameHint => 'Matáin bhoilg, €50k, Páirtí…';

  @override
  String get objectiveDescriptionHint =>
      'Cad a athraíonn an sprioc seo i do shaol?';

  @override
  String get unit => 'Aonad';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Sprioc';

  @override
  String get mustBeAboveZero => 'Caithfidh sé a bheith níos mó ná 0';

  @override
  String get deadline => 'Spriocdháta';

  @override
  String get initialValue => 'Luach tosaigh';

  @override
  String get initialValueHint => 'Roghnach — logáil an pointe tosaigh anois.';

  @override
  String get ai => 'IS';

  @override
  String get indicatorsHint =>
      'Gníomhartha a fhágann gur dosheachanta do sprioc a bhaint amach.';

  @override
  String get noIndicatorsWarning =>
      'Gan táscairí — ní bheidh a fhios ag an bplean cad atá le sceidealú.';

  @override
  String get stepByStepHint =>
      'Ceann i ndiaidh a chéile, san ord seo: tosaíonn an chéad cheann eile nuair a chríochnaíonn an ceann roimhe.';

  @override
  String get saveChanges => 'Sábháil athruithe';

  @override
  String get createGoal => 'Cruthaigh sprioc';

  @override
  String indicatorNumber(Object number) {
    return 'Táscaire $number';
  }

  @override
  String get moveStepUp => 'Bog an chéim suas';

  @override
  String get moveStepDown => 'Bog an chéim síos';

  @override
  String get deleteIndicator => 'Scrios an táscaire';

  @override
  String get indicatorNameHint => '10,000 fadhb fichille';

  @override
  String get actionDescription => 'Cur síos ar an ngníomh';

  @override
  String get actionDescriptionHint => 'Réitigh fadhbanna tactaicí ar Lichess';

  @override
  String get indicatorUnitHint => 'fadhbanna, leabhair…';

  @override
  String get total => 'Iomlán';

  @override
  String get invalid => 'Neamhbhailí';

  @override
  String get current => 'Reatha';

  @override
  String get minutesPerUnit => 'Nóiméid in aghaidh an aonaid';

  @override
  String get minutesPerUnitHint => 'm.sh. 3 nóim in aghaidh na faidhbe';

  @override
  String get indicatorDeadline => 'Spriocdháta an táscaire';

  @override
  String get oncePerDay => 'Uair sa lá';

  @override
  String get oncePerDayHint =>
      'Athrá amháin sa lá ar a mhéad, do nósanna laethúla mar 2 l uisce a ól';

  @override
  String get onboardingSkip => 'Scipeáil';

  @override
  String get onboardingNext => 'Ar aghaidh';

  @override
  String get onboardingWelcomeTitle => 'Fáilte go Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Taispeáin an réamhrá';

  @override
  String get accountTitle => 'Cuntas';

  @override
  String get accountSignedOut =>
      'Roghnach. Riachtanach do Premium, ionas go n-oibreoidh sé ar do ghléasanna go léir.';

  @override
  String get accountSignIn => 'Sínigh isteach';

  @override
  String get accountSignOut => 'Sínigh amach';

  @override
  String get accountDelete => 'Scrios an cuntas';

  @override
  String get accountDeleteConfirm =>
      'An bhfuil fonn ort do chuntas a scriosadh? Cuirfear síntiús gníomhach Premium ar ceal agus bainfear do chuntas den fhreastalaí. Fanann do phleananna ar an ngléas seo.';

  @override
  String get accountDeleted => 'Cuntas scriosta.';

  @override
  String get accountDeleteError =>
      'Níorbh fhéidir an cuntas a scriosadh. Bain triail eile as.';

  @override
  String accountSignedInAs(Object email) {
    return 'Sínithe isteach mar $email';
  }

  @override
  String get signInIntro =>
      'Sínigh isteach le do ríomhphost agus do phasfhocal. Nua anseo? Roghnaigh pasfhocal 8 gcarachtar ar a laghad agus cruthaigh do chuntas.';

  @override
  String get signInEmail => 'Ríomhphost';

  @override
  String get signInSendCode => 'Seol cód';

  @override
  String signInCodeSent(Object email) {
    return 'Sheolamar cód 6 dhigit chuig $email. Cuir isteach thíos é.';
  }

  @override
  String get signInCode => 'Cód 6 dhigit';

  @override
  String get signInResend => 'Seol cód nua';

  @override
  String get signInChangeEmail => 'Úsáid ríomhphost eile';

  @override
  String get signInErrorEmail => 'Cuir isteach ríomhphost bailí.';

  @override
  String get signInErrorCode => 'Tá an cód mícheart nó imithe in éag.';

  @override
  String get signInErrorTooSoon => 'Fan nóiméad sula n-iarrann tú cód eile.';

  @override
  String get signInErrorTooMany =>
      'An iomarca iarrachtaí. Iarr cód nua ar ball.';

  @override
  String get signInErrorUnavailable =>
      'Níl síniú isteach ar fáil faoi láthair. Bain triail as níos déanaí.';

  @override
  String get signInErrorNetwork =>
      'Níorbh fhéidir teagmháil a dhéanamh leis an bhfreastalaí. Seiceáil do cheangal.';

  @override
  String get signInPassword => 'Pasfhocal';

  @override
  String get signInCreateAccount => 'Cruthaigh cuntas';

  @override
  String get signInUseCode => 'Seol cód chugam ar ríomhphost ina ionad';

  @override
  String get signInErrorPassword => 'Ríomhphost nó pasfhocal mícheart.';

  @override
  String get signInErrorPasswordLength =>
      'Caithfidh 8 gcarachtar ar a laghad a bheith sa phasfhocal.';

  @override
  String get signInErrorExists =>
      'Tá cuntas ann cheana leis an ríomhphost seo. Sínigh isteach lena phasfhocal.';

  @override
  String get premiumSignInNeeded =>
      'Sínigh isteach chun Premium a úsáid: fanann sé le do chuntas, ar do ghléasanna go léir.';

  @override
  String get onboardingWelcomeText =>
      'Eagraíonn DuaStella do lá bunaithe ar do chuspóirí, do dhátaí, do ghnáthamh agus do fhuinneamh. Úsáideann sé IS chun do phleananna a chruthú.';

  @override
  String get howtoWelcomeText =>
      'Seo conas é a úsáid, i 3 chéim thapa: scríobh do spriocanna, cuir isteach do sheachtain sheasta agus cuir imeachtaí na bliana leis. Ansin pleanálann an aip gach lá duit.';

  @override
  String get howtoObjectivesTitle => '1. Scríobh do spriocanna';

  @override
  String howtoObjectivesText(Object tab) {
    return 'In “$tab” scríobhann tú cad ba mhaith leat a bhaint amach agus faoi cén uair, mar shampla “12 leabhar a léamh roimh mhí na Nollag”. Oibríonn an aip amach an méid le déanamh gach lá.';
  }

  @override
  String get howtoWeekTitle => '2. Cuir isteach do sheachtain sheasta';

  @override
  String howtoWeekText(Object tab) {
    return 'In “$tab” cuireann tú isteach do sheachtain sheasta: obair, ranganna, giomnáisiam, teaghlach… Cloíonn gach plean laethúil leis na huaireanta sin.';
  }

  @override
  String get howtoEventsTitle => '3. Cuir imeachtaí na bliana leis';

  @override
  String howtoEventsText(Object tab) {
    return 'In “$tab” cuireann tú breithlaethanta, scrúduithe nó athnuachan leis. Ullmhaíonn an aip roimh ré thú agus meabhraíonn sí duit cad a thagann ina dhiaidh.';
  }

  @override
  String get howtoTodayTitle => 'Do phlean, gach lá';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'In “$tab” faigheann tú plean an lae: tapáil “$button”, marcáil gach bloc críochnaithe agus athraigh é nuair a athraíonn na pleananna.';
  }

  @override
  String get howtoNotifTitle => 'Meabhrúcháin';

  @override
  String get howtoNotifText =>
      'Ceadaigh fógraí agus inseoidh an aip duit nuair a thosaíonn gach bloc de do phlean.';

  @override
  String get howtoNotifAllow => 'Ceadaigh fógraí';

  @override
  String get howtoNotifAllowed => 'Fógraí ceadaithe.';

  @override
  String get howtoNotifLater =>
      'Is féidir leat meabhrúcháin a chasadh air níos déanaí sna Socruithe.';

  @override
  String get howtoAccountTitle => 'Do chuntas (roghnach)';

  @override
  String get howtoAccountText =>
      'Is féidir leat an aip a úsáid gan chuntas. Le haghaidh Premium (pleananna le hintleacht shaorga agus imeachtaí fíora do do spriocanna), cruthaigh cuntas saor in aisce le Google nó le do ríomhphost.';

  @override
  String get howtoStartSetup => 'Tosaigh an socrú';

  @override
  String guideStepOf(int n, int total) {
    return 'Céim $n as $total';
  }

  @override
  String get guideObjectivesTitle => 'Scríobh do spriocanna anseo';

  @override
  String get guideObjectivesText =>
      'Tapáil + ag an mbarr agus scríobh cad ba mhaith leat a bhaint amach agus faoi cén uair.';

  @override
  String get guideEventsTitle => 'Cuir imeachtaí na bliana anseo';

  @override
  String get guideEventsText =>
      'Tapáil + ag an mbarr agus cuir breithlaethanta, scrúduithe nó athnuachan leis.';

  @override
  String get guideTodayStepTitle => 'Cruthaigh do lá';

  @override
  String guideTodayStepText(String button) {
    return 'Tapáil “$button” agus déanfaidh an aip plean an lae inniu as gach a bhfuil socraithe agat.';
  }

  @override
  String get guideTodayTitle => 'Gach rud réidh!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Seo “$tab”: tapáil “$button” chun plean an lae inniu a fháil. Gheobhaidh tú meabhrúchán nuair a thosaíonn gach rud.';
  }

  @override
  String get guideWaiting =>
      'Cuir ceann amháin ar a laghad leis chun leanúint ar aghaidh.';

  @override
  String get guideSkipStep => 'Scipeáil';

  @override
  String get guideDone => 'Déanta';

  @override
  String get guideExit => 'Dún an treoir';

  @override
  String get settingsWakeTime => 'Am múscailte';

  @override
  String get settingsBedTime => 'Am codlata';

  @override
  String get settingsPlanFrom => 'Pleanáil ó';

  @override
  String get settingsPlanUntil => 'Pleanáil go dtí';

  @override
  String get settingsWindowOutsideDay =>
      'Caithfidh na huaireanta inphleanáilte a bheith idir am múscailte agus am codlata.';

  @override
  String get guideObjectivesWaiting =>
      'Cuir sprioc le spriocdháta agus méadrach leis chun leanúint ar aghaidh.';

  @override
  String get settingsNotifications => 'Meabhrúcháin';

  @override
  String get settingsNotificationsHint =>
      'Fógra nuair a thosaíonn gach bloc de do phlean.';

  @override
  String get settingsCalendarSync => 'Sioncrónú féilire';

  @override
  String get settingsCalendarSyncHint =>
      'As de réir réamhshocraithe. Úsáideann sé féilirí Google, Apple nó Outlook ar an bhfón seo.';

  @override
  String get settingsCalendarRead => 'Léigh mo chuid féilirí';

  @override
  String get settingsCalendarReadHint =>
      'Ní bhíonn do phlean riamh thar do chruinnithe.';

  @override
  String get settingsCalendarWrite =>
      'Scríobh an plean chuig féilire DuaStella';

  @override
  String get settingsCalendarCleanupTitle =>
      'An féilire DuaStella a scriosadh?';

  @override
  String get settingsCalendarCleanupBody =>
      'Ní scríobhtar an plean ann a thuilleadh. An féilire DuaStella agus a imeachtaí a scriosadh ón bhfón seo? Ní athraítear do chuid féilirí eile.';

  @override
  String get settingsCalendarCleanupKeep => 'Coinnigh é';

  @override
  String get settingsCalendarWriteHint =>
      'Ní athraítear do chuid féilirí eile riamh.';

  @override
  String get settingsCalendarPick => 'Féilirí le seiceáil';

  @override
  String get settingsCalendarNoAccess =>
      'Níl rochtain ar do chuid féilirí. Tapáil chun é a cheadú.';

  @override
  String get todayExternalEventLabel => 'Imeacht féilire';

  @override
  String get blockEventLabel => 'Imeacht';

  @override
  String get todayExternalEventBusy => 'Gafa';

  @override
  String get settingsCoachMode => 'Cóitseálaí séimh';

  @override
  String get settingsCoachModeHint =>
      'Nuair is deacair tosú: rabhadh 5 nóiméad roimh gach bloc agus \"Fós ag obair air?\" nuair a chríochnaíonn sé.';

  @override
  String get syncKeyTitle => 'Criptiú an tsioncronaithe';

  @override
  String get syncKeySignedOut =>
      'Sínigh isteach chun sioncronú criptithe ó cheann ceann a shocrú idir do ghléasanna.';

  @override
  String get syncKeyNone =>
      'Criptítear do shonraí ar an ngléas seo sula sioncrónaítear iad, le heochair nach bhfuil ach ag do ghléasanna. Cruthaigh an eochair ar do chéad ghléas, ansin cuir an eochair chéanna isteach ar na cinn eile.';

  @override
  String get syncKeyCreate => 'Cruthaigh eochair';

  @override
  String get syncKeyEnter => 'Tá eochair agam cheana';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Eochair socraithe ar an ngléas seo · méarlorg $fingerprint. Taispeánann gach gléas leis an eochair chéanna an méarlorg céanna.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Níorbh fhéidir leis an ngléas seo an eochair a stóráil go slán. Cuir isteach arís í tar éis duit an aip a atosú.';

  @override
  String get syncKeyOffline =>
      'As líne. Fanann an eochair ar an ngléas seo agus úsáidtear í nuair a bheidh tú ar líne arís.';

  @override
  String get syncKeyRemove => 'Bain an eochair den ghléas seo';

  @override
  String get syncKeyRemoveConfirm =>
      'Stopann an sioncronú ar an ngléas seo go dtí go gcuireann tú an eochair isteach arís. Ní scriostar do shonraí anseo.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Seo é do chód athshlánaithe. Scríobh síos é nó coinnigh i mbainisteoir pasfhocal é: beidh sé de dhíth ort ar do ghléasanna eile, agus ní féidir le haon duine, fiú muidne, é a aisghabháil. Is féidir leat do phasfhrása féin de $count carachtar ar a laghad a chur ina áit.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Cuir isteach an cód athshlánaithe nó an pasfhrása a chruthaigh tú ar do chéad ghléas.';

  @override
  String get syncKeyField => 'Cód athshlánaithe nó pasfhrása';

  @override
  String get syncKeyCopy => 'Cóipeáil';

  @override
  String get syncKeyCopied => 'Cóipeáilte';

  @override
  String get syncKeySavedCheck => 'Shábháil mé é in áit shábháilte';

  @override
  String syncKeyTooShort(Object count) {
    return 'Úsáid $count carachtar ar a laghad.';
  }

  @override
  String get syncKeyDeriving => 'Ag cruthú na heochrach…';

  @override
  String get syncKeyError =>
      'Níorbh fhéidir an eochair a chruthú. Bain triail eile as.';

  @override
  String get syncTitle => 'Sioncronú';

  @override
  String get syncSwitchHint =>
      'Criptigh do phleananna, do chuspóirí, d’imeachtaí agus do shocruithe ar an ngléas seo agus sioncronaigh iad le do ghléasanna eile.';

  @override
  String get syncNever => 'Gan sioncronú fós';

  @override
  String syncLastSync(Object time) {
    return 'Sioncronaithe go deireanach: $time';
  }

  @override
  String get syncSyncing => 'Á shioncronú…';

  @override
  String get syncNow => 'Sioncronaigh anois';

  @override
  String syncPending(Object count) {
    return 'Athruithe ag fanacht le seoladh: $count';
  }

  @override
  String get syncSignedOut =>
      'Sínigh isteach chun sioncronú idir do ghléasanna.';

  @override
  String get syncNeedsKey =>
      'Socraigh an eochair sioncronaithe thíos chun tosú.';

  @override
  String get syncOffline =>
      'As líne. Tá d’athruithe sábháilte ar an ngléas seo agus seolfar iad nuair a bheidh tú ar líne arís.';

  @override
  String syncWrongKey(Object count) {
    return 'Athruithe ó ghléas eile nárbh fhéidir a dhíchriptiú: $count. Seiceáil go dtaispeánann gach gléas an méarlorg eochrach céanna.';
  }

  @override
  String get syncStorageFull => 'Tá stóras sioncronaithe do chuntais lán.';

  @override
  String get syncServerError =>
      'Theip ar an sioncronú. Déanfar iarracht arís go luath.';

  @override
  String get privacyHeadline => 'Is leatsa do shonraí';

  @override
  String get privacyOfflineTitle => 'Oibríonn sé as líne';

  @override
  String get privacyOfflineText =>
      'Ritheann an aip ar fad ar do ghléas. Pleanáil do lá, cuir spriocanna in eagar agus faigh meabhrúcháin gan cheangal; sioncronaítear athruithe nuair a bhíonn tú ar líne arís.';

  @override
  String get privacySyncTitle => 'Sioncronaíonn sé go príobháideach';

  @override
  String get privacySyncText =>
      'Roinneann do ghuthán, do ríomhaire agus do bhrabhsálaí na pleananna céanna, criptithe ó cheann ceann le heochair nach bhfuil ach ag do ghléasanna. Stórálann ár bhfreastalaí sonraí nach féidir leis a léamh.';

  @override
  String get privacyKeyTitle => 'Ní fhágann d’eochair IS do ghléas riamh';

  @override
  String get privacyKeyText =>
      'Úsáid d’eochair IS féin: fanann sí i stóras slán do ghléis agus ní théann sí ach chuig do sholáthraí IS, ní chuig ár bhfreastalaí ná isteach sa sioncronú.';

  @override
  String get signInTitle => 'Sínigh isteach nó cruthaigh cuntas';

  @override
  String get signInAccountIntro =>
      'Is ionann cuntas a chruthú agus síniú isteach: an chéad uair, cruthaítear do chuntas. Fanann do phleananna ar an bhfón seo.';

  @override
  String get signInWithGoogle => 'Lean ar aghaidh le Google';

  @override
  String get signInOr => 'nó';

  @override
  String get signInWithEmail => 'Lean ar aghaidh le ríomhphost';

  @override
  String get notifChannelName => 'Meabhrúcháin an phlean';

  @override
  String get notifChannelDescription =>
      'Fógra nuair a thosaíonn gach bloc de do phlean laethúil.';

  @override
  String get notifDefaultTitle => 'Am don chéad bhloc eile';

  @override
  String notifBody(Object start, Object end) {
    return 'Anois: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Ag tosú i gceann 5 nóim: $task';
  }

  @override
  String get notifStillOnItTitle => 'Fós air?';

  @override
  String get notifActionDone => 'Déanta';

  @override
  String get notifActionMoveLater => 'Bog níos déanaí';

  @override
  String get progressAndDate => 'Dul chun cinn agus dáta';

  @override
  String get planLoadError =>
      'Níorbh fhéidir an plean a lódáil. Bain triail eile as.';

  @override
  String get pickDay => 'Roghnaigh lá';

  @override
  String get blockStateSaveError =>
      'Níorbh fhéidir staid an bhloic a shábháil. Bain triail eile as.';

  @override
  String get indicatorProgressSaveError =>
      'Níorbh fhéidir dul chun cinn an táscaire a shábháil. Bain triail eile as.';

  @override
  String get dataLoadError =>
      'Níorbh fhéidir na sonraí a lódáil. Bain triail eile as.';

  @override
  String get generatePlanToday => 'Gin plean an lae inniu';

  @override
  String generatePlanForDate(Object date) {
    return 'Gin plean do $date';
  }

  @override
  String get activationLevel => 'Leibhéal gníomhachtaithe';

  @override
  String get noWeekTemplate => 'Gan teimpléad seachtaine';

  @override
  String get restrictionsToday => 'Srianta an lae inniu (roghnach)';

  @override
  String restrictionsForDate(Object date) {
    return 'Srianta do $date (roghnach)';
  }

  @override
  String get restrictionsHint =>
      'M.sh.: Gan cruinnithe roimh 10… (léann an IS é)';

  @override
  String get generatePlan => 'Gin plean';

  @override
  String get startOverTitle => 'Tosú as an nua?';

  @override
  String get startOverBody => 'Cuirfear plean nua in ionad an phlean reatha.';

  @override
  String get previousDay => 'An lá roimhe';

  @override
  String get nextDay => 'An lá dár gcionn';

  @override
  String get noPlanToday => 'Níl aon phlean don lá inniu';

  @override
  String noPlanForDate(Object date) {
    return 'Níl aon phlean do $date';
  }

  @override
  String get noPlanHint => 'Gin plean pearsantaithe\nchun do lá a thosú.';

  @override
  String get generating => 'Á ghiniúint…';

  @override
  String get generateMyPlanToday => 'Gin mo phlean don lá inniu';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Gin mo phlean do $date';
  }

  @override
  String timeRemaining(Object time) {
    return '$time den phlean fágtha';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done as $total bloc',
      one: '$done as $total bloc',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Ní oireann sé inniu';

  @override
  String get addError => 'Níorbh fhéidir é a chur leis. Bain triail eile as.';

  @override
  String get onlyTodayBlocks => 'Ní féidir ach bloic an lae inniu a thiceáil.';

  @override
  String get howThisScheduleWasMade => 'Conas a rinneadh an sceideal seo';

  @override
  String get adjusting => 'Á choigeartú…';

  @override
  String get adjustPlan => 'Coigeartaigh an plean';

  @override
  String get adjustHint =>
      'M.sh.: Bog an aclaíocht go dtí an tráthnóna, cuir néal codlata leis…';

  @override
  String get applyAdjustment => 'Cuir an coigeartú i bhfeidhm';

  @override
  String get startOver => 'Tosaigh as an nua';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Bhí bloc ag forluí ar an tiomantas seasta (\"$description\", $time) agus baineadh é.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Bhog, ghiorraigh nó bhain an IS tiomantas seasta (\"$description\", $time); athchóiríodh é go huathoibríoch.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Tá do sceideal lán inniu: aimsigh am do \"$name\" ($minutes nóim).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baineadh $count bloc nach raibh ina dtáscairí agat.',
      one: 'Baineadh $count bloc nach raibh ar cheann de do tháscairí.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Níl aon eochair API socraithe do $provider. Cuir leis í sna Socruithe chun pleananna a ghiniúint le IS.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Thug an IS freagra i bhformáid nach rabhthas ag súil léi. Bain triail eile as.';

  @override
  String errorAiService(Object code) {
    return 'Thug an tseirbhís IS earráid (cód $code). Bain triail eile as i gceann cúpla nóiméad.';
  }

  @override
  String get errorAiUnreadable =>
      'Thug an IS freagra nárbh fhéidir a thuiscint. Bain triail eile as.';

  @override
  String get errorAiTimeout =>
      'Thóg an t-iarratas IS rófhada. Bain triail eile as.';

  @override
  String get errorAiConnection =>
      'Níorbh fhéidir ceangal leis an tseirbhís IS. Seiceáil do nasc idirlín agus bain triail eile as.';

  @override
  String get errorUnexpected =>
      'Tharla earráid gan choinne. Bain triail eile as.';

  @override
  String warnActivationRaised(Object level) {
    return 'Ardaíodh an leibhéal gníomhachtaithe go \"$level\" mar gheall ar imeacht atá le teacht.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Teastaíonn $needed nóim ó na táscairí inniu ach níl ach $available nóim ar fáil; $missing nóim in easnamh.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Athruithe comhthéacs: $count (uasmhéid $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Am gníomhach ($active nóim) faoi bhun an íosmhéid ($min nóim).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Am gníomhach ($active nóim) os cionn an uasmhéid ($max nóim).';
  }

  @override
  String get localPlanReasoning =>
      'Sceideal a rinneadh san aip, gan IS: ar dtús do thiomantais sheasta agus imeachtaí; ansin gach sprioc i mbloc leanúnach amháin, an ceann is mó taobh thiar ar dtús';

  @override
  String localPlanPeak(Object time) {
    return ', obair mheabhrach i mbuaic d\'fhuinnimh ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' agus aclaíocht in ísle d\'fhuinnimh ($time)';
  }

  @override
  String get templateAiButton => 'Scríobh mo sceideal';

  @override
  String get templateAiTitle => 'Déan cur síos ar do sceideal seasta';

  @override
  String get templateAiHint =>
      'M.sh.: Obair 8:00–17:00 Luan go hAoine, giomnáisiam Dé Máirt agus Déardaoin 19:00–20:30';

  @override
  String get templateAiCreate => 'Cruthaigh bloic';

  @override
  String templateAiAdded(int count) {
    return 'Bloic curtha leis: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Níor cuireadh leis toisc go bhforluíonn siad: $count';
  }

  @override
  String get templateAiNone =>
      'Níor aimsíodh sceideal. Bain triail as le laethanta agus amanna.';

  @override
  String get templateAiOrImage =>
      'Nó cuir grianghraf nó gabháil scáileáin de do sceideal leis.';

  @override
  String get templateAiGallery => 'Gailearaí';

  @override
  String get templateAiCamera => 'Ceamara';

  @override
  String get templateAiImageAdded => 'Íomhá curtha leis';

  @override
  String get templateAiImageRemove => 'Bain an íomhá';

  @override
  String get eventsSearchPremiumOnly =>
      'Teastaíonn Premium uait chun an ghné seo a úsáid. Aimsíonn Premium imeachtaí fíora in aice leat a bhaineann le do spriocanna.';

  @override
  String get eventsSearchSeePremium => 'Féach ar Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Imeachtaí do do spriocanna';

  @override
  String get eventsPremiumTeaserText =>
      'Le Premium, faigheann tú eolas ar na himeachtaí fíora go léir a bhaineann le do spriocanna (comórtais, malartuithe teanga, rásaí…) in aice leat nó ar líne, lena ndáta agus a nasc, agus cuireann tú le do phlean iad le tapáil amháin.';

  @override
  String get aiChoiceTitle => 'Cén IS ba mhaith leat a úsáid?';

  @override
  String get aiChoiceText =>
      'Is féidir leat é a athrú am ar bith i Socruithe → IS.';

  @override
  String get aiModeDuaStella => 'IS DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Níl aon rud le socrú: ritheann an IS ar ár bhfreastalaí. Teastaíonn cuntas agus Premium.';

  @override
  String get aiModeOwnKey => 'Mo eochair féin';

  @override
  String get aiModeOwnKeyText =>
      'Greamaigh d\'eochair Anthropic nó OpenAI. Íocann tusa as, agus ní stóráiltear í ach ar an bhfón seo.';

  @override
  String get aiModeLater => 'Níos déanaí';

  @override
  String get aiModeLaterText =>
      'Oibríonn an aip gan IS, le pleananna déanta de réir rialacha. Is féidir é a athrú i Socruithe → IS.';

  @override
  String get aiKeyCheck => 'Seiceáil agus sábháil';

  @override
  String get aiKeyChecking => 'Á sheiceáil…';

  @override
  String get aiKeyValid => 'Oibríonn an eochair agus tá sí sábháilte';

  @override
  String get aiKeyInvalid =>
      'Ní oibríonn an eochair sin. Seiceáil í agus bain triail eile as.';

  @override
  String get errorAiOff =>
      'Níl aon IS roghnaithe. Roghnaigh ceann i Socruithe → IS chun é seo a úsáid.';

  @override
  String get errorAiNeedsAccount =>
      'Teastaíonn cuntas ó IS DuaStella. Sínigh isteach ó Socruithe.';

  @override
  String get errorAiNeedsPremium =>
      'Is cuid de Premium é IS DuaStella. Faigh Premium nó úsáid d\'eochair féin i Socruithe → IS.';

  @override
  String get notNow => 'Ní anois';

  @override
  String get planFree => 'Saor in aisce';

  @override
  String get planFreeDetail =>
      'Spriocanna, gnáthaimh, dátaí na bliana, pleananna laethúla agus meabhrúcháin, saor in aisce go deo. Pleananna de réir rialacha nó le d\'eochair féin.';

  @override
  String get onboardingAccountRequiredTitle => 'Do chuntas';

  @override
  String get onboardingAccountRequiredText =>
      'Ritheann IS DuaStella ar ár bhfreastalaí, mar sin teastaíonn cuntas. Sínigh isteach le Google nó le do ríomhphost.';

  @override
  String get onboardingPlansTitle => 'Roghnaigh do phlean';

  @override
  String get onboardingFreeNeedsPremium =>
      'Teastaíonn Premium ó IS DuaStella. Roghnaigh rogha IS eile.';

  @override
  String get onboardingSignInTitle => 'Cruthaigh do chuntas';

  @override
  String get onboardingSignInText =>
      'Sínigh isteach chun tosú. Is orainne an chéad sampla IS.';

  @override
  String get demoTitle => 'Cén sprioc atá agat?';

  @override
  String get demoText =>
      'Rud ar bith: mór, beag nó beagán amaideach. Scríobh é agus féach conas a chuirfeadh DuaStella i gcrích é.';

  @override
  String get demoHint => 'm.sh. Iodáilis a labhairt roimh an samhradh';

  @override
  String get demoButton => 'Taispeáin dom';

  @override
  String get demoLoading => 'Do sprioc á pleanáil…';

  @override
  String demoBy(String date) {
    return 'Faoi $date';
  }

  @override
  String get demoMetricsTitle => 'Méadrachtaí inghníomhaithe';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes nóim. an ceann';
  }

  @override
  String get demoStepsTitle => 'Céimeanna';

  @override
  String get demoSavedForLater =>
      'Nuair a shocraíonn tú do spriocanna, beidh an ceann seo réidh le sábháil.';

  @override
  String get demoUsed => 'D\'úsáid tú do shampla saor in aisce cheana.';

  @override
  String get demoError =>
      'Níorbh fhéidir do shampla a chruthú. Bain triail eile as, nó scríobh do sprioc ar bhealach eile.';

  @override
  String get demoSkip => 'Scipeáil';

  @override
  String get starterTitle => 'Tosaigh ó theimpléad';

  @override
  String get starterHint =>
      'Líonann tapáil amháin é. Athraigh aon rud, ansin sábháil.';

  @override
  String get starterHoursApplied => 'Líonta. Seiceáil na hamanna agus sábháil.';

  @override
  String get starterStudent => 'Mac léinn';

  @override
  String get starterOffice => 'Oifig 9–17';

  @override
  String get starterShift => 'Obair seala (6–14)';

  @override
  String get starterFreelancer => 'Saoroibrí';

  @override
  String get starterBlockClasses => 'Ranganna';

  @override
  String get starterBlockShift => 'Seal';

  @override
  String get starterObjLanguage => 'Teanga a fhoghlaim';

  @override
  String get starterObjRun => '10 km a rith';

  @override
  String get starterObjExam => 'Scrúdú a phasáil';

  @override
  String get starterObjReading => '6 leabhar a léamh';

  @override
  String get starterMetricLessons => 'Ceachtanna teanga';

  @override
  String get starterMetricRuns => 'Ritheanna traenála';

  @override
  String get starterMetricStudy => 'Seisiúin staidéir';

  @override
  String get starterMetricReading => 'Seisiúin léitheoireachta';

  @override
  String get starterUnitLessons => 'ceachtanna';

  @override
  String get starterUnitRuns => 'ritheanna';

  @override
  String get starterUnitSessions => 'seisiúin';

  @override
  String get starterUnitBooks => 'leabhair';

  @override
  String get guideFreeTimeTotal => 'sa tseachtain do do sprioc';

  @override
  String get guideFitTitle => 'An luíonn do sprioc isteach?';

  @override
  String get guideFitFits =>
      'Luíonn. Scaipfidh do phleananna an obair ar do chuid ama saor.';

  @override
  String get guideFitTight =>
      'Tá sé teann. Is féidir é, ach le corrlach beag: áireofar gach lá a chailltear.';

  @override
  String get guideFitNoFit =>
      'Ní luíonn siad mar atá. Cuir spriocdháta siar, laghdaigh sprioc nó bain cuspóir.';

  @override
  String get guideFitReview => 'Athbhreithnigh na cuspóirí';

  @override
  String get guideContinueAnyway => 'Lean ar aghaidh mar sin féin';

  @override
  String get demoUnavailable =>
      'Níl an sampla IS ar fáil faoi láthair. Tapáil Scipeáil chun leanúint ar aghaidh: is féidir do chuspóirí a shocrú níos déanaí.';

  @override
  String get demoBusy =>
      'Tá an IS gnóthach faoi láthair. Bain triail eile as i gceann nóiméid, nó tapáil Scipeáil.';

  @override
  String get demoLoadingProfile => 'Ag samhlú duine a bhain amach é cheana…';

  @override
  String get demoLoadingActions =>
      'Á iompú ina ghníomhartha is féidir leat a athdhéanamh agus a thomhas…';

  @override
  String get demoLoadingSteps => 'Ag cur na gcéimeanna in ord…';

  @override
  String get introHoursTitle =>
      'Cathain a thosaíonn agus a chríochnaíonn do lá?';

  @override
  String get introHoursText =>
      'Tapáil chun a shocrú cathain a éiríonn tú agus cathain a théann tú a luí.';

  @override
  String get introHoursAwake => 'i do dhúiseacht gach lá';

  @override
  String get introHoursNote =>
      'Tosaíonn do phleananna 30 nóiméad tar éis duit éirí agus críochnaíonn siad 30 nóiméad roimh am luí. Is féidir é a mhionathrú sna Socruithe.';

  @override
  String get introHoursTooShort =>
      'Fág 2 uair an chloig ar a laghad idir éirí agus dul a luí.';

  @override
  String get introWeekTitle => 'Cén chuma atá ar do ghnáthsheachtain?';

  @override
  String introWeekText(String tab) {
    return 'Roghnaigh an ceann is cosúla le do cheann féin. Is féidir gach bloc a athrú níos déanaí in “$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Tá seachtain sheasta agat cheana. Is féidir a bloic a choigeartú anseo nó níos déanaí.';

  @override
  String get introWeekAdjust => 'Coigeartaigh na bloic';

  @override
  String introGoalNeeds(String goal, String time) {
    return 'Teastaíonn thart ar $time sa tseachtain ó “$goal”.';
  }

  @override
  String get introGoalFits => 'Luíonn sé isteach, le spás breise.';

  @override
  String get introGoalTight =>
      'Luíonn sé isteach, ach ar éigean: áireofar gach lá a chailltear.';

  @override
  String get introGoalNoFit =>
      'Ní luíonn sé isteach mar atá. Nuair a shábhálann tú é is féidir an spriocdháta a chur siar nó an sprioc a laghdú.';

  @override
  String get aiRecommended => 'Molta';

  @override
  String get recapTitle => 'Do dhul chun cinn inné';

  @override
  String get recapIntro =>
      'Seo a rinne tú inné agus an méid níos gaire a thug sé thú:';

  @override
  String recapReps(String done, String progress) {
    return '$done inné · anois $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · sprioc $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% níos gaire don sprioc';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% níos gaire do sprioc an táscaire seo';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Sprioc · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Ar aghaidh linn';

  @override
  String get catchUpTitle => 'Teacht suas';

  @override
  String get catchUpIntro =>
      'Conas a d\'éirigh leis na bloic seo ó na laethanta deireanacha? Ceartaítear do dhul chun cinn sula bpleanáiltear an lá inniu.';

  @override
  String get catchUpDone => 'Déanta';

  @override
  String get catchUpPart => 'Cuid';

  @override
  String get catchUpSkipped => 'Scipeáilte';

  @override
  String catchUpReps(String count) {
    return '$count athrá beartaithe';
  }

  @override
  String get catchUpRepsDone => 'Athrá déanta';

  @override
  String get catchUpContinue => 'Pleanáil inniu';

  @override
  String get reviewChip => 'Táscairí déanta · conas a d\'éirigh leat?';

  @override
  String get reviewAchievedChip => 'Bainte amach';

  @override
  String get reviewMissedChip => 'Gan bhaint amach';

  @override
  String get reviewTitle => 'Gach táscaire déanta 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Ar bhain tú „$goal“ amach?';
  }

  @override
  String get reviewYes => 'Bhain, bhain mé amach é';

  @override
  String get reviewNo => 'Ní go hiomlán';

  @override
  String get reviewWhatWrong => 'Cad a chuaigh mícheart?';

  @override
  String get reviewWhatWrongHint =>
      'M.sh. rinne mé gach ceacht ach fós ní féidir liom comhrá a dhéanamh';

  @override
  String get reviewNewWithAi => 'Sprioc nua le hIS';

  @override
  String get reviewRetry => 'Bain triail eile as mé féin';

  @override
  String get reviewJustSave => 'Sábháil amháin';

  @override
  String get reviewCongrats => 'Comhghairdeas! Sprioc bainte amach.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Ba é mo sprioc „$goal“. Chríochnaigh mé a táscairí go léir ach níor bhain mé amach í. Cad a chuaigh mícheart: $note. Déan sprioc nua dom a chuireann é sin ina cheart.';
  }

  @override
  String get getsFasterWithPractice => 'Éiríonn sé níos tapúla le cleachtadh';

  @override
  String get getsFasterWithPracticeHint =>
      'Tógann gach athrá beagán níos lú ama ná an ceann roimhe (go dtí a leath), mar sin oireann níos mó i lá';

  @override
  String get eventsLocationAsk =>
      'Cá háit ar cheart dúinn imeachtaí a lorg? Ní úsáidimid é ach chun imeachtaí a chuardach; is féidir é a athrú sna Socruithe.';

  @override
  String get eventsUseMyLocation => 'Úsáid mo shuíomh';

  @override
  String get eventsLocationFailed =>
      'Níorbh fhéidir do shuíomh a fháil. Clóscríobh do chathair.';

  @override
  String get eventsSearching =>
      'Ag cuardach an ghréasáin le haghaidh imeachtaí do do spriocanna… d\'fhéadfadh sé suas le nóiméad a thógáil.';

  @override
  String get settingsGroupDay => 'Do lá';

  @override
  String get settingsGroupNotifications => 'Fógraí';

  @override
  String get settingsGroupCalendar => 'Féilire agus imeachtaí';

  @override
  String get settingsGroupAccount => 'Cuntas agus sioncrónú';

  @override
  String get settingsGroupApp => 'Aip';

  @override
  String get eventFinderTitle => 'Aimsigh imeachtaí';

  @override
  String get eventFinderSearch => 'Cuardaigh';

  @override
  String get eventFinderAllGoals => 'Gach sprioc';

  @override
  String get eventFinderWhen => 'Cathain';

  @override
  String get eventFinderWhere => 'Cén áit';

  @override
  String get eventFinderAnyDay => 'Aon lá';

  @override
  String get eventFinderWeekdays => 'Laethanta na seachtaine';

  @override
  String get eventFinderPeriod => 'Dátaí';

  @override
  String get eventFinderThisWeekend => 'An deireadh seachtaine seo';

  @override
  String get eventFinderNext2Weeks => 'An 2 sheachtain seo chugainn';

  @override
  String get eventFinderThisMonth => 'An mhí seo';

  @override
  String get eventFinderNext3Months => 'Na 3 mhí seo chugainn';

  @override
  String get eventFinderDistance => 'Fad';

  @override
  String get eventFinderAnyDistance => 'Aon fhad';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Liosta';

  @override
  String get eventFinderMap => 'Léarscáil';

  @override
  String get eventFinderOnline => 'Ar líne';

  @override
  String get eventFinderEmpty =>
      'Roghnaigh cathain, cén áit agus cé na spriocanna, ansin tapáil Cuardaigh.';

  @override
  String get eventFinderNoMatch =>
      'Níl imeacht ar bith a oireann do na scagairí seo.';

  @override
  String eventFinderAway(int km) {
    return '$km km uait';
  }

  @override
  String get eventFinderApply => 'Cuir i bhfeidhm';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Ar líne nó gan a bheith ar an léarscáil: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Níl imeachtaí ann don sprioc seo fós. Tapáil Cuardaigh chun cuid a aimsiú.';

  @override
  String get eventFinderSeeAll => 'Féach ar gach ceann';

  @override
  String get generateMonth => 'Gin mí';

  @override
  String generateMonthTitle(String month) {
    return 'Pleanáil $month';
  }

  @override
  String get generateMonthIntro =>
      'Pleanáiltear gach lá ó inniu go deireadh na míosa ar nós lá aonair: d\'uaireanta, na hathrá atá le déanamh, imeachtaí agus do theimpléad seachtaine. Áiríonn gach lá athrá na laethanta roimhe.';

  @override
  String get generateMonthKeepExisting =>
      'Coinnigh na laethanta atá pleanáilte cheana';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Lá $done de $total á phleanáil…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Laethanta pleanáilte: $count';
  }

  @override
  String get generateMonthNothing => 'Bhí plean ag gach lá den mhí seo cheana.';

  @override
  String get settingsWhatsNew => 'Cad atá nua';

  @override
  String get changelogLoadError =>
      'Níorbh fhéidir an nuacht a lódáil. Bain triail eile as.';

  @override
  String get changelogViewOnWebsite => 'Féach ar an suíomh gréasáin';

  @override
  String get settingsFeedback => 'Seol aiseolas / Tuairiscigh fadhb';

  @override
  String get feedbackTypeFeedback => 'Aiseolas';

  @override
  String get feedbackTypeProblem => 'Fadhb';

  @override
  String get feedbackMessage => 'Teachtaireacht';

  @override
  String get feedbackMessageRequired => 'Scríobh teachtaireacht, le do thoil.';

  @override
  String get feedbackEmail => 'Ríomhphost le haghaidh freagra (roghnach)';

  @override
  String get feedbackSend => 'Seol';

  @override
  String get feedbackSent => 'Go raibh maith agat! Seoladh do theachtaireacht.';

  @override
  String get feedbackSendError =>
      'Níorbh fhéidir do theachtaireacht a sheoladh. Bain triail eile as.';

  @override
  String get feedbackAttachSettings =>
      'Ceangail socruithe mo phlean (gan ainm)';

  @override
  String get feedbackAttachedPreview => 'Seolfar é seo le do theachtaireacht:';

  @override
  String get eventAiButton => 'Scríobh m’imeacht';

  @override
  String get eventAiTitle => 'Déan cur síos ar d’imeacht';

  @override
  String get eventAiHint =>
      'M.sh. Maratón na cathrach ar an 15 Márta ag 9:00, teastaíonn mí uaim chun ullmhú. Fiaclóir Dé hAoine seo chugainn ag 17:00.';

  @override
  String get eventAiFilled => 'Líonta isteach. Seiceáil é agus sábháil.';

  @override
  String get eventAiNoDate =>
      'Líonta isteach, ach ní raibh dáta ann: roghnaigh ceann agus sábháil.';

  @override
  String get eventAiNone =>
      'Níor aimsíodh aon imeacht. Bain triail as ainm agus dáta.';

  @override
  String get eventAiManyTitle => 'An gcuirfear na himeachtaí seo leis?';

  @override
  String eventAiAdded(int count) {
    return 'Imeachtaí curtha leis: $count';
  }

  @override
  String get eventAiChooseDate => 'Roghnaigh dáta';

  @override
  String get eventAiManual => 'Líon isteach de láimh';

  @override
  String get eventAiOneTitle => 'An imeacht seo a chur leis?';

  @override
  String get eventAiEdit => 'Cuir in eagar';

  @override
  String get catchUpAllDone => 'Gach rud déanta';

  @override
  String get catchUpAllSkipped => 'Gach rud scipeáilte';

  @override
  String get indicatorWhen => 'Cathain';

  @override
  String get indicatorWhenHint =>
      'Ní chuireann an plean é ach sna huaireanta seo.';

  @override
  String get whenAnyTime => 'Am ar bith';

  @override
  String get whenMorning => 'Maidin';

  @override
  String get whenAfternoon => 'Tráthnóna';

  @override
  String get whenEvening => 'Oíche';

  @override
  String get whenCustom => 'Uaireanta saincheaptha';

  @override
  String get indicatorWhenTooShort =>
      'Tá na huaireanta seo níos giorra ná athdhéanamh amháin.';

  @override
  String get indicatorPriority => 'Tosaíocht sa sprioc seo';

  @override
  String get indicatorPriorityHint =>
      'Téann sé roimh tháscairí eile na sprice seo agus úsáideann sé a cuid ama shaor ar dtús. Ní athraíonn spriocanna eile.';

  @override
  String get settingsSameDay => 'An lá céanna gach lá';

  @override
  String get settingsSameDayHint =>
      'Coinníonn pleananna nua gach táscaire ag an am céanna agus a bhí ar do lá comhchosúil deireanach. Nuair a chríochnaítear ceann, tógann ceann eile den sprioc a áit.';

  @override
  String get settingsTheme => 'Cuma';

  @override
  String get settingsThemeDark => 'Dorcha';

  @override
  String get settingsThemeLight => 'Geal';

  @override
  String get settingsContactHint =>
      'An bhfuil rud éigin briste, nó an bhfuil smaoineamh agat? Léim gach teachtaireacht.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Is fearr leat ríomhphost? Scríobh chuig $email';
  }

  @override
  String get feedbackSendByEmail => 'Seol trí ríomhphost ina ionad';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Níor aimsíodh aip ríomhphoist. Cóipeáladh an seoladh $email.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: aiseolas';

  @override
  String get goalTreeTitle => 'Crann an sprice';

  @override
  String get goalTreeOpen => 'Féach ar chrann an sprice';

  @override
  String get goalTreeOpenHint =>
      'Cá bhfuil tú ag dul agus cad atá bainte amach agat cheana';

  @override
  String get goalTreeStart => 'Tús';

  @override
  String get goalTreeReached => 'Bainte amach';

  @override
  String get goalTreeHere => 'Tá tú anseo';

  @override
  String get goalTreeAhead => 'Le teacht';

  @override
  String get goalTreeLocked => 'Tagann sé i ndiaidh na céime reatha';

  @override
  String goalTreeIndicator(String name) {
    return 'Táscaire: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done as $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return '$left $unit fágtha';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% den bhealach';
  }

  @override
  String get goalTreeHint =>
      'Tarraing chun bogadh, fáisc chun zúmáil. Tapáil céim chun í a fheiceáil.';

  @override
  String get goalTreeRecenter => 'Téigh go dtí an áit a bhfuil tú';

  @override
  String get goalTreeShowAll => 'Féach ar an gcrann ar fad';

  @override
  String get goalTreeNoPath =>
      'Níl cosán fós ag roinnt táscairí, mar sin ní thaispeánann a ngéag ach an táscaire.';

  @override
  String get goalTreeNoJoins =>
      'Níl do tháscairí ag teacht le chéile fós, mar sin téann gach fréamh díreach chuig an sprioc.';

  @override
  String get goalTreeGenerate => 'Cruthaigh cosán';

  @override
  String get goalTreeGenerated => 'Cosán cruthaithe';

  @override
  String get goalTreeRegenerate => 'Cruthaigh an cosán arís';

  @override
  String get goalTreeFixHint => 'An oireann an chuid seo duit?';

  @override
  String get goalTreeAlreadyDone => 'Déanta cheana';

  @override
  String get goalTreeTooVague => 'Ró-dhoiléir, roinn é';

  @override
  String get goalTreeNotForMe => 'Ní domsa é, bealach eile';

  @override
  String get goalTreeUpdated => 'Crann nuashonraithe';

  @override
  String get goalTreeRebuildTitle =>
      'An bhfuil tú ag iarraidh an sprioc a bhriseadh síos arís?';

  @override
  String get goalTreeRebuildBody =>
      'Déanann an IS an crann arís, chomh héasca agus is féidir, agus cuirtear a chodanna in áit tháscairí na sprice seo. Cailltear an dul chun cinn a taifeadadh orthu.';

  @override
  String get planGoalsChanged =>
      'Tá do spriocanna athraithe ó rinneadh an plean seo, mar sin baineann roinnt bloc le céimeanna nach ann dóibh níos mó.';

  @override
  String get planGoalsChangedRemake => 'Déan plean an lae inniu arís';

  @override
  String indicatorBy(String date) {
    return 'faoi $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent% chun deiridh';
  }
}
