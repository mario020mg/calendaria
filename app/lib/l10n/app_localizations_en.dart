// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Something went wrong. Please try again.';

  @override
  String get offlineBadge => 'Offline · your data is saved on this device';

  @override
  String get activationRecovery => 'Recovery day';

  @override
  String get activationSoft => 'Easy pace';

  @override
  String get activationNormal => 'Normal day';

  @override
  String get activationIntense => 'Intense day';

  @override
  String get activationSprint => 'Sprint mode';

  @override
  String get actionWork => 'Work';

  @override
  String get actionMeeting => 'Meeting';

  @override
  String get actionExercise => 'Exercise';

  @override
  String get actionMeal => 'Meal';

  @override
  String get actionLearning => 'Learning';

  @override
  String get actionAdmin => 'Admin';

  @override
  String get actionCreative => 'Creative';

  @override
  String get actionRest => 'Rest';

  @override
  String get actionFree => 'Free';

  @override
  String get actionCommute => 'Commute';

  @override
  String get actionPersonal => 'Personal';

  @override
  String get slotMorning => 'All morning';

  @override
  String get slotAfternoon => 'All afternoon';

  @override
  String get slotEvening => 'All evening';

  @override
  String get slotAllDay => 'All day';

  @override
  String get navToday => 'Today';

  @override
  String get navObjectives => 'Goals';

  @override
  String get navEvents => 'Events';

  @override
  String get navWeek => 'Week';

  @override
  String get navSettings => 'Settings';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesBody => 'Unsaved changes will be lost.';

  @override
  String get cancel => 'Cancel';

  @override
  String get discard => 'Discard';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyModerate => 'Moderate';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get difficultyVeryHard => 'Very hard';

  @override
  String get difficultyUnreachable => 'Out of reach';

  @override
  String get difficultyTitle => 'Difficulty';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indicators have passed their deadline unfinished.',
      one: '$count indicator has passed its deadline unfinished.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'You have no free time left before $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Until $date you need $pct% of your free time: it doesn\'t fit.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Until $date you\'ll use $pct% of your free time.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events before your deadlines',
      one: '$count event before your deadlines',
      zero: 'No events before your deadlines',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events before your deadlines ($time reserved)',
      one: '$count event before your deadlines ($time reserved)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'You need $time a day';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'You have $time free a day after your fixed schedule';
  }

  @override
  String perDay(Object amount) {
    return '$amount/day';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/day²';
  }

  @override
  String get ofGoal => 'of goal';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Progress speed: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Progress acceleration: $value';
  }

  @override
  String get requiredLabel => 'Required:';

  @override
  String get onTrack => 'On track';

  @override
  String get behind => 'Behind';

  @override
  String get breakdownTitle => 'Today\'s plan';

  @override
  String breakdownShort(Object time) {
    return '$time short · most urgent first';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'You need $needed of $free free';
  }

  @override
  String get breakdownStepTime => 'Time available';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max. $time active';
  }

  @override
  String get breakdownStepReps => 'Today\'s reps';

  @override
  String get breakdownNothingDue => 'Nothing due today';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining left, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Time needed';

  @override
  String breakdownTotal(Object time) {
    return 'Total: $time';
  }

  @override
  String get breakdownStepEvents => 'Events';

  @override
  String get breakdownNoEvents => 'None today';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reserved';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: no duration, you find the time';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prepare $name (in $count days)',
      one: 'Prepare $name (in $count day)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Pending actions for $name';
  }

  @override
  String get breakdownStepFixed => 'Fixed schedule';

  @override
  String get breakdownNoFixed => 'No fixed schedule';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'was due $date';
  }

  @override
  String get breakdownDeadlineToday => 'due today';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'until $date, $count days',
      one: 'until $date, $count day',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Free for indicators';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time events';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fixed';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Not enough time: $time short, most urgent goes first';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Everything fits, $time to spare';
  }

  @override
  String get blockMarkDone => 'Mark as done';

  @override
  String get blockMoveLater => 'Move later';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Move \"$label\" later';
  }

  @override
  String get blockSkip => 'Skip this block';

  @override
  String blockSkipRequest(Object label) {
    return 'Remove the block \"$label\" and fill the gap';
  }

  @override
  String get templatesLoadError =>
      'Couldn\'t load week templates. Please try again.';

  @override
  String get templatesTitle => 'Week template';

  @override
  String get templatesSubtitle => 'Your reference week';

  @override
  String get templatesNew => 'New week template';

  @override
  String get templatesEmpty => 'No week templates.';

  @override
  String get templatesEmptyHint =>
      'Mark your fixed commitments; the daily plan will never overlap them.';

  @override
  String get objectivesLoadError => 'Couldn\'t load goals. Please try again.';

  @override
  String get objectivesCreateWithAi => 'Create with AI';

  @override
  String get objectivesNew => 'New goal';

  @override
  String get objectivesEmpty => 'No goals yet.';

  @override
  String get objectivesEmptyHint => 'Set a measurable goal with a deadline.';

  @override
  String get objectivesWriteSeveralWithAi => 'Write several with AI';

  @override
  String get planMonthly => 'Monthly';

  @override
  String get planMonthlyPrice => '€4.99 / month';

  @override
  String get planMonthlyDetail => 'Cancel anytime.';

  @override
  String get planYearly => 'Yearly';

  @override
  String get planYearlyPrice => '€39.99 / year';

  @override
  String get planYearlyDetail => 'Works out to €3.33 a month.';

  @override
  String get planYearlyBadge => 'Save 33%';

  @override
  String get planLifetime => 'Lifetime';

  @override
  String get planLifetimePrice => '€99.99 once';

  @override
  String get planLifetimeDetail => 'One payment, no renewals.';

  @override
  String get premiumBenefit1 => 'Unlimited AI daily plans';

  @override
  String get premiumBenefit2 => 'Suggestions when a goal falls behind';

  @override
  String get premiumFreePromise =>
      'All planning and reminders stay free forever. Premium only covers DuaStella\'s hosted AI.';

  @override
  String get premiumActivated => 'Premium activated! Thank you.';

  @override
  String get premiumNoPaymentYet =>
      'No payment found yet. If you just paid, wait a few seconds.';

  @override
  String get premiumCheckFailed =>
      'Couldn\'t check the subscription. Check your connection.';

  @override
  String get premiumCompleteInBrowser =>
      'Complete the payment in the browser and come back to the app to activate it.';

  @override
  String get premiumLinkCopied =>
      'Couldn\'t open the browser. Payment link copied to the clipboard.';

  @override
  String get premiumPaymentFailed =>
      'Couldn\'t complete the payment. Please try again.';

  @override
  String get premiumPending =>
      'Google Play is waiting for the payment. Premium turns on as soon as it\'s done.';

  @override
  String get premiumOtherAccount =>
      'This purchase belongs to another DuaStella account. Sign in with that account to use it.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play isn\'t available on this device.';

  @override
  String get premiumManage => 'Manage';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get premiumThanks => 'Thank you for supporting Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return '$plan plan. Thank you for supporting Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Turn your goals into daily reps.';

  @override
  String get processing => 'Processing…';

  @override
  String get continueLabel => 'Continue';

  @override
  String get checking => 'Checking…';

  @override
  String get premiumAlreadyPaid => 'I\'ve already paid: check subscription';

  @override
  String get aiModelEmpty => 'The model can\'t be empty.';

  @override
  String get aiSavedMissingKey =>
      'Settings saved. An API key is still needed to use AI.';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get saveError => 'Couldn\'t save. Please try again.';

  @override
  String get settingsLoadError => 'Couldn\'t load the settings.';

  @override
  String get retry => 'Retry';

  @override
  String get aiProviderTitle => 'AI provider';

  @override
  String get saving => 'Saving…';

  @override
  String get save => 'Save';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API key';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError =>
      'The end of the day must be after its start.';

  @override
  String get settingsUsableHours => 'Usable hours';

  @override
  String get settingsDefaultActivation => 'Default activation';

  @override
  String get settingsAdvanced => 'Advanced options';

  @override
  String get settingsContextSwitches => 'Context switches';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Max per day: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Transition buffer: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energy';

  @override
  String get settingsPeakStart => 'Peak start';

  @override
  String get settingsPeakEnd => 'Peak end';

  @override
  String get settingsValleyStart => 'Low start';

  @override
  String get settingsValleyEnd => 'Low end';

  @override
  String get active => 'Active';

  @override
  String get templateWhatTitle => 'What are you going to do?';

  @override
  String get templateWhatHint => 'e.g. Study for the exam';

  @override
  String get next => 'Next';

  @override
  String get category => 'Category';

  @override
  String get back => 'Back';

  @override
  String get templateWhenTitle => 'At what time?';

  @override
  String get start => 'Start';

  @override
  String get end => 'End';

  @override
  String get endAfterStart => 'The end time must be after the start';

  @override
  String templateOverlaps(Object days) {
    return 'Overlaps an existing block: $days';
  }

  @override
  String get templateRepeatOn => 'Repeat on:';

  @override
  String get confirm => 'Confirm';

  @override
  String get templateNameRequired => 'The week template name is required.';

  @override
  String get templateDeleteTitle => 'Delete week?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" and all its blocks will be deleted forever.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get templateDeleteError =>
      'Couldn\'t delete the week template. Please try again.';

  @override
  String get templateNameHint => 'Week template name…';

  @override
  String get templateDeleteTooltip => 'Delete week template';

  @override
  String get templateNoBlocks => 'No blocks this day';

  @override
  String get templateNoBlocksHint =>
      'Tap \"New block\" to add your fixed commitments.';

  @override
  String get templateDeleteBlock => 'Delete block';

  @override
  String get templateNewBlock => 'New block';

  @override
  String get eventsLoadError => 'Couldn\'t load events. Please try again.';

  @override
  String get eventsSubtitle => 'Important dates of the year';

  @override
  String get eventsNew => 'New event';

  @override
  String get eventsEmpty => 'No annual events';

  @override
  String get eventsEmptyHint =>
      'Add birthdays, anniversaries\nand other recurring dates.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days of preparation',
      one: '$count day of preparation',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions',
      one: '$count action',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'New follow-up action';

  @override
  String get description => 'Description';

  @override
  String get eventPostActionHint => 'e.g. Send a thank-you note';

  @override
  String get eventDeadlineHours => 'Deadline (hours)';

  @override
  String get enterNumberAboveZero => 'Enter a number greater than 0';

  @override
  String get eventActionType => 'Action type';

  @override
  String get add => 'Add';

  @override
  String get eventDelete => 'Delete event';

  @override
  String deleteConfirmBody(Object name) {
    return 'Delete \"$name\"? This can\'t be undone.';
  }

  @override
  String get remove => 'Delete';

  @override
  String get deleteError => 'Couldn\'t delete. Please try again.';

  @override
  String get eventEdit => 'Edit event';

  @override
  String get name => 'Name';

  @override
  String get eventNameHint => 'e.g. Annual meeting';

  @override
  String get requiredField => 'Required';

  @override
  String get eventDate => 'Date';

  @override
  String get eventAnnual => 'Every year';

  @override
  String get eventOneOff => 'Only once';

  @override
  String get eventsSearchNow => 'Search for events now';

  @override
  String eventsSearchDone(int count) {
    return 'Suggested events found: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Add an objective first to search for related events.';

  @override
  String get eventsSearchLimit =>
      'You\'ve reached the event search limit. Try again later.';

  @override
  String get settingsEventLocation => 'Location for events';

  @override
  String get settingsCity => 'City';

  @override
  String get settingsCityHint => 'e.g. Madrid';

  @override
  String get settingsOnlineOnly => 'Online events only';

  @override
  String get eventsSearchError =>
      'Couldn\'t search for events. Please try again.';

  @override
  String get eventsSuggested => 'Suggested';

  @override
  String get eventsSuggestedAdd => 'Add';

  @override
  String get eventsSuggestedAdded => 'Event added to your events';

  @override
  String get eventsSuggestedAddError => 'Couldn\'t add the event.';

  @override
  String get eventsSuggestedOpenLink => 'Open link';

  @override
  String get eventsSuggestedOpenError => 'Couldn\'t open the link.';

  @override
  String get eventSlot => 'Part of the day';

  @override
  String get eventSlotHelper => 'Blocks that part of the day in the plan.';

  @override
  String get eventNoSlot => 'No part of the day';

  @override
  String get duration => 'Duration';

  @override
  String get eventDurationHelper =>
      'That time is reserved in the day\'s plan. No duration: you find the time.';

  @override
  String get noDuration => 'No duration';

  @override
  String get eventDurationCustom => 'Custom…';

  @override
  String get durationHoursLabel => 'Hours';

  @override
  String get durationMinutesLabel => 'Minutes';

  @override
  String get eventDurationInvalid => 'Enter a duration between 1 min and 24 h';

  @override
  String get eventPrepDaysLabel => 'Preparation days';

  @override
  String get enterNumberAtLeastZero => 'Enter a number ≥ 0';

  @override
  String get moreOptions => 'More options';

  @override
  String get goalColor => 'Goal color';

  @override
  String get eventMinActivation => 'Minimum activation level';

  @override
  String get eventNoMinimum => 'No minimum';

  @override
  String get notes => 'Notes';

  @override
  String get eventPostActions => 'Follow-up actions';

  @override
  String eventHoursAfter(Object hours) {
    return '${hours}h after';
  }

  @override
  String get eventDeletePostAction => 'Delete follow-up action';

  @override
  String get eventAddPostAction => 'Add follow-up action';

  @override
  String get upcomingLoadError =>
      'Couldn\'t load the coming months. Please try again.';

  @override
  String get upcomingTitle => 'Coming months';

  @override
  String get upcomingLegendEvent => 'Event';

  @override
  String get upcomingLegendPlan => 'Saved plan';

  @override
  String get upcomingLegendFinish => 'Indicator completed';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Completes its reps on $date';
  }

  @override
  String get upcomingNoEvents => 'No events this month';

  @override
  String get builderNoneFound =>
      'I didn\'t find any goals in the text. Try saying a bit more about each one.';

  @override
  String get builderIntro =>
      'Write your goals however they come: one per line or all together. The AI creates each one with its indicators.';

  @override
  String get builderHint =>
      'Lose 5 kg before summer\nRead 12 books this year\nLearn to swim front crawl';

  @override
  String get builderCreating => 'Creating…';

  @override
  String get builderCreate => 'Create goals';

  @override
  String get builderReviewIntro =>
      'Remove the ones you don\'t want. You can edit each one later.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Create $count goals',
      one: 'Create $count goal',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Write again';

  @override
  String get builderRemove => 'Remove goal';

  @override
  String untilDate(Object date) {
    return 'until $date';
  }

  @override
  String get stepByStep => 'Step by step';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Deadline passed — you still need $amount of \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'You need $amount/day on \"$name\" to make it in time.';
  }

  @override
  String get reloadError => 'Couldn\'t reload. Please try again.';

  @override
  String get valueLogged => 'Value logged';

  @override
  String get invalidNumber => 'Invalid number';

  @override
  String get indicatorUpdated => 'Indicator updated';

  @override
  String get objectiveDelete => 'Delete goal';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Delete \"$name\", its indicators and all its history?';
  }

  @override
  String get objectiveEdit => 'Edit goal';

  @override
  String get logProgress => 'Log progress';

  @override
  String get value => 'Value';

  @override
  String get enterValue => 'Enter a value';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get indicators => 'Indicators';

  @override
  String stepNumber(Object number) {
    return 'Step $number';
  }

  @override
  String get currentLabel => 'Current:';

  @override
  String get history => 'History';

  @override
  String get noEntriesYet => 'No entries yet';

  @override
  String get currentValue => 'Current value';

  @override
  String afterStep(Object name) {
    return 'After: $name';
  }

  @override
  String get completed => 'Completed';

  @override
  String get currentStep => 'Current step';

  @override
  String otherwiseDelays(Object name) {
    return 'Otherwise it delays \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'The indicator\'s deadline can\'t be after the goal\'s';

  @override
  String get addAtLeastOneIndicator =>
      'Add at least one indicator to save the goal';

  @override
  String get duplicateIndicatorNames => 'Some indicators have the same name';

  @override
  String get fillBeforeGenerating =>
      'Fill in name, unit and goal before generating.';

  @override
  String get goalMustBeNumber => 'The goal must be a valid number.';

  @override
  String get replaceIndicatorsTitle => 'Replace indicators?';

  @override
  String get replaceIndicatorsBody =>
      'This will replace the current indicators with the ones the AI suggests.';

  @override
  String get replace => 'Replace';

  @override
  String get theGoal => 'The goal';

  @override
  String get objectiveNameHint => 'Get abs, €50k, A partner…';

  @override
  String get objectiveDescriptionHint =>
      'What does this goal change in your life?';

  @override
  String get unit => 'Unit';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Goal';

  @override
  String get mustBeAboveZero => 'Must be greater than 0';

  @override
  String get deadline => 'Deadline';

  @override
  String get initialValue => 'Initial value';

  @override
  String get initialValueHint => 'Optional — log the starting point now.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Actions that make reaching your goal inevitable.';

  @override
  String get noIndicatorsWarning =>
      'No indicators — the plan won\'t know what to schedule.';

  @override
  String get stepByStepHint =>
      'One after another, in this order: the next starts when the previous one ends.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get createGoal => 'Create goal';

  @override
  String indicatorNumber(Object number) {
    return 'Indicator $number';
  }

  @override
  String get moveStepUp => 'Move step up';

  @override
  String get moveStepDown => 'Move step down';

  @override
  String get deleteIndicator => 'Delete indicator';

  @override
  String get indicatorNameHint => '10,000 chess puzzles';

  @override
  String get actionDescription => 'Action description';

  @override
  String get actionDescriptionHint => 'Solve tactics puzzles on Lichess';

  @override
  String get indicatorUnitHint => 'puzzles, books…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Invalid';

  @override
  String get current => 'Current';

  @override
  String get minutesPerUnit => 'Minutes per unit';

  @override
  String get minutesPerUnitHint => 'e.g. 3 min per puzzle';

  @override
  String get indicatorDeadline => 'Indicator deadline';

  @override
  String get oncePerDay => 'Once a day';

  @override
  String get oncePerDayHint =>
      'At most one rep a day, for daily habits like drinking 2 l of water';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Show the introduction';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSignedOut =>
      'Optional. Needed for Premium, so it works on all your devices.';

  @override
  String get accountSignIn => 'Sign in';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteConfirm =>
      'Delete your account? A running Premium subscription is cancelled and your account is removed from the server. Your plans stay on this device.';

  @override
  String get accountDeleted => 'Account deleted.';

  @override
  String get accountDeleteError => 'Couldn’t delete the account. Try again.';

  @override
  String accountSignedInAs(Object email) {
    return 'Signed in as $email';
  }

  @override
  String get signInIntro =>
      'Sign in with your email and password. New here? Choose a password of at least 8 characters and create your account.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Send code';

  @override
  String signInCodeSent(Object email) {
    return 'We sent a 6-digit code to $email. Enter it below.';
  }

  @override
  String get signInCode => '6-digit code';

  @override
  String get signInResend => 'Send a new code';

  @override
  String get signInChangeEmail => 'Use another email';

  @override
  String get signInErrorEmail => 'Enter a valid email.';

  @override
  String get signInErrorCode => 'That code is wrong or has expired.';

  @override
  String get signInErrorTooSoon =>
      'Wait a minute before asking for another code.';

  @override
  String get signInErrorTooMany =>
      'Too many attempts. Ask for a new code later.';

  @override
  String get signInErrorUnavailable =>
      'Sign-in isn’t available right now. Try again later.';

  @override
  String get signInErrorNetwork =>
      'Couldn’t reach the server. Check your connection.';

  @override
  String get signInPassword => 'Password';

  @override
  String get signInCreateAccount => 'Create account';

  @override
  String get signInUseCode => 'Email me a code instead';

  @override
  String get signInErrorPassword => 'Wrong email or password.';

  @override
  String get signInErrorPasswordLength =>
      'The password needs at least 8 characters.';

  @override
  String get signInErrorExists =>
      'There’s already an account with this email. Sign in with its password.';

  @override
  String get premiumSignInNeeded =>
      'Sign in to use Premium: it stays with your account on all your devices.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizes your day from your objectives, your dates, your routine and your energy. It uses AI to build your plans.';

  @override
  String get howtoWelcomeText =>
      'Here’s how to use it in 3 quick steps: write your objectives, put your fixed week and add your events of the year. Then the app plans each day for you.';

  @override
  String get howtoObjectivesTitle => '1. Write your objectives';

  @override
  String howtoObjectivesText(Object tab) {
    return 'In “$tab” you write what you want to achieve and by when, for example “read 12 books by December”. The app works out how much to do each day.';
  }

  @override
  String get howtoWeekTitle => '2. Put your fixed week';

  @override
  String howtoWeekText(Object tab) {
    return 'In “$tab” you put your fixed week: work, classes, gym, family… Every daily plan respects those hours.';
  }

  @override
  String get howtoEventsTitle => '3. Add your events of the year';

  @override
  String howtoEventsText(Object tab) {
    return 'In “$tab” you add birthdays, exams or renewals. The app gets you ready before and reminds you of what comes after.';
  }

  @override
  String get howtoTodayTitle => 'Your plan, every day';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'In “$tab” you get the day’s plan: tap “$button”, mark each block as done and adjust it whenever plans change.';
  }

  @override
  String get howtoNotifTitle => 'Reminders';

  @override
  String get howtoNotifText =>
      'Allow notifications and the app will let you know when each block of your plan starts.';

  @override
  String get howtoNotifAllow => 'Allow notifications';

  @override
  String get howtoNotifAllowed => 'Notifications allowed.';

  @override
  String get howtoNotifLater => 'You can turn reminders on later in Settings.';

  @override
  String get howtoAccountTitle => 'Your account (optional)';

  @override
  String get howtoAccountText =>
      'You can use the app without an account. For Premium (AI plans and real events for your goals), create a free account with Google or your email.';

  @override
  String get howtoStartSetup => 'Start setup';

  @override
  String guideStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get guideObjectivesTitle => 'Write your objectives here';

  @override
  String get guideObjectivesText =>
      'Tap + at the top and write what you want to achieve and by when.';

  @override
  String get guideEventsTitle => 'Put your events of the year here';

  @override
  String get guideEventsText =>
      'Tap + at the top and add birthdays, exams or renewals.';

  @override
  String get guideTodayStepTitle => 'Create your day';

  @override
  String guideTodayStepText(String button) {
    return 'Tap “$button” and the app will build today’s plan from everything you’ve set up.';
  }

  @override
  String get guideTodayTitle => 'All set!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'This is “$tab”: tap “$button” to get today’s plan. You’ll get a reminder when each thing starts.';
  }

  @override
  String get guideWaiting => 'Add at least one to continue.';

  @override
  String get guideSkipStep => 'Skip';

  @override
  String get guideDone => 'Done';

  @override
  String get guideExit => 'Close the guide';

  @override
  String get settingsWakeTime => 'Wake-up time';

  @override
  String get settingsBedTime => 'Bedtime';

  @override
  String get settingsPlanFrom => 'Plan from';

  @override
  String get settingsPlanUntil => 'Plan until';

  @override
  String get settingsWindowOutsideDay =>
      'The plannable hours must fall between your wake-up time and bedtime.';

  @override
  String get guideObjectivesWaiting =>
      'Add an objective with a deadline and a metric to continue.';

  @override
  String get settingsNotifications => 'Reminders';

  @override
  String get settingsNotificationsHint =>
      'A notification when each block of your plan starts.';

  @override
  String get settingsCalendarSync => 'Calendar sync';

  @override
  String get settingsCalendarSyncHint =>
      'Off by default. Uses the Google, Apple or Outlook calendars on this phone.';

  @override
  String get settingsCalendarRead => 'Read my calendars';

  @override
  String get settingsCalendarReadHint =>
      'Your plan never overlaps your meetings.';

  @override
  String get settingsCalendarWrite => 'Write the plan to a DuaStella calendar';

  @override
  String get settingsCalendarCleanupTitle => 'Delete the DuaStella calendar?';

  @override
  String get settingsCalendarCleanupBody =>
      'The plan is no longer written to it. Delete the DuaStella calendar and its events from this phone? Your other calendars are not changed.';

  @override
  String get settingsCalendarCleanupKeep => 'Keep it';

  @override
  String get settingsCalendarWriteHint =>
      'Your other calendars are never changed.';

  @override
  String get settingsCalendarPick => 'Calendars to check';

  @override
  String get settingsCalendarNoAccess =>
      'No access to your calendars. Tap to allow it.';

  @override
  String get todayExternalEventLabel => 'Calendar event';

  @override
  String get blockEventLabel => 'Event';

  @override
  String get todayExternalEventBusy => 'Busy';

  @override
  String get settingsCoachMode => 'Gentle coach';

  @override
  String get settingsCoachModeHint =>
      'For when getting started is hard: a heads-up 5 minutes before each block and a \"still on it?\" check when it ends.';

  @override
  String get syncKeyTitle => 'Sync encryption';

  @override
  String get syncKeySignedOut =>
      'Sign in to set up end-to-end encrypted sync between your devices.';

  @override
  String get syncKeyNone =>
      'Your data is encrypted on this device before it’s synced, with a key only your devices hold. Create the key on your first device, then enter the same one on the others.';

  @override
  String get syncKeyCreate => 'Create key';

  @override
  String get syncKeyEnter => 'I already have a key';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Key set on this device · fingerprint $fingerprint. Every device with the same key shows the same fingerprint.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'This device couldn’t store the key securely. Enter it again after restarting the app.';

  @override
  String get syncKeyOffline =>
      'Offline. The key stays on this device and is used once you\'re back online.';

  @override
  String get syncKeyRemove => 'Remove key from this device';

  @override
  String get syncKeyRemoveConfirm =>
      'Sync stops on this device until you enter the key again. Your data here isn’t deleted.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'This is your recovery code. Write it down or keep it in a password manager: you’ll need it on your other devices, and nobody, not even we, can recover it. You can replace it with your own passphrase of at least $count characters.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Enter the recovery code or passphrase you created on your first device.';

  @override
  String get syncKeyField => 'Recovery code or passphrase';

  @override
  String get syncKeyCopy => 'Copy';

  @override
  String get syncKeyCopied => 'Copied';

  @override
  String get syncKeySavedCheck => 'I’ve saved it somewhere safe';

  @override
  String syncKeyTooShort(Object count) {
    return 'Use at least $count characters.';
  }

  @override
  String get syncKeyDeriving => 'Creating the key…';

  @override
  String get syncKeyError => 'Couldn’t create the key. Try again.';

  @override
  String get syncTitle => 'Sync';

  @override
  String get syncSwitchHint =>
      'Encrypt your plans, objectives, events and settings on this device and sync them with your other devices.';

  @override
  String get syncNever => 'Not synced yet';

  @override
  String syncLastSync(Object time) {
    return 'Last synced $time';
  }

  @override
  String get syncSyncing => 'Syncing…';

  @override
  String get syncNow => 'Sync now';

  @override
  String syncPending(Object count) {
    return 'Changes waiting to be sent: $count';
  }

  @override
  String get syncSignedOut => 'Sign in to sync between your devices.';

  @override
  String get syncNeedsKey => 'Set up the sync key below to start syncing.';

  @override
  String get syncOffline =>
      'Offline. Your changes are saved on this device and will be sent when you’re back online.';

  @override
  String syncWrongKey(Object count) {
    return 'Changes from another device that couldn’t be decrypted: $count. Check that every device shows the same key fingerprint.';
  }

  @override
  String get syncStorageFull => 'Your account’s sync storage is full.';

  @override
  String get syncServerError => 'Sync failed. It will try again shortly.';

  @override
  String get privacyHeadline => 'Your data stays yours';

  @override
  String get privacyOfflineTitle => 'Works offline';

  @override
  String get privacyOfflineText =>
      'The whole app runs on your device. Plan your day, edit goals and get reminders with no connection; changes sync when you’re back online.';

  @override
  String get privacySyncTitle => 'Syncs privately';

  @override
  String get privacySyncText =>
      'Your phone, computer and browser share the same plans, end-to-end encrypted with a key only your devices hold. Our server stores data it cannot read.';

  @override
  String get privacyKeyTitle => 'Your AI key never leaves your device';

  @override
  String get privacyKeyText =>
      'Bring your own AI key: it stays in your device’s secure storage and goes only to your AI provider, never to our server and never into sync.';

  @override
  String get signInTitle => 'Sign in or create account';

  @override
  String get signInAccountIntro =>
      'Creating an account and signing in are the same step: the first time, your account is created. Your plans stay on this phone.';

  @override
  String get signInWithGoogle => 'Continue with Google';

  @override
  String get signInOr => 'or';

  @override
  String get signInWithEmail => 'Continue with email';

  @override
  String get notifChannelName => 'Plan reminders';

  @override
  String get notifChannelDescription =>
      'A notification when each block of your daily plan starts.';

  @override
  String get notifDefaultTitle => 'Time for your next block';

  @override
  String notifBody(Object start, Object end) {
    return 'Now: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Starting in 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Still on it?';

  @override
  String get notifActionDone => 'Done';

  @override
  String get notifActionMoveLater => 'Move to later';

  @override
  String get progressAndDate => 'Progress and date';

  @override
  String get planLoadError => 'Couldn\'t load the plan. Please try again.';

  @override
  String get pickDay => 'Pick a day';

  @override
  String get blockStateSaveError =>
      'Couldn\'t save the block\'s state. Please try again.';

  @override
  String get indicatorProgressSaveError =>
      'Couldn\'t save the indicator\'s progress. Please try again.';

  @override
  String get dataLoadError => 'Couldn\'t load data. Please try again.';

  @override
  String get generatePlanToday => 'Generate today\'s plan';

  @override
  String generatePlanForDate(Object date) {
    return 'Generate plan for $date';
  }

  @override
  String get activationLevel => 'Activation level';

  @override
  String get noWeekTemplate => 'No week template';

  @override
  String get restrictionsToday => 'Today\'s restrictions (optional)';

  @override
  String restrictionsForDate(Object date) {
    return 'Restrictions for $date (optional)';
  }

  @override
  String get restrictionsHint =>
      'E.g.: No meetings before 10… (read by the AI)';

  @override
  String get generatePlan => 'Generate plan';

  @override
  String get startOverTitle => 'Start over?';

  @override
  String get startOverBody => 'The current plan will be replaced.';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get noPlanToday => 'No plan for today';

  @override
  String noPlanForDate(Object date) {
    return 'No plan for $date';
  }

  @override
  String get noPlanHint => 'Generate a personalised plan\nto start your day.';

  @override
  String get generating => 'Generating…';

  @override
  String get generateMyPlanToday => 'Generate my plan for today';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generate my plan for $date';
  }

  @override
  String timeRemaining(Object time) {
    return '$time of plan left';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done of $total blocks',
      one: '$done of $total block',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Doesn\'t fit today';

  @override
  String get addError => 'Couldn\'t add. Please try again.';

  @override
  String get onlyTodayBlocks => 'You can only tick off today\'s blocks.';

  @override
  String get howThisScheduleWasMade => 'How this schedule was made';

  @override
  String get adjusting => 'Adjusting…';

  @override
  String get adjustPlan => 'Adjust plan';

  @override
  String get adjustHint => 'E.g.: Move exercise to the afternoon, add a nap…';

  @override
  String get applyAdjustment => 'Apply adjustment';

  @override
  String get startOver => 'Start over';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'A block overlapped the fixed commitment (\"$description\", $time) and was removed.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'A fixed commitment (\"$description\", $time) was moved, shortened or removed by the AI; it was restored automatically.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Your schedule is full today: find a slot for \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocks that weren\'t your indicators were removed.',
      one: '$count block that wasn\'t one of your indicators was removed.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'No API key is set for $provider. Add it in Settings to generate plans with AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'The AI returned a response in an unexpected format. Please try again.';

  @override
  String errorAiService(Object code) {
    return 'The AI service returned an error (code $code). Please try again in a few minutes.';
  }

  @override
  String get errorAiUnreadable =>
      'The AI returned a response that couldn\'t be understood. Please try again.';

  @override
  String get errorAiTimeout =>
      'The AI request took too long. Please try again.';

  @override
  String get errorAiConnection =>
      'Couldn\'t connect to the AI service. Check your internet connection and try again.';

  @override
  String get errorUnexpected =>
      'An unexpected error occurred. Please try again.';

  @override
  String warnActivationRaised(Object level) {
    return 'Activation level raised to \"$level\" because of an upcoming event.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'The indicators need ${needed}min today but only ${available}min are available; ${missing}min short.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Context switches: $count (max $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Active time (${active}min) below the minimum (${min}min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Active time (${active}min) above the maximum (${max}min).';
  }

  @override
  String get localPlanReasoning =>
      'Schedule made in the app, without AI: first your fixed commitments and events; then each goal in one straight block, the furthest behind first';

  @override
  String localPlanPeak(Object time) {
    return ', mental work in your energy peak ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' and exercise in your energy low ($time)';
  }

  @override
  String get templateAiButton => 'Write my schedule';

  @override
  String get templateAiTitle => 'Describe your fixed schedule';

  @override
  String get templateAiHint =>
      'E.g. Work 8:00–17:00 Monday to Friday, gym Tuesday and Thursday 19:00–20:30';

  @override
  String get templateAiCreate => 'Create blocks';

  @override
  String templateAiAdded(int count) {
    return 'Blocks added: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Not added because they overlap: $count';
  }

  @override
  String get templateAiNone => 'No schedule found. Try with days and times.';

  @override
  String get templateAiOrImage =>
      'Or add a photo or screenshot of your timetable.';

  @override
  String get templateAiGallery => 'Gallery';

  @override
  String get templateAiCamera => 'Camera';

  @override
  String get templateAiImageAdded => 'Image added';

  @override
  String get templateAiImageRemove => 'Remove image';

  @override
  String get eventsSearchPremiumOnly =>
      'You need Premium to use this feature. Premium finds real events near you related to your goals.';

  @override
  String get eventsSearchSeePremium => 'See Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Events for your goals';

  @override
  String get eventsPremiumTeaserText =>
      'With Premium you get to know all the real events related to your goals (tournaments, language exchanges, races…) near you or online, with their date and link, and add them to your plan in one tap.';

  @override
  String get aiChoiceTitle => 'Which AI do you want to use?';

  @override
  String get aiChoiceText => 'You can change it at any time in Settings → AI.';

  @override
  String get aiModeDuaStella => 'DuaStella AI';

  @override
  String get aiModeDuaStellaText =>
      'Nothing to set up: the AI runs on our server. Needs an account and Premium.';

  @override
  String get aiModeOwnKey => 'My own key';

  @override
  String get aiModeOwnKeyText =>
      'Paste your Anthropic or OpenAI key. You pay for it, and it is only stored on this phone.';

  @override
  String get aiModeLater => 'Later';

  @override
  String get aiModeLaterText =>
      'The app works without AI, with plans made by rules. You can change it in Settings → AI.';

  @override
  String get aiKeyCheck => 'Check and save';

  @override
  String get aiKeyChecking => 'Checking…';

  @override
  String get aiKeyValid => 'Key works and is saved';

  @override
  String get aiKeyInvalid => 'That key doesn\'t work. Check it and try again.';

  @override
  String get errorAiOff =>
      'No AI chosen. Pick one in Settings → AI to use this.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStella AI needs an account. Sign in from Settings.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStella AI is part of Premium. Get Premium or use your own key in Settings → AI.';

  @override
  String get notNow => 'Not now';

  @override
  String get planFree => 'Free';

  @override
  String get planFreeDetail =>
      'Goals, routines, yearly dates, daily plans and reminders, free forever. Plans by rules or with your own key.';

  @override
  String get onboardingAccountRequiredTitle => 'Your account';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStella AI runs on our server, so it needs an account. Sign in with Google or with your email.';

  @override
  String get onboardingPlansTitle => 'Choose your plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStella AI needs Premium. Choose another AI option.';

  @override
  String get onboardingSignInTitle => 'Create your account';

  @override
  String get onboardingSignInText =>
      'Sign in to start. Your first AI example is on us.';

  @override
  String get demoTitle => 'What\'s one goal you have?';

  @override
  String get demoText =>
      'Anything: big, small or a bit silly. Write it and see how DuaStella would make it happen.';

  @override
  String get demoHint => 'e.g. Speak Italian before summer';

  @override
  String get demoButton => 'Show me';

  @override
  String get demoLoading => 'Planning your goal…';

  @override
  String demoBy(String date) {
    return 'By $date';
  }

  @override
  String get demoMetricsTitle => 'Metrics you can act on';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min each';
  }

  @override
  String get demoStepsTitle => 'Steps';

  @override
  String get demoSavedForLater =>
      'When you set up your objectives, this one will be ready to save.';

  @override
  String get demoUsed => 'You\'ve already used your free example.';

  @override
  String get demoError =>
      'We couldn\'t build your example. Try again, or write your goal another way.';

  @override
  String get demoSkip => 'Skip';

  @override
  String get starterTitle => 'Start from a template';

  @override
  String get starterHint => 'One tap fills it in. Change anything, then save.';

  @override
  String get starterHoursApplied => 'Filled in. Check the times and save.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Office 9–17';

  @override
  String get starterShift => 'Shift worker (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Classes';

  @override
  String get starterBlockShift => 'Shift';

  @override
  String get starterObjLanguage => 'Learn a language';

  @override
  String get starterObjRun => 'Run a 10K';

  @override
  String get starterObjExam => 'Pass an exam';

  @override
  String get starterObjReading => 'Read 6 books';

  @override
  String get starterMetricLessons => 'Language lessons';

  @override
  String get starterMetricRuns => 'Training runs';

  @override
  String get starterMetricStudy => 'Study sessions';

  @override
  String get starterMetricReading => 'Reading sessions';

  @override
  String get starterUnitLessons => 'lessons';

  @override
  String get starterUnitRuns => 'runs';

  @override
  String get starterUnitSessions => 'sessions';

  @override
  String get starterUnitBooks => 'books';

  @override
  String get guideFreeTimeTotal => 'a week to work on your objectives';

  @override
  String get guideFitTitle => 'Do your objectives fit?';

  @override
  String get guideFitFits =>
      'They fit. Your plans will spread the work over your free time.';

  @override
  String get guideFitTight =>
      'It\'s tight. It can work, but with little margin: any lost day will cost you.';

  @override
  String get guideFitNoFit =>
      'They don\'t fit as they are. Move a deadline later, lower a target or remove an objective.';

  @override
  String get guideFitReview => 'Review objectives';

  @override
  String get guideContinueAnyway => 'Continue anyway';

  @override
  String get demoUnavailable =>
      'The AI example isn\'t available right now. Tap Skip to continue: you can set up your objectives later.';

  @override
  String get demoBusy =>
      'The AI is busy right now. Try again in a minute, or tap Skip.';

  @override
  String get demoLoadingProfile =>
      'Picturing someone who has already reached it…';

  @override
  String get demoLoadingActions =>
      'Turning it into actions you can repeat and measure…';

  @override
  String get demoLoadingSteps => 'Putting the steps in order…';

  @override
  String get introHoursTitle => 'When does your day start and end?';

  @override
  String get introHoursText =>
      'Tap to set when you wake up and when you go to bed.';

  @override
  String get introHoursAwake => 'awake every day';

  @override
  String get introHoursNote =>
      'Your plans start 30 minutes after you wake up and end 30 minutes before bed. You can fine-tune it in Settings.';

  @override
  String get introHoursTooShort =>
      'Leave at least 2 hours between waking up and going to bed.';

  @override
  String get introWeekTitle => 'What does your usual week look like?';

  @override
  String introWeekText(String tab) {
    return 'Pick the one closest to yours. You can change every block later in “$tab”.';
  }

  @override
  String get introWeekExisting =>
      'You already have a fixed week. You can adjust its blocks here or later.';

  @override
  String get introWeekAdjust => 'Adjust blocks';

  @override
  String introGoalNeeds(String goal, String time) {
    return '“$goal” needs about $time a week.';
  }

  @override
  String get introGoalFits => 'It fits, with room to spare.';

  @override
  String get introGoalTight =>
      'It fits, but only just: any lost day will cost you.';

  @override
  String get introGoalNoFit =>
      'It doesn\'t fit as it is. When you save it you can move the deadline later or lower the target.';

  @override
  String get aiRecommended => 'Recommended';

  @override
  String get recapTitle => 'Yesterday\'s progress';

  @override
  String get recapIntro =>
      'Here\'s what you did yesterday and how much closer it brought you:';

  @override
  String recapReps(String done, String progress) {
    return '$done yesterday · now $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · goal $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% closer to the goal';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% closer to this indicator\'s target';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Goal · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Let\'s go';

  @override
  String get catchUpTitle => 'Catch up';

  @override
  String get catchUpIntro =>
      'How did these blocks from the last few days go? Your progress is corrected before today is planned.';

  @override
  String get catchUpDone => 'Done';

  @override
  String get catchUpPart => 'Part';

  @override
  String get catchUpSkipped => 'Skipped';

  @override
  String catchUpReps(String count) {
    return '$count reps planned';
  }

  @override
  String get catchUpRepsDone => 'Reps done';

  @override
  String get catchUpContinue => 'Plan today';

  @override
  String get reviewChip => 'Indicators done · how did it go?';

  @override
  String get reviewAchievedChip => 'Achieved';

  @override
  String get reviewMissedChip => 'Not reached';

  @override
  String get reviewTitle => 'All indicators done 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Did you reach “$goal”?';
  }

  @override
  String get reviewYes => 'Yes, I reached it';

  @override
  String get reviewNo => 'Not quite';

  @override
  String get reviewWhatWrong => 'What went wrong?';

  @override
  String get reviewWhatWrongHint =>
      'E.g. I did every lesson but still can\'t hold a conversation';

  @override
  String get reviewNewWithAi => 'New goal with AI';

  @override
  String get reviewRetry => 'Try again myself';

  @override
  String get reviewJustSave => 'Just save';

  @override
  String get reviewCongrats => 'Congratulations! Goal achieved.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'My goal was “$goal”. I finished all its indicators but didn\'t reach it. What went wrong: $note. Make me a new goal that fixes that.';
  }

  @override
  String get getsFasterWithPractice => 'Gets faster with practice';

  @override
  String get getsFasterWithPracticeHint =>
      'Each rep takes a bit less time than the last (down to half), so more fit in a day';

  @override
  String get eventsLocationAsk =>
      'Where should we look for events? We only use it for event searches; you can change it in Settings.';

  @override
  String get eventsUseMyLocation => 'Use my location';

  @override
  String get eventsLocationFailed =>
      'Couldn\'t get your location. Type your city instead.';

  @override
  String get eventsSearching =>
      'Searching the web for events for your goals… this can take up to a minute.';

  @override
  String get settingsGroupDay => 'Your day';

  @override
  String get settingsGroupNotifications => 'Notifications';

  @override
  String get settingsGroupCalendar => 'Calendar & events';

  @override
  String get settingsGroupAccount => 'Account & sync';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Find events';

  @override
  String get eventFinderSearch => 'Search';

  @override
  String get eventFinderAllGoals => 'All goals';

  @override
  String get eventFinderWhen => 'When';

  @override
  String get eventFinderWhere => 'Where';

  @override
  String get eventFinderAnyDay => 'Any day';

  @override
  String get eventFinderWeekdays => 'Days of the week';

  @override
  String get eventFinderPeriod => 'Dates';

  @override
  String get eventFinderThisWeekend => 'This weekend';

  @override
  String get eventFinderNext2Weeks => 'Next 2 weeks';

  @override
  String get eventFinderThisMonth => 'This month';

  @override
  String get eventFinderNext3Months => 'Next 3 months';

  @override
  String get eventFinderDistance => 'Distance';

  @override
  String get eventFinderAnyDistance => 'Any distance';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'List';

  @override
  String get eventFinderMap => 'Map';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Choose when, where and which goals, then tap Search.';

  @override
  String get eventFinderNoMatch => 'No events match these filters.';

  @override
  String eventFinderAway(int km) {
    return '$km km away';
  }

  @override
  String get eventFinderApply => 'Apply';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online or not on the map: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'No events for this goal yet. Tap Search to look for some.';

  @override
  String get eventFinderSeeAll => 'See all';

  @override
  String get generateMonth => 'Generate month';

  @override
  String generateMonthTitle(String month) {
    return 'Plan $month';
  }

  @override
  String get generateMonthIntro =>
      'Every day from today to the end of the month is planned like a single day: your hours, the reps due, events and your week template. Each day counts the reps of the days before it.';

  @override
  String get generateMonthKeepExisting => 'Keep days already planned';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planning day $done of $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Days planned: $count';
  }

  @override
  String get generateMonthNothing =>
      'Every day of this month already had a plan.';

  @override
  String get settingsWhatsNew => 'What\'s new';

  @override
  String get changelogLoadError =>
      'Couldn\'t load what\'s new. Please try again.';

  @override
  String get changelogViewOnWebsite => 'View on the website';

  @override
  String get settingsFeedback => 'Send feedback / Report a problem';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Message';

  @override
  String get feedbackMessageRequired => 'Please write a message.';

  @override
  String get feedbackEmail => 'Reply email (optional)';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSent => 'Thanks! Your message was sent.';

  @override
  String get feedbackSendError =>
      'Couldn\'t send your message. Please try again.';

  @override
  String get feedbackAttachSettings => 'Attach my plan settings (anonymised)';

  @override
  String get feedbackAttachedPreview => 'Sent with your message:';

  @override
  String get eventAiButton => 'Write my event';

  @override
  String get eventAiTitle => 'Describe your event';

  @override
  String get eventAiHint =>
      'E.g. City marathon on 15 March at 9:00, I need a month to prepare. Dentist next Friday at 17:00.';

  @override
  String get eventAiFilled => 'Filled in. Check it and save.';

  @override
  String get eventAiNoDate =>
      'Filled in, but there was no date: choose one and save.';

  @override
  String get eventAiNone =>
      'Couldn\'t find an event there. Try with a name and a date.';

  @override
  String get eventAiManyTitle => 'Add these events?';

  @override
  String eventAiAdded(int count) {
    return 'Events added: $count';
  }

  @override
  String get eventAiChooseDate => 'Choose a date';

  @override
  String get eventAiManual => 'Fill it in manually';

  @override
  String get eventAiOneTitle => 'Add this event?';

  @override
  String get eventAiEdit => 'Edit';

  @override
  String get catchUpAllDone => 'All done';

  @override
  String get catchUpAllSkipped => 'All skipped';

  @override
  String get indicatorWhen => 'When';

  @override
  String get indicatorWhenHint => 'The plan only places it in these hours.';

  @override
  String get whenAnyTime => 'Any time';

  @override
  String get whenMorning => 'Morning';

  @override
  String get whenAfternoon => 'Afternoon';

  @override
  String get whenEvening => 'Evening';

  @override
  String get whenCustom => 'Custom hours';

  @override
  String get indicatorWhenTooShort => 'These hours are shorter than one rep.';

  @override
  String get indicatorPriority => 'Priority in this goal';

  @override
  String get indicatorPriorityHint =>
      'It goes before this goal\'s other indicators and uses the goal\'s free time first. Other goals are not affected.';

  @override
  String get settingsSameDay => 'Same day every day';

  @override
  String get settingsSameDayHint =>
      'New plans keep each indicator at the same time as your last similar day. When one is finished, another from its goal takes its place.';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsContactHint =>
      'Something not working, or an idea? I read every message.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Prefer email? Write to $email';
  }

  @override
  String get feedbackSendByEmail => 'Send by email instead';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'No email app found. The address $email was copied.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Goal tree';

  @override
  String get goalTreeOpen => 'See the goal tree';

  @override
  String get goalTreeOpenHint =>
      'Where you\'re heading and what you\'ve already got';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Reached';

  @override
  String get goalTreeHere => 'You\'re here';

  @override
  String get goalTreeAhead => 'Coming up';

  @override
  String get goalTreeLocked => 'Comes after the current step';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicator: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done of $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return '$left $unit to go';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% of the way';
  }

  @override
  String get goalTreeHint =>
      'Drag to move around, pinch to zoom. Tap a step to see it.';

  @override
  String get goalTreeRecenter => 'Go to where you are';

  @override
  String get goalTreeShowAll => 'See the whole tree';

  @override
  String get goalTreeNoPath =>
      'Some indicators don\'t have a path yet, so their branch only shows the indicator.';

  @override
  String get goalTreeNoJoins =>
      'Your indicators don\'t join up yet, so every root runs straight to the goal.';

  @override
  String get goalTreeGenerate => 'Generate path';

  @override
  String get goalTreeGenerated => 'Path created';

  @override
  String get goalTreeRegenerate => 'Regenerate path';

  @override
  String get goalTreeFixHint => 'Does this part fit you?';

  @override
  String get goalTreeAlreadyDone => 'Already done';

  @override
  String get goalTreeTooVague => 'Too vague, split it';

  @override
  String get goalTreeNotForMe => 'Not for me, another way';

  @override
  String get goalTreeUpdated => 'Tree updated';

  @override
  String get goalTreeRebuildTitle => 'Break the goal down again?';

  @override
  String get goalTreeRebuildBody =>
      'The AI makes the tree again, the easiest way it can, and its parts replace this goal\'s indicators. Progress logged on them is lost.';

  @override
  String get planGoalsChanged =>
      'Your goals changed since this plan was made, so some blocks are for steps that no longer exist.';

  @override
  String get planGoalsChangedRemake => 'Make today\'s plan again';

  @override
  String indicatorBy(String date) {
    return 'by $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Behind by $percent%';
  }
}
