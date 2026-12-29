// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get offlineBadge =>
      'Offline · Twoje dane są zapisane na tym urządzeniu';

  @override
  String get activationRecovery => 'Dzień regeneracji';

  @override
  String get activationSoft => 'Spokojne tempo';

  @override
  String get activationNormal => 'Zwykły dzień';

  @override
  String get activationIntense => 'Intensywny dzień';

  @override
  String get activationSprint => 'Tryb sprintu';

  @override
  String get actionWork => 'Praca';

  @override
  String get actionMeeting => 'Spotkanie';

  @override
  String get actionExercise => 'Ćwiczenia';

  @override
  String get actionMeal => 'Posiłek';

  @override
  String get actionLearning => 'Nauka';

  @override
  String get actionAdmin => 'Administracja';

  @override
  String get actionCreative => 'Kreatywne';

  @override
  String get actionRest => 'Odpoczynek';

  @override
  String get actionFree => 'Wolne';

  @override
  String get actionCommute => 'Dojazd';

  @override
  String get actionPersonal => 'Osobiste';

  @override
  String get slotMorning => 'Całe przedpołudnie';

  @override
  String get slotAfternoon => 'Całe popołudnie';

  @override
  String get slotEvening => 'Cały wieczór';

  @override
  String get slotAllDay => 'Cały dzień';

  @override
  String get navToday => 'Dziś';

  @override
  String get navObjectives => 'Cele';

  @override
  String get navEvents => 'Wydarzenia';

  @override
  String get navWeek => 'Tydzień';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get discardChangesTitle => 'Odrzucić zmiany?';

  @override
  String get discardChangesBody => 'Niezapisane zmiany zostaną utracone.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get discard => 'Odrzuć';

  @override
  String get difficultyEasy => 'Łatwy';

  @override
  String get difficultyModerate => 'Umiarkowany';

  @override
  String get difficultyHard => 'Trudny';

  @override
  String get difficultyVeryHard => 'Bardzo trudny';

  @override
  String get difficultyUnreachable => 'Nieosiągalny';

  @override
  String get difficultyTitle => 'Trudność';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wskaźnika przekroczyło termin bez ukończenia.',
      many: '$count wskaźników przekroczyło termin bez ukończenia.',
      few: '$count wskaźniki przekroczyły termin bez ukończenia.',
      one: '$count wskaźnik przekroczył termin bez ukończenia.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Nie masz już wolnego czasu przed $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Do $date potrzebujesz $pct% swojego wolnego czasu: to się nie zmieści.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Do $date wykorzystasz $pct% swojego wolnego czasu.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzenia przed terminami',
      many: '$count wydarzeń przed terminami',
      few: '$count wydarzenia przed terminami',
      one: '$count wydarzenie przed terminami',
      zero: 'Brak wydarzeń przed terminami',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzenia przed terminami ($time zarezerwowane)',
      many: '$count wydarzeń przed terminami ($time zarezerwowane)',
      few: '$count wydarzenia przed terminami ($time zarezerwowane)',
      one: '$count wydarzenie przed terminami ($time zarezerwowane)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Potrzebujesz $time dziennie';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Masz $time wolnego dziennie po stałym grafiku';
  }

  @override
  String perDay(Object amount) {
    return '$amount/dzień';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/dzień²';
  }

  @override
  String get ofGoal => 'celu';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Tempo postępu: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Przyspieszenie postępu: $value';
  }

  @override
  String get requiredLabel => 'Wymagane:';

  @override
  String get onTrack => 'Zgodnie z planem';

  @override
  String get behind => 'Opóźnienie';

  @override
  String get breakdownTitle => 'Dzisiejszy plan';

  @override
  String breakdownShort(Object time) {
    return 'Brakuje $time · najpilniejsze najpierw';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Potrzebujesz $needed z $free wolnego';
  }

  @override
  String get breakdownStepTime => 'Dostępny czas';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: maks. $time aktywnie';
  }

  @override
  String get breakdownStepReps => 'Dzisiejsze powtórzenia';

  @override
  String get breakdownNothingDue => 'Nic na dziś';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (zostało $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Potrzebny czas';

  @override
  String breakdownTotal(Object time) {
    return 'Razem: $time';
  }

  @override
  String get breakdownStepEvents => 'Wydarzenia';

  @override
  String get breakdownNoEvents => 'Brak dziś';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time zarezerwowane';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: bez czasu trwania, sam znajdziesz czas';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przygotuj $name (za $count dni)',
      one: 'Przygotuj $name (za $count dzień)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Zaległe działania: $name';
  }

  @override
  String get breakdownStepFixed => 'Stały grafik';

  @override
  String get breakdownNoFixed => 'Brak stałego grafiku';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'termin minął $date';
  }

  @override
  String get breakdownDeadlineToday => 'termin dziś';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'do $date, $count dni',
      one: 'do $date, $count dzień',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Wolne na wskaźniki';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time wydarzenia';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time stałe';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Za mało czasu: brakuje $time, najpilniejsze idzie najpierw';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Wszystko się mieści, zostaje $time';
  }

  @override
  String get blockMarkDone => 'Oznacz jako zrobione';

  @override
  String get blockMoveLater => 'Przenieś na później';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Przenieś \"$label\" na później';
  }

  @override
  String get blockSkip => 'Pomiń ten blok';

  @override
  String blockSkipRequest(Object label) {
    return 'Usuń blok \"$label\" i wypełnij lukę';
  }

  @override
  String get templatesLoadError =>
      'Nie udało się wczytać szablonów tygodnia. Spróbuj ponownie.';

  @override
  String get templatesTitle => 'Szablon tygodnia';

  @override
  String get templatesSubtitle => 'Twój tydzień wzorcowy';

  @override
  String get templatesNew => 'Nowy szablon tygodnia';

  @override
  String get templatesEmpty => 'Brak szablonów tygodnia.';

  @override
  String get templatesEmptyHint =>
      'Zaznacz swoje stałe zobowiązania; plan dnia nigdy na nie nie nachodzi.';

  @override
  String get objectivesLoadError =>
      'Nie udało się wczytać celów. Spróbuj ponownie.';

  @override
  String get objectivesCreateWithAi => 'Utwórz z AI';

  @override
  String get objectivesNew => 'Nowy cel';

  @override
  String get objectivesEmpty => 'Brak celów.';

  @override
  String get objectivesEmptyHint => 'Ustal mierzalny cel z terminem.';

  @override
  String get objectivesWriteSeveralWithAi => 'Napisz kilka z AI';

  @override
  String get planMonthly => 'Miesięczny';

  @override
  String get planMonthlyPrice => '4,99 € / miesiąc';

  @override
  String get planMonthlyDetail => 'Anuluj w dowolnym momencie.';

  @override
  String get planYearly => 'Roczny';

  @override
  String get planYearlyPrice => '39,99 € / rok';

  @override
  String get planYearlyDetail => 'Wychodzi 3,33 € miesięcznie.';

  @override
  String get planYearlyBadge => 'Oszczędzasz 33%';

  @override
  String get planLifetime => 'Dożywotni';

  @override
  String get planLifetimePrice => '99,99 € jednorazowo';

  @override
  String get planLifetimeDetail => 'Jedna płatność, bez odnowień.';

  @override
  String get premiumBenefit1 => 'Nielimitowane plany dnia z AI';

  @override
  String get premiumBenefit2 => 'Podpowiedzi, gdy cel zostaje w tyle';

  @override
  String get premiumFreePromise =>
      'Całe planowanie i przypomnienia pozostaną bezpłatne na zawsze. Premium obejmuje tylko hostowaną AI DuaStella.';

  @override
  String get premiumActivated => 'Premium aktywowane! Dziękujemy.';

  @override
  String get premiumNoPaymentYet =>
      'Nie znaleziono jeszcze płatności. Jeśli właśnie zapłaciłeś, poczekaj kilka sekund.';

  @override
  String get premiumCheckFailed =>
      'Nie udało się sprawdzić subskrypcji. Sprawdź połączenie.';

  @override
  String get premiumCompleteInBrowser =>
      'Dokończ płatność w przeglądarce i wróć do aplikacji, aby ją aktywować.';

  @override
  String get premiumLinkCopied =>
      'Nie udało się otworzyć przeglądarki. Link do płatności skopiowano do schowka.';

  @override
  String get premiumPaymentFailed =>
      'Nie udało się dokończyć płatności. Spróbuj ponownie.';

  @override
  String get premiumPending =>
      'Google Play czeka na płatność. Premium włączy się, gdy tylko zostanie zrealizowana.';

  @override
  String get premiumOtherAccount =>
      'Ten zakup należy do innego konta DuaStella. Zaloguj się na to konto, by z niego korzystać.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play nie jest dostępny na tym urządzeniu.';

  @override
  String get premiumManage => 'Zarządzaj';

  @override
  String get premiumActive => 'Premium aktywne';

  @override
  String get premiumThanks => 'Dziękujemy za wspieranie Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plan $plan. Dziękujemy za wspieranie Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Zamień swoje cele w codzienne powtórzenia.';

  @override
  String get processing => 'Przetwarzanie…';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get checking => 'Sprawdzanie…';

  @override
  String get premiumAlreadyPaid => 'Już zapłaciłem: sprawdź subskrypcję';

  @override
  String get aiModelEmpty => 'Model nie może być pusty.';

  @override
  String get aiSavedMissingKey =>
      'Ustawienia zapisane. Do korzystania z AI wciąż potrzebny jest klucz API.';

  @override
  String get settingsSaved => 'Ustawienia zapisane';

  @override
  String get saveError => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String get settingsLoadError => 'Nie udało się wczytać ustawień.';

  @override
  String get retry => 'Ponów';

  @override
  String get aiProviderTitle => 'Dostawca AI';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get save => 'Zapisz';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Klucz API $provider';
  }

  @override
  String get aiModelLabel => 'Model';

  @override
  String get settingsWindowError => 'Koniec dnia musi być po jego początku.';

  @override
  String get settingsUsableHours => 'Dostępne godziny';

  @override
  String get settingsDefaultActivation => 'Domyślna aktywacja';

  @override
  String get settingsAdvanced => 'Opcje zaawansowane';

  @override
  String get settingsContextSwitches => 'Zmiany kontekstu';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Maks. dziennie: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Bufor przejścia: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Początek szczytu';

  @override
  String get settingsPeakEnd => 'Koniec szczytu';

  @override
  String get settingsValleyStart => 'Początek spadku';

  @override
  String get settingsValleyEnd => 'Koniec spadku';

  @override
  String get active => 'Aktywne';

  @override
  String get templateWhatTitle => 'Co będziesz robić?';

  @override
  String get templateWhatHint => 'np. Nauka do egzaminu';

  @override
  String get next => 'Dalej';

  @override
  String get category => 'Kategoria';

  @override
  String get back => 'Wstecz';

  @override
  String get templateWhenTitle => 'O której?';

  @override
  String get start => 'Początek';

  @override
  String get end => 'Koniec';

  @override
  String get endAfterStart => 'Godzina końca musi być po początku';

  @override
  String templateOverlaps(Object days) {
    return 'Nachodzi na istniejący blok: $days';
  }

  @override
  String get templateRepeatOn => 'Powtarzaj w:';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get templateNameRequired => 'Nazwa szablonu tygodnia jest wymagana.';

  @override
  String get templateDeleteTitle => 'Usunąć tydzień?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" i wszystkie jego bloki zostaną trwale usunięte.';
  }

  @override
  String get delete => 'Usuń';

  @override
  String get templateDeleteError =>
      'Nie udało się usunąć szablonu tygodnia. Spróbuj ponownie.';

  @override
  String get templateNameHint => 'Nazwa szablonu tygodnia…';

  @override
  String get templateDeleteTooltip => 'Usuń szablon tygodnia';

  @override
  String get templateNoBlocks => 'Brak bloków tego dnia';

  @override
  String get templateNoBlocksHint =>
      'Dotknij \"Nowy blok\", aby dodać stałe zobowiązania.';

  @override
  String get templateDeleteBlock => 'Usuń blok';

  @override
  String get templateNewBlock => 'Nowy blok';

  @override
  String get eventsLoadError =>
      'Nie udało się wczytać wydarzeń. Spróbuj ponownie.';

  @override
  String get eventsSubtitle => 'Ważne daty w roku';

  @override
  String get eventsNew => 'Nowe wydarzenie';

  @override
  String get eventsEmpty => 'Brak corocznych wydarzeń';

  @override
  String get eventsEmptyHint =>
      'Dodaj urodziny, rocznice\ni inne powtarzające się daty.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia przygotowań',
      many: '$count dni przygotowań',
      few: '$count dni przygotowań',
      one: '$count dzień przygotowań',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count działania',
      many: '$count działań',
      few: '$count działania',
      one: '$count działanie',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nowe działanie po wydarzeniu';

  @override
  String get description => 'Opis';

  @override
  String get eventPostActionHint => 'np. Wyślij podziękowanie';

  @override
  String get eventDeadlineHours => 'Termin (godziny)';

  @override
  String get enterNumberAboveZero => 'Wpisz liczbę większą od 0';

  @override
  String get eventActionType => 'Typ działania';

  @override
  String get add => 'Dodaj';

  @override
  String get eventDelete => 'Usuń wydarzenie';

  @override
  String deleteConfirmBody(Object name) {
    return 'Usunąć \"$name\"? Tej operacji nie można cofnąć.';
  }

  @override
  String get remove => 'Usuń';

  @override
  String get deleteError => 'Nie udało się usunąć. Spróbuj ponownie.';

  @override
  String get eventEdit => 'Edytuj wydarzenie';

  @override
  String get name => 'Nazwa';

  @override
  String get eventNameHint => 'np. Coroczne zebranie';

  @override
  String get requiredField => 'Wymagane';

  @override
  String get eventDate => 'Data';

  @override
  String get eventAnnual => 'Co roku';

  @override
  String get eventOneOff => 'Tylko raz';

  @override
  String get eventsSearchNow => 'Szukaj wydarzeń teraz';

  @override
  String eventsSearchDone(int count) {
    return 'Znalezione sugerowane wydarzenia: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Najpierw dodaj cel, aby wyszukać powiązane wydarzenia.';

  @override
  String get eventsSearchLimit =>
      'Osiągnięto limit wyszukiwań wydarzeń. Spróbuj później.';

  @override
  String get settingsEventLocation => 'Lokalizacja wydarzeń';

  @override
  String get settingsCity => 'Miasto';

  @override
  String get settingsCityHint => 'np. Warszawa';

  @override
  String get settingsOnlineOnly => 'Tylko wydarzenia online';

  @override
  String get eventsSearchError =>
      'Nie udało się wyszukać wydarzeń. Spróbuj ponownie.';

  @override
  String get eventsSuggested => 'Sugerowane';

  @override
  String get eventsSuggestedAdd => 'Dodaj';

  @override
  String get eventsSuggestedAdded => 'Wydarzenie dodano do twoich wydarzeń';

  @override
  String get eventsSuggestedAddError => 'Nie udało się dodać wydarzenia.';

  @override
  String get eventsSuggestedOpenLink => 'Otwórz link';

  @override
  String get eventsSuggestedOpenError => 'Nie udało się otworzyć linku.';

  @override
  String get eventSlot => 'Pora dnia';

  @override
  String get eventSlotHelper => 'Blokuje tę porę dnia w planie.';

  @override
  String get eventNoSlot => 'Bez pory dnia';

  @override
  String get duration => 'Czas trwania';

  @override
  String get eventDurationHelper =>
      'Ten czas zostanie zarezerwowany w planie dnia. Bez czasu trwania: sam znajdziesz czas.';

  @override
  String get noDuration => 'Bez czasu trwania';

  @override
  String get eventDurationCustom => 'Własny…';

  @override
  String get durationHoursLabel => 'Godziny';

  @override
  String get durationMinutesLabel => 'Minuty';

  @override
  String get eventDurationInvalid => 'Podaj czas trwania od 1 min do 24 h';

  @override
  String get eventPrepDaysLabel => 'Dni przygotowań';

  @override
  String get enterNumberAtLeastZero => 'Wpisz liczbę ≥ 0';

  @override
  String get moreOptions => 'Więcej opcji';

  @override
  String get goalColor => 'Kolor celu';

  @override
  String get eventMinActivation => 'Minimalny poziom aktywacji';

  @override
  String get eventNoMinimum => 'Bez minimum';

  @override
  String get notes => 'Notatki';

  @override
  String get eventPostActions => 'Działania po wydarzeniu';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours godz. po';
  }

  @override
  String get eventDeletePostAction => 'Usuń działanie po wydarzeniu';

  @override
  String get eventAddPostAction => 'Dodaj działanie po wydarzeniu';

  @override
  String get upcomingLoadError =>
      'Nie udało się wczytać najbliższych miesięcy. Spróbuj ponownie.';

  @override
  String get upcomingTitle => 'Najbliższe miesiące';

  @override
  String get upcomingLegendEvent => 'Wydarzenie';

  @override
  String get upcomingLegendPlan => 'Zapisany plan';

  @override
  String get upcomingLegendFinish => 'Wskaźnik ukończony';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Kończy powtórzenia $date';
  }

  @override
  String get upcomingNoEvents => 'Brak wydarzeń w tym miesiącu';

  @override
  String get builderNoneFound =>
      'Nie znalazłem w tekście żadnych celów. Napisz trochę więcej o każdym z nich.';

  @override
  String get builderIntro =>
      'Wypisz swoje cele, jak ci przyjdą do głowy: jeden w wierszu albo wszystkie razem. AI utworzy każdy z jego wskaźnikami.';

  @override
  String get builderHint =>
      'Schudnąć 5 kg przed latem\nPrzeczytać 12 książek w tym roku\nNauczyć się pływać kraulem';

  @override
  String get builderCreating => 'Tworzenie…';

  @override
  String get builderCreate => 'Utwórz cele';

  @override
  String get builderReviewIntro =>
      'Usuń te, których nie chcesz. Każdy możesz później edytować.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utwórz $count celu',
      many: 'Utwórz $count celów',
      few: 'Utwórz $count cele',
      one: 'Utwórz $count cel',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Napisz ponownie';

  @override
  String get builderRemove => 'Usuń cel';

  @override
  String untilDate(Object date) {
    return 'do $date';
  }

  @override
  String get stepByStep => 'Krok po kroku';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Termin minął — wciąż brakuje ci $amount w \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Potrzebujesz $amount/dzień w \"$name\", aby zdążyć.';
  }

  @override
  String get reloadError => 'Nie udało się odświeżyć. Spróbuj ponownie.';

  @override
  String get valueLogged => 'Wartość zapisana';

  @override
  String get invalidNumber => 'Nieprawidłowa liczba';

  @override
  String get indicatorUpdated => 'Wskaźnik zaktualizowany';

  @override
  String get objectiveDelete => 'Usuń cel';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Usunąć \"$name\", jego wskaźniki i całą historię?';
  }

  @override
  String get objectiveEdit => 'Edytuj cel';

  @override
  String get logProgress => 'Zapisz postęp';

  @override
  String get value => 'Wartość';

  @override
  String get enterValue => 'Wpisz wartość';

  @override
  String get noteOptional => 'Notatka (opcjonalnie)';

  @override
  String get indicators => 'Wskaźniki';

  @override
  String stepNumber(Object number) {
    return 'Krok $number';
  }

  @override
  String get currentLabel => 'Obecnie:';

  @override
  String get history => 'Historia';

  @override
  String get noEntriesYet => 'Brak wpisów';

  @override
  String get currentValue => 'Obecna wartość';

  @override
  String afterStep(Object name) {
    return 'Po: $name';
  }

  @override
  String get completed => 'Ukończone';

  @override
  String get currentStep => 'Bieżący krok';

  @override
  String otherwiseDelays(Object name) {
    return 'W przeciwnym razie opóźni \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Termin wskaźnika nie może być późniejszy niż termin celu';

  @override
  String get addAtLeastOneIndicator =>
      'Dodaj co najmniej jeden wskaźnik, aby zapisać cel';

  @override
  String get duplicateIndicatorNames => 'Niektóre wskaźniki mają tę samą nazwę';

  @override
  String get fillBeforeGenerating =>
      'Przed generowaniem uzupełnij nazwę, jednostkę i wartość docelową.';

  @override
  String get goalMustBeNumber => 'Wartość docelowa musi być prawidłową liczbą.';

  @override
  String get replaceIndicatorsTitle => 'Zastąpić wskaźniki?';

  @override
  String get replaceIndicatorsBody =>
      'Obecne wskaźniki zostaną zastąpione tymi, które zaproponuje AI.';

  @override
  String get replace => 'Zastąp';

  @override
  String get theGoal => 'Cel';

  @override
  String get objectiveNameHint => 'Kaloryfer na brzuchu, 50 tys. €, Partner…';

  @override
  String get objectiveDescriptionHint => 'Co ten cel zmieni w twoim życiu?';

  @override
  String get unit => 'Jednostka';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Wartość docelowa';

  @override
  String get mustBeAboveZero => 'Musi być większe od 0';

  @override
  String get deadline => 'Termin';

  @override
  String get initialValue => 'Wartość początkowa';

  @override
  String get initialValueHint => 'Opcjonalnie — zapisz teraz punkt wyjścia.';

  @override
  String get ai => 'AI';

  @override
  String get indicatorsHint =>
      'Działania, które sprawią, że osiągnięcie celu będzie nieuniknione.';

  @override
  String get noIndicatorsWarning =>
      'Brak wskaźników — plan nie będzie wiedział, co zaplanować.';

  @override
  String get stepByStepHint =>
      'Jeden po drugim, w tej kolejności: następny zaczyna się, gdy kończy się poprzedni.';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get createGoal => 'Utwórz cel';

  @override
  String indicatorNumber(Object number) {
    return 'Wskaźnik $number';
  }

  @override
  String get moveStepUp => 'Przesuń krok w górę';

  @override
  String get moveStepDown => 'Przesuń krok w dół';

  @override
  String get deleteIndicator => 'Usuń wskaźnik';

  @override
  String get indicatorNameHint => '10 000 zadań szachowych';

  @override
  String get actionDescription => 'Opis działania';

  @override
  String get actionDescriptionHint => 'Rozwiązuj zadania taktyczne na Lichess';

  @override
  String get indicatorUnitHint => 'zadania, książki…';

  @override
  String get total => 'Razem';

  @override
  String get invalid => 'Nieprawidłowe';

  @override
  String get current => 'Obecnie';

  @override
  String get minutesPerUnit => 'Minuty na jednostkę';

  @override
  String get minutesPerUnitHint => 'np. 3 min na zadanie';

  @override
  String get indicatorDeadline => 'Termin wskaźnika';

  @override
  String get oncePerDay => 'Raz dziennie';

  @override
  String get oncePerDayHint =>
      'Najwyżej jedno powtórzenie dziennie, dla codziennych nawyków, np. picia 2 l wody';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingWelcomeTitle => 'Witaj w Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Pokaż wprowadzenie';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountSignedOut =>
      'Opcjonalne. Potrzebne do Premium, żeby działało na wszystkich twoich urządzeniach.';

  @override
  String get accountSignIn => 'Zaloguj się';

  @override
  String get accountSignOut => 'Wyloguj się';

  @override
  String get accountDelete => 'Usuń konto';

  @override
  String get accountDeleteConfirm =>
      'Usunąć konto? Aktywna subskrypcja Premium zostanie anulowana, a konto usunięte z serwera. Twoje plany zostaną na tym urządzeniu.';

  @override
  String get accountDeleted => 'Konto usunięte.';

  @override
  String get accountDeleteError =>
      'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String accountSignedInAs(Object email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get signInIntro =>
      'Zaloguj się e-mailem i hasłem. Jesteś tu nowy? Wybierz hasło z co najmniej 8 znaków i załóż konto.';

  @override
  String get signInEmail => 'E-mail';

  @override
  String get signInSendCode => 'Wyślij kod';

  @override
  String signInCodeSent(Object email) {
    return 'Wysłaliśmy 6-cyfrowy kod na $email. Wpisz go poniżej.';
  }

  @override
  String get signInCode => '6-cyfrowy kod';

  @override
  String get signInResend => 'Wyślij nowy kod';

  @override
  String get signInChangeEmail => 'Użyj innego e-maila';

  @override
  String get signInErrorEmail => 'Podaj prawidłowy e-mail.';

  @override
  String get signInErrorCode => 'Kod jest błędny lub wygasł.';

  @override
  String get signInErrorTooSoon =>
      'Poczekaj minutę, zanim poprosisz o kolejny kod.';

  @override
  String get signInErrorTooMany =>
      'Zbyt wiele prób. Poproś o nowy kod później.';

  @override
  String get signInErrorUnavailable =>
      'Logowanie jest teraz niedostępne. Spróbuj później.';

  @override
  String get signInErrorNetwork =>
      'Nie można połączyć się z serwerem. Sprawdź połączenie.';

  @override
  String get signInPassword => 'Hasło';

  @override
  String get signInCreateAccount => 'Załóż konto';

  @override
  String get signInUseCode => 'Wolę dostać kod e-mailem';

  @override
  String get signInErrorPassword => 'Zły e-mail lub hasło.';

  @override
  String get signInErrorPasswordLength =>
      'Hasło musi mieć co najmniej 8 znaków.';

  @override
  String get signInErrorExists =>
      'Konto z tym e-mailem już istnieje. Zaloguj się jego hasłem.';

  @override
  String get premiumSignInNeeded =>
      'Zaloguj się, by korzystać z Premium: zostaje na twoim koncie, na wszystkich twoich urządzeniach.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella układa Twój dzień na podstawie celów, dat, rutyny i energii. Do tworzenia planów używa AI.';

  @override
  String get howtoWelcomeText =>
      'Tak się z niej korzysta, w 3 szybkich krokach: zapisz swoje cele, ustaw stały tydzień i dodaj wydarzenia w roku. Potem aplikacja planuje za ciebie każdy dzień.';

  @override
  String get howtoObjectivesTitle => '1. Zapisz swoje cele';

  @override
  String howtoObjectivesText(Object tab) {
    return 'W „$tab” zapisujesz, co chcesz osiągnąć i do kiedy, np. „przeczytać 12 książek do grudnia”. Aplikacja obliczy, ile robić każdego dnia.';
  }

  @override
  String get howtoWeekTitle => '2. Ustaw stały tydzień';

  @override
  String howtoWeekText(Object tab) {
    return 'W „$tab” ustawiasz stały tydzień: praca, zajęcia, siłownia, rodzina… Każdy plan dnia uwzględnia te godziny.';
  }

  @override
  String get howtoEventsTitle => '3. Dodaj wydarzenia w roku';

  @override
  String howtoEventsText(Object tab) {
    return 'W „$tab” dodajesz urodziny, egzaminy czy odnowienia. Aplikacja przygotuje cię wcześniej i przypomni, co potem.';
  }

  @override
  String get howtoTodayTitle => 'Twój plan na każdy dzień';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'W „$tab” masz plan dnia: dotknij „$button”, odhaczaj każdy blok i zmieniaj plan, gdy coś się zmieni.';
  }

  @override
  String get howtoNotifTitle => 'Przypomnienia';

  @override
  String get howtoNotifText =>
      'Zezwól na powiadomienia, a aplikacja da ci znać, gdy zaczyna się każdy blok planu.';

  @override
  String get howtoNotifAllow => 'Zezwól na powiadomienia';

  @override
  String get howtoNotifAllowed => 'Powiadomienia włączone.';

  @override
  String get howtoNotifLater =>
      'Przypomnienia możesz włączyć później w Ustawieniach.';

  @override
  String get howtoAccountTitle => 'Twoje konto (opcjonalnie)';

  @override
  String get howtoAccountText =>
      'Z aplikacji możesz korzystać bez konta. Do Premium (plany z AI i prawdziwe wydarzenia dla twoich celów) załóż darmowe konto przez Google lub e-mail.';

  @override
  String get howtoStartSetup => 'Zacznij konfigurację';

  @override
  String guideStepOf(int n, int total) {
    return 'Krok $n z $total';
  }

  @override
  String get guideObjectivesTitle => 'Zapisz tu swoje cele';

  @override
  String get guideObjectivesText =>
      'Dotknij + u góry i zapisz, co chcesz osiągnąć i do kiedy.';

  @override
  String get guideEventsTitle => 'Dodaj tu wydarzenia w roku';

  @override
  String get guideEventsText =>
      'Dotknij + u góry i dodaj urodziny, egzaminy czy odnowienia.';

  @override
  String get guideTodayStepTitle => 'Utwórz swój dzień';

  @override
  String guideTodayStepText(String button) {
    return 'Stuknij „$button”, a aplikacja ułoży dzisiejszy plan ze wszystkiego, co ustawiłeś.';
  }

  @override
  String get guideTodayTitle => 'Gotowe!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'To jest „$tab”: dotknij „$button”, by dostać plan na dziś. Dostaniesz przypomnienie, gdy coś się zaczyna.';
  }

  @override
  String get guideWaiting => 'Dodaj co najmniej jedno, by kontynuować.';

  @override
  String get guideSkipStep => 'Pomiń';

  @override
  String get guideDone => 'Gotowe';

  @override
  String get guideExit => 'Zamknij przewodnik';

  @override
  String get settingsWakeTime => 'Godzina pobudki';

  @override
  String get settingsBedTime => 'Godzina snu';

  @override
  String get settingsPlanFrom => 'Planuj od';

  @override
  String get settingsPlanUntil => 'Planuj do';

  @override
  String get settingsWindowOutsideDay =>
      'Godziny do planowania muszą mieścić się między pobudką a pójściem spać.';

  @override
  String get guideObjectivesWaiting =>
      'Dodaj cel z terminem i miarą, aby kontynuować.';

  @override
  String get settingsNotifications => 'Przypomnienia';

  @override
  String get settingsNotificationsHint =>
      'Powiadomienie, gdy zaczyna się każdy blok planu.';

  @override
  String get settingsCalendarSync => 'Synchronizacja kalendarzy';

  @override
  String get settingsCalendarSyncHint =>
      'Domyślnie wyłączona. Korzysta z kalendarzy Google, Apple lub Outlook na tym telefonie.';

  @override
  String get settingsCalendarRead => 'Czytaj moje kalendarze';

  @override
  String get settingsCalendarReadHint =>
      'Twój plan nigdy nie nakłada się na spotkania.';

  @override
  String get settingsCalendarWrite => 'Zapisuj plan w kalendarzu DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Usunąć kalendarz DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'Plan nie jest już do niego zapisywany. Usunąć kalendarz DuaStella i jego wydarzenia z tego telefonu? Twoje inne kalendarze nie są zmieniane.';

  @override
  String get settingsCalendarCleanupKeep => 'Zachowaj';

  @override
  String get settingsCalendarWriteHint =>
      'Twoje inne kalendarze nigdy nie są zmieniane.';

  @override
  String get settingsCalendarPick => 'Kalendarze do sprawdzenia';

  @override
  String get settingsCalendarNoAccess =>
      'Brak dostępu do twoich kalendarzy. Dotknij, aby zezwolić.';

  @override
  String get todayExternalEventLabel => 'Wydarzenie z kalendarza';

  @override
  String get blockEventLabel => 'Wydarzenie';

  @override
  String get todayExternalEventBusy => 'Zajęty';

  @override
  String get settingsCoachMode => 'Łagodny coach';

  @override
  String get settingsCoachModeHint =>
      'Gdy trudno zacząć: przypomnienie 5 minut przed każdym blokiem i „Nadal przy tym?”, gdy się kończy.';

  @override
  String get syncKeyTitle => 'Szyfrowanie synchronizacji';

  @override
  String get syncKeySignedOut =>
      'Zaloguj się, aby skonfigurować szyfrowaną end-to-end synchronizację między twoimi urządzeniami.';

  @override
  String get syncKeyNone =>
      'Twoje dane są szyfrowane na tym urządzeniu przed synchronizacją, kluczem, który mają tylko twoje urządzenia. Utwórz klucz na pierwszym urządzeniu, a potem wpisz ten sam na pozostałych.';

  @override
  String get syncKeyCreate => 'Utwórz klucz';

  @override
  String get syncKeyEnter => 'Mam już klucz';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Klucz ustawiony na tym urządzeniu · odcisk $fingerprint. Każde urządzenie z tym samym kluczem pokazuje ten sam odcisk.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'To urządzenie nie mogło bezpiecznie zapisać klucza. Wpisz go ponownie po ponownym uruchomieniu aplikacji.';

  @override
  String get syncKeyOffline =>
      'Offline. Klucz pozostaje na tym urządzeniu i zostanie użyty, gdy znów będziesz online.';

  @override
  String get syncKeyRemove => 'Usuń klucz z tego urządzenia';

  @override
  String get syncKeyRemoveConfirm =>
      'Synchronizacja na tym urządzeniu zostanie wstrzymana, dopóki ponownie nie wpiszesz klucza. Twoje dane tutaj nie zostaną usunięte.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'To twój kod odzyskiwania. Zapisz go lub przechowuj w menedżerze haseł: będzie ci potrzebny na innych urządzeniach i nikt, nawet my, nie może go odzyskać. Możesz zastąpić go własnym hasłem o długości co najmniej $count znaków.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Wpisz kod odzyskiwania lub hasło utworzone na pierwszym urządzeniu.';

  @override
  String get syncKeyField => 'Kod odzyskiwania lub hasło';

  @override
  String get syncKeyCopy => 'Kopiuj';

  @override
  String get syncKeyCopied => 'Skopiowano';

  @override
  String get syncKeySavedCheck => 'Zapisałem go w bezpiecznym miejscu';

  @override
  String syncKeyTooShort(Object count) {
    return 'Użyj co najmniej $count znaków.';
  }

  @override
  String get syncKeyDeriving => 'Tworzenie klucza…';

  @override
  String get syncKeyError => 'Nie udało się utworzyć klucza. Spróbuj ponownie.';

  @override
  String get syncTitle => 'Synchronizacja';

  @override
  String get syncSwitchHint =>
      'Szyfruj plany, cele, wydarzenia i ustawienia na tym urządzeniu i synchronizuj je z innymi urządzeniami.';

  @override
  String get syncNever => 'Jeszcze nie zsynchronizowano';

  @override
  String syncLastSync(Object time) {
    return 'Ostatnia synchronizacja: $time';
  }

  @override
  String get syncSyncing => 'Synchronizowanie…';

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String syncPending(Object count) {
    return 'Zmiany czekające na wysłanie: $count';
  }

  @override
  String get syncSignedOut => 'Zaloguj się, aby synchronizować urządzenia.';

  @override
  String get syncNeedsKey =>
      'Skonfiguruj poniżej klucz synchronizacji, aby zacząć.';

  @override
  String get syncOffline =>
      'Offline. Zmiany są zapisane na tym urządzeniu i zostaną wysłane, gdy wrócisz do sieci.';

  @override
  String syncWrongKey(Object count) {
    return 'Zmiany z innego urządzenia, których nie udało się odszyfrować: $count. Sprawdź, czy wszystkie urządzenia pokazują ten sam odcisk klucza.';
  }

  @override
  String get syncStorageFull =>
      'Miejsce na synchronizację na Twoim koncie jest pełne.';

  @override
  String get syncServerError =>
      'Synchronizacja nie powiodła się. Wkrótce nastąpi kolejna próba.';

  @override
  String get privacyHeadline => 'Twoje dane należą do Ciebie';

  @override
  String get privacyOfflineTitle => 'Działa offline';

  @override
  String get privacyOfflineText =>
      'Cała aplikacja działa na Twoim urządzeniu. Planuj dzień, edytuj cele i dostawaj przypomnienia bez połączenia; zmiany zsynchronizują się, gdy wrócisz do sieci.';

  @override
  String get privacySyncTitle => 'Synchronizuje prywatnie';

  @override
  String get privacySyncText =>
      'Telefon, komputer i przeglądarka mają te same plany, szyfrowane end-to-end kluczem, który mają tylko Twoje urządzenia. Nasz serwer przechowuje dane, których nie potrafi odczytać.';

  @override
  String get privacyKeyTitle =>
      'Twój klucz AI nigdy nie opuszcza Twojego urządzenia';

  @override
  String get privacyKeyText =>
      'Używaj własnego klucza AI: zostaje w bezpiecznym magazynie Twojego urządzenia i trafia tylko do Twojego dostawcy AI, nigdy na nasz serwer ani do synchronizacji.';

  @override
  String get signInTitle => 'Zaloguj się lub załóż konto';

  @override
  String get signInAccountIntro =>
      'Założenie konta i logowanie to ten sam krok: za pierwszym razem konto zostanie utworzone. Twoje plany zostają na tym telefonie.';

  @override
  String get signInWithGoogle => 'Kontynuuj z Google';

  @override
  String get signInOr => 'lub';

  @override
  String get signInWithEmail => 'Kontynuuj z e-mailem';

  @override
  String get notifChannelName => 'Przypomnienia planu';

  @override
  String get notifChannelDescription =>
      'Powiadomienie, gdy zaczyna się każdy blok planu dnia.';

  @override
  String get notifDefaultTitle => 'Czas na kolejny blok';

  @override
  String notifBody(Object start, Object end) {
    return 'Teraz: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Za 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Nadal nad tym?';

  @override
  String get notifActionDone => 'Zrobione';

  @override
  String get notifActionMoveLater => 'Przenieś na później';

  @override
  String get progressAndDate => 'Postęp i data';

  @override
  String get planLoadError => 'Nie udało się wczytać planu. Spróbuj ponownie.';

  @override
  String get pickDay => 'Wybierz dzień';

  @override
  String get blockStateSaveError =>
      'Nie udało się zapisać stanu bloku. Spróbuj ponownie.';

  @override
  String get indicatorProgressSaveError =>
      'Nie udało się zapisać postępu wskaźnika. Spróbuj ponownie.';

  @override
  String get dataLoadError => 'Nie udało się wczytać danych. Spróbuj ponownie.';

  @override
  String get generatePlanToday => 'Wygeneruj plan na dziś';

  @override
  String generatePlanForDate(Object date) {
    return 'Wygeneruj plan na $date';
  }

  @override
  String get activationLevel => 'Poziom aktywacji';

  @override
  String get noWeekTemplate => 'Bez szablonu tygodnia';

  @override
  String get restrictionsToday => 'Dzisiejsze ograniczenia (opcjonalnie)';

  @override
  String restrictionsForDate(Object date) {
    return 'Ograniczenia na $date (opcjonalnie)';
  }

  @override
  String get restrictionsHint =>
      'Np.: Bez spotkań przed 10… (czytane przez AI)';

  @override
  String get generatePlan => 'Wygeneruj plan';

  @override
  String get startOverTitle => 'Zacząć od nowa?';

  @override
  String get startOverBody => 'Obecny plan zostanie zastąpiony.';

  @override
  String get previousDay => 'Poprzedni dzień';

  @override
  String get nextDay => 'Następny dzień';

  @override
  String get noPlanToday => 'Brak planu na dziś';

  @override
  String noPlanForDate(Object date) {
    return 'Brak planu na $date';
  }

  @override
  String get noPlanHint =>
      'Wygeneruj spersonalizowany plan,\naby zacząć dzień.';

  @override
  String get generating => 'Generowanie…';

  @override
  String get generateMyPlanToday => 'Wygeneruj mój plan na dziś';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Wygeneruj mój plan na $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Z planu zostało $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done z $total bloków',
      one: '$done z $total bloku',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Nie mieści się dziś';

  @override
  String get addError => 'Nie udało się dodać. Spróbuj ponownie.';

  @override
  String get onlyTodayBlocks => 'Możesz odhaczać tylko dzisiejsze bloki.';

  @override
  String get howThisScheduleWasMade => 'Jak powstał ten harmonogram';

  @override
  String get adjusting => 'Dostosowywanie…';

  @override
  String get adjustPlan => 'Dostosuj plan';

  @override
  String get adjustHint =>
      'Np.: Przenieś ćwiczenia na popołudnie, dodaj drzemkę…';

  @override
  String get applyAdjustment => 'Zastosuj zmianę';

  @override
  String get startOver => 'Zacznij od nowa';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Blok nachodził na stałe zobowiązanie (\"$description\", $time) i został usunięty.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'AI przesunęło, skróciło lub usunęło stałe zobowiązanie (\"$description\", $time); zostało automatycznie przywrócone.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Twój grafik jest dziś pełny: znajdź czas na \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count bloku, które nie były twoimi wskaźnikami.',
      many: 'Usunięto $count bloków, które nie były twoimi wskaźnikami.',
      few: 'Usunięto $count bloki, które nie były twoimi wskaźnikami.',
      one: 'Usunięto $count blok, który nie był twoim wskaźnikiem.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Brak klucza API dla $provider. Dodaj go w Ustawieniach, aby generować plany z AI.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'AI zwróciło odpowiedź w nieoczekiwanym formacie. Spróbuj ponownie.';

  @override
  String errorAiService(Object code) {
    return 'Usługa AI zwróciła błąd (kod $code). Spróbuj ponownie za kilka minut.';
  }

  @override
  String get errorAiUnreadable =>
      'AI zwróciło odpowiedź, której nie dało się zrozumieć. Spróbuj ponownie.';

  @override
  String get errorAiTimeout =>
      'Zapytanie do AI trwało zbyt długo. Spróbuj ponownie.';

  @override
  String get errorAiConnection =>
      'Nie udało się połączyć z usługą AI. Sprawdź połączenie z internetem i spróbuj ponownie.';

  @override
  String get errorUnexpected =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

  @override
  String warnActivationRaised(Object level) {
    return 'Poziom aktywacji podniesiono do \"$level\" z powodu nadchodzącego wydarzenia.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Wskaźniki potrzebują dziś $needed min, a dostępnych jest tylko $available min; brakuje $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Zmiany kontekstu: $count (maks. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Czas aktywny ($active min) poniżej minimum ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Czas aktywny ($active min) powyżej maksimum ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Harmonogram ułożony w aplikacji, bez AI: najpierw stałe zobowiązania i wydarzenia; potem każdy cel w jednym ciągłym bloku, najbardziej opóźniony najpierw';

  @override
  String localPlanPeak(Object time) {
    return ', praca umysłowa w szczycie energii ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' i ćwiczenia w spadku energii ($time)';
  }

  @override
  String get templateAiButton => 'Napisz mój grafik';

  @override
  String get templateAiTitle => 'Opisz swój stały grafik';

  @override
  String get templateAiHint =>
      'Np.: Praca 8:00–17:00 od poniedziałku do piątku, siłownia wtorek i czwartek 19:00–20:30';

  @override
  String get templateAiCreate => 'Utwórz bloki';

  @override
  String templateAiAdded(int count) {
    return 'Dodane bloki: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Nie dodano z powodu nakładania się: $count';
  }

  @override
  String get templateAiNone =>
      'Nie znaleziono grafiku. Spróbuj podać dni i godziny.';

  @override
  String get templateAiOrImage =>
      'Albo dodaj zdjęcie lub zrzut ekranu swojego grafiku.';

  @override
  String get templateAiGallery => 'Galeria';

  @override
  String get templateAiCamera => 'Aparat';

  @override
  String get templateAiImageAdded => 'Dodano obraz';

  @override
  String get templateAiImageRemove => 'Usuń obraz';

  @override
  String get eventsSearchPremiumOnly =>
      'Do tej funkcji potrzebujesz Premium. Premium znajduje prawdziwe wydarzenia w pobliżu, związane z twoimi celami.';

  @override
  String get eventsSearchSeePremium => 'Zobacz Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Wydarzenia dla Twoich celów';

  @override
  String get eventsPremiumTeaserText =>
      'Z Premium poznajesz wszystkie prawdziwe wydarzenia związane z Twoimi celami (turnieje, wymiany językowe, biegi…) w pobliżu lub online, z datą i linkiem, i jednym stuknięciem dodajesz je do planu.';

  @override
  String get aiChoiceTitle => 'Której AI chcesz używać?';

  @override
  String get aiChoiceText =>
      'Możesz to zmienić w każdej chwili w Ustawienia → AI.';

  @override
  String get aiModeDuaStella => 'AI DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nic do konfiguracji: AI działa na naszym serwerze. Wymaga konta i Premium.';

  @override
  String get aiModeOwnKey => 'Mój własny klucz';

  @override
  String get aiModeOwnKeyText =>
      'Wklej swój klucz Anthropic lub OpenAI. Płacisz za niego ty i jest zapisany tylko na tym telefonie.';

  @override
  String get aiModeLater => 'Później';

  @override
  String get aiModeLaterText =>
      'Aplikacja działa bez AI, z planami tworzonymi według reguł. Możesz to zmienić w Ustawienia → AI.';

  @override
  String get aiKeyCheck => 'Sprawdź i zapisz';

  @override
  String get aiKeyChecking => 'Sprawdzanie…';

  @override
  String get aiKeyValid => 'Klucz działa i został zapisany';

  @override
  String get aiKeyInvalid =>
      'Ten klucz nie działa. Sprawdź go i spróbuj ponownie.';

  @override
  String get errorAiOff =>
      'Nie wybrano AI. Wybierz ją w Ustawienia → AI, aby z tego korzystać.';

  @override
  String get errorAiNeedsAccount =>
      'AI DuaStella wymaga konta. Zaloguj się w Ustawieniach.';

  @override
  String get errorAiNeedsPremium =>
      'AI DuaStella jest częścią Premium. Kup Premium lub użyj własnego klucza w Ustawienia → AI.';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get planFree => 'Za darmo';

  @override
  String get planFreeDetail =>
      'Cele, rutyny, daty w roku, plany dnia i przypomnienia, bezpłatnie na zawsze. Plany według reguł albo z twoim własnym kluczem.';

  @override
  String get onboardingAccountRequiredTitle => 'Twoje konto';

  @override
  String get onboardingAccountRequiredText =>
      'AI DuaStella działa przez nasz serwer, więc wymaga konta. Zaloguj się przez Google lub e-mailem.';

  @override
  String get onboardingPlansTitle => 'Wybierz plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'AI DuaStella wymaga Premium. Wybierz inną opcję AI.';

  @override
  String get onboardingSignInTitle => 'Utwórz konto';

  @override
  String get onboardingSignInText =>
      'Zaloguj się, aby zacząć. Pierwszy przykład z AI stawiamy my.';

  @override
  String get demoTitle => 'Jaki masz cel?';

  @override
  String get demoText =>
      'Cokolwiek: duży, mały albo trochę szalony. Napisz go i zobacz, jak DuaStella by go zrealizowała.';

  @override
  String get demoHint => 'np. Mówić po włosku przed latem';

  @override
  String get demoButton => 'Pokaż';

  @override
  String get demoLoading => 'Planuję Twój cel…';

  @override
  String demoBy(String date) {
    return 'Do $date';
  }

  @override
  String get demoMetricsTitle => 'Mierzalne działania';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · po $minutes min';
  }

  @override
  String get demoStepsTitle => 'Etapy';

  @override
  String get demoSavedForLater =>
      'Gdy będziesz ustawiać cele, ten będzie gotowy do zapisania.';

  @override
  String get demoUsed => 'Twój darmowy przykład został już wykorzystany.';

  @override
  String get demoError =>
      'Nie udało się utworzyć przykładu. Spróbuj ponownie lub opisz cel inaczej.';

  @override
  String get demoSkip => 'Pomiń';

  @override
  String get starterTitle => 'Zacznij od szablonu';

  @override
  String get starterHint =>
      'Jedno dotknięcie i wszystko wypełnione. Zmień, co chcesz, i zapisz.';

  @override
  String get starterHoursApplied => 'Wypełniono. Sprawdź godziny i zapisz.';

  @override
  String get starterStudent => 'Student';

  @override
  String get starterOffice => 'Biuro 9–17';

  @override
  String get starterShift => 'Praca zmianowa (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Zajęcia';

  @override
  String get starterBlockShift => 'Zmiana';

  @override
  String get starterObjLanguage => 'Nauczyć się języka';

  @override
  String get starterObjRun => 'Przebiec 10 km';

  @override
  String get starterObjExam => 'Zdać egzamin';

  @override
  String get starterObjReading => 'Przeczytać 6 książek';

  @override
  String get starterMetricLessons => 'Lekcje językowe';

  @override
  String get starterMetricRuns => 'Biegi treningowe';

  @override
  String get starterMetricStudy => 'Sesje nauki';

  @override
  String get starterMetricReading => 'Sesje czytania';

  @override
  String get starterUnitLessons => 'lekcje';

  @override
  String get starterUnitRuns => 'biegi';

  @override
  String get starterUnitSessions => 'sesje';

  @override
  String get starterUnitBooks => 'książki';

  @override
  String get guideFreeTimeTotal => 'tygodniowo na twoje cele';

  @override
  String get guideFitTitle => 'Czy twoje cele się zmieszczą?';

  @override
  String get guideFitFits =>
      'Mieszczą się. Plany rozłożą pracę na twój wolny czas.';

  @override
  String get guideFitTight =>
      'Jest ciasno. Da się, ale z małym zapasem: każdy stracony dzień będzie się liczył.';

  @override
  String get guideFitNoFit =>
      'Tak się nie zmieszczą. Przesuń termin, obniż cel albo usuń jeden z celów.';

  @override
  String get guideFitReview => 'Przejrzyj cele';

  @override
  String get guideContinueAnyway => 'Kontynuuj mimo to';

  @override
  String get demoUnavailable =>
      'Przykład z AI jest teraz niedostępny. Stuknij Pomiń, aby kontynuować: cele ustawisz później.';

  @override
  String get demoBusy =>
      'AI jest teraz zajęta. Spróbuj ponownie za minutę albo stuknij Pomiń.';

  @override
  String get demoLoadingProfile =>
      'Wyobrażam sobie kogoś, kto już to osiągnął…';

  @override
  String get demoLoadingActions =>
      'Zamieniam to w działania, które możesz powtarzać i mierzyć…';

  @override
  String get demoLoadingSteps => 'Układam kroki po kolei…';

  @override
  String get introHoursTitle => 'Kiedy zaczyna się i kończy twój dzień?';

  @override
  String get introHoursText =>
      'Stuknij, aby ustawić, kiedy wstajesz i kiedy idziesz spać.';

  @override
  String get introHoursAwake => 'na nogach każdego dnia';

  @override
  String get introHoursNote =>
      'Twoje plany zaczynają się 30 minut po wstaniu i kończą 30 minut przed snem. Możesz to dopracować w Ustawieniach.';

  @override
  String get introHoursTooShort =>
      'Zostaw co najmniej 2 godziny między wstaniem a pójściem spać.';

  @override
  String get introWeekTitle => 'Jak wygląda twój zwykły tydzień?';

  @override
  String introWeekText(String tab) {
    return 'Wybierz ten, który najbardziej przypomina twój. Każdy blok zmienisz później w „$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Masz już stały tydzień. Jego bloki możesz dopasować tutaj albo później.';

  @override
  String get introWeekAdjust => 'Dopasuj bloki';

  @override
  String introGoalNeeds(String goal, String time) {
    return '„$goal” wymaga około $time tygodniowo.';
  }

  @override
  String get introGoalFits => 'Mieści się, z zapasem.';

  @override
  String get introGoalTight =>
      'Mieści się, ale ledwo: każdy stracony dzień będzie się liczył.';

  @override
  String get introGoalNoFit =>
      'Tak się nie zmieści. Przy zapisywaniu możesz przesunąć termin albo obniżyć cel.';

  @override
  String get aiRecommended => 'Polecana';

  @override
  String get recapTitle => 'Wczorajsze postępy';

  @override
  String get recapIntro =>
      'Oto co zrobiłeś wczoraj i o ile przybliżyło cię to do celu:';

  @override
  String recapReps(String done, String progress) {
    return '$done wczoraj · teraz $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · cel $goal';
  }

  @override
  String recapCloser(String percent) {
    return 'o $percent% bliżej celu';
  }

  @override
  String recapCloserIndicator(String percent) {
    return 'o $percent% bliżej celu tego wskaźnika';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Cel · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Do dzieła';

  @override
  String get catchUpTitle => 'Nadrabianie';

  @override
  String get catchUpIntro =>
      'Jak poszły te bloki z ostatnich dni? Twoje postępy zostaną poprawione przed zaplanowaniem dzisiejszego dnia.';

  @override
  String get catchUpDone => 'Zrobione';

  @override
  String get catchUpPart => 'Częściowo';

  @override
  String get catchUpSkipped => 'Pominięte';

  @override
  String catchUpReps(String count) {
    return 'Zaplanowane powtórzenia: $count';
  }

  @override
  String get catchUpRepsDone => 'Wykonane powtórzenia';

  @override
  String get catchUpContinue => 'Zaplanuj dziś';

  @override
  String get reviewChip => 'Wskaźniki wykonane · jak poszło?';

  @override
  String get reviewAchievedChip => 'Osiągnięty';

  @override
  String get reviewMissedChip => 'Nieosiągnięty';

  @override
  String get reviewTitle => 'Wszystkie wskaźniki wykonane 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Czy osiągnąłeś „$goal”?';
  }

  @override
  String get reviewYes => 'Tak, osiągnąłem';

  @override
  String get reviewNo => 'Nie do końca';

  @override
  String get reviewWhatWrong => 'Co poszło nie tak?';

  @override
  String get reviewWhatWrongHint =>
      'Np. zrobiłem wszystkie lekcje, ale nadal nie umiem prowadzić rozmowy';

  @override
  String get reviewNewWithAi => 'Nowy cel z AI';

  @override
  String get reviewRetry => 'Spróbuję sam jeszcze raz';

  @override
  String get reviewJustSave => 'Tylko zapisz';

  @override
  String get reviewCongrats => 'Gratulacje! Cel osiągnięty.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Moim celem było „$goal”. Wykonałem wszystkie jego wskaźniki, ale go nie osiągnąłem. Co poszło nie tak: $note. Stwórz mi nowy cel, który to naprawi.';
  }

  @override
  String get getsFasterWithPractice => 'Z praktyką idzie szybciej';

  @override
  String get getsFasterWithPracticeHint =>
      'Każde powtórzenie zajmuje trochę mniej czasu niż poprzednie (do połowy), więc w ciągu dnia mieści się ich więcej';

  @override
  String get eventsLocationAsk =>
      'Gdzie szukać wydarzeń? Używamy tego tylko do wyszukiwania wydarzeń; możesz to zmienić w Ustawieniach.';

  @override
  String get eventsUseMyLocation => 'Użyj mojej lokalizacji';

  @override
  String get eventsLocationFailed =>
      'Nie udało się ustalić lokalizacji. Wpisz swoje miasto.';

  @override
  String get eventsSearching =>
      'Szukamy w sieci wydarzeń dla twoich celów… może to potrwać do minuty.';

  @override
  String get settingsGroupDay => 'Twój dzień';

  @override
  String get settingsGroupNotifications => 'Powiadomienia';

  @override
  String get settingsGroupCalendar => 'Kalendarz i wydarzenia';

  @override
  String get settingsGroupAccount => 'Konto i synchronizacja';

  @override
  String get settingsGroupApp => 'Aplikacja';

  @override
  String get eventFinderTitle => 'Znajdź wydarzenia';

  @override
  String get eventFinderSearch => 'Szukaj';

  @override
  String get eventFinderAllGoals => 'Wszystkie cele';

  @override
  String get eventFinderWhen => 'Kiedy';

  @override
  String get eventFinderWhere => 'Gdzie';

  @override
  String get eventFinderAnyDay => 'Dowolny dzień';

  @override
  String get eventFinderWeekdays => 'Dni tygodnia';

  @override
  String get eventFinderPeriod => 'Daty';

  @override
  String get eventFinderThisWeekend => 'Ten weekend';

  @override
  String get eventFinderNext2Weeks => 'Najbliższe 2 tygodnie';

  @override
  String get eventFinderThisMonth => 'Ten miesiąc';

  @override
  String get eventFinderNext3Months => 'Najbliższe 3 miesiące';

  @override
  String get eventFinderDistance => 'Odległość';

  @override
  String get eventFinderAnyDistance => 'Dowolna odległość';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Lista';

  @override
  String get eventFinderMap => 'Mapa';

  @override
  String get eventFinderOnline => 'Online';

  @override
  String get eventFinderEmpty =>
      'Wybierz kiedy, gdzie i które cele, a potem dotknij Szukaj.';

  @override
  String get eventFinderNoMatch =>
      'Żadne wydarzenie nie pasuje do tych filtrów.';

  @override
  String eventFinderAway(int km) {
    return '$km km stąd';
  }

  @override
  String get eventFinderApply => 'Zastosuj';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online lub poza mapą: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Brak jeszcze wydarzeń dla tego celu. Dotknij Szukaj, aby je znaleźć.';

  @override
  String get eventFinderSeeAll => 'Zobacz wszystkie';

  @override
  String get generateMonth => 'Wygeneruj miesiąc';

  @override
  String generateMonthTitle(String month) {
    return 'Zaplanuj $month';
  }

  @override
  String get generateMonthIntro =>
      'Każdy dzień od dziś do końca miesiąca jest planowany jak pojedynczy dzień: twoje godziny, należne powtórzenia, wydarzenia i twój szablon tygodnia. Każdy dzień uwzględnia powtórzenia z dni poprzednich.';

  @override
  String get generateMonthKeepExisting => 'Zachowaj już zaplanowane dni';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planowanie dnia $done z $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Zaplanowane dni: $count';
  }

  @override
  String get generateMonthNothing => 'Każdy dzień tego miesiąca miał już plan.';

  @override
  String get settingsWhatsNew => 'Co nowego';

  @override
  String get changelogLoadError =>
      'Nie udało się wczytać nowości. Spróbuj ponownie.';

  @override
  String get changelogViewOnWebsite => 'Zobacz na stronie internetowej';

  @override
  String get settingsFeedback => 'Wyślij opinię / Zgłoś problem';

  @override
  String get feedbackTypeFeedback => 'Opinia';

  @override
  String get feedbackTypeProblem => 'Problem';

  @override
  String get feedbackMessage => 'Wiadomość';

  @override
  String get feedbackMessageRequired => 'Napisz wiadomość.';

  @override
  String get feedbackEmail => 'E-mail do odpowiedzi (opcjonalnie)';

  @override
  String get feedbackSend => 'Wyślij';

  @override
  String get feedbackSent => 'Dziękujemy! Twoja wiadomość została wysłana.';

  @override
  String get feedbackSendError =>
      'Nie udało się wysłać wiadomości. Spróbuj ponownie.';

  @override
  String get feedbackAttachSettings =>
      'Dołącz ustawienia mojego planu (zanonimizowane)';

  @override
  String get feedbackAttachedPreview => 'Wysyłane razem z wiadomością:';

  @override
  String get eventAiButton => 'Opisz moje wydarzenie';

  @override
  String get eventAiTitle => 'Opisz swoje wydarzenie';

  @override
  String get eventAiHint =>
      'Np. Maraton miejski 15 marca o 9:00, potrzebuję miesiąca na przygotowanie. Dentysta w przyszły piątek o 17:00.';

  @override
  String get eventAiFilled => 'Wypełniono. Sprawdź i zapisz.';

  @override
  String get eventAiNoDate =>
      'Wypełniono, ale nie było daty: wybierz ją i zapisz.';

  @override
  String get eventAiNone =>
      'Nie znaleziono wydarzenia. Spróbuj z nazwą i datą.';

  @override
  String get eventAiManyTitle => 'Dodać te wydarzenia?';

  @override
  String eventAiAdded(int count) {
    return 'Dodane wydarzenia: $count';
  }

  @override
  String get eventAiChooseDate => 'Wybierz datę';

  @override
  String get eventAiManual => 'Wypełnij ręcznie';

  @override
  String get eventAiOneTitle => 'Dodać to wydarzenie?';

  @override
  String get eventAiEdit => 'Edytuj';

  @override
  String get catchUpAllDone => 'Wszystko zrobione';

  @override
  String get catchUpAllSkipped => 'Wszystko pominięte';

  @override
  String get indicatorWhen => 'Kiedy';

  @override
  String get indicatorWhenHint => 'Plan umieszcza to tylko w tych godzinach.';

  @override
  String get whenAnyTime => 'O dowolnej porze';

  @override
  String get whenMorning => 'Rano';

  @override
  String get whenAfternoon => 'Po południu';

  @override
  String get whenEvening => 'Wieczorem';

  @override
  String get whenCustom => 'Wybrane godziny';

  @override
  String get indicatorWhenTooShort =>
      'Te godziny są krótsze niż jedno powtórzenie.';

  @override
  String get indicatorPriority => 'Priorytet w tym celu';

  @override
  String get indicatorPriorityHint =>
      'Idzie przed innymi wskaźnikami tego celu i jako pierwszy korzysta z jego wolnego czasu. Inne cele się nie zmieniają.';

  @override
  String get settingsSameDay => 'Codziennie tak samo';

  @override
  String get settingsSameDayHint =>
      'Nowe plany zostawiają każdy wskaźnik o tej samej porze co w ostatni podobny dzień. Gdy jeden się skończy, jego miejsce zajmuje inny z tego samego celu.';

  @override
  String get settingsTheme => 'Wygląd';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsContactHint =>
      'Coś nie działa albo masz pomysł? Czytam każdą wiadomość.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Wolisz e-mail? Napisz na $email';
  }

  @override
  String get feedbackSendByEmail => 'Wyślij e-mailem';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nie znaleziono aplikacji pocztowej. Adres $email został skopiowany.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: opinia';

  @override
  String get goalTreeTitle => 'Drzewo celu';

  @override
  String get goalTreeOpen => 'Zobacz drzewo celu';

  @override
  String get goalTreeOpenHint => 'Dokąd zmierzasz i co już osiągnąłeś';

  @override
  String get goalTreeStart => 'Start';

  @override
  String get goalTreeReached => 'Osiągnięte';

  @override
  String get goalTreeHere => 'Jesteś tutaj';

  @override
  String get goalTreeAhead => 'Przed tobą';

  @override
  String get goalTreeLocked => 'Przyjdzie po bieżącym kroku';

  @override
  String goalTreeIndicator(String name) {
    return 'Wskaźnik: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done z $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Zostało $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% drogi';
  }

  @override
  String get goalTreeHint =>
      'Przeciągnij, aby się przesuwać, uszczypnij, aby powiększyć. Dotknij kroku, aby go zobaczyć.';

  @override
  String get goalTreeRecenter => 'Przejdź tam, gdzie jesteś';

  @override
  String get goalTreeShowAll => 'Pokaż całe drzewo';

  @override
  String get goalTreeNoPath =>
      'Niektóre wskaźniki nie mają jeszcze ścieżki, więc ich gałąź pokazuje tylko wskaźnik.';

  @override
  String get goalTreeNoJoins =>
      'Twoje wskaźniki jeszcze się nie łączą, więc każdy korzeń prowadzi prosto do celu.';

  @override
  String get goalTreeGenerate => 'Utwórz ścieżkę';

  @override
  String get goalTreeGenerated => 'Ścieżka utworzona';

  @override
  String get goalTreeRegenerate => 'Utwórz ścieżkę ponownie';

  @override
  String get goalTreeFixHint => 'Czy ta część ci pasuje?';

  @override
  String get goalTreeAlreadyDone => 'Już zrobione';

  @override
  String get goalTreeTooVague => 'Zbyt ogólne, podziel';

  @override
  String get goalTreeNotForMe => 'Nie dla mnie, inny sposób';

  @override
  String get goalTreeUpdated => 'Drzewo zaktualizowane';

  @override
  String get goalTreeRebuildTitle => 'Rozłożyć cel ponownie?';

  @override
  String get goalTreeRebuildBody =>
      'AI tworzy drzewo od nowa, najprościej jak się da, a jego części zastępują wskaźniki tego celu. Zapisany postęp przepada.';

  @override
  String get planGoalsChanged =>
      'Twoje cele zmieniły się od czasu utworzenia tego planu, więc niektóre bloki dotyczą kroków, których już nie ma.';

  @override
  String get planGoalsChangedRemake => 'Utwórz dzisiejszy plan ponownie';

  @override
  String indicatorBy(String date) {
    return 'do $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return 'Opóźnienie $percent%';
  }
}
