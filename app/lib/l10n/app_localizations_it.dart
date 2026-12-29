// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Qualcosa è andato storto. Riprova.';

  @override
  String get offlineBadge =>
      'Offline · i tuoi dati sono salvati su questo dispositivo';

  @override
  String get activationRecovery => 'Giorno di recupero';

  @override
  String get activationSoft => 'Ritmo leggero';

  @override
  String get activationNormal => 'Giornata normale';

  @override
  String get activationIntense => 'Giornata intensa';

  @override
  String get activationSprint => 'Modalità sprint';

  @override
  String get actionWork => 'Lavoro';

  @override
  String get actionMeeting => 'Riunione';

  @override
  String get actionExercise => 'Esercizio';

  @override
  String get actionMeal => 'Pasto';

  @override
  String get actionLearning => 'Studio';

  @override
  String get actionAdmin => 'Amministrazione';

  @override
  String get actionCreative => 'Creativo';

  @override
  String get actionRest => 'Riposo';

  @override
  String get actionFree => 'Libero';

  @override
  String get actionCommute => 'Spostamento';

  @override
  String get actionPersonal => 'Personale';

  @override
  String get slotMorning => 'Tutta la mattina';

  @override
  String get slotAfternoon => 'Tutto il pomeriggio';

  @override
  String get slotEvening => 'Tutta la sera';

  @override
  String get slotAllDay => 'Tutto il giorno';

  @override
  String get navToday => 'Oggi';

  @override
  String get navObjectives => 'Obiettivi';

  @override
  String get navEvents => 'Eventi';

  @override
  String get navWeek => 'Settimana';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get discardChangesTitle => 'Annullare le modifiche?';

  @override
  String get discardChangesBody => 'Le modifiche non salvate andranno perse.';

  @override
  String get cancel => 'Annulla';

  @override
  String get discard => 'Scarta';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyModerate => 'Moderata';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get difficultyVeryHard => 'Molto difficile';

  @override
  String get difficultyUnreachable => 'Irraggiungibile';

  @override
  String get difficultyTitle => 'Difficoltà';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count indicatori hanno superato la scadenza senza essere completati.',
      one: '$count indicatore ha superato la scadenza senza essere completato.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Non hai più tempo libero prima del $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Fino al $date ti serve il $pct% del tuo tempo libero: non ci sta.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Fino al $date userai il $pct% del tuo tempo libero.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi prima delle tue scadenze',
      one: '$count evento prima delle tue scadenze',
      zero: 'Nessun evento prima delle tue scadenze',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi prima delle tue scadenze ($time riservate)',
      one: '$count evento prima delle tue scadenze ($time riservate)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Ti servono $time al giorno';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Ti restano $time libere al giorno dopo l\'orario fisso';
  }

  @override
  String perDay(Object amount) {
    return '$amount/giorno';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/giorno²';
  }

  @override
  String get ofGoal => 'dell\'obiettivo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '$count giorno',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Velocità di progresso: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Accelerazione del progresso: $value';
  }

  @override
  String get requiredLabel => 'Necessario:';

  @override
  String get onTrack => 'In linea';

  @override
  String get behind => 'In ritardo';

  @override
  String get breakdownTitle => 'Piano di oggi';

  @override
  String breakdownShort(Object time) {
    return 'Mancano $time · prima il più urgente';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Ti servono $needed su $free libere';
  }

  @override
  String get breakdownStepTime => 'Tempo disponibile';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: max $time attive';
  }

  @override
  String get breakdownStepReps => 'Ripetizioni di oggi';

  @override
  String get breakdownNothingDue => 'Niente in programma oggi';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (mancano $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Tempo necessario';

  @override
  String breakdownTotal(Object time) {
    return 'Totale: $time';
  }

  @override
  String get breakdownStepEvents => 'Eventi';

  @override
  String get breakdownNoEvents => 'Nessuno oggi';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time riservate';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: senza durata, trovi tu il momento';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preparare $name (tra $count giorni)',
      one: 'Preparare $name (tra $count giorno)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Azioni in sospeso per $name';
  }

  @override
  String get breakdownStepFixed => 'Orario fisso';

  @override
  String get breakdownNoFixed => 'Nessun orario fisso';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'scaduto il $date';
  }

  @override
  String get breakdownDeadlineToday => 'scade oggi';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fino al $date, $count giorni',
      one: 'fino al $date, $count giorno',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Libero per gli indicatori';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time di eventi';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fisso';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Tempo insufficiente: mancano $time, prima il più urgente';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Ci sta tutto, avanzano $time';
  }

  @override
  String get blockMarkDone => 'Segna come fatto';

  @override
  String get blockMoveLater => 'Sposta più tardi';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Sposta \"$label\" più tardi';
  }

  @override
  String get blockSkip => 'Salta questo blocco';

  @override
  String blockSkipRequest(Object label) {
    return 'Elimina il blocco \"$label\" e riempi il vuoto';
  }

  @override
  String get templatesLoadError =>
      'Impossibile caricare le settimane tipo. Riprova.';

  @override
  String get templatesTitle => 'Settimana tipo';

  @override
  String get templatesSubtitle => 'La tua settimana di riferimento';

  @override
  String get templatesNew => 'Nuova settimana tipo';

  @override
  String get templatesEmpty => 'Nessuna settimana tipo.';

  @override
  String get templatesEmptyHint =>
      'Segna i tuoi impegni fissi; il piano giornaliero non li sovrapporrà mai.';

  @override
  String get objectivesLoadError =>
      'Impossibile caricare gli obiettivi. Riprova.';

  @override
  String get objectivesCreateWithAi => 'Crea con l\'IA';

  @override
  String get objectivesNew => 'Nuovo obiettivo';

  @override
  String get objectivesEmpty => 'Ancora nessun obiettivo.';

  @override
  String get objectivesEmptyHint =>
      'Definisci un obiettivo misurabile con una scadenza.';

  @override
  String get objectivesWriteSeveralWithAi => 'Scrivine diversi con l\'IA';

  @override
  String get planMonthly => 'Mensile';

  @override
  String get planMonthlyPrice => '4,99 € / mese';

  @override
  String get planMonthlyDetail => 'Disdici quando vuoi.';

  @override
  String get planYearly => 'Annuale';

  @override
  String get planYearlyPrice => '39,99 € / anno';

  @override
  String get planYearlyDetail => 'Equivale a 3,33 € al mese.';

  @override
  String get planYearlyBadge => 'Risparmia il 33%';

  @override
  String get planLifetime => 'A vita';

  @override
  String get planLifetimePrice => '99,99 € una tantum';

  @override
  String get planLifetimeDetail => 'Un solo pagamento, nessun rinnovo.';

  @override
  String get premiumBenefit1 => 'Piani giornalieri con IA illimitati';

  @override
  String get premiumBenefit2 =>
      'Suggerimenti quando un obiettivo resta indietro';

  @override
  String get premiumFreePromise =>
      'Tutta la pianificazione e i promemoria restano gratuiti per sempre. Premium copre solo l\'IA ospitata di DuaStella.';

  @override
  String get premiumActivated => 'Premium attivato! Grazie.';

  @override
  String get premiumNoPaymentYet =>
      'Nessun pagamento registrato. Se hai appena pagato, attendi qualche secondo.';

  @override
  String get premiumCheckFailed =>
      'Impossibile verificare l\'abbonamento. Controlla la connessione.';

  @override
  String get premiumCompleteInBrowser =>
      'Completa il pagamento nel browser e torna nell\'app per attivarlo.';

  @override
  String get premiumLinkCopied =>
      'Impossibile aprire il browser. Link di pagamento copiato negli appunti.';

  @override
  String get premiumPaymentFailed =>
      'Impossibile completare il pagamento. Riprova.';

  @override
  String get premiumPending =>
      'Google Play è in attesa del pagamento. Premium si attiverà appena sarà completato.';

  @override
  String get premiumOtherAccount =>
      'Questo acquisto appartiene a un altro account DuaStella. Accedi con quell\'account per usarlo.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play non è disponibile su questo dispositivo.';

  @override
  String get premiumManage => 'Gestisci';

  @override
  String get premiumActive => 'Premium attivo';

  @override
  String get premiumThanks => 'Grazie per sostenere Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Piano $plan. Grazie per sostenere Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Trasforma i tuoi obiettivi in ripetizioni quotidiane.';

  @override
  String get processing => 'Elaborazione…';

  @override
  String get continueLabel => 'Continua';

  @override
  String get checking => 'Verifica…';

  @override
  String get premiumAlreadyPaid => 'Ho già pagato: verifica abbonamento';

  @override
  String get aiModelEmpty => 'Il modello non può essere vuoto.';

  @override
  String get aiSavedMissingKey =>
      'Impostazioni salvate. Manca la chiave API per usare l\'IA.';

  @override
  String get settingsSaved => 'Impostazioni salvate';

  @override
  String get saveError => 'Impossibile salvare. Riprova.';

  @override
  String get settingsLoadError => 'Impossibile caricare le impostazioni.';

  @override
  String get retry => 'Riprova';

  @override
  String get aiProviderTitle => 'Fornitore IA';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get save => 'Salva';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Chiave API di $provider';
  }

  @override
  String get aiModelLabel => 'Modello';

  @override
  String get settingsWindowError =>
      'La fine della giornata deve essere dopo l\'inizio.';

  @override
  String get settingsUsableHours => 'Ore utilizzabili';

  @override
  String get settingsDefaultActivation => 'Attivazione predefinita';

  @override
  String get settingsAdvanced => 'Opzioni avanzate';

  @override
  String get settingsContextSwitches => 'Cambi di contesto';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Massimo al giorno: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Margine di transizione: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Inizio picco';

  @override
  String get settingsPeakEnd => 'Fine picco';

  @override
  String get settingsValleyStart => 'Inizio calo';

  @override
  String get settingsValleyEnd => 'Fine calo';

  @override
  String get active => 'Attivo';

  @override
  String get templateWhatTitle => 'Cosa farai?';

  @override
  String get templateWhatHint => 'es. Studiare per l\'esame';

  @override
  String get next => 'Avanti';

  @override
  String get category => 'Categoria';

  @override
  String get back => 'Indietro';

  @override
  String get templateWhenTitle => 'A che ora?';

  @override
  String get start => 'Inizio';

  @override
  String get end => 'Fine';

  @override
  String get endAfterStart => 'L\'ora di fine deve essere dopo l\'inizio';

  @override
  String templateOverlaps(Object days) {
    return 'Si sovrappone a un blocco esistente: $days';
  }

  @override
  String get templateRepeatOn => 'Ripeti il:';

  @override
  String get confirm => 'Conferma';

  @override
  String get templateNameRequired =>
      'Il nome della settimana tipo è obbligatorio.';

  @override
  String get templateDeleteTitle => 'Eliminare la settimana?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" e tutti i suoi blocchi verranno eliminati per sempre.';
  }

  @override
  String get delete => 'Elimina';

  @override
  String get templateDeleteError =>
      'Impossibile eliminare la settimana tipo. Riprova.';

  @override
  String get templateNameHint => 'Nome della settimana tipo…';

  @override
  String get templateDeleteTooltip => 'Elimina settimana tipo';

  @override
  String get templateNoBlocks => 'Nessun blocco in questo giorno';

  @override
  String get templateNoBlocksHint =>
      'Tocca \"Nuovo blocco\" per aggiungere i tuoi impegni fissi.';

  @override
  String get templateDeleteBlock => 'Elimina blocco';

  @override
  String get templateNewBlock => 'Nuovo blocco';

  @override
  String get eventsLoadError => 'Impossibile caricare gli eventi. Riprova.';

  @override
  String get eventsSubtitle => 'Date importanti dell\'anno';

  @override
  String get eventsNew => 'Nuovo evento';

  @override
  String get eventsEmpty => 'Nessun evento annuale';

  @override
  String get eventsEmptyHint =>
      'Aggiungi compleanni, anniversari\ne altre date ricorrenti.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni di preparazione',
      one: '$count giorno di preparazione',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count azioni',
      one: '$count azione',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nuova azione successiva';

  @override
  String get description => 'Descrizione';

  @override
  String get eventPostActionHint => 'es. Inviare un ringraziamento';

  @override
  String get eventDeadlineHours => 'Scadenza (ore)';

  @override
  String get enterNumberAboveZero => 'Inserisci un numero maggiore di 0';

  @override
  String get eventActionType => 'Tipo di azione';

  @override
  String get add => 'Aggiungi';

  @override
  String get eventDelete => 'Elimina evento';

  @override
  String deleteConfirmBody(Object name) {
    return 'Eliminare \"$name\"? L\'azione non può essere annullata.';
  }

  @override
  String get remove => 'Elimina';

  @override
  String get deleteError => 'Impossibile eliminare. Riprova.';

  @override
  String get eventEdit => 'Modifica evento';

  @override
  String get name => 'Nome';

  @override
  String get eventNameHint => 'es. Riunione annuale';

  @override
  String get requiredField => 'Obbligatorio';

  @override
  String get eventDate => 'Data';

  @override
  String get eventAnnual => 'Ogni anno';

  @override
  String get eventOneOff => 'Solo una volta';

  @override
  String get eventsSearchNow => 'Cerca eventi ora';

  @override
  String eventsSearchDone(int count) {
    return 'Eventi suggeriti trovati: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Aggiungi prima un obiettivo per cercare eventi correlati.';

  @override
  String get eventsSearchLimit =>
      'Hai raggiunto il limite di ricerche di eventi. Riprova più tardi.';

  @override
  String get settingsEventLocation => 'Luogo per gli eventi';

  @override
  String get settingsCity => 'Città';

  @override
  String get settingsCityHint => 'es. Roma';

  @override
  String get settingsOnlineOnly => 'Solo eventi online';

  @override
  String get eventsSearchError => 'Impossibile cercare eventi. Riprova.';

  @override
  String get eventsSuggested => 'Suggeriti';

  @override
  String get eventsSuggestedAdd => 'Aggiungi';

  @override
  String get eventsSuggestedAdded => 'Evento aggiunto ai tuoi eventi';

  @override
  String get eventsSuggestedAddError => 'Impossibile aggiungere l\'evento.';

  @override
  String get eventsSuggestedOpenLink => 'Apri link';

  @override
  String get eventsSuggestedOpenError => 'Impossibile aprire il link.';

  @override
  String get eventSlot => 'Fascia del giorno';

  @override
  String get eventSlotHelper => 'Blocca quella parte del giorno nel piano.';

  @override
  String get eventNoSlot => 'Nessuna fascia';

  @override
  String get duration => 'Durata';

  @override
  String get eventDurationHelper =>
      'Quel tempo viene riservato nel piano del giorno. Senza durata: trovi tu il momento.';

  @override
  String get noDuration => 'Senza durata';

  @override
  String get eventDurationCustom => 'Personalizzata…';

  @override
  String get durationHoursLabel => 'Ore';

  @override
  String get durationMinutesLabel => 'Minuti';

  @override
  String get eventDurationInvalid => 'Inserisci una durata tra 1 min e 24 h';

  @override
  String get eventPrepDaysLabel => 'Giorni di preparazione';

  @override
  String get enterNumberAtLeastZero => 'Inserisci un numero ≥ 0';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get goalColor => 'Colore dell\'obiettivo';

  @override
  String get eventMinActivation => 'Livello minimo di attivazione';

  @override
  String get eventNoMinimum => 'Nessun minimo';

  @override
  String get notes => 'Note';

  @override
  String get eventPostActions => 'Azioni successive';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h dopo';
  }

  @override
  String get eventDeletePostAction => 'Elimina azione successiva';

  @override
  String get eventAddPostAction => 'Aggiungi azione successiva';

  @override
  String get upcomingLoadError =>
      'Impossibile caricare i prossimi mesi. Riprova.';

  @override
  String get upcomingTitle => 'Prossimi mesi';

  @override
  String get upcomingLegendEvent => 'Evento';

  @override
  String get upcomingLegendPlan => 'Piano salvato';

  @override
  String get upcomingLegendFinish => 'Indicatore completato';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Completa le ripetizioni il $date';
  }

  @override
  String get upcomingNoEvents => 'Nessun evento questo mese';

  @override
  String get builderNoneFound =>
      'Non ho trovato obiettivi nel testo. Prova a raccontare un po\' di più di ciascuno.';

  @override
  String get builderIntro =>
      'Scrivi i tuoi obiettivi come ti vengono: uno per riga o tutti insieme. L\'IA crea ciascuno con i suoi indicatori.';

  @override
  String get builderHint =>
      'Perdere 5 kg prima dell\'estate\nLeggere 12 libri quest\'anno\nImparare a nuotare a stile libero';

  @override
  String get builderCreating => 'Creazione…';

  @override
  String get builderCreate => 'Crea obiettivi';

  @override
  String get builderReviewIntro =>
      'Togli quelli che non vuoi. Potrai modificare ciascuno dopo.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crea $count obiettivi',
      one: 'Crea $count obiettivo',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Riscrivi';

  @override
  String get builderRemove => 'Togli obiettivo';

  @override
  String untilDate(Object date) {
    return 'fino al $date';
  }

  @override
  String get stepByStep => 'Per fasi';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Scadenza superata — ti mancano $amount di \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Ti servono $amount/giorno in \"$name\" per arrivare in tempo.';
  }

  @override
  String get reloadError => 'Impossibile ricaricare. Riprova.';

  @override
  String get valueLogged => 'Valore registrato';

  @override
  String get invalidNumber => 'Numero non valido';

  @override
  String get indicatorUpdated => 'Indicatore aggiornato';

  @override
  String get objectiveDelete => 'Elimina obiettivo';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Eliminare \"$name\", i suoi indicatori e tutta la cronologia?';
  }

  @override
  String get objectiveEdit => 'Modifica obiettivo';

  @override
  String get logProgress => 'Registra progresso';

  @override
  String get value => 'Valore';

  @override
  String get enterValue => 'Inserisci un valore';

  @override
  String get noteOptional => 'Nota (facoltativa)';

  @override
  String get indicators => 'Indicatori';

  @override
  String stepNumber(Object number) {
    return 'Fase $number';
  }

  @override
  String get currentLabel => 'Attuale:';

  @override
  String get history => 'Cronologia';

  @override
  String get noEntriesYet => 'Ancora nessuna registrazione';

  @override
  String get currentValue => 'Valore attuale';

  @override
  String afterStep(Object name) {
    return 'Dopo: $name';
  }

  @override
  String get completed => 'Completato';

  @override
  String get currentStep => 'Fase attuale';

  @override
  String otherwiseDelays(Object name) {
    return 'Altrimenti ritarda \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'La scadenza dell\'indicatore non può essere successiva a quella dell\'obiettivo';

  @override
  String get addAtLeastOneIndicator =>
      'Aggiungi almeno un indicatore per salvare l\'obiettivo';

  @override
  String get duplicateIndicatorNames => 'Ci sono indicatori con lo stesso nome';

  @override
  String get fillBeforeGenerating =>
      'Compila nome, unità e obiettivo prima di generare.';

  @override
  String get goalMustBeNumber => 'L\'obiettivo deve essere un numero valido.';

  @override
  String get replaceIndicatorsTitle => 'Sostituire gli indicatori?';

  @override
  String get replaceIndicatorsBody =>
      'Gli indicatori attuali verranno sostituiti con quelli suggeriti dall\'IA.';

  @override
  String get replace => 'Sostituisci';

  @override
  String get theGoal => 'L\'obiettivo';

  @override
  String get objectiveNameHint => 'Addominali, 50.000 €, Trovare l\'amore…';

  @override
  String get objectiveDescriptionHint =>
      'Cosa cambia nella tua vita questo obiettivo?';

  @override
  String get unit => 'Unità';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Obiettivo';

  @override
  String get mustBeAboveZero => 'Deve essere maggiore di 0';

  @override
  String get deadline => 'Scadenza';

  @override
  String get initialValue => 'Valore iniziale';

  @override
  String get initialValueHint =>
      'Facoltativo — registra ora il punto di partenza.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Azioni che rendono inevitabile il raggiungimento del tuo obiettivo.';

  @override
  String get noIndicatorsWarning =>
      'Nessun indicatore — il piano non saprà cosa programmare.';

  @override
  String get stepByStepHint =>
      'Uno dopo l\'altro, in quest\'ordine: il successivo inizia quando finisce il precedente.';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get createGoal => 'Crea obiettivo';

  @override
  String indicatorNumber(Object number) {
    return 'Indicatore $number';
  }

  @override
  String get moveStepUp => 'Sposta fase su';

  @override
  String get moveStepDown => 'Sposta fase giù';

  @override
  String get deleteIndicator => 'Elimina indicatore';

  @override
  String get indicatorNameHint => '10.000 problemi di scacchi';

  @override
  String get actionDescription => 'Descrizione dell\'azione';

  @override
  String get actionDescriptionHint =>
      'Risolvere problemi di tattica su Lichess';

  @override
  String get indicatorUnitHint => 'problemi, libri…';

  @override
  String get total => 'Totale';

  @override
  String get invalid => 'Non valido';

  @override
  String get current => 'Attuale';

  @override
  String get minutesPerUnit => 'Minuti per unità';

  @override
  String get minutesPerUnitHint => 'es. 3 min per problema';

  @override
  String get indicatorDeadline => 'Scadenza dell\'indicatore';

  @override
  String get oncePerDay => 'Una volta al giorno';

  @override
  String get oncePerDayHint =>
      'Al massimo una ripetizione al giorno, per abitudini quotidiane come bere 2 l d\'acqua';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingWelcomeTitle => 'Benvenuto in Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Rivedi l’introduzione';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSignedOut =>
      'Facoltativo. Serve per Premium, così funziona su tutti i tuoi dispositivi.';

  @override
  String get accountSignIn => 'Accedi';

  @override
  String get accountSignOut => 'Esci';

  @override
  String get accountDelete => 'Elimina account';

  @override
  String get accountDeleteConfirm =>
      'Eliminare il tuo account? Un abbonamento Premium attivo viene annullato e il tuo account viene cancellato dal server. I tuoi piani restano su questo dispositivo.';

  @override
  String get accountDeleted => 'Account eliminato.';

  @override
  String get accountDeleteError => 'Impossibile eliminare l’account. Riprova.';

  @override
  String accountSignedInAs(Object email) {
    return 'Accesso effettuato come $email';
  }

  @override
  String get signInIntro =>
      'Accedi con email e password. Sei nuovo? Scegli una password di almeno 8 caratteri e crea il tuo account.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Invia codice';

  @override
  String signInCodeSent(Object email) {
    return 'Abbiamo inviato un codice di 6 cifre a $email. Inseriscilo qui sotto.';
  }

  @override
  String get signInCode => 'Codice di 6 cifre';

  @override
  String get signInResend => 'Invia un nuovo codice';

  @override
  String get signInChangeEmail => 'Usa un’altra email';

  @override
  String get signInErrorEmail => 'Inserisci un’email valida.';

  @override
  String get signInErrorCode => 'Il codice è errato o scaduto.';

  @override
  String get signInErrorTooSoon =>
      'Aspetta un minuto prima di chiedere un altro codice.';

  @override
  String get signInErrorTooMany =>
      'Troppi tentativi. Chiedi un nuovo codice più tardi.';

  @override
  String get signInErrorUnavailable =>
      'L’accesso non è disponibile ora. Riprova più tardi.';

  @override
  String get signInErrorNetwork =>
      'Impossibile raggiungere il server. Controlla la connessione.';

  @override
  String get signInPassword => 'Password';

  @override
  String get signInCreateAccount => 'Crea account';

  @override
  String get signInUseCode => 'Preferisco ricevere un codice via email';

  @override
  String get signInErrorPassword => 'Email o password errate.';

  @override
  String get signInErrorPasswordLength =>
      'La password deve avere almeno 8 caratteri.';

  @override
  String get signInErrorExists =>
      'Esiste già un account con questa email. Accedi con la sua password.';

  @override
  String get premiumSignInNeeded =>
      'Accedi per usare Premium: resta legato al tuo account, su tutti i tuoi dispositivi.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organizza la tua giornata partendo da obiettivi, date, routine ed energia. Usa l’IA per creare i tuoi piani.';

  @override
  String get howtoWelcomeText =>
      'Ecco come si usa, in 3 passi veloci: scrivi i tuoi obiettivi, inserisci la tua settimana fissa e aggiungi gli eventi dell’anno. Poi l’app pianifica ogni giorno per te.';

  @override
  String get howtoObjectivesTitle => '1. Scrivi i tuoi obiettivi';

  @override
  String howtoObjectivesText(Object tab) {
    return 'In «$tab» scrivi cosa vuoi ottenere ed entro quando, per esempio «leggere 12 libri entro dicembre». L’app calcola quanto fare ogni giorno.';
  }

  @override
  String get howtoWeekTitle => '2. Inserisci la tua settimana fissa';

  @override
  String howtoWeekText(Object tab) {
    return 'In «$tab» inserisci la tua settimana fissa: lavoro, lezioni, palestra, famiglia… Ogni piano del giorno rispetta quegli orari.';
  }

  @override
  String get howtoEventsTitle => '3. Aggiungi gli eventi dell’anno';

  @override
  String howtoEventsText(Object tab) {
    return 'In «$tab» aggiungi compleanni, esami o rinnovi. L’app ti prepara prima e ti ricorda cosa viene dopo.';
  }

  @override
  String get howtoTodayTitle => 'Il tuo piano, ogni giorno';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'In «$tab» trovi il piano del giorno: tocca «$button», segna ogni blocco completato e modificalo quando cambiano i programmi.';
  }

  @override
  String get howtoNotifTitle => 'Promemoria';

  @override
  String get howtoNotifText =>
      'Consenti le notifiche e l’app ti avviserà all’inizio di ogni blocco del tuo piano.';

  @override
  String get howtoNotifAllow => 'Consenti notifiche';

  @override
  String get howtoNotifAllowed => 'Notifiche consentite.';

  @override
  String get howtoNotifLater =>
      'Puoi attivare i promemoria più tardi nelle Impostazioni.';

  @override
  String get howtoAccountTitle => 'Il tuo account (facoltativo)';

  @override
  String get howtoAccountText =>
      'Puoi usare l’app senza account. Per Premium (piani con IA ed eventi reali per i tuoi obiettivi) crea un account gratuito con Google o con la tua email.';

  @override
  String get howtoStartSetup => 'Inizia la configurazione';

  @override
  String guideStepOf(int n, int total) {
    return 'Passo $n di $total';
  }

  @override
  String get guideObjectivesTitle => 'Scrivi qui i tuoi obiettivi';

  @override
  String get guideObjectivesText =>
      'Tocca + in alto e scrivi cosa vuoi ottenere ed entro quando.';

  @override
  String get guideEventsTitle => 'Inserisci qui gli eventi dell’anno';

  @override
  String get guideEventsText =>
      'Tocca + in alto e aggiungi compleanni, esami o rinnovi.';

  @override
  String get guideTodayStepTitle => 'Crea la tua giornata';

  @override
  String guideTodayStepText(String button) {
    return 'Tocca «$button» e l’app creerà il piano di oggi con tutto ciò che hai configurato.';
  }

  @override
  String get guideTodayTitle => 'Tutto pronto!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Questo è «$tab»: tocca «$button» per avere il piano di oggi. Riceverai un promemoria quando inizia ogni cosa.';
  }

  @override
  String get guideWaiting => 'Aggiungine almeno uno per continuare.';

  @override
  String get guideSkipStep => 'Salta';

  @override
  String get guideDone => 'Fatto';

  @override
  String get guideExit => 'Chiudi la guida';

  @override
  String get settingsWakeTime => 'Ora della sveglia';

  @override
  String get settingsBedTime => 'Ora di andare a letto';

  @override
  String get settingsPlanFrom => 'Pianifica dalle';

  @override
  String get settingsPlanUntil => 'Pianifica fino alle';

  @override
  String get settingsWindowOutsideDay =>
      'Le ore pianificabili devono essere tra l\'ora della sveglia e quella di andare a letto.';

  @override
  String get guideObjectivesWaiting =>
      'Aggiungi un obiettivo con scadenza e metrica per continuare.';

  @override
  String get settingsNotifications => 'Promemoria';

  @override
  String get settingsNotificationsHint =>
      'Una notifica quando inizia ogni blocco del tuo piano.';

  @override
  String get settingsCalendarSync => 'Sincronizzazione calendari';

  @override
  String get settingsCalendarSyncHint =>
      'Disattivata per impostazione predefinita. Usa i calendari Google, Apple o Outlook di questo telefono.';

  @override
  String get settingsCalendarRead => 'Leggi i miei calendari';

  @override
  String get settingsCalendarReadHint =>
      'Il tuo piano non si sovrappone mai alle tue riunioni.';

  @override
  String get settingsCalendarWrite =>
      'Scrivi il piano in un calendario DuaStella';

  @override
  String get settingsCalendarCleanupTitle =>
      'Eliminare il calendario DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Il piano non viene più scritto lì. Eliminare il calendario DuaStella e i suoi eventi da questo telefono? Gli altri tuoi calendari non vengono modificati.';

  @override
  String get settingsCalendarCleanupKeep => 'Tienilo';

  @override
  String get settingsCalendarWriteHint =>
      'Gli altri tuoi calendari non vengono mai modificati.';

  @override
  String get settingsCalendarPick => 'Calendari da controllare';

  @override
  String get settingsCalendarNoAccess =>
      'Nessun accesso ai tuoi calendari. Tocca per consentirlo.';

  @override
  String get todayExternalEventLabel => 'Evento del calendario';

  @override
  String get blockEventLabel => 'Evento';

  @override
  String get todayExternalEventBusy => 'Occupato';

  @override
  String get settingsCoachMode => 'Coach gentile';

  @override
  String get settingsCoachModeHint =>
      'Per quando iniziare è difficile: un avviso 5 minuti prima di ogni blocco e un \"Ci sei ancora?\" alla fine.';

  @override
  String get syncKeyTitle => 'Crittografia della sincronizzazione';

  @override
  String get syncKeySignedOut =>
      'Accedi per attivare la sincronizzazione crittografata end-to-end tra i tuoi dispositivi.';

  @override
  String get syncKeyNone =>
      'I tuoi dati vengono crittografati su questo dispositivo prima della sincronizzazione, con una chiave che hanno solo i tuoi dispositivi. Crea la chiave sul tuo primo dispositivo, poi inserisci la stessa sugli altri.';

  @override
  String get syncKeyCreate => 'Crea chiave';

  @override
  String get syncKeyEnter => 'Ho già una chiave';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Chiave impostata su questo dispositivo · impronta $fingerprint. Ogni dispositivo con la stessa chiave mostra la stessa impronta.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Questo dispositivo non è riuscito a salvare la chiave in modo sicuro. Inseriscila di nuovo dopo aver riavviato l’app.';

  @override
  String get syncKeyOffline =>
      'Offline. La chiave resta su questo dispositivo e viene usata appena torni online.';

  @override
  String get syncKeyRemove => 'Rimuovi la chiave da questo dispositivo';

  @override
  String get syncKeyRemoveConfirm =>
      'La sincronizzazione si ferma su questo dispositivo finché non inserisci di nuovo la chiave. I tuoi dati qui non vengono eliminati.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Questo è il tuo codice di recupero. Annotalo o conservalo in un gestore di password: ti servirà sugli altri dispositivi e nessuno, nemmeno noi, può recuperarlo. Puoi sostituirlo con una tua passphrase di almeno $count caratteri.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Inserisci il codice di recupero o la passphrase che hai creato sul tuo primo dispositivo.';

  @override
  String get syncKeyField => 'Codice di recupero o passphrase';

  @override
  String get syncKeyCopy => 'Copia';

  @override
  String get syncKeyCopied => 'Copiato';

  @override
  String get syncKeySavedCheck => 'L’ho conservato in un posto sicuro';

  @override
  String syncKeyTooShort(Object count) {
    return 'Usa almeno $count caratteri.';
  }

  @override
  String get syncKeyDeriving => 'Creazione della chiave…';

  @override
  String get syncKeyError => 'Impossibile creare la chiave. Riprova.';

  @override
  String get syncTitle => 'Sincronizzazione';

  @override
  String get syncSwitchHint =>
      'Cifra piani, obiettivi, eventi e impostazioni su questo dispositivo e sincronizzali con gli altri tuoi dispositivi.';

  @override
  String get syncNever => 'Non ancora sincronizzato';

  @override
  String syncLastSync(Object time) {
    return 'Ultima sincronizzazione: $time';
  }

  @override
  String get syncSyncing => 'Sincronizzazione…';

  @override
  String get syncNow => 'Sincronizza ora';

  @override
  String syncPending(Object count) {
    return 'Modifiche in attesa di invio: $count';
  }

  @override
  String get syncSignedOut => 'Accedi per sincronizzare i tuoi dispositivi.';

  @override
  String get syncNeedsKey =>
      'Configura la chiave di sincronizzazione qui sotto per iniziare.';

  @override
  String get syncOffline =>
      'Offline. Le modifiche sono salvate su questo dispositivo e verranno inviate quando tornerai online.';

  @override
  String syncWrongKey(Object count) {
    return 'Modifiche da un altro dispositivo che non è stato possibile decifrare: $count. Controlla che tutti i dispositivi mostrino la stessa impronta della chiave.';
  }

  @override
  String get syncStorageFull =>
      'Lo spazio di sincronizzazione del tuo account è pieno.';

  @override
  String get syncServerError =>
      'Sincronizzazione non riuscita. Verrà ritentata a breve.';

  @override
  String get privacyHeadline => 'I tuoi dati restano tuoi';

  @override
  String get privacyOfflineTitle => 'Funziona offline';

  @override
  String get privacyOfflineText =>
      'Tutta l’app gira sul tuo dispositivo. Pianifica la giornata, modifica gli obiettivi e ricevi i promemoria senza connessione; le modifiche si sincronizzano quando torni online.';

  @override
  String get privacySyncTitle => 'Sincronizza in privato';

  @override
  String get privacySyncText =>
      'Telefono, computer e browser condividono gli stessi piani, con crittografia end-to-end e una chiave che hanno solo i tuoi dispositivi. Il nostro server conserva dati che non può leggere.';

  @override
  String get privacyKeyTitle =>
      'La tua chiave IA non lascia mai il tuo dispositivo';

  @override
  String get privacyKeyText =>
      'Usa la tua chiave IA: resta nell’archivio sicuro del tuo dispositivo e va solo al tuo fornitore di IA, mai al nostro server né nella sincronizzazione.';

  @override
  String get signInTitle => 'Accedi o crea un account';

  @override
  String get signInAccountIntro =>
      'Creare l’account e accedere sono lo stesso passo: la prima volta il tuo account viene creato. I tuoi piani restano su questo telefono.';

  @override
  String get signInWithGoogle => 'Continua con Google';

  @override
  String get signInOr => 'oppure';

  @override
  String get signInWithEmail => 'Continua con l’email';

  @override
  String get notifChannelName => 'Promemoria del piano';

  @override
  String get notifChannelDescription =>
      'Una notifica quando inizia ogni blocco del tuo piano del giorno.';

  @override
  String get notifDefaultTitle => 'È ora del prossimo blocco';

  @override
  String notifBody(Object start, Object end) {
    return 'Ora: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Inizia tra 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Ci sei ancora?';

  @override
  String get notifActionDone => 'Fatto';

  @override
  String get notifActionMoveLater => 'Sposta più tardi';

  @override
  String get progressAndDate => 'Progresso e data';

  @override
  String get planLoadError => 'Impossibile caricare il piano. Riprova.';

  @override
  String get pickDay => 'Scegli giorno';

  @override
  String get blockStateSaveError =>
      'Impossibile salvare lo stato del blocco. Riprova.';

  @override
  String get indicatorProgressSaveError =>
      'Impossibile salvare il progresso dell\'indicatore. Riprova.';

  @override
  String get dataLoadError => 'Impossibile caricare i dati. Riprova.';

  @override
  String get generatePlanToday => 'Genera il piano di oggi';

  @override
  String generatePlanForDate(Object date) {
    return 'Genera il piano del $date';
  }

  @override
  String get activationLevel => 'Livello di attivazione';

  @override
  String get noWeekTemplate => 'Senza settimana tipo';

  @override
  String get restrictionsToday => 'Vincoli di oggi (facoltativo)';

  @override
  String restrictionsForDate(Object date) {
    return 'Vincoli del $date (facoltativo)';
  }

  @override
  String get restrictionsHint =>
      'Es.: Niente riunioni prima delle 10… (lo legge l\'IA)';

  @override
  String get generatePlan => 'Genera piano';

  @override
  String get startOverTitle => 'Ricominciare da zero?';

  @override
  String get startOverBody => 'Il piano attuale verrà sostituito.';

  @override
  String get previousDay => 'Giorno precedente';

  @override
  String get nextDay => 'Giorno successivo';

  @override
  String get noPlanToday => 'Nessun piano per oggi';

  @override
  String noPlanForDate(Object date) {
    return 'Nessun piano per il $date';
  }

  @override
  String get noPlanHint =>
      'Genera un piano personalizzato\nper iniziare la giornata.';

  @override
  String get generating => 'Generazione…';

  @override
  String get generateMyPlanToday => 'Genera il mio piano di oggi';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Genera il mio piano del $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Restano $time di piano';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done di $total blocchi',
      one: '$done di $total blocco',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Non ci sta oggi';

  @override
  String get addError => 'Impossibile aggiungere. Riprova.';

  @override
  String get onlyTodayBlocks => 'Puoi spuntare solo i blocchi di oggi.';

  @override
  String get howThisScheduleWasMade => 'Come è stato fatto questo orario';

  @override
  String get adjusting => 'Regolazione…';

  @override
  String get adjustPlan => 'Regola piano';

  @override
  String get adjustHint =>
      'Es.: Sposta l\'esercizio al pomeriggio, aggiungi un pisolino…';

  @override
  String get applyAdjustment => 'Applica modifica';

  @override
  String get startOver => 'Ricomincia da zero';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Un blocco si sovrapponeva all\'impegno fisso (\"$description\", $time) ed è stato eliminato.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Un impegno fisso (\"$description\", $time) è stato spostato, accorciato o eliminato dall\'IA; è stato ripristinato automaticamente.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Oggi il tuo orario è pieno: trova uno spazio per \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sono stati rimossi $count blocchi che non erano dei tuoi indicatori.',
      one: 'È stato rimosso $count blocco che non era dei tuoi indicatori.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Non c\'è una chiave API configurata per $provider. Aggiungila in Impostazioni per generare piani con l\'IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'L\'IA ha restituito una risposta in un formato inatteso. Riprova.';

  @override
  String errorAiService(Object code) {
    return 'Il servizio IA ha restituito un errore (codice $code). Riprova tra qualche minuto.';
  }

  @override
  String get errorAiUnreadable =>
      'L\'IA ha restituito una risposta incomprensibile. Riprova.';

  @override
  String get errorAiTimeout =>
      'La richiesta all\'IA ha impiegato troppo tempo. Riprova.';

  @override
  String get errorAiConnection =>
      'Impossibile connettersi al servizio IA. Controlla la connessione a internet e riprova.';

  @override
  String get errorUnexpected =>
      'Si è verificato un errore imprevisto. Riprova.';

  @override
  String warnActivationRaised(Object level) {
    return 'Livello di attivazione alzato a \"$level\" per un evento imminente.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Gli indicatori richiedono $needed min oggi ma ce ne sono solo $available disponibili; mancano $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Cambi di contesto: $count (massimo $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Tempo attivo ($active min) sotto il minimo ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Tempo attivo ($active min) oltre il massimo ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Orario creato nell\'app, senza IA: prima i tuoi impegni fissi e gli eventi; poi ogni obiettivo in un unico blocco, il più in ritardo per primo';

  @override
  String localPlanPeak(Object time) {
    return ', il lavoro mentale nel tuo picco di energia ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' e l\'esercizio nel tuo calo ($time)';
  }

  @override
  String get templateAiButton => 'Scrivi il mio orario';

  @override
  String get templateAiTitle => 'Descrivi il tuo orario fisso';

  @override
  String get templateAiHint =>
      'Es.: Lavoro 8:00–17:00 da lunedì a venerdì, palestra martedì e giovedì 19:00–20:30';

  @override
  String get templateAiCreate => 'Crea blocchi';

  @override
  String templateAiAdded(int count) {
    return 'Blocchi aggiunti: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Non aggiunti perché si sovrappongono: $count';
  }

  @override
  String get templateAiNone => 'Nessun orario trovato. Prova con giorni e ore.';

  @override
  String get templateAiOrImage =>
      'Oppure aggiungi una foto o uno screenshot del tuo orario.';

  @override
  String get templateAiGallery => 'Galleria';

  @override
  String get templateAiCamera => 'Fotocamera';

  @override
  String get templateAiImageAdded => 'Immagine aggiunta';

  @override
  String get templateAiImageRemove => 'Rimuovi immagine';

  @override
  String get eventsSearchPremiumOnly =>
      'Ti serve Premium per usare questa funzione. Premium trova eventi reali vicino a te legati ai tuoi obiettivi.';

  @override
  String get eventsSearchSeePremium => 'Vedi Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Eventi per i tuoi obiettivi';

  @override
  String get eventsPremiumTeaserText =>
      'Con Premium scopri tutti gli eventi reali legati ai tuoi obiettivi (tornei, scambi linguistici, corse…) vicino a te o online, con data e link, e li aggiungi al tuo piano con un tocco.';

  @override
  String get aiChoiceTitle => 'Quale IA vuoi usare?';

  @override
  String get aiChoiceText => 'Puoi cambiarla quando vuoi in Impostazioni → IA.';

  @override
  String get aiModeDuaStella => 'IA di DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Niente da configurare: l\'IA passa dal nostro server. Richiede un account e Premium.';

  @override
  String get aiModeOwnKey => 'La mia chiave';

  @override
  String get aiModeOwnKeyText =>
      'Incolla la tua chiave Anthropic o OpenAI. La paghi tu ed è salvata solo su questo telefono.';

  @override
  String get aiModeLater => 'Più tardi';

  @override
  String get aiModeLaterText =>
      'L\'app funziona senza IA, con piani fatti da regole. Puoi cambiarlo in Impostazioni → IA.';

  @override
  String get aiKeyCheck => 'Verifica e salva';

  @override
  String get aiKeyChecking => 'Verifica in corso…';

  @override
  String get aiKeyValid => 'La chiave funziona ed è salvata';

  @override
  String get aiKeyInvalid =>
      'Questa chiave non funziona. Controllala e riprova.';

  @override
  String get errorAiOff =>
      'Nessuna IA scelta. Scegline una in Impostazioni → IA per usare questa funzione.';

  @override
  String get errorAiNeedsAccount =>
      'L\'IA di DuaStella richiede un account. Accedi dalle Impostazioni.';

  @override
  String get errorAiNeedsPremium =>
      'L\'IA di DuaStella fa parte di Premium. Passa a Premium o usa la tua chiave in Impostazioni → IA.';

  @override
  String get notNow => 'Non ora';

  @override
  String get planFree => 'Gratis';

  @override
  String get planFreeDetail =>
      'Obiettivi, routine, date dell\'anno, piani giornalieri e promemoria, gratis per sempre. Piani con regole o con la tua chiave.';

  @override
  String get onboardingAccountRequiredTitle => 'Il tuo account';

  @override
  String get onboardingAccountRequiredText =>
      'L\'IA di DuaStella passa dal nostro server, quindi serve un account. Accedi con Google o con la tua email.';

  @override
  String get onboardingPlansTitle => 'Scegli il tuo piano';

  @override
  String get onboardingFreeNeedsPremium =>
      'L\'IA di DuaStella richiede Premium. Scegli un\'altra opzione di IA.';

  @override
  String get onboardingSignInTitle => 'Crea il tuo account';

  @override
  String get onboardingSignInText =>
      'Accedi per iniziare. Il tuo primo esempio con l\'IA lo offriamo noi.';

  @override
  String get demoTitle => 'Qual è un tuo obiettivo?';

  @override
  String get demoText =>
      'Qualsiasi cosa: grande, piccola o un po\' assurda. Scrivila e guarda come DuaStella la realizzerebbe.';

  @override
  String get demoHint => 'es. Parlare italiano prima dell\'estate';

  @override
  String get demoButton => 'Mostramelo';

  @override
  String get demoLoading => 'Sto pianificando il tuo obiettivo…';

  @override
  String demoBy(String date) {
    return 'Entro il $date';
  }

  @override
  String get demoMetricsTitle => 'Metriche concrete';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min ciascuna';
  }

  @override
  String get demoStepsTitle => 'Tappe';

  @override
  String get demoSavedForLater =>
      'Quando imposterai i tuoi obiettivi, questo sarà pronto da salvare.';

  @override
  String get demoUsed => 'Hai già usato il tuo esempio gratuito.';

  @override
  String get demoError =>
      'Non siamo riusciti a creare il tuo esempio. Riprova o scrivi l\'obiettivo in un altro modo.';

  @override
  String get demoSkip => 'Salta';

  @override
  String get starterTitle => 'Parti da un modello';

  @override
  String get starterHint =>
      'Un tocco e si compila. Cambia quello che vuoi e salva.';

  @override
  String get starterHoursApplied => 'Compilato. Controlla gli orari e salva.';

  @override
  String get starterStudent => 'Studente';

  @override
  String get starterOffice => 'Ufficio 9–17';

  @override
  String get starterShift => 'Lavoro a turni (6–14)';

  @override
  String get starterFreelancer => 'Libero professionista';

  @override
  String get starterBlockClasses => 'Lezioni';

  @override
  String get starterBlockShift => 'Turno';

  @override
  String get starterObjLanguage => 'Imparare una lingua';

  @override
  String get starterObjRun => 'Correre 10 km';

  @override
  String get starterObjExam => 'Superare un esame';

  @override
  String get starterObjReading => 'Leggere 6 libri';

  @override
  String get starterMetricLessons => 'Lezioni di lingua';

  @override
  String get starterMetricRuns => 'Corse di allenamento';

  @override
  String get starterMetricStudy => 'Sessioni di studio';

  @override
  String get starterMetricReading => 'Sessioni di lettura';

  @override
  String get starterUnitLessons => 'lezioni';

  @override
  String get starterUnitRuns => 'corse';

  @override
  String get starterUnitSessions => 'sessioni';

  @override
  String get starterUnitBooks => 'libri';

  @override
  String get guideFreeTimeTotal => 'a settimana per i tuoi obiettivi';

  @override
  String get guideFitTitle => 'I tuoi obiettivi ci stanno?';

  @override
  String get guideFitFits =>
      'Ci stanno. I tuoi piani distribuiranno il lavoro nel tempo libero.';

  @override
  String get guideFitTight =>
      'È stretto. Si può fare, ma con poco margine: ogni giorno perso si farà sentire.';

  @override
  String get guideFitNoFit =>
      'Così non ci stanno. Sposta una scadenza, abbassa un traguardo o togli un obiettivo.';

  @override
  String get guideFitReview => 'Rivedi gli obiettivi';

  @override
  String get guideContinueAnyway => 'Continua comunque';

  @override
  String get demoUnavailable =>
      'L\'esempio con l\'IA non è disponibile al momento. Tocca Salta per continuare: potrai creare i tuoi obiettivi dopo.';

  @override
  String get demoBusy =>
      'L\'IA è occupata al momento. Riprova tra un minuto o tocca Salta.';

  @override
  String get demoLoadingProfile => 'Immagino qualcuno che ci è già riuscito…';

  @override
  String get demoLoadingActions =>
      'Lo trasformo in azioni che puoi ripetere e misurare…';

  @override
  String get demoLoadingSteps => 'Metto in ordine i passi…';

  @override
  String get introHoursTitle => 'Quando inizia e finisce la tua giornata?';

  @override
  String get introHoursText =>
      'Tocca per indicare quando ti svegli e quando vai a dormire.';

  @override
  String get introHoursAwake => 'da sveglio ogni giorno';

  @override
  String get introHoursNote =>
      'I tuoi piani iniziano 30 minuti dopo il risveglio e finiscono 30 minuti prima di dormire. Puoi regolarlo nelle Impostazioni.';

  @override
  String get introHoursTooShort =>
      'Lascia almeno 2 ore tra il risveglio e l\'ora di dormire.';

  @override
  String get introWeekTitle => 'Com\'è la tua settimana tipo?';

  @override
  String introWeekText(String tab) {
    return 'Scegli quella più simile alla tua. Potrai cambiare ogni blocco più tardi in «$tab».';
  }

  @override
  String get introWeekExisting =>
      'Hai già una settimana fissa. Puoi regolarne i blocchi qui o più tardi.';

  @override
  String get introWeekAdjust => 'Regola i blocchi';

  @override
  String introGoalNeeds(String goal, String time) {
    return '«$goal» richiede circa $time a settimana.';
  }

  @override
  String get introGoalFits => 'Ci sta, con margine.';

  @override
  String get introGoalTight =>
      'Ci sta, ma di poco: ogni giorno perso si farà sentire.';

  @override
  String get introGoalNoFit =>
      'Così non ci sta. Quando lo salvi puoi spostare la scadenza o abbassare il traguardo.';

  @override
  String get aiRecommended => 'Consigliata';

  @override
  String get recapTitle => 'I tuoi progressi di ieri';

  @override
  String get recapIntro =>
      'Ecco cosa hai fatto ieri e quanto ti ha avvicinato:';

  @override
  String recapReps(String done, String progress) {
    return '$done ieri · ora $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · obiettivo $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% più vicino all\'obiettivo';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% più vicino al traguardo di questo indicatore';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Obiettivo · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Andiamo';

  @override
  String get catchUpTitle => 'Recupero';

  @override
  String get catchUpIntro =>
      'Com\'è andata con questi blocchi degli ultimi giorni? I tuoi progressi vengono corretti prima di pianificare oggi.';

  @override
  String get catchUpDone => 'Fatto';

  @override
  String get catchUpPart => 'In parte';

  @override
  String get catchUpSkipped => 'Saltato';

  @override
  String catchUpReps(String count) {
    return '$count ripetizioni previste';
  }

  @override
  String get catchUpRepsDone => 'Ripetizioni fatte';

  @override
  String get catchUpContinue => 'Pianifica oggi';

  @override
  String get reviewChip => 'Indicatori fatti · com\'è andata?';

  @override
  String get reviewAchievedChip => 'Raggiunto';

  @override
  String get reviewMissedChip => 'Non raggiunto';

  @override
  String get reviewTitle => 'Tutti gli indicatori fatti 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Hai raggiunto «$goal»?';
  }

  @override
  String get reviewYes => 'Sì, l\'ho raggiunto';

  @override
  String get reviewNo => 'Non del tutto';

  @override
  String get reviewWhatWrong => 'Cosa è andato storto?';

  @override
  String get reviewWhatWrongHint =>
      'Es.: ho fatto tutte le lezioni ma non riesco ancora a sostenere una conversazione';

  @override
  String get reviewNewWithAi => 'Nuovo obiettivo con l\'IA';

  @override
  String get reviewRetry => 'Riprovo da solo';

  @override
  String get reviewJustSave => 'Salva e basta';

  @override
  String get reviewCongrats => 'Complimenti! Obiettivo raggiunto.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Il mio obiettivo era «$goal». Ho completato tutti i suoi indicatori ma non l\'ho raggiunto. Cosa è andato storto: $note. Creami un nuovo obiettivo che lo risolva.';
  }

  @override
  String get getsFasterWithPractice => 'Diventa più veloce con la pratica';

  @override
  String get getsFasterWithPracticeHint =>
      'Ogni ripetizione richiede un po\' meno tempo della precedente (fino alla metà), così ne entrano di più al giorno';

  @override
  String get eventsLocationAsk =>
      'Dove cerchiamo eventi? Lo usiamo solo per la ricerca di eventi; puoi cambiarlo nelle Impostazioni.';

  @override
  String get eventsUseMyLocation => 'Usa la mia posizione';

  @override
  String get eventsLocationFailed =>
      'Impossibile ottenere la posizione. Scrivi la tua città.';

  @override
  String get eventsSearching =>
      'Cerco sul web eventi per i tuoi obiettivi… può volerci fino a un minuto.';

  @override
  String get settingsGroupDay => 'La tua giornata';

  @override
  String get settingsGroupNotifications => 'Notifiche';

  @override
  String get settingsGroupCalendar => 'Calendario ed eventi';

  @override
  String get settingsGroupAccount => 'Account e sincronizzazione';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Trova eventi';

  @override
  String get eventFinderSearch => 'Cerca';

  @override
  String get eventFinderAllGoals => 'Tutti gli obiettivi';

  @override
  String get eventFinderWhen => 'Quando';

  @override
  String get eventFinderWhere => 'Dove';

  @override
  String get eventFinderAnyDay => 'Qualsiasi giorno';

  @override
  String get eventFinderWeekdays => 'Giorni della settimana';

  @override
  String get eventFinderPeriod => 'Date';

  @override
  String get eventFinderThisWeekend => 'Questo weekend';

  @override
  String get eventFinderNext2Weeks => 'Prossime 2 settimane';

  @override
  String get eventFinderThisMonth => 'Questo mese';

  @override
  String get eventFinderNext3Months => 'Prossimi 3 mesi';

  @override
  String get eventFinderDistance => 'Distanza';

  @override
  String get eventFinderAnyDistance => 'Qualsiasi distanza';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Elenco';

  @override
  String get eventFinderMap => 'Mappa';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Scegli quando, dove e quali obiettivi, poi tocca Cerca.';

  @override
  String get eventFinderNoMatch => 'Nessun evento corrisponde a questi filtri.';

  @override
  String eventFinderAway(int km) {
    return 'A $km km';
  }

  @override
  String get eventFinderApply => 'Applica';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online o fuori mappa: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Ancora nessun evento per questo obiettivo. Tocca Cerca per trovarne.';

  @override
  String get eventFinderSeeAll => 'Vedi tutti';

  @override
  String get generateMonth => 'Genera mese';

  @override
  String generateMonthTitle(String month) {
    return 'Pianifica $month';
  }

  @override
  String get generateMonthIntro =>
      'Ogni giorno da oggi a fine mese viene pianificato come un giorno singolo: le tue ore, le ripetizioni previste, gli eventi e la tua settimana tipo. Ogni giorno tiene conto delle ripetizioni dei giorni precedenti.';

  @override
  String get generateMonthKeepExisting => 'Mantieni i giorni già pianificati';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Pianifico il giorno $done di $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Giorni pianificati: $count';
  }

  @override
  String get generateMonthNothing =>
      'Ogni giorno di questo mese aveva già un piano.';

  @override
  String get settingsWhatsNew => 'Novità';

  @override
  String get changelogLoadError => 'Impossibile caricare le novità. Riprova.';

  @override
  String get changelogViewOnWebsite => 'Vedi sul sito web';

  @override
  String get settingsFeedback => 'Invia un feedback / Segnala un problema';

  @override
  String get feedbackTypeFeedback => 'Feedback';

  @override
  String get feedbackTypeProblem => 'Problema';

  @override
  String get feedbackMessage => 'Messaggio';

  @override
  String get feedbackMessageRequired => 'Scrivi un messaggio.';

  @override
  String get feedbackEmail => 'Email per la risposta (facoltativa)';

  @override
  String get feedbackSend => 'Invia';

  @override
  String get feedbackSent => 'Grazie! Il tuo messaggio è stato inviato.';

  @override
  String get feedbackSendError => 'Impossibile inviare il messaggio. Riprova.';

  @override
  String get feedbackAttachSettings =>
      'Allega le impostazioni del mio piano (anonimizzate)';

  @override
  String get feedbackAttachedPreview => 'Inviato con il messaggio:';

  @override
  String get eventAiButton => 'Scrivi il mio evento';

  @override
  String get eventAiTitle => 'Descrivi il tuo evento';

  @override
  String get eventAiHint =>
      'Es. Maratona cittadina il 15 marzo alle 9:00, mi serve un mese per prepararmi. Dentista venerdì prossimo alle 17:00.';

  @override
  String get eventAiFilled => 'Compilato. Controlla e salva.';

  @override
  String get eventAiNoDate =>
      'Compilato, ma mancava la data: scegline una e salva.';

  @override
  String get eventAiNone =>
      'Nessun evento trovato. Prova con un nome e una data.';

  @override
  String get eventAiManyTitle => 'Aggiungere questi eventi?';

  @override
  String eventAiAdded(int count) {
    return 'Eventi aggiunti: $count';
  }

  @override
  String get eventAiChooseDate => 'Scegli una data';

  @override
  String get eventAiManual => 'Compila a mano';

  @override
  String get eventAiOneTitle => 'Aggiungere questo evento?';

  @override
  String get eventAiEdit => 'Modifica';

  @override
  String get catchUpAllDone => 'Tutto fatto';

  @override
  String get catchUpAllSkipped => 'Tutto saltato';

  @override
  String get indicatorWhen => 'Quando';

  @override
  String get indicatorWhenHint => 'Il piano lo colloca solo in queste ore.';

  @override
  String get whenAnyTime => 'A qualsiasi ora';

  @override
  String get whenMorning => 'Mattina';

  @override
  String get whenAfternoon => 'Pomeriggio';

  @override
  String get whenEvening => 'Sera';

  @override
  String get whenCustom => 'Orari precisi';

  @override
  String get indicatorWhenTooShort =>
      'Queste ore sono più brevi di una ripetizione.';

  @override
  String get indicatorPriority => 'Priorità in questo obiettivo';

  @override
  String get indicatorPriorityHint =>
      'Viene prima degli altri indicatori di questo obiettivo e ne usa per primo il tempo libero. Gli altri obiettivi non cambiano.';

  @override
  String get settingsSameDay => 'Ogni giorno uguale';

  @override
  String get settingsSameDayHint =>
      'I nuovi piani tengono ogni indicatore alla stessa ora del tuo ultimo giorno simile. Quando uno è finito, un altro del suo obiettivo prende il suo posto.';

  @override
  String get settingsTheme => 'Aspetto';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsContactHint =>
      'Qualcosa non funziona o hai un\'idea? Leggo ogni messaggio.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Preferisci l\'email? Scrivi a $email';
  }

  @override
  String get feedbackSendByEmail => 'Invia via email';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nessuna app email trovata. L\'indirizzo $email è stato copiato.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: feedback';

  @override
  String get goalTreeTitle => 'Albero dell\'obiettivo';

  @override
  String get goalTreeOpen => 'Vedi l\'albero dell\'obiettivo';

  @override
  String get goalTreeOpenHint => 'Dove stai andando e cosa hai già ottenuto';

  @override
  String get goalTreeStart => 'Inizio';

  @override
  String get goalTreeReached => 'Raggiunto';

  @override
  String get goalTreeHere => 'Sei qui';

  @override
  String get goalTreeAhead => 'In arrivo';

  @override
  String get goalTreeLocked => 'Viene dopo il passo attuale';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicatore: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done di $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Mancano $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% del percorso';
  }

  @override
  String get goalTreeHint =>
      'Trascina per muoverti, pizzica per lo zoom. Tocca un passo per vederlo.';

  @override
  String get goalTreeRecenter => 'Vai dove sei';

  @override
  String get goalTreeShowAll => 'Vedi tutto l\'albero';

  @override
  String get goalTreeNoPath =>
      'Alcuni indicatori non hanno ancora un percorso, quindi il loro ramo mostra solo l\'indicatore.';

  @override
  String get goalTreeNoJoins =>
      'I tuoi indicatori non si uniscono ancora, quindi ogni radice va dritta all\'obiettivo.';

  @override
  String get goalTreeGenerate => 'Crea percorso';

  @override
  String get goalTreeGenerated => 'Percorso creato';

  @override
  String get goalTreeRegenerate => 'Ricrea il percorso';

  @override
  String get goalTreeFixHint => 'Questa parte fa per te?';

  @override
  String get goalTreeAlreadyDone => 'Già fatto';

  @override
  String get goalTreeTooVague => 'Troppo vago, dividilo';

  @override
  String get goalTreeNotForMe => 'Non fa per me, un altro modo';

  @override
  String get goalTreeUpdated => 'Albero aggiornato';

  @override
  String get goalTreeRebuildTitle => 'Scomporre di nuovo l\'obiettivo?';

  @override
  String get goalTreeRebuildBody =>
      'L\'IA rifà l\'albero, nel modo più facile possibile, e le sue parti sostituiscono gli indicatori di questo obiettivo. Il progresso registrato va perso.';

  @override
  String get planGoalsChanged =>
      'I tuoi obiettivi sono cambiati da quando è stato fatto questo piano: alcuni blocchi sono per passi che non esistono più.';

  @override
  String get planGoalsChangedRemake => 'Rifai il piano di oggi';

  @override
  String indicatorBy(String date) {
    return 'entro il $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Indietro del $percent%';
  }
}
