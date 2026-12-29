// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Calendaria Duastella';

  @override
  String get errorFallback => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get offlineBadge =>
      'Sin conexión · tus datos están guardados en este dispositivo';

  @override
  String get activationRecovery => 'Día de recuperación';

  @override
  String get activationSoft => 'Ritmo suave';

  @override
  String get activationNormal => 'Día normal';

  @override
  String get activationIntense => 'Día intenso';

  @override
  String get activationSprint => 'Modo sprint';

  @override
  String get actionWork => 'Trabajo';

  @override
  String get actionMeeting => 'Reunión';

  @override
  String get actionExercise => 'Ejercicio';

  @override
  String get actionMeal => 'Comida';

  @override
  String get actionLearning => 'Aprendizaje';

  @override
  String get actionAdmin => 'Admin';

  @override
  String get actionCreative => 'Creativo';

  @override
  String get actionRest => 'Descanso';

  @override
  String get actionFree => 'Libre';

  @override
  String get actionCommute => 'Trayecto';

  @override
  String get actionPersonal => 'Personal';

  @override
  String get slotMorning => 'Toda la mañana';

  @override
  String get slotAfternoon => 'Toda la tarde';

  @override
  String get slotEvening => 'Toda la noche';

  @override
  String get slotAllDay => 'Todo el día';

  @override
  String get navToday => 'Hoy';

  @override
  String get navObjectives => 'Objetivos';

  @override
  String get navEvents => 'Eventos';

  @override
  String get navWeek => 'Semana';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get discardChangesTitle => '¿Descartar cambios?';

  @override
  String get discardChangesBody => 'Los cambios sin guardar se perderán.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get discard => 'Descartar';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyModerate => 'Moderada';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get difficultyVeryHard => 'Muy difícil';

  @override
  String get difficultyUnreachable => 'Inalcanzable';

  @override
  String get difficultyTitle => 'Dificultad';

  @override
  String difficultyOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indicadores ya pasaron su fecha límite sin terminar.',
      one: '$count indicador ya pasó su fecha límite sin terminar.',
    );
    return '$_temp0';
  }

  @override
  String difficultyNoFreeTime(Object date) {
    return 'No te queda tiempo libre antes del $date.';
  }

  @override
  String difficultyOverLoad(Object date, Object pct) {
    return 'Hasta el $date necesitas el $pct% de tu tiempo libre: no cabe.';
  }

  @override
  String difficultyLoad(Object date, Object pct) {
    return 'Hasta el $date usarás el $pct% de tu tiempo libre.';
  }

  @override
  String difficultyEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos antes de tus fechas límite',
      one: '$count evento antes de tus fechas límite',
      zero: 'Sin eventos antes de tus fechas límite',
    );
    return '$_temp0';
  }

  @override
  String difficultyEventsReserved(int count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos antes de tus fechas límite ($time reservadas)',
      one: '$count evento antes de tus fechas límite ($time reservadas)',
    );
    return '$_temp0';
  }

  @override
  String difficultyNeededPerDay(Object time) {
    return 'Necesitas $time al día';
  }

  @override
  String difficultyFreePerDay(Object time) {
    return 'Te quedan $time libres al día tras tu horario fijo';
  }

  @override
  String perDay(Object amount) {
    return '$amount/día';
  }

  @override
  String perDaySquared(Object amount) {
    return '$amount/día²';
  }

  @override
  String get ofGoal => 'del objetivo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String progressSpeed(Object value) {
    return 'Velocidad de progreso: $value';
  }

  @override
  String progressAcceleration(Object value) {
    return 'Aceleración de progreso: $value';
  }

  @override
  String get requiredLabel => 'Necesario:';

  @override
  String get onTrack => 'En ritmo';

  @override
  String get behind => 'Retrasado';

  @override
  String get breakdownTitle => 'Plan de hoy';

  @override
  String breakdownShort(Object time) {
    return 'Faltan $time · va lo más urgente';
  }

  @override
  String breakdownNeeded(Object needed, Object free) {
    return 'Necesitas $needed de $free libres';
  }

  @override
  String get breakdownStepTime => 'Tiempo disponible';

  @override
  String breakdownMaxActive(Object level, Object time) {
    return '$level: máx. $time activas';
  }

  @override
  String get breakdownStepReps => 'Repeticiones de hoy';

  @override
  String get breakdownNothingDue => 'Nada pendiente hoy';

  @override
  String breakdownRepsLine(
      Object name, Object reps, Object remaining, Object deadline) {
    return '$name: $reps (faltan $remaining, $deadline)';
  }

  @override
  String get breakdownStepNeeded => 'Tiempo necesario';

  @override
  String breakdownTotal(Object time) {
    return 'Total: $time';
  }

  @override
  String get breakdownStepEvents => 'Eventos';

  @override
  String get breakdownNoEvents => 'Ninguno hoy';

  @override
  String breakdownEventReserved(Object name, Object time) {
    return '$name: $time reservados';
  }

  @override
  String breakdownEventNoDuration(Object name) {
    return '$name: sin duración, tú encuentras el hueco';
  }

  @override
  String breakdownEventPrep(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preparar $name (en $count días)',
      one: 'Preparar $name (en $count día)',
    );
    return '$_temp0';
  }

  @override
  String breakdownEventPostActions(Object name) {
    return 'Acciones pendientes de $name';
  }

  @override
  String get breakdownStepFixed => 'Horario fijo';

  @override
  String get breakdownNoFixed => 'Sin horario fijo';

  @override
  String breakdownDeadlinePassed(Object date) {
    return 'venció el $date';
  }

  @override
  String get breakdownDeadlineToday => 'vence hoy';

  @override
  String breakdownDeadlineUntil(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hasta el $date, $count días',
      one: 'hasta el $date, $count día',
    );
    return '$_temp0';
  }

  @override
  String get breakdownFreeForIndicators => 'Libre para indicadores';

  @override
  String breakdownMinusEvents(Object time) {
    return '$time eventos';
  }

  @override
  String breakdownMinusFixed(Object time) {
    return '$time fijo';
  }

  @override
  String breakdownNotEnough(Object time) {
    return 'No hay tiempo suficiente: faltan $time, va primero lo más urgente';
  }

  @override
  String breakdownAllFits(Object time) {
    return 'Todo cabe, sobran $time';
  }

  @override
  String get blockMarkDone => 'Marcar como hecho';

  @override
  String get blockMoveLater => 'Mover a más tarde';

  @override
  String blockMoveLaterRequest(Object label) {
    return 'Mueve \"$label\" a más tarde';
  }

  @override
  String get blockSkip => 'Saltar este bloque';

  @override
  String blockSkipRequest(Object label) {
    return 'Elimina el bloque \"$label\" y rellena el hueco';
  }

  @override
  String get templatesLoadError =>
      'Error al cargar semanas tipo. Inténtalo de nuevo.';

  @override
  String get templatesTitle => 'Semana tipo';

  @override
  String get templatesSubtitle => 'Tu semana de referencia';

  @override
  String get templatesNew => 'Nueva semana tipo';

  @override
  String get templatesEmpty => 'Sin semanas tipo.';

  @override
  String get templatesEmptyHint =>
      'Marca tus compromisos fijos; el plan diario nunca los pisará.';

  @override
  String get objectivesLoadError =>
      'Error al cargar objetivos. Inténtalo de nuevo.';

  @override
  String get objectivesCreateWithAi => 'Crear con IA';

  @override
  String get objectivesNew => 'Nuevo objetivo';

  @override
  String get objectivesEmpty => 'Sin objetivos aún.';

  @override
  String get objectivesEmptyHint => 'Define una meta medible con fecha límite.';

  @override
  String get objectivesWriteSeveralWithAi => 'Escribir varios con IA';

  @override
  String get planMonthly => 'Mensual';

  @override
  String get planMonthlyPrice => '4,99 € / mes';

  @override
  String get planMonthlyDetail => 'Cancela cuando quieras.';

  @override
  String get planYearly => 'Anual';

  @override
  String get planYearlyPrice => '39,99 € / año';

  @override
  String get planYearlyDetail => 'Equivale a 3,33 € al mes.';

  @override
  String get planYearlyBadge => 'Ahorra 33 %';

  @override
  String get planLifetime => 'De por vida';

  @override
  String get planLifetimePrice => '99,99 € una vez';

  @override
  String get planLifetimeDetail => 'Un solo pago, sin renovaciones.';

  @override
  String get premiumBenefit1 => 'Planes diarios con IA sin límite';

  @override
  String get premiumBenefit2 => 'Sugerencias cuando un objetivo se retrasa';

  @override
  String get premiumFreePromise =>
      'Toda la planificación y los recordatorios seguirán siendo gratis para siempre. Premium solo cubre la IA alojada de DuaStella.';

  @override
  String get premiumActivated => '¡Premium activado! Gracias.';

  @override
  String get premiumNoPaymentYet =>
      'Aún no consta ningún pago. Si acabas de pagar, espera unos segundos.';

  @override
  String get premiumCheckFailed =>
      'No se pudo comprobar la suscripción. Revisa tu conexión.';

  @override
  String get premiumCompleteInBrowser =>
      'Completa el pago en el navegador y vuelve a la app para activarlo.';

  @override
  String get premiumLinkCopied =>
      'No se pudo abrir el navegador. Enlace de pago copiado al portapapeles.';

  @override
  String get premiumPaymentFailed =>
      'No se pudo completar el pago. Inténtalo de nuevo.';

  @override
  String get premiumPending =>
      'Google Play está esperando el pago. Premium se activará en cuanto se complete.';

  @override
  String get premiumOtherAccount =>
      'Esta compra pertenece a otra cuenta de DuaStella. Inicia sesión con esa cuenta para usarla.';

  @override
  String get premiumStoreUnavailable =>
      'Google Play no está disponible en este dispositivo.';

  @override
  String get premiumManage => 'Gestionar';

  @override
  String get premiumActive => 'Premium activo';

  @override
  String get premiumThanks => 'Gracias por apoyar Calendaria Duastella.';

  @override
  String premiumThanksPlan(Object plan) {
    return 'Plan $plan. Gracias por apoyar Calendaria Duastella.';
  }

  @override
  String get premiumTitle => 'Calendaria Duastella Premium';

  @override
  String get premiumHeadline =>
      'Convierte tus objetivos en repeticiones diarias.';

  @override
  String get processing => 'Procesando…';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get checking => 'Comprobando…';

  @override
  String get premiumAlreadyPaid => 'Ya he pagado: comprobar suscripción';

  @override
  String get aiModelEmpty => 'El modelo no puede estar vacío.';

  @override
  String get aiSavedMissingKey =>
      'Configuración guardada. Falta la clave de API para usar la IA.';

  @override
  String get settingsSaved => 'Configuración guardada';

  @override
  String get saveError => 'Error al guardar. Inténtalo de nuevo.';

  @override
  String get settingsLoadError => 'Error al cargar la configuración.';

  @override
  String get retry => 'Reintentar';

  @override
  String get aiProviderTitle => 'Proveedor de IA';

  @override
  String get saving => 'Guardando…';

  @override
  String get save => 'Guardar';

  @override
  String aiApiKeyLabel(Object provider) {
    return 'API Key de $provider';
  }

  @override
  String get aiModelLabel => 'Modelo';

  @override
  String get settingsWindowError =>
      'La hora de fin del día debe ser posterior a la de inicio.';

  @override
  String get settingsUsableHours => 'Horas usables';

  @override
  String get settingsDefaultActivation => 'Activación por defecto';

  @override
  String get settingsAdvanced => 'Opciones avanzadas';

  @override
  String get settingsContextSwitches => 'Cambios de registro';

  @override
  String settingsMaxPerDay(Object count) {
    return 'Máximo por día: $count';
  }

  @override
  String settingsTransitionBuffer(Object minutes) {
    return 'Buffer de transición: $minutes min';
  }

  @override
  String get settingsEnergy => 'Energía';

  @override
  String get settingsPeakStart => 'Pico inicio';

  @override
  String get settingsPeakEnd => 'Pico fin';

  @override
  String get settingsValleyStart => 'Valle inicio';

  @override
  String get settingsValleyEnd => 'Valle fin';

  @override
  String get active => 'Activo';

  @override
  String get templateWhatTitle => '¿Qué vas a hacer?';

  @override
  String get templateWhatHint => 'p. ej. Estudiar para el examen';

  @override
  String get next => 'Siguiente';

  @override
  String get category => 'Categoría';

  @override
  String get back => 'Atrás';

  @override
  String get templateWhenTitle => '¿A qué hora?';

  @override
  String get start => 'Inicio';

  @override
  String get end => 'Fin';

  @override
  String get endAfterStart => 'La hora de fin debe ser posterior al inicio';

  @override
  String templateOverlaps(Object days) {
    return 'Se solapa con un bloque existente: $days';
  }

  @override
  String get templateRepeatOn => 'Repetir en:';

  @override
  String get confirm => 'Confirmar';

  @override
  String get templateNameRequired =>
      'El nombre de la semana tipo es obligatorio.';

  @override
  String get templateDeleteTitle => '¿Borrar semana?';

  @override
  String templateDeleteBody(Object name) {
    return 'Se eliminará \"$name\" y todos sus bloques para siempre.';
  }

  @override
  String get delete => 'Borrar';

  @override
  String get templateDeleteError =>
      'Error al eliminar semana tipo. Inténtalo de nuevo.';

  @override
  String get templateNameHint => 'Nombre de la semana tipo…';

  @override
  String get templateDeleteTooltip => 'Eliminar semana tipo';

  @override
  String get templateNoBlocks => 'Sin bloques este día';

  @override
  String get templateNoBlocksHint =>
      'Pulsa \"Nuevo bloque\" para añadir tus compromisos fijos.';

  @override
  String get templateDeleteBlock => 'Eliminar bloque';

  @override
  String get templateNewBlock => 'Nuevo bloque';

  @override
  String get eventsLoadError => 'Error al cargar eventos. Inténtalo de nuevo.';

  @override
  String get eventsSubtitle => 'Fechas importantes del año';

  @override
  String get eventsNew => 'Nuevo evento';

  @override
  String get eventsEmpty => 'Sin eventos anuales';

  @override
  String get eventsEmptyHint =>
      'Añade cumpleaños, aniversarios\ny otras fechas recurrentes.';

  @override
  String eventsPrepDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días de preparación',
      one: '$count día de preparación',
    );
    return '$_temp0';
  }

  @override
  String eventsActionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acciones',
      one: '$count acción',
    );
    return '$_temp0';
  }

  @override
  String get eventNewPostAction => 'Nueva acción posterior';

  @override
  String get description => 'Descripción';

  @override
  String get eventPostActionHint => 'p. ej. Enviar agradecimiento';

  @override
  String get eventDeadlineHours => 'Plazo (horas)';

  @override
  String get enterNumberAboveZero => 'Introduce un número mayor que 0';

  @override
  String get eventActionType => 'Tipo de acción';

  @override
  String get add => 'Añadir';

  @override
  String get eventDelete => 'Eliminar evento';

  @override
  String deleteConfirmBody(Object name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String get remove => 'Eliminar';

  @override
  String get deleteError => 'Error al eliminar. Inténtalo de nuevo.';

  @override
  String get eventEdit => 'Editar evento';

  @override
  String get name => 'Nombre';

  @override
  String get eventNameHint => 'p. ej. Reunión anual';

  @override
  String get requiredField => 'Obligatorio';

  @override
  String get eventDate => 'Fecha';

  @override
  String get eventAnnual => 'Cada año';

  @override
  String get eventOneOff => 'Solo una vez';

  @override
  String get eventsSearchNow => 'Buscar eventos ahora';

  @override
  String eventsSearchDone(int count) {
    return 'Eventos sugeridos encontrados: $count';
  }

  @override
  String get eventsSearchNoObjectives =>
      'Añade primero un objetivo para buscar eventos relacionados.';

  @override
  String get eventsSearchLimit =>
      'Has alcanzado el límite de búsquedas de eventos. Inténtalo más tarde.';

  @override
  String get settingsEventLocation => 'Ubicación para eventos';

  @override
  String get settingsCity => 'Ciudad';

  @override
  String get settingsCityHint => 'p. ej. Madrid';

  @override
  String get settingsOnlineOnly => 'Solo eventos online';

  @override
  String get eventsSearchError =>
      'No se pudieron buscar eventos. Inténtalo de nuevo.';

  @override
  String get eventsSuggested => 'Sugeridos';

  @override
  String get eventsSuggestedAdd => 'Añadir';

  @override
  String get eventsSuggestedAdded => 'Evento añadido a tus eventos';

  @override
  String get eventsSuggestedAddError => 'No se pudo añadir el evento.';

  @override
  String get eventsSuggestedOpenLink => 'Abrir enlace';

  @override
  String get eventsSuggestedOpenError => 'No se pudo abrir el enlace.';

  @override
  String get eventSlot => 'Franja del día';

  @override
  String get eventSlotHelper => 'Bloquea esa parte del día en el plan.';

  @override
  String get eventNoSlot => 'Sin franja';

  @override
  String get duration => 'Duración';

  @override
  String get eventDurationHelper =>
      'Se reserva ese tiempo en el plan del día. Sin duración: tú encuentras el hueco.';

  @override
  String get noDuration => 'Sin duración';

  @override
  String get eventDurationCustom => 'Personalizada…';

  @override
  String get durationHoursLabel => 'Horas';

  @override
  String get durationMinutesLabel => 'Minutos';

  @override
  String get eventDurationInvalid => 'Pon una duración entre 1 min y 24 h';

  @override
  String get eventPrepDaysLabel => 'Días de preparación';

  @override
  String get enterNumberAtLeastZero => 'Introduce un número ≥ 0';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get goalColor => 'Color del objetivo';

  @override
  String get eventMinActivation => 'Nivel mínimo de activación';

  @override
  String get eventNoMinimum => 'Sin mínimo';

  @override
  String get notes => 'Notas';

  @override
  String get eventPostActions => 'Acciones posteriores';

  @override
  String eventHoursAfter(Object hours) {
    return '${hours}h después';
  }

  @override
  String get eventDeletePostAction => 'Eliminar acción posterior';

  @override
  String get eventAddPostAction => 'Añadir acción posterior';

  @override
  String get upcomingLoadError =>
      'Error al cargar los próximos meses. Inténtalo de nuevo.';

  @override
  String get upcomingTitle => 'Próximos meses';

  @override
  String get upcomingLegendEvent => 'Evento';

  @override
  String get upcomingLegendPlan => 'Plan guardado';

  @override
  String get upcomingLegendFinish => 'Indicador completado';

  @override
  String upcomingFinishesOn(Object date) {
    return 'Completa sus repeticiones el $date';
  }

  @override
  String get upcomingNoEvents => 'Sin eventos este mes';

  @override
  String get builderNoneFound =>
      'No encontré objetivos en el texto. Prueba a contar un poco más de cada uno.';

  @override
  String get builderIntro =>
      'Escribe tus objetivos como te salgan: uno por línea o todos juntos. La IA crea cada uno con sus indicadores.';

  @override
  String get builderHint =>
      'Perder 5 kg antes del verano\nLeer 12 libros este año\nAprender a nadar crol';

  @override
  String get builderCreating => 'Creando…';

  @override
  String get builderCreate => 'Crear objetivos';

  @override
  String get builderReviewIntro =>
      'Quita los que no quieras. Podrás editar cada uno después.';

  @override
  String builderCreateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crear $count objetivos',
      one: 'Crear $count objetivo',
    );
    return '$_temp0';
  }

  @override
  String get builderRewrite => 'Volver a escribir';

  @override
  String get builderRemove => 'Quitar objetivo';

  @override
  String untilDate(Object date) {
    return 'hasta $date';
  }

  @override
  String get stepByStep => 'Por pasos';

  @override
  String pacingOverdue(Object amount, Object name) {
    return 'Plazo vencido — te faltan $amount de \"$name\".';
  }

  @override
  String pacingNeeded(Object amount, Object name) {
    return 'Necesitas $amount/día en \"$name\" para llegar a tiempo.';
  }

  @override
  String get reloadError => 'Error al recargar. Inténtalo de nuevo.';

  @override
  String get valueLogged => 'Valor registrado';

  @override
  String get invalidNumber => 'Número inválido';

  @override
  String get indicatorUpdated => 'Indicador actualizado';

  @override
  String get objectiveDelete => 'Eliminar objetivo';

  @override
  String objectiveDeleteBody(Object name) {
    return '¿Eliminar \"$name\", sus indicadores y todo su historial?';
  }

  @override
  String get objectiveEdit => 'Editar objetivo';

  @override
  String get logProgress => 'Registrar progreso';

  @override
  String get value => 'Valor';

  @override
  String get enterValue => 'Introduce un valor';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get indicators => 'Indicadores';

  @override
  String stepNumber(Object number) {
    return 'Paso $number';
  }

  @override
  String get currentLabel => 'Actual:';

  @override
  String get history => 'Historial';

  @override
  String get noEntriesYet => 'Sin registros aún';

  @override
  String get currentValue => 'Valor actual';

  @override
  String afterStep(Object name) {
    return 'Después de: $name';
  }

  @override
  String get completed => 'Completado';

  @override
  String get currentStep => 'Paso actual';

  @override
  String otherwiseDelays(Object name) {
    return 'Si no, retrasa \"$name\".';
  }

  @override
  String get metricDeadlineAfterObjective =>
      'La fecha límite del indicador no puede ser posterior a la del objetivo';

  @override
  String get addAtLeastOneIndicator =>
      'Añade al menos un indicador para poder guardar el objetivo';

  @override
  String get duplicateIndicatorNames => 'Hay indicadores con el mismo nombre';

  @override
  String get fillBeforeGenerating =>
      'Rellena nombre, unidad y objetivo antes de generar.';

  @override
  String get goalMustBeNumber => 'El objetivo debe ser un número válido.';

  @override
  String get replaceIndicatorsTitle => '¿Reemplazar indicadores?';

  @override
  String get replaceIndicatorsBody =>
      'Esto reemplazará los indicadores actuales con los que sugiera la IA.';

  @override
  String get replace => 'Reemplazar';

  @override
  String get theGoal => 'El objetivo';

  @override
  String get objectiveNameHint => 'Tener abs, €50k, Pareja…';

  @override
  String get objectiveDescriptionHint =>
      '¿Qué cambia en tu vida este objetivo?';

  @override
  String get unit => 'Unidad';

  @override
  String get unitHint => '€, kg, /10…';

  @override
  String get goalLabel => 'Objetivo';

  @override
  String get mustBeAboveZero => 'Debe ser mayor que 0';

  @override
  String get deadline => 'Fecha límite';

  @override
  String get initialValue => 'Valor inicial';

  @override
  String get initialValueHint =>
      'Opcional — registra el punto de partida ahora.';

  @override
  String get ai => 'IA';

  @override
  String get indicatorsHint =>
      'Acciones que hacen inevitable que tu objetivo se cumpla.';

  @override
  String get noIndicatorsWarning =>
      'Sin indicadores — el plan no sabrá qué programar.';

  @override
  String get stepByStepHint =>
      'Uno tras otro, en este orden: el siguiente empieza al terminar el anterior.';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get createGoal => 'Crear objetivo';

  @override
  String indicatorNumber(Object number) {
    return 'Indicador $number';
  }

  @override
  String get moveStepUp => 'Subir paso';

  @override
  String get moveStepDown => 'Bajar paso';

  @override
  String get deleteIndicator => 'Eliminar indicador';

  @override
  String get indicatorNameHint => '10.000 problemas de ajedrez';

  @override
  String get actionDescription => 'Descripción de la acción';

  @override
  String get actionDescriptionHint =>
      'Resolver problemas de táctica en Lichess';

  @override
  String get indicatorUnitHint => 'problemas, libros…';

  @override
  String get total => 'Total';

  @override
  String get invalid => 'Inválido';

  @override
  String get current => 'Actual';

  @override
  String get minutesPerUnit => 'Minutos por unidad';

  @override
  String get minutesPerUnitHint => 'p. ej. 3 min por problema';

  @override
  String get indicatorDeadline => 'Fecha límite del indicador';

  @override
  String get oncePerDay => 'Una vez al día';

  @override
  String get oncePerDayHint =>
      'Como mucho una repetición al día, para hábitos diarios como beber 2 l de agua';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingWelcomeTitle =>
      'Te damos la bienvenida a Calendaria Duastella';

  @override
  String get settingsShowIntro => 'Ver la introducción';

  @override
  String get accountTitle => 'Cuenta';

  @override
  String get accountSignedOut =>
      'Opcional. Necesaria para Premium, para que funcione en todos tus dispositivos.';

  @override
  String get accountSignIn => 'Iniciar sesión';

  @override
  String get accountSignOut => 'Cerrar sesión';

  @override
  String get accountDelete => 'Eliminar cuenta';

  @override
  String get accountDeleteConfirm =>
      '¿Eliminar tu cuenta? Si tienes una suscripción Premium activa, se cancela, y tu cuenta se borra del servidor. Tus planes se quedan en este dispositivo.';

  @override
  String get accountDeleted => 'Cuenta eliminada.';

  @override
  String get accountDeleteError =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo.';

  @override
  String accountSignedInAs(Object email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get signInIntro =>
      'Entra con tu email y tu contraseña. ¿Es tu primera vez? Elige una contraseña de al menos 8 caracteres y crea tu cuenta.';

  @override
  String get signInEmail => 'Email';

  @override
  String get signInSendCode => 'Enviar código';

  @override
  String signInCodeSent(Object email) {
    return 'Hemos enviado un código de 6 dígitos a $email. Escríbelo abajo.';
  }

  @override
  String get signInCode => 'Código de 6 dígitos';

  @override
  String get signInResend => 'Enviar un código nuevo';

  @override
  String get signInChangeEmail => 'Usar otro email';

  @override
  String get signInErrorEmail => 'Escribe un email válido.';

  @override
  String get signInErrorCode => 'El código no es correcto o ha caducado.';

  @override
  String get signInErrorTooSoon =>
      'Espera un minuto antes de pedir otro código.';

  @override
  String get signInErrorTooMany =>
      'Demasiados intentos. Pide un código nuevo más tarde.';

  @override
  String get signInErrorUnavailable =>
      'Ahora mismo no se puede iniciar sesión. Inténtalo más tarde.';

  @override
  String get signInErrorNetwork =>
      'No se pudo conectar con el servidor. Revisa tu conexión.';

  @override
  String get signInPassword => 'Contraseña';

  @override
  String get signInCreateAccount => 'Crear cuenta';

  @override
  String get signInUseCode => 'Prefiero recibir un código por email';

  @override
  String get signInErrorPassword => 'Email o contraseña incorrectos.';

  @override
  String get signInErrorPasswordLength =>
      'La contraseña necesita al menos 8 caracteres.';

  @override
  String get signInErrorExists =>
      'Ya existe una cuenta con este email. Entra con su contraseña.';

  @override
  String get premiumSignInNeeded =>
      'Inicia sesión para usar Premium: se queda en tu cuenta, en todos tus dispositivos.';

  @override
  String get onboardingWelcomeText =>
      'DuaStella organiza tu día a partir de tus objetivos, tus fechas, tu rutina y tu energía. Usa IA para crear tus planes.';

  @override
  String get howtoWelcomeText =>
      'Así se usa, en 3 pasos rápidos: escribe tus objetivos, pon tu semana fija y añade tus eventos del año. Después la app te planifica cada día.';

  @override
  String get howtoObjectivesTitle => '1. Escribe tus objetivos';

  @override
  String howtoObjectivesText(Object tab) {
    return 'En «$tab» escribes lo que quieres conseguir y para cuándo, por ejemplo «leer 12 libros antes de diciembre». La app calcula cuánto hacer cada día.';
  }

  @override
  String get howtoWeekTitle => '2. Pon tu semana fija';

  @override
  String howtoWeekText(Object tab) {
    return 'En «$tab» pones tu semana fija: trabajo, clases, gimnasio, familia… Cada plan del día respeta esos horarios.';
  }

  @override
  String get howtoEventsTitle => '3. Añade tus eventos del año';

  @override
  String howtoEventsText(Object tab) {
    return 'En «$tab» añades cumpleaños, exámenes o renovaciones. La app te prepara antes y te recuerda lo que toca después.';
  }

  @override
  String get howtoTodayTitle => 'Tu plan, cada día';

  @override
  String howtoTodayText(Object tab, Object button) {
    return 'En «$tab» tienes el plan del día: pulsa «$button», marca cada bloque al terminarlo y ajústalo cuando cambien los planes.';
  }

  @override
  String get howtoNotifTitle => 'Recordatorios';

  @override
  String get howtoNotifText =>
      'Permite las notificaciones y la app te avisará al empezar cada bloque de tu plan.';

  @override
  String get howtoNotifAllow => 'Permitir notificaciones';

  @override
  String get howtoNotifAllowed => 'Notificaciones permitidas.';

  @override
  String get howtoNotifLater =>
      'Puedes activar los recordatorios más tarde en Ajustes.';

  @override
  String get howtoAccountTitle => 'Tu cuenta (opcional)';

  @override
  String get howtoAccountText =>
      'Puedes usar la app sin cuenta. Para Premium (planes con IA y eventos reales para tus objetivos), crea una cuenta gratis con Google o con tu email.';

  @override
  String get howtoStartSetup => 'Empezar a configurar';

  @override
  String guideStepOf(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get guideObjectivesTitle => 'Escribe aquí tus objetivos';

  @override
  String get guideObjectivesText =>
      'Pulsa + arriba y escribe lo que quieres conseguir y para cuándo.';

  @override
  String get guideEventsTitle => 'Pon aquí tus eventos del año';

  @override
  String get guideEventsText =>
      'Pulsa + arriba y añade cumpleaños, exámenes o renovaciones.';

  @override
  String get guideTodayStepTitle => 'Crea tu día';

  @override
  String guideTodayStepText(String button) {
    return 'Pulsa «$button» y la app hará el plan de hoy con todo lo que has configurado.';
  }

  @override
  String get guideTodayTitle => '¡Todo listo!';

  @override
  String guideTodayText(Object tab, Object button) {
    return 'Esto es «$tab»: pulsa «$button» para tener el plan de hoy. Te avisaremos cuando empiece cada cosa.';
  }

  @override
  String get guideWaiting => 'Añade al menos uno para seguir.';

  @override
  String get guideSkipStep => 'Saltar';

  @override
  String get guideDone => 'Hecho';

  @override
  String get guideExit => 'Cerrar la guía';

  @override
  String get settingsWakeTime => 'Hora de levantarte';

  @override
  String get settingsBedTime => 'Hora de acostarte';

  @override
  String get settingsPlanFrom => 'Planificar desde';

  @override
  String get settingsPlanUntil => 'Planificar hasta';

  @override
  String get settingsWindowOutsideDay =>
      'Las horas planificables deben estar entre la hora de levantarte y la de acostarte.';

  @override
  String get guideObjectivesWaiting =>
      'Añade un objetivo con fecha límite y métrica para seguir.';

  @override
  String get settingsNotifications => 'Recordatorios';

  @override
  String get settingsNotificationsHint =>
      'Una notificación cuando empieza cada bloque de tu plan.';

  @override
  String get settingsCalendarSync => 'Sincronizar calendarios';

  @override
  String get settingsCalendarSyncHint =>
      'Desactivado por defecto. Usa los calendarios de Google, Apple u Outlook de este móvil.';

  @override
  String get settingsCalendarRead => 'Leer mis calendarios';

  @override
  String get settingsCalendarReadHint =>
      'Tu plan nunca se solapa con tus reuniones.';

  @override
  String get settingsCalendarWrite =>
      'Escribir el plan en un calendario DuaStella';

  @override
  String get settingsCalendarCleanupTitle => '¿Borrar el calendario DuaStella?';

  @override
  String get settingsCalendarCleanupBody =>
      'El plan ya no se escribe en él. ¿Borrar el calendario DuaStella y sus eventos de este móvil? Tus otros calendarios no se modifican.';

  @override
  String get settingsCalendarCleanupKeep => 'Conservarlo';

  @override
  String get settingsCalendarWriteHint =>
      'Tus otros calendarios nunca se modifican.';

  @override
  String get settingsCalendarPick => 'Calendarios que revisar';

  @override
  String get settingsCalendarNoAccess =>
      'Sin acceso a tus calendarios. Toca para permitirlo.';

  @override
  String get todayExternalEventLabel => 'Evento del calendario';

  @override
  String get blockEventLabel => 'Evento';

  @override
  String get todayExternalEventBusy => 'Ocupado';

  @override
  String get settingsCoachMode => 'Coach amable';

  @override
  String get settingsCoachModeHint =>
      'Para cuando cuesta empezar: un aviso 5 minutos antes de cada bloque y un \"¿sigues con ello?\" al terminar.';

  @override
  String get syncKeyTitle => 'Cifrado de la sincronización';

  @override
  String get syncKeySignedOut =>
      'Inicia sesión para activar la sincronización cifrada de extremo a extremo entre tus dispositivos.';

  @override
  String get syncKeyNone =>
      'Tus datos se cifran en este dispositivo antes de sincronizarse, con una clave que solo tienen tus dispositivos. Crea la clave en tu primer dispositivo y luego introduce la misma en los demás.';

  @override
  String get syncKeyCreate => 'Crear clave';

  @override
  String get syncKeyEnter => 'Ya tengo una clave';

  @override
  String syncKeyActive(Object fingerprint) {
    return 'Clave configurada en este dispositivo · huella $fingerprint. Todos los dispositivos con la misma clave muestran la misma huella.';
  }

  @override
  String get syncKeyMemoryOnly =>
      'Este dispositivo no pudo guardar la clave de forma segura. Vuelve a introducirla después de reiniciar la app.';

  @override
  String get syncKeyOffline =>
      'Sin conexión. La clave se queda en este dispositivo y se usará cuando vuelvas a estar en línea.';

  @override
  String get syncKeyRemove => 'Quitar la clave de este dispositivo';

  @override
  String get syncKeyRemoveConfirm =>
      'La sincronización se detiene en este dispositivo hasta que vuelvas a introducir la clave. Tus datos aquí no se borran.';

  @override
  String syncKeyCreateIntro(Object count) {
    return 'Este es tu código de recuperación. Apúntalo o guárdalo en un gestor de contraseñas: lo necesitarás en tus otros dispositivos y nadie, ni siquiera nosotros, puede recuperarlo. Puedes sustituirlo por tu propia frase de contraseña de al menos $count caracteres.';
  }

  @override
  String get syncKeyEnterIntro =>
      'Introduce el código de recuperación o la frase de contraseña que creaste en tu primer dispositivo.';

  @override
  String get syncKeyField => 'Código de recuperación o frase de contraseña';

  @override
  String get syncKeyCopy => 'Copiar';

  @override
  String get syncKeyCopied => 'Copiado';

  @override
  String get syncKeySavedCheck => 'Lo he guardado en un lugar seguro';

  @override
  String syncKeyTooShort(Object count) {
    return 'Usa al menos $count caracteres.';
  }

  @override
  String get syncKeyDeriving => 'Creando la clave…';

  @override
  String get syncKeyError => 'No se pudo crear la clave. Inténtalo de nuevo.';

  @override
  String get syncTitle => 'Sincronización';

  @override
  String get syncSwitchHint =>
      'Cifra tus planes, objetivos, eventos y ajustes en este dispositivo y sincronízalos con tus otros dispositivos.';

  @override
  String get syncNever => 'Aún no sincronizado';

  @override
  String syncLastSync(Object time) {
    return 'Última sincronización: $time';
  }

  @override
  String get syncSyncing => 'Sincronizando…';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String syncPending(Object count) {
    return 'Cambios pendientes de enviar: $count';
  }

  @override
  String get syncSignedOut =>
      'Inicia sesión para sincronizar entre tus dispositivos.';

  @override
  String get syncNeedsKey =>
      'Configura la clave de sincronización más abajo para empezar a sincronizar.';

  @override
  String get syncOffline =>
      'Sin conexión. Tus cambios se guardan en este dispositivo y se enviarán cuando vuelvas a estar en línea.';

  @override
  String syncWrongKey(Object count) {
    return 'Cambios de otro dispositivo que no se pudieron descifrar: $count. Comprueba que todos los dispositivos muestran la misma huella de la clave.';
  }

  @override
  String get syncStorageFull =>
      'El almacenamiento de sincronización de tu cuenta está lleno.';

  @override
  String get syncServerError =>
      'La sincronización falló. Se volverá a intentar en breve.';

  @override
  String get privacyHeadline => 'Tus datos son tuyos';

  @override
  String get privacyOfflineTitle => 'Funciona sin conexión';

  @override
  String get privacyOfflineText =>
      'Toda la app funciona en tu dispositivo. Planifica tu día, edita tus metas y recibe recordatorios sin conexión; los cambios se sincronizan cuando vuelves a estar en línea.';

  @override
  String get privacySyncTitle => 'Sincroniza en privado';

  @override
  String get privacySyncText =>
      'Tu móvil, tu ordenador y tu navegador comparten los mismos planes, con cifrado de extremo a extremo y una clave que solo tienen tus dispositivos. Nuestro servidor guarda datos que no puede leer.';

  @override
  String get privacyKeyTitle => 'Tu clave de IA nunca sale de tu dispositivo';

  @override
  String get privacyKeyText =>
      'Usa tu propia clave de IA: se guarda en el almacenamiento seguro de tu dispositivo y solo va a tu proveedor de IA, nunca a nuestro servidor ni a la sincronización.';

  @override
  String get signInTitle => 'Iniciar sesión o crear cuenta';

  @override
  String get signInAccountIntro =>
      'Crear la cuenta e iniciar sesión es el mismo paso: la primera vez se crea tu cuenta. Tus planes se quedan en este móvil.';

  @override
  String get signInWithGoogle => 'Continuar con Google';

  @override
  String get signInOr => 'o';

  @override
  String get signInWithEmail => 'Continuar con email';

  @override
  String get notifChannelName => 'Recordatorios del plan';

  @override
  String get notifChannelDescription =>
      'Una notificación cuando empieza cada bloque de tu plan del día.';

  @override
  String get notifDefaultTitle => 'Toca tu siguiente bloque';

  @override
  String notifBody(Object start, Object end) {
    return 'Ahora: $start–$end';
  }

  @override
  String notifHeadsUpTitle(Object task) {
    return 'Empieza en 5 min: $task';
  }

  @override
  String get notifStillOnItTitle => '¿Sigues con ello?';

  @override
  String get notifActionDone => 'Hecho';

  @override
  String get notifActionMoveLater => 'Mover a más tarde';

  @override
  String get progressAndDate => 'Progreso y fecha';

  @override
  String get planLoadError => 'Error al cargar el plan. Inténtalo de nuevo.';

  @override
  String get pickDay => 'Elegir día';

  @override
  String get blockStateSaveError =>
      'Error al guardar el estado del bloque. Inténtalo de nuevo.';

  @override
  String get indicatorProgressSaveError =>
      'Error al guardar el progreso del indicador. Inténtalo de nuevo.';

  @override
  String get dataLoadError => 'Error al cargar datos. Inténtalo de nuevo.';

  @override
  String get generatePlanToday => 'Generar plan de hoy';

  @override
  String generatePlanForDate(Object date) {
    return 'Generar plan del $date';
  }

  @override
  String get activationLevel => 'Nivel de activación';

  @override
  String get noWeekTemplate => 'Sin semana tipo';

  @override
  String get restrictionsToday => 'Restricciones de hoy (opcional)';

  @override
  String restrictionsForDate(Object date) {
    return 'Restricciones del $date (opcional)';
  }

  @override
  String get restrictionsHint =>
      'Ej: Sin reuniones antes de las 10… (lo lee la IA)';

  @override
  String get generatePlan => 'Generar plan';

  @override
  String get startOverTitle => '¿Empezar de cero?';

  @override
  String get startOverBody => 'Se reemplazará el plan actual.';

  @override
  String get previousDay => 'Día anterior';

  @override
  String get nextDay => 'Día siguiente';

  @override
  String get noPlanToday => 'Sin plan para hoy';

  @override
  String noPlanForDate(Object date) {
    return 'Sin plan del $date';
  }

  @override
  String get noPlanHint => 'Genera un plan personalizado\npara empezar el día.';

  @override
  String get generating => 'Generando…';

  @override
  String get generateMyPlanToday => 'Generar mi plan de hoy';

  @override
  String generateMyPlanForDate(Object date) {
    return 'Generar mi plan del $date';
  }

  @override
  String timeRemaining(Object time) {
    return 'Quedan $time de plan';
  }

  @override
  String blocksDone(int total, Object done) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done de $total bloques',
      one: '$done de $total bloque',
    );
    return '$_temp0';
  }

  @override
  String get doesNotFitToday => 'No caben hoy';

  @override
  String get addError => 'Error al añadir. Inténtalo de nuevo.';

  @override
  String get onlyTodayBlocks => 'Solo puedes marcar bloques de hoy.';

  @override
  String get howThisScheduleWasMade => 'Cómo se hizo este horario';

  @override
  String get adjusting => 'Ajustando…';

  @override
  String get adjustPlan => 'Ajustar plan';

  @override
  String get adjustHint =>
      'Ej: Mueve el ejercicio a la tarde, añade una siesta…';

  @override
  String get applyAdjustment => 'Aplicar ajuste';

  @override
  String get startOver => 'Empezar de cero';

  @override
  String warnFixedOverlapRemoved(Object description, Object time) {
    return 'Un bloque se solapó con el compromiso fijo (\"$description\", $time) y fue eliminado.';
  }

  @override
  String warnFixedRestored(Object description, Object time) {
    return 'Un compromiso fijo (\"$description\", $time) fue movido, acortado o eliminado por la IA; se restauró automáticamente.';
  }

  @override
  String warnScheduleFull(Object name, Object minutes) {
    return 'Hoy tu horario está completo: busca un hueco para \"$name\" ($minutes min).';
  }

  @override
  String warnDroppedBlocks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se quitaron $count bloques que no eran de tus indicadores.',
      one: 'Se quitó $count bloque que no era de tus indicadores.',
    );
    return '$_temp0';
  }

  @override
  String errorMissingApiKey(Object provider) {
    return 'No hay una clave de API configurada para $provider. Añádela en Ajustes para generar planes con IA.';
  }

  @override
  String get errorAiUnexpectedFormat =>
      'La IA devolvió una respuesta con un formato inesperado. Inténtalo de nuevo.';

  @override
  String errorAiService(Object code) {
    return 'El servicio de IA respondió con un error (código $code). Inténtalo de nuevo en unos minutos.';
  }

  @override
  String get errorAiUnreadable =>
      'La IA devolvió una respuesta que no se pudo interpretar. Inténtalo de nuevo.';

  @override
  String get errorAiTimeout =>
      'La solicitud a la IA tardó demasiado tiempo. Inténtalo de nuevo.';

  @override
  String get errorAiConnection =>
      'No se pudo conectar con el servicio de IA. Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get errorUnexpected =>
      'Ocurrió un error inesperado. Inténtalo de nuevo.';

  @override
  String warnActivationRaised(Object level) {
    return 'Nivel de activación elevado a \"$level\" por un evento próximo.';
  }

  @override
  String warnMetricsExceedTime(
      Object needed, Object available, Object missing) {
    return 'Los indicadores necesitan ${needed}min hoy pero solo hay ${available}min disponibles; faltan ${missing}min.';
  }

  @override
  String warnContextSwitches(Object count, Object max) {
    return 'Cambios de registro: $count (máximo $max).';
  }

  @override
  String warnActiveBelowMin(Object active, Object min) {
    return 'Tiempo activo (${active}min) por debajo del mínimo (${min}min).';
  }

  @override
  String warnActiveAboveMax(Object active, Object max) {
    return 'Tiempo activo (${active}min) supera el máximo (${max}min).';
  }

  @override
  String get localPlanReasoning =>
      'Horario hecho en la app, sin IA: primero tus compromisos fijos y eventos; después cada objetivo en un bloque seguido, lo más atrasado primero';

  @override
  String localPlanPeak(Object time) {
    return ', el trabajo mental en tu pico de energía ($time)';
  }

  @override
  String localPlanValley(Object time) {
    return ' y el ejercicio en tu valle ($time)';
  }

  @override
  String get templateAiButton => 'Escribir mi horario';

  @override
  String get templateAiTitle => 'Describe tu horario fijo';

  @override
  String get templateAiHint =>
      'Ej.: Trabajo de 8:00 a 17:00 de lunes a viernes, gimnasio martes y jueves de 19:00 a 20:30';

  @override
  String get templateAiCreate => 'Crear bloques';

  @override
  String templateAiAdded(int count) {
    return 'Bloques añadidos: $count';
  }

  @override
  String templateAiSkipped(int count) {
    return 'No añadidos por solaparse: $count';
  }

  @override
  String get templateAiNone =>
      'No encontré ningún horario. Prueba con días y horas.';

  @override
  String get templateAiOrImage => 'O añade una foto o captura de tu horario.';

  @override
  String get templateAiGallery => 'Galería';

  @override
  String get templateAiCamera => 'Cámara';

  @override
  String get templateAiImageAdded => 'Imagen añadida';

  @override
  String get templateAiImageRemove => 'Quitar imagen';

  @override
  String get eventsSearchPremiumOnly =>
      'Necesitas Premium para usar esta función. Premium busca eventos reales cerca de ti relacionados con tus objetivos.';

  @override
  String get eventsSearchSeePremium => 'Ver Premium';

  @override
  String get eventsPremiumTeaserTitle => 'Eventos para tus objetivos';

  @override
  String get eventsPremiumTeaserText =>
      'Con Premium conoces todos los eventos reales relacionados con tus objetivos (torneos, intercambios de idiomas, carreras populares…) cerca de ti u online, con su fecha y enlace, y los añades a tu plan con un toque.';

  @override
  String get aiChoiceTitle => '¿Qué IA quieres usar?';

  @override
  String get aiChoiceText => 'Puedes cambiarla cuando quieras en Ajustes → IA.';

  @override
  String get aiModeDuaStella => 'IA de DuaStella';

  @override
  String get aiModeDuaStellaText =>
      'No hace falta configurar nada: la IA va por nuestro servidor. Necesita cuenta y Premium.';

  @override
  String get aiModeOwnKey => 'Mi propia key';

  @override
  String get aiModeOwnKeyText =>
      'Pega tu key de Anthropic u OpenAI. La pagas tú y solo se guarda en este móvil.';

  @override
  String get aiModeLater => 'Luego';

  @override
  String get aiModeLaterText =>
      'La app funciona sin IA, con planes hechos por reglas. Puedes cambiarlo en Ajustes → IA.';

  @override
  String get aiKeyCheck => 'Comprobar y guardar';

  @override
  String get aiKeyChecking => 'Comprobando…';

  @override
  String get aiKeyValid => 'La key funciona y está guardada';

  @override
  String get aiKeyInvalid => 'Esa key no funciona. Revísala y vuelve a probar.';

  @override
  String get errorAiOff =>
      'No has elegido IA. Elige una en Ajustes → IA para usar esto.';

  @override
  String get errorAiNeedsAccount =>
      'La IA de DuaStella necesita una cuenta. Inicia sesión desde Ajustes.';

  @override
  String get errorAiNeedsPremium =>
      'La IA de DuaStella es parte de Premium. Hazte Premium o usa tu propia key en Ajustes → IA.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get planFree => 'Gratis';

  @override
  String get planFreeDetail =>
      'Objetivos, rutinas, fechas del año, planes diarios y recordatorios, gratis para siempre. Planes por reglas o con tu propia key.';

  @override
  String get onboardingAccountRequiredTitle => 'Tu cuenta';

  @override
  String get onboardingAccountRequiredText =>
      'La IA de DuaStella va por nuestro servidor, así que necesita una cuenta. Inicia sesión con Google o con tu email.';

  @override
  String get onboardingPlansTitle => 'Elige tu plan';

  @override
  String get onboardingFreeNeedsPremium =>
      'La IA de DuaStella necesita Premium. Elige otra opción de IA.';

  @override
  String get onboardingSignInTitle => 'Crea tu cuenta';

  @override
  String get onboardingSignInText =>
      'Inicia sesión para empezar. Tu primer ejemplo con IA corre de nuestra cuenta.';

  @override
  String get demoTitle => '¿Qué objetivo tienes?';

  @override
  String get demoText =>
      'Lo que sea: grande, pequeño o un poco absurdo. Escríbelo y mira cómo DuaStella lo haría realidad.';

  @override
  String get demoHint => 'p. ej. Hablar italiano antes del verano';

  @override
  String get demoButton => 'Enséñamelo';

  @override
  String get demoLoading => 'Planificando tu objetivo…';

  @override
  String demoBy(String date) {
    return 'Para el $date';
  }

  @override
  String get demoMetricsTitle => 'Métricas accionables';

  @override
  String demoMetricLine(int target, String unit, int minutes) {
    return '$target $unit · $minutes min cada una';
  }

  @override
  String get demoStepsTitle => 'Pasos';

  @override
  String get demoSavedForLater =>
      'Cuando configures tus objetivos, este estará listo para guardar.';

  @override
  String get demoUsed => 'Ya has usado tu ejemplo gratis.';

  @override
  String get demoError =>
      'No hemos podido crear tu ejemplo. Inténtalo de nuevo o escribe tu objetivo de otra forma.';

  @override
  String get demoSkip => 'Saltar';

  @override
  String get starterTitle => 'Empieza con una plantilla';

  @override
  String get starterHint =>
      'Un toque y se rellena. Cambia lo que quieras y guarda.';

  @override
  String get starterHoursApplied => 'Rellenado. Revisa las horas y guarda.';

  @override
  String get starterStudent => 'Estudiante';

  @override
  String get starterOffice => 'Oficina 9–17';

  @override
  String get starterShift => 'Trabajo a turnos (6–14)';

  @override
  String get starterFreelancer => 'Autónomo';

  @override
  String get starterBlockClasses => 'Clases';

  @override
  String get starterBlockShift => 'Turno';

  @override
  String get starterObjLanguage => 'Aprender un idioma';

  @override
  String get starterObjRun => 'Correr 10 km';

  @override
  String get starterObjExam => 'Aprobar un examen';

  @override
  String get starterObjReading => 'Leer 6 libros';

  @override
  String get starterMetricLessons => 'Clases de idioma';

  @override
  String get starterMetricRuns => 'Entrenamientos de carrera';

  @override
  String get starterMetricStudy => 'Sesiones de estudio';

  @override
  String get starterMetricReading => 'Sesiones de lectura';

  @override
  String get starterUnitLessons => 'clases';

  @override
  String get starterUnitRuns => 'carreras';

  @override
  String get starterUnitSessions => 'sesiones';

  @override
  String get starterUnitBooks => 'libros';

  @override
  String get guideFreeTimeTotal => 'a la semana para tus objetivos';

  @override
  String get guideFitTitle => '¿Te caben tus objetivos?';

  @override
  String get guideFitFits =>
      'Caben. Tus planes repartirán el trabajo en tu tiempo libre.';

  @override
  String get guideFitTight =>
      'Va justo. Se puede, pero con poco margen: cada día perdido se notará.';

  @override
  String get guideFitNoFit =>
      'Así no caben. Retrasa una fecha límite, baja una meta o quita un objetivo.';

  @override
  String get guideFitReview => 'Revisar objetivos';

  @override
  String get guideContinueAnyway => 'Seguir igualmente';

  @override
  String get demoUnavailable =>
      'El ejemplo con IA no está disponible ahora mismo. Pulsa Saltar para seguir: podrás crear tus objetivos después.';

  @override
  String get demoBusy =>
      'La IA está ocupada ahora mismo. Vuelve a intentarlo en un minuto o pulsa Saltar.';

  @override
  String get demoLoadingProfile =>
      'Imaginando a alguien que ya lo ha conseguido…';

  @override
  String get demoLoadingActions =>
      'Convirtiéndolo en acciones que puedes repetir y medir…';

  @override
  String get demoLoadingSteps => 'Ordenando los pasos…';

  @override
  String get introHoursTitle => '¿A qué hora empieza y acaba tu día?';

  @override
  String get introHoursText =>
      'Toca para poner a qué hora te levantas y a qué hora te acuestas.';

  @override
  String get introHoursAwake => 'despierto cada día';

  @override
  String get introHoursNote =>
      'Tus planes empiezan 30 minutos después de levantarte y acaban 30 minutos antes de acostarte. Puedes ajustarlo en Ajustes.';

  @override
  String get introHoursTooShort =>
      'Deja al menos 2 horas entre levantarte y acostarte.';

  @override
  String get introWeekTitle => '¿Cómo es tu semana normal?';

  @override
  String introWeekText(String tab) {
    return 'Elige la que más se parezca a la tuya. Luego puedes cambiar cada bloque en «$tab».';
  }

  @override
  String get introWeekExisting =>
      'Ya tienes una semana fija. Puedes ajustar sus bloques aquí o más tarde.';

  @override
  String get introWeekAdjust => 'Ajustar bloques';

  @override
  String introGoalNeeds(String goal, String time) {
    return '«$goal» necesita unas $time a la semana.';
  }

  @override
  String get introGoalFits => 'Cabe, y te sobra margen.';

  @override
  String get introGoalTight =>
      'Cabe, pero muy justo: cada día perdido se notará.';

  @override
  String get introGoalNoFit =>
      'Así no cabe. Al guardarlo puedes retrasar la fecha límite o bajar la meta.';

  @override
  String get aiRecommended => 'Recomendada';

  @override
  String get recapTitle => 'Tu progreso de ayer';

  @override
  String get recapIntro => 'Esto es lo que hiciste ayer y cuánto te acercó:';

  @override
  String recapReps(String done, String progress) {
    return '$done ayer · ahora $progress';
  }

  @override
  String recapValue(String change, String goal) {
    return '$change · meta $goal';
  }

  @override
  String recapCloser(String percent) {
    return '$percent% más cerca de la meta';
  }

  @override
  String recapCloserIndicator(String percent) {
    return '$percent% más cerca de la meta de este indicador';
  }

  @override
  String recapGoalChange(String goal, String before, String now) {
    return 'Objetivo · $goal: $before% → $now%';
  }

  @override
  String get recapContinue => '¡Vamos!';

  @override
  String get catchUpTitle => 'Ponte al día';

  @override
  String get catchUpIntro =>
      '¿Cómo fueron estos bloques de los últimos días? Tu progreso se corrige antes de planificar hoy.';

  @override
  String get catchUpDone => 'Hecho';

  @override
  String get catchUpPart => 'Parte';

  @override
  String get catchUpSkipped => 'Saltado';

  @override
  String catchUpReps(String count) {
    return '$count reps previstas';
  }

  @override
  String get catchUpRepsDone => 'Reps hechas';

  @override
  String get catchUpContinue => 'Planificar hoy';

  @override
  String get reviewChip => 'Indicadores hechos · ¿cómo fue?';

  @override
  String get reviewAchievedChip => 'Conseguido';

  @override
  String get reviewMissedChip => 'No conseguido';

  @override
  String get reviewTitle => 'Todos los indicadores hechos 🎉';

  @override
  String reviewQuestion(String goal) {
    return '¿Has conseguido «$goal»?';
  }

  @override
  String get reviewYes => 'Sí, lo conseguí';

  @override
  String get reviewNo => 'No del todo';

  @override
  String get reviewWhatWrong => '¿Qué falló?';

  @override
  String get reviewWhatWrongHint =>
      'Ej.: hice todas las lecciones pero aún no puedo mantener una conversación';

  @override
  String get reviewNewWithAi => 'Nuevo objetivo con IA';

  @override
  String get reviewRetry => 'Intentarlo de nuevo yo';

  @override
  String get reviewJustSave => 'Solo guardar';

  @override
  String get reviewCongrats => '¡Enhorabuena! Objetivo conseguido.';

  @override
  String reviewAiPrompt(String goal, String note) {
    return 'Mi objetivo era «$goal». Terminé todos sus indicadores pero no lo conseguí. Qué falló: $note. Hazme un objetivo nuevo que lo corrija.';
  }

  @override
  String get getsFasterWithPractice => 'Se hace más rápido con la práctica';

  @override
  String get getsFasterWithPracticeHint =>
      'Cada repetición lleva algo menos de tiempo que la anterior (hasta la mitad), así caben más al día';

  @override
  String get eventsLocationAsk =>
      '¿Dónde buscamos eventos? Solo lo usamos para buscar eventos; puedes cambiarlo en Ajustes.';

  @override
  String get eventsUseMyLocation => 'Usar mi ubicación';

  @override
  String get eventsLocationFailed =>
      'No se pudo obtener tu ubicación. Escribe tu ciudad.';

  @override
  String get eventsSearching =>
      'Buscando en la web eventos para tus objetivos… puede tardar hasta un minuto.';

  @override
  String get settingsGroupDay => 'Tu día';

  @override
  String get settingsGroupNotifications => 'Notificaciones';

  @override
  String get settingsGroupCalendar => 'Calendario y eventos';

  @override
  String get settingsGroupAccount => 'Cuenta y sincronización';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get eventFinderTitle => 'Buscar eventos';

  @override
  String get eventFinderSearch => 'Buscar';

  @override
  String get eventFinderAllGoals => 'Todas las metas';

  @override
  String get eventFinderWhen => 'Cuándo';

  @override
  String get eventFinderWhere => 'Dónde';

  @override
  String get eventFinderAnyDay => 'Cualquier día';

  @override
  String get eventFinderWeekdays => 'Días de la semana';

  @override
  String get eventFinderPeriod => 'Fechas';

  @override
  String get eventFinderThisWeekend => 'Este fin de semana';

  @override
  String get eventFinderNext2Weeks => 'Próximas 2 semanas';

  @override
  String get eventFinderThisMonth => 'Este mes';

  @override
  String get eventFinderNext3Months => 'Próximos 3 meses';

  @override
  String get eventFinderDistance => 'Distancia';

  @override
  String get eventFinderAnyDistance => 'Cualquier distancia';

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
      'Elige cuándo, dónde y qué metas, y pulsa Buscar.';

  @override
  String get eventFinderNoMatch => 'Ningún evento coincide con estos filtros.';

  @override
  String eventFinderAway(int km) {
    return 'A $km km';
  }

  @override
  String get eventFinderApply => 'Aplicar';

  @override
  String eventFinderNotOnMap(int count) {
    return 'Online o fuera del mapa: $count';
  }

  @override
  String get eventFinderNoEventsForGoal =>
      'Aún no hay eventos para esta meta. Pulsa Buscar para encontrarlos.';

  @override
  String get eventFinderSeeAll => 'Ver todos';

  @override
  String get generateMonth => 'Generar mes';

  @override
  String generateMonthTitle(String month) {
    return 'Planificar $month';
  }

  @override
  String get generateMonthIntro =>
      'Cada día desde hoy hasta fin de mes se planifica igual que un día suelto: tus horas, las reps que tocan, los eventos y tu semana tipo. Cada día cuenta las reps de los días anteriores.';

  @override
  String get generateMonthKeepExisting => 'Mantener los días ya planificados';

  @override
  String generateMonthProgress(int done, int total) {
    return 'Planificando día $done de $total…';
  }

  @override
  String generateMonthDone(int count) {
    return 'Días planificados: $count';
  }

  @override
  String get generateMonthNothing =>
      'Todos los días de este mes ya tenían plan.';

  @override
  String get settingsWhatsNew => 'Novedades';

  @override
  String get changelogLoadError =>
      'No se pudieron cargar las novedades. Inténtalo de nuevo.';

  @override
  String get changelogViewOnWebsite => 'Ver en el sitio web';

  @override
  String get settingsFeedback => 'Enviar comentarios / Informar de un problema';

  @override
  String get feedbackTypeFeedback => 'Comentario';

  @override
  String get feedbackTypeProblem => 'Problema';

  @override
  String get feedbackMessage => 'Mensaje';

  @override
  String get feedbackMessageRequired => 'Escribe un mensaje.';

  @override
  String get feedbackEmail => 'Correo para responderte (opcional)';

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSent => '¡Gracias! Tu mensaje se ha enviado.';

  @override
  String get feedbackSendError =>
      'No se pudo enviar el mensaje. Inténtalo de nuevo.';

  @override
  String get feedbackAttachSettings =>
      'Adjuntar los ajustes de mi plan (anonimizados)';

  @override
  String get feedbackAttachedPreview => 'Se envía con tu mensaje:';

  @override
  String get eventAiButton => 'Escribir mi evento';

  @override
  String get eventAiTitle => 'Describe tu evento';

  @override
  String get eventAiHint =>
      'P. ej. Maratón de la ciudad el 15 de marzo a las 9:00, necesito un mes para prepararme. Dentista el viernes que viene a las 17:00.';

  @override
  String get eventAiFilled => 'Rellenado. Revísalo y guarda.';

  @override
  String get eventAiNoDate =>
      'Rellenado, pero no había fecha: elige una y guarda.';

  @override
  String get eventAiNone =>
      'No se ha encontrado ningún evento. Prueba con un nombre y una fecha.';

  @override
  String get eventAiManyTitle => '¿Añadir estos eventos?';

  @override
  String eventAiAdded(int count) {
    return 'Eventos añadidos: $count';
  }

  @override
  String get eventAiChooseDate => 'Elige una fecha';

  @override
  String get eventAiManual => 'Rellenar a mano';

  @override
  String get eventAiOneTitle => '¿Añadir este evento?';

  @override
  String get eventAiEdit => 'Editar';

  @override
  String get catchUpAllDone => 'Todo hecho';

  @override
  String get catchUpAllSkipped => 'Todo saltado';

  @override
  String get indicatorWhen => 'Cuándo';

  @override
  String get indicatorWhenHint => 'El plan solo lo coloca en estas horas.';

  @override
  String get whenAnyTime => 'A cualquier hora';

  @override
  String get whenMorning => 'Mañana';

  @override
  String get whenAfternoon => 'Tarde';

  @override
  String get whenEvening => 'Noche';

  @override
  String get whenCustom => 'Horas concretas';

  @override
  String get indicatorWhenTooShort =>
      'Estas horas son más cortas que una repetición.';

  @override
  String get indicatorPriority => 'Prioridad en este objetivo';

  @override
  String get indicatorPriorityHint =>
      'Va antes que los demás indicadores de este objetivo y usa primero su tiempo libre. Los demás objetivos no cambian.';

  @override
  String get settingsSameDay => 'El mismo día todos los días';

  @override
  String get settingsSameDayHint =>
      'Los planes nuevos mantienen cada indicador a la misma hora que tu último día parecido. Cuando uno termina, otro de su objetivo ocupa su lugar.';

  @override
  String get settingsTheme => 'Apariencia';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsContactHint =>
      '¿Algo no funciona o tienes una idea? Leo todos los mensajes.';

  @override
  String feedbackEmailUs(Object email) {
    return '¿Prefieres el correo? Escribe a $email';
  }

  @override
  String get feedbackSendByEmail => 'Enviar por correo';

  @override
  String feedbackNoEmailApp(Object email) {
    return 'No hay app de correo. Se ha copiado la dirección $email.';
  }

  @override
  String get feedbackEmailSubject => 'Calendaria: comentarios';

  @override
  String get goalTreeTitle => 'Árbol del objetivo';

  @override
  String get goalTreeOpen => 'Ver el árbol del objetivo';

  @override
  String get goalTreeOpenHint => 'Hacia dónde vas y lo que ya has conseguido';

  @override
  String get goalTreeStart => 'Inicio';

  @override
  String get goalTreeReached => 'Conseguido';

  @override
  String get goalTreeHere => 'Estás aquí';

  @override
  String get goalTreeAhead => 'Lo que viene';

  @override
  String get goalTreeLocked => 'Llega después del paso actual';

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
    return 'Te faltan $left $unit';
  }

  @override
  String goalTreeGoalProgress(int percent) {
    return '$percent % del camino';
  }

  @override
  String get goalTreeHint =>
      'Arrastra para moverte, pellizca para acercar. Toca un paso para verlo.';

  @override
  String get goalTreeRecenter => 'Ir a donde estás';

  @override
  String get goalTreeShowAll => 'Ver todo el árbol';

  @override
  String get goalTreeNoPath =>
      'Algunos indicadores aún no tienen camino, así que su rama solo muestra el indicador.';

  @override
  String get goalTreeNoJoins =>
      'Tus indicadores aún no se agrupan, así que cada raíz va directa a la meta.';

  @override
  String get goalTreeGenerate => 'Generar camino';

  @override
  String get goalTreeGenerated => 'Camino creado';

  @override
  String get goalTreeRegenerate => 'Regenerar camino';

  @override
  String get goalTreeFixHint => '¿Te encaja esta parte?';

  @override
  String get goalTreeAlreadyDone => 'Ya lo tengo';

  @override
  String get goalTreeTooVague => 'Muy vago, divídelo';

  @override
  String get goalTreeNotForMe => 'No es para mí, otra forma';

  @override
  String get goalTreeUpdated => 'Árbol actualizado';

  @override
  String get goalTreeRebuildTitle => '¿Desglosar el objetivo de nuevo?';

  @override
  String get goalTreeRebuildBody =>
      'La IA rehace el árbol, de la forma más fácil que pueda, y sus partes sustituyen a los indicadores de este objetivo. Se pierde el progreso registrado en ellos.';

  @override
  String get planGoalsChanged =>
      'Tus metas han cambiado desde que se hizo este plan, así que algunos bloques son de pasos que ya no existen.';

  @override
  String get planGoalsChangedRemake => 'Rehacer el plan de hoy';

  @override
  String indicatorBy(String date) {
    return 'para el $date';
  }

  @override
  String indicatorBehindBy(int percent) {
    return '$percent % por detrás';
  }
}
