// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Jokin meni pieleen. Yritä uudelleen.';

  @override
  String get offlineBadge =>
      'Ei yhteyttä · tietosi on tallennettu tälle laitteelle';

  @override
  String get activationRecovery => 'Palautumispäivä';

  @override
  String get activationSoft => 'Kevyt tahti';

  @override
  String get activationNormal => 'Tavallinen päivä';

  @override
  String get activationIntense => 'Tehokas päivä';

  @override
  String get activationSprint => 'Kiritila';

  @override
  String get actionWork => 'Työ';

  @override
  String get actionMeeting => 'Kokous';

  @override
  String get actionExercise => 'Liikunta';

  @override
  String get actionMeal => 'Ateria';

  @override
  String get actionLearning => 'Oppiminen';

  @override
  String get actionAdmin => 'Hallinto';

  @override
  String get actionCreative => 'Luova';

  @override
  String get actionRest => 'Lepo';

  @override
  String get actionFree => 'Vapaa';

  @override
  String get actionCommute => 'Matka';

  @override
  String get actionPersonal => 'Henkilökohtainen';

  @override
  String get slotMorning => 'Koko aamupäivä';

  @override
  String get slotAfternoon => 'Koko iltapäivä';

  @override
  String get slotEvening => 'Koko ilta';

  @override
  String get slotAllDay => 'Koko päivä';

  @override
  String get navToday => 'Tänään';

  @override
  String get navObjectives => 'Tavoitteet';

  @override
  String get navEvents => 'Tapahtumat';

  @override
  String get navWeek => 'Viikko';

  @override
  String get navSettings => 'Asetukset';

  @override
  String get discardChangesTitle => 'Hylätäänkö muutokset?';

  @override
  String get discardChangesBody => 'Tallentamattomat muutokset menetetään.';

  @override
  String get cancel => 'Peruuta';

  @override
  String get discard => 'Hylkää';

  @override
  String get difficultyEasy => 'Helppo';

  @override
  String get difficultyModerate => 'Kohtalainen';

  @override
  String get difficultyHard => 'Vaikea';

  @override
  String get difficultyVeryHard => 'Erittäin vaikea';

  @override
  String get difficultyUnreachable => 'Saavuttamaton';

  @override
  String get difficultyTitle => 'Vaikeus';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mittaria on ylittänyt määräaikansa keskeneräisinä.',
      one: '$count mittari on ylittänyt määräaikansa keskeneräisenä.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Sinulla ei ole vapaa-aikaa jäljellä ennen päivää $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Päivään $date asti tarvitset $pct % vapaa-ajastasi: se ei mahdu.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Päivään $date asti käytät $pct % vapaa-ajastasi.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa ennen määräaikoja',
      one: '$count tapahtuma ennen määräaikoja',
      zero: 'Ei tapahtumia ennen määräaikoja',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa ennen määräaikoja ($time varattu)',
      one: '$count tapahtuma ennen määräaikoja ($time varattu)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Tarvitset $time päivässä';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Sinulla on $time vapaata päivässä kiinteän aikataulun jälkeen';
  }

  @override
  String perDay(Object amount) {
    return '$amount/pv';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/pv²';
  }

  @override
  String get ofGoal => 'tavoitteesta';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää',
      one: '$count päivä',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Edistymisnopeus: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Edistymisen kiihtyvyys: $value';
  }

  @override
  String get requiredLabel => 'Vaaditaan:';

  @override
  String get onTrack => 'Aikataulussa';

  @override
  String get behind => 'Jäljessä';

  @override
  String get breakdownTitle => 'Tämän päivän suunnitelma';

  @override
  String breakdownShort(Object time) {
    return '$time puuttuu · kiireellisin ensin';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Tarvitset $needed / $free vapaata';
  }

  @override
  String get breakdownStepTime => 'Käytettävissä oleva aika';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: enint. $time aktiivista';
  }

  @override
  String get breakdownStepReps => 'Päivän toistot';

  @override
  String get breakdownNothingDue => 'Ei tehtävää tänään';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps ($remaining jäljellä, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Tarvittava aika';

  @override
  String breakdownTotal(Object time) {
    return 'Yhteensä: $time';
  }

  @override
  String get breakdownStepEvents => 'Tapahtumat';

  @override
  String get breakdownNoEvents => 'Ei tänään';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time varattu';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: ei kestoa, sinä löydät ajan';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valmistele: $name ($count päivän päästä)',
      one: 'Valmistele: $name ($count päivän päästä)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Avoimet toimet: $name';
  }

  @override
  String get breakdownStepFixed => 'Kiinteä aikataulu';

  @override
  String get breakdownNoFixed => 'Ei kiinteää aikataulua';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'määräaika oli $date';
  }

  @override
  String get breakdownDeadlineToday => 'määräaika tänään';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date asti, $count päivää',
      one: '$date asti, $count päivä',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Vapaana mittareille';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time tapahtumat';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time kiinteät';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Aika ei riitä: $time puuttuu, kiireellisin ensin';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Kaikki mahtuu, $time ylimääräistä';
  }

  @override
  String get blockMarkDone => 'Merkitse tehdyksi';

  @override
  String get blockMoveLater => 'Siirrä myöhemmäksi';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Siirrä \"$label\" myöhemmäksi';
  }

  @override
  String get blockSkip => 'Ohita tämä lohko';

  @override
  String blockSkipRequest(Object label) {
    return 'Poista lohko \"$label\" ja täytä aukko';
  }

  @override
  String get templatesLoadError =>
      'Viikkopohjien lataus epäonnistui. Yritä uudelleen.';

  @override
  String get templatesTitle => 'Viikkopohja';

  @override
  String get templatesSubtitle => 'Referenssiviikkosi';

  @override
  String get templatesNew => 'Uusi viikkopohja';

  @override
  String get templatesEmpty => 'Ei viikkopohjia.';

  @override
  String get templatesEmptyHint =>
      'Merkitse kiinteät menosi; päiväsuunnitelma ei koskaan mene niiden päälle.';

  @override
  String get objectivesLoadError =>
      'Tavoitteiden lataus epäonnistui. Yritä uudelleen.';

  @override
  String get objectivesCreateWithAi => 'Luo tekoälyllä';

  @override
  String get objectivesNew => 'Uusi tavoite';

  @override
  String get objectivesEmpty => 'Ei vielä tavoitteita.';

  @override
  String get objectivesEmptyHint => 'Aseta mitattava tavoite ja määräaika.';

  @override
  String get objectivesWriteSeveralWithAi => 'Kirjoita useita tekoälyllä';

  @override
  String get planMonthly => 'Kuukausittain';

  @override
  String get planMonthlyPrice => '4,99 € / kk';

  @override
  String get planMonthlyDetail => 'Peru milloin tahansa.';

  @override
  String get planYearly => 'Vuosittain';

  @override
  String get planYearlyPrice => '39,99 € / vuosi';

  @override
  String get planYearlyDetail => 'Vain 3,33 € kuukaudessa.';

  @override
  String get planYearlyBadge => 'Säästä 33 %';

  @override
  String get planLifetime => 'Elinikäinen';

  @override
  String get planLifetimePrice => '99,99 € kertamaksu';

  @override
  String get planLifetimeDetail => 'Yksi maksu, ei uusimisia.';

  @override
  String get premiumBenefit1 => 'Rajattomasti tekoälyn päiväsuunnitelmia';

  @override
  String get premiumBenefit2 => 'Ehdotuksia, kun tavoite jää jälkeen';

  @override
  String get premiumFreePromise =>
      'Kaikki suunnittelu ja muistutukset pysyvät ilmaisina ikuisesti. Premium kattaa vain DuaStellan palvelimella toimivan tekoälyn.';

  @override
  String get premiumActivated => 'Premium aktivoitu! Kiitos.';

  @override
  String get premiumNoPaymentYet =>
      'Maksua ei vielä löytynyt. Jos maksoit juuri, odota muutama sekunti.';

  @override
  String get premiumCheckFailed =>
      'Tilauksen tarkistus epäonnistui. Tarkista yhteytesi.';

  @override
  String get premiumCompleteInBrowser =>
      'Viimeistele maksu selaimessa ja palaa sovellukseen aktivoidaksesi sen.';

  @override
  String get premiumLinkCopied =>
      'Selaimen avaaminen epäonnistui. Maksulinkki kopioitiin leikepöydälle.';

  @override
  String get premiumPaymentFailed =>
      'Maksun viimeistely epäonnistui. Yritä uudelleen.';

  @override
  String get premiumPending =>
      'Google Play odottaa maksua. Premium otetaan käyttöön heti, kun maksu on valmis.';

  @override
  String get premiumOtherAccount =>
      'Tämä osto kuuluu toiselle DuaStella-tilille. Kirjaudu sillä tilillä käyttääksesi sitä.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play ei ole käytettävissä tällä laitteella.';

  @override
  String get premiumManage => 'Hallinnoi';

  @override
  String get premiumActive => 'Premium käytössä';

  @override
  String get premiumThanks => 'Kiitos, että tuet Calendaria Duastellaa.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Tilaus: $plan. Kiitos, että tuet Calendaria Duastellaa.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline => 'Muuta tavoitteesi päivittäisiksi toistoiksi.';

  @override
  String get processing => 'Käsitellään…';

  @override
  String get continueLabel => 'Jatka';

  @override
  String get checking => 'Tarkistetaan…';

  @override
  String get premiumAlreadyPaid => 'Olen jo maksanut: tarkista tilaus';

  @override
  String get aiModelEmpty => 'Malli ei voi olla tyhjä.';

  @override
  String get aiSavedMissingKey =>
      'Asetukset tallennettu. Tekoälyn käyttöön tarvitaan vielä API-avain.';

  @override
  String get settingsSaved => 'Asetukset tallennettu';

  @override
  String get saveError => 'Tallennus epäonnistui. Yritä uudelleen.';

  @override
  String get settingsLoadError => 'Asetusten lataus epäonnistui.';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get aiProviderTitle => 'Tekoälypalvelu';

  @override
  String get saving => 'Tallennetaan…';

  @override
  String get save => 'Tallenna';

  @override
  String aiApiKeyLabel(Object provider) {
    return '$provider API-avain';
  }

  @override
  String get aiModelLabel => 'Malli';

  @override
  String get settingsWindowError => 'Päivän lopun on oltava alun jälkeen.';

  @override
  String get settingsUsableHours => 'Käytettävät tunnit';

  @override
  String get settingsDefaultActivation => 'Oletusaktivointi';

  @override
  String get settingsAdvanced => 'Lisäasetukset';

  @override
  String get settingsContextSwitches => 'Kontekstinvaihdot';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Enint. päivässä: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Siirtymäpuskuri: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Huipun alku';

  @override
  String get settingsPeakEnd => 'Huipun loppu';

  @override
  String get settingsValleyStart => 'Notkahduksen alku';

  @override
  String get settingsValleyEnd => 'Notkahduksen loppu';

  @override
  String get active => 'Aktiivinen';

  @override
  String get templateWhatTitle => 'Mitä aiot tehdä?';

  @override
  String get templateWhatHint => 'esim. Opiskele koetta varten';

  @override
  String get next => 'Seuraava';

  @override
  String get category => 'Luokka';

  @override
  String get back => 'Takaisin';

  @override
  String get templateWhenTitle => 'Mihin aikaan?';

  @override
  String get start => 'Alku';

  @override
  String get end => 'Loppu';

  @override
  String get endAfterStart => 'Päättymisajan on oltava alun jälkeen';

  @override
  String templateOverlaps(Object days) {
    return 'Menee olemassa olevan lohkon päälle: $days';
  }

  @override
  String get templateRepeatOn => 'Toista:';

  @override
  String get confirm => 'Vahvista';

  @override
  String get templateNameRequired => 'Viikkopohjan nimi on pakollinen.';

  @override
  String get templateDeleteTitle => 'Poistetaanko viikko?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" ja kaikki sen lohkot poistetaan pysyvästi.';
  }

  @override
  String get delete => 'Poista';

  @override
  String get templateDeleteError =>
      'Viikkopohjan poisto epäonnistui. Yritä uudelleen.';

  @override
  String get templateNameHint => 'Viikkopohjan nimi…';

  @override
  String get templateDeleteTooltip => 'Poista viikkopohja';

  @override
  String get templateNoBlocks => 'Ei lohkoja tänä päivänä';

  @override
  String get templateNoBlocksHint =>
      'Lisää kiinteät menosi napauttamalla \"Uusi lohko\".';

  @override
  String get templateDeleteBlock => 'Poista lohko';

  @override
  String get templateNewBlock => 'Uusi lohko';

  @override
  String get eventsLoadError =>
      'Tapahtumien lataus epäonnistui. Yritä uudelleen.';

  @override
  String get eventsSubtitle => 'Vuoden tärkeät päivät';

  @override
  String get eventsNew => 'Uusi tapahtuma';

  @override
  String get eventsEmpty => 'Ei vuosittaisia tapahtumia';

  @override
  String get eventsEmptyHint =>
      'Lisää syntymäpäivät, vuosipäivät\nja muut toistuvat päivät.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää valmistelua',
      one: '$count päivä valmistelua',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tointa',
      one: '$count toimi',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Uusi jatkotoimi';

  @override
  String get description => 'Kuvaus';

  @override
  String get eventPostActionHint => 'esim. Lähetä kiitoskortti';

  @override
  String get eventDeadlineHours => 'Määräaika (tuntia)';

  @override
  String get enterNumberAboveZero => 'Anna nollaa suurempi luku';

  @override
  String get eventActionType => 'Toimen tyyppi';

  @override
  String get add => 'Lisää';

  @override
  String get eventDelete => 'Poista tapahtuma';

  @override
  String deleteConfirmBody(Object name) {
    return 'Poistetaanko \"$name\"? Toimintoa ei voi kumota.';
  }

  @override
  String get remove => 'Poista';

  @override
  String get deleteError => 'Poisto epäonnistui. Yritä uudelleen.';

  @override
  String get eventEdit => 'Muokkaa tapahtumaa';

  @override
  String get name => 'Nimi';

  @override
  String get eventNameHint => 'esim. Vuosikokous';

  @override
  String get requiredField => 'Pakollinen';

  @override
  String get eventDate => 'Päivämäärä';

  @override
  String get eventAnnual => 'Joka vuosi';

  @override
  String get eventOneOff => 'Vain kerran';

  @override
  String get eventsSearchNow => 'Hae tapahtumia nyt';

  @override
  String eventsSearchDone(int count) {
    return 'Löydetyt ehdotetut tapahtumat: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Lisää ensin tavoite, jotta voit hakea siihen liittyviä tapahtumia.';

  @override
  String get eventsSearchLimit =>
      'Tapahtumahakujen raja on täynnä. Yritä myöhemmin uudelleen.';

  @override
  String get settingsEventLocation => 'Tapahtumien sijainti';

  @override
  String get settingsCity => 'Kaupunki';

  @override
  String get settingsCityHint => 'esim. Helsinki';

  @override
  String get settingsOnlineOnly => 'Vain verkkotapahtumat';

  @override
  String get eventsSearchError =>
      'Tapahtumien haku epäonnistui. Yritä uudelleen.';

  @override
  String get eventsSuggested => 'Ehdotetut';

  @override
  String get eventsSuggestedAdd => 'Lisää';

  @override
  String get eventsSuggestedAdded => 'Tapahtuma lisätty tapahtumiisi';

  @override
  String get eventsSuggestedAddError => 'Tapahtumaa ei voitu lisätä.';

  @override
  String get eventsSuggestedOpenLink => 'Avaa linkki';

  @override
  String get eventsSuggestedOpenError => 'Linkkiä ei voitu avata.';

  @override
  String get eventSlot => 'Vuorokaudenaika';

  @override
  String get eventSlotHelper => 'Varaa tämän osan päivästä suunnitelmassa.';

  @override
  String get eventNoSlot => 'Ei vuorokaudenaikaa';

  @override
  String get duration => 'Kesto';

  @override
  String get eventDurationHelper =>
      'Aika varataan päivän suunnitelmaan. Ilman kestoa: sinä löydät ajan.';

  @override
  String get noDuration => 'Ei kestoa';

  @override
  String get eventDurationCustom => 'Muu…';

  @override
  String get durationHoursLabel => 'Tunnit';

  @override
  String get durationMinutesLabel => 'Minuutit';

  @override
  String get eventDurationInvalid => 'Anna kesto väliltä 1 min – 24 h';

  @override
  String get eventPrepDaysLabel => 'Valmistelupäivät';

  @override
  String get enterNumberAtLeastZero => 'Anna luku ≥ 0';

  @override
  String get moreOptions => 'Lisää vaihtoehtoja';

  @override
  String get goalColor => 'Tavoitteen väri';

  @override
  String get eventMinActivation => 'Vähimmäisaktivointitaso';

  @override
  String get eventNoMinimum => 'Ei vähimmäistasoa';

  @override
  String get notes => 'Muistiinpanot';

  @override
  String get eventPostActions => 'Jatkotoimet';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h jälkeen';
  }

  @override
  String get eventDeletePostAction => 'Poista jatkotoimi';

  @override
  String get eventAddPostAction => 'Lisää jatkotoimi';

  @override
  String get upcomingLoadError =>
      'Tulevien kuukausien lataus epäonnistui. Yritä uudelleen.';

  @override
  String get upcomingTitle => 'Tulevat kuukaudet';

  @override
  String get upcomingLegendEvent => 'Tapahtuma';

  @override
  String get upcomingLegendPlan => 'Tallennettu suunnitelma';

  @override
  String get upcomingLegendFinish => 'Mittari valmis';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Toistot valmiina: $date';
  }

  @override
  String get upcomingNoEvents => 'Ei tapahtumia tässä kuussa';

  @override
  String get builderNoneFound =>
      'En löytänyt tekstistä tavoitteita. Kerro kustakin hieman enemmän.';

  @override
  String get builderIntro =>
      'Kirjoita tavoitteesi miten haluat: yksi riviä kohden tai kaikki yhdessä. Tekoäly luo jokaisen mittareineen.';

  @override
  String get builderHint =>
      'Laihdu 5 kg ennen kesää\nLue 12 kirjaa tänä vuonna\nOpi uimaan vapaauintia';

  @override
  String get builderCreating => 'Luodaan…';

  @override
  String get builderCreate => 'Luo tavoitteet';

  @override
  String get builderReviewIntro =>
      'Poista ne, joita et halua. Voit muokata jokaista myöhemmin.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Luo $count tavoitetta',
      one: 'Luo $count tavoite',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Kirjoita uudelleen';

  @override
  String get builderRemove => 'Poista tavoite';

  @override
  String untilDate(Object date) {
    return '$date asti';
  }

  @override
  String get stepByStep => 'Vaihe vaiheelta';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Määräaika ohi — \"$name\": vielä $amount tarvitaan.';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return '\"$name\": tarvitset $amount/pv ehtiäksesi ajoissa.';
  }

  @override
  String get reloadError => 'Uudelleenlataus epäonnistui. Yritä uudelleen.';

  @override
  String get valueLogged => 'Arvo kirjattu';

  @override
  String get invalidNumber => 'Virheellinen luku';

  @override
  String get indicatorUpdated => 'Mittari päivitetty';

  @override
  String get objectiveDelete => 'Poista tavoite';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Poistetaanko \"$name\", sen mittarit ja koko historia?';
  }

  @override
  String get objectiveEdit => 'Muokkaa tavoitetta';

  @override
  String get logProgress => 'Kirjaa edistyminen';

  @override
  String get value => 'Arvo';

  @override
  String get enterValue => 'Anna arvo';

  @override
  String get noteOptional => 'Huomautus (valinnainen)';

  @override
  String get indicators => 'Mittarit';

  @override
  String stepNumber(Object number) {
    return 'Vaihe $number';
  }

  @override
  String get currentLabel => 'Nyt:';

  @override
  String get history => 'Historia';

  @override
  String get noEntriesYet => 'Ei vielä merkintöjä';

  @override
  String get currentValue => 'Nykyinen arvo';

  @override
  String afterStep(Object name) {
    return 'Jälkeen: $name';
  }

  @override
  String get completed => 'Valmis';

  @override
  String get currentStep => 'Nykyinen vaihe';

  @override
  String otherwiseDelays(Object name) {
    return 'Muuten \"$name\" viivästyy.';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'Mittarin määräaika ei voi olla tavoitteen määräajan jälkeen';

  @override
  String get addAtLeastOneIndicator =>
      'Lisää vähintään yksi mittari tallentaaksesi tavoitteen';

  @override
  String get duplicateIndicatorNames => 'Joillakin mittareilla on sama nimi';

  @override
  String get fillBeforeGenerating =>
      'Täytä nimi, yksikkö ja tavoitearvo ennen luomista.';

  @override
  String get goalMustBeNumber => 'Tavoitearvon on oltava kelvollinen luku.';

  @override
  String get replaceIndicatorsTitle => 'Korvataanko mittarit?';

  @override
  String get replaceIndicatorsBody =>
      'Nykyiset mittarit korvataan tekoälyn ehdottamilla.';

  @override
  String get replace => 'Korvaa';

  @override
  String get theGoal => 'Tavoite';

  @override
  String get objectiveNameHint => 'Vatsalihakset, 50 000 €, Kumppani…';

  @override
  String get objectiveDescriptionHint =>
      'Mitä tämä tavoite muuttaa elämässäsi?';

  @override
  String get unit => 'Yksikkö';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Tavoitearvo';

  @override
  String get mustBeAboveZero => 'On oltava suurempi kuin 0';

  @override
  String get deadline => 'Määräaika';

  @override
  String get initialValue => 'Alkuarvo';

  @override
  String get initialValueHint => 'Valinnainen — kirjaa lähtötaso nyt.';

  @override
  String get ai => 'Tekoäly';

  @override
  String get indicatorsHint =>
      'Toimet, jotka tekevät tavoitteen saavuttamisesta väistämätöntä.';

  @override
  String get noIndicatorsWarning =>
      'Ei mittareita — suunnitelma ei tiedä, mitä aikatauluttaa.';

  @override
  String get stepByStepHint =>
      'Yksi kerrallaan tässä järjestyksessä: seuraava alkaa, kun edellinen päättyy.';

  @override
  String get saveChanges => 'Tallenna muutokset';

  @override
  String get createGoal => 'Luo tavoite';

  @override
  String indicatorNumber(Object number) {
    return 'Mittari $number';
  }

  @override
  String get moveStepUp => 'Siirrä vaihe ylös';

  @override
  String get moveStepDown => 'Siirrä vaihe alas';

  @override
  String get deleteIndicator => 'Poista mittari';

  @override
  String get indicatorNameHint => '10 000 shakkitehtävää';

  @override
  String get actionDescription => 'Toimen kuvaus';

  @override
  String get actionDescriptionHint => 'Ratkaise taktiikkatehtäviä Lichessissä';

  @override
  String get indicatorUnitHint => 'tehtävää, kirjaa…';

  @override
  String get total => 'Yhteensä';

  @override
  String get invalid => 'Virheellinen';

  @override
  String get current => 'Nykyinen';

  @override
  String get minutesPerUnit => 'Minuuttia yksikköä kohden';

  @override
  String get minutesPerUnitHint => 'esim. 3 min tehtävää kohden';

  @override
  String get indicatorDeadline => 'Mittarin määräaika';

  @override
  String get oncePerDay => 'Kerran päivässä';

  @override
  String get oncePerDayHint =>
      'Enintään yksi toisto päivässä, päivittäisiin tapoihin kuten 2 l veden juomiseen';

  @override
  String get onboardingSkip => 'Ohita';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get onboardingWelcomeTitle => 'Tervetuloa Calendaria Duastellaan';

  @override
  String get settingsShowIntro => 'Näytä esittely';

  @override
  String get accountTitle => 'Tili';

  @override
  String get accountSignedOut =>
      'Vapaaehtoinen. Tarvitaan Premiumiin, jotta se toimii kaikilla laitteillasi.';

  @override
  String get accountSignIn => 'Kirjaudu';

  @override
  String get accountSignOut => 'Kirjaudu ulos';

  @override
  String get accountDelete => 'Poista tili';

  @override
  String get accountDeleteConfirm =>
      'Poistetaanko tilisi? Voimassa oleva Premium-tilaus perutaan ja tilisi poistetaan palvelimelta. Suunnitelmasi jäävät tälle laitteelle.';

  @override
  String get accountDeleted => 'Tili poistettu.';

  @override
  String get accountDeleteError =>
      'Tilin poistaminen epäonnistui. Yritä uudelleen.';

  @override
  String accountSignedInAs(Object email) {
    return 'Kirjautunut: $email';
  }

  @override
  String get signInIntro =>
      'Kirjaudu sähköpostilla ja salasanalla. Uusi täällä? Valitse vähintään 8 merkin salasana ja luo tili.';

  @override
  String get signInEmail => 'Sähköposti';

  @override
  String get signInSendCode => 'Lähetä koodi';

  @override
  String signInCodeSent(Object email) {
    return 'Lähetimme 6-numeroisen koodin osoitteeseen $email. Kirjoita se alle.';
  }

  @override
  String get signInCode => '6-numeroinen koodi';

  @override
  String get signInResend => 'Lähetä uusi koodi';

  @override
  String get signInChangeEmail => 'Käytä toista sähköpostia';

  @override
  String get signInErrorEmail => 'Anna kelvollinen sähköpostiosoite.';

  @override
  String get signInErrorCode => 'Koodi on väärä tai vanhentunut.';

  @override
  String get signInErrorTooSoon =>
      'Odota minuutti ennen kuin pyydät uuden koodin.';

  @override
  String get signInErrorTooMany =>
      'Liian monta yritystä. Pyydä uusi koodi myöhemmin.';

  @override
  String get signInErrorUnavailable =>
      'Kirjautuminen ei ole nyt käytettävissä. Yritä myöhemmin.';

  @override
  String get signInErrorNetwork =>
      'Palvelimeen ei saatu yhteyttä. Tarkista yhteytesi.';

  @override
  String get signInPassword => 'Salasana';

  @override
  String get signInCreateAccount => 'Luo tili';

  @override
  String get signInUseCode => 'Lähetä minulle mieluummin koodi sähköpostiin';

  @override
  String get signInErrorPassword => 'Väärä sähköposti tai salasana.';

  @override
  String get signInErrorPasswordLength =>
      'Salasanassa on oltava vähintään 8 merkkiä.';

  @override
  String get signInErrorExists =>
      'Tällä sähköpostilla on jo tili. Kirjaudu sen salasanalla.';

  @override
  String get premiumSignInNeeded =>
      'Kirjaudu käyttääksesi Premiumia: se pysyy tililläsi kaikilla laitteillasi.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella järjestää päiväsi tavoitteidesi, päivämääriesi, rutiinisi ja energiasi pohjalta. Se käyttää tekoälyä suunnitelmiesi tekemiseen.';

  @override
  String get howtoWelcomeText =>
      'Näin sitä käytetään, kolmessa nopeassa vaiheessa: kirjoita tavoitteesi, lisää kiinteä viikkosi ja vuoden tapahtumat. Sen jälkeen sovellus suunnittelee jokaisen päiväsi.';

  @override
  String get howtoObjectivesTitle => '1. Kirjoita tavoitteesi';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Kohdassa ”$tab” kirjoitat, mitä haluat saavuttaa ja mihin mennessä, esimerkiksi ”lue 12 kirjaa joulukuuhun mennessä”. Sovellus laskee, paljonko tehdä joka päivä.';
  }

  @override
  String get howtoWeekTitle => '2. Lisää kiinteä viikkosi';

  @override
  String howtoWeekText(Object tab) {
    return 'Kohdassa ”$tab” lisäät kiinteän viikkosi: työ, tunnit, sali, perhe… Jokainen päiväsuunnitelma noudattaa niitä aikoja.';
  }

  @override
  String get howtoEventsTitle => '3. Lisää vuoden tapahtumat';

  @override
  String howtoEventsText(Object tab) {
    return 'Kohdassa ”$tab” lisäät syntymäpäivät, kokeet tai uusimiset. Sovellus valmistaa sinut etukäteen ja muistuttaa siitä, mitä tulee jälkeenpäin.';
  }

  @override
  String get howtoTodayTitle => 'Suunnitelmasi joka päivä';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Kohdassa ”$tab” saat päivän suunnitelman: napauta ”$button”, kuittaa jokainen lohko tehdyksi ja muokkaa sitä, kun suunnitelmat muuttuvat.';
  }

  @override
  String get howtoNotifTitle => 'Muistutukset';

  @override
  String get howtoNotifText =>
      'Salli ilmoitukset, niin sovellus kertoo, kun suunnitelmasi jokainen jakso alkaa.';

  @override
  String get howtoNotifAllow => 'Salli ilmoitukset';

  @override
  String get howtoNotifAllowed => 'Ilmoitukset sallittu.';

  @override
  String get howtoNotifLater =>
      'Voit ottaa muistutukset käyttöön myöhemmin asetuksista.';

  @override
  String get howtoAccountTitle => 'Tilisi (vapaaehtoinen)';

  @override
  String get howtoAccountText =>
      'Voit käyttää sovellusta ilman tiliä. Premiumia varten (tekoälysuunnitelmat ja oikeat tapahtumat tavoitteillesi) luo ilmainen tili Googlella tai sähköpostillasi.';

  @override
  String get howtoStartSetup => 'Aloita käyttöönotto';

  @override
  String guideStepOf(int n, int total) {
    return 'Vaihe $n/$total';
  }

  @override
  String get guideObjectivesTitle => 'Kirjoita tavoitteesi tähän';

  @override
  String get guideObjectivesText =>
      'Napauta ylhäältä + ja kirjoita, mitä haluat saavuttaa ja mihin mennessä.';

  @override
  String get guideEventsTitle => 'Lisää vuoden tapahtumat tähän';

  @override
  String get guideEventsText =>
      'Napauta ylhäältä + ja lisää syntymäpäivät, kokeet tai uusimiset.';

  @override
  String get guideTodayStepTitle => 'Luo päiväsi';

  @override
  String guideTodayStepText(String button) {
    return 'Napauta ”$button”, niin sovellus tekee tämän päivän suunnitelman kaikesta, mitä olet asettanut.';
  }

  @override
  String get guideTodayTitle => 'Kaikki valmista!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Tämä on ”$tab”: napauta ”$button”, niin saat tämän päivän suunnitelman. Saat muistutuksen, kun jokin alkaa.';
  }

  @override
  String get guideWaiting => 'Lisää ainakin yksi jatkaaksesi.';

  @override
  String get guideSkipStep => 'Ohita';

  @override
  String get guideDone => 'Valmis';

  @override
  String get guideExit => 'Sulje opas';

  @override
  String get settingsWakeTime => 'Heräämisaika';

  @override
  String get settingsBedTime => 'Nukkumaanmenoaika';

  @override
  String get settingsPlanFrom => 'Suunnittele alkaen';

  @override
  String get settingsPlanUntil => 'Suunnittele asti';

  @override
  String get settingsWindowOutsideDay =>
      'Suunniteltavien tuntien on oltava heräämis- ja nukkumaanmenoajan välillä.';

  @override
  String get guideObjectivesWaiting =>
      'Lisää tavoite, jolla on määräaika ja mittari, jatkaaksesi.';

  @override
  String get settingsNotifications => 'Muistutukset';

  @override
  String get settingsNotificationsHint =>
      'Ilmoitus, kun suunnitelmasi jokin lohko alkaa.';

  @override
  String get settingsCalendarSync => 'Kalenterien synkronointi';

  @override
  String get settingsCalendarSyncHint =>
      'Oletuksena pois päältä. Käyttää tämän puhelimen Google-, Apple- tai Outlook-kalentereita.';

  @override
  String get settingsCalendarRead => 'Lue kalenterini';

  @override
  String get settingsCalendarReadHint =>
      'Suunnitelmasi ei koskaan mene päällekkäin tapaamistesi kanssa.';

  @override
  String get settingsCalendarWrite =>
      'Kirjoita suunnitelma DuaStella-kalenteriin';

  @override
  String get settingsCalendarCleanupTitle =>
      'Poistetaanko DuaStella-kalenteri?';

  @override
  String get settingsCalendarCleanupBody =>
      'Suunnitelmaa ei enää kirjoiteta siihen. Poistetaanko DuaStella-kalenteri ja sen tapahtumat tästä puhelimesta? Muita kalentereitasi ei muuteta.';

  @override
  String get settingsCalendarCleanupKeep => 'Säilytä';

  @override
  String get settingsCalendarWriteHint =>
      'Muita kalentereitasi ei koskaan muuteta.';

  @override
  String get settingsCalendarPick => 'Tarkistettavat kalenterit';

  @override
  String get settingsCalendarNoAccess =>
      'Ei pääsyä kalentereihisi. Napauta salliaksesi.';

  @override
  String get todayExternalEventLabel => 'Kalenteritapahtuma';

  @override
  String get blockEventLabel => 'Tapahtuma';

  @override
  String get todayExternalEventBusy => 'Varattu';

  @override
  String get settingsCoachMode => 'Lempeä valmentaja';

  @override
  String get settingsCoachModeHint =>
      'Kun aloittaminen on vaikeaa: muistutus 5 minuuttia ennen jokaista lohkoa ja ”Vieläkö sen parissa?” sen päättyessä.';

  @override
  String get syncKeyTitle => 'Synkronoinnin salaus';

  @override
  String get syncKeySignedOut =>
      'Kirjaudu sisään ottaaksesi käyttöön päästä päähän salatun synkronoinnin laitteidesi välillä.';

  @override
  String get syncKeyNone =>
      'Tietosi salataan tällä laitteella ennen synkronointia avaimella, joka on vain laitteillasi. Luo avain ensimmäisellä laitteellasi ja syötä sama avain muilla.';

  @override
  String get syncKeyCreate => 'Luo avain';

  @override
  String get syncKeyEnter => 'Minulla on jo avain';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Avain asetettu tälle laitteelle · sormenjälki $fingerprint. Jokainen laite, jolla on sama avain, näyttää saman sormenjäljen.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Tämä laite ei voinut tallentaa avainta turvallisesti. Syötä se uudelleen, kun olet käynnistänyt sovelluksen uudelleen.';

  @override
  String get syncKeyOffline =>
      'Offline-tila. Avain pysyy tallennettuna tälle laitteelle ja otetaan käyttöön, kun olet taas verkossa.';

  @override
  String get syncKeyRemove => 'Poista avain tältä laitteelta';

  @override
  String get syncKeyRemoveConfirm =>
      'Synkronointi pysähtyy tällä laitteella, kunnes syötät avaimen uudelleen. Tietojasi täällä ei poisteta.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Tämä on palautuskoodisi. Kirjoita se muistiin tai tallenna se salasanojen hallintaan: tarvitset sitä muilla laitteillasi, eikä kukaan, emme mekään, voi palauttaa sitä. Voit korvata sen omalla vähintään $count merkin salalauseella.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Syötä palautuskoodi tai salalause, jonka loit ensimmäisellä laitteellasi.';

  @override
  String get syncKeyField => 'Palautuskoodi tai salalause';

  @override
  String get syncKeyCopy => 'Kopioi';

  @override
  String get syncKeyCopied => 'Kopioitu';

  @override
  String get syncKeySavedCheck => 'Olen tallentanut sen turvalliseen paikkaan';

  @override
  String syncKeyTooShort(Object count) {
    return 'Käytä vähintään $count merkkiä.';
  }

  @override
  String get syncKeyDeriving => 'Luodaan avainta…';

  @override
  String get syncKeyError => 'Avaimen luominen epäonnistui. Yritä uudelleen.';

  @override
  String get syncTitle => 'Synkronointi';

  @override
  String get syncSwitchHint =>
      'Salaa suunnitelmasi, tavoitteesi, tapahtumasi ja asetuksesi tällä laitteella ja synkronoi ne muiden laitteidesi kanssa.';

  @override
  String get syncNever => 'Ei vielä synkronoitu';

  @override
  String syncLastSync(Object time) {
    return 'Viimeksi synkronoitu: $time';
  }

  @override
  String get syncSyncing => 'Synkronoidaan…';

  @override
  String get syncNow => 'Synkronoi nyt';

  @override
  String syncPending(Object count) {
    return 'Lähetystä odottavat muutokset: $count';
  }

  @override
  String get syncSignedOut =>
      'Kirjaudu sisään synkronoidaksesi laitteidesi välillä.';

  @override
  String get syncNeedsKey => 'Aloita määrittämällä synkronointiavain alla.';

  @override
  String get syncOffline =>
      'Offline-tilassa. Muutoksesi on tallennettu tälle laitteelle, ja ne lähetetään, kun olet taas verkossa.';

  @override
  String syncWrongKey(Object count) {
    return 'Toiselta laitteelta tulleet muutokset, joita ei voitu purkaa: $count. Tarkista, että kaikki laitteet näyttävät saman avaimen sormenjäljen.';
  }

  @override
  String get syncStorageFull => 'Tilisi synkronointitila on täynnä.';

  @override
  String get syncServerError =>
      'Synkronointi epäonnistui. Sitä yritetään pian uudelleen.';

  @override
  String get privacyHeadline => 'Tietosi ovat sinun';

  @override
  String get privacyOfflineTitle => 'Toimii ilman verkkoa';

  @override
  String get privacyOfflineText =>
      'Koko sovellus toimii laitteellasi. Suunnittele päiväsi, muokkaa tavoitteita ja saa muistutuksia ilman yhteyttä; muutokset synkronoidaan, kun olet taas verkossa.';

  @override
  String get privacySyncTitle => 'Synkronoi yksityisesti';

  @override
  String get privacySyncText =>
      'Puhelimesi, tietokoneesi ja selaimesi jakavat samat suunnitelmat päästä päähän salattuina avaimella, joka on vain laitteillasi. Palvelimemme tallentaa tietoja, joita se ei pysty lukemaan.';

  @override
  String get privacyKeyTitle =>
      'Tekoälyavaimesi ei koskaan poistu laitteeltasi';

  @override
  String get privacyKeyText =>
      'Käytä omaa tekoälyavaintasi: se pysyy laitteesi suojatussa tallennustilassa ja menee vain tekoälypalvelullesi, ei koskaan palvelimellemme eikä synkronointiin.';

  @override
  String get signInTitle => 'Kirjaudu tai luo tili';

  @override
  String get signInAccountIntro =>
      'Tilin luominen ja kirjautuminen on sama vaihe: ensimmäisellä kerralla tilisi luodaan. Suunnitelmasi pysyvät tässä puhelimessa.';

  @override
  String get signInWithGoogle => 'Jatka Googlella';

  @override
  String get signInOr => 'tai';

  @override
  String get signInWithEmail => 'Jatka sähköpostilla';

  @override
  String get notifChannelName => 'Suunnitelman muistutukset';

  @override
  String get notifChannelDescription =>
      'Ilmoitus, kun päiväsuunnitelmasi jokin lohko alkaa.';

  @override
  String get notifDefaultTitle => 'Seuraavan lohkon aika';

  @override
  String notifBody(Object start, Object end) {
    return 'Nyt: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Alkaa 5 min päästä: $task';
  }

  @override
  String get notifStillOnItTitle => 'Vieläkö työn alla?';

  @override
  String get notifActionDone => 'Valmis';

  @override
  String get notifActionMoveLater => 'Siirrä myöhemmäksi';

  @override
  String get progressAndDate => 'Edistyminen ja päivämäärä';

  @override
  String get planLoadError =>
      'Suunnitelman lataus epäonnistui. Yritä uudelleen.';

  @override
  String get pickDay => 'Valitse päivä';

  @override
  String get blockStateSaveError =>
      'Lohkon tilan tallennus epäonnistui. Yritä uudelleen.';

  @override
  String get indicatorProgressSaveError =>
      'Mittarin edistymisen tallennus epäonnistui. Yritä uudelleen.';

  @override
  String get dataLoadError => 'Tietojen lataus epäonnistui. Yritä uudelleen.';

  @override
  String get generatePlanToday => 'Luo tämän päivän suunnitelma';

  @override
  String generatePlanForDate(Object date) {
    return 'Luo suunnitelma: $date';
  }

  @override
  String get activationLevel => 'Aktivointitaso';

  @override
  String get noWeekTemplate => 'Ei viikkopohjaa';

  @override
  String get restrictionsToday => 'Tämän päivän rajoitukset (valinnainen)';

  @override
  String restrictionsForDate(Object date) {
    return 'Rajoitukset: $date (valinnainen)';
  }

  @override
  String get restrictionsHint =>
      'Esim.: Ei kokouksia ennen klo 10… (tekoäly lukee)';

  @override
  String get generatePlan => 'Luo suunnitelma';

  @override
  String get startOverTitle => 'Aloitetaanko alusta?';

  @override
  String get startOverBody => 'Nykyinen suunnitelma korvataan.';

  @override
  String get previousDay => 'Edellinen päivä';

  @override
  String get nextDay => 'Seuraava päivä';

  @override
  String get noPlanToday => 'Ei suunnitelmaa tälle päivälle';

  @override
  String noPlanForDate(Object date) {
    return 'Ei suunnitelmaa: $date';
  }

  @override
  String get noPlanHint =>
      'Luo henkilökohtainen suunnitelma\naloittaaksesi päiväsi.';

  @override
  String get generating => 'Luodaan…';

  @override
  String get generateMyPlanToday => 'Luo suunnitelmani tälle päivälle';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Luo suunnitelmani: $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Suunnitelmaa jäljellä $time';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done/$total lohkoa',
      one: '$done/$total lohko',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Ei mahdu tänään';

  @override
  String get addError => 'Lisäys epäonnistui. Yritä uudelleen.';

  @override
  String get onlyTodayBlocks => 'Voit merkitä vain tämän päivän lohkoja.';

  @override
  String get howThisScheduleWasMade => 'Miten tämä aikataulu tehtiin';

  @override
  String get adjusting => 'Säädetään…';

  @override
  String get adjustPlan => 'Säädä suunnitelmaa';

  @override
  String get adjustHint =>
      'Esim.: Siirrä liikunta iltapäivään, lisää päiväunet…';

  @override
  String get applyAdjustment => 'Käytä säätöä';

  @override
  String get startOver => 'Aloita alusta';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Lohko meni kiinteän menon (\"$description\", $time) päälle ja poistettiin.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Tekoäly siirsi, lyhensi tai poisti kiinteän menon (\"$description\", $time); se palautettiin automaattisesti.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Aikataulusi on täynnä tänään: etsi aika kohteelle \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lohkoa, jotka eivät olleet mittareitasi, poistettiin.',
      one: '$count lohko, joka ei ollut mittarisi, poistettiin.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Palvelulle $provider ei ole asetettu API-avainta. Lisää se Asetuksissa luodaksesi suunnitelmia tekoälyllä.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'Tekoäly palautti vastauksen odottamattomassa muodossa. Yritä uudelleen.';

  @override
  String errorAiService(Object code) {
    return 'Tekoälypalvelu palautti virheen (koodi $code). Yritä uudelleen muutaman minuutin kuluttua.';
  }

  @override
  String get errorAiUnreadable =>
      'Tekoäly palautti vastauksen, jota ei voitu ymmärtää. Yritä uudelleen.';

  @override
  String get errorAiTimeout =>
      'Tekoälypyyntö kesti liian kauan. Yritä uudelleen.';

  @override
  String get errorAiConnection =>
      'Yhteys tekoälypalveluun epäonnistui. Tarkista internetyhteytesi ja yritä uudelleen.';

  @override
  String get errorUnexpected => 'Tapahtui odottamaton virhe. Yritä uudelleen.';

  @override
  String warnActivationRaised(Object level) {
    return 'Aktivointitaso nostettiin tasolle \"$level\" tulevan tapahtuman vuoksi.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Mittarit tarvitsevat tänään $needed min, mutta käytettävissä on vain $available min; $missing min puuttuu.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Kontekstinvaihdot: $count (enint. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Aktiivinen aika ($active min) alle minimin ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Aktiivinen aika ($active min) yli maksimin ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Aikataulu tehty sovelluksessa ilman tekoälyä: ensin kiinteät menot ja tapahtumat; sitten jokainen tavoite yhtenä yhtenäisenä lohkona, eniten jäljessä oleva ensin';

  @override
  String localPlanPeak(Object time) {
    return ', ajatustyö energiahuippuusi ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' ja liikunta energianotkahdukseesi ($time)';
  }

  @override
  String get templateAiButton => 'Kirjoita aikatauluni';

  @override
  String get templateAiTitle => 'Kuvaile kiinteä aikataulusi';

  @override
  String get templateAiHint =>
      'Esim.: Työ 8:00–17:00 maanantaista perjantaihin, kuntosali tiistaina ja torstaina 19:00–20:30';

  @override
  String get templateAiCreate => 'Luo lohkot';

  @override
  String templateAiAdded(int count) {
    return 'Lisätyt lohkot: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Ei lisätty päällekkäisyyden vuoksi: $count';
  }

  @override
  String get templateAiNone =>
      'Aikataulua ei löytynyt. Kokeile päivillä ja kellonajoilla.';

  @override
  String get templateAiOrImage =>
      'Tai lisää valokuva tai kuvakaappaus aikataulustasi.';

  @override
  String get templateAiGallery => 'Galleria';

  @override
  String get templateAiCamera => 'Kamera';

  @override
  String get templateAiImageAdded => 'Kuva lisätty';

  @override
  String get templateAiImageRemove => 'Poista kuva';

  @override
  String get eventsSearchPremiumOnly =>
      'Tarvitset Premiumin käyttääksesi tätä toimintoa. Premium löytää lähelläsi oikeita tapahtumia, jotka liittyvät tavoitteisiisi.';

  @override
  String get eventsSearchSeePremium => 'Katso Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Tapahtumia tavoitteillesi';

  @override
  String get eventsPremiumTeaserText =>
      'Premiumilla saat tietää kaikista tavoitteisiisi liittyvistä oikeista tapahtumista (turnauksista, kielitandemeista, juoksutapahtumista…) läheltäsi tai verkosta, päivämäärineen ja linkkeineen, ja lisäät ne suunnitelmaasi yhdellä napautuksella.';

  @override
  String get aiChoiceTitle => 'Mitä tekoälyä haluat käyttää?';

  @override
  String get aiChoiceText =>
      'Voit vaihtaa sen milloin tahansa kohdassa Asetukset → Tekoäly.';

  @override
  String get aiModeDuaStella => 'DuaStellan tekoäly';

  @override
  String get aiModeDuaStellaText =>
      'Ei mitään määritettävää: tekoäly toimii palvelimellamme. Vaatii tilin ja Premiumin.';

  @override
  String get aiModeOwnKey => 'Oma avain';

  @override
  String get aiModeOwnKeyText =>
      'Liitä Anthropic- tai OpenAI-avaimesi. Maksat sen itse, ja se tallennetaan vain tähän puhelimeen.';

  @override
  String get aiModeLater => 'Myöhemmin';

  @override
  String get aiModeLaterText =>
      'Sovellus toimii ilman tekoälyä, sääntöjen mukaan tehdyillä suunnitelmilla. Voit vaihtaa sen kohdassa Asetukset → Tekoäly.';

  @override
  String get aiKeyCheck => 'Tarkista ja tallenna';

  @override
  String get aiKeyChecking => 'Tarkistetaan…';

  @override
  String get aiKeyValid => 'Avain toimii ja on tallennettu';

  @override
  String get aiKeyInvalid => 'Avain ei toimi. Tarkista se ja yritä uudelleen.';

  @override
  String get errorAiOff =>
      'Tekoälyä ei ole valittu. Valitse se kohdassa Asetukset → Tekoäly.';

  @override
  String get errorAiNeedsAccount =>
      'DuaStellan tekoäly vaatii tilin. Kirjaudu sisään asetuksista.';

  @override
  String get errorAiNeedsPremium =>
      'DuaStellan tekoäly kuuluu Premiumiin. Hanki Premium tai käytä omaa avaintasi kohdassa Asetukset → Tekoäly.';

  @override
  String get notNow => 'Ei nyt';

  @override
  String get planFree => 'Ilmainen';

  @override
  String get planFreeDetail =>
      'Tavoitteet, rutiinit, vuoden päivämäärät, päivän suunnitelmat ja muistutukset, ilmaiseksi ikuisesti. Suunnitelmat sääntöjen mukaan tai omalla avaimellasi.';

  @override
  String get onboardingAccountRequiredTitle => 'Tilisi';

  @override
  String get onboardingAccountRequiredText =>
      'DuaStellan tekoäly toimii palvelimemme kautta, joten se vaatii tilin. Kirjaudu Googlella tai sähköpostillasi.';

  @override
  String get onboardingPlansTitle => 'Valitse tilaus';

  @override
  String get onboardingFreeNeedsPremium =>
      'DuaStellan tekoäly vaatii Premiumin. Valitse toinen tekoälyvaihtoehto.';

  @override
  String get onboardingSignInTitle => 'Luo tilisi';

  @override
  String get onboardingSignInText =>
      'Kirjaudu sisään aloittaaksesi. Ensimmäinen tekoälyesimerkkisi on meidän piikkiimme.';

  @override
  String get demoTitle => 'Mikä on yksi tavoitteesi?';

  @override
  String get demoText =>
      'Mitä tahansa: iso, pieni tai vähän hölmö. Kirjoita se ja katso, miten DuaStella toteuttaisi sen.';

  @override
  String get demoHint => 'esim. Puhun italiaa ennen kesää';

  @override
  String get demoButton => 'Näytä';

  @override
  String get demoLoading => 'Suunnitellaan tavoitettasi…';

  @override
  String demoBy(String date) {
    return '$date mennessä';
  }

  @override
  String get demoMetricsTitle => 'Mitattavat teot';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min kukin';
  }

  @override
  String get demoStepsTitle => 'Vaiheet';

  @override
  String get demoSavedForLater =>
      'Kun asetat tavoitteesi, tämä on valmiina tallennettavaksi.';

  @override
  String get demoUsed => 'Olet jo käyttänyt ilmaisen esimerkkisi.';

  @override
  String get demoError =>
      'Esimerkkiä ei voitu luoda. Yritä uudelleen tai kirjoita tavoitteesi toisin.';

  @override
  String get demoSkip => 'Ohita';

  @override
  String get starterTitle => 'Aloita mallista';

  @override
  String get starterHint =>
      'Yksi napautus täyttää kaiken. Muuta mitä haluat ja tallenna.';

  @override
  String get starterHoursApplied => 'Täytetty. Tarkista ajat ja tallenna.';

  @override
  String get starterStudent => 'Opiskelija';

  @override
  String get starterOffice => 'Toimisto 9–17';

  @override
  String get starterShift => 'Vuorotyö (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Tunnit';

  @override
  String get starterBlockShift => 'Vuoro';

  @override
  String get starterObjLanguage => 'Opi kieli';

  @override
  String get starterObjRun => 'Juokse 10 km';

  @override
  String get starterObjExam => 'Läpäise koe';

  @override
  String get starterObjReading => 'Lue 6 kirjaa';

  @override
  String get starterMetricLessons => 'Kielitunnit';

  @override
  String get starterMetricRuns => 'Harjoituslenkit';

  @override
  String get starterMetricStudy => 'Opiskelukerrat';

  @override
  String get starterMetricReading => 'Lukukerrat';

  @override
  String get starterUnitLessons => 'tuntia';

  @override
  String get starterUnitRuns => 'lenkkiä';

  @override
  String get starterUnitSessions => 'kertaa';

  @override
  String get starterUnitBooks => 'kirjaa';

  @override
  String get guideFreeTimeTotal => 'viikossa tavoitteillesi';

  @override
  String get guideFitTitle => 'Mahtuvatko tavoitteesi?';

  @override
  String get guideFitFits =>
      'Mahtuvat. Suunnitelmasi jakavat työn vapaa-ajallesi.';

  @override
  String get guideFitTight =>
      'Tiukkaa. Onnistuu, mutta pienellä marginaalilla: jokainen menetetty päivä tuntuu.';

  @override
  String get guideFitNoFit =>
      'Näin ne eivät mahdu. Siirrä määräaikaa, laske tavoitetta tai poista yksi tavoite.';

  @override
  String get guideFitReview => 'Tarkista tavoitteet';

  @override
  String get guideContinueAnyway => 'Jatka silti';

  @override
  String get demoUnavailable =>
      'Tekoälyesimerkki ei ole nyt käytettävissä. Napauta Ohita jatkaaksesi: voit asettaa tavoitteesi myöhemmin.';

  @override
  String get demoBusy =>
      'Tekoäly on nyt varattu. Yritä uudelleen minuutin päästä tai napauta Ohita.';

  @override
  String get demoLoadingProfile =>
      'Kuvittelen jonkun, joka on jo saavuttanut sen…';

  @override
  String get demoLoadingActions =>
      'Muutan sen toistettaviksi ja mitattaviksi teoiksi…';

  @override
  String get demoLoadingSteps => 'Laitan vaiheet järjestykseen…';

  @override
  String get introHoursTitle => 'Milloin päiväsi alkaa ja päättyy?';

  @override
  String get introHoursText =>
      'Napauta ja aseta, milloin heräät ja milloin menet nukkumaan.';

  @override
  String get introHoursAwake => 'hereillä joka päivä';

  @override
  String get introHoursNote =>
      'Suunnitelmasi alkavat 30 minuuttia heräämisen jälkeen ja päättyvät 30 minuuttia ennen nukkumaanmenoa. Voit hienosäätää sitä Asetuksissa.';

  @override
  String get introHoursTooShort =>
      'Jätä heräämisen ja nukkumaanmenon väliin vähintään 2 tuntia.';

  @override
  String get introWeekTitle => 'Millainen on tavallinen viikkosi?';

  @override
  String introWeekText(String tab) {
    return 'Valitse se, joka muistuttaa omaasi eniten. Voit muuttaa jokaista lohkoa myöhemmin kohdassa ”$tab”.';
  }

  @override
  String get introWeekExisting =>
      'Sinulla on jo kiinteä viikko. Voit säätää sen lohkoja tässä tai myöhemmin.';

  @override
  String get introWeekAdjust => 'Säädä lohkoja';

  @override
  String introGoalNeeds(String goal, String time) {
    return '”$goal” vaatii noin $time viikossa.';
  }

  @override
  String get introGoalFits => 'Mahtuu, väljästi.';

  @override
  String get introGoalTight =>
      'Mahtuu, mutta niukasti: jokainen menetetty päivä tuntuu.';

  @override
  String get introGoalNoFit =>
      'Näin se ei mahdu. Tallentaessasi voit siirtää määräaikaa tai laskea tavoitetta.';

  @override
  String get aiRecommended => 'Suositeltu';

  @override
  String get recapTitle => 'Eilinen edistyksesi';

  @override
  String get recapIntro =>
      'Tämän teit eilen ja näin paljon lähemmäs se vei sinut:';

  @override
  String recapReps(String done, String progress) {
    return '$done eilen · nyt $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · tavoite $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent % lähempänä tavoitetta';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent % lähempänä tämän mittarin tavoitetta';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Tavoite · $goal: $before % → $now %';
  }

  @override
  String get recapContinue => 'Mennään';

  @override
  String get catchUpTitle => 'Kuittaa menneet';

  @override
  String get catchUpIntro =>
      'Miten nämä viime päivien lohkot menivät? Edistymisesi korjataan ennen kuin tämä päivä suunnitellaan.';

  @override
  String get catchUpDone => 'Tehty';

  @override
  String get catchUpPart => 'Osittain';

  @override
  String get catchUpSkipped => 'Ohitettu';

  @override
  String catchUpReps(String count) {
    return '$count toistoa suunniteltu';
  }

  @override
  String get catchUpRepsDone => 'Tehdyt toistot';

  @override
  String get catchUpContinue => 'Suunnittele tämä päivä';

  @override
  String get reviewChip => 'Mittarit tehty · miten meni?';

  @override
  String get reviewAchievedChip => 'Saavutettu';

  @override
  String get reviewMissedChip => 'Ei saavutettu';

  @override
  String get reviewTitle => 'Kaikki mittarit tehty 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Saavutitko tavoitteen ”$goal”?';
  }

  @override
  String get reviewYes => 'Kyllä, saavutin';

  @override
  String get reviewNo => 'En ihan';

  @override
  String get reviewWhatWrong => 'Mikä meni pieleen?';

  @override
  String get reviewWhatWrongHint =>
      'Esim. tein kaikki oppitunnit, mutta en vieläkään pysty keskustelemaan';

  @override
  String get reviewNewWithAi => 'Uusi tavoite tekoälyllä';

  @override
  String get reviewRetry => 'Yritän itse uudelleen';

  @override
  String get reviewJustSave => 'Tallenna vain';

  @override
  String get reviewCongrats => 'Onneksi olkoon! Tavoite saavutettu.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Tavoitteeni oli ”$goal”. Tein kaikki mittarit, mutta en saavuttanut sitä. Mikä meni pieleen: $note. Tee minulle uusi tavoite, joka korjaa sen.';
  }

  @override
  String get getsFasterWithPractice => 'Nopeutuu harjoituksen myötä';

  @override
  String get getsFasterWithPracticeHint =>
      'Jokainen toisto vie hieman vähemmän aikaa kuin edellinen (puoleen asti), joten päivään mahtuu enemmän';

  @override
  String get eventsLocationAsk =>
      'Mistä etsimme tapahtumia? Käytämme sitä vain tapahtumahakuun; voit muuttaa sen asetuksissa.';

  @override
  String get eventsUseMyLocation => 'Käytä sijaintiani';

  @override
  String get eventsLocationFailed => 'Sijaintia ei saatu. Kirjoita kaupunkisi.';

  @override
  String get eventsSearching =>
      'Etsitään verkosta tapahtumia tavoitteisiisi… tämä voi kestää minuutin.';

  @override
  String get settingsGroupDay => 'Päiväsi';

  @override
  String get settingsGroupNotifications => 'Ilmoitukset';

  @override
  String get settingsGroupCalendar => 'Kalenteri ja tapahtumat';

  @override
  String get settingsGroupAccount => 'Tili ja synkronointi';

  @override
  String get settingsGroupApp => 'Sovellus';

  @override
  String get eventFinderTitle => 'Etsi tapahtumia';

  @override
  String get eventFinderSearch => 'Hae';

  @override
  String get eventFinderAllGoals => 'Kaikki tavoitteet';

  @override
  String get eventFinderWhen => 'Milloin';

  @override
  String get eventFinderWhere => 'Missä';

  @override
  String get eventFinderAnyDay => 'Mikä tahansa päivä';

  @override
  String get eventFinderWeekdays => 'Viikonpäivät';

  @override
  String get eventFinderPeriod => 'Päivämäärät';

  @override
  String get eventFinderThisWeekend => 'Tämä viikonloppu';

  @override
  String get eventFinderNext2Weeks => 'Seuraavat 2 viikkoa';

  @override
  String get eventFinderThisMonth => 'Tämä kuukausi';

  @override
  String get eventFinderNext3Months => 'Seuraavat 3 kuukautta';

  @override
  String get eventFinderDistance => 'Etäisyys';

  @override
  String get eventFinderAnyDistance => 'Mikä tahansa etäisyys';

  @override
  String eventFinderKm(int km) {
    return '$km km';
  }

  @override
  String get eventFinderList => 'Luettelo';

  @override
  String get eventFinderMap => 'Kartta';

  @override
  String get eventFinderOnline => 'Verkossa';

  @override
  String get eventFinderEmpty =>
      'Valitse milloin, missä ja mitkä tavoitteet ja napauta Hae.';

  @override
  String get eventFinderNoMatch =>
      'Mikään tapahtuma ei vastaa näitä suodattimia.';

  @override
  String eventFinderAway(int km) {
    return '$km km päässä';
  }

  @override
  String get eventFinderApply => 'Käytä';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Verkossa tai ei kartalla: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Tälle tavoitteelle ei ole vielä tapahtumia. Napauta Hae löytääksesi.';

  @override
  String get eventFinderSeeAll => 'Näytä kaikki';

  @override
  String get generateMonth => 'Luo kuukausi';

  @override
  String generateMonthTitle(String month) {
    return 'Suunnittele $month';
  }

  @override
  String get generateMonthIntro =>
      'Jokainen päivä tästä päivästä kuun loppuun suunnitellaan kuin yksittäinen päivä: tuntisi, tarvittavat toistot, tapahtumat ja viikkopohjasi. Jokainen päivä ottaa huomioon edellisten päivien toistot.';

  @override
  String get generateMonthKeepExisting => 'Säilytä jo suunnitellut päivät';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Suunnitellaan päivää $done/$total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Suunniteltuja päiviä: $count';
  }

  @override
  String get generateMonthNothing =>
      'Kuukauden jokaisella päivällä oli jo suunnitelma.';

  @override
  String get settingsWhatsNew => 'Uutta';

  @override
  String get changelogLoadError =>
      'Uutuuksia ei voitu ladata. Yritä uudelleen.';

  @override
  String get changelogViewOnWebsite => 'Näytä verkkosivustolla';

  @override
  String get settingsFeedback => 'Lähetä palautetta / Ilmoita ongelmasta';

  @override
  String get feedbackTypeFeedback => 'Palaute';

  @override
  String get feedbackTypeProblem => 'Ongelma';

  @override
  String get feedbackMessage => 'Viesti';

  @override
  String get feedbackMessageRequired => 'Kirjoita viesti.';

  @override
  String get feedbackEmail => 'Sähköposti vastausta varten (valinnainen)';

  @override
  String get feedbackSend => 'Lähetä';

  @override
  String get feedbackSent => 'Kiitos! Viestisi lähetettiin.';

  @override
  String get feedbackSendError =>
      'Viestin lähettäminen epäonnistui. Yritä uudelleen.';

  @override
  String get feedbackAttachSettings =>
      'Liitä suunnitelmani asetukset (anonymisoituina)';

  @override
  String get feedbackAttachedPreview => 'Lähetetään viestisi mukana:';

  @override
  String get eventAiButton => 'Kirjoita tapahtumani';

  @override
  String get eventAiTitle => 'Kuvaile tapahtumasi';

  @override
  String get eventAiHint =>
      'Esim. kaupunkimaraton 15. maaliskuuta klo 9:00, tarvitsen kuukauden valmistautumiseen. Hammaslääkäri ensi perjantaina klo 17:00.';

  @override
  String get eventAiFilled => 'Täytetty. Tarkista ja tallenna.';

  @override
  String get eventAiNoDate =>
      'Täytetty, mutta päivämäärä puuttui: valitse se ja tallenna.';

  @override
  String get eventAiNone =>
      'Tapahtumaa ei löytynyt. Kokeile nimellä ja päivämäärällä.';

  @override
  String get eventAiManyTitle => 'Lisätäänkö nämä tapahtumat?';

  @override
  String eventAiAdded(int count) {
    return 'Tapahtumia lisätty: $count';
  }

  @override
  String get eventAiChooseDate => 'Valitse päivämäärä';

  @override
  String get eventAiManual => 'Täytä käsin';

  @override
  String get eventAiOneTitle => 'Lisätäänkö tämä tapahtuma?';

  @override
  String get eventAiEdit => 'Muokkaa';

  @override
  String get catchUpAllDone => 'Kaikki tehty';

  @override
  String get catchUpAllSkipped => 'Kaikki ohitettu';

  @override
  String get indicatorWhen => 'Milloin';

  @override
  String get indicatorWhenHint =>
      'Suunnitelma sijoittaa sen vain näille tunneille.';

  @override
  String get whenAnyTime => 'Milloin tahansa';

  @override
  String get whenMorning => 'Aamulla';

  @override
  String get whenAfternoon => 'Iltapäivällä';

  @override
  String get whenEvening => 'Illalla';

  @override
  String get whenCustom => 'Omat kellonajat';

  @override
  String get indicatorWhenTooShort =>
      'Nämä tunnit ovat lyhyempiä kuin yksi toisto.';

  @override
  String get indicatorPriority => 'Tärkeä tässä tavoitteessa';

  @override
  String get indicatorPriorityHint =>
      'Se tulee ennen tavoitteen muita mittareita ja käyttää ensin sen vapaan ajan. Muut tavoitteet eivät muutu.';

  @override
  String get settingsSameDay => 'Sama päivä joka päivä';

  @override
  String get settingsSameDayHint =>
      'Uudet suunnitelmat pitävät jokaisen mittarin samaan aikaan kuin viime samankaltaisena päivänä. Kun yksi valmistuu, toinen saman tavoitteen mittari tulee sen tilalle.';

  @override
  String get settingsTheme => 'Ulkoasu';

  @override
  String get settingsThemeDark => 'Tumma';

  @override
  String get settingsThemeLight => 'Vaalea';

  @override
  String get settingsContactHint =>
      'Eikö jokin toimi, tai onko sinulla idea? Luen jokaisen viestin.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Mieluummin sähköpostilla? Kirjoita osoitteeseen $email';
  }

  @override
  String get feedbackSendByEmail => 'Lähetä sähköpostilla';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Sähköpostisovellusta ei löytynyt. Osoite $email kopioitiin.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: palaute';

  @override
  String get goalTreeTitle => 'Tavoitepuu';

  @override
  String get goalTreeOpen => 'Näytä tavoitepuu';

  @override
  String get goalTreeOpenHint =>
      'Minne olet menossa ja mitä olet jo saavuttanut';

  @override
  String get goalTreeStart => 'Alku';

  @override
  String get goalTreeReached => 'Saavutettu';

  @override
  String get goalTreeHere => 'Olet tässä';

  @override
  String get goalTreeAhead => 'Tulossa';

  @override
  String get goalTreeLocked => 'Tulee nykyisen vaiheen jälkeen';

  @override
  String goalTreeIndicator(String name) {
    return 'Mittari: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done/$total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return '$left $unit jäljellä';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % matkasta';
  }

  @override
  String get goalTreeHint =>
      'Vedä liikkuaksesi, nipistä zoomataksesi. Napauta vaihetta nähdäksesi sen.';

  @override
  String get goalTreeRecenter => 'Siirry kohtaan, jossa olet';

  @override
  String get goalTreeShowAll => 'Näytä koko puu';

  @override
  String get goalTreeNoPath =>
      'Joillakin mittareilla ei ole vielä polkua, joten niiden haara näyttää vain mittarin.';

  @override
  String get goalTreeNoJoins =>
      'Mittarisi eivät vielä yhdisty, joten jokainen juuri johtaa suoraan tavoitteeseen.';

  @override
  String get goalTreeGenerate => 'Luo polku';

  @override
  String get goalTreeGenerated => 'Polku luotu';

  @override
  String get goalTreeRegenerate => 'Luo polku uudelleen';

  @override
  String get goalTreeFixHint => 'Sopiiko tämä osa sinulle?';

  @override
  String get goalTreeAlreadyDone => 'Jo tehty';

  @override
  String get goalTreeTooVague => 'Liian epämääräinen, jaa se';

  @override
  String get goalTreeNotForMe => 'Ei minulle, toinen tapa';

  @override
  String get goalTreeUpdated => 'Puu päivitetty';

  @override
  String get goalTreeRebuildTitle => 'Pilkotaanko tavoite uudelleen?';

  @override
  String get goalTreeRebuildBody =>
      'Tekoäly tekee puun uudelleen niin helposti kuin voi, ja sen osat korvaavat tavoitteen mittarit. Niihin kirjattu edistyminen katoaa.';

  @override
  String get planGoalsChanged =>
      'Tavoitteesi ovat muuttuneet suunnitelman tekemisen jälkeen, joten osa lohkoista kuuluu vaiheisiin, joita ei enää ole.';

  @override
  String get planGoalsChangedRemake => 'Tee tämän päivän suunnitelma uudelleen';

  @override
  String indicatorBy(String date) {
    return '$date mennessä';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % jäljessä';
  }
}
