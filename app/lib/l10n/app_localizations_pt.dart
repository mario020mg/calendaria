// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Algo correu mal. Tenta novamente.';

  @override
  String get offlineBadge =>
      'Offline · os teus dados estão guardados neste dispositivo';

  @override
  String get activationRecovery => 'Dia de recuperação';

  @override
  String get activationSoft => 'Ritmo suave';

  @override
  String get activationNormal => 'Dia normal';

  @override
  String get activationIntense => 'Dia intenso';

  @override
  String get activationSprint => 'Modo sprint';

  @override
  String get actionWork => 'Trabalho';

  @override
  String get actionMeeting => 'Reunião';

  @override
  String get actionExercise => 'Exercício';

  @override
  String get actionMeal => 'Refeição';

  @override
  String get actionLearning => 'Aprendizagem';

  @override
  String get actionAdmin => 'Administração';

  @override
  String get actionCreative => 'Criativo';

  @override
  String get actionRest => 'Descanso';

  @override
  String get actionFree => 'Livre';

  @override
  String get actionCommute => 'Deslocação';

  @override
  String get actionPersonal => 'Pessoal';

  @override
  String get slotMorning => 'Toda a manhã';

  @override
  String get slotAfternoon => 'Toda a tarde';

  @override
  String get slotEvening => 'Toda a noite';

  @override
  String get slotAllDay => 'Todo o dia';

  @override
  String get navToday => 'Hoje';

  @override
  String get navObjectives => 'Objetivos';

  @override
  String get navEvents => 'Eventos';

  @override
  String get navWeek => 'Semana';

  @override
  String get navSettings => 'Definições';

  @override
  String get discardChangesTitle => 'Descartar alterações?';

  @override
  String get discardChangesBody =>
      'As alterações não guardadas serão perdidas.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get discard => 'Descartar';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyModerate => 'Moderado';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get difficultyVeryHard => 'Muito difícil';

  @override
  String get difficultyUnreachable => 'Inalcançável';

  @override
  String get difficultyTitle => 'Dificuldade';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indicadores passaram o prazo sem terminar.',
      one: '$count indicador passou o prazo sem terminar.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'Não tens tempo livre antes de $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Até $date precisas de $pct% do teu tempo livre: não cabe.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Até $date vais usar $pct% do teu tempo livre.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos antes dos teus prazos',
      one: '$count evento antes dos teus prazos',
      zero: 'Sem eventos antes dos teus prazos',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos antes dos teus prazos ($time reservados)',
      one: '$count evento antes dos teus prazos ($time reservado)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Precisas de $time por dia';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Tens $time livres por dia depois do teu horário fixo';
  }

  @override
  String perDay(Object amount) {
    return '$amount/dia';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/dia²';
  }

  @override
  String get ofGoal => 'do objetivo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Velocidade de progresso: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Aceleração do progresso: $value';
  }

  @override
  String get requiredLabel => 'Necessário:';

  @override
  String get onTrack => 'No bom caminho';

  @override
  String get behind => 'Atrasado';

  @override
  String get breakdownTitle => 'Plano de hoje';

  @override
  String breakdownShort(Object time) {
    return 'Faltam $time · o mais urgente primeiro';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Precisas de $needed de $free livres';
  }

  @override
  String get breakdownStepTime => 'Tempo disponível';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: máx. $time ativo';
  }

  @override
  String get breakdownStepReps => 'Repetições de hoje';

  @override
  String get breakdownNothingDue => 'Nada para hoje';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (faltam $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Tempo necessário';

  @override
  String breakdownTotal(Object time) {
    return 'Total: $time';
  }

  @override
  String get breakdownStepEvents => 'Eventos';

  @override
  String get breakdownNoEvents => 'Nenhum hoje';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reservados';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: sem duração, tu encontras o tempo';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preparar $name (daqui a $count dias)',
      one: 'Preparar $name (daqui a $count dia)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Ações pendentes de $name';
  }

  @override
  String get breakdownStepFixed => 'Horário fixo';

  @override
  String get breakdownNoFixed => 'Sem horário fixo';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'terminava a $date';
  }

  @override
  String get breakdownDeadlineToday => 'termina hoje';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'até $date, $count dias',
      one: 'até $date, $count dia',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Livre para indicadores';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time eventos';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fixo';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'Não há tempo suficiente: faltam $time, o mais urgente vai primeiro';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Tudo cabe, sobram $time';
  }

  @override
  String get blockMarkDone => 'Marcar como feito';

  @override
  String get blockMoveLater => 'Mover para mais tarde';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Mover \"$label\" para mais tarde';
  }

  @override
  String get blockSkip => 'Saltar este bloco';

  @override
  String blockSkipRequest(Object label) {
    return 'Remover o bloco \"$label\" e preencher o espaço';
  }

  @override
  String get templatesLoadError =>
      'Não foi possível carregar os modelos de semana. Tenta novamente.';

  @override
  String get templatesTitle => 'Modelo de semana';

  @override
  String get templatesSubtitle => 'A tua semana de referência';

  @override
  String get templatesNew => 'Novo modelo de semana';

  @override
  String get templatesEmpty => 'Sem modelos de semana.';

  @override
  String get templatesEmptyHint =>
      'Marca os teus compromissos fixos; o plano diário nunca os sobrepõe.';

  @override
  String get objectivesLoadError =>
      'Não foi possível carregar os objetivos. Tenta novamente.';

  @override
  String get objectivesCreateWithAi => 'Criar com IA';

  @override
  String get objectivesNew => 'Novo objetivo';

  @override
  String get objectivesEmpty => 'Ainda sem objetivos.';

  @override
  String get objectivesEmptyHint => 'Define um objetivo mensurável com prazo.';

  @override
  String get objectivesWriteSeveralWithAi => 'Escrever vários com IA';

  @override
  String get planMonthly => 'Mensal';

  @override
  String get planMonthlyPrice => '4,99 € / mês';

  @override
  String get planMonthlyDetail => 'Cancela quando quiseres.';

  @override
  String get planYearly => 'Anual';

  @override
  String get planYearlyPrice => '39,99 € / ano';

  @override
  String get planYearlyDetail => 'Fica a 3,33 € por mês.';

  @override
  String get planYearlyBadge => 'Poupa 33%';

  @override
  String get planLifetime => 'Vitalício';

  @override
  String get planLifetimePrice => '99,99 € pagamento único';

  @override
  String get planLifetimeDetail => 'Um único pagamento, sem renovações.';

  @override
  String get premiumBenefit1 => 'Planos diários com IA ilimitados';

  @override
  String get premiumBenefit2 => 'Sugestões quando um objetivo se atrasa';

  @override
  String get premiumFreePromise =>
      'Todo o planeamento e os lembretes continuam gratuitos para sempre. O Premium cobre apenas a IA alojada da DuaStella.';

  @override
  String get premiumActivated => 'Premium ativado! Obrigado.';

  @override
  String get premiumNoPaymentYet =>
      'Ainda não encontrámos o pagamento. Se acabaste de pagar, espera uns segundos.';

  @override
  String get premiumCheckFailed =>
      'Não foi possível verificar a subscrição. Verifica a ligação.';

  @override
  String get premiumCompleteInBrowser =>
      'Conclui o pagamento no navegador e volta à app para o ativar.';

  @override
  String get premiumLinkCopied =>
      'Não foi possível abrir o navegador. Link de pagamento copiado para a área de transferência.';

  @override
  String get premiumPaymentFailed =>
      'Não foi possível concluir o pagamento. Tenta novamente.';

  @override
  String get premiumPending =>
      'O Google Play está à espera do pagamento. O Premium ativa-se assim que estiver concluído.';

  @override
  String get premiumOtherAccount =>
      'Esta compra pertence a outra conta DuaStella. Inicia sessão com essa conta para a usar.';

  @override
  String get premiumStoreUnavailable =>
      'O Google Play não está disponível neste dispositivo.';

  @override
  String get premiumManage => 'Gerir';

  @override
  String get premiumActive => 'Premium ativo';

  @override
  String get premiumThanks => 'Obrigado por apoiares o Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plano $plan. Obrigado por apoiares o Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Transforma os teus objetivos em repetições diárias.';

  @override
  String get processing => 'A processar…';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get checking => 'A verificar…';

  @override
  String get premiumAlreadyPaid => 'Já paguei: verificar subscrição';

  @override
  String get aiModelEmpty => 'O modelo não pode estar vazio.';

  @override
  String get aiSavedMissingKey =>
      'Definições guardadas. Ainda falta uma chave de API para usar a IA.';

  @override
  String get settingsSaved => 'Definições guardadas';

  @override
  String get saveError => 'Não foi possível guardar. Tenta novamente.';

  @override
  String get settingsLoadError => 'Não foi possível carregar as definições.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get aiProviderTitle => 'Fornecedor de IA';

  @override
  String get saving => 'A guardar…';

  @override
  String get save => 'Guardar';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'Chave de API de $provider';
  }

  @override
  String get aiModelLabel => 'Modelo';

  @override
  String get settingsWindowError => 'O fim do dia tem de ser depois do início.';

  @override
  String get settingsUsableHours => 'Horas úteis';

  @override
  String get settingsDefaultActivation => 'Ativação predefinida';

  @override
  String get settingsAdvanced => 'Opções avançadas';

  @override
  String get settingsContextSwitches => 'Mudanças de contexto';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Máx. por dia: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Margem de transição: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energia';

  @override
  String get settingsPeakStart => 'Início do pico';

  @override
  String get settingsPeakEnd => 'Fim do pico';

  @override
  String get settingsValleyStart => 'Início da quebra';

  @override
  String get settingsValleyEnd => 'Fim da quebra';

  @override
  String get active => 'Ativo';

  @override
  String get templateWhatTitle => 'O que vais fazer?';

  @override
  String get templateWhatHint => 'ex.: Estudar para o exame';

  @override
  String get next => 'Seguinte';

  @override
  String get category => 'Categoria';

  @override
  String get back => 'Voltar';

  @override
  String get templateWhenTitle => 'A que horas?';

  @override
  String get start => 'Início';

  @override
  String get end => 'Fim';

  @override
  String get endAfterStart => 'A hora de fim tem de ser depois do início';

  @override
  String templateOverlaps(Object days) {
    return 'Sobrepõe-se a um bloco existente: $days';
  }

  @override
  String get templateRepeatOn => 'Repetir em:';

  @override
  String get confirm => 'Confirmar';

  @override
  String get templateNameRequired =>
      'O nome do modelo de semana é obrigatório.';

  @override
  String get templateDeleteTitle => 'Eliminar semana?';

  @override
  String templateDeleteBody(Object name) {
    return '\"$name\" e todos os seus blocos serão eliminados para sempre.';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String get templateDeleteError =>
      'Não foi possível eliminar o modelo de semana. Tenta novamente.';

  @override
  String get templateNameHint => 'Nome do modelo de semana…';

  @override
  String get templateDeleteTooltip => 'Eliminar modelo de semana';

  @override
  String get templateNoBlocks => 'Sem blocos neste dia';

  @override
  String get templateNoBlocksHint =>
      'Toca em \"Novo bloco\" para adicionar os teus compromissos fixos.';

  @override
  String get templateDeleteBlock => 'Eliminar bloco';

  @override
  String get templateNewBlock => 'Novo bloco';

  @override
  String get eventsLoadError =>
      'Não foi possível carregar os eventos. Tenta novamente.';

  @override
  String get eventsSubtitle => 'Datas importantes do ano';

  @override
  String get eventsNew => 'Novo evento';

  @override
  String get eventsEmpty => 'Sem eventos anuais';

  @override
  String get eventsEmptyHint =>
      'Adiciona aniversários, datas especiais\ne outras datas recorrentes.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias de preparação',
      one: '$count dia de preparação',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ações',
      one: '$count ação',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nova ação posterior';

  @override
  String get description => 'Descrição';

  @override
  String get eventPostActionHint => 'ex.: Enviar uma nota de agradecimento';

  @override
  String get eventDeadlineHours => 'Prazo (horas)';

  @override
  String get enterNumberAboveZero => 'Introduz um número maior que 0';

  @override
  String get eventActionType => 'Tipo de ação';

  @override
  String get add => 'Adicionar';

  @override
  String get eventDelete => 'Eliminar evento';

  @override
  String deleteConfirmBody(Object name) {
    return 'Eliminar \"$name\"? Não é possível anular.';
  }

  @override
  String get remove => 'Eliminar';

  @override
  String get deleteError => 'Não foi possível eliminar. Tenta novamente.';

  @override
  String get eventEdit => 'Editar evento';

  @override
  String get name => 'Nome';

  @override
  String get eventNameHint => 'ex.: Reunião anual';

  @override
  String get requiredField => 'Obrigatório';

  @override
  String get eventDate => 'Data';

  @override
  String get eventAnnual => 'Todos os anos';

  @override
  String get eventOneOff => 'Só uma vez';

  @override
  String get eventsSearchNow => 'Procurar eventos agora';

  @override
  String eventsSearchDone(int count) {
    return 'Eventos sugeridos encontrados: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Adicione primeiro um objetivo para procurar eventos relacionados.';

  @override
  String get eventsSearchLimit =>
      'Atingiu o limite de pesquisas de eventos. Tente mais tarde.';

  @override
  String get settingsEventLocation => 'Local dos eventos';

  @override
  String get settingsCity => 'Cidade';

  @override
  String get settingsCityHint => 'ex.: Lisboa';

  @override
  String get settingsOnlineOnly => 'Apenas eventos online';

  @override
  String get eventsSearchError =>
      'Não foi possível procurar eventos. Tente novamente.';

  @override
  String get eventsSuggested => 'Sugeridos';

  @override
  String get eventsSuggestedAdd => 'Adicionar';

  @override
  String get eventsSuggestedAdded => 'Evento adicionado aos seus eventos';

  @override
  String get eventsSuggestedAddError => 'Não foi possível adicionar o evento.';

  @override
  String get eventsSuggestedOpenLink => 'Abrir link';

  @override
  String get eventsSuggestedOpenError => 'Não foi possível abrir o link.';

  @override
  String get eventSlot => 'Parte do dia';

  @override
  String get eventSlotHelper => 'Bloqueia essa parte do dia no plano.';

  @override
  String get eventNoSlot => 'Sem parte do dia';

  @override
  String get duration => 'Duração';

  @override
  String get eventDurationHelper =>
      'Esse tempo fica reservado no plano do dia. Sem duração: tu encontras o tempo.';

  @override
  String get noDuration => 'Sem duração';

  @override
  String get eventDurationCustom => 'Personalizada…';

  @override
  String get durationHoursLabel => 'Horas';

  @override
  String get durationMinutesLabel => 'Minutos';

  @override
  String get eventDurationInvalid => 'Introduz uma duração entre 1 min e 24 h';

  @override
  String get eventPrepDaysLabel => 'Dias de preparação';

  @override
  String get enterNumberAtLeastZero => 'Introduz um número ≥ 0';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get goalColor => 'Cor do objetivo';

  @override
  String get eventMinActivation => 'Nível mínimo de ativação';

  @override
  String get eventNoMinimum => 'Sem mínimo';

  @override
  String get notes => 'Notas';

  @override
  String get eventPostActions => 'Ações posteriores';

  @override
  String eventHoursAfter(Object hours) {
    return '$hours h depois';
  }

  @override
  String get eventDeletePostAction => 'Eliminar ação posterior';

  @override
  String get eventAddPostAction => 'Adicionar ação posterior';

  @override
  String get upcomingLoadError =>
      'Não foi possível carregar os próximos meses. Tenta novamente.';

  @override
  String get upcomingTitle => 'Próximos meses';

  @override
  String get upcomingLegendEvent => 'Evento';

  @override
  String get upcomingLegendPlan => 'Plano guardado';

  @override
  String get upcomingLegendFinish => 'Indicador concluído';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Conclui as repetições a $date';
  }

  @override
  String get upcomingNoEvents => 'Sem eventos este mês';

  @override
  String get builderNoneFound =>
      'Não encontrei objetivos no texto. Tenta dizer um pouco mais sobre cada um.';

  @override
  String get builderIntro =>
      'Escreve os teus objetivos como te surgirem: um por linha ou todos juntos. A IA cria cada um com os seus indicadores.';

  @override
  String get builderHint =>
      'Perder 5 kg antes do verão\nLer 12 livros este ano\nAprender a nadar crawl';

  @override
  String get builderCreating => 'A criar…';

  @override
  String get builderCreate => 'Criar objetivos';

  @override
  String get builderReviewIntro =>
      'Remove os que não queres. Podes editar cada um mais tarde.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Criar $count objetivos',
      one: 'Criar $count objetivo',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Escrever de novo';

  @override
  String get builderRemove => 'Remover objetivo';

  @override
  String untilDate(Object date) {
    return 'até $date';
  }

  @override
  String get stepByStep => 'Passo a passo';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Prazo ultrapassado — ainda te faltam $amount de \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Precisas de $amount/dia em \"$name\" para chegares a tempo.';
  }

  @override
  String get reloadError => 'Não foi possível recarregar. Tenta novamente.';

  @override
  String get valueLogged => 'Valor registado';

  @override
  String get invalidNumber => 'Número inválido';

  @override
  String get indicatorUpdated => 'Indicador atualizado';

  @override
  String get objectiveDelete => 'Eliminar objetivo';

  @override
  String objectiveDeleteBody(Object name) {
    return 'Eliminar \"$name\", os seus indicadores e todo o histórico?';
  }

  @override
  String get objectiveEdit => 'Editar objetivo';

  @override
  String get logProgress => 'Registar progresso';

  @override
  String get value => 'Valor';

  @override
  String get enterValue => 'Introduz um valor';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get indicators => 'Indicadores';

  @override
  String stepNumber(Object number) {
    return 'Passo $number';
  }

  @override
  String get currentLabel => 'Atual:';

  @override
  String get history => 'Histórico';

  @override
  String get noEntriesYet => 'Ainda sem registos';

  @override
  String get currentValue => 'Valor atual';

  @override
  String afterStep(Object name) {
    return 'Depois de: $name';
  }

  @override
  String get completed => 'Concluído';

  @override
  String get currentStep => 'Passo atual';

  @override
  String otherwiseDelays(Object name) {
    return 'Caso contrário, atrasa \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'O prazo do indicador não pode ser posterior ao do objetivo';

  @override
  String get addAtLeastOneIndicator =>
      'Adiciona pelo menos um indicador para guardar o objetivo';

  @override
  String get duplicateIndicatorNames => 'Há indicadores com o mesmo nome';

  @override
  String get fillBeforeGenerating =>
      'Preenche nome, unidade e meta antes de gerar.';

  @override
  String get goalMustBeNumber => 'A meta tem de ser um número válido.';

  @override
  String get replaceIndicatorsTitle => 'Substituir indicadores?';

  @override
  String get replaceIndicatorsBody =>
      'Os indicadores atuais serão substituídos pelos que a IA sugerir.';

  @override
  String get replace => 'Substituir';

  @override
  String get theGoal => 'O objetivo';

  @override
  String get objectiveNameHint => 'Ter abdominais, 50 mil €, Ter par…';

  @override
  String get objectiveDescriptionHint =>
      'O que muda este objetivo na tua vida?';

  @override
  String get unit => 'Unidade';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Meta';

  @override
  String get mustBeAboveZero => 'Tem de ser maior que 0';

  @override
  String get deadline => 'Prazo';

  @override
  String get initialValue => 'Valor inicial';

  @override
  String get initialValueHint => 'Opcional — regista já o ponto de partida.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Ações que tornam inevitável alcançar o teu objetivo.';

  @override
  String get noIndicatorsWarning =>
      'Sem indicadores — o plano não saberá o que agendar.';

  @override
  String get stepByStepHint =>
      'Um após outro, por esta ordem: o seguinte começa quando o anterior termina.';

  @override
  String get saveChanges => 'Guardar alterações';

  @override
  String get createGoal => 'Criar objetivo';

  @override
  String indicatorNumber(Object number) {
    return 'Indicador $number';
  }

  @override
  String get moveStepUp => 'Subir passo';

  @override
  String get moveStepDown => 'Descer passo';

  @override
  String get deleteIndicator => 'Eliminar indicador';

  @override
  String get indicatorNameHint => '10 000 problemas de xadrez';

  @override
  String get actionDescription => 'Descrição da ação';

  @override
  String get actionDescriptionHint => 'Resolver problemas táticos no Lichess';

  @override
  String get indicatorUnitHint => 'problemas, livros…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Inválido';

  @override
  String get current => 'Atual';

  @override
  String get minutesPerUnit => 'Minutos por unidade';

  @override
  String get minutesPerUnitHint => 'ex.: 3 min por problema';

  @override
  String get indicatorDeadline => 'Prazo do indicador';

  @override
  String get oncePerDay => 'Uma vez por dia';

  @override
  String get oncePerDayHint =>
      'No máximo uma repetição por dia, para hábitos diários como beber 2 l de água';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingWelcomeTitle => 'Bem-vindo ao Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Ver a introdução';

  @override
  String get accountTitle => 'Conta';

  @override
  String get accountSignedOut =>
      'Opcional. Necessária para o Premium, para funcionar em todos os teus dispositivos.';

  @override
  String get accountSignIn => 'Iniciar sessão';

  @override
  String get accountSignOut => 'Terminar sessão';

  @override
  String get accountDelete => 'Eliminar conta';

  @override
  String get accountDeleteConfirm =>
      'Eliminar a tua conta? Uma subscrição Premium ativa é cancelada e a tua conta é apagada do servidor. Os teus planos ficam neste dispositivo.';

  @override
  String get accountDeleted => 'Conta eliminada.';

  @override
  String get accountDeleteError =>
      'Não foi possível eliminar a conta. Tenta de novo.';

  @override
  String accountSignedInAs(Object email) {
    return 'Sessão iniciada como $email';
  }

  @override
  String get signInIntro =>
      'Entra com o teu email e palavra-passe. És novo aqui? Escolhe uma palavra-passe com pelo menos 8 caracteres e cria a tua conta.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Enviar código';

  @override
  String signInCodeSent(Object email) {
    return 'Enviámos um código de 6 dígitos para $email. Escreve-o abaixo.';
  }

  @override
  String get signInCode => 'Código de 6 dígitos';

  @override
  String get signInResend => 'Enviar um código novo';

  @override
  String get signInChangeEmail => 'Usar outro email';

  @override
  String get signInErrorEmail => 'Escreve um email válido.';

  @override
  String get signInErrorCode => 'O código está errado ou expirou.';

  @override
  String get signInErrorTooSoon =>
      'Espera um minuto antes de pedires outro código.';

  @override
  String get signInErrorTooMany =>
      'Demasiadas tentativas. Pede um código novo mais tarde.';

  @override
  String get signInErrorUnavailable =>
      'De momento não é possível iniciar sessão. Tenta mais tarde.';

  @override
  String get signInErrorNetwork =>
      'Não foi possível contactar o servidor. Verifica a tua ligação.';

  @override
  String get signInPassword => 'Palavra-passe';

  @override
  String get signInCreateAccount => 'Criar conta';

  @override
  String get signInUseCode => 'Prefiro receber um código por email';

  @override
  String get signInErrorPassword => 'Email ou palavra-passe incorretos.';

  @override
  String get signInErrorPasswordLength =>
      'A palavra-passe precisa de pelo menos 8 caracteres.';

  @override
  String get signInErrorExists =>
      'Já existe uma conta com este email. Entra com a palavra-passe dela.';

  @override
  String get premiumSignInNeeded =>
      'Inicia sessão para usar o Premium: fica na tua conta, em todos os teus dispositivos.';

  @override
  String get onboardingWelcomeText =>
      'A DuaStella organiza o teu dia a partir dos teus objetivos, das tuas datas, da tua rotina e da tua energia. Usa IA para criar os teus planos.';

  @override
  String get howtoWelcomeText =>
      'É assim que se usa, em 3 passos rápidos: escreve os teus objetivos, indica a tua semana fixa e adiciona os teus eventos do ano. Depois a app planeia cada dia por ti.';

  @override
  String get howtoObjectivesTitle => '1. Escreve os teus objetivos';

  @override
  String howtoObjectivesText(Object tab) {
    return 'Em «$tab» escreves o que queres alcançar e até quando, por exemplo «ler 12 livros até dezembro». A app calcula quanto fazer em cada dia.';
  }

  @override
  String get howtoWeekTitle => '2. Indica a tua semana fixa';

  @override
  String howtoWeekText(Object tab) {
    return 'Em «$tab» indicas a tua semana fixa: trabalho, aulas, ginásio, família… Cada plano do dia respeita esses horários.';
  }

  @override
  String get howtoEventsTitle => '3. Adiciona os teus eventos do ano';

  @override
  String howtoEventsText(Object tab) {
    return 'Em «$tab» adicionas aniversários, exames ou renovações. A app prepara-te antes e lembra-te do que vem a seguir.';
  }

  @override
  String get howtoTodayTitle => 'O teu plano, todos os dias';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'Em «$tab» tens o plano do dia: toca em «$button», marca cada bloco concluído e ajusta-o quando os planos mudarem.';
  }

  @override
  String get howtoNotifTitle => 'Lembretes';

  @override
  String get howtoNotifText =>
      'Permite as notificações e a app avisa-te quando começa cada bloco do teu plano.';

  @override
  String get howtoNotifAllow => 'Permitir notificações';

  @override
  String get howtoNotifAllowed => 'Notificações permitidas.';

  @override
  String get howtoNotifLater =>
      'Podes ativar os lembretes mais tarde nas Definições.';

  @override
  String get howtoAccountTitle => 'A tua conta (opcional)';

  @override
  String get howtoAccountText =>
      'Podes usar a app sem conta. Para o Premium (planos com IA e eventos reais para os teus objetivos), cria uma conta gratuita com o Google ou com o teu email.';

  @override
  String get howtoStartSetup => 'Começar a configurar';

  @override
  String guideStepOf(int n, int total) {
    return 'Passo $n de $total';
  }

  @override
  String get guideObjectivesTitle => 'Escreve aqui os teus objetivos';

  @override
  String get guideObjectivesText =>
      'Toca em + em cima e escreve o que queres alcançar e até quando.';

  @override
  String get guideEventsTitle => 'Indica aqui os teus eventos do ano';

  @override
  String get guideEventsText =>
      'Toca em + em cima e adiciona aniversários, exames ou renovações.';

  @override
  String get guideTodayStepTitle => 'Cria o teu dia';

  @override
  String guideTodayStepText(String button) {
    return 'Toca em «$button» e a app fará o plano de hoje com tudo o que configuraste.';
  }

  @override
  String get guideTodayTitle => 'Tudo pronto!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Isto é «$tab»: toca em «$button» para teres o plano de hoje. Vais receber um lembrete quando cada coisa começar.';
  }

  @override
  String get guideWaiting => 'Adiciona pelo menos um para continuar.';

  @override
  String get guideSkipStep => 'Saltar';

  @override
  String get guideDone => 'Feito';

  @override
  String get guideExit => 'Fechar o guia';

  @override
  String get settingsWakeTime => 'Hora de acordar';

  @override
  String get settingsBedTime => 'Hora de deitar';

  @override
  String get settingsPlanFrom => 'Planear a partir de';

  @override
  String get settingsPlanUntil => 'Planear até';

  @override
  String get settingsWindowOutsideDay =>
      'As horas planeáveis têm de ficar entre a hora de acordar e a de deitar.';

  @override
  String get guideObjectivesWaiting =>
      'Adiciona um objetivo com prazo e métrica para continuar.';

  @override
  String get settingsNotifications => 'Lembretes';

  @override
  String get settingsNotificationsHint =>
      'Uma notificação quando começa cada bloco do teu plano.';

  @override
  String get settingsCalendarSync => 'Sincronizar calendários';

  @override
  String get settingsCalendarSyncHint =>
      'Desativado por predefinição. Usa os calendários Google, Apple ou Outlook deste telemóvel.';

  @override
  String get settingsCalendarRead => 'Ler os meus calendários';

  @override
  String get settingsCalendarReadHint =>
      'O teu plano nunca se sobrepõe às tuas reuniões.';

  @override
  String get settingsCalendarWrite =>
      'Escrever o plano num calendário DuaStella';

  @override
  String get settingsCalendarCleanupTitle => 'Apagar o calendário DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'O plano já não é escrito nele. Apagar o calendário DuaStella e os seus eventos deste telemóvel? Os teus outros calendários não são alterados.';

  @override
  String get settingsCalendarCleanupKeep => 'Mantê-lo';

  @override
  String get settingsCalendarWriteHint =>
      'Os teus outros calendários nunca são alterados.';

  @override
  String get settingsCalendarPick => 'Calendários a verificar';

  @override
  String get settingsCalendarNoAccess =>
      'Sem acesso aos teus calendários. Toca para permitir.';

  @override
  String get todayExternalEventLabel => 'Evento do calendário';

  @override
  String get blockEventLabel => 'Evento';

  @override
  String get todayExternalEventBusy => 'Ocupado';

  @override
  String get settingsCoachMode => 'Coach gentil';

  @override
  String get settingsCoachModeHint =>
      'Para quando é difícil começar: um aviso 5 minutos antes de cada bloco e um \"Ainda nisso?\" quando termina.';

  @override
  String get syncKeyTitle => 'Encriptação da sincronização';

  @override
  String get syncKeySignedOut =>
      'Inicia sessão para ativar a sincronização encriptada ponto a ponto entre os teus dispositivos.';

  @override
  String get syncKeyNone =>
      'Os teus dados são encriptados neste dispositivo antes de serem sincronizados, com uma chave que só os teus dispositivos têm. Cria a chave no teu primeiro dispositivo e depois introduz a mesma nos outros.';

  @override
  String get syncKeyCreate => 'Criar chave';

  @override
  String get syncKeyEnter => 'Já tenho uma chave';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Chave definida neste dispositivo · impressão digital $fingerprint. Todos os dispositivos com a mesma chave mostram a mesma impressão digital.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Este dispositivo não conseguiu guardar a chave de forma segura. Introduz-a novamente depois de reiniciar a app.';

  @override
  String get syncKeyOffline =>
      'Offline. A chave fica neste dispositivo e é usada assim que voltares a estar online.';

  @override
  String get syncKeyRemove => 'Remover a chave deste dispositivo';

  @override
  String get syncKeyRemoveConfirm =>
      'A sincronização para neste dispositivo até voltares a introduzir a chave. Os teus dados aqui não são apagados.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Este é o teu código de recuperação. Anota-o ou guarda-o num gestor de palavras-passe: vais precisar dele nos teus outros dispositivos, e ninguém, nem mesmo nós, o pode recuperar. Podes substituí-lo por uma frase-passe tua com pelo menos $count caracteres.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Introduz o código de recuperação ou a frase-passe que criaste no teu primeiro dispositivo.';

  @override
  String get syncKeyField => 'Código de recuperação ou frase-passe';

  @override
  String get syncKeyCopy => 'Copiar';

  @override
  String get syncKeyCopied => 'Copiado';

  @override
  String get syncKeySavedCheck => 'Guardei-o num local seguro';

  @override
  String syncKeyTooShort(Object count) {
    return 'Usa pelo menos $count caracteres.';
  }

  @override
  String get syncKeyDeriving => 'A criar a chave…';

  @override
  String get syncKeyError => 'Não foi possível criar a chave. Tenta novamente.';

  @override
  String get syncTitle => 'Sincronização';

  @override
  String get syncSwitchHint =>
      'Encripta os teus planos, objetivos, eventos e definições neste dispositivo e sincroniza-os com os teus outros dispositivos.';

  @override
  String get syncNever => 'Ainda não sincronizado';

  @override
  String syncLastSync(Object time) {
    return 'Última sincronização: $time';
  }

  @override
  String get syncSyncing => 'A sincronizar…';

  @override
  String get syncNow => 'Sincronizar agora';

  @override
  String syncPending(Object count) {
    return 'Alterações à espera de envio: $count';
  }

  @override
  String get syncSignedOut =>
      'Inicia sessão para sincronizar entre os teus dispositivos.';

  @override
  String get syncNeedsKey =>
      'Configura a chave de sincronização abaixo para começar.';

  @override
  String get syncOffline =>
      'Sem ligação. As tuas alterações ficam guardadas neste dispositivo e serão enviadas quando voltares a estar online.';

  @override
  String syncWrongKey(Object count) {
    return 'Alterações de outro dispositivo que não foi possível desencriptar: $count. Verifica se todos os dispositivos mostram a mesma impressão digital da chave.';
  }

  @override
  String get syncStorageFull =>
      'O armazenamento de sincronização da tua conta está cheio.';

  @override
  String get syncServerError =>
      'A sincronização falhou. Será tentada de novo em breve.';

  @override
  String get privacyHeadline => 'Os teus dados são teus';

  @override
  String get privacyOfflineTitle => 'Funciona offline';

  @override
  String get privacyOfflineText =>
      'Toda a app funciona no teu dispositivo. Planeia o dia, edita objetivos e recebe lembretes sem ligação; as alterações sincronizam-se quando voltares a estar online.';

  @override
  String get privacySyncTitle => 'Sincroniza em privado';

  @override
  String get privacySyncText =>
      'Telemóvel, computador e navegador partilham os mesmos planos, com encriptação ponta a ponta e uma chave que só os teus dispositivos têm. O nosso servidor guarda dados que não consegue ler.';

  @override
  String get privacyKeyTitle =>
      'A tua chave de IA nunca sai do teu dispositivo';

  @override
  String get privacyKeyText =>
      'Usa a tua própria chave de IA: fica no armazenamento seguro do teu dispositivo e vai apenas para o teu fornecedor de IA, nunca para o nosso servidor nem para a sincronização.';

  @override
  String get signInTitle => 'Iniciar sessão ou criar conta';

  @override
  String get signInAccountIntro =>
      'Criar a conta e iniciar sessão é o mesmo passo: na primeira vez, a tua conta é criada. Os teus planos ficam neste telemóvel.';

  @override
  String get signInWithGoogle => 'Continuar com o Google';

  @override
  String get signInOr => 'ou';

  @override
  String get signInWithEmail => 'Continuar com email';

  @override
  String get notifChannelName => 'Lembretes do plano';

  @override
  String get notifChannelDescription =>
      'Uma notificação quando começa cada bloco do teu plano do dia.';

  @override
  String get notifDefaultTitle => 'Hora do teu próximo bloco';

  @override
  String notifBody(Object start, Object end) {
    return 'Agora: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Começa em 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => 'Ainda nisso?';

  @override
  String get notifActionDone => 'Feito';

  @override
  String get notifActionMoveLater => 'Mover para mais tarde';

  @override
  String get progressAndDate => 'Progresso e data';

  @override
  String get planLoadError =>
      'Não foi possível carregar o plano. Tenta novamente.';

  @override
  String get pickDay => 'Escolhe um dia';

  @override
  String get blockStateSaveError =>
      'Não foi possível guardar o estado do bloco. Tenta novamente.';

  @override
  String get indicatorProgressSaveError =>
      'Não foi possível guardar o progresso do indicador. Tenta novamente.';

  @override
  String get dataLoadError =>
      'Não foi possível carregar os dados. Tenta novamente.';

  @override
  String get generatePlanToday => 'Gerar o plano de hoje';

  @override
  String generatePlanForDate(Object date) {
    return 'Gerar plano para $date';
  }

  @override
  String get activationLevel => 'Nível de ativação';

  @override
  String get noWeekTemplate => 'Sem modelo de semana';

  @override
  String get restrictionsToday => 'Restrições de hoje (opcional)';

  @override
  String restrictionsForDate(Object date) {
    return 'Restrições para $date (opcional)';
  }

  @override
  String get restrictionsHint =>
      'Ex.: Sem reuniões antes das 10… (lido pela IA)';

  @override
  String get generatePlan => 'Gerar plano';

  @override
  String get startOverTitle => 'Recomeçar?';

  @override
  String get startOverBody => 'O plano atual será substituído.';

  @override
  String get previousDay => 'Dia anterior';

  @override
  String get nextDay => 'Dia seguinte';

  @override
  String get noPlanToday => 'Sem plano para hoje';

  @override
  String noPlanForDate(Object date) {
    return 'Sem plano para $date';
  }

  @override
  String get noPlanHint => 'Gera um plano personalizado\npara começares o dia.';

  @override
  String get generating => 'A gerar…';

  @override
  String get generateMyPlanToday => 'Gerar o meu plano de hoje';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Gerar o meu plano para $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Faltam $time do plano';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done de $total blocos',
      one: '$done de $total bloco',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'Não cabe hoje';

  @override
  String get addError => 'Não foi possível adicionar. Tenta novamente.';

  @override
  String get onlyTodayBlocks => 'Só podes marcar os blocos de hoje.';

  @override
  String get howThisScheduleWasMade => 'Como foi feito este horário';

  @override
  String get adjusting => 'A ajustar…';

  @override
  String get adjustPlan => 'Ajustar plano';

  @override
  String get adjustHint =>
      'Ex.: Passar o exercício para a tarde, adicionar uma sesta…';

  @override
  String get applyAdjustment => 'Aplicar ajuste';

  @override
  String get startOver => 'Recomeçar';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Um bloco sobrepunha-se ao compromisso fixo (\"$description\", $time) e foi removido.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Um compromisso fixo (\"$description\", $time) foi movido, encurtado ou removido pela IA; foi restaurado automaticamente.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'O teu horário está cheio hoje: encontra um espaço para \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Foram removidos $count blocos que não eram indicadores teus.',
      one: 'Foi removido $count bloco que não era um dos teus indicadores.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'Não há chave de API configurada para $provider. Adiciona-a nas Definições para gerar planos com IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'A IA devolveu uma resposta num formato inesperado. Tenta novamente.';

  @override
  String errorAiService(Object code) {
    return 'O serviço de IA devolveu um erro (código $code). Tenta novamente daqui a uns minutos.';
  }

  @override
  String get errorAiUnreadable =>
      'A IA devolveu uma resposta que não foi possível entender. Tenta novamente.';

  @override
  String get errorAiTimeout =>
      'O pedido à IA demorou demasiado. Tenta novamente.';

  @override
  String get errorAiConnection =>
      'Não foi possível ligar ao serviço de IA. Verifica a tua ligação à internet e tenta novamente.';

  @override
  String get errorUnexpected => 'Ocorreu um erro inesperado. Tenta novamente.';

  @override
  String warnActivationRaised(Object level) {
    return 'Nível de ativação subido para \"$level\" devido a um evento próximo.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Os indicadores precisam de $needed min hoje, mas só há $available min disponíveis; faltam $missing min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Mudanças de contexto: $count (máx. $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Tempo ativo ($active min) abaixo do mínimo ($min min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Tempo ativo ($active min) acima do máximo ($max min).';
  }

  @override
  String get localPlanReasoning =>
      'Horário feito na app, sem IA: primeiro os teus compromissos fixos e eventos; depois cada objetivo num bloco seguido, o mais atrasado primeiro';

  @override
  String localPlanPeak(Object time) {
    return ', trabalho mental no teu pico de energia ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' e exercício na tua quebra de energia ($time)';
  }

  @override
  String get templateAiButton => 'Escrever o meu horário';

  @override
  String get templateAiTitle => 'Descreve o teu horário fixo';

  @override
  String get templateAiHint =>
      'Ex.: Trabalho 8:00–17:00 de segunda a sexta, ginásio terça e quinta 19:00–20:30';

  @override
  String get templateAiCreate => 'Criar blocos';

  @override
  String templateAiAdded(int count) {
    return 'Blocos adicionados: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'Não adicionados por se sobreporem: $count';
  }

  @override
  String get templateAiNone =>
      'Não encontrei nenhum horário. Tenta com dias e horas.';

  @override
  String get templateAiOrImage =>
      'Ou adiciona uma foto ou captura de ecrã do teu horário.';

  @override
  String get templateAiGallery => 'Galeria';

  @override
  String get templateAiCamera => 'Câmara';

  @override
  String get templateAiImageAdded => 'Imagem adicionada';

  @override
  String get templateAiImageRemove => 'Remover imagem';

  @override
  String get eventsSearchPremiumOnly =>
      'Precisas do Premium para usar esta função. O Premium encontra eventos reais perto de ti relacionados com os teus objetivos.';

  @override
  String get eventsSearchSeePremium => 'Ver Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Eventos para os teus objetivos';

  @override
  String get eventsPremiumTeaserText =>
      'Com o Premium ficas a conhecer todos os eventos reais relacionados com os teus objetivos (torneios, intercâmbios de línguas, corridas…) perto de ti ou online, com data e link, e adicionas-os ao teu plano com um toque.';

  @override
  String get aiChoiceTitle => 'Que IA queres usar?';

  @override
  String get aiChoiceText =>
      'Podes mudá-la quando quiseres em Definições → IA.';

  @override
  String get aiModeDuaStella => 'IA da DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'Nada para configurar: a IA passa pelo nosso servidor. Requer conta e Premium.';

  @override
  String get aiModeOwnKey => 'A minha chave';

  @override
  String get aiModeOwnKeyText =>
      'Cola a tua chave da Anthropic ou da OpenAI. És tu que a pagas, e só é guardada neste telemóvel.';

  @override
  String get aiModeLater => 'Mais tarde';

  @override
  String get aiModeLaterText =>
      'A app funciona sem IA, com planos feitos por regras. Podes mudar isto em Definições → IA.';

  @override
  String get aiKeyCheck => 'Verificar e guardar';

  @override
  String get aiKeyChecking => 'A verificar…';

  @override
  String get aiKeyValid => 'A chave funciona e foi guardada';

  @override
  String get aiKeyInvalid =>
      'Essa chave não funciona. Verifica-a e tenta de novo.';

  @override
  String get errorAiOff =>
      'Nenhuma IA escolhida. Escolhe uma em Definições → IA para usar isto.';

  @override
  String get errorAiNeedsAccount =>
      'A IA da DuaStella precisa de uma conta. Inicia sessão nas Definições.';

  @override
  String get errorAiNeedsPremium =>
      'A IA da DuaStella faz parte do Premium. Adere ao Premium ou usa a tua chave em Definições → IA.';

  @override
  String get notNow => 'Agora não';

  @override
  String get planFree => 'Grátis';

  @override
  String get planFreeDetail =>
      'Objetivos, rotinas, datas do ano, planos diários e lembretes, grátis para sempre. Planos por regras ou com a tua própria chave.';

  @override
  String get onboardingAccountRequiredTitle => 'A tua conta';

  @override
  String get onboardingAccountRequiredText =>
      'A IA da DuaStella passa pelo nosso servidor, por isso precisa de uma conta. Inicia sessão com o Google ou com o teu email.';

  @override
  String get onboardingPlansTitle => 'Escolhe o teu plano';

  @override
  String get onboardingFreeNeedsPremium =>
      'A IA da DuaStella precisa de Premium. Escolhe outra opção de IA.';

  @override
  String get onboardingSignInTitle => 'Cria a tua conta';

  @override
  String get onboardingSignInText =>
      'Inicia sessão para começar. O teu primeiro exemplo com IA é por nossa conta.';

  @override
  String get demoTitle => 'Qual é um objetivo teu?';

  @override
  String get demoText =>
      'Qualquer coisa: grande, pequena ou um pouco absurda. Escreve-a e vê como a DuaStella a tornaria realidade.';

  @override
  String get demoHint => 'ex. Falar italiano antes do verão';

  @override
  String get demoButton => 'Mostra-me';

  @override
  String get demoLoading => 'A planear o teu objetivo…';

  @override
  String demoBy(String date) {
    return 'Até $date';
  }

  @override
  String get demoMetricsTitle => 'Métricas concretas';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min cada';
  }

  @override
  String get demoStepsTitle => 'Etapas';

  @override
  String get demoSavedForLater =>
      'Quando configurares os teus objetivos, este estará pronto para guardar.';

  @override
  String get demoUsed => 'Já usaste o teu exemplo gratuito.';

  @override
  String get demoError =>
      'Não conseguimos criar o teu exemplo. Tenta de novo ou escreve o objetivo de outra forma.';

  @override
  String get demoSkip => 'Saltar';

  @override
  String get starterTitle => 'Começar com um modelo';

  @override
  String get starterHint =>
      'Um toque e fica preenchido. Muda o que quiseres e guarda.';

  @override
  String get starterHoursApplied => 'Preenchido. Revê as horas e guarda.';

  @override
  String get starterStudent => 'Estudante';

  @override
  String get starterOffice => 'Escritório 9–17';

  @override
  String get starterShift => 'Trabalho por turnos (6–14)';

  @override
  String get starterFreelancer => 'Freelancer';

  @override
  String get starterBlockClasses => 'Aulas';

  @override
  String get starterBlockShift => 'Turno';

  @override
  String get starterObjLanguage => 'Aprender uma língua';

  @override
  String get starterObjRun => 'Correr 10 km';

  @override
  String get starterObjExam => 'Passar num exame';

  @override
  String get starterObjReading => 'Ler 6 livros';

  @override
  String get starterMetricLessons => 'Aulas de língua';

  @override
  String get starterMetricRuns => 'Treinos de corrida';

  @override
  String get starterMetricStudy => 'Sessões de estudo';

  @override
  String get starterMetricReading => 'Sessões de leitura';

  @override
  String get starterUnitLessons => 'aulas';

  @override
  String get starterUnitRuns => 'treinos';

  @override
  String get starterUnitSessions => 'sessões';

  @override
  String get starterUnitBooks => 'livros';

  @override
  String get guideFreeTimeTotal => 'por semana para os teus objetivos';

  @override
  String get guideFitTitle => 'Os teus objetivos cabem?';

  @override
  String get guideFitFits =>
      'Cabem. Os teus planos vão distribuir o trabalho pelo teu tempo livre.';

  @override
  String get guideFitTight =>
      'Está apertado. É possível, mas com pouca margem: cada dia perdido vai pesar.';

  @override
  String get guideFitNoFit =>
      'Assim não cabem. Adia um prazo, baixa uma meta ou remove um objetivo.';

  @override
  String get guideFitReview => 'Rever objetivos';

  @override
  String get guideContinueAnyway => 'Continuar mesmo assim';

  @override
  String get demoUnavailable =>
      'O exemplo com IA não está disponível agora. Toca em Saltar para continuar: podes criar os teus objetivos depois.';

  @override
  String get demoBusy =>
      'A IA está ocupada agora. Tenta de novo daqui a um minuto ou toca em Saltar.';

  @override
  String get demoLoadingProfile => 'A imaginar alguém que já o conseguiu…';

  @override
  String get demoLoadingActions =>
      'A transformá-lo em ações que podes repetir e medir…';

  @override
  String get demoLoadingSteps => 'A pôr os passos por ordem…';

  @override
  String get introHoursTitle => 'Quando começa e acaba o teu dia?';

  @override
  String get introHoursText =>
      'Toca para indicar quando acordas e quando te deitas.';

  @override
  String get introHoursAwake => 'acordado por dia';

  @override
  String get introHoursNote =>
      'Os teus planos começam 30 minutos depois de acordares e acabam 30 minutos antes de te deitares. Podes afinar isto nas Definições.';

  @override
  String get introHoursTooShort =>
      'Deixa pelo menos 2 horas entre acordar e deitar.';

  @override
  String get introWeekTitle => 'Como é a tua semana habitual?';

  @override
  String introWeekText(String tab) {
    return 'Escolhe a mais parecida com a tua. Mais tarde podes mudar cada bloco em «$tab».';
  }

  @override
  String get introWeekExisting =>
      'Já tens uma semana fixa. Podes ajustar os blocos aqui ou mais tarde.';

  @override
  String get introWeekAdjust => 'Ajustar blocos';

  @override
  String introGoalNeeds(String goal, String time) {
    return '«$goal» precisa de cerca de $time por semana.';
  }

  @override
  String get introGoalFits => 'Cabe, com margem.';

  @override
  String get introGoalTight => 'Cabe, mas à justa: cada dia perdido vai pesar.';

  @override
  String get introGoalNoFit =>
      'Assim não cabe. Ao guardá-lo podes adiar o prazo ou baixar a meta.';

  @override
  String get aiRecommended => 'Recomendada';

  @override
  String get recapTitle => 'O seu progresso de ontem';

  @override
  String get recapIntro => 'Isto foi o que fez ontem e quanto o aproximou:';

  @override
  String recapReps(String done, String progress) {
    return '$done ontem · agora $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · meta $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% mais perto da meta';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% mais perto da meta deste indicador';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Objetivo · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => 'Vamos';

  @override
  String get catchUpTitle => 'Pôr em dia';

  @override
  String get catchUpIntro =>
      'Como correram estes blocos dos últimos dias? O teu progresso é corrigido antes de planear hoje.';

  @override
  String get catchUpDone => 'Feito';

  @override
  String get catchUpPart => 'Em parte';

  @override
  String get catchUpSkipped => 'Saltado';

  @override
  String catchUpReps(String count) {
    return '$count repetições previstas';
  }

  @override
  String get catchUpRepsDone => 'Repetições feitas';

  @override
  String get catchUpContinue => 'Planear hoje';

  @override
  String get reviewChip => 'Indicadores feitos · como correu?';

  @override
  String get reviewAchievedChip => 'Alcançado';

  @override
  String get reviewMissedChip => 'Não alcançado';

  @override
  String get reviewTitle => 'Todos os indicadores feitos 🎉';

  @override
  String reviewQuestion(String goal) {
    return 'Alcançou «$goal»?';
  }

  @override
  String get reviewYes => 'Sim, alcancei';

  @override
  String get reviewNo => 'Não bem';

  @override
  String get reviewWhatWrong => 'O que correu mal?';

  @override
  String get reviewWhatWrongHint =>
      'Ex.: fiz todas as aulas mas ainda não consigo manter uma conversa';

  @override
  String get reviewNewWithAi => 'Novo objetivo com IA';

  @override
  String get reviewRetry => 'Tentar de novo eu mesmo';

  @override
  String get reviewJustSave => 'Só guardar';

  @override
  String get reviewCongrats => 'Parabéns! Objetivo alcançado.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'O meu objetivo era «$goal». Terminei todos os indicadores mas não o alcancei. O que correu mal: $note. Cria-me um novo objetivo que corrija isso.';
  }

  @override
  String get getsFasterWithPractice => 'Fica mais rápido com a prática';

  @override
  String get getsFasterWithPracticeHint =>
      'Cada repetição leva um pouco menos de tempo do que a anterior (até metade), por isso cabem mais por dia';

  @override
  String get eventsLocationAsk =>
      'Onde procuramos eventos? Só o usamos para procurar eventos; pode alterá-lo nas Definições.';

  @override
  String get eventsUseMyLocation => 'Usar a minha localização';

  @override
  String get eventsLocationFailed =>
      'Não foi possível obter a sua localização. Escreva a sua cidade.';

  @override
  String get eventsSearching =>
      'A procurar na web eventos para os seus objetivos… pode demorar até um minuto.';

  @override
  String get settingsGroupDay => 'O teu dia';

  @override
  String get settingsGroupNotifications => 'Notificações';

  @override
  String get settingsGroupCalendar => 'Calendário e eventos';

  @override
  String get settingsGroupAccount => 'Conta e sincronização';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Encontrar eventos';

  @override
  String get eventFinderSearch => 'Pesquisar';

  @override
  String get eventFinderAllGoals => 'Todos os objetivos';

  @override
  String get eventFinderWhen => 'Quando';

  @override
  String get eventFinderWhere => 'Onde';

  @override
  String get eventFinderAnyDay => 'Qualquer dia';

  @override
  String get eventFinderWeekdays => 'Dias da semana';

  @override
  String get eventFinderPeriod => 'Datas';

  @override
  String get eventFinderThisWeekend => 'Este fim de semana';

  @override
  String get eventFinderNext2Weeks => 'Próximas 2 semanas';

  @override
  String get eventFinderThisMonth => 'Este mês';

  @override
  String get eventFinderNext3Months => 'Próximos 3 meses';

  @override
  String get eventFinderDistance => 'Distância';

  @override
  String get eventFinderAnyDistance => 'Qualquer distância';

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
      'Escolha quando, onde e que objetivos, e toque em Pesquisar.';

  @override
  String get eventFinderNoMatch => 'Nenhum evento corresponde a estes filtros.';

  @override
  String eventFinderAway(int km) {
    return 'A $km km';
  }

  @override
  String get eventFinderApply => 'Aplicar';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online ou fora do mapa: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Ainda não há eventos para este objetivo. Toque em Pesquisar para encontrar.';

  @override
  String get eventFinderSeeAll => 'Ver todos';

  @override
  String get generateMonth => 'Gerar mês';

  @override
  String generateMonthTitle(String month) {
    return 'Planear $month';
  }

  @override
  String get generateMonthIntro =>
      'Cada dia de hoje até ao fim do mês é planeado como um dia avulso: as tuas horas, as repetições previstas, os eventos e a tua semana tipo. Cada dia conta as repetições dos dias anteriores.';

  @override
  String get generateMonthKeepExisting => 'Manter os dias já planeados';

  @override
  String generateMonthProgress(int done, int total) {
    return 'A planear o dia $done de $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Dias planeados: $count';
  }

  @override
  String get generateMonthNothing => 'Todos os dias deste mês já tinham plano.';

  @override
  String get settingsWhatsNew => 'Novidades';

  @override
  String get changelogLoadError =>
      'Não foi possível carregar as novidades. Tente novamente.';

  @override
  String get changelogViewOnWebsite => 'Ver no site';

  @override
  String get settingsFeedback => 'Enviar comentários / Reportar um problema';

  @override
  String get feedbackTypeFeedback => 'Comentário';

  @override
  String get feedbackTypeProblem => 'Problema';

  @override
  String get feedbackMessage => 'Mensagem';

  @override
  String get feedbackMessageRequired => 'Escreva uma mensagem.';

  @override
  String get feedbackEmail => 'E-mail para resposta (opcional)';

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSent => 'Obrigado! A mensagem foi enviada.';

  @override
  String get feedbackSendError =>
      'Não foi possível enviar a mensagem. Tente novamente.';

  @override
  String get feedbackAttachSettings =>
      'Anexar as definições do meu plano (anonimizadas)';

  @override
  String get feedbackAttachedPreview => 'Enviado com a mensagem:';

  @override
  String get eventAiButton => 'Escrever o meu evento';

  @override
  String get eventAiTitle => 'Descreve o teu evento';

  @override
  String get eventAiHint =>
      'Ex. Maratona da cidade a 15 de março às 9:00, preciso de um mês para me preparar. Dentista na próxima sexta-feira às 17:00.';

  @override
  String get eventAiFilled => 'Preenchido. Verifica e guarda.';

  @override
  String get eventAiNoDate =>
      'Preenchido, mas não havia data: escolhe uma e guarda.';

  @override
  String get eventAiNone =>
      'Não foi encontrado nenhum evento. Tenta com um nome e uma data.';

  @override
  String get eventAiManyTitle => 'Adicionar estes eventos?';

  @override
  String eventAiAdded(int count) {
    return 'Eventos adicionados: $count';
  }

  @override
  String get eventAiChooseDate => 'Escolhe uma data';

  @override
  String get eventAiManual => 'Preencher manualmente';

  @override
  String get eventAiOneTitle => 'Adicionar este evento?';

  @override
  String get eventAiEdit => 'Editar';

  @override
  String get catchUpAllDone => 'Tudo feito';

  @override
  String get catchUpAllSkipped => 'Tudo saltado';

  @override
  String get indicatorWhen => 'Quando';

  @override
  String get indicatorWhenHint => 'O plano só o coloca nestas horas.';

  @override
  String get whenAnyTime => 'A qualquer hora';

  @override
  String get whenMorning => 'Manhã';

  @override
  String get whenAfternoon => 'Tarde';

  @override
  String get whenEvening => 'Noite';

  @override
  String get whenCustom => 'Horas específicas';

  @override
  String get indicatorWhenTooShort =>
      'Estas horas são mais curtas do que uma repetição.';

  @override
  String get indicatorPriority => 'Prioridade neste objetivo';

  @override
  String get indicatorPriorityHint =>
      'Vem antes dos outros indicadores deste objetivo e usa primeiro o seu tempo livre. Os outros objetivos não mudam.';

  @override
  String get settingsSameDay => 'O mesmo dia todos os dias';

  @override
  String get settingsSameDayHint =>
      'Os novos planos mantêm cada indicador à mesma hora do seu último dia semelhante. Quando um termina, outro do mesmo objetivo fica no seu lugar.';

  @override
  String get settingsTheme => 'Aparência';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsContactHint =>
      'Algo não funciona ou tem uma ideia? Leio todas as mensagens.';

  @override
  String feedbackEmailUs(Object email) {
    return 'Prefere email? Escreva para $email';
  }

  @override
  String get feedbackSendByEmail => 'Enviar por email';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'Nenhuma app de email encontrada. O endereço $email foi copiado.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: comentários';

  @override
  String get goalTreeTitle => 'Árvore do objetivo';

  @override
  String get goalTreeOpen => 'Ver a árvore do objetivo';

  @override
  String get goalTreeOpenHint => 'Para onde vais e o que já conseguiste';

  @override
  String get goalTreeStart => 'Início';

  @override
  String get goalTreeReached => 'Conseguido';

  @override
  String get goalTreeHere => 'Estás aqui';

  @override
  String get goalTreeAhead => 'A seguir';

  @override
  String get goalTreeLocked => 'Vem depois do passo atual';

  @override
  String goalTreeIndicator(String name) {
    return 'Indicador: $name';
  }

  @override
  String goalTreeProgress(String done, String total, String unit) {
    return '$done de $total $unit';
  }

  @override
  String goalTreeLeft(String left, String unit) {
    return 'Faltam $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent% do caminho';
  }

  @override
  String get goalTreeHint =>
      'Arrasta para te moveres, aperta para ampliar. Toca num passo para o ver.';

  @override
  String get goalTreeRecenter => 'Ir para onde estás';

  @override
  String get goalTreeShowAll => 'Ver a árvore toda';

  @override
  String get goalTreeNoPath =>
      'Alguns indicadores ainda não têm caminho, por isso o seu ramo só mostra o indicador.';

  @override
  String get goalTreeNoJoins =>
      'Os teus indicadores ainda não se juntam, por isso cada raiz vai direta ao objetivo.';

  @override
  String get goalTreeGenerate => 'Gerar caminho';

  @override
  String get goalTreeGenerated => 'Caminho criado';

  @override
  String get goalTreeRegenerate => 'Gerar o caminho de novo';

  @override
  String get goalTreeFixHint => 'Esta parte serve para ti?';

  @override
  String get goalTreeAlreadyDone => 'Já feito';

  @override
  String get goalTreeTooVague => 'Muito vago, divide';

  @override
  String get goalTreeNotForMe => 'Não é para mim, outra forma';

  @override
  String get goalTreeUpdated => 'Árvore atualizada';

  @override
  String get goalTreeRebuildTitle => 'Decompor o objetivo de novo?';

  @override
  String get goalTreeRebuildBody =>
      'A IA refaz a árvore, da forma mais fácil possível, e as suas partes substituem os indicadores deste objetivo. O progresso registado perde-se.';

  @override
  String get planGoalsChanged =>
      'Os teus objetivos mudaram desde que este plano foi feito, por isso alguns blocos são de passos que já não existem.';

  @override
  String get planGoalsChangedRemake => 'Refazer o plano de hoje';

  @override
  String indicatorBy(String date) {
    return 'até $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent% atrasado';
  }
}
