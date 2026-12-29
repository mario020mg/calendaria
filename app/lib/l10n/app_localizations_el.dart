// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Κάτι πήγε στραβά. Δοκίμασε ξανά.';

  @override
  String get offlineBadge =>
      'Εκτός σύνδεσης · τα δεδομένα σου είναι αποθηκευμένα σε αυτή τη συσκευή';

  @override
  String get activationRecovery => 'Ημέρα αποκατάστασης';

  @override
  String get activationSoft => 'Χαλαρός ρυθμός';

  @override
  String get activationNormal => 'Κανονική ημέρα';

  @override
  String get activationIntense => 'Έντονη ημέρα';

  @override
  String get activationSprint => 'Λειτουργία σπριντ';

  @override
  String get actionWork => 'Εργασία';

  @override
  String get actionMeeting => 'Σύσκεψη';

  @override
  String get actionExercise => 'Άσκηση';

  @override
  String get actionMeal => 'Γεύμα';

  @override
  String get actionLearning => 'Μάθηση';

  @override
  String get actionAdmin => 'Διαδικαστικά';

  @override
  String get actionCreative => 'Δημιουργικό';

  @override
  String get actionRest => 'Ξεκούραση';

  @override
  String get actionFree => 'Ελεύθερο';

  @override
  String get actionCommute => 'Μετακίνηση';

  @override
  String get actionPersonal => 'Προσωπικό';

  @override
  String get slotMorning => 'Όλο το πρωί';

  @override
  String get slotAfternoon => 'Όλο το απόγευμα';

  @override
  String get slotEvening => 'Όλο το βράδυ';

  @override
  String get slotAllDay => 'Όλη την ημέρα';

  @override
  String get navToday => 'Σήμερα';

  @override
  String get navObjectives => 'Στόχοι';

  @override
  String get navEvents => 'Γεγονότα';

  @override
  String get navWeek => 'Εβδομάδα';

  @override
  String get navSettings => 'Ρυθμίσεις';

  @override
  String get discardChangesTitle => 'Απόρριψη αλλαγών;';

  @override
  String get discardChangesBody => 'Οι μη αποθηκευμένες αλλαγές θα χαθούν.';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get discard => 'Απόρριψη';

  @override
  String get difficultyEasy => 'Εύκολο';

  @override
  String get difficultyModerate => 'Μέτριο';

  @override
  String get difficultyHard => 'Δύσκολο';

  @override
  String get difficultyVeryHard => 'Πολύ δύσκολο';

  @override
  String get difficultyUnreachable => 'Ανέφικτο';

  @override
  String get difficultyTitle => 'Δυσκολία';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δείκτες πέρασαν την προθεσμία τους χωρίς να ολοκληρωθούν.',
      one: '$count δείκτης πέρασε την προθεσμία του χωρίς να ολοκληρωθεί.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Δεν σου μένει ελεύθερος χρόνος πριν από τις $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Έως $date χρειάζεσαι το $pct% του ελεύθερου χρόνου σου: δεν χωράει.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Έως $date θα χρησιμοποιήσεις το $pct% του ελεύθερου χρόνου σου.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γεγονότα πριν από τις προθεσμίες σου',
      one: '$count γεγονός πριν από τις προθεσμίες σου',
      zero: 'Κανένα γεγονός πριν από τις προθεσμίες σου',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γεγονότα πριν από τις προθεσμίες σου ($time δεσμευμένα)',
      one: '$count γεγονός πριν από τις προθεσμίες σου ($time δεσμευμένα)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Χρειάζεσαι $time την ημέρα';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Έχεις $time ελεύθερα την ημέρα μετά το σταθερό σου πρόγραμμα';
  }

  @override
  String perDay(Object amount) {
    return '$amount/ημέρα';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/ημέρα²';
  }

  @override
  String get ofGoal => 'του στόχου';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες',
      one: '$count ημέρα',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Ταχύτητα προόδου: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Επιτάχυνση προόδου: $value';
  }

  @override
  String get requiredLabel => 'Απαιτείται:';

  @override
  String get onTrack => 'Εντός πλάνου';

  @override
  String get behind => 'Καθυστέρηση';

  @override
  String get breakdownTitle => 'Το σημερινό πλάνο';

  @override
  String breakdownShort(Object time) {
    return 'Λείπουν $time · πρώτα το πιο επείγον';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Χρειάζεσαι $needed από $free ελεύθερα';
  }

  @override
  String get breakdownStepTime => 'Διαθέσιμος χρόνος';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: έως $time ενεργά';
  }

  @override
  String get breakdownStepReps => 'Οι σημερινές επαναλήψεις';

  @override
  String get breakdownNothingDue => 'Τίποτα για σήμερα';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (απομένουν $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Απαιτούμενος χρόνος';

  @override
  String breakdownTotal(Object time) {
    return 'Σύνολο: $time';
  }

  @override
  String get breakdownStepEvents => 'Γεγονότα';

  @override
  String get breakdownNoEvents => 'Κανένα σήμερα';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time δεσμευμένα';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: χωρίς διάρκεια, βρίσκεις εσύ τον χρόνο';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προετοιμασία: $name (σε $count ημέρες)',
      one: 'Προετοιμασία: $name (σε $count ημέρα)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Εκκρεμείς ενέργειες: $name';
  }

  @override
  String get breakdownStepFixed => 'Σταθερό πρόγραμμα';

  @override
  String get breakdownNoFixed => 'Χωρίς σταθερό πρόγραμμα';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'η προθεσμία ήταν $date';
  }

  @override
  String get breakdownDeadlineToday => 'προθεσμία σήμερα';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'έως $date, $count ημέρες',
      one: 'έως $date, $count ημέρα',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Ελεύθερο για δείκτες';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time γεγονότα';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time σταθερά';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Δεν φτάνει ο χρόνος: λείπουν $time, πρώτα το πιο επείγον';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Χωράνε όλα, περισσεύουν $time';
  }

  @override
  String get blockMarkDone => 'Σήμανση ως ολοκληρωμένο';

  @override
  String get blockMoveLater => 'Μετακίνηση αργότερα';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Μετακίνησε το \"$label\" αργότερα';
  }

  @override
  String get blockSkip => 'Παράλειψη αυτού του μπλοκ';

  @override
  String blockSkipRequest(Object label) {
    return 'Αφαίρεσε το μπλοκ \"$label\" και γέμισε το κενό';
  }

  @override
  String get templatesLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των εβδομαδιαίων προτύπων. Δοκίμασε ξανά.';

  @override
  String get templatesTitle => 'Εβδομαδιαίο πρότυπο';

  @override
  String get templatesSubtitle => 'Η εβδομάδα αναφοράς σου';

  @override
  String get templatesNew => 'Νέο εβδομαδιαίο πρότυπο';

  @override
  String get templatesEmpty => 'Δεν υπάρχουν εβδομαδιαία πρότυπα.';

  @override
  String get templatesEmptyHint =>
      'Σημείωσε τις σταθερές σου υποχρεώσεις· το ημερήσιο πλάνο δεν θα τις επικαλύψει ποτέ.';

  @override
  String get objectivesLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των στόχων. Δοκίμασε ξανά.';

  @override
  String get objectivesCreateWithAi => 'Δημιουργία με ΤΝ';

  @override
  String get objectivesNew => 'Νέος στόχος';

  @override
  String get objectivesEmpty => 'Δεν υπάρχουν ακόμη στόχοι.';

  @override
  String get objectivesEmptyHint => 'Όρισε έναν μετρήσιμο στόχο με προθεσμία.';

  @override
  String get objectivesWriteSeveralWithAi => 'Γράψε πολλούς με ΤΝ';

  @override
  String get planMonthly => 'Μηνιαίο';

  @override
  String get planMonthlyPrice => '4,99 € / μήνα';

  @override
  String get planMonthlyDetail => 'Ακύρωση οποιαδήποτε στιγμή.';

  @override
  String get planYearly => 'Ετήσιο';

  @override
  String get planYearlyPrice => '39,99 € / έτος';

  @override
  String get planYearlyDetail => 'Αντιστοιχεί σε 3,33 € τον μήνα.';

  @override
  String get planYearlyBadge => 'Εξοικονόμηση 33%';

  @override
  String get planLifetime => 'Εφ’ όρου ζωής';

  @override
  String get planLifetimePrice => '99,99 € εφάπαξ';

  @override
  String get planLifetimeDetail => 'Μία πληρωμή, χωρίς ανανεώσεις.';

  @override
  String get premiumBenefit1 => 'Απεριόριστα ημερήσια πλάνα με ΤΝ';

  @override
  String get premiumBenefit2 => 'Προτάσεις όταν ένας στόχος μένει πίσω';

  @override
  String get premiumFreePromise =>
      'Όλος ο προγραμματισμός και οι υπενθυμίσεις παραμένουν δωρεάν για πάντα. Το Premium καλύπτει μόνο τη φιλοξενούμενη ΤΝ της DuaStella.';

  @override
  String get premiumActivated => 'Το Premium ενεργοποιήθηκε! Ευχαριστούμε.';

  @override
  String get premiumNoPaymentYet =>
      'Δεν βρέθηκε ακόμη πληρωμή. Αν μόλις πλήρωσες, περίμενε λίγα δευτερόλεπτα.';

  @override
  String get premiumCheckFailed =>
      'Δεν ήταν δυνατός ο έλεγχος της συνδρομής. Έλεγξε τη σύνδεσή σου.';

  @override
  String get premiumCompleteInBrowser =>
      'Ολοκλήρωσε την πληρωμή στο πρόγραμμα περιήγησης και επίστρεψε στην εφαρμογή για να την ενεργοποιήσεις.';

  @override
  String get premiumLinkCopied =>
      'Δεν ήταν δυνατό το άνοιγμα του προγράμματος περιήγησης. Ο σύνδεσμος πληρωμής αντιγράφηκε στο πρόχειρο.';

  @override
  String get premiumPaymentFailed =>
      'Δεν ήταν δυνατή η ολοκλήρωση της πληρωμής. Δοκίμασε ξανά.';

  @override
  String get premiumPending =>
      'Το Google Play περιμένει την πληρωμή. Το Premium ενεργοποιείται μόλις ολοκληρωθεί.';

  @override
  String get premiumOtherAccount =>
      'Αυτή η αγορά ανήκει σε άλλον λογαριασμό DuaStella. Συνδέσου με εκείνον τον λογαριασμό για να τη χρησιμοποιήσεις.';

  @override
  String get premiumStoreUnavailable =>
      'Το Google Play δεν είναι διαθέσιμο σε αυτή τη συσκευή.';

  @override
  String get premiumManage => 'Διαχείριση';

  @override
  String get premiumActive => 'Premium ενεργό';

  @override
  String get premiumThanks =>
      'Ευχαριστούμε που υποστηρίζεις το Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Πρόγραμμα $plan. Ευχαριστούμε που υποστηρίζεις το Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Κάνε τους στόχους σου καθημερινές επαναλήψεις.';

  @override
  String get processing => 'Επεξεργασία…';

  @override
  String get continueLabel => 'Συνέχεια';

  @override
  String get checking => 'Έλεγχος…';

  @override
  String get premiumAlreadyPaid => 'Έχω ήδη πληρώσει: έλεγχος συνδρομής';

  @override
  String get aiModelEmpty => 'Το μοντέλο δεν μπορεί να είναι κενό.';

  @override
  String get aiSavedMissingKey =>
      'Οι ρυθμίσεις αποθηκεύτηκαν. Για να χρησιμοποιήσεις ΤΝ χρειάζεται ακόμη κλειδί API.';

  @override
  String get settingsSaved => 'Οι ρυθμίσεις αποθηκεύτηκαν';

  @override
  String get saveError => 'Δεν ήταν δυνατή η αποθήκευση. Δοκίμασε ξανά.';

  @override
  String get settingsLoadError => 'Δεν ήταν δυνατή η φόρτωση των ρυθμίσεων.';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get aiProviderTitle => 'Πάροχος ΤΝ';

  @override
  String get saving => 'Αποθήκευση…';

  @override
  String get save => 'Αποθήκευση';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Κλειδί API $provider';
  }

  @override
  String get aiModelLabel => 'Μοντέλο';

  @override
  String get settingsWindowError =>
      'Το τέλος της ημέρας πρέπει να είναι μετά την αρχή της.';

  @override
  String get settingsUsableHours => 'Αξιοποιήσιμες ώρες';

  @override
  String get settingsDefaultActivation => 'Προεπιλεγμένη ενεργοποίηση';

  @override
  String get settingsAdvanced => 'Προχωρημένες επιλογές';

  @override
  String get settingsContextSwitches => 'Αλλαγές πλαισίου';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Μέγ. ανά ημέρα: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Περιθώριο μετάβασης: $minutes λεπτά';
  }

  @override
  String get settingsEnergy => 'Ενέργεια';

  @override
  String get settingsPeakStart => 'Αρχή κορύφωσης';

  @override
  String get settingsPeakEnd => 'Τέλος κορύφωσης';

  @override
  String get settingsValleyStart => 'Αρχή πτώσης';

  @override
  String get settingsValleyEnd => 'Τέλος πτώσης';

  @override
  String get active => 'Ενεργό';

  @override
  String get templateWhatTitle => 'Τι θα κάνεις;';

  @override
  String get templateWhatHint => 'π.χ. Διάβασμα για την εξέταση';

  @override
  String get next => 'Επόμενο';

  @override
  String get category => 'Κατηγορία';

  @override
  String get back => 'Πίσω';

  @override
  String get templateWhenTitle => 'Τι ώρα;';

  @override
  String get start => 'Έναρξη';

  @override
  String get end => 'Λήξη';

  @override
  String get endAfterStart => 'Η ώρα λήξης πρέπει να είναι μετά την έναρξη';

  @override
  String templateOverlaps(Object days) {
    return 'Επικαλύπτει υπάρχον μπλοκ: $days';
  }

  @override
  String get templateRepeatOn => 'Επανάληψη:';

  @override
  String get confirm => 'Επιβεβαίωση';

  @override
  String get templateNameRequired =>
      'Το όνομα του εβδομαδιαίου προτύπου είναι υποχρεωτικό.';

  @override
  String get templateDeleteTitle => 'Διαγραφή εβδομάδας;';

  @override
  String templateDeleteBody(Object name) {
    return 'Το \"$name\" και όλα τα μπλοκ του θα διαγραφούν οριστικά.';
  }

  @override
  String get delete => 'Διαγραφή';

  @override
  String get templateDeleteError =>
      'Δεν ήταν δυνατή η διαγραφή του εβδομαδιαίου προτύπου. Δοκίμασε ξανά.';

  @override
  String get templateNameHint => 'Όνομα εβδομαδιαίου προτύπου…';

  @override
  String get templateDeleteTooltip => 'Διαγραφή εβδομαδιαίου προτύπου';

  @override
  String get templateNoBlocks => 'Κανένα μπλοκ αυτή την ημέρα';

  @override
  String get templateNoBlocksHint =>
      'Πάτησε \"Νέο μπλοκ\" για να προσθέσεις τις σταθερές σου υποχρεώσεις.';

  @override
  String get templateDeleteBlock => 'Διαγραφή μπλοκ';

  @override
  String get templateNewBlock => 'Νέο μπλοκ';

  @override
  String get eventsLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των γεγονότων. Δοκίμασε ξανά.';

  @override
  String get eventsSubtitle => 'Σημαντικές ημερομηνίες της χρονιάς';

  @override
  String get eventsNew => 'Νέο γεγονός';

  @override
  String get eventsEmpty => 'Δεν υπάρχουν ετήσια γεγονότα';

  @override
  String get eventsEmptyHint =>
      'Πρόσθεσε γενέθλια, επετείους\nκαι άλλες επαναλαμβανόμενες ημερομηνίες.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες προετοιμασίας',
      one: '$count ημέρα προετοιμασίας',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενέργειες',
      one: '$count ενέργεια',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Νέα επακόλουθη ενέργεια';

  @override
  String get description => 'Περιγραφή';

  @override
  String get eventPostActionHint => 'π.χ. Στείλε ένα ευχαριστήριο';

  @override
  String get eventDeadlineHours => 'Προθεσμία (ώρες)';

  @override
  String get enterNumberAboveZero => 'Γράψε αριθμό μεγαλύτερο από 0';

  @override
  String get eventActionType => 'Τύπος ενέργειας';

  @override
  String get add => 'Προσθήκη';

  @override
  String get eventDelete => 'Διαγραφή γεγονότος';

  @override
  String deleteConfirmBody(Object name) {
    return 'Διαγραφή του \"$name\"; Δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get remove => 'Διαγραφή';

  @override
  String get deleteError => 'Δεν ήταν δυνατή η διαγραφή. Δοκίμασε ξανά.';

  @override
  String get eventEdit => 'Επεξεργασία γεγονότος';

  @override
  String get name => 'Όνομα';

  @override
  String get eventNameHint => 'π.χ. Ετήσια συνάντηση';

  @override
  String get requiredField => 'Υποχρεωτικό';

  @override
  String get eventDate => 'Ημερομηνία';

  @override
  String get eventAnnual => 'Κάθε χρόνο';

  @override
  String get eventOneOff => 'Μόνο μία φορά';

  @override
  String get eventsSearchNow => 'Αναζήτηση εκδηλώσεων τώρα';

  @override
  String eventsSearchDone(int count) {
    return 'Προτεινόμενες εκδηλώσεις που βρέθηκαν: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Προσθέστε πρώτα έναν στόχο για να αναζητήσετε σχετικές εκδηλώσεις.';

  @override
  String get eventsSearchLimit =>
      'Φτάσατε το όριο αναζητήσεων εκδηλώσεων. Δοκιμάστε αργότερα.';

  @override
  String get settingsEventLocation => 'Τοποθεσία για εκδηλώσεις';

  @override
  String get settingsCity => 'Πόλη';

  @override
  String get settingsCityHint => 'π.χ. Αθήνα';

  @override
  String get settingsOnlineOnly => 'Μόνο διαδικτυακές εκδηλώσεις';

  @override
  String get eventsSearchError =>
      'Δεν ήταν δυνατή η αναζήτηση εκδηλώσεων. Δοκιμάστε ξανά.';

  @override
  String get eventsSuggested => 'Προτεινόμενα';

  @override
  String get eventsSuggestedAdd => 'Προσθήκη';

  @override
  String get eventsSuggestedAdded =>
      'Η εκδήλωση προστέθηκε στις εκδηλώσεις σας';

  @override
  String get eventsSuggestedAddError =>
      'Δεν ήταν δυνατή η προσθήκη της εκδήλωσης.';

  @override
  String get eventsSuggestedOpenLink => 'Άνοιγμα συνδέσμου';

  @override
  String get eventsSuggestedOpenError =>
      'Δεν ήταν δυνατό το άνοιγμα του συνδέσμου.';

  @override
  String get eventSlot => 'Τμήμα της ημέρας';

  @override
  String get eventSlotHelper => 'Δεσμεύει αυτό το τμήμα της ημέρας στο πλάνο.';

  @override
  String get eventNoSlot => 'Χωρίς τμήμα ημέρας';

  @override
  String get duration => 'Διάρκεια';

  @override
  String get eventDurationHelper =>
      'Ο χρόνος αυτός δεσμεύεται στο πλάνο της ημέρας. Χωρίς διάρκεια: βρίσκεις εσύ τον χρόνο.';

  @override
  String get noDuration => 'Χωρίς διάρκεια';

  @override
  String get eventDurationCustom => 'Προσαρμογή…';

  @override
  String get durationHoursLabel => 'Ώρες';

  @override
  String get durationMinutesLabel => 'Λεπτά';

  @override
  String get eventDurationInvalid =>
      'Εισαγάγετε διάρκεια από 1 λεπτό έως 24 ώρες';

  @override
  String get eventPrepDaysLabel => 'Ημέρες προετοιμασίας';

  @override
  String get enterNumberAtLeastZero => 'Γράψε αριθμό ≥ 0';

  @override
  String get moreOptions => 'Περισσότερες επιλογές';

  @override
  String get goalColor => 'Χρώμα στόχου';

  @override
  String get eventMinActivation => 'Ελάχιστο επίπεδο ενεργοποίησης';

  @override
  String get eventNoMinimum => 'Χωρίς ελάχιστο';

  @override
  String get notes => 'Σημειώσεις';

  @override
  String get eventPostActions => 'Επακόλουθες ενέργειες';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours ώρες μετά';
  }

  @override
  String get eventDeletePostAction => 'Διαγραφή επακόλουθης ενέργειας';

  @override
  String get eventAddPostAction => 'Προσθήκη επακόλουθης ενέργειας';

  @override
  String get upcomingLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των επόμενων μηνών. Δοκίμασε ξανά.';

  @override
  String get upcomingTitle => 'Επόμενοι μήνες';

  @override
  String get upcomingLegendEvent => 'Γεγονός';

  @override
  String get upcomingLegendPlan => 'Αποθηκευμένο πλάνο';

  @override
  String get upcomingLegendFinish => 'Ο δείκτης ολοκληρώθηκε';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Ολοκληρώνει τις επαναλήψεις του: $date';
  }

  @override
  String get upcomingNoEvents => 'Κανένα γεγονός αυτόν τον μήνα';

  @override
  String get builderNoneFound =>
      'Δεν βρήκα στόχους στο κείμενο. Πες λίγα περισσότερα για τον καθένα.';

  @override
  String get builderIntro =>
      'Γράψε τους στόχους σου όπως σου έρχονται: έναν ανά γραμμή ή όλους μαζί. Η ΤΝ δημιουργεί τον καθένα με τους δείκτες του.';

  @override
  String get builderHint =>
      'Να χάσω 5 κιλά πριν το καλοκαίρι\nΝα διαβάσω 12 βιβλία φέτος\nΝα μάθω κολύμπι ελεύθερο';

  @override
  String get builderCreating => 'Δημιουργία…';

  @override
  String get builderCreate => 'Δημιουργία στόχων';

  @override
  String get builderReviewIntro =>
      'Αφαίρεσε όσους δεν θέλεις. Μπορείς να επεξεργαστείς τον καθένα αργότερα.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Δημιουργία $count στόχων',
      one: 'Δημιουργία $count στόχου',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Γράψε ξανά';

  @override
  String get builderRemove => 'Αφαίρεση στόχου';

  @override
  String untilDate(Object date) {
    return 'έως $date';
  }

  @override
  String get stepByStep => 'Βήμα βήμα';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Η προθεσμία πέρασε — σου λείπουν ακόμη $amount από το \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Χρειάζεσαι $amount/ημέρα στο \"$name\" για να προλάβεις.';
  }

  @override
  String get reloadError => 'Δεν ήταν δυνατή η επαναφόρτωση. Δοκίμασε ξανά.';

  @override
  String get valueLogged => 'Η τιμή καταγράφηκε';

  @override
  String get invalidNumber => 'Μη έγκυρος αριθμός';

  @override
  String get indicatorUpdated => 'Ο δείκτης ενημερώθηκε';

  @override
  String get objectiveDelete => 'Διαγραφή στόχου';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Διαγραφή του \"$name\", των δεικτών του και όλου του ιστορικού;';
  }

  @override
  String get objectiveEdit => 'Επεξεργασία στόχου';

  @override
  String get logProgress => 'Καταγραφή προόδου';

  @override
  String get value => 'Τιμή';

  @override
  String get enterValue => 'Γράψε μια τιμή';

  @override
  String get noteOptional => 'Σημείωση (προαιρετικό)';

  @override
  String get indicators => 'Δείκτες';

  @override
  String stepNumber(Object number) {
    return 'Βήμα $number';
  }

  @override
  String get currentLabel => 'Τώρα:';

  @override
  String get history => 'Ιστορικό';

  @override
  String get noEntriesYet => 'Δεν υπάρχουν ακόμη καταχωρίσεις';

  @override
  String get currentValue => 'Τρέχουσα τιμή';

  @override
  String afterStep(Object name) {
    return 'Μετά: $name';
  }

  @override
  String get completed => 'Ολοκληρώθηκε';

  @override
  String get currentStep => 'Τρέχον βήμα';

  @override
  String otherwiseDelays(Object name) {
    return 'Αλλιώς καθυστερεί το \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Η προθεσμία του δείκτη δεν μπορεί να είναι μετά από αυτή του στόχου';

  @override
  String get addAtLeastOneIndicator =>
      'Πρόσθεσε τουλάχιστον έναν δείκτη για να αποθηκεύσεις τον στόχο';

  @override
  String get duplicateIndicatorNames => 'Κάποιοι δείκτες έχουν το ίδιο όνομα';

  @override
  String get fillBeforeGenerating =>
      'Συμπλήρωσε όνομα, μονάδα και τιμή-στόχο πριν από τη δημιουργία.';

  @override
  String get goalMustBeNumber =>
      'Η τιμή-στόχος πρέπει να είναι έγκυρος αριθμός.';

  @override
  String get replaceIndicatorsTitle => 'Αντικατάσταση δεικτών;';

  @override
  String get replaceIndicatorsBody =>
      'Οι τρέχοντες δείκτες θα αντικατασταθούν από αυτούς που προτείνει η ΤΝ.';

  @override
  String get replace => 'Αντικατάσταση';

  @override
  String get theGoal => 'Ο στόχος';

  @override
  String get objectiveNameHint => 'Κοιλιακοί, 50.000 €, Σύντροφος…';

  @override
  String get objectiveDescriptionHint =>
      'Τι αλλάζει αυτός ο στόχος στη ζωή σου;';

  @override
  String get unit => 'Μονάδα';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Τιμή-στόχος';

  @override
  String get mustBeAboveZero => 'Πρέπει να είναι μεγαλύτερο από 0';

  @override
  String get deadline => 'Προθεσμία';

  @override
  String get initialValue => 'Αρχική τιμή';

  @override
  String get initialValueHint =>
      'Προαιρετικό — κατέγραψε τώρα το σημείο εκκίνησης.';

  @override
  String get ai => 'ΤΝ';

  @override
  String get indicatorsHint =>
      'Ενέργειες που κάνουν αναπόφευκτη την επίτευξη του στόχου σου.';

  @override
  String get noIndicatorsWarning =>
      'Χωρίς δείκτες — το πλάνο δεν θα ξέρει τι να προγραμματίσει.';

  @override
  String get stepByStepHint =>
      'Ο ένας μετά τον άλλον, με αυτή τη σειρά: ο επόμενος ξεκινά όταν τελειώσει ο προηγούμενος.';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get createGoal => 'Δημιουργία στόχου';

  @override
  String indicatorNumber(Object number) {
    return 'Δείκτης $number';
  }

  @override
  String get moveStepUp => 'Μετακίνηση βήματος πάνω';

  @override
  String get moveStepDown => 'Μετακίνηση βήματος κάτω';

  @override
  String get deleteIndicator => 'Διαγραφή δείκτη';

  @override
  String get indicatorNameHint => '10.000 σκακιστικά προβλήματα';

  @override
  String get actionDescription => 'Περιγραφή ενέργειας';

  @override
  String get actionDescriptionHint => 'Λύσε τακτικά προβλήματα στο Lichess';

  @override
  String get indicatorUnitHint => 'προβλήματα, βιβλία…';

  @override
  String get total => 'Σύνολο';

  @override
  String get invalid => 'Μη έγκυρο';

  @override
  String get current => 'Τρέχον';

  @override
  String get minutesPerUnit => 'Λεπτά ανά μονάδα';

  @override
  String get minutesPerUnitHint => 'π.χ. 3 λεπτά ανά πρόβλημα';

  @override
  String get indicatorDeadline => 'Προθεσμία δείκτη';

  @override
  String get oncePerDay => 'Μία φορά την ημέρα';

  @override
  String get oncePerDayHint =>
      'Το πολύ μία επανάληψη την ημέρα, για καθημερινές συνήθειες όπως να πίνετε 2 l νερό';

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingNext => 'Επόμενο';

  @override
  String get onboardingWelcomeTitle => 'Καλώς ήρθες στο Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Προβολή εισαγωγής';

  @override
  String get accountTitle => 'Λογαριασμός';

  @override
  String get accountSignedOut =>
      'Προαιρετικό. Απαιτείται για το Premium, ώστε να λειτουργεί σε όλες τις συσκευές σου.';

  @override
  String get accountSignIn => 'Σύνδεση';

  @override
  String get accountSignOut => 'Αποσύνδεση';

  @override
  String get accountDelete => 'Διαγραφή λογαριασμού';

  @override
  String get accountDeleteConfirm =>
      'Διαγραφή του λογαριασμού σου; Μια ενεργή συνδρομή Premium ακυρώνεται και ο λογαριασμός διαγράφεται από τον διακομιστή. Τα πλάνα σου μένουν σε αυτή τη συσκευή.';

  @override
  String get accountDeleted => 'Ο λογαριασμός διαγράφηκε.';

  @override
  String get accountDeleteError =>
      'Δεν ήταν δυνατή η διαγραφή του λογαριασμού. Δοκίμασε ξανά.';

  @override
  String accountSignedInAs(Object email) {
    return 'Συνδεδεμένος ως $email';
  }

  @override
  String get signInIntro =>
      'Συνδέσου με το email και τον κωδικό πρόσβασής σου. Νέος εδώ; Διάλεξε κωδικό με τουλάχιστον 8 χαρακτήρες και δημιούργησε λογαριασμό.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Αποστολή κωδικού';

  @override
  String signInCodeSent(Object email) {
    return 'Στείλαμε έναν 6ψήφιο κωδικό στο $email. Γράψ’ τον παρακάτω.';
  }

  @override
  String get signInCode => '6ψήφιος κωδικός';

  @override
  String get signInResend => 'Αποστολή νέου κωδικού';

  @override
  String get signInChangeEmail => 'Χρήση άλλου email';

  @override
  String get signInErrorEmail => 'Γράψε ένα έγκυρο email.';

  @override
  String get signInErrorCode => 'Ο κωδικός είναι λάθος ή έχει λήξει.';

  @override
  String get signInErrorTooSoon =>
      'Περίμενε ένα λεπτό πριν ζητήσεις νέο κωδικό.';

  @override
  String get signInErrorTooMany =>
      'Πάρα πολλές προσπάθειες. Ζήτησε νέο κωδικό αργότερα.';

  @override
  String get signInErrorUnavailable =>
      'Η σύνδεση δεν είναι διαθέσιμη αυτή τη στιγμή. Δοκίμασε αργότερα.';

  @override
  String get signInErrorNetwork =>
      'Δεν ήταν δυνατή η επικοινωνία με τον διακομιστή. Έλεγξε τη σύνδεσή σου.';

  @override
  String get signInPassword => 'Κωδικός πρόσβασης';

  @override
  String get signInCreateAccount => 'Δημιουργία λογαριασμού';

  @override
  String get signInUseCode => 'Στείλε μου καλύτερα κωδικό με email';

  @override
  String get signInErrorPassword => 'Λάθος email ή κωδικός πρόσβασης.';

  @override
  String get signInErrorPasswordLength =>
      'Ο κωδικός πρόσβασης χρειάζεται τουλάχιστον 8 χαρακτήρες.';

  @override
  String get signInErrorExists =>
      'Υπάρχει ήδη λογαριασμός με αυτό το email. Συνδέσου με τον κωδικό του.';

  @override
  String get premiumSignInNeeded =>
      'Συνδέσου για να χρησιμοποιήσεις το Premium: μένει στον λογαριασμό σου, σε όλες τις συσκευές σου.';

  @override
  String get onboardingWelcomeText =>
      'Το DuaStella οργανώνει τη μέρα σου με βάση τους στόχους, τις ημερομηνίες, τη ρουτίνα και την ενέργειά σου. Χρησιμοποιεί ΤΝ για να φτιάχνει τα πλάνα σου.';

  @override
  String get howtoWelcomeText =>
      'Έτσι τη χρησιμοποιείς, σε 3 γρήγορα βήματα: γράψε τους στόχους σου, βάλε τη σταθερή εβδομάδα σου και πρόσθεσε τα γεγονότα της χρονιάς. Μετά η εφαρμογή σχεδιάζει κάθε μέρα για σένα.';

  @override
  String get howtoObjectivesTitle => '1. Γράψε τους στόχους σου';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Στο «$tab» γράφεις τι θέλεις να πετύχεις και μέχρι πότε, για παράδειγμα «να διαβάσω 12 βιβλία ως τον Δεκέμβριο». Η εφαρμογή υπολογίζει πόσα να κάνεις κάθε μέρα.';
  }

  @override
  String get howtoWeekTitle => '2. Βάλε τη σταθερή εβδομάδα σου';

  @override
  String howtoWeekText(Object tab) {
    return 'Στο «$tab» βάζεις τη σταθερή εβδομάδα σου: δουλειά, μαθήματα, γυμναστήριο, οικογένεια… Κάθε ημερήσιο πλάνο σέβεται αυτές τις ώρες.';
  }

  @override
  String get howtoEventsTitle => '3. Πρόσθεσε τα γεγονότα της χρονιάς';

  @override
  String howtoEventsText(Object tab) {
    return 'Στο «$tab» προσθέτεις γενέθλια, εξετάσεις ή ανανεώσεις. Η εφαρμογή σε προετοιμάζει από πριν και σου θυμίζει τι ακολουθεί.';
  }

  @override
  String get howtoTodayTitle => 'Το πλάνο σου, κάθε μέρα';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Στο «$tab» παίρνεις το πλάνο της ημέρας: πάτησε «$button», τσέκαρε κάθε μπλοκ που τελειώνεις και προσάρμοσέ το όταν αλλάζουν τα σχέδια.';
  }

  @override
  String get howtoNotifTitle => 'Υπενθυμίσεις';

  @override
  String get howtoNotifText =>
      'Επίτρεψε τις ειδοποιήσεις και η εφαρμογή θα σε ειδοποιεί όταν ξεκινά κάθε μπλοκ του πλάνου σου.';

  @override
  String get howtoNotifAllow => 'Επίτρεψε ειδοποιήσεις';

  @override
  String get howtoNotifAllowed => 'Οι ειδοποιήσεις επιτράπηκαν.';

  @override
  String get howtoNotifLater =>
      'Μπορείς να ενεργοποιήσεις τις υπενθυμίσεις αργότερα στις Ρυθμίσεις.';

  @override
  String get howtoAccountTitle => 'Ο λογαριασμός σου (προαιρετικά)';

  @override
  String get howtoAccountText =>
      'Μπορείς να χρησιμοποιείς την εφαρμογή χωρίς λογαριασμό. Για το Premium (πλάνα με ΤΝ και πραγματικές εκδηλώσεις για τους στόχους σου) φτιάξε δωρεάν λογαριασμό με Google ή με το email σου.';

  @override
  String get howtoStartSetup => 'Ξεκίνα τη ρύθμιση';

  @override
  String guideStepOf(int n, int total) {
    return 'Βήμα $n από $total';
  }

  @override
  String get guideObjectivesTitle => 'Γράψε εδώ τους στόχους σου';

  @override
  String get guideObjectivesText =>
      'Πάτησε + επάνω και γράψε τι θέλεις να πετύχεις και μέχρι πότε.';

  @override
  String get guideEventsTitle => 'Βάλε εδώ τα γεγονότα της χρονιάς';

  @override
  String get guideEventsText =>
      'Πάτησε + επάνω και πρόσθεσε γενέθλια, εξετάσεις ή ανανεώσεις.';

  @override
  String get guideTodayStepTitle => 'Δημιούργησε τη μέρα σου';

  @override
  String guideTodayStepText(String button) {
    return 'Πάτησε «$button» και η εφαρμογή θα φτιάξει το σημερινό πλάνο από όλα όσα έχεις ρυθμίσει.';
  }

  @override
  String get guideTodayTitle => 'Όλα έτοιμα!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Αυτό είναι το «$tab»: πάτησε «$button» για να πάρεις το σημερινό πλάνο. Θα παίρνεις υπενθύμιση όταν αρχίζει κάθε πράγμα.';
  }

  @override
  String get guideWaiting => 'Πρόσθεσε τουλάχιστον ένα για να συνεχίσεις.';

  @override
  String get guideSkipStep => 'Παράλειψη';

  @override
  String get guideDone => 'Έγινε';

  @override
  String get guideExit => 'Κλείσιμο οδηγού';

  @override
  String get settingsWakeTime => 'Ώρα αφύπνισης';

  @override
  String get settingsBedTime => 'Ώρα ύπνου';

  @override
  String get settingsPlanFrom => 'Προγραμματισμός από';

  @override
  String get settingsPlanUntil => 'Προγραμματισμός έως';

  @override
  String get settingsWindowOutsideDay =>
      'Οι ώρες προγραμματισμού πρέπει να είναι ανάμεσα στην ώρα αφύπνισης και την ώρα ύπνου.';

  @override
  String get guideObjectivesWaiting =>
      'Πρόσθεσε έναν στόχο με προθεσμία και μετρική για να συνεχίσεις.';

  @override
  String get settingsNotifications => 'Υπενθυμίσεις';

  @override
  String get settingsNotificationsHint =>
      'Μια ειδοποίηση όταν αρχίζει κάθε μπλοκ του πλάνου σου.';

  @override
  String get settingsCalendarSync => 'Συγχρονισμός ημερολογίων';

  @override
  String get settingsCalendarSyncHint =>
      'Απενεργοποιημένο από προεπιλογή. Χρησιμοποιεί τα ημερολόγια Google, Apple ή Outlook αυτού του κινητού.';

  @override
  String get settingsCalendarRead => 'Ανάγνωση των ημερολογίων μου';

  @override
  String get settingsCalendarReadHint =>
      'Το πλάνο σου δεν επικαλύπτει ποτέ τις συναντήσεις σου.';

  @override
  String get settingsCalendarWrite =>
      'Εγγραφή του πλάνου σε ημερολόγιο DuaStella';

  @override
  String get settingsCalendarCleanupTitle =>
      'Διαγραφή του ημερολογίου DuaStella;';

  @override
  String get settingsCalendarCleanupBody =>
      'Το πλάνο δεν γράφεται πλέον σε αυτό. Να διαγραφεί το ημερολόγιο DuaStella και τα συμβάντα του από αυτό το κινητό; Τα άλλα ημερολόγιά σου δεν αλλάζουν.';

  @override
  String get settingsCalendarCleanupKeep => 'Διατήρηση';

  @override
  String get settingsCalendarWriteHint =>
      'Τα άλλα ημερολόγιά σου δεν αλλάζουν ποτέ.';

  @override
  String get settingsCalendarPick => 'Ημερολόγια για έλεγχο';

  @override
  String get settingsCalendarNoAccess =>
      'Δεν υπάρχει πρόσβαση στα ημερολόγιά σου. Πάτησε για να την επιτρέψεις.';

  @override
  String get todayExternalEventLabel => 'Συμβάν ημερολογίου';

  @override
  String get blockEventLabel => 'Εκδήλωση';

  @override
  String get todayExternalEventBusy => 'Απασχολημένος';

  @override
  String get settingsCoachMode => 'Ήπιος προπονητής';

  @override
  String get settingsCoachModeHint =>
      'Όταν δυσκολεύεσαι να ξεκινήσεις: ειδοποίηση 5 λεπτά πριν από κάθε μπλοκ και ένα «Ακόμα σε αυτό;» όταν τελειώνει.';

  @override
  String get syncKeyTitle => 'Κρυπτογράφηση συγχρονισμού';

  @override
  String get syncKeySignedOut =>
      'Συνδέσου για να ρυθμίσεις συγχρονισμό με κρυπτογράφηση από άκρο σε άκρο ανάμεσα στις συσκευές σου.';

  @override
  String get syncKeyNone =>
      'Τα δεδομένα σου κρυπτογραφούνται σε αυτή τη συσκευή πριν συγχρονιστούν, με ένα κλειδί που έχουν μόνο οι συσκευές σου. Δημιούργησε το κλειδί στην πρώτη σου συσκευή και μετά εισάγαγε το ίδιο στις άλλες.';

  @override
  String get syncKeyCreate => 'Δημιουργία κλειδιού';

  @override
  String get syncKeyEnter => 'Έχω ήδη κλειδί';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Το κλειδί ορίστηκε σε αυτή τη συσκευή · αποτύπωμα $fingerprint. Κάθε συσκευή με το ίδιο κλειδί δείχνει το ίδιο αποτύπωμα.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Αυτή η συσκευή δεν μπόρεσε να αποθηκεύσει το κλειδί με ασφάλεια. Εισάγαγέ το ξανά μετά την επανεκκίνηση της εφαρμογής.';

  @override
  String get syncKeyOffline =>
      'Χωρίς σύνδεση. Το κλειδί παραμένει σε αυτή τη συσκευή και χρησιμοποιείται όταν ξανασυνδεθείς.';

  @override
  String get syncKeyRemove => 'Αφαίρεση κλειδιού από αυτή τη συσκευή';

  @override
  String get syncKeyRemoveConfirm =>
      'Ο συγχρονισμός σταματά σε αυτή τη συσκευή μέχρι να εισαγάγεις ξανά το κλειδί. Τα δεδομένα σου εδώ δεν διαγράφονται.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Αυτός είναι ο κωδικός ανάκτησής σου. Σημείωσέ τον ή κράτησέ τον σε έναν διαχειριστή κωδικών: θα τον χρειαστείς στις άλλες συσκευές σου και κανείς, ούτε εμείς, δεν μπορεί να τον ανακτήσει. Μπορείς να τον αντικαταστήσεις με δική σου φράση πρόσβασης τουλάχιστον $count χαρακτήρων.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Εισάγαγε τον κωδικό ανάκτησης ή τη φράση πρόσβασης που δημιούργησες στην πρώτη σου συσκευή.';

  @override
  String get syncKeyField => 'Κωδικός ανάκτησης ή φράση πρόσβασης';

  @override
  String get syncKeyCopy => 'Αντιγραφή';

  @override
  String get syncKeyCopied => 'Αντιγράφηκε';

  @override
  String get syncKeySavedCheck => 'Τον αποθήκευσα σε ασφαλές μέρος';

  @override
  String syncKeyTooShort(Object count) {
    return 'Χρησιμοποίησε τουλάχιστον $count χαρακτήρες.';
  }

  @override
  String get syncKeyDeriving => 'Δημιουργία κλειδιού…';

  @override
  String get syncKeyError =>
      'Δεν ήταν δυνατή η δημιουργία του κλειδιού. Δοκίμασε ξανά.';

  @override
  String get syncTitle => 'Συγχρονισμός';

  @override
  String get syncSwitchHint =>
      'Κρυπτογράφησε τα πλάνα, τους στόχους, τα γεγονότα και τις ρυθμίσεις σου σε αυτή τη συσκευή και συγχρόνισέ τα με τις άλλες συσκευές σου.';

  @override
  String get syncNever => 'Δεν έχει συγχρονιστεί ακόμα';

  @override
  String syncLastSync(Object time) {
    return 'Τελευταίος συγχρονισμός: $time';
  }

  @override
  String get syncSyncing => 'Συγχρονισμός…';

  @override
  String get syncNow => 'Συγχρονισμός τώρα';

  @override
  String syncPending(Object count) {
    return 'Αλλαγές που περιμένουν αποστολή: $count';
  }

  @override
  String get syncSignedOut =>
      'Συνδέσου για συγχρονισμό μεταξύ των συσκευών σου.';

  @override
  String get syncNeedsKey =>
      'Όρισε παρακάτω το κλειδί συγχρονισμού για να ξεκινήσεις.';

  @override
  String get syncOffline =>
      'Εκτός σύνδεσης. Οι αλλαγές σου αποθηκεύονται σε αυτή τη συσκευή και θα σταλούν όταν συνδεθείς ξανά.';

  @override
  String syncWrongKey(Object count) {
    return 'Αλλαγές από άλλη συσκευή που δεν αποκρυπτογραφήθηκαν: $count. Έλεγξε ότι όλες οι συσκευές δείχνουν το ίδιο αποτύπωμα κλειδιού.';
  }

  @override
  String get syncStorageFull =>
      'Ο χώρος συγχρονισμού του λογαριασμού σου είναι πλήρης.';

  @override
  String get syncServerError =>
      'Ο συγχρονισμός απέτυχε. Θα γίνει νέα προσπάθεια σύντομα.';

  @override
  String get privacyHeadline => 'Τα δεδομένα σου είναι δικά σου';

  @override
  String get privacyOfflineTitle => 'Λειτουργεί εκτός σύνδεσης';

  @override
  String get privacyOfflineText =>
      'Όλη η εφαρμογή τρέχει στη συσκευή σου. Σχεδίασε τη μέρα σου, επεξεργάσου στόχους και λάβε υπενθυμίσεις χωρίς σύνδεση· οι αλλαγές συγχρονίζονται μόλις συνδεθείς ξανά.';

  @override
  String get privacySyncTitle => 'Συγχρονίζει ιδιωτικά';

  @override
  String get privacySyncText =>
      'Το κινητό, ο υπολογιστής και ο browser σου μοιράζονται τα ίδια πλάνα, με κρυπτογράφηση από άκρο σε άκρο και κλειδί που έχουν μόνο οι συσκευές σου. Ο διακομιστής μας αποθηκεύει δεδομένα που δεν μπορεί να διαβάσει.';

  @override
  String get privacyKeyTitle =>
      'Το κλειδί ΤΝ σου δεν φεύγει ποτέ από τη συσκευή σου';

  @override
  String get privacyKeyText =>
      'Χρησιμοποίησε το δικό σου κλειδί ΤΝ: μένει στον ασφαλή χώρο αποθήκευσης της συσκευής σου και πηγαίνει μόνο στον πάροχο ΤΝ σου, ποτέ στον διακομιστή μας και ποτέ στον συγχρονισμό.';

  @override
  String get signInTitle => 'Σύνδεση ή νέος λογαριασμός';

  @override
  String get signInAccountIntro =>
      'Η δημιουργία λογαριασμού και η σύνδεση είναι το ίδιο βήμα: την πρώτη φορά δημιουργείται ο λογαριασμός σου. Τα πλάνα σου μένουν σε αυτό το κινητό.';

  @override
  String get signInWithGoogle => 'Συνέχεια με Google';

  @override
  String get signInOr => 'ή';

  @override
  String get signInWithEmail => 'Συνέχεια με email';

  @override
  String get notifChannelName => 'Υπενθυμίσεις πλάνου';

  @override
  String get notifChannelDescription =>
      'Μια ειδοποίηση όταν αρχίζει κάθε μπλοκ του ημερήσιου πλάνου σου.';

  @override
  String get notifDefaultTitle => 'Ώρα για το επόμενο μπλοκ';

  @override
  String notifBody(Object start, Object end) {
    return 'Τώρα: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Ξεκινά σε 5 λεπτά: $task';
  }

  @override
  String get notifStillOnItTitle => 'Ακόμα σε αυτό;';

  @override
  String get notifActionDone => 'Έγινε';

  @override
  String get notifActionMoveLater => 'Μετακίνηση αργότερα';

  @override
  String get progressAndDate => 'Πρόοδος και ημερομηνία';

  @override
  String get planLoadError =>
      'Δεν ήταν δυνατή η φόρτωση του πλάνου. Δοκίμασε ξανά.';

  @override
  String get pickDay => 'Διάλεξε ημέρα';

  @override
  String get blockStateSaveError =>
      'Δεν ήταν δυνατή η αποθήκευση της κατάστασης του μπλοκ. Δοκίμασε ξανά.';

  @override
  String get indicatorProgressSaveError =>
      'Δεν ήταν δυνατή η αποθήκευση της προόδου του δείκτη. Δοκίμασε ξανά.';

  @override
  String get dataLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των δεδομένων. Δοκίμασε ξανά.';

  @override
  String get generatePlanToday => 'Δημιουργία σημερινού πλάνου';

  @override
  String generatePlanForDate(Object date) {
    return 'Δημιουργία πλάνου για $date';
  }

  @override
  String get activationLevel => 'Επίπεδο ενεργοποίησης';

  @override
  String get noWeekTemplate => 'Χωρίς εβδομαδιαίο πρότυπο';

  @override
  String get restrictionsToday => 'Σημερινοί περιορισμοί (προαιρετικό)';

  @override
  String restrictionsForDate(Object date) {
    return 'Περιορισμοί για $date (προαιρετικό)';
  }

  @override
  String get restrictionsHint =>
      'Π.χ.: Καμία σύσκεψη πριν τις 10… (το διαβάζει η ΤΝ)';

  @override
  String get generatePlan => 'Δημιουργία πλάνου';

  @override
  String get startOverTitle => 'Από την αρχή;';

  @override
  String get startOverBody => 'Το τρέχον πλάνο θα αντικατασταθεί.';

  @override
  String get previousDay => 'Προηγούμενη ημέρα';

  @override
  String get nextDay => 'Επόμενη ημέρα';

  @override
  String get noPlanToday => 'Κανένα πλάνο για σήμερα';

  @override
  String noPlanForDate(Object date) {
    return 'Κανένα πλάνο για $date';
  }

  @override
  String get noPlanHint =>
      'Δημιούργησε ένα εξατομικευμένο πλάνο\nγια να ξεκινήσεις τη μέρα σου.';

  @override
  String get generating => 'Δημιουργία…';

  @override
  String get generateMyPlanToday => 'Δημιουργία του σημερινού μου πλάνου';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Δημιουργία του πλάνου μου για $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Απομένουν $time από το πλάνο';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done από $total μπλοκ',
      one: '$done από $total μπλοκ',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Δεν χωράει σήμερα';

  @override
  String get addError => 'Δεν ήταν δυνατή η προσθήκη. Δοκίμασε ξανά.';

  @override
  String get onlyTodayBlocks => 'Μπορείς να τσεκάρεις μόνο τα σημερινά μπλοκ.';

  @override
  String get howThisScheduleWasMade => 'Πώς φτιάχτηκε αυτό το πρόγραμμα';

  @override
  String get adjusting => 'Προσαρμογή…';

  @override
  String get adjustPlan => 'Προσαρμογή πλάνου';

  @override
  String get adjustHint =>
      'Π.χ.: Μετακίνησε την άσκηση το απόγευμα, πρόσθεσε έναν υπνάκο…';

  @override
  String get applyAdjustment => 'Εφαρμογή προσαρμογής';

  @override
  String get startOver => 'Από την αρχή';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Ένα μπλοκ επικάλυπτε τη σταθερή υποχρέωση (\"$description\", $time) και αφαιρέθηκε.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Η ΤΝ μετακίνησε, συντόμευσε ή αφαίρεσε μια σταθερή υποχρέωση (\"$description\", $time)· επαναφέρθηκε αυτόματα.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Το πρόγραμμά σου είναι γεμάτο σήμερα: βρες χρόνο για \"$name\" ($minutes λεπτά).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αφαιρέθηκαν $count μπλοκ που δεν ήταν δείκτες σου.',
      one: 'Αφαιρέθηκε $count μπλοκ που δεν ήταν δείκτης σου.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Δεν έχει οριστεί κλειδί API για $provider. Πρόσθεσέ το στις Ρυθμίσεις για να δημιουργείς πλάνα με ΤΝ.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Η ΤΝ επέστρεψε απάντηση σε μη αναμενόμενη μορφή. Δοκίμασε ξανά.';

  @override
  String errorAiService(Object code) {
    return 'Η υπηρεσία ΤΝ επέστρεψε σφάλμα (κωδικός $code). Δοκίμασε ξανά σε λίγα λεπτά.';
  }

  @override
  String get errorAiUnreadable =>
      'Η ΤΝ επέστρεψε απάντηση που δεν ήταν κατανοητή. Δοκίμασε ξανά.';

  @override
  String get errorAiTimeout =>
      'Το αίτημα προς την ΤΝ άργησε πολύ. Δοκίμασε ξανά.';

  @override
  String get errorAiConnection =>
      'Δεν ήταν δυνατή η σύνδεση με την υπηρεσία ΤΝ. Έλεγξε τη σύνδεσή σου στο διαδίκτυο και δοκίμασε ξανά.';

  @override
  String get errorUnexpected =>
      'Παρουσιάστηκε απρόσμενο σφάλμα. Δοκίμασε ξανά.';

  @override
  String warnActivationRaised(Object level) {
    return 'Το επίπεδο ενεργοποίησης αυξήθηκε σε \"$level\" λόγω επερχόμενου γεγονότος.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Οι δείκτες χρειάζονται $needed λεπτά σήμερα, αλλά υπάρχουν μόνο $available λεπτά· λείπουν $missing λεπτά.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Αλλαγές πλαισίου: $count (μέγ. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Ενεργός χρόνος ($active λεπτά) κάτω από το ελάχιστο ($min λεπτά).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Ενεργός χρόνος ($active λεπτά) πάνω από το μέγιστο ($max λεπτά).';
  }

  @override
  String get localPlanReasoning =>
      'Πρόγραμμα φτιαγμένο στην εφαρμογή, χωρίς ΤΝ: πρώτα οι σταθερές υποχρεώσεις και τα γεγονότα· μετά κάθε στόχος σε ένα συνεχές μπλοκ, πρώτα αυτός που καθυστερεί περισσότερο';

  @override
  String localPlanPeak(Object time) {
    return ', πνευματική εργασία στην κορύφωση της ενέργειάς σου ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' και άσκηση στην πτώση της ενέργειάς σου ($time)';
  }

  @override
  String get templateAiButton => 'Γράψε το πρόγραμμά μου';

  @override
  String get templateAiTitle => 'Περίγραψε το σταθερό σου πρόγραμμα';

  @override
  String get templateAiHint =>
      'Π.χ.: Δουλειά 8:00–17:00 Δευτέρα έως Παρασκευή, γυμναστήριο Τρίτη και Πέμπτη 19:00–20:30';

  @override
  String get templateAiCreate => 'Δημιουργία μπλοκ';

  @override
  String templateAiAdded(int count) {
    return 'Μπλοκ που προστέθηκαν: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Δεν προστέθηκαν λόγω επικάλυψης: $count';
  }

  @override
  String get templateAiNone =>
      'Δεν βρέθηκε πρόγραμμα. Δοκίμασε με ημέρες και ώρες.';

  @override
  String get templateAiOrImage =>
      'Ή πρόσθεσε μια φωτογραφία ή στιγμιότυπο του προγράμματός σου.';

  @override
  String get templateAiGallery => 'Συλλογή';

  @override
  String get templateAiCamera => 'Κάμερα';

  @override
  String get templateAiImageAdded => 'Η εικόνα προστέθηκε';

  @override
  String get templateAiImageRemove => 'Αφαίρεση εικόνας';

  @override
  String get eventsSearchPremiumOnly =>
      'Χρειάζεσαι Premium για να χρησιμοποιήσεις αυτή τη λειτουργία. Το Premium βρίσκει πραγματικές εκδηλώσεις κοντά σου σχετικές με τους στόχους σου.';

  @override
  String get eventsSearchSeePremium => 'Δες το Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Εκδηλώσεις για τους στόχους σου';

  @override
  String get eventsPremiumTeaserText =>
      'Με το Premium μαθαίνεις όλες τις πραγματικές εκδηλώσεις που σχετίζονται με τους στόχους σου (τουρνουά, γλωσσικές ανταλλαγές, αγώνες δρόμου…) κοντά σου ή online, με ημερομηνία και σύνδεσμο, και τις προσθέτεις στο πλάνο σου με ένα πάτημα.';

  @override
  String get aiChoiceTitle => 'Ποια ΤΝ θέλετε να χρησιμοποιείτε;';

  @override
  String get aiChoiceText =>
      'Μπορείτε να την αλλάξετε όποτε θέλετε στις Ρυθμίσεις → ΤΝ.';

  @override
  String get aiModeDuaStella => 'ΤΝ της DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Τίποτα για ρύθμιση: η ΤΝ τρέχει στον διακομιστή μας. Χρειάζεται λογαριασμό και Premium.';

  @override
  String get aiModeOwnKey => 'Δικό μου κλειδί';

  @override
  String get aiModeOwnKeyText =>
      'Επικολλήστε το κλειδί σας Anthropic ή OpenAI. Το πληρώνετε εσείς και αποθηκεύεται μόνο σε αυτό το κινητό.';

  @override
  String get aiModeLater => 'Αργότερα';

  @override
  String get aiModeLaterText =>
      'Η εφαρμογή λειτουργεί χωρίς ΤΝ, με πλάνα βάσει κανόνων. Μπορείτε να το αλλάξετε στις Ρυθμίσεις → ΤΝ.';

  @override
  String get aiKeyCheck => 'Έλεγχος και αποθήκευση';

  @override
  String get aiKeyChecking => 'Έλεγχος…';

  @override
  String get aiKeyValid => 'Το κλειδί λειτουργεί και αποθηκεύτηκε';

  @override
  String get aiKeyInvalid =>
      'Αυτό το κλειδί δεν λειτουργεί. Ελέγξτε το και δοκιμάστε ξανά.';

  @override
  String get errorAiOff =>
      'Δεν έχει επιλεγεί ΤΝ. Επιλέξτε μία στις Ρυθμίσεις → ΤΝ για να το χρησιμοποιήσετε.';

  @override
  String get errorAiNeedsAccount =>
      'Η ΤΝ της DuaStella χρειάζεται λογαριασμό. Συνδεθείτε από τις Ρυθμίσεις.';

  @override
  String get errorAiNeedsPremium =>
      'Η ΤΝ της DuaStella είναι μέρος του Premium. Αποκτήστε Premium ή χρησιμοποιήστε δικό σας κλειδί στις Ρυθμίσεις → ΤΝ.';

  @override
  String get notNow => 'Όχι τώρα';

  @override
  String get planFree => 'Δωρεάν';

  @override
  String get planFreeDetail =>
      'Στόχοι, ρουτίνες, ημερομηνίες του έτους, ημερήσια πλάνα και υπενθυμίσεις, δωρεάν για πάντα. Πλάνα με κανόνες ή με το δικό σας κλειδί.';

  @override
  String get onboardingAccountRequiredTitle => 'Ο λογαριασμός σας';

  @override
  String get onboardingAccountRequiredText =>
      'Η ΤΝ της DuaStella λειτουργεί μέσω του διακομιστή μας, γι\' αυτό χρειάζεται λογαριασμό. Συνδεθείτε με Google ή με το email σας.';

  @override
  String get onboardingPlansTitle => 'Επιλέξτε πλάνο';

  @override
  String get onboardingFreeNeedsPremium =>
      'Η ΤΝ της DuaStella χρειάζεται Premium. Επιλέξτε άλλη επιλογή ΤΝ.';

  @override
  String get onboardingSignInTitle => 'Δημιουργήστε λογαριασμό';

  @override
  String get onboardingSignInText =>
      'Συνδεθείτε για να ξεκινήσετε. Το πρώτο σας παράδειγμα με ΤΝ είναι δικό μας κέρασμα.';

  @override
  String get demoTitle => 'Ποιος είναι ένας στόχος σας;';

  @override
  String get demoText =>
      'Οτιδήποτε: μεγάλο, μικρό ή λίγο τρελό. Γράψτε το και δείτε πώς η DuaStella θα το έκανε πραγματικότητα.';

  @override
  String get demoHint => 'π.χ. Να μιλάω ιταλικά πριν το καλοκαίρι';

  @override
  String get demoButton => 'Δείξτε μου';

  @override
  String get demoLoading => 'Σχεδιάζω τον στόχο σας…';

  @override
  String demoBy(String date) {
    return 'Έως $date';
  }

  @override
  String get demoMetricsTitle => 'Μετρήσιμες ενέργειες';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes λεπ. η καθεμία';
  }

  @override
  String get demoStepsTitle => 'Βήματα';

  @override
  String get demoSavedForLater =>
      'Όταν ορίσετε τους στόχους σας, αυτός θα είναι έτοιμος για αποθήκευση.';

  @override
  String get demoUsed => 'Έχετε ήδη χρησιμοποιήσει το δωρεάν παράδειγμά σας.';

  @override
  String get demoError =>
      'Δεν μπορέσαμε να δημιουργήσουμε το παράδειγμα. Δοκιμάστε ξανά ή γράψτε τον στόχο αλλιώς.';

  @override
  String get demoSkip => 'Παράλειψη';

  @override
  String get starterTitle => 'Ξεκινήστε από πρότυπο';

  @override
  String get starterHint =>
      'Ένα πάτημα και συμπληρώνεται. Αλλάξτε ό,τι θέλετε και αποθηκεύστε.';

  @override
  String get starterHoursApplied =>
      'Συμπληρώθηκε. Ελέγξτε τις ώρες και αποθηκεύστε.';

  @override
  String get starterStudent => 'Φοιτητής';

  @override
  String get starterOffice => 'Γραφείο 9–17';

  @override
  String get starterShift => 'Εργασία σε βάρδιες (6–14)';

  @override
  String get starterFreelancer => 'Ελεύθερος επαγγελματίας';

  @override
  String get starterBlockClasses => 'Μαθήματα';

  @override
  String get starterBlockShift => 'Βάρδια';

  @override
  String get starterObjLanguage => 'Να μάθω μια γλώσσα';

  @override
  String get starterObjRun => 'Να τρέξω 10 χλμ.';

  @override
  String get starterObjExam => 'Να περάσω μια εξέταση';

  @override
  String get starterObjReading => 'Να διαβάσω 6 βιβλία';

  @override
  String get starterMetricLessons => 'Μαθήματα γλώσσας';

  @override
  String get starterMetricRuns => 'Προπονητικά τρεξίματα';

  @override
  String get starterMetricStudy => 'Συνεδρίες μελέτης';

  @override
  String get starterMetricReading => 'Συνεδρίες ανάγνωσης';

  @override
  String get starterUnitLessons => 'μαθήματα';

  @override
  String get starterUnitRuns => 'τρεξίματα';

  @override
  String get starterUnitSessions => 'συνεδρίες';

  @override
  String get starterUnitBooks => 'βιβλία';

  @override
  String get guideFreeTimeTotal => 'την εβδομάδα για τους στόχους σου';

  @override
  String get guideFitTitle => 'Χωράνε οι στόχοι σου;';

  @override
  String get guideFitFits =>
      'Χωράνε. Τα πλάνα σου θα μοιράσουν τη δουλειά στον ελεύθερο χρόνο σου.';

  @override
  String get guideFitTight =>
      'Είναι οριακό. Γίνεται, αλλά με μικρό περιθώριο: κάθε χαμένη μέρα θα μετρήσει.';

  @override
  String get guideFitNoFit =>
      'Έτσι δεν χωράνε. Μετάθεσε μια προθεσμία, μείωσε έναν στόχο ή αφαίρεσε έναν στόχο.';

  @override
  String get guideFitReview => 'Έλεγχος στόχων';

  @override
  String get guideContinueAnyway => 'Συνέχεια παρ\' όλα αυτά';

  @override
  String get demoUnavailable =>
      'Το παράδειγμα με ΤΝ δεν είναι διαθέσιμο αυτή τη στιγμή. Πάτησε Παράλειψη για να συνεχίσεις: τους στόχους σου μπορείς να τους ορίσεις αργότερα.';

  @override
  String get demoBusy =>
      'Η ΤΝ είναι απασχολημένη αυτή τη στιγμή. Δοκίμασε ξανά σε ένα λεπτό ή πάτησε Παράλειψη.';

  @override
  String get demoLoadingProfile =>
      'Φαντάζομαι κάποιον που το έχει ήδη πετύχει…';

  @override
  String get demoLoadingActions =>
      'Το κάνω ενέργειες που μπορείς να επαναλαμβάνεις και να μετράς…';

  @override
  String get demoLoadingSteps => 'Βάζω τα βήματα στη σειρά…';

  @override
  String get introHoursTitle => 'Πότε αρχίζει και πότε τελειώνει η μέρα σου;';

  @override
  String get introHoursText =>
      'Πάτησε για να ορίσεις πότε ξυπνάς και πότε πας για ύπνο.';

  @override
  String get introHoursAwake => 'ξύπνιος κάθε μέρα';

  @override
  String get introHoursNote =>
      'Τα πλάνα σου αρχίζουν 30 λεπτά αφού ξυπνήσεις και τελειώνουν 30 λεπτά πριν τον ύπνο. Μπορείς να τα ρυθμίσεις στις Ρυθμίσεις.';

  @override
  String get introHoursTooShort =>
      'Άφησε τουλάχιστον 2 ώρες ανάμεσα στο ξύπνημα και τον ύπνο.';

  @override
  String get introWeekTitle => 'Πώς είναι η συνηθισμένη σου εβδομάδα;';

  @override
  String introWeekText(String tab) {
    return 'Διάλεξε αυτή που μοιάζει περισσότερο με τη δική σου. Κάθε μπλοκ αλλάζει αργότερα στο «$tab».';
  }

  @override
  String get introWeekExisting =>
      'Έχεις ήδη σταθερή εβδομάδα. Μπορείς να προσαρμόσεις τα μπλοκ της εδώ ή αργότερα.';

  @override
  String get introWeekAdjust => 'Προσαρμογή μπλοκ';

  @override
  String introGoalNeeds(String goal, String time) {
    return 'Το «$goal» θέλει περίπου $time την εβδομάδα.';
  }

  @override
  String get introGoalFits => 'Χωράει, με περιθώριο.';

  @override
  String get introGoalTight =>
      'Χωράει, αλλά οριακά: κάθε χαμένη μέρα θα μετρήσει.';

  @override
  String get introGoalNoFit =>
      'Έτσι δεν χωράει. Όταν το αποθηκεύσεις, μπορείς να μεταθέσεις την προθεσμία ή να μειώσεις τον στόχο.';

  @override
  String get aiRecommended => 'Προτεινόμενη';

  @override
  String get recapTitle => 'Η χθεσινή σας πρόοδος';

  @override
  String get recapIntro => 'Αυτό κάνατε χθες και τόσο πιο κοντά σας έφερε:';

  @override
  String recapReps(String done, String progress) {
    return '$done χθες · τώρα $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · στόχος $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% πιο κοντά στον στόχο';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% πιο κοντά στον στόχο αυτού του δείκτη';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Στόχος · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Πάμε';

  @override
  String get catchUpTitle => 'Ενημέρωση';

  @override
  String get catchUpIntro =>
      'Πώς πήγαν αυτά τα μπλοκ των τελευταίων ημερών; Η πρόοδός σου διορθώνεται πριν σχεδιαστεί η σημερινή μέρα.';

  @override
  String get catchUpDone => 'Έγινε';

  @override
  String get catchUpPart => 'Μέρος';

  @override
  String get catchUpSkipped => 'Παραλείφθηκε';

  @override
  String catchUpReps(String count) {
    return '$count επαναλήψεις στο πλάνο';
  }

  @override
  String get catchUpRepsDone => 'Επαναλήψεις που έγιναν';

  @override
  String get catchUpContinue => 'Σχεδίασε το σήμερα';

  @override
  String get reviewChip => 'Οι δείκτες ολοκληρώθηκαν · πώς πήγε;';

  @override
  String get reviewAchievedChip => 'Επιτεύχθηκε';

  @override
  String get reviewMissedChip => 'Δεν επιτεύχθηκε';

  @override
  String get reviewTitle => 'Όλοι οι δείκτες ολοκληρώθηκαν 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Πετύχατε το «$goal»;';
  }

  @override
  String get reviewYes => 'Ναι, το πέτυχα';

  @override
  String get reviewNo => 'Όχι ακριβώς';

  @override
  String get reviewWhatWrong => 'Τι πήγε στραβά;';

  @override
  String get reviewWhatWrongHint =>
      'Π.χ. έκανα όλα τα μαθήματα αλλά ακόμα δεν μπορώ να κάνω συζήτηση';

  @override
  String get reviewNewWithAi => 'Νέος στόχος με ΤΝ';

  @override
  String get reviewRetry => 'Ξανά μόνος μου';

  @override
  String get reviewJustSave => 'Απλώς αποθήκευση';

  @override
  String get reviewCongrats => 'Συγχαρητήρια! Ο στόχος επιτεύχθηκε.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Ο στόχος μου ήταν «$goal». Ολοκλήρωσα όλους τους δείκτες αλλά δεν τον πέτυχα. Τι πήγε στραβά: $note. Φτιάξε μου έναν νέο στόχο που να το διορθώνει.';
  }

  @override
  String get getsFasterWithPractice => 'Γίνεται πιο γρήγορο με την εξάσκηση';

  @override
  String get getsFasterWithPracticeHint =>
      'Κάθε επανάληψη παίρνει λίγο λιγότερο χρόνο από την προηγούμενη (έως το μισό), οπότε χωρούν περισσότερες τη μέρα';

  @override
  String get eventsLocationAsk =>
      'Πού να ψάξουμε για εκδηλώσεις; Το χρησιμοποιούμε μόνο για αναζήτηση εκδηλώσεων· μπορείτε να το αλλάξετε στις Ρυθμίσεις.';

  @override
  String get eventsUseMyLocation => 'Χρήση της τοποθεσίας μου';

  @override
  String get eventsLocationFailed =>
      'Δεν βρέθηκε η τοποθεσία σας. Γράψτε την πόλη σας.';

  @override
  String get eventsSearching =>
      'Αναζήτηση στο διαδίκτυο για εκδηλώσεις για τους στόχους σας… μπορεί να πάρει έως ένα λεπτό.';

  @override
  String get settingsGroupDay => 'Η μέρα σου';

  @override
  String get settingsGroupNotifications => 'Ειδοποιήσεις';

  @override
  String get settingsGroupCalendar => 'Ημερολόγιο και εκδηλώσεις';

  @override
  String get settingsGroupAccount => 'Λογαριασμός και συγχρονισμός';

  @override
  String get settingsGroupApp => 'Εφαρμογή';

  @override
  String get eventFinderTitle => 'Εύρεση εκδηλώσεων';

  @override
  String get eventFinderSearch => 'Αναζήτηση';

  @override
  String get eventFinderAllGoals => 'Όλοι οι στόχοι';

  @override
  String get eventFinderWhen => 'Πότε';

  @override
  String get eventFinderWhere => 'Πού';

  @override
  String get eventFinderAnyDay => 'Οποιαδήποτε μέρα';

  @override
  String get eventFinderWeekdays => 'Ημέρες της εβδομάδας';

  @override
  String get eventFinderPeriod => 'Ημερομηνίες';

  @override
  String get eventFinderThisWeekend => 'Αυτό το Σαββατοκύριακο';

  @override
  String get eventFinderNext2Weeks => 'Επόμενες 2 εβδομάδες';

  @override
  String get eventFinderThisMonth => 'Αυτός ο μήνας';

  @override
  String get eventFinderNext3Months => 'Επόμενοι 3 μήνες';

  @override
  String get eventFinderDistance => 'Απόσταση';

  @override
  String get eventFinderAnyDistance => 'Οποιαδήποτε απόσταση';

  @override
  String eventFinderKm(int km) {
    return '$km χλμ.';
  }

  @override
  String get eventFinderList => 'Λίστα';

  @override
  String get eventFinderMap => 'Χάρτης';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Διάλεξε πότε, πού και ποιους στόχους και πάτησε Αναζήτηση.';

  @override
  String get eventFinderNoMatch =>
      'Καμία εκδήλωση δεν ταιριάζει με αυτά τα φίλτρα.';

  @override
  String eventFinderAway(int km) {
    return 'Σε $km χλμ.';
  }

  @override
  String get eventFinderApply => 'Εφαρμογή';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online ή εκτός χάρτη: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Δεν υπάρχουν ακόμη εκδηλώσεις για αυτόν τον στόχο. Πάτησε Αναζήτηση.';

  @override
  String get eventFinderSeeAll => 'Δες όλες';

  @override
  String get generateMonth => 'Δημιουργία μήνα';

  @override
  String generateMonthTitle(String month) {
    return 'Προγραμματισμός $month';
  }

  @override
  String get generateMonthIntro =>
      'Κάθε μέρα από σήμερα ως το τέλος του μήνα προγραμματίζεται όπως μια μεμονωμένη μέρα: οι ώρες σου, οι επαναλήψεις που χρειάζονται, οι εκδηλώσεις και το πρότυπο εβδομάδας σου. Κάθε μέρα υπολογίζει τις επαναλήψεις των προηγούμενων ημερών.';

  @override
  String get generateMonthKeepExisting =>
      'Διατήρηση ημερών που έχουν ήδη πρόγραμμα';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Προγραμματισμός ημέρας $done από $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Ημέρες με πρόγραμμα: $count';
  }

  @override
  String get generateMonthNothing =>
      'Κάθε μέρα αυτού του μήνα είχε ήδη πρόγραμμα.';

  @override
  String get settingsWhatsNew => 'Τι νέο υπάρχει';

  @override
  String get changelogLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των νέων. Δοκιμάστε ξανά.';

  @override
  String get changelogViewOnWebsite => 'Προβολή στον ιστότοπο';

  @override
  String get settingsFeedback => 'Αποστολή σχολίων / Αναφορά προβλήματος';

  @override
  String get feedbackTypeFeedback => 'Σχόλια';

  @override
  String get feedbackTypeProblem => 'Πρόβλημα';

  @override
  String get feedbackMessage => 'Μήνυμα';

  @override
  String get feedbackMessageRequired => 'Γράψτε ένα μήνυμα.';

  @override
  String get feedbackEmail => 'Email για απάντηση (προαιρετικό)';

  @override
  String get feedbackSend => 'Αποστολή';

  @override
  String get feedbackSent => 'Ευχαριστούμε! Το μήνυμά σας στάλθηκε.';

  @override
  String get feedbackSendError =>
      'Δεν ήταν δυνατή η αποστολή του μηνύματος. Δοκιμάστε ξανά.';

  @override
  String get feedbackAttachSettings =>
      'Επισύναψη των ρυθμίσεων του πλάνου μου (ανώνυμα)';

  @override
  String get feedbackAttachedPreview => 'Αποστέλλεται μαζί με το μήνυμά σας:';

  @override
  String get eventAiButton => 'Γράψε την εκδήλωσή μου';

  @override
  String get eventAiTitle => 'Περίγραψε την εκδήλωσή σου';

  @override
  String get eventAiHint =>
      'Π.χ. Μαραθώνιος της πόλης στις 15 Μαρτίου στις 9:00, χρειάζομαι έναν μήνα προετοιμασίας. Οδοντίατρος την επόμενη Παρασκευή στις 17:00.';

  @override
  String get eventAiFilled => 'Συμπληρώθηκε. Έλεγξέ το και αποθήκευσε.';

  @override
  String get eventAiNoDate =>
      'Συμπληρώθηκε, αλλά δεν υπήρχε ημερομηνία: διάλεξε μία και αποθήκευσε.';

  @override
  String get eventAiNone =>
      'Δεν βρέθηκε εκδήλωση. Δοκίμασε με όνομα και ημερομηνία.';

  @override
  String get eventAiManyTitle => 'Προσθήκη αυτών των εκδηλώσεων;';

  @override
  String eventAiAdded(int count) {
    return 'Εκδηλώσεις που προστέθηκαν: $count';
  }

  @override
  String get eventAiChooseDate => 'Διάλεξε ημερομηνία';

  @override
  String get eventAiManual => 'Χειροκίνητη συμπλήρωση';

  @override
  String get eventAiOneTitle => 'Προσθήκη αυτής της εκδήλωσης;';

  @override
  String get eventAiEdit => 'Επεξεργασία';

  @override
  String get catchUpAllDone => 'Έγιναν όλα';

  @override
  String get catchUpAllSkipped => 'Παραλείφθηκαν όλα';

  @override
  String get indicatorWhen => 'Πότε';

  @override
  String get indicatorWhenHint =>
      'Το πλάνο το τοποθετεί μόνο σε αυτές τις ώρες.';

  @override
  String get whenAnyTime => 'Οποιαδήποτε ώρα';

  @override
  String get whenMorning => 'Πρωί';

  @override
  String get whenAfternoon => 'Απόγευμα';

  @override
  String get whenEvening => 'Βράδυ';

  @override
  String get whenCustom => 'Συγκεκριμένες ώρες';

  @override
  String get indicatorWhenTooShort =>
      'Αυτές οι ώρες είναι λιγότερες από μία επανάληψη.';

  @override
  String get indicatorPriority => 'Προτεραιότητα σε αυτόν τον στόχο';

  @override
  String get indicatorPriorityHint =>
      'Μπαίνει πριν από τους άλλους δείκτες του στόχου και χρησιμοποιεί πρώτος τον ελεύθερο χρόνο του. Οι άλλοι στόχοι δεν αλλάζουν.';

  @override
  String get settingsSameDay => 'Η ίδια μέρα κάθε μέρα';

  @override
  String get settingsSameDayHint =>
      'Τα νέα πλάνα κρατούν κάθε δείκτη την ίδια ώρα με την τελευταία παρόμοια μέρα σας. Όταν ένας τελειώσει, τη θέση του παίρνει άλλος από τον στόχο.';

  @override
  String get settingsTheme => 'Εμφάνιση';

  @override
  String get settingsThemeDark => 'Σκούρο';

  @override
  String get settingsThemeLight => 'Φωτεινό';

  @override
  String get settingsContactHint =>
      'Κάτι δεν λειτουργεί ή έχετε μια ιδέα; Διαβάζω κάθε μήνυμα.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Προτιμάτε email; Γράψτε στο $email';
  }

  @override
  String get feedbackSendByEmail => 'Αποστολή με email';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Δεν βρέθηκε εφαρμογή email. Η διεύθυνση $email αντιγράφηκε.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: σχόλια';

  @override
  String get goalTreeTitle => 'Δέντρο στόχου';

  @override
  String get goalTreeOpen => 'Δες το δέντρο του στόχου';

  @override
  String get goalTreeOpenHint => 'Πού πηγαίνεις και τι έχεις ήδη πετύχει';

  @override
  String get goalTreeStart => 'Αρχή';

  @override
  String get goalTreeReached => 'Επιτεύχθηκε';

  @override
  String get goalTreeHere => 'Είσαι εδώ';

  @override
  String get goalTreeAhead => 'Έρχεται';

  @override
  String get goalTreeLocked => 'Έρχεται μετά το τρέχον βήμα';

  @override
  String goalTreeIndicator(String name) {
    return 'Δείκτης: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done από $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Απομένουν $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% της διαδρομής';
  }

  @override
  String get goalTreeHint =>
      'Σύρε για να κινηθείς, τσίμπησε για ζουμ. Πάτησε ένα βήμα για να το δεις.';

  @override
  String get goalTreeRecenter => 'Πήγαινε εκεί που είσαι';

  @override
  String get goalTreeShowAll => 'Δες όλο το δέντρο';

  @override
  String get goalTreeNoPath =>
      'Ορισμένοι δείκτες δεν έχουν ακόμη διαδρομή, οπότε το κλαδί τους δείχνει μόνο τον δείκτη.';

  @override
  String get goalTreeNoJoins =>
      'Οι δείκτες σου δεν ενώνονται ακόμη, οπότε κάθε ρίζα πηγαίνει κατευθείαν στον στόχο.';

  @override
  String get goalTreeGenerate => 'Δημιουργία διαδρομής';

  @override
  String get goalTreeGenerated => 'Η διαδρομή δημιουργήθηκε';

  @override
  String get goalTreeRegenerate => 'Δημιουργία διαδρομής ξανά';

  @override
  String get goalTreeFixHint => 'Σου ταιριάζει αυτό το κομμάτι;';

  @override
  String get goalTreeAlreadyDone => 'Έγινε ήδη';

  @override
  String get goalTreeTooVague => 'Πολύ αόριστο, χώρισέ το';

  @override
  String get goalTreeNotForMe => 'Όχι για μένα, άλλος τρόπος';

  @override
  String get goalTreeUpdated => 'Το δέντρο ενημερώθηκε';

  @override
  String get goalTreeRebuildTitle => 'Να αναλυθεί ξανά ο στόχος;';

  @override
  String get goalTreeRebuildBody =>
      'Η ΤΝ φτιάχνει ξανά το δέντρο, όσο πιο εύκολα γίνεται, και τα κομμάτια του αντικαθιστούν τους δείκτες του στόχου. Η καταγεγραμμένη πρόοδος χάνεται.';

  @override
  String get planGoalsChanged =>
      'Οι στόχοι σου άλλαξαν από τότε που έγινε αυτό το πλάνο, οπότε κάποια μπλοκ είναι για βήματα που δεν υπάρχουν πια.';

  @override
  String get planGoalsChangedRemake => 'Φτιάξε ξανά το σημερινό πλάνο';

  @override
  String indicatorBy(String date) {
    return 'έως $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Καθυστέρηση $percent%';
  }
}
