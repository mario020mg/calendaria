// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get offlineBadge =>
      'Hors ligne · vos données sont enregistrées sur cet appareil';

  @override
  String get activationRecovery => 'Jour de récupération';

  @override
  String get activationSoft => 'Rythme doux';

  @override
  String get activationNormal => 'Journée normale';

  @override
  String get activationIntense => 'Journée intense';

  @override
  String get activationSprint => 'Mode sprint';

  @override
  String get actionWork => 'Travail';

  @override
  String get actionMeeting => 'Réunion';

  @override
  String get actionExercise => 'Sport';

  @override
  String get actionMeal => 'Repas';

  @override
  String get actionLearning => 'Apprentissage';

  @override
  String get actionAdmin => 'Administratif';

  @override
  String get actionCreative => 'Créatif';

  @override
  String get actionRest => 'Repos';

  @override
  String get actionFree => 'Libre';

  @override
  String get actionCommute => 'Trajet';

  @override
  String get actionPersonal => 'Personnel';

  @override
  String get slotMorning => 'Toute la matinée';

  @override
  String get slotAfternoon => 'Tout l\'après-midi';

  @override
  String get slotEvening => 'Toute la soirée';

  @override
  String get slotAllDay => 'Toute la journée';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navObjectives => 'Objectifs';

  @override
  String get navEvents => 'Événements';

  @override
  String get navWeek => 'Semaine';

  @override
  String get navSettings => 'Réglages';

  @override
  String get discardChangesTitle => 'Abandonner les modifications ?';

  @override
  String get discardChangesBody =>
      'Les modifications non enregistrées seront perdues.';

  @override
  String get cancel => 'Annuler';

  @override
  String get discard => 'Abandonner';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyModerate => 'Modérée';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get difficultyVeryHard => 'Très difficile';

  @override
  String get difficultyUnreachable => 'Inatteignable';

  @override
  String get difficultyTitle => 'Difficulté';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indicateurs ont dépassé leur échéance sans être terminés.',
      one: '$count indicateur a dépassé son échéance sans être terminé.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Il ne te reste plus de temps libre avant le $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'D\'ici le $date, il te faut $pct % de ton temps libre : ça ne rentre pas.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'D\'ici le $date, tu utiliseras $pct % de ton temps libre.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements avant tes échéances',
      one: '$count événement avant tes échéances',
      zero: 'Aucun événement avant tes échéances',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements avant tes échéances ($time réservées)',
      one: '$count événement avant tes échéances ($time réservées)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Il te faut $time par jour';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Il te reste $time libres par jour après ton emploi du temps fixe';
  }

  @override
  String perDay(Object amount) {
    return '$amount/jour';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/jour²';
  }

  @override
  String get ofGoal => 'de l\'objectif';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Vitesse de progression : $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Accélération de progression : $value';
  }

  @override
  String get requiredLabel => 'Nécessaire :';

  @override
  String get onTrack => 'Dans les temps';

  @override
  String get behind => 'En retard';

  @override
  String get breakdownTitle => 'Plan du jour';

  @override
  String breakdownShort(Object time) {
    return 'Il manque $time · le plus urgent d\'abord';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Il te faut $needed sur $free libres';
  }

  @override
  String get breakdownStepTime => 'Temps disponible';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level : max. $time actives';
  }

  @override
  String get breakdownStepReps => 'Répétitions du jour';

  @override
  String get breakdownNothingDue => 'Rien à faire aujourd\'hui';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name : $reps (reste $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Temps nécessaire';

  @override
  String breakdownTotal(Object time) {
    return 'Total : $time';
  }

  @override
  String get breakdownStepEvents => 'Événements';

  @override
  String get breakdownNoEvents => 'Aucun aujourd\'hui';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name : $time réservées';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name : sans durée, tu trouves le créneau';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Préparer $name (dans $count jours)',
      one: 'Préparer $name (dans $count jour)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Actions en attente pour $name';
  }

  @override
  String get breakdownStepFixed => 'Emploi du temps fixe';

  @override
  String get breakdownNoFixed => 'Pas d\'emploi du temps fixe';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'échu le $date';
  }

  @override
  String get breakdownDeadlineToday => 'échéance aujourd\'hui';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jusqu\'au $date, $count jours',
      one: 'jusqu\'au $date, $count jour',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Libre pour les indicateurs';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time d\'événements';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fixe';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Pas assez de temps : il manque $time, le plus urgent passe en premier';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Tout rentre, il reste $time';
  }

  @override
  String get blockMarkDone => 'Marquer comme fait';

  @override
  String get blockMoveLater => 'Déplacer plus tard';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Déplace « $label » plus tard';
  }

  @override
  String get blockSkip => 'Passer ce bloc';

  @override
  String blockSkipRequest(Object label) {
    return 'Supprime le bloc « $label » et comble le vide';
  }

  @override
  String get templatesLoadError =>
      'Impossible de charger les semaines types. Veuillez réessayer.';

  @override
  String get templatesTitle => 'Semaine type';

  @override
  String get templatesSubtitle => 'Ta semaine de référence';

  @override
  String get templatesNew => 'Nouvelle semaine type';

  @override
  String get templatesEmpty => 'Aucune semaine type.';

  @override
  String get templatesEmptyHint =>
      'Indique tes engagements fixes ; le plan quotidien ne les chevauchera jamais.';

  @override
  String get objectivesLoadError =>
      'Impossible de charger les objectifs. Veuillez réessayer.';

  @override
  String get objectivesCreateWithAi => 'Créer avec l\'IA';

  @override
  String get objectivesNew => 'Nouvel objectif';

  @override
  String get objectivesEmpty => 'Aucun objectif pour l\'instant.';

  @override
  String get objectivesEmptyHint =>
      'Fixe-toi un objectif mesurable avec une échéance.';

  @override
  String get objectivesWriteSeveralWithAi => 'En écrire plusieurs avec l\'IA';

  @override
  String get planMonthly => 'Mensuel';

  @override
  String get planMonthlyPrice => '4,99 € / mois';

  @override
  String get planMonthlyDetail => 'Résiliable à tout moment.';

  @override
  String get planYearly => 'Annuel';

  @override
  String get planYearlyPrice => '39,99 € / an';

  @override
  String get planYearlyDetail => 'Soit 3,33 € par mois.';

  @override
  String get planYearlyBadge => 'Économise 33 %';

  @override
  String get planLifetime => 'À vie';

  @override
  String get planLifetimePrice => '99,99 € une fois';

  @override
  String get planLifetimeDetail => 'Un seul paiement, sans renouvellement.';

  @override
  String get premiumBenefit1 => 'Plans quotidiens avec IA illimités';

  @override
  String get premiumBenefit2 => 'Suggestions quand un objectif prend du retard';

  @override
  String get premiumFreePromise =>
      'Toute la planification et les rappels restent gratuits pour toujours. Premium couvre uniquement l\'IA hébergée de DuaStella.';

  @override
  String get premiumActivated => 'Premium activé ! Merci.';

  @override
  String get premiumNoPaymentYet =>
      'Aucun paiement trouvé pour l\'instant. Si tu viens de payer, attends quelques secondes.';

  @override
  String get premiumCheckFailed =>
      'Impossible de vérifier l\'abonnement. Vérifie ta connexion.';

  @override
  String get premiumCompleteInBrowser =>
      'Termine le paiement dans le navigateur et reviens dans l\'app pour l\'activer.';

  @override
  String get premiumLinkCopied =>
      'Impossible d\'ouvrir le navigateur. Lien de paiement copié dans le presse-papiers.';

  @override
  String get premiumPaymentFailed =>
      'Impossible de finaliser le paiement. Veuillez réessayer.';

  @override
  String get premiumPending =>
      'Google Play attend le paiement. Premium s\'activera dès qu\'il sera finalisé.';

  @override
  String get premiumOtherAccount =>
      'Cet achat appartient à un autre compte DuaStella. Connecte-toi avec ce compte pour l\'utiliser.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play n\'est pas disponible sur cet appareil.';

  @override
  String get premiumManage => 'Gérer';

  @override
  String get premiumActive => 'Premium actif';

  @override
  String get premiumThanks => 'Merci de soutenir Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Formule $plan. Merci de soutenir Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Transforme tes objectifs en répétitions quotidiennes.';

  @override
  String get processing => 'Traitement…';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get checking => 'Vérification…';

  @override
  String get premiumAlreadyPaid => 'J\'ai déjà payé : vérifier l\'abonnement';

  @override
  String get aiModelEmpty => 'Le modèle ne peut pas être vide.';

  @override
  String get aiSavedMissingKey =>
      'Réglages enregistrés. Il manque une clé API pour utiliser l\'IA.';

  @override
  String get settingsSaved => 'Réglages enregistrés';

  @override
  String get saveError => 'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get settingsLoadError => 'Impossible de charger les réglages.';

  @override
  String get retry => 'Réessayer';

  @override
  String get aiProviderTitle => 'Fournisseur d\'IA';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get save => 'Enregistrer';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Clé API $provider';
  }

  @override
  String get aiModelLabel => 'Modèle';

  @override
  String get settingsWindowError =>
      'La fin de la journée doit être après son début.';

  @override
  String get settingsUsableHours => 'Heures utilisables';

  @override
  String get settingsDefaultActivation => 'Activation par défaut';

  @override
  String get settingsAdvanced => 'Options avancées';

  @override
  String get settingsContextSwitches => 'Changements de contexte';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Maximum par jour : $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Marge de transition : $minutes min';
  }

  @override
  String get settingsEnergy => 'Énergie';

  @override
  String get settingsPeakStart => 'Début du pic';

  @override
  String get settingsPeakEnd => 'Fin du pic';

  @override
  String get settingsValleyStart => 'Début du creux';

  @override
  String get settingsValleyEnd => 'Fin du creux';

  @override
  String get active => 'Actif';

  @override
  String get templateWhatTitle => 'Que vas-tu faire ?';

  @override
  String get templateWhatHint => 'ex. Réviser pour l\'examen';

  @override
  String get next => 'Suivant';

  @override
  String get category => 'Catégorie';

  @override
  String get back => 'Retour';

  @override
  String get templateWhenTitle => 'À quelle heure ?';

  @override
  String get start => 'Début';

  @override
  String get end => 'Fin';

  @override
  String get endAfterStart => 'L\'heure de fin doit être après le début';

  @override
  String templateOverlaps(Object days) {
    return 'Chevauche un bloc existant : $days';
  }

  @override
  String get templateRepeatOn => 'Répéter le :';

  @override
  String get confirm => 'Confirmer';

  @override
  String get templateNameRequired =>
      'Le nom de la semaine type est obligatoire.';

  @override
  String get templateDeleteTitle => 'Supprimer la semaine ?';

  @override
  String templateDeleteBody(Object name) {
    return '« $name » et tous ses blocs seront supprimés définitivement.';
  }

  @override
  String get delete => 'Supprimer';

  @override
  String get templateDeleteError =>
      'Impossible de supprimer la semaine type. Veuillez réessayer.';

  @override
  String get templateNameHint => 'Nom de la semaine type…';

  @override
  String get templateDeleteTooltip => 'Supprimer la semaine type';

  @override
  String get templateNoBlocks => 'Aucun bloc ce jour-là';

  @override
  String get templateNoBlocksHint =>
      'Appuie sur « Nouveau bloc » pour ajouter tes engagements fixes.';

  @override
  String get templateDeleteBlock => 'Supprimer le bloc';

  @override
  String get templateNewBlock => 'Nouveau bloc';

  @override
  String get eventsLoadError =>
      'Impossible de charger les événements. Veuillez réessayer.';

  @override
  String get eventsSubtitle => 'Dates importantes de l\'année';

  @override
  String get eventsNew => 'Nouvel événement';

  @override
  String get eventsEmpty => 'Aucun événement annuel';

  @override
  String get eventsEmptyHint =>
      'Ajoute anniversaires, fêtes\net autres dates récurrentes.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de préparation',
      one: '$count jour de préparation',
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
  String get eventNewPostAction => 'Nouvelle action de suivi';

  @override
  String get description => 'Description';

  @override
  String get eventPostActionHint => 'ex. Envoyer un remerciement';

  @override
  String get eventDeadlineHours => 'Délai (heures)';

  @override
  String get enterNumberAboveZero => 'Saisis un nombre supérieur à 0';

  @override
  String get eventActionType => 'Type d\'action';

  @override
  String get add => 'Ajouter';

  @override
  String get eventDelete => 'Supprimer l\'événement';

  @override
  String deleteConfirmBody(Object name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get remove => 'Supprimer';

  @override
  String get deleteError => 'Échec de la suppression. Veuillez réessayer.';

  @override
  String get eventEdit => 'Modifier l\'événement';

  @override
  String get name => 'Nom';

  @override
  String get eventNameHint => 'ex. Réunion annuelle';

  @override
  String get requiredField => 'Obligatoire';

  @override
  String get eventDate => 'Date';

  @override
  String get eventAnnual => 'Chaque année';

  @override
  String get eventOneOff => 'Une seule fois';

  @override
  String get eventsSearchNow => 'Rechercher des événements maintenant';

  @override
  String eventsSearchDone(int count) {
    return 'Événements suggérés trouvés : $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Ajoutez d\'abord un objectif pour rechercher des événements liés.';

  @override
  String get eventsSearchLimit =>
      'Vous avez atteint la limite de recherches d\'événements. Réessayez plus tard.';

  @override
  String get settingsEventLocation => 'Lieu des événements';

  @override
  String get settingsCity => 'Ville';

  @override
  String get settingsCityHint => 'p. ex. Paris';

  @override
  String get settingsOnlineOnly => 'Événements en ligne uniquement';

  @override
  String get eventsSearchError =>
      'Impossible de rechercher des événements. Veuillez réessayer.';

  @override
  String get eventsSuggested => 'Suggérés';

  @override
  String get eventsSuggestedAdd => 'Ajouter';

  @override
  String get eventsSuggestedAdded => 'Événement ajouté à vos événements';

  @override
  String get eventsSuggestedAddError => 'Impossible d\'ajouter l\'événement.';

  @override
  String get eventsSuggestedOpenLink => 'Ouvrir le lien';

  @override
  String get eventsSuggestedOpenError => 'Impossible d\'ouvrir le lien.';

  @override
  String get eventSlot => 'Moment de la journée';

  @override
  String get eventSlotHelper =>
      'Bloque cette partie de la journée dans le plan.';

  @override
  String get eventNoSlot => 'Aucun moment';

  @override
  String get duration => 'Durée';

  @override
  String get eventDurationHelper =>
      'Ce temps est réservé dans le plan du jour. Sans durée : tu trouves le créneau.';

  @override
  String get noDuration => 'Sans durée';

  @override
  String get eventDurationCustom => 'Personnalisée…';

  @override
  String get durationHoursLabel => 'Heures';

  @override
  String get durationMinutesLabel => 'Minutes';

  @override
  String get eventDurationInvalid => 'Saisissez une durée entre 1 min et 24 h';

  @override
  String get eventPrepDaysLabel => 'Jours de préparation';

  @override
  String get enterNumberAtLeastZero => 'Saisis un nombre ≥ 0';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get goalColor => 'Couleur de l\'objectif';

  @override
  String get eventMinActivation => 'Niveau d\'activation minimum';

  @override
  String get eventNoMinimum => 'Pas de minimum';

  @override
  String get notes => 'Notes';

  @override
  String get eventPostActions => 'Actions de suivi';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h après';
  }

  @override
  String get eventDeletePostAction => 'Supprimer l\'action de suivi';

  @override
  String get eventAddPostAction => 'Ajouter une action de suivi';

  @override
  String get upcomingLoadError =>
      'Impossible de charger les prochains mois. Veuillez réessayer.';

  @override
  String get upcomingTitle => 'Prochains mois';

  @override
  String get upcomingLegendEvent => 'Événement';

  @override
  String get upcomingLegendPlan => 'Plan enregistré';

  @override
  String get upcomingLegendFinish => 'Indicateur terminé';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Termine ses répétitions le $date';
  }

  @override
  String get upcomingNoEvents => 'Aucun événement ce mois-ci';

  @override
  String get builderNoneFound =>
      'Je n\'ai trouvé aucun objectif dans le texte. Essaie d\'en dire un peu plus sur chacun.';

  @override
  String get builderIntro =>
      'Écris tes objectifs comme ils te viennent : un par ligne ou tous ensemble. L\'IA crée chacun avec ses indicateurs.';

  @override
  String get builderHint =>
      'Perdre 5 kg avant l\'été\nLire 12 livres cette année\nApprendre le crawl';

  @override
  String get builderCreating => 'Création…';

  @override
  String get builderCreate => 'Créer les objectifs';

  @override
  String get builderReviewIntro =>
      'Retire ceux que tu ne veux pas. Tu pourras modifier chacun ensuite.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Créer $count objectifs',
      one: 'Créer $count objectif',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Réécrire';

  @override
  String get builderRemove => 'Retirer l\'objectif';

  @override
  String untilDate(Object date) {
    return 'jusqu\'au $date';
  }

  @override
  String get stepByStep => 'Par étapes';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Échéance dépassée — il te manque $amount pour « $name ».';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Il te faut $amount/jour pour « $name » pour arriver à temps.';
  }

  @override
  String get reloadError => 'Échec du rechargement. Veuillez réessayer.';

  @override
  String get valueLogged => 'Valeur enregistrée';

  @override
  String get invalidNumber => 'Nombre invalide';

  @override
  String get indicatorUpdated => 'Indicateur mis à jour';

  @override
  String get objectiveDelete => 'Supprimer l\'objectif';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Supprimer « $name », ses indicateurs et tout son historique ?';
  }

  @override
  String get objectiveEdit => 'Modifier l\'objectif';

  @override
  String get logProgress => 'Enregistrer la progression';

  @override
  String get value => 'Valeur';

  @override
  String get enterValue => 'Saisis une valeur';

  @override
  String get noteOptional => 'Note (facultatif)';

  @override
  String get indicators => 'Indicateurs';

  @override
  String stepNumber(Object number) {
    return 'Étape $number';
  }

  @override
  String get currentLabel => 'Actuel :';

  @override
  String get history => 'Historique';

  @override
  String get noEntriesYet => 'Aucune entrée pour l\'instant';

  @override
  String get currentValue => 'Valeur actuelle';

  @override
  String afterStep(Object name) {
    return 'Après : $name';
  }

  @override
  String get completed => 'Terminé';

  @override
  String get currentStep => 'Étape en cours';

  @override
  String otherwiseDelays(Object name) {
    return 'Sinon, cela retarde « $name ».';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'L\'échéance de l\'indicateur ne peut pas être après celle de l\'objectif';

  @override
  String get addAtLeastOneIndicator =>
      'Ajoute au moins un indicateur pour enregistrer l\'objectif';

  @override
  String get duplicateIndicatorNames =>
      'Plusieurs indicateurs portent le même nom';

  @override
  String get fillBeforeGenerating =>
      'Remplis le nom, l\'unité et l\'objectif avant de générer.';

  @override
  String get goalMustBeNumber => 'L\'objectif doit être un nombre valide.';

  @override
  String get replaceIndicatorsTitle => 'Remplacer les indicateurs ?';

  @override
  String get replaceIndicatorsBody =>
      'Les indicateurs actuels seront remplacés par ceux que propose l\'IA.';

  @override
  String get replace => 'Remplacer';

  @override
  String get theGoal => 'L\'objectif';

  @override
  String get objectiveNameHint => 'Avoir des abdos, 50 k€, Trouver l\'amour…';

  @override
  String get objectiveDescriptionHint =>
      'Qu\'est-ce que cet objectif change dans ta vie ?';

  @override
  String get unit => 'Unité';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Objectif';

  @override
  String get mustBeAboveZero => 'Doit être supérieur à 0';

  @override
  String get deadline => 'Échéance';

  @override
  String get initialValue => 'Valeur initiale';

  @override
  String get initialValueHint =>
      'Facultatif — enregistre le point de départ maintenant.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Des actions qui rendent inévitable la réussite de ton objectif.';

  @override
  String get noIndicatorsWarning =>
      'Aucun indicateur — le plan ne saura pas quoi programmer.';

  @override
  String get stepByStepHint =>
      'L\'un après l\'autre, dans cet ordre : le suivant commence quand le précédent est fini.';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get createGoal => 'Créer l\'objectif';

  @override
  String indicatorNumber(Object number) {
    return 'Indicateur $number';
  }

  @override
  String get moveStepUp => 'Monter l\'étape';

  @override
  String get moveStepDown => 'Descendre l\'étape';

  @override
  String get deleteIndicator => 'Supprimer l\'indicateur';

  @override
  String get indicatorNameHint => '10 000 problèmes d\'échecs';

  @override
  String get actionDescription => 'Description de l\'action';

  @override
  String get actionDescriptionHint =>
      'Résoudre des problèmes tactiques sur Lichess';

  @override
  String get indicatorUnitHint => 'problèmes, livres…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Invalide';

  @override
  String get current => 'Actuel';

  @override
  String get minutesPerUnit => 'Minutes par unité';

  @override
  String get minutesPerUnitHint => 'ex. 3 min par problème';

  @override
  String get indicatorDeadline => 'Échéance de l\'indicateur';

  @override
  String get oncePerDay => 'Une fois par jour';

  @override
  String get oncePerDayHint =>
      'Au plus une répétition par jour, pour les habitudes quotidiennes comme boire 2 l d\'eau';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue dans Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Revoir l’introduction';

  @override
  String get accountTitle => 'Compte';

  @override
  String get accountSignedOut =>
      'Facultatif. Nécessaire pour Premium, pour qu’il marche sur tous tes appareils.';

  @override
  String get accountSignIn => 'Se connecter';

  @override
  String get accountSignOut => 'Se déconnecter';

  @override
  String get accountDelete => 'Supprimer le compte';

  @override
  String get accountDeleteConfirm =>
      'Supprimer ton compte ? Un abonnement Premium en cours est résilié et ton compte est effacé du serveur. Tes plans restent sur cet appareil.';

  @override
  String get accountDeleted => 'Compte supprimé.';

  @override
  String get accountDeleteError =>
      'Impossible de supprimer le compte. Réessaie.';

  @override
  String accountSignedInAs(Object email) {
    return 'Connecté avec $email';
  }

  @override
  String get signInIntro =>
      'Connecte-toi avec ton e-mail et ton mot de passe. Nouveau ici ? Choisis un mot de passe d’au moins 8 caractères et crée ton compte.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Envoyer le code';

  @override
  String signInCodeSent(Object email) {
    return 'Nous avons envoyé un code à 6 chiffres à $email. Saisis-le ci-dessous.';
  }

  @override
  String get signInCode => 'Code à 6 chiffres';

  @override
  String get signInResend => 'Envoyer un nouveau code';

  @override
  String get signInChangeEmail => 'Utiliser un autre e-mail';

  @override
  String get signInErrorEmail => 'Saisis un e-mail valide.';

  @override
  String get signInErrorCode => 'Ce code est incorrect ou a expiré.';

  @override
  String get signInErrorTooSoon =>
      'Attends une minute avant de demander un autre code.';

  @override
  String get signInErrorTooMany =>
      'Trop de tentatives. Demande un nouveau code plus tard.';

  @override
  String get signInErrorUnavailable =>
      'La connexion n’est pas disponible pour le moment. Réessaie plus tard.';

  @override
  String get signInErrorNetwork =>
      'Impossible de joindre le serveur. Vérifie ta connexion.';

  @override
  String get signInPassword => 'Mot de passe';

  @override
  String get signInCreateAccount => 'Créer un compte';

  @override
  String get signInUseCode => 'Recevoir plutôt un code par e-mail';

  @override
  String get signInErrorPassword => 'E-mail ou mot de passe incorrect.';

  @override
  String get signInErrorPasswordLength =>
      'Le mot de passe doit contenir au moins 8 caractères.';

  @override
  String get signInErrorExists =>
      'Un compte existe déjà avec cet e-mail. Connecte-toi avec son mot de passe.';

  @override
  String get premiumSignInNeeded =>
      'Connecte-toi pour utiliser Premium : il reste lié à ton compte, sur tous tes appareils.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organise ta journée à partir de tes objectifs, de tes dates, de ta routine et de ton énergie. Elle utilise l’IA pour créer tes plans.';

  @override
  String get howtoWelcomeText =>
      'Voici comment l’utiliser, en 3 étapes rapides : écris tes objectifs, indique ta semaine fixe et ajoute tes événements de l’année. Ensuite, l’app planifie chaque jour pour toi.';

  @override
  String get howtoObjectivesTitle => '1. Écris tes objectifs';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Dans « $tab », tu écris ce que tu veux atteindre et pour quand, par exemple « lire 12 livres d’ici décembre ». L’app calcule ce qu’il faut faire chaque jour.';
  }

  @override
  String get howtoWeekTitle => '2. Indique ta semaine fixe';

  @override
  String howtoWeekText(Object tab) {
    return 'Dans « $tab », tu indiques ta semaine fixe : travail, cours, sport, famille… Chaque plan du jour respecte ces horaires.';
  }

  @override
  String get howtoEventsTitle => '3. Ajoute tes événements de l’année';

  @override
  String howtoEventsText(Object tab) {
    return 'Dans « $tab », tu ajoutes anniversaires, examens ou renouvellements. L’app te prépare avant et te rappelle ce qui vient après.';
  }

  @override
  String get howtoTodayTitle => 'Ton plan, chaque jour';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Dans « $tab », tu as le plan du jour : touche « $button », coche chaque bloc terminé et ajuste-le quand tes plans changent.';
  }

  @override
  String get howtoNotifTitle => 'Rappels';

  @override
  String get howtoNotifText =>
      'Autorise les notifications et l’app te préviendra au début de chaque bloc de ton plan.';

  @override
  String get howtoNotifAllow => 'Autoriser les notifications';

  @override
  String get howtoNotifAllowed => 'Notifications autorisées.';

  @override
  String get howtoNotifLater =>
      'Tu pourras activer les rappels plus tard dans les Réglages.';

  @override
  String get howtoAccountTitle => 'Ton compte (facultatif)';

  @override
  String get howtoAccountText =>
      'Tu peux utiliser l’app sans compte. Pour Premium (plans par IA et vrais événements pour tes objectifs), crée un compte gratuit avec Google ou ton e-mail.';

  @override
  String get howtoStartSetup => 'Commencer la configuration';

  @override
  String guideStepOf(int n, int total) {
    return 'Étape $n sur $total';
  }

  @override
  String get guideObjectivesTitle => 'Écris tes objectifs ici';

  @override
  String get guideObjectivesText =>
      'Touche + en haut et écris ce que tu veux atteindre et pour quand.';

  @override
  String get guideEventsTitle => 'Ajoute tes événements de l’année ici';

  @override
  String get guideEventsText =>
      'Touche + en haut et ajoute anniversaires, examens ou renouvellements.';

  @override
  String get guideTodayStepTitle => 'Crée ta journée';

  @override
  String guideTodayStepText(String button) {
    return 'Appuie sur « $button » et l’app construira le plan d’aujourd’hui avec tout ce que tu as configuré.';
  }

  @override
  String get guideTodayTitle => 'Tout est prêt !';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Voici « $tab » : touche « $button » pour obtenir le plan du jour. Tu recevras un rappel au début de chaque chose.';
  }

  @override
  String get guideWaiting => 'Ajoute au moins un élément pour continuer.';

  @override
  String get guideSkipStep => 'Passer';

  @override
  String get guideDone => 'Terminé';

  @override
  String get guideExit => 'Fermer le guide';

  @override
  String get settingsWakeTime => 'Heure de lever';

  @override
  String get settingsBedTime => 'Heure de coucher';

  @override
  String get settingsPlanFrom => 'Planifier à partir de';

  @override
  String get settingsPlanUntil => 'Planifier jusqu\'à';

  @override
  String get settingsWindowOutsideDay =>
      'Les heures planifiables doivent être comprises entre l\'heure de lever et l\'heure de coucher.';

  @override
  String get guideObjectivesWaiting =>
      'Ajoute un objectif avec une échéance et un indicateur pour continuer.';

  @override
  String get settingsNotifications => 'Rappels';

  @override
  String get settingsNotificationsHint =>
      'Une notification au début de chaque bloc de ton plan.';

  @override
  String get settingsCalendarSync => 'Synchronisation des calendriers';

  @override
  String get settingsCalendarSyncHint =>
      'Désactivée par défaut. Utilise les calendriers Google, Apple ou Outlook de ce téléphone.';

  @override
  String get settingsCalendarRead => 'Lire mes calendriers';

  @override
  String get settingsCalendarReadHint =>
      'Ton plan ne chevauche jamais tes réunions.';

  @override
  String get settingsCalendarWrite =>
      'Écrire le plan dans un calendrier DuaStella';

  @override
  String get settingsCalendarCleanupTitle =>
      'Supprimer le calendrier DuaStella ?';

  @override
  String get settingsCalendarCleanupBody =>
      'Le plan n\'y est plus écrit. Supprimer le calendrier DuaStella et ses événements de ce téléphone ? Tes autres calendriers ne sont pas modifiés.';

  @override
  String get settingsCalendarCleanupKeep => 'Le garder';

  @override
  String get settingsCalendarWriteHint =>
      'Tes autres calendriers ne sont jamais modifiés.';

  @override
  String get settingsCalendarPick => 'Calendriers à consulter';

  @override
  String get settingsCalendarNoAccess =>
      'Accès aux calendriers refusé. Touche pour autoriser.';

  @override
  String get todayExternalEventLabel => 'Événement du calendrier';

  @override
  String get blockEventLabel => 'Événement';

  @override
  String get todayExternalEventBusy => 'Occupé';

  @override
  String get settingsCoachMode => 'Coach bienveillant';

  @override
  String get settingsCoachModeHint =>
      'Quand démarrer est difficile : une alerte 5 minutes avant chaque bloc et un « Toujours dessus ? » à la fin.';

  @override
  String get syncKeyTitle => 'Chiffrement de la synchronisation';

  @override
  String get syncKeySignedOut =>
      'Connecte-toi pour activer la synchronisation chiffrée de bout en bout entre tes appareils.';

  @override
  String get syncKeyNone =>
      'Tes données sont chiffrées sur cet appareil avant d’être synchronisées, avec une clé que seuls tes appareils possèdent. Crée la clé sur ton premier appareil, puis saisis la même sur les autres.';

  @override
  String get syncKeyCreate => 'Créer une clé';

  @override
  String get syncKeyEnter => 'J’ai déjà une clé';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Clé configurée sur cet appareil · empreinte $fingerprint. Tous les appareils avec la même clé affichent la même empreinte.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Cet appareil n’a pas pu enregistrer la clé de façon sécurisée. Saisis-la à nouveau après avoir redémarré l’app.';

  @override
  String get syncKeyOffline =>
      'Hors ligne. La clé reste sur cet appareil et sera utilisée dès que tu seras de nouveau en ligne.';

  @override
  String get syncKeyRemove => 'Retirer la clé de cet appareil';

  @override
  String get syncKeyRemoveConfirm =>
      'La synchronisation s’arrête sur cet appareil jusqu’à ce que tu saisisses à nouveau la clé. Tes données ici ne sont pas supprimées.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Voici ton code de récupération. Note-le ou garde-le dans un gestionnaire de mots de passe : tu en auras besoin sur tes autres appareils, et personne, pas même nous, ne peut le récupérer. Tu peux le remplacer par ta propre phrase secrète d’au moins $count caractères.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Saisis le code de récupération ou la phrase secrète que tu as créé sur ton premier appareil.';

  @override
  String get syncKeyField => 'Code de récupération ou phrase secrète';

  @override
  String get syncKeyCopy => 'Copier';

  @override
  String get syncKeyCopied => 'Copié';

  @override
  String get syncKeySavedCheck => 'Je l’ai gardé en lieu sûr';

  @override
  String syncKeyTooShort(Object count) {
    return 'Utilise au moins $count caractères.';
  }

  @override
  String get syncKeyDeriving => 'Création de la clé…';

  @override
  String get syncKeyError => 'Impossible de créer la clé. Réessaie.';

  @override
  String get syncTitle => 'Synchronisation';

  @override
  String get syncSwitchHint =>
      'Chiffre tes plans, objectifs, événements et réglages sur cet appareil et synchronise-les avec tes autres appareils.';

  @override
  String get syncNever => 'Pas encore synchronisé';

  @override
  String syncLastSync(Object time) {
    return 'Dernière synchronisation : $time';
  }

  @override
  String get syncSyncing => 'Synchronisation…';

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String syncPending(Object count) {
    return 'Modifications en attente d’envoi : $count';
  }

  @override
  String get syncSignedOut => 'Connecte-toi pour synchroniser tes appareils.';

  @override
  String get syncNeedsKey =>
      'Configure la clé de synchronisation ci-dessous pour commencer.';

  @override
  String get syncOffline =>
      'Hors ligne. Tes modifications sont enregistrées sur cet appareil et seront envoyées dès que tu seras de nouveau en ligne.';

  @override
  String syncWrongKey(Object count) {
    return 'Modifications d’un autre appareil impossibles à déchiffrer : $count. Vérifie que tous les appareils affichent la même empreinte de clé.';
  }

  @override
  String get syncStorageFull =>
      'L’espace de synchronisation de ton compte est plein.';

  @override
  String get syncServerError =>
      'La synchronisation a échoué. Nouvel essai sous peu.';

  @override
  String get privacyHeadline => 'Tes données restent à toi';

  @override
  String get privacyOfflineTitle => 'Fonctionne hors ligne';

  @override
  String get privacyOfflineText =>
      'Toute l’app tourne sur ton appareil. Planifie ta journée, modifie tes objectifs et reçois tes rappels sans connexion ; les changements se synchronisent dès que tu es de nouveau en ligne.';

  @override
  String get privacySyncTitle => 'Se synchronise en privé';

  @override
  String get privacySyncText =>
      'Ton téléphone, ton ordinateur et ton navigateur partagent les mêmes plans, chiffrés de bout en bout avec une clé que seuls tes appareils détiennent. Notre serveur stocke des données qu’il ne peut pas lire.';

  @override
  String get privacyKeyTitle => 'Ta clé d’IA ne quitte jamais ton appareil';

  @override
  String get privacyKeyText =>
      'Utilise ta propre clé d’IA : elle reste dans le stockage sécurisé de ton appareil et ne va qu’à ton fournisseur d’IA, jamais à notre serveur ni dans la synchronisation.';

  @override
  String get signInTitle => 'Se connecter ou créer un compte';

  @override
  String get signInAccountIntro =>
      'Créer un compte et se connecter, c’est la même étape : la première fois, ton compte est créé. Tes plans restent sur ce téléphone.';

  @override
  String get signInWithGoogle => 'Continuer avec Google';

  @override
  String get signInOr => 'ou';

  @override
  String get signInWithEmail => 'Continuer avec un e-mail';

  @override
  String get notifChannelName => 'Rappels du plan';

  @override
  String get notifChannelDescription =>
      'Une notification au début de chaque bloc de ton plan du jour.';

  @override
  String get notifDefaultTitle => 'C’est l’heure de ton prochain bloc';

  @override
  String notifBody(Object start, Object end) {
    return 'Maintenant : $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Commence dans 5 min : $task';
  }

  @override
  String get notifStillOnItTitle => 'Toujours dessus ?';

  @override
  String get notifActionDone => 'Fait';

  @override
  String get notifActionMoveLater => 'Déplacer plus tard';

  @override
  String get progressAndDate => 'Progression et date';

  @override
  String get planLoadError =>
      'Impossible de charger le plan. Veuillez réessayer.';

  @override
  String get pickDay => 'Choisir un jour';

  @override
  String get blockStateSaveError =>
      'Impossible d\'enregistrer l\'état du bloc. Veuillez réessayer.';

  @override
  String get indicatorProgressSaveError =>
      'Impossible d\'enregistrer la progression de l\'indicateur. Veuillez réessayer.';

  @override
  String get dataLoadError =>
      'Impossible de charger les données. Veuillez réessayer.';

  @override
  String get generatePlanToday => 'Générer le plan du jour';

  @override
  String generatePlanForDate(Object date) {
    return 'Générer le plan du $date';
  }

  @override
  String get activationLevel => 'Niveau d\'activation';

  @override
  String get noWeekTemplate => 'Sans semaine type';

  @override
  String get restrictionsToday => 'Contraintes du jour (facultatif)';

  @override
  String restrictionsForDate(Object date) {
    return 'Contraintes du $date (facultatif)';
  }

  @override
  String get restrictionsHint =>
      'Ex. : Pas de réunion avant 10 h… (lu par l\'IA)';

  @override
  String get generatePlan => 'Générer le plan';

  @override
  String get startOverTitle => 'Recommencer à zéro ?';

  @override
  String get startOverBody => 'Le plan actuel sera remplacé.';

  @override
  String get previousDay => 'Jour précédent';

  @override
  String get nextDay => 'Jour suivant';

  @override
  String get noPlanToday => 'Pas de plan pour aujourd\'hui';

  @override
  String noPlanForDate(Object date) {
    return 'Pas de plan pour le $date';
  }

  @override
  String get noPlanHint =>
      'Génère un plan personnalisé\npour commencer ta journée.';

  @override
  String get generating => 'Génération…';

  @override
  String get generateMyPlanToday => 'Générer mon plan du jour';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Générer mon plan du $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Encore $time au programme';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done sur $total blocs',
      one: '$done sur $total bloc',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Ne rentre pas aujourd\'hui';

  @override
  String get addError => 'Échec de l\'ajout. Veuillez réessayer.';

  @override
  String get onlyTodayBlocks =>
      'Tu ne peux cocher que les blocs d\'aujourd\'hui.';

  @override
  String get howThisScheduleWasMade => 'Comment cet emploi du temps a été fait';

  @override
  String get adjusting => 'Ajustement…';

  @override
  String get adjustPlan => 'Ajuster le plan';

  @override
  String get adjustHint =>
      'Ex. : Déplace le sport à l\'après-midi, ajoute une sieste…';

  @override
  String get applyAdjustment => 'Appliquer l\'ajustement';

  @override
  String get startOver => 'Recommencer à zéro';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Un bloc chevauchait l\'engagement fixe (« $description », $time) et a été supprimé.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Un engagement fixe (« $description », $time) a été déplacé, raccourci ou supprimé par l\'IA ; il a été rétabli automatiquement.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Ton emploi du temps est plein aujourd\'hui : trouve un créneau pour « $name » ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count blocs qui ne faisaient pas partie de tes indicateurs ont été retirés.',
      one:
          '$count bloc qui ne faisait pas partie de tes indicateurs a été retiré.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Aucune clé API n\'est configurée pour $provider. Ajoute-la dans Réglages pour générer des plans avec l\'IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'L\'IA a renvoyé une réponse dans un format inattendu. Veuillez réessayer.';

  @override
  String errorAiService(Object code) {
    return 'Le service d\'IA a renvoyé une erreur (code $code). Réessaie dans quelques minutes.';
  }

  @override
  String get errorAiUnreadable =>
      'L\'IA a renvoyé une réponse incompréhensible. Veuillez réessayer.';

  @override
  String get errorAiTimeout =>
      'La requête à l\'IA a pris trop de temps. Veuillez réessayer.';

  @override
  String get errorAiConnection =>
      'Impossible de se connecter au service d\'IA. Vérifie ta connexion Internet et réessaie.';

  @override
  String get errorUnexpected =>
      'Une erreur inattendue s\'est produite. Veuillez réessayer.';

  @override
  String warnActivationRaised(Object level) {
    return 'Niveau d\'activation relevé à « $level » à cause d\'un événement proche.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Les indicateurs demandent $needed min aujourd\'hui mais seulement $available min sont disponibles ; il manque $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Changements de contexte : $count (maximum $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Temps actif ($active min) sous le minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Temps actif ($active min) au-dessus du maximum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Emploi du temps fait dans l\'app, sans IA : d\'abord tes engagements fixes et tes événements ; puis chaque objectif en un seul bloc, le plus en retard en premier';

  @override
  String localPlanPeak(Object time) {
    return ', le travail intellectuel pendant ton pic d\'énergie ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' et le sport pendant ton creux ($time)';
  }

  @override
  String get templateAiButton => 'Écrire mon emploi du temps';

  @override
  String get templateAiTitle => 'Décris ton emploi du temps fixe';

  @override
  String get templateAiHint =>
      'Ex. : Travail 8:00–17:00 du lundi au vendredi, salle de sport mardi et jeudi 19:00–20:30';

  @override
  String get templateAiCreate => 'Créer les blocs';

  @override
  String templateAiAdded(int count) {
    return 'Blocs ajoutés : $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Non ajoutés car ils se chevauchent : $count';
  }

  @override
  String get templateAiNone =>
      'Aucun horaire trouvé. Essaie avec des jours et des heures.';

  @override
  String get templateAiOrImage =>
      'Ou ajoute une photo ou une capture d\'écran de ton emploi du temps.';

  @override
  String get templateAiGallery => 'Galerie';

  @override
  String get templateAiCamera => 'Appareil photo';

  @override
  String get templateAiImageAdded => 'Image ajoutée';

  @override
  String get templateAiImageRemove => 'Retirer l\'image';

  @override
  String get eventsSearchPremiumOnly =>
      'Tu as besoin de Premium pour utiliser cette fonction. Premium trouve de vrais événements près de chez toi liés à tes objectifs.';

  @override
  String get eventsSearchSeePremium => 'Voir Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Des événements pour tes objectifs';

  @override
  String get eventsPremiumTeaserText =>
      'Avec Premium, tu découvres tous les vrais événements liés à tes objectifs (tournois, échanges linguistiques, courses…) près de chez toi ou en ligne, avec leur date et leur lien, et tu les ajoutes à ton plan d’un seul geste.';

  @override
  String get aiChoiceTitle => 'Quelle IA voulez-vous utiliser ?';

  @override
  String get aiChoiceText =>
      'Vous pouvez la changer à tout moment dans Réglages → IA.';

  @override
  String get aiModeDuaStella => 'IA de DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Rien à configurer : l\'IA passe par notre serveur. Nécessite un compte et Premium.';

  @override
  String get aiModeOwnKey => 'Ma propre clé';

  @override
  String get aiModeOwnKeyText =>
      'Collez votre clé Anthropic ou OpenAI. Vous la payez, et elle n\'est enregistrée que sur ce téléphone.';

  @override
  String get aiModeLater => 'Plus tard';

  @override
  String get aiModeLaterText =>
      'L\'app fonctionne sans IA, avec des plans faits par des règles. Vous pouvez changer cela dans Réglages → IA.';

  @override
  String get aiKeyCheck => 'Vérifier et enregistrer';

  @override
  String get aiKeyChecking => 'Vérification…';

  @override
  String get aiKeyValid => 'La clé fonctionne et est enregistrée';

  @override
  String get aiKeyInvalid =>
      'Cette clé ne fonctionne pas. Vérifiez-la et réessayez.';

  @override
  String get errorAiOff =>
      'Aucune IA choisie. Choisissez-en une dans Réglages → IA pour utiliser ceci.';

  @override
  String get errorAiNeedsAccount =>
      'L\'IA de DuaStella nécessite un compte. Connectez-vous depuis les Réglages.';

  @override
  String get errorAiNeedsPremium =>
      'L\'IA de DuaStella fait partie de Premium. Passez à Premium ou utilisez votre propre clé dans Réglages → IA.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get planFree => 'Gratuit';

  @override
  String get planFreeDetail =>
      'Objectifs, routines, dates de l\'année, plans du jour et rappels, gratuits pour toujours. Plans par règles ou avec votre propre clé.';

  @override
  String get onboardingAccountRequiredTitle => 'Votre compte';

  @override
  String get onboardingAccountRequiredText =>
      'L\'IA de DuaStella passe par notre serveur, elle demande donc un compte. Connectez-vous avec Google ou votre e-mail.';

  @override
  String get onboardingPlansTitle => 'Choisissez votre offre';

  @override
  String get onboardingFreeNeedsPremium =>
      'L\'IA de DuaStella nécessite Premium. Choisissez une autre option d\'IA.';

  @override
  String get onboardingSignInTitle => 'Créez votre compte';

  @override
  String get onboardingSignInText =>
      'Connectez-vous pour commencer. Votre premier exemple avec l\'IA est offert.';

  @override
  String get demoTitle => 'Quel objectif avez-vous ?';

  @override
  String get demoText =>
      'N\'importe lequel : grand, petit ou un peu fou. Écrivez-le et voyez comment DuaStella le réaliserait.';

  @override
  String get demoHint => 'ex. Parler italien avant l\'été';

  @override
  String get demoButton => 'Montrez-moi';

  @override
  String get demoLoading => 'Planification de votre objectif…';

  @override
  String demoBy(String date) {
    return 'D\'ici le $date';
  }

  @override
  String get demoMetricsTitle => 'Des indicateurs concrets';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min chacune';
  }

  @override
  String get demoStepsTitle => 'Étapes';

  @override
  String get demoSavedForLater =>
      'Quand vous configurerez vos objectifs, celui-ci sera prêt à enregistrer.';

  @override
  String get demoUsed => 'Vous avez déjà utilisé votre exemple gratuit.';

  @override
  String get demoError =>
      'Impossible de créer votre exemple. Réessayez ou formulez votre objectif autrement.';

  @override
  String get demoSkip => 'Passer';

  @override
  String get starterTitle => 'Partir d\'un modèle';

  @override
  String get starterHint =>
      'Un toucher et c\'est rempli. Modifiez ce que vous voulez, puis enregistrez.';

  @override
  String get starterHoursApplied =>
      'C\'est rempli. Vérifiez les heures et enregistrez.';

  @override
  String get starterStudent => 'Étudiant';

  @override
  String get starterOffice => 'Bureau 9–17';

  @override
  String get starterShift => 'Travail posté (6–14)';

  @override
  String get starterFreelancer => 'Indépendant';

  @override
  String get starterBlockClasses => 'Cours';

  @override
  String get starterBlockShift => 'Poste';

  @override
  String get starterObjLanguage => 'Apprendre une langue';

  @override
  String get starterObjRun => 'Courir 10 km';

  @override
  String get starterObjExam => 'Réussir un examen';

  @override
  String get starterObjReading => 'Lire 6 livres';

  @override
  String get starterMetricLessons => 'Cours de langue';

  @override
  String get starterMetricRuns => 'Sorties d\'entraînement';

  @override
  String get starterMetricStudy => 'Séances d\'étude';

  @override
  String get starterMetricReading => 'Séances de lecture';

  @override
  String get starterUnitLessons => 'cours';

  @override
  String get starterUnitRuns => 'sorties';

  @override
  String get starterUnitSessions => 'séances';

  @override
  String get starterUnitBooks => 'livres';

  @override
  String get guideFreeTimeTotal => 'par semaine pour tes objectifs';

  @override
  String get guideFitTitle => 'Tes objectifs tiennent-ils ?';

  @override
  String get guideFitFits =>
      'Ils tiennent. Tes plans répartiront le travail sur ton temps libre.';

  @override
  String get guideFitTight =>
      'C\'est juste. C\'est possible, mais avec peu de marge : chaque jour perdu comptera.';

  @override
  String get guideFitNoFit =>
      'Tels quels, ils ne tiennent pas. Repousse une échéance, baisse une cible ou retire un objectif.';

  @override
  String get guideFitReview => 'Revoir les objectifs';

  @override
  String get guideContinueAnyway => 'Continuer quand même';

  @override
  String get demoUnavailable =>
      'L\'exemple avec l\'IA n\'est pas disponible pour le moment. Touche Passer pour continuer : tu pourras créer tes objectifs plus tard.';

  @override
  String get demoBusy =>
      'L\'IA est occupée pour le moment. Réessaie dans une minute ou touche Passer.';

  @override
  String get demoLoadingProfile =>
      'J\'imagine quelqu\'un qui l\'a déjà atteint…';

  @override
  String get demoLoadingActions =>
      'J\'en fais des actions que tu peux répéter et mesurer…';

  @override
  String get demoLoadingSteps => 'Je mets les étapes dans l\'ordre…';

  @override
  String get introHoursTitle =>
      'Quand ta journée commence-t-elle et finit-elle ?';

  @override
  String get introHoursText =>
      'Touche pour indiquer quand tu te lèves et quand tu te couches.';

  @override
  String get introHoursAwake => 'éveillé chaque jour';

  @override
  String get introHoursNote =>
      'Tes plans commencent 30 minutes après ton lever et finissent 30 minutes avant ton coucher. Tu peux l\'ajuster dans Réglages.';

  @override
  String get introHoursTooShort =>
      'Laisse au moins 2 heures entre le lever et le coucher.';

  @override
  String get introWeekTitle => 'À quoi ressemble ta semaine habituelle ?';

  @override
  String introWeekText(String tab) {
    return 'Choisis celle qui ressemble le plus à la tienne. Tu pourras changer chaque bloc plus tard dans « $tab ».';
  }

  @override
  String get introWeekExisting =>
      'Tu as déjà une semaine fixe. Tu peux ajuster ses blocs ici ou plus tard.';

  @override
  String get introWeekAdjust => 'Ajuster les blocs';

  @override
  String introGoalNeeds(String goal, String time) {
    return '« $goal » demande environ $time par semaine.';
  }

  @override
  String get introGoalFits => 'Ça tient, avec de la marge.';

  @override
  String get introGoalTight =>
      'Ça tient, mais de justesse : chaque jour perdu comptera.';

  @override
  String get introGoalNoFit =>
      'Tel quel, ça ne tient pas. En l\'enregistrant, tu pourras repousser l\'échéance ou baisser la cible.';

  @override
  String get aiRecommended => 'Recommandée';

  @override
  String get recapTitle => 'Vos progrès d\'hier';

  @override
  String get recapIntro =>
      'Voici ce que vous avez fait hier et combien cela vous a rapproché :';

  @override
  String recapReps(String done, String progress) {
    return '$done hier · maintenant $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · objectif $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % plus près de l\'objectif';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % plus près de la cible de cet indicateur';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Objectif · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'C\'est parti';

  @override
  String get catchUpTitle => 'Rattrapage';

  @override
  String get catchUpIntro =>
      'Comment se sont passés ces blocs des derniers jours ? Ta progression est corrigée avant de planifier aujourd\'hui.';

  @override
  String get catchUpDone => 'Fait';

  @override
  String get catchUpPart => 'En partie';

  @override
  String get catchUpSkipped => 'Sauté';

  @override
  String catchUpReps(String count) {
    return '$count répétitions prévues';
  }

  @override
  String get catchUpRepsDone => 'Répétitions faites';

  @override
  String get catchUpContinue => 'Planifier aujourd\'hui';

  @override
  String get reviewChip => 'Indicateurs faits · comment ça s\'est passé ?';

  @override
  String get reviewAchievedChip => 'Atteint';

  @override
  String get reviewMissedChip => 'Non atteint';

  @override
  String get reviewTitle => 'Tous les indicateurs sont faits 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Avez-vous atteint « $goal » ?';
  }

  @override
  String get reviewYes => 'Oui, je l\'ai atteint';

  @override
  String get reviewNo => 'Pas tout à fait';

  @override
  String get reviewWhatWrong => 'Qu\'est-ce qui n\'a pas marché ?';

  @override
  String get reviewWhatWrongHint =>
      'Ex. : j\'ai fait toutes les leçons mais je ne peux toujours pas tenir une conversation';

  @override
  String get reviewNewWithAi => 'Nouvel objectif avec l\'IA';

  @override
  String get reviewRetry => 'Réessayer moi-même';

  @override
  String get reviewJustSave => 'Juste enregistrer';

  @override
  String get reviewCongrats => 'Félicitations ! Objectif atteint.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mon objectif était « $goal ». J\'ai terminé tous ses indicateurs mais je ne l\'ai pas atteint. Ce qui n\'a pas marché : $note. Propose-moi un nouvel objectif qui corrige cela.';
  }

  @override
  String get getsFasterWithPractice => 'S\'accélère avec la pratique';

  @override
  String get getsFasterWithPracticeHint =>
      'Chaque répétition prend un peu moins de temps que la précédente (jusqu\'à la moitié), on en place donc plus par jour';

  @override
  String get eventsLocationAsk =>
      'Où chercher des événements ? Nous l\'utilisons seulement pour la recherche d\'événements ; vous pouvez le modifier dans les Réglages.';

  @override
  String get eventsUseMyLocation => 'Utiliser ma position';

  @override
  String get eventsLocationFailed =>
      'Impossible d\'obtenir votre position. Saisissez votre ville.';

  @override
  String get eventsSearching =>
      'Recherche sur le web d\'événements pour vos objectifs… cela peut prendre jusqu\'à une minute.';

  @override
  String get settingsGroupDay => 'Ta journée';

  @override
  String get settingsGroupNotifications => 'Notifications';

  @override
  String get settingsGroupCalendar => 'Calendrier et événements';

  @override
  String get settingsGroupAccount => 'Compte et synchronisation';

  @override
  String get settingsGroupApp => 'Application';

  @override
  String get eventFinderTitle => 'Trouver des événements';

  @override
  String get eventFinderSearch => 'Rechercher';

  @override
  String get eventFinderAllGoals => 'Tous les objectifs';

  @override
  String get eventFinderWhen => 'Quand';

  @override
  String get eventFinderWhere => 'Où';

  @override
  String get eventFinderAnyDay => 'N\'importe quel jour';

  @override
  String get eventFinderWeekdays => 'Jours de la semaine';

  @override
  String get eventFinderPeriod => 'Dates';

  @override
  String get eventFinderThisWeekend => 'Ce week-end';

  @override
  String get eventFinderNext2Weeks => '2 prochaines semaines';

  @override
  String get eventFinderThisMonth => 'Ce mois-ci';

  @override
  String get eventFinderNext3Months => '3 prochains mois';

  @override
  String get eventFinderDistance => 'Distance';

  @override
  String get eventFinderAnyDistance => 'N\'importe quelle distance';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Liste';

  @override
  String get eventFinderMap => 'Carte';

  @override
  String get eventFinderOnline => 'En ligne';

  @override
  String get eventFinderEmpty =>
      'Choisissez quand, où et quels objectifs, puis touchez Rechercher.';

  @override
  String get eventFinderNoMatch =>
      'Aucun événement ne correspond à ces filtres.';

  @override
  String eventFinderAway(int km) {
    return 'À $km km';
  }

  @override
  String get eventFinderApply => 'Appliquer';

  @override
  String eventFinderNotOnMap(int count) {
    return 'En ligne ou hors carte : $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Pas encore d\'événements pour cet objectif. Touchez Rechercher pour en trouver.';

  @override
  String get eventFinderSeeAll => 'Tout voir';

  @override
  String get generateMonth => 'Générer le mois';

  @override
  String generateMonthTitle(String month) {
    return 'Planifier $month';
  }

  @override
  String get generateMonthIntro =>
      'Chaque jour d\'aujourd\'hui à la fin du mois est planifié comme une journée seule : tes heures, les répétitions prévues, les événements et ta semaine type. Chaque jour tient compte des répétitions des jours précédents.';

  @override
  String get generateMonthKeepExisting => 'Garder les jours déjà planifiés';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planification du jour $done sur $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Jours planifiés : $count';
  }

  @override
  String get generateMonthNothing =>
      'Chaque jour de ce mois avait déjà un plan.';

  @override
  String get settingsWhatsNew => 'Nouveautés';

  @override
  String get changelogLoadError =>
      'Impossible de charger les nouveautés. Réessayez.';

  @override
  String get changelogViewOnWebsite => 'Voir sur le site web';

  @override
  String get settingsFeedback => 'Envoyer un avis / Signaler un problème';

  @override
  String get feedbackTypeFeedback => 'Avis';

  @override
  String get feedbackTypeProblem => 'Problème';

  @override
  String get feedbackMessage => 'Message';

  @override
  String get feedbackMessageRequired => 'Veuillez écrire un message.';

  @override
  String get feedbackEmail => 'E-mail pour la réponse (facultatif)';

  @override
  String get feedbackSend => 'Envoyer';

  @override
  String get feedbackSent => 'Merci ! Votre message a été envoyé.';

  @override
  String get feedbackSendError =>
      'Impossible d\'envoyer votre message. Réessayez.';

  @override
  String get feedbackAttachSettings =>
      'Joindre les réglages de mon plan (anonymisés)';

  @override
  String get feedbackAttachedPreview => 'Envoyé avec le message :';

  @override
  String get eventAiButton => 'Écrire mon événement';

  @override
  String get eventAiTitle => 'Décris ton événement';

  @override
  String get eventAiHint =>
      'Ex. Marathon de la ville le 15 mars à 9:00, il me faut un mois de préparation. Dentiste vendredi prochain à 17:00.';

  @override
  String get eventAiFilled => 'Rempli. Vérifie et enregistre.';

  @override
  String get eventAiNoDate =>
      'Rempli, mais il n\'y avait pas de date : choisis-en une et enregistre.';

  @override
  String get eventAiNone =>
      'Aucun événement trouvé. Essaie avec un nom et une date.';

  @override
  String get eventAiManyTitle => 'Ajouter ces événements ?';

  @override
  String eventAiAdded(int count) {
    return 'Événements ajoutés : $count';
  }

  @override
  String get eventAiChooseDate => 'Choisis une date';

  @override
  String get eventAiManual => 'Remplir à la main';

  @override
  String get eventAiOneTitle => 'Ajouter cet événement ?';

  @override
  String get eventAiEdit => 'Modifier';

  @override
  String get catchUpAllDone => 'Tout fait';

  @override
  String get catchUpAllSkipped => 'Tout sauté';

  @override
  String get indicatorWhen => 'Quand';

  @override
  String get indicatorWhenHint => 'Le plan ne le place que pendant ces heures.';

  @override
  String get whenAnyTime => 'À toute heure';

  @override
  String get whenMorning => 'Matin';

  @override
  String get whenAfternoon => 'Après-midi';

  @override
  String get whenEvening => 'Soir';

  @override
  String get whenCustom => 'Heures précises';

  @override
  String get indicatorWhenTooShort =>
      'Ces heures sont plus courtes qu’une répétition.';

  @override
  String get indicatorPriority => 'Priorité dans cet objectif';

  @override
  String get indicatorPriorityHint =>
      'Il passe avant les autres indicateurs de cet objectif et utilise d’abord son temps libre. Les autres objectifs ne changent pas.';

  @override
  String get settingsSameDay => 'Le même jour tous les jours';

  @override
  String get settingsSameDayHint =>
      'Les nouveaux plans gardent chaque indicateur à la même heure que votre dernier jour similaire. Quand l’un est terminé, un autre de son objectif prend sa place.';

  @override
  String get settingsTheme => 'Apparence';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsContactHint =>
      'Quelque chose ne marche pas, ou une idée ? Je lis chaque message.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Vous préférez l\'e-mail ? Écrivez à $email';
  }

  @override
  String get feedbackSendByEmail => 'Envoyer par e-mail';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Aucune app de messagerie trouvée. L\'adresse $email a été copiée.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria : commentaires';

  @override
  String get goalTreeTitle => 'Arbre de l\'objectif';

  @override
  String get goalTreeOpen => 'Voir l\'arbre de l\'objectif';

  @override
  String get goalTreeOpenHint => 'Où tu vas et ce que tu as déjà obtenu';

  @override
  String get goalTreeStart => 'Départ';

  @override
  String get goalTreeReached => 'Atteint';

  @override
  String get goalTreeHere => 'Tu es ici';

  @override
  String get goalTreeAhead => 'À venir';

  @override
  String get goalTreeLocked => 'Vient après l\'étape en cours';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicateur : $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done sur $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Encore $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % du chemin';
  }

  @override
  String get goalTreeHint =>
      'Fais glisser pour te déplacer, pince pour zoomer. Touche une étape pour la voir.';

  @override
  String get goalTreeRecenter => 'Aller où tu es';

  @override
  String get goalTreeShowAll => 'Voir tout l\'arbre';

  @override
  String get goalTreeNoPath =>
      'Certains indicateurs n\'ont pas encore de chemin : leur branche ne montre que l\'indicateur.';

  @override
  String get goalTreeNoJoins =>
      'Vos indicateurs ne se rejoignent pas encore : chaque racine va droit à l\'objectif.';

  @override
  String get goalTreeGenerate => 'Créer le chemin';

  @override
  String get goalTreeGenerated => 'Chemin créé';

  @override
  String get goalTreeRegenerate => 'Recréer le chemin';

  @override
  String get goalTreeFixHint => 'Cette partie te convient ?';

  @override
  String get goalTreeAlreadyDone => 'Déjà fait';

  @override
  String get goalTreeTooVague => 'Trop vague, divise-la';

  @override
  String get goalTreeNotForMe => 'Pas pour moi, autre façon';

  @override
  String get goalTreeUpdated => 'Arbre mis à jour';

  @override
  String get goalTreeRebuildTitle => 'Redécomposer l\'objectif ?';

  @override
  String get goalTreeRebuildBody =>
      'L\'IA refait l\'arbre, de la façon la plus simple possible, et ses parties remplacent les indicateurs de cet objectif. La progression enregistrée est perdue.';

  @override
  String get planGoalsChanged =>
      'Tes objectifs ont changé depuis ce plan : certains blocs sont pour des étapes qui n\'existent plus.';

  @override
  String get planGoalsChangedRemake => 'Refaire le plan du jour';

  @override
  String indicatorBy(String date) {
    return 'pour le $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % de retard';
  }
}
