// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Нещо се обърка. Опитай отново.';

  @override
  String get offlineBadge =>
      'Офлайн · данните ви са запазени на това устройство';

  @override
  String get activationRecovery => 'Ден за възстановяване';

  @override
  String get activationSoft => 'Спокойно темпо';

  @override
  String get activationNormal => 'Нормален ден';

  @override
  String get activationIntense => 'Интензивен ден';

  @override
  String get activationSprint => 'Режим спринт';

  @override
  String get actionWork => 'Работа';

  @override
  String get actionMeeting => 'Среща';

  @override
  String get actionExercise => 'Спорт';

  @override
  String get actionMeal => 'Хранене';

  @override
  String get actionLearning => 'Учене';

  @override
  String get actionAdmin => 'Администрация';

  @override
  String get actionCreative => 'Творчество';

  @override
  String get actionRest => 'Почивка';

  @override
  String get actionFree => 'Свободно';

  @override
  String get actionCommute => 'Път';

  @override
  String get actionPersonal => 'Лично';

  @override
  String get slotMorning => 'Цялата сутрин';

  @override
  String get slotAfternoon => 'Целия следобед';

  @override
  String get slotEvening => 'Цялата вечер';

  @override
  String get slotAllDay => 'Целия ден';

  @override
  String get navToday => 'Днес';

  @override
  String get navObjectives => 'Цели';

  @override
  String get navEvents => 'Събития';

  @override
  String get navWeek => 'Седмица';

  @override
  String get navSettings => 'Настройки';

  @override
  String get discardChangesTitle => 'Отхвърляне на промените?';

  @override
  String get discardChangesBody => 'Незапазените промени ще бъдат загубени.';

  @override
  String get cancel => 'Отказ';

  @override
  String get discard => 'Отхвърли';

  @override
  String get difficultyEasy => 'Лесно';

  @override
  String get difficultyModerate => 'Умерено';

  @override
  String get difficultyHard => 'Трудно';

  @override
  String get difficultyVeryHard => 'Много трудно';

  @override
  String get difficultyUnreachable => 'Непостижимо';

  @override
  String get difficultyTitle => 'Трудност';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count показателя са просрочени и незавършени.',
      one: '$count показател е просрочен и незавършен.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Нямаш повече свободно време преди $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'До $date ти трябват $pct% от свободното ти време: не се събира.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'До $date ще използваш $pct% от свободното си време.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count събития преди сроковете ти',
      one: '$count събитие преди сроковете ти',
      zero: 'Няма събития преди сроковете ти',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count събития преди сроковете ти ($time запазени)',
      one: '$count събитие преди сроковете ти ($time запазени)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Трябват ти $time на ден';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Имаш $time свободно на ден след постоянния график';
  }

  @override
  String perDay(Object amount) {
    return '$amount/ден';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/ден²';
  }

  @override
  String get ofGoal => 'от целта';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни',
      one: '$count ден',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Скорост на напредък: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Ускорение на напредъка: $value';
  }

  @override
  String get requiredLabel => 'Нужно:';

  @override
  String get onTrack => 'По план';

  @override
  String get behind => 'Изоставане';

  @override
  String get breakdownTitle => 'Планът за днес';

  @override
  String breakdownShort(Object time) {
    return 'Липсват $time · първо най-спешното';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Трябват ти $needed от $free свободно';
  }

  @override
  String get breakdownStepTime => 'Налично време';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: макс. $time активно';
  }

  @override
  String get breakdownStepReps => 'Днешни повторения';

  @override
  String get breakdownNothingDue => 'Нищо за днес';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (остават $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Нужно време';

  @override
  String breakdownTotal(Object time) {
    return 'Общо: $time';
  }

  @override
  String get breakdownStepEvents => 'Събития';

  @override
  String get breakdownNoEvents => 'Няма днес';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time запазени';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: без продължителност, ти намираш време';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Подготви $name (след $count дни)',
      one: 'Подготви $name (след $count ден)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Чакащи действия за $name';
  }

  @override
  String get breakdownStepFixed => 'Постоянен график';

  @override
  String get breakdownNoFixed => 'Без постоянен график';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'срокът беше $date';
  }

  @override
  String get breakdownDeadlineToday => 'срок днес';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'до $date, $count дни',
      one: 'до $date, $count ден',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Свободно за показатели';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time събития';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time постоянни';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Няма достатъчно време: липсват $time, най-спешното е първо';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Всичко се събира, остават $time';
  }

  @override
  String get blockMarkDone => 'Отбележи като готово';

  @override
  String get blockMoveLater => 'Премести по-късно';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Премести \"$label\" по-късно';
  }

  @override
  String get blockSkip => 'Пропусни този блок';

  @override
  String blockSkipRequest(Object label) {
    return 'Премахни блока \"$label\" и запълни празнината';
  }

  @override
  String get templatesLoadError =>
      'Седмичните шаблони не можаха да се заредят. Опитай отново.';

  @override
  String get templatesTitle => 'Седмичен шаблон';

  @override
  String get templatesSubtitle => 'Твоята референтна седмица';

  @override
  String get templatesNew => 'Нов седмичен шаблон';

  @override
  String get templatesEmpty => 'Няма седмични шаблони.';

  @override
  String get templatesEmptyHint =>
      'Отбележи постоянните си ангажименти; дневният план никога няма да ги застъпва.';

  @override
  String get objectivesLoadError =>
      'Целите не можаха да се заредят. Опитай отново.';

  @override
  String get objectivesCreateWithAi => 'Създай с ИИ';

  @override
  String get objectivesNew => 'Нова цел';

  @override
  String get objectivesEmpty => 'Все още няма цели.';

  @override
  String get objectivesEmptyHint => 'Постави измерима цел със срок.';

  @override
  String get objectivesWriteSeveralWithAi => 'Напиши няколко с ИИ';

  @override
  String get planMonthly => 'Месечен';

  @override
  String get planMonthlyPrice => '4,99 € / месец';

  @override
  String get planMonthlyDetail => 'Откажи по всяко време.';

  @override
  String get planYearly => 'Годишен';

  @override
  String get planYearlyPrice => '39,99 € / година';

  @override
  String get planYearlyDetail => 'Излиза 3,33 € на месец.';

  @override
  String get planYearlyBadge => 'Спести 33%';

  @override
  String get planLifetime => 'Доживотен';

  @override
  String get planLifetimePrice => '99,99 € еднократно';

  @override
  String get planLifetimeDetail => 'Едно плащане, без подновяване.';

  @override
  String get premiumBenefit1 => 'Неограничени дневни планове с ИИ';

  @override
  String get premiumBenefit2 => 'Предложения, когато цел изостава';

  @override
  String get premiumFreePromise =>
      'Цялото планиране и напомнянията остават безплатни завинаги. Premium покрива само хостнатия ИИ на DuaStella.';

  @override
  String get premiumActivated => 'Premium е активиран! Благодарим.';

  @override
  String get premiumNoPaymentYet =>
      'Все още няма открито плащане. Ако току-що си платил, изчакай няколко секунди.';

  @override
  String get premiumCheckFailed =>
      'Абонаментът не можа да се провери. Провери връзката си.';

  @override
  String get premiumCompleteInBrowser =>
      'Завърши плащането в браузъра и се върни в приложението, за да го активираш.';

  @override
  String get premiumLinkCopied =>
      'Браузърът не можа да се отвори. Връзката за плащане е копирана в клипборда.';

  @override
  String get premiumPaymentFailed =>
      'Плащането не можа да завърши. Опитай отново.';

  @override
  String get premiumPending =>
      'Google Play чака плащането. Premium ще се включи веднага щом приключи.';

  @override
  String get premiumOtherAccount =>
      'Тази покупка принадлежи на друг профил в DuaStella. Влез с този профил, за да я използваш.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play не е наличен на това устройство.';

  @override
  String get premiumManage => 'Управление';

  @override
  String get premiumActive => 'Premium е активен';

  @override
  String get premiumThanks => 'Благодарим, че подкрепяш Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'План $plan. Благодарим, че подкрепяш Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Превърни целите си в ежедневни повторения.';

  @override
  String get processing => 'Обработка…';

  @override
  String get continueLabel => 'Продължи';

  @override
  String get checking => 'Проверка…';

  @override
  String get premiumAlreadyPaid => 'Вече платих: провери абонамента';

  @override
  String get aiModelEmpty => 'Моделът не може да е празен.';

  @override
  String get aiSavedMissingKey =>
      'Настройките са запазени. За да използваш ИИ, още ти трябва API ключ.';

  @override
  String get settingsSaved => 'Настройките са запазени';

  @override
  String get saveError => 'Не можа да се запази. Опитай отново.';

  @override
  String get settingsLoadError => 'Настройките не можаха да се заредят.';

  @override
  String get retry => 'Опитай пак';

  @override
  String get aiProviderTitle => 'Доставчик на ИИ';

  @override
  String get saving => 'Запазване…';

  @override
  String get save => 'Запази';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API ключ за $provider';
  }

  @override
  String get aiModelLabel => 'Модел';

  @override
  String get settingsWindowError =>
      'Краят на деня трябва да е след началото му.';

  @override
  String get settingsUsableHours => 'Използваеми часове';

  @override
  String get settingsDefaultActivation => 'Активиране по подразбиране';

  @override
  String get settingsAdvanced => 'Разширени опции';

  @override
  String get settingsContextSwitches => 'Смени на контекста';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Макс. на ден: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Буфер за преход: $minutes мин';
  }

  @override
  String get settingsEnergy => 'Енергия';

  @override
  String get settingsPeakStart => 'Начало на пика';

  @override
  String get settingsPeakEnd => 'Край на пика';

  @override
  String get settingsValleyStart => 'Начало на спада';

  @override
  String get settingsValleyEnd => 'Край на спада';

  @override
  String get active => 'Активно';

  @override
  String get templateWhatTitle => 'Какво ще правиш?';

  @override
  String get templateWhatHint => 'напр. Учене за изпита';

  @override
  String get next => 'Напред';

  @override
  String get category => 'Категория';

  @override
  String get back => 'Назад';

  @override
  String get templateWhenTitle => 'В колко часа?';

  @override
  String get start => 'Начало';

  @override
  String get end => 'Край';

  @override
  String get endAfterStart => 'Часът на края трябва да е след началото';

  @override
  String templateOverlaps(Object days) {
    return 'Застъпва съществуващ блок: $days';
  }

  @override
  String get templateRepeatOn => 'Повтаряй в:';

  @override
  String get confirm => 'Потвърди';

  @override
  String get templateNameRequired =>
      'Името на седмичния шаблон е задължително.';

  @override
  String get templateDeleteTitle => 'Изтриване на седмицата?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" и всичките му блокове ще бъдат изтрити завинаги.';
  }

  @override
  String get delete => 'Изтрий';

  @override
  String get templateDeleteError =>
      'Седмичният шаблон не можа да се изтрие. Опитай отново.';

  @override
  String get templateNameHint => 'Име на седмичния шаблон…';

  @override
  String get templateDeleteTooltip => 'Изтрий седмичния шаблон';

  @override
  String get templateNoBlocks => 'Няма блокове този ден';

  @override
  String get templateNoBlocksHint =>
      'Докосни \"Нов блок\", за да добавиш постоянните си ангажименти.';

  @override
  String get templateDeleteBlock => 'Изтрий блока';

  @override
  String get templateNewBlock => 'Нов блок';

  @override
  String get eventsLoadError =>
      'Събитията не можаха да се заредят. Опитай отново.';

  @override
  String get eventsSubtitle => 'Важни дати в годината';

  @override
  String get eventsNew => 'Ново събитие';

  @override
  String get eventsEmpty => 'Няма годишни събития';

  @override
  String get eventsEmptyHint =>
      'Добави рождени дни, годишнини\nи други повтарящи се дати.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни подготовка',
      one: '$count ден подготовка',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count действия',
      one: '$count действие',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Ново последващо действие';

  @override
  String get description => 'Описание';

  @override
  String get eventPostActionHint => 'напр. Изпрати благодарствена бележка';

  @override
  String get eventDeadlineHours => 'Срок (часове)';

  @override
  String get enterNumberAboveZero => 'Въведи число, по-голямо от 0';

  @override
  String get eventActionType => 'Вид действие';

  @override
  String get add => 'Добави';

  @override
  String get eventDelete => 'Изтрий събитието';

  @override
  String deleteConfirmBody(Object name) {
    return 'Да се изтрие ли \"$name\"? Това не може да се отмени.';
  }

  @override
  String get remove => 'Изтрий';

  @override
  String get deleteError => 'Не можа да се изтрие. Опитай отново.';

  @override
  String get eventEdit => 'Редактирай събитието';

  @override
  String get name => 'Име';

  @override
  String get eventNameHint => 'напр. Годишна среща';

  @override
  String get requiredField => 'Задължително';

  @override
  String get eventDate => 'Дата';

  @override
  String get eventAnnual => 'Всяка година';

  @override
  String get eventOneOff => 'Еднократно';

  @override
  String get eventsSearchNow => 'Търсене на събития сега';

  @override
  String eventsSearchDone(int count) {
    return 'Намерени предложени събития: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Първо добавете цел, за да търсите свързани събития.';

  @override
  String get eventsSearchLimit =>
      'Достигнахте лимита за търсене на събития. Опитайте по-късно.';

  @override
  String get settingsEventLocation => 'Местоположение за събития';

  @override
  String get settingsCity => 'Град';

  @override
  String get settingsCityHint => 'напр. София';

  @override
  String get settingsOnlineOnly => 'Само онлайн събития';

  @override
  String get eventsSearchError =>
      'Неуспешно търсене на събития. Опитайте отново.';

  @override
  String get eventsSuggested => 'Предложени';

  @override
  String get eventsSuggestedAdd => 'Добави';

  @override
  String get eventsSuggestedAdded => 'Събитието е добавено към вашите събития';

  @override
  String get eventsSuggestedAddError => 'Събитието не можа да бъде добавено.';

  @override
  String get eventsSuggestedOpenLink => 'Отвори връзката';

  @override
  String get eventsSuggestedOpenError => 'Връзката не можа да бъде отворена.';

  @override
  String get eventSlot => 'Част от деня';

  @override
  String get eventSlotHelper => 'Блокира тази част от деня в плана.';

  @override
  String get eventNoSlot => 'Без част от деня';

  @override
  String get duration => 'Продължителност';

  @override
  String get eventDurationHelper =>
      'Това време се запазва в плана за деня. Без продължителност: ти намираш време.';

  @override
  String get noDuration => 'Без продължителност';

  @override
  String get eventDurationCustom => 'Друга…';

  @override
  String get durationHoursLabel => 'Часове';

  @override
  String get durationMinutesLabel => 'Минути';

  @override
  String get eventDurationInvalid =>
      'Въведете продължителност от 1 мин до 24 ч';

  @override
  String get eventPrepDaysLabel => 'Дни за подготовка';

  @override
  String get enterNumberAtLeastZero => 'Въведи число ≥ 0';

  @override
  String get moreOptions => 'Още опции';

  @override
  String get goalColor => 'Цвят на целта';

  @override
  String get eventMinActivation => 'Минимално ниво на активиране';

  @override
  String get eventNoMinimum => 'Без минимум';

  @override
  String get notes => 'Бележки';

  @override
  String get eventPostActions => 'Последващи действия';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours ч след това';
  }

  @override
  String get eventDeletePostAction => 'Изтрий последващото действие';

  @override
  String get eventAddPostAction => 'Добави последващо действие';

  @override
  String get upcomingLoadError =>
      'Следващите месеци не можаха да се заредят. Опитай отново.';

  @override
  String get upcomingTitle => 'Следващи месеци';

  @override
  String get upcomingLegendEvent => 'Събитие';

  @override
  String get upcomingLegendPlan => 'Запазен план';

  @override
  String get upcomingLegendFinish => 'Показателят е завършен';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Завършва повторенията си на $date';
  }

  @override
  String get upcomingNoEvents => 'Няма събития този месец';

  @override
  String get builderNoneFound =>
      'Не открих цели в текста. Опитай да кажеш малко повече за всяка.';

  @override
  String get builderIntro =>
      'Напиши целите си както ти дойдат: по една на ред или всички заедно. ИИ създава всяка с нейните показатели.';

  @override
  String get builderHint =>
      'Да сваля 5 кг преди лятото\nДа прочета 12 книги тази година\nДа се науча да плувам кроул';

  @override
  String get builderCreating => 'Създаване…';

  @override
  String get builderCreate => 'Създай целите';

  @override
  String get builderReviewIntro =>
      'Премахни тези, които не искаш. Можеш да редактираш всяка по-късно.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Създай $count цели',
      one: 'Създай $count цел',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Напиши отново';

  @override
  String get builderRemove => 'Премахни целта';

  @override
  String untilDate(Object date) {
    return 'до $date';
  }

  @override
  String get stepByStep => 'Стъпка по стъпка';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Срокът изтече — още ти трябват $amount от \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Трябват ти $amount/ден за \"$name\", за да успееш навреме.';
  }

  @override
  String get reloadError => 'Не можа да се презареди. Опитай отново.';

  @override
  String get valueLogged => 'Стойността е записана';

  @override
  String get invalidNumber => 'Невалидно число';

  @override
  String get indicatorUpdated => 'Показателят е обновен';

  @override
  String get objectiveDelete => 'Изтрий целта';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Да се изтрие ли \"$name\", показателите ѝ и цялата история?';
  }

  @override
  String get objectiveEdit => 'Редактирай целта';

  @override
  String get logProgress => 'Запиши напредък';

  @override
  String get value => 'Стойност';

  @override
  String get enterValue => 'Въведи стойност';

  @override
  String get noteOptional => 'Бележка (по избор)';

  @override
  String get indicators => 'Показатели';

  @override
  String stepNumber(Object number) {
    return 'Стъпка $number';
  }

  @override
  String get currentLabel => 'Текущо:';

  @override
  String get history => 'История';

  @override
  String get noEntriesYet => 'Все още няма записи';

  @override
  String get currentValue => 'Текуща стойност';

  @override
  String afterStep(Object name) {
    return 'След: $name';
  }

  @override
  String get completed => 'Завършено';

  @override
  String get currentStep => 'Текуща стъпка';

  @override
  String otherwiseDelays(Object name) {
    return 'Иначе забавя \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Срокът на показателя не може да е след този на целта';

  @override
  String get addAtLeastOneIndicator =>
      'Добави поне един показател, за да запазиш целта';

  @override
  String get duplicateIndicatorNames => 'Някои показатели имат едно и също име';

  @override
  String get fillBeforeGenerating =>
      'Попълни име, единица и целева стойност преди генериране.';

  @override
  String get goalMustBeNumber => 'Целевата стойност трябва да е валидно число.';

  @override
  String get replaceIndicatorsTitle => 'Замяна на показателите?';

  @override
  String get replaceIndicatorsBody =>
      'Текущите показатели ще бъдат заменени с предложените от ИИ.';

  @override
  String get replace => 'Замени';

  @override
  String get theGoal => 'Целта';

  @override
  String get objectiveNameHint => 'Плочки, 50 хил. €, Партньор…';

  @override
  String get objectiveDescriptionHint => 'Какво променя тази цел в живота ти?';

  @override
  String get unit => 'Единица';

  @override
  String get unitHint => '€, кг, /10…';

  @override
  String get goalLabel => 'Целева стойност';

  @override
  String get mustBeAboveZero => 'Трябва да е по-голямо от 0';

  @override
  String get deadline => 'Срок';

  @override
  String get initialValue => 'Начална стойност';

  @override
  String get initialValueHint => 'По избор — запиши началната точка сега.';

  @override
  String get ai => 'ИИ';

  @override
  String get indicatorsHint =>
      'Действия, които правят постигането на целта неизбежно.';

  @override
  String get noIndicatorsWarning =>
      'Няма показатели — планът няма да знае какво да насрочи.';

  @override
  String get stepByStepHint =>
      'Един след друг, в този ред: следващият започва, когато предишният приключи.';

  @override
  String get saveChanges => 'Запази промените';

  @override
  String get createGoal => 'Създай цел';

  @override
  String indicatorNumber(Object number) {
    return 'Показател $number';
  }

  @override
  String get moveStepUp => 'Премести стъпката нагоре';

  @override
  String get moveStepDown => 'Премести стъпката надолу';

  @override
  String get deleteIndicator => 'Изтрий показателя';

  @override
  String get indicatorNameHint => '10 000 шахматни задачи';

  @override
  String get actionDescription => 'Описание на действието';

  @override
  String get actionDescriptionHint => 'Решавай тактически задачи в Lichess';

  @override
  String get indicatorUnitHint => 'задачи, книги…';

  @override
  String get total => 'Общо';

  @override
  String get invalid => 'Невалидно';

  @override
  String get current => 'Текущо';

  @override
  String get minutesPerUnit => 'Минути на единица';

  @override
  String get minutesPerUnitHint => 'напр. 3 мин на задача';

  @override
  String get indicatorDeadline => 'Срок на показателя';

  @override
  String get oncePerDay => 'Веднъж на ден';

  @override
  String get oncePerDayHint =>
      'Най-много едно повторение на ден, за ежедневни навици като пиене на 2 л вода';

  @override
  String get onboardingSkip => 'Пропусни';

  @override
  String get onboardingNext => 'Напред';

  @override
  String get onboardingWelcomeTitle => 'Добре дошъл в Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Покажи въведението';

  @override
  String get accountTitle => 'Профил';

  @override
  String get accountSignedOut =>
      'По желание. Нужен за Premium, за да работи на всичките ти устройства.';

  @override
  String get accountSignIn => 'Вход';

  @override
  String get accountSignOut => 'Изход';

  @override
  String get accountDelete => 'Изтрий профила';

  @override
  String get accountDeleteConfirm =>
      'Да изтрия ли профила ти? Активният абонамент Premium се прекратява, а профилът се изтрива от сървъра. Плановете ти остават на това устройство.';

  @override
  String get accountDeleted => 'Профилът е изтрит.';

  @override
  String get accountDeleteError =>
      'Профилът не можа да бъде изтрит. Опитай отново.';

  @override
  String accountSignedInAs(Object email) {
    return 'Влязъл като $email';
  }

  @override
  String get signInIntro =>
      'Влез с имейла и паролата си. Нов си? Избери парола от поне 8 знака и създай акаунта си.';

  @override
  String get signInEmail => 'Имейл';

  @override
  String get signInSendCode => 'Изпрати код';

  @override
  String signInCodeSent(Object email) {
    return 'Изпратихме 6-цифрен код на $email. Въведи го по-долу.';
  }

  @override
  String get signInCode => '6-цифрен код';

  @override
  String get signInResend => 'Изпрати нов код';

  @override
  String get signInChangeEmail => 'Използвай друг имейл';

  @override
  String get signInErrorEmail => 'Въведи валиден имейл.';

  @override
  String get signInErrorCode => 'Кодът е грешен или е изтекъл.';

  @override
  String get signInErrorTooSoon => 'Изчакай минута, преди да поискаш нов код.';

  @override
  String get signInErrorTooMany =>
      'Твърде много опити. Поискай нов код по-късно.';

  @override
  String get signInErrorUnavailable =>
      'Входът в момента не е достъпен. Опитай по-късно.';

  @override
  String get signInErrorNetwork =>
      'Няма връзка със сървъра. Провери връзката си.';

  @override
  String get signInPassword => 'Парола';

  @override
  String get signInCreateAccount => 'Създай акаунт';

  @override
  String get signInUseCode => 'Изпрати ми код по имейл';

  @override
  String get signInErrorPassword => 'Грешен имейл или парола.';

  @override
  String get signInErrorPasswordLength => 'Паролата трябва да е поне 8 знака.';

  @override
  String get signInErrorExists =>
      'Вече има акаунт с този имейл. Влез с паролата му.';

  @override
  String get premiumSignInNeeded =>
      'Влез, за да използваш Premium: остава в профила ти, на всичките ти устройства.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella организира деня ви според вашите цели, дати, рутина и енергия. Използва ИИ, за да създава плановете ви.';

  @override
  String get howtoWelcomeText =>
      'Ето как се използва, в 3 бързи стъпки: запиши целите си, въведи фиксираната си седмица и добави събитията в годината. След това приложението планира всеки твой ден.';

  @override
  String get howtoObjectivesTitle => '1. Запиши целите си';

  @override
  String howtoObjectivesText(Object tab) {
    return 'В „$tab“ записваш какво искаш да постигнеш и до кога, например „да прочета 12 книги до декември“. Приложението изчислява колко да правиш всеки ден.';
  }

  @override
  String get howtoWeekTitle => '2. Въведи фиксираната си седмица';

  @override
  String howtoWeekText(Object tab) {
    return 'В „$tab“ въвеждаш фиксираната си седмица: работа, лекции, фитнес, семейство… Всеки дневен план спазва тези часове.';
  }

  @override
  String get howtoEventsTitle => '3. Добави събитията в годината';

  @override
  String howtoEventsText(Object tab) {
    return 'В „$tab“ добавяш рождени дни, изпити или подновявания. Приложението те подготвя предварително и ти напомня какво следва.';
  }

  @override
  String get howtoTodayTitle => 'Твоят план, всеки ден';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'В „$tab“ получаваш плана за деня: докосни „$button“, отмятай всеки завършен блок и го променяй, когато плановете се сменят.';
  }

  @override
  String get howtoNotifTitle => 'Напомняния';

  @override
  String get howtoNotifText =>
      'Разреши известията и приложението ще ти казва, когато започва всеки блок от плана.';

  @override
  String get howtoNotifAllow => 'Разреши известията';

  @override
  String get howtoNotifAllowed => 'Известията са разрешени.';

  @override
  String get howtoNotifLater =>
      'Можеш да включиш напомнянията по-късно в Настройки.';

  @override
  String get howtoAccountTitle => 'Твоят профил (по желание)';

  @override
  String get howtoAccountText =>
      'Можеш да ползваш приложението без профил. За Premium (планове с ИИ и истински събития за целите ти) създай безплатен профил с Google или с имейла си.';

  @override
  String get howtoStartSetup => 'Започни настройката';

  @override
  String guideStepOf(int n, int total) {
    return 'Стъпка $n от $total';
  }

  @override
  String get guideObjectivesTitle => 'Запиши тук целите си';

  @override
  String get guideObjectivesText =>
      'Докосни + горе и запиши какво искаш да постигнеш и до кога.';

  @override
  String get guideEventsTitle => 'Добави тук събитията в годината';

  @override
  String get guideEventsText =>
      'Докосни + горе и добави рождени дни, изпити или подновявания.';

  @override
  String get guideTodayStepTitle => 'Създай деня си';

  @override
  String guideTodayStepText(String button) {
    return 'Докосни „$button“ и приложението ще направи днешния план от всичко, което си настроил.';
  }

  @override
  String get guideTodayTitle => 'Всичко е готово!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Това е „$tab“: докосни „$button“, за да получиш плана за днес. Ще получаваш напомняне, когато нещо започва.';
  }

  @override
  String get guideWaiting => 'Добави поне едно, за да продължиш.';

  @override
  String get guideSkipStep => 'Пропусни';

  @override
  String get guideDone => 'Готово';

  @override
  String get guideExit => 'Затвори ръководството';

  @override
  String get settingsWakeTime => 'Час на ставане';

  @override
  String get settingsBedTime => 'Час на лягане';

  @override
  String get settingsPlanFrom => 'Планиране от';

  @override
  String get settingsPlanUntil => 'Планиране до';

  @override
  String get settingsWindowOutsideDay =>
      'Часовете за планиране трябва да са между часа на ставане и часа на лягане.';

  @override
  String get guideObjectivesWaiting =>
      'Добавете цел с краен срок и показател, за да продължите.';

  @override
  String get settingsNotifications => 'Напомняния';

  @override
  String get settingsNotificationsHint =>
      'Известие, когато започва всеки блок от плана ти.';

  @override
  String get settingsCalendarSync => 'Синхронизиране на календари';

  @override
  String get settingsCalendarSyncHint =>
      'Изключено по подразбиране. Използва календарите на Google, Apple или Outlook на този телефон.';

  @override
  String get settingsCalendarRead => 'Чети моите календари';

  @override
  String get settingsCalendarReadHint =>
      'Планът ти никога не се застъпва със срещите ти.';

  @override
  String get settingsCalendarWrite => 'Записвай плана в календар DuaStella';

  @override
  String get settingsCalendarCleanupTitle =>
      'Да изтрия ли календара DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Планът вече не се записва в него. Да изтрия ли календара DuaStella и събитията му от този телефон? Другите ти календари не се променят.';

  @override
  String get settingsCalendarCleanupKeep => 'Запази го';

  @override
  String get settingsCalendarWriteHint =>
      'Другите ти календари никога не се променят.';

  @override
  String get settingsCalendarPick => 'Календари за проверка';

  @override
  String get settingsCalendarNoAccess =>
      'Няма достъп до календарите ти. Докосни, за да го разрешиш.';

  @override
  String get todayExternalEventLabel => 'Събитие от календара';

  @override
  String get blockEventLabel => 'Събитие';

  @override
  String get todayExternalEventBusy => 'Зает';

  @override
  String get settingsCoachMode => 'Мек коуч';

  @override
  String get settingsCoachModeHint =>
      'Когато е трудно да започнеш: напомняне 5 минути преди всеки блок и „Още ли си на него?“ в края му.';

  @override
  String get syncKeyTitle => 'Шифроване на синхронизацията';

  @override
  String get syncKeySignedOut =>
      'Влез в профила си, за да настроиш синхронизация с шифроване от край до край между устройствата си.';

  @override
  String get syncKeyNone =>
      'Данните ти се шифроват на това устройство преди синхронизиране, с ключ, който имат само твоите устройства. Създай ключа на първото си устройство, после въведи същия на другите.';

  @override
  String get syncKeyCreate => 'Създай ключ';

  @override
  String get syncKeyEnter => 'Вече имам ключ';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Ключът е зададен на това устройство · отпечатък $fingerprint. Всяко устройство със същия ключ показва същия отпечатък.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Това устройство не успя да запази ключа сигурно. Въведи го отново след рестартиране на приложението.';

  @override
  String get syncKeyOffline =>
      'Офлайн. Ключът се пази на това устройство и се използва, когато отново си онлайн.';

  @override
  String get syncKeyRemove => 'Премахни ключа от това устройство';

  @override
  String get syncKeyRemoveConfirm =>
      'Синхронизацията на това устройство спира, докато не въведеш ключа отново. Данните ти тук не се изтриват.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Това е кодът ти за възстановяване. Запиши го или го пази в мениджър на пароли: ще ти трябва на другите устройства и никой, дори ние, не може да го възстанови. Можеш да го замениш със своя парола фраза от поне $count знака.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Въведи кода за възстановяване или паролата фраза, които създаде на първото си устройство.';

  @override
  String get syncKeyField => 'Код за възстановяване или парола фраза';

  @override
  String get syncKeyCopy => 'Копирай';

  @override
  String get syncKeyCopied => 'Копирано';

  @override
  String get syncKeySavedCheck => 'Запазих го на сигурно място';

  @override
  String syncKeyTooShort(Object count) {
    return 'Използвай поне $count знака.';
  }

  @override
  String get syncKeyDeriving => 'Създаване на ключа…';

  @override
  String get syncKeyError => 'Ключът не можа да бъде създаден. Опитай отново.';

  @override
  String get syncTitle => 'Синхронизация';

  @override
  String get syncSwitchHint =>
      'Шифровай плановете, целите, събитията и настройките си на това устройство и ги синхронизирай с другите си устройства.';

  @override
  String get syncNever => 'Още не е синхронизирано';

  @override
  String syncLastSync(Object time) {
    return 'Последна синхронизация: $time';
  }

  @override
  String get syncSyncing => 'Синхронизиране…';

  @override
  String get syncNow => 'Синхронизирай сега';

  @override
  String syncPending(Object count) {
    return 'Промени, чакащи изпращане: $count';
  }

  @override
  String get syncSignedOut =>
      'Влез, за да синхронизираш между устройствата си.';

  @override
  String get syncNeedsKey =>
      'Настрой ключа за синхронизация по-долу, за да започнеш.';

  @override
  String get syncOffline =>
      'Офлайн. Промените са запазени на това устройство и ще бъдат изпратени, когато отново си онлайн.';

  @override
  String syncWrongKey(Object count) {
    return 'Промени от друго устройство, които не можаха да бъдат дешифрирани: $count. Провери дали всички устройства показват един и същ отпечатък на ключа.';
  }

  @override
  String get syncStorageFull =>
      'Хранилището за синхронизация на профила ти е пълно.';

  @override
  String get syncServerError =>
      'Синхронизацията не успя. Скоро ще бъде опитана отново.';

  @override
  String get privacyHeadline => 'Данните ти са си твои';

  @override
  String get privacyOfflineTitle => 'Работи офлайн';

  @override
  String get privacyOfflineText =>
      'Цялото приложение работи на твоето устройство. Планирай деня си, редактирай целите си и получавай напомняния без връзка; промените се синхронизират, щом отново си онлайн.';

  @override
  String get privacySyncTitle => 'Синхронизира поверително';

  @override
  String get privacySyncText =>
      'Телефонът, компютърът и браузърът ти споделят едни и същи планове, шифровани от край до край с ключ, който имат само твоите устройства. Нашият сървър пази данни, които не може да прочете.';

  @override
  String get privacyKeyTitle =>
      'Твоят ключ за ИИ никога не напуска устройството ти';

  @override
  String get privacyKeyText =>
      'Използвай собствен ключ за ИИ: той остава в защитеното хранилище на устройството ти и отива само при доставчика ти на ИИ, никога към нашия сървър и никога в синхронизацията.';

  @override
  String get signInTitle => 'Вход или нов профил';

  @override
  String get signInAccountIntro =>
      'Създаването на профил и входът са една и съща стъпка: първия път профилът ти се създава. Плановете ти остават на този телефон.';

  @override
  String get signInWithGoogle => 'Продължи с Google';

  @override
  String get signInOr => 'или';

  @override
  String get signInWithEmail => 'Продължи с имейл';

  @override
  String get notifChannelName => 'Напомняния за плана';

  @override
  String get notifChannelDescription =>
      'Известие, когато започва всеки блок от дневния ти план.';

  @override
  String get notifDefaultTitle => 'Време е за следващия блок';

  @override
  String notifBody(Object start, Object end) {
    return 'Сега: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Започва след 5 мин: $task';
  }

  @override
  String get notifStillOnItTitle => 'Още ли си на това?';

  @override
  String get notifActionDone => 'Готово';

  @override
  String get notifActionMoveLater => 'Премести по-късно';

  @override
  String get progressAndDate => 'Напредък и дата';

  @override
  String get planLoadError => 'Планът не можа да се зареди. Опитай отново.';

  @override
  String get pickDay => 'Избери ден';

  @override
  String get blockStateSaveError =>
      'Състоянието на блока не можа да се запази. Опитай отново.';

  @override
  String get indicatorProgressSaveError =>
      'Напредъкът на показателя не можа да се запази. Опитай отново.';

  @override
  String get dataLoadError => 'Данните не можаха да се заредят. Опитай отново.';

  @override
  String get generatePlanToday => 'Генерирай плана за днес';

  @override
  String generatePlanForDate(Object date) {
    return 'Генерирай план за $date';
  }

  @override
  String get activationLevel => 'Ниво на активиране';

  @override
  String get noWeekTemplate => 'Без седмичен шаблон';

  @override
  String get restrictionsToday => 'Ограничения за днес (по избор)';

  @override
  String restrictionsForDate(Object date) {
    return 'Ограничения за $date (по избор)';
  }

  @override
  String get restrictionsHint => 'Напр.: Без срещи преди 10… (чете се от ИИ)';

  @override
  String get generatePlan => 'Генерирай план';

  @override
  String get startOverTitle => 'Започване отначало?';

  @override
  String get startOverBody => 'Текущият план ще бъде заменен.';

  @override
  String get previousDay => 'Предишен ден';

  @override
  String get nextDay => 'Следващ ден';

  @override
  String get noPlanToday => 'Няма план за днес';

  @override
  String noPlanForDate(Object date) {
    return 'Няма план за $date';
  }

  @override
  String get noPlanHint => 'Генерирай личен план,\nза да започнеш деня си.';

  @override
  String get generating => 'Генериране…';

  @override
  String get generateMyPlanToday => 'Генерирай моя план за днес';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Генерирай моя план за $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Остават $time от плана';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done от $total блока',
      one: '$done от $total блок',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Не се събира днес';

  @override
  String get addError => 'Не можа да се добави. Опитай отново.';

  @override
  String get onlyTodayBlocks => 'Можеш да отмяташ само днешните блокове.';

  @override
  String get howThisScheduleWasMade => 'Как е съставен този график';

  @override
  String get adjusting => 'Коригиране…';

  @override
  String get adjustPlan => 'Коригирай плана';

  @override
  String get adjustHint => 'Напр.: Премести спорта следобед, добави дрямка…';

  @override
  String get applyAdjustment => 'Приложи корекцията';

  @override
  String get startOver => 'Започни отначало';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Блок застъпваше постоянния ангажимент (\"$description\", $time) и беше премахнат.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'ИИ премести, скъси или премахна постоянен ангажимент (\"$description\", $time); той беше възстановен автоматично.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Графикът ти е пълен днес: намери време за \"$name\" ($minutes мин).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахнати са $count блока, които не бяха от показателите ти.',
      one: 'Премахнат е $count блок, който не беше от показателите ти.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Няма зададен API ключ за $provider. Добави го в Настройки, за да генерираш планове с ИИ.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'ИИ върна отговор в неочакван формат. Опитай отново.';

  @override
  String errorAiService(Object code) {
    return 'Услугата за ИИ върна грешка (код $code). Опитай отново след няколко минути.';
  }

  @override
  String get errorAiUnreadable =>
      'ИИ върна отговор, който не можа да се разбере. Опитай отново.';

  @override
  String get errorAiTimeout =>
      'Заявката към ИИ отне твърде дълго. Опитай отново.';

  @override
  String get errorAiConnection =>
      'Не можа да се осъществи връзка с услугата за ИИ. Провери интернет връзката си и опитай отново.';

  @override
  String get errorUnexpected => 'Възникна неочаквана грешка. Опитай отново.';

  @override
  String warnActivationRaised(Object level) {
    return 'Нивото на активиране е повишено до \"$level\" заради предстоящо събитие.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Показателите се нуждаят от $needed мин днес, но има само $available мин; липсват $missing мин.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Смени на контекста: $count (макс. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Активно време ($active мин) под минимума ($min мин).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Активно време ($active мин) над максимума ($max мин).';
  }

  @override
  String get localPlanReasoning =>
      'График, съставен в приложението, без ИИ: първо постоянните ангажименти и събития; после всяка цел в един непрекъснат блок, като най-изоставащата е първа';

  @override
  String localPlanPeak(Object time) {
    return ', умствена работа в пика на енергията ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' и спорт в спада на енергията ($time)';
  }

  @override
  String get templateAiButton => 'Опиши графика ми';

  @override
  String get templateAiTitle => 'Опиши постоянния си график';

  @override
  String get templateAiHint =>
      'Напр.: Работа 8:00–17:00 от понеделник до петък, фитнес вторник и четвъртък 19:00–20:30';

  @override
  String get templateAiCreate => 'Създай блокове';

  @override
  String templateAiAdded(int count) {
    return 'Добавени блокове: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Не са добавени поради застъпване: $count';
  }

  @override
  String get templateAiNone => 'Не намерих график. Опитай с дни и часове.';

  @override
  String get templateAiOrImage =>
      'Или добави снимка или екранна снимка на графика си.';

  @override
  String get templateAiGallery => 'Галерия';

  @override
  String get templateAiCamera => 'Камера';

  @override
  String get templateAiImageAdded => 'Изображението е добавено';

  @override
  String get templateAiImageRemove => 'Премахни изображението';

  @override
  String get eventsSearchPremiumOnly =>
      'Нужен ти е Premium, за да използваш тази функция. Premium намира реални събития близо до теб, свързани с целите ти.';

  @override
  String get eventsSearchSeePremium => 'Виж Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Събития за твоите цели';

  @override
  String get eventsPremiumTeaserText =>
      'С Premium научаваш за всички реални събития, свързани с целите ти (турнири, езикови обмени, бягания…), близо до теб или онлайн, с дата и връзка, и ги добавяш към плана си с едно докосване.';

  @override
  String get aiChoiceTitle => 'Кой ИИ искате да използвате?';

  @override
  String get aiChoiceText =>
      'Можете да го смените по всяко време в Настройки → ИИ.';

  @override
  String get aiModeDuaStella => 'ИИ на DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Нищо за настройване: ИИ работи на нашия сървър. Нужни са акаунт и Premium.';

  @override
  String get aiModeOwnKey => 'Мой собствен ключ';

  @override
  String get aiModeOwnKeyText =>
      'Поставете своя ключ за Anthropic или OpenAI. Вие плащате за него и той се пази само на този телефон.';

  @override
  String get aiModeLater => 'По-късно';

  @override
  String get aiModeLaterText =>
      'Приложението работи и без ИИ, с планове по правила. Можете да го смените в Настройки → ИИ.';

  @override
  String get aiKeyCheck => 'Провери и запази';

  @override
  String get aiKeyChecking => 'Проверка…';

  @override
  String get aiKeyValid => 'Ключът работи и е запазен';

  @override
  String get aiKeyInvalid =>
      'Този ключ не работи. Проверете го и опитайте отново.';

  @override
  String get errorAiOff =>
      'Не е избран ИИ. Изберете в Настройки → ИИ, за да използвате това.';

  @override
  String get errorAiNeedsAccount =>
      'ИИ на DuaStella изисква акаунт. Влезте от Настройки.';

  @override
  String get errorAiNeedsPremium =>
      'ИИ на DuaStella е част от Premium. Вземете Premium или използвайте свой ключ в Настройки → ИИ.';

  @override
  String get notNow => 'Не сега';

  @override
  String get planFree => 'Безплатно';

  @override
  String get planFreeDetail =>
      'Цели, рутини, дати от годината, дневни планове и напомняния, безплатно завинаги. Планове по правила или с ваш собствен ключ.';

  @override
  String get onboardingAccountRequiredTitle => 'Вашият акаунт';

  @override
  String get onboardingAccountRequiredText =>
      'ИИ на DuaStella работи през нашия сървър, затова изисква акаунт. Влезте с Google или с имейла си.';

  @override
  String get onboardingPlansTitle => 'Изберете план';

  @override
  String get onboardingFreeNeedsPremium =>
      'ИИ на DuaStella изисква Premium. Изберете друга опция за ИИ.';

  @override
  String get onboardingSignInTitle => 'Създайте акаунт';

  @override
  String get onboardingSignInText =>
      'Влезте, за да започнете. Първият ви пример с ИИ е от нас.';

  @override
  String get demoTitle => 'Каква цел имате?';

  @override
  String get demoText =>
      'Каквато и да е: голяма, малка или малко щура. Напишете я и вижте как DuaStella би я осъществила.';

  @override
  String get demoHint => 'напр. Да говоря италиански до лятото';

  @override
  String get demoButton => 'Покажете ми';

  @override
  String get demoLoading => 'Планирам целта ви…';

  @override
  String demoBy(String date) {
    return 'До $date';
  }

  @override
  String get demoMetricsTitle => 'Измерими действия';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · по $minutes мин';
  }

  @override
  String get demoStepsTitle => 'Етапи';

  @override
  String get demoSavedForLater =>
      'Когато настройвате целите си, тази ще е готова за запазване.';

  @override
  String get demoUsed => 'Вече използвахте безплатния си пример.';

  @override
  String get demoError =>
      'Не успяхме да създадем примера. Опитайте отново или напишете целта по друг начин.';

  @override
  String get demoSkip => 'Пропусни';

  @override
  String get starterTitle => 'Започнете с шаблон';

  @override
  String get starterHint =>
      'Едно докосване и всичко е попълнено. Променете каквото искате и запазете.';

  @override
  String get starterHoursApplied => 'Попълнено. Проверете часовете и запазете.';

  @override
  String get starterStudent => 'Студент';

  @override
  String get starterOffice => 'Офис 9–17';

  @override
  String get starterShift => 'Работа на смени (6–14)';

  @override
  String get starterFreelancer => 'Свободна практика';

  @override
  String get starterBlockClasses => 'Занятия';

  @override
  String get starterBlockShift => 'Смяна';

  @override
  String get starterObjLanguage => 'Да науча език';

  @override
  String get starterObjRun => 'Да избягам 10 км';

  @override
  String get starterObjExam => 'Да взема изпит';

  @override
  String get starterObjReading => 'Да прочета 6 книги';

  @override
  String get starterMetricLessons => 'Уроци по език';

  @override
  String get starterMetricRuns => 'Тренировъчни бягания';

  @override
  String get starterMetricStudy => 'Учебни сесии';

  @override
  String get starterMetricReading => 'Сесии за четене';

  @override
  String get starterUnitLessons => 'урока';

  @override
  String get starterUnitRuns => 'бягания';

  @override
  String get starterUnitSessions => 'сесии';

  @override
  String get starterUnitBooks => 'книги';

  @override
  String get guideFreeTimeTotal => 'седмично за целите ти';

  @override
  String get guideFitTitle => 'Побират ли се целите ти?';

  @override
  String get guideFitFits =>
      'Побират се. Плановете ще разпределят работата в свободното ти време.';

  @override
  String get guideFitTight =>
      'Тясно е. Може, но с малко резерв: всеки изгубен ден ще се усети.';

  @override
  String get guideFitNoFit =>
      'Така не се побират. Отложи краен срок, намали цел или премахни една цел.';

  @override
  String get guideFitReview => 'Прегледай целите';

  @override
  String get guideContinueAnyway => 'Продължи въпреки това';

  @override
  String get demoUnavailable =>
      'Примерът с ИИ в момента не е наличен. Докосни Пропусни, за да продължиш: целите си можеш да зададеш по-късно.';

  @override
  String get demoBusy =>
      'ИИ в момента е зает. Опитай отново след минута или докосни Пропусни.';

  @override
  String get demoLoadingProfile =>
      'Представям си човек, който вече го е постигнал…';

  @override
  String get demoLoadingActions =>
      'Превръщам го в действия, които можеш да повтаряш и измерваш…';

  @override
  String get demoLoadingSteps => 'Подреждам стъпките…';

  @override
  String get introHoursTitle => 'Кога започва и кога свършва денят ти?';

  @override
  String get introHoursText =>
      'Докосни, за да зададеш кога ставаш и кога си лягаш.';

  @override
  String get introHoursAwake => 'буден всеки ден';

  @override
  String get introHoursNote =>
      'Плановете ти започват 30 минути след ставане и свършват 30 минути преди лягане. Можеш да ги прецизираш в Настройки.';

  @override
  String get introHoursTooShort => 'Остави поне 2 часа между ставане и лягане.';

  @override
  String get introWeekTitle => 'Как изглежда обичайната ти седмица?';

  @override
  String introWeekText(String tab) {
    return 'Избери най-близката до твоята. По-късно можеш да промениш всеки блок в „$tab“.';
  }

  @override
  String get introWeekExisting =>
      'Вече имаш фиксирана седмица. Можеш да промениш блоковете ѝ тук или по-късно.';

  @override
  String get introWeekAdjust => 'Промени блоковете';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal“ иска около $time седмично.';
  }

  @override
  String get introGoalFits => 'Побира се, с резерв.';

  @override
  String get introGoalTight =>
      'Побира се, но на косъм: всеки изгубен ден ще се усети.';

  @override
  String get introGoalNoFit =>
      'Така не се побира. При запазване можеш да отложиш срока или да намалиш целта.';

  @override
  String get aiRecommended => 'Препоръчано';

  @override
  String get recapTitle => 'Напредъкът ви вчера';

  @override
  String get recapIntro =>
      'Ето какво направихте вчера и колко по-близо ви доведе:';

  @override
  String recapReps(String done, String progress) {
    return '$done вчера · сега $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · цел $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% по-близо до целта';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% по-близо до целта на този показател';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Цел · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Напред';

  @override
  String get catchUpTitle => 'Наваксване';

  @override
  String get catchUpIntro =>
      'Как минаха тези блокове от последните дни? Напредъкът ти се коригира, преди да се планира днес.';

  @override
  String get catchUpDone => 'Готово';

  @override
  String get catchUpPart => 'Частично';

  @override
  String get catchUpSkipped => 'Пропуснато';

  @override
  String catchUpReps(String count) {
    return '$count планирани повторения';
  }

  @override
  String get catchUpRepsDone => 'Направени повторения';

  @override
  String get catchUpContinue => 'Планирай днес';

  @override
  String get reviewChip => 'Показателите са изпълнени · как мина?';

  @override
  String get reviewAchievedChip => 'Постигната';

  @override
  String get reviewMissedChip => 'Непостигната';

  @override
  String get reviewTitle => 'Всички показатели са изпълнени 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Постигнахте ли „$goal“?';
  }

  @override
  String get reviewYes => 'Да, постигнах я';

  @override
  String get reviewNo => 'Не съвсем';

  @override
  String get reviewWhatWrong => 'Какво се обърка?';

  @override
  String get reviewWhatWrongHint =>
      'Напр. минах всички уроци, но още не мога да водя разговор';

  @override
  String get reviewNewWithAi => 'Нова цел с ИИ';

  @override
  String get reviewRetry => 'Опитай отново сам';

  @override
  String get reviewJustSave => 'Само запази';

  @override
  String get reviewCongrats => 'Поздравления! Целта е постигната.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Целта ми беше „$goal“. Изпълних всички показатели, но не я постигнах. Какво се обърка: $note. Направи ми нова цел, която да поправи това.';
  }

  @override
  String get getsFasterWithPractice => 'Става по-бързо с практика';

  @override
  String get getsFasterWithPracticeHint =>
      'Всяко повторение отнема малко по-малко време от предишното (до половината), така че в деня се събират повече';

  @override
  String get eventsLocationAsk =>
      'Къде да търсим събития? Използваме го само за търсене на събития; можете да го промените в Настройки.';

  @override
  String get eventsUseMyLocation => 'Използвай местоположението ми';

  @override
  String get eventsLocationFailed =>
      'Не успяхме да определим местоположението ви. Въведете града си.';

  @override
  String get eventsSearching =>
      'Търсим в мрежата събития за вашите цели… може да отнеме до минута.';

  @override
  String get settingsGroupDay => 'Твоят ден';

  @override
  String get settingsGroupNotifications => 'Известия';

  @override
  String get settingsGroupCalendar => 'Календар и събития';

  @override
  String get settingsGroupAccount => 'Профил и синхронизация';

  @override
  String get settingsGroupApp => 'Приложение';

  @override
  String get eventFinderTitle => 'Търсене на събития';

  @override
  String get eventFinderSearch => 'Търси';

  @override
  String get eventFinderAllGoals => 'Всички цели';

  @override
  String get eventFinderWhen => 'Кога';

  @override
  String get eventFinderWhere => 'Къде';

  @override
  String get eventFinderAnyDay => 'Всеки ден';

  @override
  String get eventFinderWeekdays => 'Дни от седмицата';

  @override
  String get eventFinderPeriod => 'Дати';

  @override
  String get eventFinderThisWeekend => 'Този уикенд';

  @override
  String get eventFinderNext2Weeks => 'Следващите 2 седмици';

  @override
  String get eventFinderThisMonth => 'Този месец';

  @override
  String get eventFinderNext3Months => 'Следващите 3 месеца';

  @override
  String get eventFinderDistance => 'Разстояние';

  @override
  String get eventFinderAnyDistance => 'Всяко разстояние';

  @override
  String eventFinderKm(int km) {
    return '$km км';
  }

  @override
  String get eventFinderList => 'Списък';

  @override
  String get eventFinderMap => 'Карта';

  @override
  String get eventFinderOnline => 'Онлайн';

  @override
  String get eventFinderEmpty =>
      'Изберете кога, къде и кои цели, след това натиснете Търси.';

  @override
  String get eventFinderNoMatch => 'Няма събития, отговарящи на тези филтри.';

  @override
  String eventFinderAway(int km) {
    return 'На $km км';
  }

  @override
  String get eventFinderApply => 'Приложи';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Онлайн или извън картата: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Все още няма събития за тази цел. Натиснете Търси, за да намерите.';

  @override
  String get eventFinderSeeAll => 'Виж всички';

  @override
  String get generateMonth => 'Създай месец';

  @override
  String generateMonthTitle(String month) {
    return 'Планирай $month';
  }

  @override
  String get generateMonthIntro =>
      'Всеки ден от днес до края на месеца се планира като отделен ден: твоите часове, нужните повторения, събитията и шаблонът ти за седмицата. Всеки ден отчита повторенията от предходните дни.';

  @override
  String get generateMonthKeepExisting => 'Запази вече планираните дни';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Планиране на ден $done от $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Планирани дни: $count';
  }

  @override
  String get generateMonthNothing => 'Всеки ден от този месец вече имаше план.';

  @override
  String get settingsWhatsNew => 'Какво ново';

  @override
  String get changelogLoadError =>
      'Новостите не можаха да се заредят. Опитайте отново.';

  @override
  String get changelogViewOnWebsite => 'Вижте на уебсайта';

  @override
  String get settingsFeedback => 'Изпратете отзив / Докладвайте проблем';

  @override
  String get feedbackTypeFeedback => 'Отзив';

  @override
  String get feedbackTypeProblem => 'Проблем';

  @override
  String get feedbackMessage => 'Съобщение';

  @override
  String get feedbackMessageRequired => 'Моля, напишете съобщение.';

  @override
  String get feedbackEmail => 'Имейл за отговор (по избор)';

  @override
  String get feedbackSend => 'Изпрати';

  @override
  String get feedbackSent => 'Благодарим! Съобщението ви е изпратено.';

  @override
  String get feedbackSendError =>
      'Съобщението не можа да бъде изпратено. Опитайте отново.';

  @override
  String get feedbackAttachSettings =>
      'Прикачи настройките на плана ми (анонимизирани)';

  @override
  String get feedbackAttachedPreview => 'Изпраща се със съобщението ви:';

  @override
  String get eventAiButton => 'Опиши събитието ми';

  @override
  String get eventAiTitle => 'Опиши своето събитие';

  @override
  String get eventAiHint =>
      'Напр. Градски маратон на 15 март в 9:00, трябва ми месец за подготовка. Зъболекар следващия петък в 17:00.';

  @override
  String get eventAiFilled => 'Попълнено. Провери и запази.';

  @override
  String get eventAiNoDate => 'Попълнено, но няма дата: избери дата и запази.';

  @override
  String get eventAiNone => 'Не беше открито събитие. Опитай с име и дата.';

  @override
  String get eventAiManyTitle => 'Да добавя ли тези събития?';

  @override
  String eventAiAdded(int count) {
    return 'Добавени събития: $count';
  }

  @override
  String get eventAiChooseDate => 'Избери дата';

  @override
  String get eventAiManual => 'Попълване ръчно';

  @override
  String get eventAiOneTitle => 'Да се добави ли това събитие?';

  @override
  String get eventAiEdit => 'Редактиране';

  @override
  String get catchUpAllDone => 'Всичко готово';

  @override
  String get catchUpAllSkipped => 'Всичко пропуснато';

  @override
  String get indicatorWhen => 'Кога';

  @override
  String get indicatorWhenHint => 'Планът го поставя само в тези часове.';

  @override
  String get whenAnyTime => 'По всяко време';

  @override
  String get whenMorning => 'Сутрин';

  @override
  String get whenAfternoon => 'Следобед';

  @override
  String get whenEvening => 'Вечер';

  @override
  String get whenCustom => 'Избрани часове';

  @override
  String get indicatorWhenTooShort =>
      'Тези часове са по-кратки от едно повторение.';

  @override
  String get indicatorPriority => 'Приоритет в тази цел';

  @override
  String get indicatorPriorityHint =>
      'Идва преди другите показатели на тази цел и първо използва свободното ѝ време. Другите цели не се променят.';

  @override
  String get settingsSameDay => 'Един и същ ден всеки ден';

  @override
  String get settingsSameDayHint =>
      'Новите планове запазват всеки показател в същия час като последния ви подобен ден. Когато един приключи, друг от целта заема мястото му.';

  @override
  String get settingsTheme => 'Външен вид';

  @override
  String get settingsThemeDark => 'Тъмен';

  @override
  String get settingsThemeLight => 'Светъл';

  @override
  String get settingsContactHint =>
      'Нещо не работи или имате идея? Чета всяко съобщение.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Предпочитате имейл? Пишете на $email';
  }

  @override
  String get feedbackSendByEmail => 'Изпратете по имейл';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Няма приложение за имейл. Адресът $email е копиран.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: обратна връзка';

  @override
  String get goalTreeTitle => 'Дърво на целта';

  @override
  String get goalTreeOpen => 'Виж дървото на целта';

  @override
  String get goalTreeOpenHint => 'Накъде отиваш и какво вече си постигнал';

  @override
  String get goalTreeStart => 'Начало';

  @override
  String get goalTreeReached => 'Постигнато';

  @override
  String get goalTreeHere => 'Тук си';

  @override
  String get goalTreeAhead => 'Предстои';

  @override
  String get goalTreeLocked => 'Идва след текущата стъпка';

  @override
  String goalTreeIndicator(String name) {
    return 'Показател: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done от $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Остават $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% от пътя';
  }

  @override
  String get goalTreeHint =>
      'Плъзни, за да се движиш, щипни, за да увеличиш. Докосни стъпка, за да я видиш.';

  @override
  String get goalTreeRecenter => 'Към мястото, където си';

  @override
  String get goalTreeShowAll => 'Виж цялото дърво';

  @override
  String get goalTreeNoPath =>
      'Някои показатели още нямат път, затова клонът им показва само показателя.';

  @override
  String get goalTreeNoJoins =>
      'Показателите ви още не се обединяват, затова всеки корен води направо към целта.';

  @override
  String get goalTreeGenerate => 'Създай път';

  @override
  String get goalTreeGenerated => 'Пътят е създаден';

  @override
  String get goalTreeRegenerate => 'Създай пътя отново';

  @override
  String get goalTreeFixHint => 'Подхожда ли ти тази част?';

  @override
  String get goalTreeAlreadyDone => 'Вече е направено';

  @override
  String get goalTreeTooVague => 'Твърде неясно, раздели го';

  @override
  String get goalTreeNotForMe => 'Не е за мен, друг начин';

  @override
  String get goalTreeUpdated => 'Дървото е обновено';

  @override
  String get goalTreeRebuildTitle => 'Да се раздели ли целта отново?';

  @override
  String get goalTreeRebuildBody =>
      'ИИ прави дървото отново, по най-лесния начин, и частите му заменят показателите на тази цел. Записаният напредък по тях се губи.';

  @override
  String get planGoalsChanged =>
      'Целите ти са се променили, откакто е направен този план, затова някои блокове са за стъпки, които вече не съществуват.';

  @override
  String get planGoalsChangedRemake => 'Направи днешния план отново';

  @override
  String indicatorBy(String date) {
    return 'до $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Изоставане $percent%';
  }
}
