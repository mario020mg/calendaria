import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mt.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('ga'),
    Locale('hr'),
    Locale('hu'),
    Locale('it'),
    Locale('lt'),
    Locale('lv'),
    Locale('mt'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendaria Duastella'**
  String get appTitle;

  /// No description provided for @errorFallback.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorFallback;

  /// No description provided for @offlineBadge.
  ///
  /// In en, this message translates to:
  /// **'Offline · your data is saved on this device'**
  String get offlineBadge;

  /// No description provided for @activationRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery day'**
  String get activationRecovery;

  /// No description provided for @activationSoft.
  ///
  /// In en, this message translates to:
  /// **'Easy pace'**
  String get activationSoft;

  /// No description provided for @activationNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal day'**
  String get activationNormal;

  /// No description provided for @activationIntense.
  ///
  /// In en, this message translates to:
  /// **'Intense day'**
  String get activationIntense;

  /// No description provided for @activationSprint.
  ///
  /// In en, this message translates to:
  /// **'Sprint mode'**
  String get activationSprint;

  /// No description provided for @actionWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get actionWork;

  /// No description provided for @actionMeeting.
  ///
  /// In en, this message translates to:
  /// **'Meeting'**
  String get actionMeeting;

  /// No description provided for @actionExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get actionExercise;

  /// No description provided for @actionMeal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get actionMeal;

  /// No description provided for @actionLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get actionLearning;

  /// No description provided for @actionAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get actionAdmin;

  /// No description provided for @actionCreative.
  ///
  /// In en, this message translates to:
  /// **'Creative'**
  String get actionCreative;

  /// No description provided for @actionRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get actionRest;

  /// No description provided for @actionFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get actionFree;

  /// No description provided for @actionCommute.
  ///
  /// In en, this message translates to:
  /// **'Commute'**
  String get actionCommute;

  /// No description provided for @actionPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get actionPersonal;

  /// No description provided for @slotMorning.
  ///
  /// In en, this message translates to:
  /// **'All morning'**
  String get slotMorning;

  /// No description provided for @slotAfternoon.
  ///
  /// In en, this message translates to:
  /// **'All afternoon'**
  String get slotAfternoon;

  /// No description provided for @slotEvening.
  ///
  /// In en, this message translates to:
  /// **'All evening'**
  String get slotEvening;

  /// No description provided for @slotAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get slotAllDay;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navObjectives.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get navObjectives;

  /// No description provided for @navEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get navEvents;

  /// No description provided for @navWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get navWeek;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @discardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes will be lost.'**
  String get discardChangesBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get difficultyModerate;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyVeryHard.
  ///
  /// In en, this message translates to:
  /// **'Very hard'**
  String get difficultyVeryHard;

  /// No description provided for @difficultyUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Out of reach'**
  String get difficultyUnreachable;

  /// No description provided for @difficultyTitle.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyTitle;

  /// No description provided for @difficultyOverdue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} indicator has passed its deadline unfinished.} other{{count} indicators have passed their deadline unfinished.}}'**
  String difficultyOverdue(int count);

  /// No description provided for @difficultyNoFreeTime.
  ///
  /// In en, this message translates to:
  /// **'You have no free time left before {date}.'**
  String difficultyNoFreeTime(Object date);

  /// No description provided for @difficultyOverLoad.
  ///
  /// In en, this message translates to:
  /// **'Until {date} you need {pct}% of your free time: it doesn\'t fit.'**
  String difficultyOverLoad(Object date, Object pct);

  /// No description provided for @difficultyLoad.
  ///
  /// In en, this message translates to:
  /// **'Until {date} you\'ll use {pct}% of your free time.'**
  String difficultyLoad(Object date, Object pct);

  /// No description provided for @difficultyEvents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No events before your deadlines} =1{{count} event before your deadlines} other{{count} events before your deadlines}}'**
  String difficultyEvents(int count);

  /// No description provided for @difficultyEventsReserved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} event before your deadlines ({time} reserved)} other{{count} events before your deadlines ({time} reserved)}}'**
  String difficultyEventsReserved(int count, Object time);

  /// No description provided for @difficultyNeededPerDay.
  ///
  /// In en, this message translates to:
  /// **'You need {time} a day'**
  String difficultyNeededPerDay(Object time);

  /// No description provided for @difficultyFreePerDay.
  ///
  /// In en, this message translates to:
  /// **'You have {time} free a day after your fixed schedule'**
  String difficultyFreePerDay(Object time);

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'{amount}/day'**
  String perDay(Object amount);

  /// No description provided for @perDaySquared.
  ///
  /// In en, this message translates to:
  /// **'{amount}/day²'**
  String perDaySquared(Object amount);

  /// No description provided for @ofGoal.
  ///
  /// In en, this message translates to:
  /// **'of goal'**
  String get ofGoal;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @progressSpeed.
  ///
  /// In en, this message translates to:
  /// **'Progress speed: {value}'**
  String progressSpeed(Object value);

  /// No description provided for @progressAcceleration.
  ///
  /// In en, this message translates to:
  /// **'Progress acceleration: {value}'**
  String progressAcceleration(Object value);

  /// No description provided for @requiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Required:'**
  String get requiredLabel;

  /// No description provided for @onTrack.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get onTrack;

  /// No description provided for @behind.
  ///
  /// In en, this message translates to:
  /// **'Behind'**
  String get behind;

  /// No description provided for @breakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get breakdownTitle;

  /// No description provided for @breakdownShort.
  ///
  /// In en, this message translates to:
  /// **'{time} short · most urgent first'**
  String breakdownShort(Object time);

  /// No description provided for @breakdownNeeded.
  ///
  /// In en, this message translates to:
  /// **'You need {needed} of {free} free'**
  String breakdownNeeded(Object needed, Object free);

  /// No description provided for @breakdownStepTime.
  ///
  /// In en, this message translates to:
  /// **'Time available'**
  String get breakdownStepTime;

  /// No description provided for @breakdownMaxActive.
  ///
  /// In en, this message translates to:
  /// **'{level}: max. {time} active'**
  String breakdownMaxActive(Object level, Object time);

  /// No description provided for @breakdownStepReps.
  ///
  /// In en, this message translates to:
  /// **'Today\'s reps'**
  String get breakdownStepReps;

  /// No description provided for @breakdownNothingDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing due today'**
  String get breakdownNothingDue;

  /// No description provided for @breakdownRepsLine.
  ///
  /// In en, this message translates to:
  /// **'{name}: {reps} ({remaining} left, {deadline})'**
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline);

  /// No description provided for @breakdownStepNeeded.
  ///
  /// In en, this message translates to:
  /// **'Time needed'**
  String get breakdownStepNeeded;

  /// No description provided for @breakdownTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {time}'**
  String breakdownTotal(Object time);

  /// No description provided for @breakdownStepEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get breakdownStepEvents;

  /// No description provided for @breakdownNoEvents.
  ///
  /// In en, this message translates to:
  /// **'None today'**
  String get breakdownNoEvents;

  /// No description provided for @breakdownEventReserved.
  ///
  /// In en, this message translates to:
  /// **'{name}: {time} reserved'**
  String breakdownEventReserved(Object name, Object time);

  /// No description provided for @breakdownEventNoDuration.
  ///
  /// In en, this message translates to:
  /// **'{name}: no duration, you find the time'**
  String breakdownEventNoDuration(Object name);

  /// No description provided for @breakdownEventPrep.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Prepare {name} (in {count} day)} other{Prepare {name} (in {count} days)}}'**
  String breakdownEventPrep(Object name, int count);

  /// No description provided for @breakdownEventPostActions.
  ///
  /// In en, this message translates to:
  /// **'Pending actions for {name}'**
  String breakdownEventPostActions(Object name);

  /// No description provided for @breakdownStepFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed schedule'**
  String get breakdownStepFixed;

  /// No description provided for @breakdownNoFixed.
  ///
  /// In en, this message translates to:
  /// **'No fixed schedule'**
  String get breakdownNoFixed;

  /// No description provided for @breakdownDeadlinePassed.
  ///
  /// In en, this message translates to:
  /// **'was due {date}'**
  String breakdownDeadlinePassed(Object date);

  /// No description provided for @breakdownDeadlineToday.
  ///
  /// In en, this message translates to:
  /// **'due today'**
  String get breakdownDeadlineToday;

  /// No description provided for @breakdownDeadlineUntil.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{until {date}, {count} day} other{until {date}, {count} days}}'**
  String breakdownDeadlineUntil(Object date, int count);

  /// No description provided for @breakdownFreeForIndicators.
  ///
  /// In en, this message translates to:
  /// **'Free for indicators'**
  String get breakdownFreeForIndicators;

  /// No description provided for @breakdownMinusEvents.
  ///
  /// In en, this message translates to:
  /// **'{time} events'**
  String breakdownMinusEvents(Object time);

  /// No description provided for @breakdownMinusFixed.
  ///
  /// In en, this message translates to:
  /// **'{time} fixed'**
  String breakdownMinusFixed(Object time);

  /// No description provided for @breakdownNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Not enough time: {time} short, most urgent goes first'**
  String breakdownNotEnough(Object time);

  /// No description provided for @breakdownAllFits.
  ///
  /// In en, this message translates to:
  /// **'Everything fits, {time} to spare'**
  String breakdownAllFits(Object time);

  /// No description provided for @blockMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get blockMarkDone;

  /// No description provided for @blockMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get blockMoveLater;

  /// No description provided for @blockMoveLaterRequest.
  ///
  /// In en, this message translates to:
  /// **'Move \"{label}\" later'**
  String blockMoveLaterRequest(Object label);

  /// No description provided for @blockSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this block'**
  String get blockSkip;

  /// No description provided for @blockSkipRequest.
  ///
  /// In en, this message translates to:
  /// **'Remove the block \"{label}\" and fill the gap'**
  String blockSkipRequest(Object label);

  /// No description provided for @templatesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load week templates. Please try again.'**
  String get templatesLoadError;

  /// No description provided for @templatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Week template'**
  String get templatesTitle;

  /// No description provided for @templatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your reference week'**
  String get templatesSubtitle;

  /// No description provided for @templatesNew.
  ///
  /// In en, this message translates to:
  /// **'New week template'**
  String get templatesNew;

  /// No description provided for @templatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No week templates.'**
  String get templatesEmpty;

  /// No description provided for @templatesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Mark your fixed commitments; the daily plan will never overlap them.'**
  String get templatesEmptyHint;

  /// No description provided for @objectivesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load goals. Please try again.'**
  String get objectivesLoadError;

  /// No description provided for @objectivesCreateWithAi.
  ///
  /// In en, this message translates to:
  /// **'Create with AI'**
  String get objectivesCreateWithAi;

  /// No description provided for @objectivesNew.
  ///
  /// In en, this message translates to:
  /// **'New goal'**
  String get objectivesNew;

  /// No description provided for @objectivesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No goals yet.'**
  String get objectivesEmpty;

  /// No description provided for @objectivesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Set a measurable goal with a deadline.'**
  String get objectivesEmptyHint;

  /// No description provided for @objectivesWriteSeveralWithAi.
  ///
  /// In en, this message translates to:
  /// **'Write several with AI'**
  String get objectivesWriteSeveralWithAi;

  /// No description provided for @planMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get planMonthly;

  /// No description provided for @planMonthlyPrice.
  ///
  /// In en, this message translates to:
  /// **'€4.99 / month'**
  String get planMonthlyPrice;

  /// No description provided for @planMonthlyDetail.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime.'**
  String get planMonthlyDetail;

  /// No description provided for @planYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get planYearly;

  /// No description provided for @planYearlyPrice.
  ///
  /// In en, this message translates to:
  /// **'€39.99 / year'**
  String get planYearlyPrice;

  /// No description provided for @planYearlyDetail.
  ///
  /// In en, this message translates to:
  /// **'Works out to €3.33 a month.'**
  String get planYearlyDetail;

  /// No description provided for @planYearlyBadge.
  ///
  /// In en, this message translates to:
  /// **'Save 33%'**
  String get planYearlyBadge;

  /// No description provided for @planLifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get planLifetime;

  /// No description provided for @planLifetimePrice.
  ///
  /// In en, this message translates to:
  /// **'€99.99 once'**
  String get planLifetimePrice;

  /// No description provided for @planLifetimeDetail.
  ///
  /// In en, this message translates to:
  /// **'One payment, no renewals.'**
  String get planLifetimeDetail;

  /// No description provided for @premiumBenefit1.
  ///
  /// In en, this message translates to:
  /// **'Unlimited AI daily plans'**
  String get premiumBenefit1;

  /// No description provided for @premiumBenefit2.
  ///
  /// In en, this message translates to:
  /// **'Suggestions when a goal falls behind'**
  String get premiumBenefit2;

  /// No description provided for @premiumFreePromise.
  ///
  /// In en, this message translates to:
  /// **'All planning and reminders stay free forever. Premium only covers DuaStella\'s hosted AI.'**
  String get premiumFreePromise;

  /// No description provided for @premiumActivated.
  ///
  /// In en, this message translates to:
  /// **'Premium activated! Thank you.'**
  String get premiumActivated;

  /// No description provided for @premiumNoPaymentYet.
  ///
  /// In en, this message translates to:
  /// **'No payment found yet. If you just paid, wait a few seconds.'**
  String get premiumNoPaymentYet;

  /// No description provided for @premiumCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check the subscription. Check your connection.'**
  String get premiumCheckFailed;

  /// No description provided for @premiumCompleteInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Complete the payment in the browser and come back to the app to activate it.'**
  String get premiumCompleteInBrowser;

  /// No description provided for @premiumLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser. Payment link copied to the clipboard.'**
  String get premiumLinkCopied;

  /// No description provided for @premiumPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the payment. Please try again.'**
  String get premiumPaymentFailed;

  /// No description provided for @premiumPending.
  ///
  /// In en, this message translates to:
  /// **'Google Play is waiting for the payment. Premium turns on as soon as it\'s done.'**
  String get premiumPending;

  /// No description provided for @premiumOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'This purchase belongs to another DuaStella account. Sign in with that account to use it.'**
  String get premiumOtherAccount;

  /// No description provided for @premiumStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play isn\'t available on this device.'**
  String get premiumStoreUnavailable;

  /// No description provided for @premiumManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get premiumManage;

  /// No description provided for @premiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premiumActive;

  /// No description provided for @premiumThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for supporting Calendaria Duastella.'**
  String get premiumThanks;

  /// No description provided for @premiumThanksPlan.
  ///
  /// In en, this message translates to:
  /// **'{plan} plan. Thank you for supporting Calendaria Duastella.'**
  String premiumThanksPlan(Object plan);

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendaria Duastella Premium'**
  String get premiumTitle;

  /// No description provided for @premiumHeadline.
  ///
  /// In en, this message translates to:
  /// **'Turn your goals into daily reps.'**
  String get premiumHeadline;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get processing;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checking;

  /// No description provided for @premiumAlreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'I\'ve already paid: check subscription'**
  String get premiumAlreadyPaid;

  /// No description provided for @aiModelEmpty.
  ///
  /// In en, this message translates to:
  /// **'The model can\'t be empty.'**
  String get aiModelEmpty;

  /// No description provided for @aiSavedMissingKey.
  ///
  /// In en, this message translates to:
  /// **'Settings saved. An API key is still needed to use AI.'**
  String get aiSavedMissingKey;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @saveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get saveError;

  /// No description provided for @settingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the settings.'**
  String get settingsLoadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @aiProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'AI provider'**
  String get aiProviderTitle;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @aiApiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'{provider} API key'**
  String aiApiKeyLabel(Object provider);

  /// No description provided for @aiModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get aiModelLabel;

  /// No description provided for @settingsWindowError.
  ///
  /// In en, this message translates to:
  /// **'The end of the day must be after its start.'**
  String get settingsWindowError;

  /// No description provided for @settingsUsableHours.
  ///
  /// In en, this message translates to:
  /// **'Usable hours'**
  String get settingsUsableHours;

  /// No description provided for @settingsDefaultActivation.
  ///
  /// In en, this message translates to:
  /// **'Default activation'**
  String get settingsDefaultActivation;

  /// No description provided for @settingsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get settingsAdvanced;

  /// No description provided for @settingsContextSwitches.
  ///
  /// In en, this message translates to:
  /// **'Context switches'**
  String get settingsContextSwitches;

  /// No description provided for @settingsMaxPerDay.
  ///
  /// In en, this message translates to:
  /// **'Max per day: {count}'**
  String settingsMaxPerDay(Object count);

  /// No description provided for @settingsTransitionBuffer.
  ///
  /// In en, this message translates to:
  /// **'Transition buffer: {minutes} min'**
  String settingsTransitionBuffer(Object minutes);

  /// No description provided for @settingsEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get settingsEnergy;

  /// No description provided for @settingsPeakStart.
  ///
  /// In en, this message translates to:
  /// **'Peak start'**
  String get settingsPeakStart;

  /// No description provided for @settingsPeakEnd.
  ///
  /// In en, this message translates to:
  /// **'Peak end'**
  String get settingsPeakEnd;

  /// No description provided for @settingsValleyStart.
  ///
  /// In en, this message translates to:
  /// **'Low start'**
  String get settingsValleyStart;

  /// No description provided for @settingsValleyEnd.
  ///
  /// In en, this message translates to:
  /// **'Low end'**
  String get settingsValleyEnd;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @templateWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you going to do?'**
  String get templateWhatTitle;

  /// No description provided for @templateWhatHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Study for the exam'**
  String get templateWhatHint;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @templateWhenTitle.
  ///
  /// In en, this message translates to:
  /// **'At what time?'**
  String get templateWhenTitle;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @endAfterStart.
  ///
  /// In en, this message translates to:
  /// **'The end time must be after the start'**
  String get endAfterStart;

  /// No description provided for @templateOverlaps.
  ///
  /// In en, this message translates to:
  /// **'Overlaps an existing block: {days}'**
  String templateOverlaps(Object days);

  /// No description provided for @templateRepeatOn.
  ///
  /// In en, this message translates to:
  /// **'Repeat on:'**
  String get templateRepeatOn;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @templateNameRequired.
  ///
  /// In en, this message translates to:
  /// **'The week template name is required.'**
  String get templateNameRequired;

  /// No description provided for @templateDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete week?'**
  String get templateDeleteTitle;

  /// No description provided for @templateDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" and all its blocks will be deleted forever.'**
  String templateDeleteBody(Object name);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @templateDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the week template. Please try again.'**
  String get templateDeleteError;

  /// No description provided for @templateNameHint.
  ///
  /// In en, this message translates to:
  /// **'Week template name…'**
  String get templateNameHint;

  /// No description provided for @templateDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete week template'**
  String get templateDeleteTooltip;

  /// No description provided for @templateNoBlocks.
  ///
  /// In en, this message translates to:
  /// **'No blocks this day'**
  String get templateNoBlocks;

  /// No description provided for @templateNoBlocksHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"New block\" to add your fixed commitments.'**
  String get templateNoBlocksHint;

  /// No description provided for @templateDeleteBlock.
  ///
  /// In en, this message translates to:
  /// **'Delete block'**
  String get templateDeleteBlock;

  /// No description provided for @templateNewBlock.
  ///
  /// In en, this message translates to:
  /// **'New block'**
  String get templateNewBlock;

  /// No description provided for @eventsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load events. Please try again.'**
  String get eventsLoadError;

  /// No description provided for @eventsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Important dates of the year'**
  String get eventsSubtitle;

  /// No description provided for @eventsNew.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get eventsNew;

  /// No description provided for @eventsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No annual events'**
  String get eventsEmpty;

  /// No description provided for @eventsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add birthdays, anniversaries\nand other recurring dates.'**
  String get eventsEmptyHint;

  /// No description provided for @eventsPrepDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day of preparation} other{{count} days of preparation}}'**
  String eventsPrepDays(int count);

  /// No description provided for @eventsActionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} action} other{{count} actions}}'**
  String eventsActionsCount(int count);

  /// No description provided for @eventNewPostAction.
  ///
  /// In en, this message translates to:
  /// **'New follow-up action'**
  String get eventNewPostAction;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @eventPostActionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Send a thank-you note'**
  String get eventPostActionHint;

  /// No description provided for @eventDeadlineHours.
  ///
  /// In en, this message translates to:
  /// **'Deadline (hours)'**
  String get eventDeadlineHours;

  /// No description provided for @enterNumberAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a number greater than 0'**
  String get enterNumberAboveZero;

  /// No description provided for @eventActionType.
  ///
  /// In en, this message translates to:
  /// **'Action type'**
  String get eventActionType;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @eventDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete event'**
  String get eventDelete;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This can\'t be undone.'**
  String deleteConfirmBody(Object name);

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get remove;

  /// No description provided for @deleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete. Please try again.'**
  String get deleteError;

  /// No description provided for @eventEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get eventEdit;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @eventNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Annual meeting'**
  String get eventNameHint;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @eventDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get eventDate;

  /// No description provided for @eventAnnual.
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get eventAnnual;

  /// No description provided for @eventOneOff.
  ///
  /// In en, this message translates to:
  /// **'Only once'**
  String get eventOneOff;

  /// No description provided for @eventsSearchNow.
  ///
  /// In en, this message translates to:
  /// **'Search for events now'**
  String get eventsSearchNow;

  /// No description provided for @eventsSearchDone.
  ///
  /// In en, this message translates to:
  /// **'Suggested events found: {count}'**
  String eventsSearchDone(int count);

  /// No description provided for @eventsSearchNoObjectives.
  ///
  /// In en, this message translates to:
  /// **'Add an objective first to search for related events.'**
  String get eventsSearchNoObjectives;

  /// No description provided for @eventsSearchLimit.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the event search limit. Try again later.'**
  String get eventsSearchLimit;

  /// No description provided for @settingsEventLocation.
  ///
  /// In en, this message translates to:
  /// **'Location for events'**
  String get settingsEventLocation;

  /// No description provided for @settingsCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get settingsCity;

  /// No description provided for @settingsCityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Madrid'**
  String get settingsCityHint;

  /// No description provided for @settingsOnlineOnly.
  ///
  /// In en, this message translates to:
  /// **'Online events only'**
  String get settingsOnlineOnly;

  /// No description provided for @eventsSearchError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for events. Please try again.'**
  String get eventsSearchError;

  /// No description provided for @eventsSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get eventsSuggested;

  /// No description provided for @eventsSuggestedAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get eventsSuggestedAdd;

  /// No description provided for @eventsSuggestedAdded.
  ///
  /// In en, this message translates to:
  /// **'Event added to your events'**
  String get eventsSuggestedAdded;

  /// No description provided for @eventsSuggestedAddError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the event.'**
  String get eventsSuggestedAddError;

  /// No description provided for @eventsSuggestedOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get eventsSuggestedOpenLink;

  /// No description provided for @eventsSuggestedOpenError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link.'**
  String get eventsSuggestedOpenError;

  /// No description provided for @eventSlot.
  ///
  /// In en, this message translates to:
  /// **'Part of the day'**
  String get eventSlot;

  /// No description provided for @eventSlotHelper.
  ///
  /// In en, this message translates to:
  /// **'Blocks that part of the day in the plan.'**
  String get eventSlotHelper;

  /// No description provided for @eventNoSlot.
  ///
  /// In en, this message translates to:
  /// **'No part of the day'**
  String get eventNoSlot;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @eventDurationHelper.
  ///
  /// In en, this message translates to:
  /// **'That time is reserved in the day\'s plan. No duration: you find the time.'**
  String get eventDurationHelper;

  /// No description provided for @noDuration.
  ///
  /// In en, this message translates to:
  /// **'No duration'**
  String get noDuration;

  /// No description provided for @eventDurationCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get eventDurationCustom;

  /// No description provided for @durationHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get durationHoursLabel;

  /// No description provided for @durationMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get durationMinutesLabel;

  /// No description provided for @eventDurationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a duration between 1 min and 24 h'**
  String get eventDurationInvalid;

  /// No description provided for @eventPrepDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Preparation days'**
  String get eventPrepDaysLabel;

  /// No description provided for @enterNumberAtLeastZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a number ≥ 0'**
  String get enterNumberAtLeastZero;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @goalColor.
  ///
  /// In en, this message translates to:
  /// **'Goal color'**
  String get goalColor;

  /// No description provided for @eventMinActivation.
  ///
  /// In en, this message translates to:
  /// **'Minimum activation level'**
  String get eventMinActivation;

  /// No description provided for @eventNoMinimum.
  ///
  /// In en, this message translates to:
  /// **'No minimum'**
  String get eventNoMinimum;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @eventPostActions.
  ///
  /// In en, this message translates to:
  /// **'Follow-up actions'**
  String get eventPostActions;

  /// No description provided for @eventHoursAfter.
  ///
  /// In en, this message translates to:
  /// **'{hours}h after'**
  String eventHoursAfter(Object hours);

  /// No description provided for @eventDeletePostAction.
  ///
  /// In en, this message translates to:
  /// **'Delete follow-up action'**
  String get eventDeletePostAction;

  /// No description provided for @eventAddPostAction.
  ///
  /// In en, this message translates to:
  /// **'Add follow-up action'**
  String get eventAddPostAction;

  /// No description provided for @upcomingLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the coming months. Please try again.'**
  String get upcomingLoadError;

  /// No description provided for @upcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming months'**
  String get upcomingTitle;

  /// No description provided for @upcomingLegendEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get upcomingLegendEvent;

  /// No description provided for @upcomingLegendPlan.
  ///
  /// In en, this message translates to:
  /// **'Saved plan'**
  String get upcomingLegendPlan;

  /// No description provided for @upcomingLegendFinish.
  ///
  /// In en, this message translates to:
  /// **'Indicator completed'**
  String get upcomingLegendFinish;

  /// No description provided for @upcomingFinishesOn.
  ///
  /// In en, this message translates to:
  /// **'Completes its reps on {date}'**
  String upcomingFinishesOn(Object date);

  /// No description provided for @upcomingNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events this month'**
  String get upcomingNoEvents;

  /// No description provided for @builderNoneFound.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t find any goals in the text. Try saying a bit more about each one.'**
  String get builderNoneFound;

  /// No description provided for @builderIntro.
  ///
  /// In en, this message translates to:
  /// **'Write your goals however they come: one per line or all together. The AI creates each one with its indicators.'**
  String get builderIntro;

  /// No description provided for @builderHint.
  ///
  /// In en, this message translates to:
  /// **'Lose 5 kg before summer\nRead 12 books this year\nLearn to swim front crawl'**
  String get builderHint;

  /// No description provided for @builderCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get builderCreating;

  /// No description provided for @builderCreate.
  ///
  /// In en, this message translates to:
  /// **'Create goals'**
  String get builderCreate;

  /// No description provided for @builderReviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Remove the ones you don\'t want. You can edit each one later.'**
  String get builderReviewIntro;

  /// No description provided for @builderCreateCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Create {count} goal} other{Create {count} goals}}'**
  String builderCreateCount(int count);

  /// No description provided for @builderRewrite.
  ///
  /// In en, this message translates to:
  /// **'Write again'**
  String get builderRewrite;

  /// No description provided for @builderRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get builderRemove;

  /// No description provided for @untilDate.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String untilDate(Object date);

  /// No description provided for @stepByStep.
  ///
  /// In en, this message translates to:
  /// **'Step by step'**
  String get stepByStep;

  /// No description provided for @pacingOverdue.
  ///
  /// In en, this message translates to:
  /// **'Deadline passed — you still need {amount} of \"{name}\".'**
  String pacingOverdue(Object amount, Object name);

  /// No description provided for @pacingNeeded.
  ///
  /// In en, this message translates to:
  /// **'You need {amount}/day on \"{name}\" to make it in time.'**
  String pacingNeeded(Object amount, Object name);

  /// No description provided for @reloadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reload. Please try again.'**
  String get reloadError;

  /// No description provided for @valueLogged.
  ///
  /// In en, this message translates to:
  /// **'Value logged'**
  String get valueLogged;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidNumber;

  /// No description provided for @indicatorUpdated.
  ///
  /// In en, this message translates to:
  /// **'Indicator updated'**
  String get indicatorUpdated;

  /// No description provided for @objectiveDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete goal'**
  String get objectiveDelete;

  /// No description provided for @objectiveDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\", its indicators and all its history?'**
  String objectiveDeleteBody(Object name);

  /// No description provided for @objectiveEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get objectiveEdit;

  /// No description provided for @logProgress.
  ///
  /// In en, this message translates to:
  /// **'Log progress'**
  String get logProgress;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @enterValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a value'**
  String get enterValue;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @indicators.
  ///
  /// In en, this message translates to:
  /// **'Indicators'**
  String get indicators;

  /// No description provided for @stepNumber.
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String stepNumber(Object number);

  /// No description provided for @currentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current:'**
  String get currentLabel;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @noEntriesYet.
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get noEntriesYet;

  /// No description provided for @currentValue.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get currentValue;

  /// No description provided for @afterStep.
  ///
  /// In en, this message translates to:
  /// **'After: {name}'**
  String afterStep(Object name);

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @currentStep.
  ///
  /// In en, this message translates to:
  /// **'Current step'**
  String get currentStep;

  /// No description provided for @otherwiseDelays.
  ///
  /// In en, this message translates to:
  /// **'Otherwise it delays \"{name}\".'**
  String otherwiseDelays(Object name);

  /// No description provided for @metricDeadlineAfterObjective.
  ///
  /// In en, this message translates to:
  /// **'The indicator\'s deadline can\'t be after the goal\'s'**
  String get metricDeadlineAfterObjective;

  /// No description provided for @addAtLeastOneIndicator.
  ///
  /// In en, this message translates to:
  /// **'Add at least one indicator to save the goal'**
  String get addAtLeastOneIndicator;

  /// No description provided for @duplicateIndicatorNames.
  ///
  /// In en, this message translates to:
  /// **'Some indicators have the same name'**
  String get duplicateIndicatorNames;

  /// No description provided for @fillBeforeGenerating.
  ///
  /// In en, this message translates to:
  /// **'Fill in name, unit and goal before generating.'**
  String get fillBeforeGenerating;

  /// No description provided for @goalMustBeNumber.
  ///
  /// In en, this message translates to:
  /// **'The goal must be a valid number.'**
  String get goalMustBeNumber;

  /// No description provided for @replaceIndicatorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace indicators?'**
  String get replaceIndicatorsTitle;

  /// No description provided for @replaceIndicatorsBody.
  ///
  /// In en, this message translates to:
  /// **'This will replace the current indicators with the ones the AI suggests.'**
  String get replaceIndicatorsBody;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @theGoal.
  ///
  /// In en, this message translates to:
  /// **'The goal'**
  String get theGoal;

  /// No description provided for @objectiveNameHint.
  ///
  /// In en, this message translates to:
  /// **'Get abs, €50k, A partner…'**
  String get objectiveNameHint;

  /// No description provided for @objectiveDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What does this goal change in your life?'**
  String get objectiveDescriptionHint;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @unitHint.
  ///
  /// In en, this message translates to:
  /// **'€, kg, /10…'**
  String get unitHint;

  /// No description provided for @goalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goalLabel;

  /// No description provided for @mustBeAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than 0'**
  String get mustBeAboveZero;

  /// No description provided for @deadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get deadline;

  /// No description provided for @initialValue.
  ///
  /// In en, this message translates to:
  /// **'Initial value'**
  String get initialValue;

  /// No description provided for @initialValueHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — log the starting point now.'**
  String get initialValueHint;

  /// No description provided for @ai.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get ai;

  /// No description provided for @indicatorsHint.
  ///
  /// In en, this message translates to:
  /// **'Actions that make reaching your goal inevitable.'**
  String get indicatorsHint;

  /// No description provided for @noIndicatorsWarning.
  ///
  /// In en, this message translates to:
  /// **'No indicators — the plan won\'t know what to schedule.'**
  String get noIndicatorsWarning;

  /// No description provided for @stepByStepHint.
  ///
  /// In en, this message translates to:
  /// **'One after another, in this order: the next starts when the previous one ends.'**
  String get stepByStepHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @createGoal.
  ///
  /// In en, this message translates to:
  /// **'Create goal'**
  String get createGoal;

  /// No description provided for @indicatorNumber.
  ///
  /// In en, this message translates to:
  /// **'Indicator {number}'**
  String indicatorNumber(Object number);

  /// No description provided for @moveStepUp.
  ///
  /// In en, this message translates to:
  /// **'Move step up'**
  String get moveStepUp;

  /// No description provided for @moveStepDown.
  ///
  /// In en, this message translates to:
  /// **'Move step down'**
  String get moveStepDown;

  /// No description provided for @deleteIndicator.
  ///
  /// In en, this message translates to:
  /// **'Delete indicator'**
  String get deleteIndicator;

  /// No description provided for @indicatorNameHint.
  ///
  /// In en, this message translates to:
  /// **'10,000 chess puzzles'**
  String get indicatorNameHint;

  /// No description provided for @actionDescription.
  ///
  /// In en, this message translates to:
  /// **'Action description'**
  String get actionDescription;

  /// No description provided for @actionDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Solve tactics puzzles on Lichess'**
  String get actionDescriptionHint;

  /// No description provided for @indicatorUnitHint.
  ///
  /// In en, this message translates to:
  /// **'puzzles, books…'**
  String get indicatorUnitHint;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get invalid;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @minutesPerUnit.
  ///
  /// In en, this message translates to:
  /// **'Minutes per unit'**
  String get minutesPerUnit;

  /// No description provided for @minutesPerUnitHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3 min per puzzle'**
  String get minutesPerUnitHint;

  /// No description provided for @indicatorDeadline.
  ///
  /// In en, this message translates to:
  /// **'Indicator deadline'**
  String get indicatorDeadline;

  /// No description provided for @oncePerDay.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get oncePerDay;

  /// No description provided for @oncePerDayHint.
  ///
  /// In en, this message translates to:
  /// **'At most one rep a day, for daily habits like drinking 2 l of water'**
  String get oncePerDayHint;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Calendaria Duastella'**
  String get onboardingWelcomeTitle;

  /// No description provided for @settingsShowIntro.
  ///
  /// In en, this message translates to:
  /// **'Show the introduction'**
  String get settingsShowIntro;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @accountSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Optional. Needed for Premium, so it works on all your devices.'**
  String get accountSignedOut;

  /// No description provided for @accountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get accountSignIn;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// No description provided for @accountDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// No description provided for @accountDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete your account? A running Premium subscription is cancelled and your account is removed from the server. Your plans stay on this device.'**
  String get accountDeleteConfirm;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted.'**
  String get accountDeleted;

  /// No description provided for @accountDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete the account. Try again.'**
  String get accountDeleteError;

  /// No description provided for @accountSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String accountSignedInAs(Object email);

  /// No description provided for @signInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your email and password. New here? Choose a password of at least 8 characters and create your account.'**
  String get signInIntro;

  /// No description provided for @signInEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signInEmail;

  /// No description provided for @signInSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get signInSendCode;

  /// No description provided for @signInCodeSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}. Enter it below.'**
  String signInCodeSent(Object email);

  /// No description provided for @signInCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get signInCode;

  /// No description provided for @signInResend.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get signInResend;

  /// No description provided for @signInChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Use another email'**
  String get signInChangeEmail;

  /// No description provided for @signInErrorEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email.'**
  String get signInErrorEmail;

  /// No description provided for @signInErrorCode.
  ///
  /// In en, this message translates to:
  /// **'That code is wrong or has expired.'**
  String get signInErrorCode;

  /// No description provided for @signInErrorTooSoon.
  ///
  /// In en, this message translates to:
  /// **'Wait a minute before asking for another code.'**
  String get signInErrorTooSoon;

  /// No description provided for @signInErrorTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Ask for a new code later.'**
  String get signInErrorTooMany;

  /// No description provided for @signInErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in isn’t available right now. Try again later.'**
  String get signInErrorUnavailable;

  /// No description provided for @signInErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t reach the server. Check your connection.'**
  String get signInErrorNetwork;

  /// No description provided for @signInPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signInPassword;

  /// No description provided for @signInCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signInCreateAccount;

  /// No description provided for @signInUseCode.
  ///
  /// In en, this message translates to:
  /// **'Email me a code instead'**
  String get signInUseCode;

  /// No description provided for @signInErrorPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get signInErrorPassword;

  /// No description provided for @signInErrorPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'The password needs at least 8 characters.'**
  String get signInErrorPasswordLength;

  /// No description provided for @signInErrorExists.
  ///
  /// In en, this message translates to:
  /// **'There’s already an account with this email. Sign in with its password.'**
  String get signInErrorExists;

  /// No description provided for @premiumSignInNeeded.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use Premium: it stays with your account on all your devices.'**
  String get premiumSignInNeeded;

  /// No description provided for @onboardingWelcomeText.
  ///
  /// In en, this message translates to:
  /// **'DuaStella organizes your day from your objectives, your dates, your routine and your energy. It uses AI to build your plans.'**
  String get onboardingWelcomeText;

  /// No description provided for @howtoWelcomeText.
  ///
  /// In en, this message translates to:
  /// **'Here’s how to use it in 3 quick steps: write your objectives, put your fixed week and add your events of the year. Then the app plans each day for you.'**
  String get howtoWelcomeText;

  /// No description provided for @howtoObjectivesTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Write your objectives'**
  String get howtoObjectivesTitle;

  /// No description provided for @howtoObjectivesText.
  ///
  /// In en, this message translates to:
  /// **'In “{tab}” you write what you want to achieve and by when, for example “read 12 books by December”. The app works out how much to do each day.'**
  String howtoObjectivesText(Object tab);

  /// No description provided for @howtoWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Put your fixed week'**
  String get howtoWeekTitle;

  /// No description provided for @howtoWeekText.
  ///
  /// In en, this message translates to:
  /// **'In “{tab}” you put your fixed week: work, classes, gym, family… Every daily plan respects those hours.'**
  String howtoWeekText(Object tab);

  /// No description provided for @howtoEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Add your events of the year'**
  String get howtoEventsTitle;

  /// No description provided for @howtoEventsText.
  ///
  /// In en, this message translates to:
  /// **'In “{tab}” you add birthdays, exams or renewals. The app gets you ready before and reminds you of what comes after.'**
  String howtoEventsText(Object tab);

  /// No description provided for @howtoTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan, every day'**
  String get howtoTodayTitle;

  /// No description provided for @howtoTodayText.
  ///
  /// In en, this message translates to:
  /// **'In “{tab}” you get the day’s plan: tap “{button}”, mark each block as done and adjust it whenever plans change.'**
  String howtoTodayText(Object tab, Object button);

  /// No description provided for @howtoNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get howtoNotifTitle;

  /// No description provided for @howtoNotifText.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications and the app will let you know when each block of your plan starts.'**
  String get howtoNotifText;

  /// No description provided for @howtoNotifAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get howtoNotifAllow;

  /// No description provided for @howtoNotifAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications allowed.'**
  String get howtoNotifAllowed;

  /// No description provided for @howtoNotifLater.
  ///
  /// In en, this message translates to:
  /// **'You can turn reminders on later in Settings.'**
  String get howtoNotifLater;

  /// No description provided for @howtoAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account (optional)'**
  String get howtoAccountTitle;

  /// No description provided for @howtoAccountText.
  ///
  /// In en, this message translates to:
  /// **'You can use the app without an account. For Premium (AI plans and real events for your goals), create a free account with Google or your email.'**
  String get howtoAccountText;

  /// No description provided for @howtoStartSetup.
  ///
  /// In en, this message translates to:
  /// **'Start setup'**
  String get howtoStartSetup;

  /// No description provided for @guideStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total}'**
  String guideStepOf(int n, int total);

  /// No description provided for @guideObjectivesTitle.
  ///
  /// In en, this message translates to:
  /// **'Write your objectives here'**
  String get guideObjectivesTitle;

  /// No description provided for @guideObjectivesText.
  ///
  /// In en, this message translates to:
  /// **'Tap + at the top and write what you want to achieve and by when.'**
  String get guideObjectivesText;

  /// No description provided for @guideEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Put your events of the year here'**
  String get guideEventsTitle;

  /// No description provided for @guideEventsText.
  ///
  /// In en, this message translates to:
  /// **'Tap + at the top and add birthdays, exams or renewals.'**
  String get guideEventsText;

  /// No description provided for @guideTodayStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your day'**
  String get guideTodayStepTitle;

  /// No description provided for @guideTodayStepText.
  ///
  /// In en, this message translates to:
  /// **'Tap “{button}” and the app will build today’s plan from everything you’ve set up.'**
  String guideTodayStepText(String button);

  /// No description provided for @guideTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'All set!'**
  String get guideTodayTitle;

  /// No description provided for @guideTodayText.
  ///
  /// In en, this message translates to:
  /// **'This is “{tab}”: tap “{button}” to get today’s plan. You’ll get a reminder when each thing starts.'**
  String guideTodayText(Object tab, Object button);

  /// No description provided for @guideWaiting.
  ///
  /// In en, this message translates to:
  /// **'Add at least one to continue.'**
  String get guideWaiting;

  /// No description provided for @guideSkipStep.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get guideSkipStep;

  /// No description provided for @guideDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get guideDone;

  /// No description provided for @guideExit.
  ///
  /// In en, this message translates to:
  /// **'Close the guide'**
  String get guideExit;

  /// No description provided for @settingsWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Wake-up time'**
  String get settingsWakeTime;

  /// No description provided for @settingsBedTime.
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get settingsBedTime;

  /// No description provided for @settingsPlanFrom.
  ///
  /// In en, this message translates to:
  /// **'Plan from'**
  String get settingsPlanFrom;

  /// No description provided for @settingsPlanUntil.
  ///
  /// In en, this message translates to:
  /// **'Plan until'**
  String get settingsPlanUntil;

  /// No description provided for @settingsWindowOutsideDay.
  ///
  /// In en, this message translates to:
  /// **'The plannable hours must fall between your wake-up time and bedtime.'**
  String get settingsWindowOutsideDay;

  /// No description provided for @guideObjectivesWaiting.
  ///
  /// In en, this message translates to:
  /// **'Add an objective with a deadline and a metric to continue.'**
  String get guideObjectivesWaiting;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'A notification when each block of your plan starts.'**
  String get settingsNotificationsHint;

  /// No description provided for @settingsCalendarSync.
  ///
  /// In en, this message translates to:
  /// **'Calendar sync'**
  String get settingsCalendarSync;

  /// No description provided for @settingsCalendarSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Uses the Google, Apple or Outlook calendars on this phone.'**
  String get settingsCalendarSyncHint;

  /// No description provided for @settingsCalendarRead.
  ///
  /// In en, this message translates to:
  /// **'Read my calendars'**
  String get settingsCalendarRead;

  /// No description provided for @settingsCalendarReadHint.
  ///
  /// In en, this message translates to:
  /// **'Your plan never overlaps your meetings.'**
  String get settingsCalendarReadHint;

  /// No description provided for @settingsCalendarWrite.
  ///
  /// In en, this message translates to:
  /// **'Write the plan to a DuaStella calendar'**
  String get settingsCalendarWrite;

  /// No description provided for @settingsCalendarCleanupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the DuaStella calendar?'**
  String get settingsCalendarCleanupTitle;

  /// No description provided for @settingsCalendarCleanupBody.
  ///
  /// In en, this message translates to:
  /// **'The plan is no longer written to it. Delete the DuaStella calendar and its events from this phone? Your other calendars are not changed.'**
  String get settingsCalendarCleanupBody;

  /// No description provided for @settingsCalendarCleanupKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get settingsCalendarCleanupKeep;

  /// No description provided for @settingsCalendarWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Your other calendars are never changed.'**
  String get settingsCalendarWriteHint;

  /// No description provided for @settingsCalendarPick.
  ///
  /// In en, this message translates to:
  /// **'Calendars to check'**
  String get settingsCalendarPick;

  /// No description provided for @settingsCalendarNoAccess.
  ///
  /// In en, this message translates to:
  /// **'No access to your calendars. Tap to allow it.'**
  String get settingsCalendarNoAccess;

  /// No description provided for @todayExternalEventLabel.
  ///
  /// In en, this message translates to:
  /// **'Calendar event'**
  String get todayExternalEventLabel;

  /// Line under a Today block that is one of the user's events (it has no goal).
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get blockEventLabel;

  /// No description provided for @todayExternalEventBusy.
  ///
  /// In en, this message translates to:
  /// **'Busy'**
  String get todayExternalEventBusy;

  /// No description provided for @settingsCoachMode.
  ///
  /// In en, this message translates to:
  /// **'Gentle coach'**
  String get settingsCoachMode;

  /// No description provided for @settingsCoachModeHint.
  ///
  /// In en, this message translates to:
  /// **'For when getting started is hard: a heads-up 5 minutes before each block and a \"still on it?\" check when it ends.'**
  String get settingsCoachModeHint;

  /// No description provided for @syncKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync encryption'**
  String get syncKeyTitle;

  /// No description provided for @syncKeySignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to set up end-to-end encrypted sync between your devices.'**
  String get syncKeySignedOut;

  /// No description provided for @syncKeyNone.
  ///
  /// In en, this message translates to:
  /// **'Your data is encrypted on this device before it’s synced, with a key only your devices hold. Create the key on your first device, then enter the same one on the others.'**
  String get syncKeyNone;

  /// No description provided for @syncKeyCreate.
  ///
  /// In en, this message translates to:
  /// **'Create key'**
  String get syncKeyCreate;

  /// No description provided for @syncKeyEnter.
  ///
  /// In en, this message translates to:
  /// **'I already have a key'**
  String get syncKeyEnter;

  /// No description provided for @syncKeyActive.
  ///
  /// In en, this message translates to:
  /// **'Key set on this device · fingerprint {fingerprint}. Every device with the same key shows the same fingerprint.'**
  String syncKeyActive(Object fingerprint);

  /// No description provided for @syncKeyMemoryOnly.
  ///
  /// In en, this message translates to:
  /// **'This device couldn’t store the key securely. Enter it again after restarting the app.'**
  String get syncKeyMemoryOnly;

  /// No description provided for @syncKeyOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline. The key stays on this device and is used once you\'re back online.'**
  String get syncKeyOffline;

  /// No description provided for @syncKeyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove key from this device'**
  String get syncKeyRemove;

  /// No description provided for @syncKeyRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sync stops on this device until you enter the key again. Your data here isn’t deleted.'**
  String get syncKeyRemoveConfirm;

  /// No description provided for @syncKeyCreateIntro.
  ///
  /// In en, this message translates to:
  /// **'This is your recovery code. Write it down or keep it in a password manager: you’ll need it on your other devices, and nobody, not even we, can recover it. You can replace it with your own passphrase of at least {count} characters.'**
  String syncKeyCreateIntro(Object count);

  /// No description provided for @syncKeyEnterIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter the recovery code or passphrase you created on your first device.'**
  String get syncKeyEnterIntro;

  /// No description provided for @syncKeyField.
  ///
  /// In en, this message translates to:
  /// **'Recovery code or passphrase'**
  String get syncKeyField;

  /// No description provided for @syncKeyCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get syncKeyCopy;

  /// No description provided for @syncKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get syncKeyCopied;

  /// No description provided for @syncKeySavedCheck.
  ///
  /// In en, this message translates to:
  /// **'I’ve saved it somewhere safe'**
  String get syncKeySavedCheck;

  /// No description provided for @syncKeyTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters.'**
  String syncKeyTooShort(Object count);

  /// No description provided for @syncKeyDeriving.
  ///
  /// In en, this message translates to:
  /// **'Creating the key…'**
  String get syncKeyDeriving;

  /// No description provided for @syncKeyError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t create the key. Try again.'**
  String get syncKeyError;

  /// No description provided for @syncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get syncTitle;

  /// No description provided for @syncSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Encrypt your plans, objectives, events and settings on this device and sync them with your other devices.'**
  String get syncSwitchHint;

  /// No description provided for @syncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// No description provided for @syncLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last synced {time}'**
  String syncLastSync(Object time);

  /// No description provided for @syncSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncSyncing;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'Changes waiting to be sent: {count}'**
  String syncPending(Object count);

  /// No description provided for @syncSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync between your devices.'**
  String get syncSignedOut;

  /// No description provided for @syncNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Set up the sync key below to start syncing.'**
  String get syncNeedsKey;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline. Your changes are saved on this device and will be sent when you’re back online.'**
  String get syncOffline;

  /// No description provided for @syncWrongKey.
  ///
  /// In en, this message translates to:
  /// **'Changes from another device that couldn’t be decrypted: {count}. Check that every device shows the same key fingerprint.'**
  String syncWrongKey(Object count);

  /// No description provided for @syncStorageFull.
  ///
  /// In en, this message translates to:
  /// **'Your account’s sync storage is full.'**
  String get syncStorageFull;

  /// No description provided for @syncServerError.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. It will try again shortly.'**
  String get syncServerError;

  /// No description provided for @privacyHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your data stays yours'**
  String get privacyHeadline;

  /// No description provided for @privacyOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get privacyOfflineTitle;

  /// No description provided for @privacyOfflineText.
  ///
  /// In en, this message translates to:
  /// **'The whole app runs on your device. Plan your day, edit goals and get reminders with no connection; changes sync when you’re back online.'**
  String get privacyOfflineText;

  /// No description provided for @privacySyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Syncs privately'**
  String get privacySyncTitle;

  /// No description provided for @privacySyncText.
  ///
  /// In en, this message translates to:
  /// **'Your phone, computer and browser share the same plans, end-to-end encrypted with a key only your devices hold. Our server stores data it cannot read.'**
  String get privacySyncText;

  /// No description provided for @privacyKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your AI key never leaves your device'**
  String get privacyKeyTitle;

  /// No description provided for @privacyKeyText.
  ///
  /// In en, this message translates to:
  /// **'Bring your own AI key: it stays in your device’s secure storage and goes only to your AI provider, never to our server and never into sync.'**
  String get privacyKeyText;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create account'**
  String get signInTitle;

  /// No description provided for @signInAccountIntro.
  ///
  /// In en, this message translates to:
  /// **'Creating an account and signing in are the same step: the first time, your account is created. Your plans stay on this phone.'**
  String get signInAccountIntro;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get signInOr;

  /// No description provided for @signInWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get signInWithEmail;

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Plan reminders'**
  String get notifChannelName;

  /// No description provided for @notifChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'A notification when each block of your daily plan starts.'**
  String get notifChannelDescription;

  /// No description provided for @notifDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for your next block'**
  String get notifDefaultTitle;

  /// No description provided for @notifBody.
  ///
  /// In en, this message translates to:
  /// **'Now: {start}–{end}'**
  String notifBody(Object start, Object end);

  /// No description provided for @notifHeadsUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Starting in 5 min: {task}'**
  String notifHeadsUpTitle(Object task);

  /// No description provided for @notifStillOnItTitle.
  ///
  /// In en, this message translates to:
  /// **'Still on it?'**
  String get notifStillOnItTitle;

  /// No description provided for @notifActionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get notifActionDone;

  /// No description provided for @notifActionMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move to later'**
  String get notifActionMoveLater;

  /// No description provided for @progressAndDate.
  ///
  /// In en, this message translates to:
  /// **'Progress and date'**
  String get progressAndDate;

  /// No description provided for @planLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the plan. Please try again.'**
  String get planLoadError;

  /// No description provided for @pickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get pickDay;

  /// No description provided for @blockStateSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the block\'s state. Please try again.'**
  String get blockStateSaveError;

  /// No description provided for @indicatorProgressSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the indicator\'s progress. Please try again.'**
  String get indicatorProgressSaveError;

  /// No description provided for @dataLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load data. Please try again.'**
  String get dataLoadError;

  /// No description provided for @generatePlanToday.
  ///
  /// In en, this message translates to:
  /// **'Generate today\'s plan'**
  String get generatePlanToday;

  /// No description provided for @generatePlanForDate.
  ///
  /// In en, this message translates to:
  /// **'Generate plan for {date}'**
  String generatePlanForDate(Object date);

  /// No description provided for @activationLevel.
  ///
  /// In en, this message translates to:
  /// **'Activation level'**
  String get activationLevel;

  /// No description provided for @noWeekTemplate.
  ///
  /// In en, this message translates to:
  /// **'No week template'**
  String get noWeekTemplate;

  /// No description provided for @restrictionsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s restrictions (optional)'**
  String get restrictionsToday;

  /// No description provided for @restrictionsForDate.
  ///
  /// In en, this message translates to:
  /// **'Restrictions for {date} (optional)'**
  String restrictionsForDate(Object date);

  /// No description provided for @restrictionsHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: No meetings before 10… (read by the AI)'**
  String get restrictionsHint;

  /// No description provided for @generatePlan.
  ///
  /// In en, this message translates to:
  /// **'Generate plan'**
  String get generatePlan;

  /// No description provided for @startOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Start over?'**
  String get startOverTitle;

  /// No description provided for @startOverBody.
  ///
  /// In en, this message translates to:
  /// **'The current plan will be replaced.'**
  String get startOverBody;

  /// No description provided for @previousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// No description provided for @noPlanToday.
  ///
  /// In en, this message translates to:
  /// **'No plan for today'**
  String get noPlanToday;

  /// No description provided for @noPlanForDate.
  ///
  /// In en, this message translates to:
  /// **'No plan for {date}'**
  String noPlanForDate(Object date);

  /// No description provided for @noPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Generate a personalised plan\nto start your day.'**
  String get noPlanHint;

  /// No description provided for @generating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get generating;

  /// No description provided for @generateMyPlanToday.
  ///
  /// In en, this message translates to:
  /// **'Generate my plan for today'**
  String get generateMyPlanToday;

  /// No description provided for @generateMyPlanForDate.
  ///
  /// In en, this message translates to:
  /// **'Generate my plan for {date}'**
  String generateMyPlanForDate(Object date);

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} of plan left'**
  String timeRemaining(Object time);

  /// No description provided for @blocksDone.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{{done} of {total} block} other{{done} of {total} blocks}}'**
  String blocksDone(int total, Object done);

  /// No description provided for @doesNotFitToday.
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t fit today'**
  String get doesNotFitToday;

  /// No description provided for @addError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add. Please try again.'**
  String get addError;

  /// No description provided for @onlyTodayBlocks.
  ///
  /// In en, this message translates to:
  /// **'You can only tick off today\'s blocks.'**
  String get onlyTodayBlocks;

  /// No description provided for @howThisScheduleWasMade.
  ///
  /// In en, this message translates to:
  /// **'How this schedule was made'**
  String get howThisScheduleWasMade;

  /// No description provided for @adjusting.
  ///
  /// In en, this message translates to:
  /// **'Adjusting…'**
  String get adjusting;

  /// No description provided for @adjustPlan.
  ///
  /// In en, this message translates to:
  /// **'Adjust plan'**
  String get adjustPlan;

  /// No description provided for @adjustHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: Move exercise to the afternoon, add a nap…'**
  String get adjustHint;

  /// No description provided for @applyAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Apply adjustment'**
  String get applyAdjustment;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @warnFixedOverlapRemoved.
  ///
  /// In en, this message translates to:
  /// **'A block overlapped the fixed commitment (\"{description}\", {time}) and was removed.'**
  String warnFixedOverlapRemoved(Object description, Object time);

  /// No description provided for @warnFixedRestored.
  ///
  /// In en, this message translates to:
  /// **'A fixed commitment (\"{description}\", {time}) was moved, shortened or removed by the AI; it was restored automatically.'**
  String warnFixedRestored(Object description, Object time);

  /// No description provided for @warnScheduleFull.
  ///
  /// In en, this message translates to:
  /// **'Your schedule is full today: find a slot for \"{name}\" ({minutes} min).'**
  String warnScheduleFull(Object name, Object minutes);

  /// No description provided for @warnDroppedBlocks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} block that wasn\'t one of your indicators was removed.} other{{count} blocks that weren\'t your indicators were removed.}}'**
  String warnDroppedBlocks(int count);

  /// No description provided for @errorMissingApiKey.
  ///
  /// In en, this message translates to:
  /// **'No API key is set for {provider}. Add it in Settings to generate plans with AI.'**
  String errorMissingApiKey(Object provider);

  /// No description provided for @errorAiUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'The AI returned a response in an unexpected format. Please try again.'**
  String get errorAiUnexpectedFormat;

  /// No description provided for @errorAiService.
  ///
  /// In en, this message translates to:
  /// **'The AI service returned an error (code {code}). Please try again in a few minutes.'**
  String errorAiService(Object code);

  /// No description provided for @errorAiUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The AI returned a response that couldn\'t be understood. Please try again.'**
  String get errorAiUnreadable;

  /// No description provided for @errorAiTimeout.
  ///
  /// In en, this message translates to:
  /// **'The AI request took too long. Please try again.'**
  String get errorAiTimeout;

  /// No description provided for @errorAiConnection.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to the AI service. Check your internet connection and try again.'**
  String get errorAiConnection;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @warnActivationRaised.
  ///
  /// In en, this message translates to:
  /// **'Activation level raised to \"{level}\" because of an upcoming event.'**
  String warnActivationRaised(Object level);

  /// No description provided for @warnMetricsExceedTime.
  ///
  /// In en, this message translates to:
  /// **'The indicators need {needed}min today but only {available}min are available; {missing}min short.'**
  String warnMetricsExceedTime(Object needed, Object available, Object missing);

  /// No description provided for @warnContextSwitches.
  ///
  /// In en, this message translates to:
  /// **'Context switches: {count} (max {max}).'**
  String warnContextSwitches(Object count, Object max);

  /// No description provided for @warnActiveBelowMin.
  ///
  /// In en, this message translates to:
  /// **'Active time ({active}min) below the minimum ({min}min).'**
  String warnActiveBelowMin(Object active, Object min);

  /// No description provided for @warnActiveAboveMax.
  ///
  /// In en, this message translates to:
  /// **'Active time ({active}min) above the maximum ({max}min).'**
  String warnActiveAboveMax(Object active, Object max);

  /// No description provided for @localPlanReasoning.
  ///
  /// In en, this message translates to:
  /// **'Schedule made in the app, without AI: first your fixed commitments and events; then each goal in one straight block, the furthest behind first'**
  String get localPlanReasoning;

  /// No description provided for @localPlanPeak.
  ///
  /// In en, this message translates to:
  /// **', mental work in your energy peak ({time})'**
  String localPlanPeak(Object time);

  /// No description provided for @localPlanValley.
  ///
  /// In en, this message translates to:
  /// **' and exercise in your energy low ({time})'**
  String localPlanValley(Object time);

  /// No description provided for @templateAiButton.
  ///
  /// In en, this message translates to:
  /// **'Write my schedule'**
  String get templateAiButton;

  /// No description provided for @templateAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Describe your fixed schedule'**
  String get templateAiTitle;

  /// No description provided for @templateAiHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Work 8:00–17:00 Monday to Friday, gym Tuesday and Thursday 19:00–20:30'**
  String get templateAiHint;

  /// No description provided for @templateAiCreate.
  ///
  /// In en, this message translates to:
  /// **'Create blocks'**
  String get templateAiCreate;

  /// No description provided for @templateAiAdded.
  ///
  /// In en, this message translates to:
  /// **'Blocks added: {count}'**
  String templateAiAdded(int count);

  /// No description provided for @templateAiSkipped.
  ///
  /// In en, this message translates to:
  /// **'Not added because they overlap: {count}'**
  String templateAiSkipped(int count);

  /// No description provided for @templateAiNone.
  ///
  /// In en, this message translates to:
  /// **'No schedule found. Try with days and times.'**
  String get templateAiNone;

  /// No description provided for @templateAiOrImage.
  ///
  /// In en, this message translates to:
  /// **'Or add a photo or screenshot of your timetable.'**
  String get templateAiOrImage;

  /// No description provided for @templateAiGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get templateAiGallery;

  /// No description provided for @templateAiCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get templateAiCamera;

  /// No description provided for @templateAiImageAdded.
  ///
  /// In en, this message translates to:
  /// **'Image added'**
  String get templateAiImageAdded;

  /// No description provided for @templateAiImageRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get templateAiImageRemove;

  /// No description provided for @eventsSearchPremiumOnly.
  ///
  /// In en, this message translates to:
  /// **'You need Premium to use this feature. Premium finds real events near you related to your goals.'**
  String get eventsSearchPremiumOnly;

  /// No description provided for @eventsSearchSeePremium.
  ///
  /// In en, this message translates to:
  /// **'See Premium'**
  String get eventsSearchSeePremium;

  /// No description provided for @eventsPremiumTeaserTitle.
  ///
  /// In en, this message translates to:
  /// **'Events for your goals'**
  String get eventsPremiumTeaserTitle;

  /// No description provided for @eventsPremiumTeaserText.
  ///
  /// In en, this message translates to:
  /// **'With Premium you get to know all the real events related to your goals (tournaments, language exchanges, races…) near you or online, with their date and link, and add them to your plan in one tap.'**
  String get eventsPremiumTeaserText;

  /// No description provided for @aiChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Which AI do you want to use?'**
  String get aiChoiceTitle;

  /// No description provided for @aiChoiceText.
  ///
  /// In en, this message translates to:
  /// **'You can change it at any time in Settings → AI.'**
  String get aiChoiceText;

  /// No description provided for @aiModeDuaStella.
  ///
  /// In en, this message translates to:
  /// **'DuaStella AI'**
  String get aiModeDuaStella;

  /// No description provided for @aiModeDuaStellaText.
  ///
  /// In en, this message translates to:
  /// **'Nothing to set up: the AI runs on our server. Needs an account and Premium.'**
  String get aiModeDuaStellaText;

  /// No description provided for @aiModeOwnKey.
  ///
  /// In en, this message translates to:
  /// **'My own key'**
  String get aiModeOwnKey;

  /// No description provided for @aiModeOwnKeyText.
  ///
  /// In en, this message translates to:
  /// **'Paste your Anthropic or OpenAI key. You pay for it, and it is only stored on this phone.'**
  String get aiModeOwnKeyText;

  /// No description provided for @aiModeLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get aiModeLater;

  /// No description provided for @aiModeLaterText.
  ///
  /// In en, this message translates to:
  /// **'The app works without AI, with plans made by rules. You can change it in Settings → AI.'**
  String get aiModeLaterText;

  /// No description provided for @aiKeyCheck.
  ///
  /// In en, this message translates to:
  /// **'Check and save'**
  String get aiKeyCheck;

  /// No description provided for @aiKeyChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get aiKeyChecking;

  /// No description provided for @aiKeyValid.
  ///
  /// In en, this message translates to:
  /// **'Key works and is saved'**
  String get aiKeyValid;

  /// No description provided for @aiKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'That key doesn\'t work. Check it and try again.'**
  String get aiKeyInvalid;

  /// No description provided for @errorAiOff.
  ///
  /// In en, this message translates to:
  /// **'No AI chosen. Pick one in Settings → AI to use this.'**
  String get errorAiOff;

  /// No description provided for @errorAiNeedsAccount.
  ///
  /// In en, this message translates to:
  /// **'DuaStella AI needs an account. Sign in from Settings.'**
  String get errorAiNeedsAccount;

  /// No description provided for @errorAiNeedsPremium.
  ///
  /// In en, this message translates to:
  /// **'DuaStella AI is part of Premium. Get Premium or use your own key in Settings → AI.'**
  String get errorAiNeedsPremium;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @planFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get planFree;

  /// No description provided for @planFreeDetail.
  ///
  /// In en, this message translates to:
  /// **'Goals, routines, yearly dates, daily plans and reminders, free forever. Plans by rules or with your own key.'**
  String get planFreeDetail;

  /// No description provided for @onboardingAccountRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get onboardingAccountRequiredTitle;

  /// No description provided for @onboardingAccountRequiredText.
  ///
  /// In en, this message translates to:
  /// **'DuaStella AI runs on our server, so it needs an account. Sign in with Google or with your email.'**
  String get onboardingAccountRequiredText;

  /// No description provided for @onboardingPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get onboardingPlansTitle;

  /// No description provided for @onboardingFreeNeedsPremium.
  ///
  /// In en, this message translates to:
  /// **'DuaStella AI needs Premium. Choose another AI option.'**
  String get onboardingFreeNeedsPremium;

  /// No description provided for @onboardingSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get onboardingSignInTitle;

  /// No description provided for @onboardingSignInText.
  ///
  /// In en, this message translates to:
  /// **'Sign in to start. Your first AI example is on us.'**
  String get onboardingSignInText;

  /// No description provided for @demoTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s one goal you have?'**
  String get demoTitle;

  /// No description provided for @demoText.
  ///
  /// In en, this message translates to:
  /// **'Anything: big, small or a bit silly. Write it and see how DuaStella would make it happen.'**
  String get demoText;

  /// No description provided for @demoHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Speak Italian before summer'**
  String get demoHint;

  /// No description provided for @demoButton.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get demoButton;

  /// No description provided for @demoLoading.
  ///
  /// In en, this message translates to:
  /// **'Planning your goal…'**
  String get demoLoading;

  /// No description provided for @demoBy.
  ///
  /// In en, this message translates to:
  /// **'By {date}'**
  String demoBy(String date);

  /// No description provided for @demoMetricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Metrics you can act on'**
  String get demoMetricsTitle;

  /// No description provided for @demoMetricLine.
  ///
  /// In en, this message translates to:
  /// **'{target} {unit} · {minutes} min each'**
  String demoMetricLine(int target, String unit, int minutes);

  /// No description provided for @demoStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get demoStepsTitle;

  /// No description provided for @demoSavedForLater.
  ///
  /// In en, this message translates to:
  /// **'When you set up your objectives, this one will be ready to save.'**
  String get demoSavedForLater;

  /// No description provided for @demoUsed.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already used your free example.'**
  String get demoUsed;

  /// No description provided for @demoError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t build your example. Try again, or write your goal another way.'**
  String get demoError;

  /// No description provided for @demoSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get demoSkip;

  /// No description provided for @starterTitle.
  ///
  /// In en, this message translates to:
  /// **'Start from a template'**
  String get starterTitle;

  /// No description provided for @starterHint.
  ///
  /// In en, this message translates to:
  /// **'One tap fills it in. Change anything, then save.'**
  String get starterHint;

  /// No description provided for @starterHoursApplied.
  ///
  /// In en, this message translates to:
  /// **'Filled in. Check the times and save.'**
  String get starterHoursApplied;

  /// No description provided for @starterStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get starterStudent;

  /// No description provided for @starterOffice.
  ///
  /// In en, this message translates to:
  /// **'Office 9–17'**
  String get starterOffice;

  /// No description provided for @starterShift.
  ///
  /// In en, this message translates to:
  /// **'Shift worker (6–14)'**
  String get starterShift;

  /// No description provided for @starterFreelancer.
  ///
  /// In en, this message translates to:
  /// **'Freelancer'**
  String get starterFreelancer;

  /// No description provided for @starterBlockClasses.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get starterBlockClasses;

  /// No description provided for @starterBlockShift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get starterBlockShift;

  /// No description provided for @starterObjLanguage.
  ///
  /// In en, this message translates to:
  /// **'Learn a language'**
  String get starterObjLanguage;

  /// No description provided for @starterObjRun.
  ///
  /// In en, this message translates to:
  /// **'Run a 10K'**
  String get starterObjRun;

  /// No description provided for @starterObjExam.
  ///
  /// In en, this message translates to:
  /// **'Pass an exam'**
  String get starterObjExam;

  /// No description provided for @starterObjReading.
  ///
  /// In en, this message translates to:
  /// **'Read 6 books'**
  String get starterObjReading;

  /// No description provided for @starterMetricLessons.
  ///
  /// In en, this message translates to:
  /// **'Language lessons'**
  String get starterMetricLessons;

  /// No description provided for @starterMetricRuns.
  ///
  /// In en, this message translates to:
  /// **'Training runs'**
  String get starterMetricRuns;

  /// No description provided for @starterMetricStudy.
  ///
  /// In en, this message translates to:
  /// **'Study sessions'**
  String get starterMetricStudy;

  /// No description provided for @starterMetricReading.
  ///
  /// In en, this message translates to:
  /// **'Reading sessions'**
  String get starterMetricReading;

  /// No description provided for @starterUnitLessons.
  ///
  /// In en, this message translates to:
  /// **'lessons'**
  String get starterUnitLessons;

  /// No description provided for @starterUnitRuns.
  ///
  /// In en, this message translates to:
  /// **'runs'**
  String get starterUnitRuns;

  /// No description provided for @starterUnitSessions.
  ///
  /// In en, this message translates to:
  /// **'sessions'**
  String get starterUnitSessions;

  /// No description provided for @starterUnitBooks.
  ///
  /// In en, this message translates to:
  /// **'books'**
  String get starterUnitBooks;

  /// Shown under the weekly free time, e.g. '21h' + this.
  ///
  /// In en, this message translates to:
  /// **'a week to work on your objectives'**
  String get guideFreeTimeTotal;

  /// No description provided for @guideFitTitle.
  ///
  /// In en, this message translates to:
  /// **'Do your objectives fit?'**
  String get guideFitTitle;

  /// No description provided for @guideFitFits.
  ///
  /// In en, this message translates to:
  /// **'They fit. Your plans will spread the work over your free time.'**
  String get guideFitFits;

  /// No description provided for @guideFitTight.
  ///
  /// In en, this message translates to:
  /// **'It\'s tight. It can work, but with little margin: any lost day will cost you.'**
  String get guideFitTight;

  /// No description provided for @guideFitNoFit.
  ///
  /// In en, this message translates to:
  /// **'They don\'t fit as they are. Move a deadline later, lower a target or remove an objective.'**
  String get guideFitNoFit;

  /// No description provided for @guideFitReview.
  ///
  /// In en, this message translates to:
  /// **'Review objectives'**
  String get guideFitReview;

  /// No description provided for @guideContinueAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get guideContinueAnyway;

  /// No description provided for @demoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI example isn\'t available right now. Tap Skip to continue: you can set up your objectives later.'**
  String get demoUnavailable;

  /// No description provided for @demoBusy.
  ///
  /// In en, this message translates to:
  /// **'The AI is busy right now. Try again in a minute, or tap Skip.'**
  String get demoBusy;

  /// No description provided for @demoLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Picturing someone who has already reached it…'**
  String get demoLoadingProfile;

  /// No description provided for @demoLoadingActions.
  ///
  /// In en, this message translates to:
  /// **'Turning it into actions you can repeat and measure…'**
  String get demoLoadingActions;

  /// No description provided for @demoLoadingSteps.
  ///
  /// In en, this message translates to:
  /// **'Putting the steps in order…'**
  String get demoLoadingSteps;

  /// No description provided for @introHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'When does your day start and end?'**
  String get introHoursTitle;

  /// No description provided for @introHoursText.
  ///
  /// In en, this message translates to:
  /// **'Tap to set when you wake up and when you go to bed.'**
  String get introHoursText;

  /// No description provided for @introHoursAwake.
  ///
  /// In en, this message translates to:
  /// **'awake every day'**
  String get introHoursAwake;

  /// No description provided for @introHoursNote.
  ///
  /// In en, this message translates to:
  /// **'Your plans start 30 minutes after you wake up and end 30 minutes before bed. You can fine-tune it in Settings.'**
  String get introHoursNote;

  /// No description provided for @introHoursTooShort.
  ///
  /// In en, this message translates to:
  /// **'Leave at least 2 hours between waking up and going to bed.'**
  String get introHoursTooShort;

  /// No description provided for @introWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'What does your usual week look like?'**
  String get introWeekTitle;

  /// No description provided for @introWeekText.
  ///
  /// In en, this message translates to:
  /// **'Pick the one closest to yours. You can change every block later in “{tab}”.'**
  String introWeekText(String tab);

  /// No description provided for @introWeekExisting.
  ///
  /// In en, this message translates to:
  /// **'You already have a fixed week. You can adjust its blocks here or later.'**
  String get introWeekExisting;

  /// No description provided for @introWeekAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust blocks'**
  String get introWeekAdjust;

  /// No description provided for @introGoalNeeds.
  ///
  /// In en, this message translates to:
  /// **'“{goal}” needs about {time} a week.'**
  String introGoalNeeds(String goal, String time);

  /// No description provided for @introGoalFits.
  ///
  /// In en, this message translates to:
  /// **'It fits, with room to spare.'**
  String get introGoalFits;

  /// No description provided for @introGoalTight.
  ///
  /// In en, this message translates to:
  /// **'It fits, but only just: any lost day will cost you.'**
  String get introGoalTight;

  /// No description provided for @introGoalNoFit.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t fit as it is. When you save it you can move the deadline later or lower the target.'**
  String get introGoalNoFit;

  /// No description provided for @aiRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get aiRecommended;

  /// No description provided for @recapTitle.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s progress'**
  String get recapTitle;

  /// No description provided for @recapIntro.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what you did yesterday and how much closer it brought you:'**
  String get recapIntro;

  /// No description provided for @recapReps.
  ///
  /// In en, this message translates to:
  /// **'{done} yesterday · now {progress}'**
  String recapReps(String done, String progress);

  /// No description provided for @recapValue.
  ///
  /// In en, this message translates to:
  /// **'{change} · goal {goal}'**
  String recapValue(String change, String goal);

  /// No description provided for @recapCloser.
  ///
  /// In en, this message translates to:
  /// **'{percent}% closer to the goal'**
  String recapCloser(String percent);

  /// No description provided for @recapCloserIndicator.
  ///
  /// In en, this message translates to:
  /// **'{percent}% closer to this indicator\'s target'**
  String recapCloserIndicator(String percent);

  /// No description provided for @recapGoalChange.
  ///
  /// In en, this message translates to:
  /// **'Goal · {goal}: {before}% → {now}%'**
  String recapGoalChange(String goal, String before, String now);

  /// No description provided for @recapContinue.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get recapContinue;

  /// No description provided for @catchUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Catch up'**
  String get catchUpTitle;

  /// No description provided for @catchUpIntro.
  ///
  /// In en, this message translates to:
  /// **'How did these blocks from the last few days go? Your progress is corrected before today is planned.'**
  String get catchUpIntro;

  /// No description provided for @catchUpDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get catchUpDone;

  /// No description provided for @catchUpPart.
  ///
  /// In en, this message translates to:
  /// **'Part'**
  String get catchUpPart;

  /// No description provided for @catchUpSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get catchUpSkipped;

  /// No description provided for @catchUpReps.
  ///
  /// In en, this message translates to:
  /// **'{count} reps planned'**
  String catchUpReps(String count);

  /// No description provided for @catchUpRepsDone.
  ///
  /// In en, this message translates to:
  /// **'Reps done'**
  String get catchUpRepsDone;

  /// No description provided for @catchUpContinue.
  ///
  /// In en, this message translates to:
  /// **'Plan today'**
  String get catchUpContinue;

  /// No description provided for @reviewChip.
  ///
  /// In en, this message translates to:
  /// **'Indicators done · how did it go?'**
  String get reviewChip;

  /// No description provided for @reviewAchievedChip.
  ///
  /// In en, this message translates to:
  /// **'Achieved'**
  String get reviewAchievedChip;

  /// No description provided for @reviewMissedChip.
  ///
  /// In en, this message translates to:
  /// **'Not reached'**
  String get reviewMissedChip;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'All indicators done 🎉'**
  String get reviewTitle;

  /// No description provided for @reviewQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you reach “{goal}”?'**
  String reviewQuestion(String goal);

  /// No description provided for @reviewYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I reached it'**
  String get reviewYes;

  /// No description provided for @reviewNo.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get reviewNo;

  /// No description provided for @reviewWhatWrong.
  ///
  /// In en, this message translates to:
  /// **'What went wrong?'**
  String get reviewWhatWrong;

  /// No description provided for @reviewWhatWrongHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. I did every lesson but still can\'t hold a conversation'**
  String get reviewWhatWrongHint;

  /// No description provided for @reviewNewWithAi.
  ///
  /// In en, this message translates to:
  /// **'New goal with AI'**
  String get reviewNewWithAi;

  /// No description provided for @reviewRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again myself'**
  String get reviewRetry;

  /// No description provided for @reviewJustSave.
  ///
  /// In en, this message translates to:
  /// **'Just save'**
  String get reviewJustSave;

  /// No description provided for @reviewCongrats.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Goal achieved.'**
  String get reviewCongrats;

  /// No description provided for @reviewAiPrompt.
  ///
  /// In en, this message translates to:
  /// **'My goal was “{goal}”. I finished all its indicators but didn\'t reach it. What went wrong: {note}. Make me a new goal that fixes that.'**
  String reviewAiPrompt(String goal, String note);

  /// No description provided for @getsFasterWithPractice.
  ///
  /// In en, this message translates to:
  /// **'Gets faster with practice'**
  String get getsFasterWithPractice;

  /// No description provided for @getsFasterWithPracticeHint.
  ///
  /// In en, this message translates to:
  /// **'Each rep takes a bit less time than the last (down to half), so more fit in a day'**
  String get getsFasterWithPracticeHint;

  /// No description provided for @eventsLocationAsk.
  ///
  /// In en, this message translates to:
  /// **'Where should we look for events? We only use it for event searches; you can change it in Settings.'**
  String get eventsLocationAsk;

  /// No description provided for @eventsUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get eventsUseMyLocation;

  /// No description provided for @eventsLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Type your city instead.'**
  String get eventsLocationFailed;

  /// No description provided for @eventsSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching the web for events for your goals… this can take up to a minute.'**
  String get eventsSearching;

  /// No description provided for @settingsGroupDay.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get settingsGroupDay;

  /// No description provided for @settingsGroupNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsGroupNotifications;

  /// No description provided for @settingsGroupCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar & events'**
  String get settingsGroupCalendar;

  /// No description provided for @settingsGroupAccount.
  ///
  /// In en, this message translates to:
  /// **'Account & sync'**
  String get settingsGroupAccount;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsGroupApp;

  /// No description provided for @eventFinderTitle.
  ///
  /// In en, this message translates to:
  /// **'Find events'**
  String get eventFinderTitle;

  /// No description provided for @eventFinderSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get eventFinderSearch;

  /// No description provided for @eventFinderAllGoals.
  ///
  /// In en, this message translates to:
  /// **'All goals'**
  String get eventFinderAllGoals;

  /// No description provided for @eventFinderWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get eventFinderWhen;

  /// No description provided for @eventFinderWhere.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get eventFinderWhere;

  /// No description provided for @eventFinderAnyDay.
  ///
  /// In en, this message translates to:
  /// **'Any day'**
  String get eventFinderAnyDay;

  /// No description provided for @eventFinderWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Days of the week'**
  String get eventFinderWeekdays;

  /// No description provided for @eventFinderPeriod.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get eventFinderPeriod;

  /// No description provided for @eventFinderThisWeekend.
  ///
  /// In en, this message translates to:
  /// **'This weekend'**
  String get eventFinderThisWeekend;

  /// No description provided for @eventFinderNext2Weeks.
  ///
  /// In en, this message translates to:
  /// **'Next 2 weeks'**
  String get eventFinderNext2Weeks;

  /// No description provided for @eventFinderThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get eventFinderThisMonth;

  /// No description provided for @eventFinderNext3Months.
  ///
  /// In en, this message translates to:
  /// **'Next 3 months'**
  String get eventFinderNext3Months;

  /// No description provided for @eventFinderDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get eventFinderDistance;

  /// No description provided for @eventFinderAnyDistance.
  ///
  /// In en, this message translates to:
  /// **'Any distance'**
  String get eventFinderAnyDistance;

  /// No description provided for @eventFinderKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String eventFinderKm(int km);

  /// No description provided for @eventFinderList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get eventFinderList;

  /// No description provided for @eventFinderMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get eventFinderMap;

  /// No description provided for @eventFinderOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get eventFinderOnline;

  /// No description provided for @eventFinderEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose when, where and which goals, then tap Search.'**
  String get eventFinderEmpty;

  /// No description provided for @eventFinderNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No events match these filters.'**
  String get eventFinderNoMatch;

  /// No description provided for @eventFinderAway.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String eventFinderAway(int km);

  /// No description provided for @eventFinderApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get eventFinderApply;

  /// No description provided for @eventFinderNotOnMap.
  ///
  /// In en, this message translates to:
  /// **'Online or not on the map: {count}'**
  String eventFinderNotOnMap(int count);

  /// No description provided for @eventFinderNoEventsForGoal.
  ///
  /// In en, this message translates to:
  /// **'No events for this goal yet. Tap Search to look for some.'**
  String get eventFinderNoEventsForGoal;

  /// No description provided for @eventFinderSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get eventFinderSeeAll;

  /// No description provided for @generateMonth.
  ///
  /// In en, this message translates to:
  /// **'Generate month'**
  String get generateMonth;

  /// No description provided for @generateMonthTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan {month}'**
  String generateMonthTitle(String month);

  /// No description provided for @generateMonthIntro.
  ///
  /// In en, this message translates to:
  /// **'Every day from today to the end of the month is planned like a single day: your hours, the reps due, events and your week template. Each day counts the reps of the days before it.'**
  String get generateMonthIntro;

  /// No description provided for @generateMonthKeepExisting.
  ///
  /// In en, this message translates to:
  /// **'Keep days already planned'**
  String get generateMonthKeepExisting;

  /// No description provided for @generateMonthProgress.
  ///
  /// In en, this message translates to:
  /// **'Planning day {done} of {total}…'**
  String generateMonthProgress(int done, int total);

  /// No description provided for @generateMonthDone.
  ///
  /// In en, this message translates to:
  /// **'Days planned: {count}'**
  String generateMonthDone(int count);

  /// No description provided for @generateMonthNothing.
  ///
  /// In en, this message translates to:
  /// **'Every day of this month already had a plan.'**
  String get generateMonthNothing;

  /// No description provided for @settingsWhatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get settingsWhatsNew;

  /// No description provided for @changelogLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load what\'s new. Please try again.'**
  String get changelogLoadError;

  /// No description provided for @changelogViewOnWebsite.
  ///
  /// In en, this message translates to:
  /// **'View on the website'**
  String get changelogViewOnWebsite;

  /// No description provided for @settingsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback / Report a problem'**
  String get settingsFeedback;

  /// No description provided for @feedbackTypeFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedbackTypeFeedback;

  /// No description provided for @feedbackTypeProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get feedbackTypeProblem;

  /// No description provided for @feedbackMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get feedbackMessage;

  /// No description provided for @feedbackMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Please write a message.'**
  String get feedbackMessageRequired;

  /// No description provided for @feedbackEmail.
  ///
  /// In en, this message translates to:
  /// **'Reply email (optional)'**
  String get feedbackEmail;

  /// No description provided for @feedbackSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get feedbackSend;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your message was sent.'**
  String get feedbackSent;

  /// No description provided for @feedbackSendError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send your message. Please try again.'**
  String get feedbackSendError;

  /// No description provided for @feedbackAttachSettings.
  ///
  /// In en, this message translates to:
  /// **'Attach my plan settings (anonymised)'**
  String get feedbackAttachSettings;

  /// No description provided for @feedbackAttachedPreview.
  ///
  /// In en, this message translates to:
  /// **'Sent with your message:'**
  String get feedbackAttachedPreview;

  /// No description provided for @eventAiButton.
  ///
  /// In en, this message translates to:
  /// **'Write my event'**
  String get eventAiButton;

  /// No description provided for @eventAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Describe your event'**
  String get eventAiTitle;

  /// No description provided for @eventAiHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. City marathon on 15 March at 9:00, I need a month to prepare. Dentist next Friday at 17:00.'**
  String get eventAiHint;

  /// No description provided for @eventAiFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled in. Check it and save.'**
  String get eventAiFilled;

  /// No description provided for @eventAiNoDate.
  ///
  /// In en, this message translates to:
  /// **'Filled in, but there was no date: choose one and save.'**
  String get eventAiNoDate;

  /// No description provided for @eventAiNone.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find an event there. Try with a name and a date.'**
  String get eventAiNone;

  /// No description provided for @eventAiManyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add these events?'**
  String get eventAiManyTitle;

  /// No description provided for @eventAiAdded.
  ///
  /// In en, this message translates to:
  /// **'Events added: {count}'**
  String eventAiAdded(int count);

  /// No description provided for @eventAiChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get eventAiChooseDate;

  /// No description provided for @eventAiManual.
  ///
  /// In en, this message translates to:
  /// **'Fill it in manually'**
  String get eventAiManual;

  /// No description provided for @eventAiOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Add this event?'**
  String get eventAiOneTitle;

  /// No description provided for @eventAiEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get eventAiEdit;

  /// No description provided for @catchUpAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get catchUpAllDone;

  /// No description provided for @catchUpAllSkipped.
  ///
  /// In en, this message translates to:
  /// **'All skipped'**
  String get catchUpAllSkipped;

  /// No description provided for @indicatorWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get indicatorWhen;

  /// No description provided for @indicatorWhenHint.
  ///
  /// In en, this message translates to:
  /// **'The plan only places it in these hours.'**
  String get indicatorWhenHint;

  /// No description provided for @whenAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get whenAnyTime;

  /// No description provided for @whenMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get whenMorning;

  /// No description provided for @whenAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get whenAfternoon;

  /// No description provided for @whenEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get whenEvening;

  /// No description provided for @whenCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom hours'**
  String get whenCustom;

  /// No description provided for @indicatorWhenTooShort.
  ///
  /// In en, this message translates to:
  /// **'These hours are shorter than one rep.'**
  String get indicatorWhenTooShort;

  /// No description provided for @indicatorPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority in this goal'**
  String get indicatorPriority;

  /// No description provided for @indicatorPriorityHint.
  ///
  /// In en, this message translates to:
  /// **'It goes before this goal\'s other indicators and uses the goal\'s free time first. Other goals are not affected.'**
  String get indicatorPriorityHint;

  /// No description provided for @settingsSameDay.
  ///
  /// In en, this message translates to:
  /// **'Same day every day'**
  String get settingsSameDay;

  /// No description provided for @settingsSameDayHint.
  ///
  /// In en, this message translates to:
  /// **'New plans keep each indicator at the same time as your last similar day. When one is finished, another from its goal takes its place.'**
  String get settingsSameDayHint;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsContactHint.
  ///
  /// In en, this message translates to:
  /// **'Something not working, or an idea? I read every message.'**
  String get settingsContactHint;

  /// No description provided for @feedbackEmailUs.
  ///
  /// In en, this message translates to:
  /// **'Prefer email? Write to {email}'**
  String feedbackEmailUs(Object email);

  /// No description provided for @feedbackSendByEmail.
  ///
  /// In en, this message translates to:
  /// **'Send by email instead'**
  String get feedbackSendByEmail;

  /// No description provided for @feedbackNoEmailApp.
  ///
  /// In en, this message translates to:
  /// **'No email app found. The address {email} was copied.'**
  String feedbackNoEmailApp(Object email);

  /// No description provided for @feedbackEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Calendaria: feedback'**
  String get feedbackEmailSubject;

  /// No description provided for @goalTreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal tree'**
  String get goalTreeTitle;

  /// No description provided for @goalTreeOpen.
  ///
  /// In en, this message translates to:
  /// **'See the goal tree'**
  String get goalTreeOpen;

  /// No description provided for @goalTreeOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Where you\'re heading and what you\'ve already got'**
  String get goalTreeOpenHint;

  /// No description provided for @goalTreeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get goalTreeStart;

  /// No description provided for @goalTreeReached.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get goalTreeReached;

  /// No description provided for @goalTreeHere.
  ///
  /// In en, this message translates to:
  /// **'You\'re here'**
  String get goalTreeHere;

  /// No description provided for @goalTreeAhead.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get goalTreeAhead;

  /// No description provided for @goalTreeLocked.
  ///
  /// In en, this message translates to:
  /// **'Comes after the current step'**
  String get goalTreeLocked;

  /// No description provided for @goalTreeIndicator.
  ///
  /// In en, this message translates to:
  /// **'Indicator: {name}'**
  String goalTreeIndicator(String name);

  /// No description provided for @goalTreeProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} {unit}'**
  String goalTreeProgress(String done, String total, String unit);

  /// No description provided for @goalTreeLeft.
  ///
  /// In en, this message translates to:
  /// **'{left} {unit} to go'**
  String goalTreeLeft(String left, String unit);

  /// No description provided for @goalTreeGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the way'**
  String goalTreeGoalProgress(int percent);

  /// No description provided for @goalTreeHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move around, pinch to zoom. Tap a step to see it.'**
  String get goalTreeHint;

  /// No description provided for @goalTreeRecenter.
  ///
  /// In en, this message translates to:
  /// **'Go to where you are'**
  String get goalTreeRecenter;

  /// No description provided for @goalTreeShowAll.
  ///
  /// In en, this message translates to:
  /// **'See the whole tree'**
  String get goalTreeShowAll;

  /// No description provided for @goalTreeNoPath.
  ///
  /// In en, this message translates to:
  /// **'Some indicators don\'t have a path yet, so their branch only shows the indicator.'**
  String get goalTreeNoPath;

  /// No description provided for @goalTreeNoJoins.
  ///
  /// In en, this message translates to:
  /// **'Your indicators don\'t join up yet, so every root runs straight to the goal.'**
  String get goalTreeNoJoins;

  /// No description provided for @goalTreeGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate path'**
  String get goalTreeGenerate;

  /// No description provided for @goalTreeGenerated.
  ///
  /// In en, this message translates to:
  /// **'Path created'**
  String get goalTreeGenerated;

  /// No description provided for @goalTreeRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate path'**
  String get goalTreeRegenerate;

  /// No description provided for @goalTreeFixHint.
  ///
  /// In en, this message translates to:
  /// **'Does this part fit you?'**
  String get goalTreeFixHint;

  /// No description provided for @goalTreeAlreadyDone.
  ///
  /// In en, this message translates to:
  /// **'Already done'**
  String get goalTreeAlreadyDone;

  /// No description provided for @goalTreeTooVague.
  ///
  /// In en, this message translates to:
  /// **'Too vague, split it'**
  String get goalTreeTooVague;

  /// No description provided for @goalTreeNotForMe.
  ///
  /// In en, this message translates to:
  /// **'Not for me, another way'**
  String get goalTreeNotForMe;

  /// No description provided for @goalTreeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Tree updated'**
  String get goalTreeUpdated;

  /// No description provided for @goalTreeRebuildTitle.
  ///
  /// In en, this message translates to:
  /// **'Break the goal down again?'**
  String get goalTreeRebuildTitle;

  /// No description provided for @goalTreeRebuildBody.
  ///
  /// In en, this message translates to:
  /// **'The AI makes the tree again, the easiest way it can, and its parts replace this goal\'s indicators. Progress logged on them is lost.'**
  String get goalTreeRebuildBody;

  /// No description provided for @planGoalsChanged.
  ///
  /// In en, this message translates to:
  /// **'Your goals changed since this plan was made, so some blocks are for steps that no longer exist.'**
  String get planGoalsChanged;

  /// No description provided for @planGoalsChangedRemake.
  ///
  /// In en, this message translates to:
  /// **'Make today\'s plan again'**
  String get planGoalsChangedRemake;

  /// Date an indicator (a part right under the goal) must be done by.
  ///
  /// In en, this message translates to:
  /// **'by {date}'**
  String indicatorBy(String date);

  /// An indicator behind its pace, by this share of it.
  ///
  /// In en, this message translates to:
  /// **'Behind by {percent}%'**
  String indicatorBehindBy(int percent);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'bg',
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'et',
        'fi',
        'fr',
        'ga',
        'hr',
        'hu',
        'it',
        'lt',
        'lv',
        'mt',
        'nl',
        'pl',
        'pt',
        'ro',
        'sk',
        'sl',
        'sv'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mt':
      return AppLocalizationsMt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
