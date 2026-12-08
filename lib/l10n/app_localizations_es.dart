// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get coloniaTitle => 'Colonia';

  @override
  String get downloadModelsTitle => 'Descargar Modelos';

  @override
  String get downloadModelsMessage =>
      'Para ver y personalizar avatares, necesitas descargar los modelos. Recomendamos conectarte a Wi-Fi. ¿Deseas descargarlos ahora?';

  @override
  String get downloadingModelsTitle => 'Descargando Modelos...';

  @override
  String downloadModelsProgress(Object progress) {
    return 'Descargando modelos de avatar ($progress%)';
  }

  @override
  String get download => 'Descargar';

  @override
  String get downloadModels => 'Descargar Modelos de Avatar';

  @override
  String get checkingForModelUpdatesTitle => 'Buscando Actualizaciones...';

  @override
  String get checkingForModelUpdatesMessage =>
      'Comprobando actualizaciones de modelos...';

  @override
  String get newModelsAvailableTitle => 'Nuevos Modelos Disponibles';

  @override
  String get newModelsAvailableMessage =>
      'Hay nuevos modelos disponibles para descargar. Para ver y personalizar avatares, necesitas descargar los modelos. Recomendamos conectarte a Wi-Fi. ¿Deseas descargarlos ahora?';

  @override
  String versionNotesTitle(String version) {
    return 'NOTAS DE LA VERSIÓN $version';
  }

  @override
  String get versionNotesSummary =>
      '• Seguimiento de actividad en tiempo real\n• Captura de territorios\n• Participación por equipos\n• Potenciadores e inventario\n• Desafios semanales y eventos\n• Personalización y tienda de avatares\n';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get tutorialTitle => 'EMPIEZA TU EXCURSIÓN';

  @override
  String get tutorialInfo =>
      'El mundo es tuyo para conquistar.\nParticipa con otras hormigas para hacer crecer la Colonia, protegerla e invadir territorios en su nombre.';

  @override
  String get tutorialTeamSubtitle => '1. Únete a una Colonia o crea la tuya';

  @override
  String get tutorialTeamInfo1 =>
      'Visita Colonias, conoce a sus miembros y su influencia. Únete y forma parte de algo más grande.';

  @override
  String get tutorialTeamInfo2 =>
      'Crea tu propia Colonia y empieza desde abajo a crecer tu influencia para que otros te sigan.';

  @override
  String get tutorialActivitySubtitle => '2. Inicia una Excursión';

  @override
  String get tutorialActivityInfo1 => 'Escoge tu recorrido';

  @override
  String get tutorialActivityInfo2 => 'Define tu objetivo';

  @override
  String get tutorialActivityInfo3 =>
      'Empieza tu excursión y conquista territorios';

  @override
  String get tutorialProfileSubtitle => '3. Visita tu Perfil';

  @override
  String get tutorialProfileInfo1 => 'Cambia tu nombre';

  @override
  String get tutorialProfileInfo2 => 'Modifica tu avatar';

  @override
  String get tutorialProfileInfo3 => 'Revisa tus logros y progreso';

  @override
  String get tutorialChallengesAndEventsSubtitle =>
      '4. Completa retos y participa en eventos por recompensas';

  @override
  String get tutorialChallengesAndEventsInfo1 =>
      'Participa en desafíos semanales para subir tu experiencia.';

  @override
  String get tutorialChallengesAndEventsInfo2 =>
      'Explora eventos próximos y participa con la comunidad.';

  @override
  String get tutorialSectionInfo => 'Info';

  @override
  String get tutorialSectionTeam => 'Colonia';

  @override
  String get tutorialSectionActivity => 'Excursión';

  @override
  String get tutorialSectionProfile => 'Perfil';

  @override
  String get tutorialSectionChallenges => 'Retos';

  @override
  String get tutorialSectionEvents => 'Eventos';

  @override
  String get tutorialSectionChallengesAndEvents => 'Retos y Eventos';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialPrevious => 'Anterior';

  @override
  String get tutorialFinish => 'Entendido';

  @override
  String get tutorialSkip => 'Saltar';

  @override
  String get tutorialOnFoot => 'A PIE';

  @override
  String get tutorialOnBike => 'EN BICICLETA';

  @override
  String get tutorialTerritoriesTitle => 'Territorios y HP';

  @override
  String get tutorialTerritoriesInfo =>
      'El mapa está dividido en territorios. Cada territorio posee Puntos de Vida (HP). Al realizar excursiones generas puntos de impacto: si un territorio enemigo llega a 0 HP, tu Colonia lo conquista; si pertenece a tu Colonia, restauras sus HP para defenderlo.';

  @override
  String get tutorialObjectivesTitle => 'OBJETIVOS DE ENTRENAMIENTO';

  @override
  String get avatar => 'Avatar';

  @override
  String get settings => 'Ajustes';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutTitle => 'ACERCA DE COLONIA';

  @override
  String get modelDesignerAttribution => 'Modelos por';

  @override
  String get language => 'Idioma';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Español';

  @override
  String get deleteAccount => 'Eliminar Cuenta';

  @override
  String get deleteAccountDialogTitle => '¿Eliminar Cuenta?';

  @override
  String get deleteAccountDialogMessage =>
      'Esta acción es permanente y no se puede deshacer. Todo tu progreso, objetos y datos de perfil se borrarán.';

  @override
  String get deleteAccountConfirmTitle => '¿Estás completamente seguro?';

  @override
  String get deleteAccountConfirmMessage =>
      'Esta es tu última advertencia. Tu cuenta se eliminará permanentemente y no se podrá recuperar.';

  @override
  String get yesDelete => 'Sí, Eliminar';

  @override
  String get startYourExcursion => 'Empieza tu excursión';

  @override
  String get loginOrSignUp => 'Iniciar sesión o registrarse';

  @override
  String get continueWithEmail => 'Continuar con Email';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get selectYourAuthPref =>
      'Selecciona tu método de preferencia para iniciar tu cuenta';

  @override
  String get ifCreatingNewAccount => 'Si estás creando una nueva cuenta, ';

  @override
  String get selectingThisBoxConfirms =>
      'Seleccionar esta caja confirma que aceptas el ';

  @override
  String get privacyNotice => 'Aviso de Privacidad';

  @override
  String get termsAndConditions => 'Términos y Condiciones';

  @override
  String get and => 'y';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get willApply => 'se aplicarán';

  @override
  String get notValidInput => 'No es una entrada válida';

  @override
  String get enterYourEmail =>
      'Ingresa tu email para iniciar sesión o crear una cuenta';

  @override
  String get emailAddress => 'Dirección email';

  @override
  String get continueM => 'Continuar';

  @override
  String get createPass => 'Crear contraseña';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get register => 'Registrarse';

  @override
  String get yourPasswordMustInclude => 'Tu contraseña debe incluir:';

  @override
  String get atLeast8Characters => 'Al menos 8 caracteres';

  @override
  String get oneUppercaseLetter => 'Una letra mayúscula';

  @override
  String get oneLowercaseLetter => 'Una letra minúscula';

  @override
  String get oneNumber => 'Un número';

  @override
  String get oneSpecialCharacter => 'Un carácter especial';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get passwordHint => 'Ingresa tu contraseña';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get errorEmptyPassword => 'La contraseña no puede estar vacía';

  @override
  String get createUsername => 'Crea tu nombre de usuario';

  @override
  String get usernameLabel => 'Nombre de usuario';

  @override
  String get usernameCannotBeEmpty =>
      'El nombre de usuario no puede estar vacío';

  @override
  String get usernameHint => 'Cataglyphis-Maximus-99';

  @override
  String get usernameGuide => 'Guía de nombre:';

  @override
  String get beBetween4and16Chars => 'Entre 4-16 characters';

  @override
  String get onlyContainUsernameChars =>
      'Se permiten letras, números, -, _, ?, !';

  @override
  String get createANameToIdentifyYou =>
      'Crea un nombre para que otros te identifiquen';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get map => 'Mapa';

  @override
  String get team => 'Colonia';

  @override
  String get profile => 'Perfil';

  @override
  String get startActivity => 'Empezar excursión';

  @override
  String get onFoot => 'A pie';

  @override
  String get onBike => 'En Bicicleta';

  @override
  String get walk => 'Caminar';

  @override
  String get run => 'Correr';

  @override
  String get bike => 'Bicicleta';

  @override
  String get vehicle => 'Vehículo';

  @override
  String get standing => 'Inmóvil';

  @override
  String get suspicious => 'Sospechosa';

  @override
  String get unknown => 'Descnonocido';

  @override
  String get analyzing => 'Analizando';

  @override
  String get activity => 'Actividad';

  @override
  String get training => 'Entrenamiento';

  @override
  String get free => 'Libre';

  @override
  String get distance => 'Distancia';

  @override
  String get time => 'Tiempo';

  @override
  String get pace => 'Ritmo';

  @override
  String get timeTrial => 'Contrarreloj';

  @override
  String get setObjective => 'Objetivo';

  @override
  String get speed => 'Velocidad';

  @override
  String get speedAbr => 'vel';

  @override
  String get speedModifier => 'Modificador de Velocidad';

  @override
  String get km => 'km';

  @override
  String get meters => 'metros';

  @override
  String get hours => 'horas';

  @override
  String get min => 'min';

  @override
  String get sec => 'seg';

  @override
  String get targetPace => 'Ritmo objetivo';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get pause => 'Pausa';

  @override
  String get stop => 'Detener';

  @override
  String get resume => 'Reanudar';

  @override
  String get finish => 'Finalizar';

  @override
  String get thumbnailUploaded => 'Miniatura subida exitosamente';

  @override
  String get equipped => 'EQUIPADO';

  @override
  String get teamRoleLeader => 'Líder';

  @override
  String get teamRoleModerator => 'Moderador';

  @override
  String get teamRoleMember => 'Miembro';

  @override
  String get setUpActivity => 'Configurar excursión';

  @override
  String get start => 'Iniciar';

  @override
  String get timeUp => 'Tiempo terminado';

  @override
  String get objectiveAchieved => 'Objetivo logrado';

  @override
  String get objectiveFailed => 'Objetivo no logrado';

  @override
  String get success => 'Éxito';

  @override
  String get remaining => 'Restante';

  @override
  String get failed => 'Fallido';

  @override
  String get trainingFinished => 'Entrenamiento terminado';

  @override
  String get activitySummary => 'Resumen de excursión';

  @override
  String get errorSavingActivity => 'Error al guardar la excursión';

  @override
  String get nextImpact => 'Próximo impacto';

  @override
  String get youNotHaveTeam => 'No eres miembro de una Colonia';

  @override
  String get createTeam => 'Crear una Colonia';

  @override
  String get joinATeam => 'Unirse a una Colonia';

  @override
  String get joinTeam => 'Unirse a Colonia';

  @override
  String get description => 'Descripción';

  @override
  String get teamMembers => 'Miembros de Colonia';

  @override
  String get name => 'Nombre';

  @override
  String get accessType => 'Tipo de acceso';

  @override
  String get location => 'Ubicación';

  @override
  String get private => 'Privado';

  @override
  String get public => 'Público';

  @override
  String get color => 'Color';

  @override
  String get info => 'Info';

  @override
  String teamJoin(String username) {
    return '$username se ha unido a la colonia';
  }

  @override
  String teamKick(String userTrigger, String username) {
    return '$userTrigger ha exiliado a $username de la colonia';
  }

  @override
  String teamExit(String username) {
    return '$username ha abandonado la colonia';
  }

  @override
  String teamAccept(String userTrigger, String username) {
    return '$userTrigger ha aceptado a $username en la colonia';
  }

  @override
  String teamPromote(String userTrigger, String username) {
    return '$userTrigger ha ascendido a $username';
  }

  @override
  String teamDemote(String userTrigger, String username) {
    return '$userTrigger ha degradado a $username';
  }

  @override
  String get myTrainings => 'MIS EXCURSIONES';

  @override
  String get excursions => 'Excursiones';

  @override
  String get myTrainingsSubtitle =>
      'Historial de excursiones y estadísticas de territorio';

  @override
  String get noTrainingsYet => 'No hay excursiones registradas aún';

  @override
  String get noTrainingsYetDescription =>
      'Completa una excursión para ver tu historial y estadísticas aquí.';

  @override
  String get trainingsUnavailableOffline =>
      'Las excursiones no están disponibles sin conexión';

  @override
  String get boostUsed => 'POTENCIADOR USADO';

  @override
  String get activities => 'ACTIVIDADES';

  @override
  String get colonyChat => 'Chat';

  @override
  String get noMessagesYet => 'No hay mensajes aún';

  @override
  String get typeMessage => 'Escribe un mensaje...';

  @override
  String get delete => 'Eliminar';

  @override
  String get memberKicked => 'Miembro expulsado de la colonia';

  @override
  String get leaderLeaveError =>
      'No puedes dejar la colonia como Líder. Por favor, promueve a otro miembro a Líder primero.';

  @override
  String get onlyMemberDeleteError =>
      'Eres el único miembro. Por favor, elimina la colonia en su lugar.';

  @override
  String get leaveColonyTitle => 'Dejar Colonia';

  @override
  String get leaveColonyConfirm =>
      '¿Estás seguro de que quieres dejar esta colonia?';

  @override
  String get leave => 'Dejar';

  @override
  String get leftColony => 'Has dejado la colonia';

  @override
  String get actionRequired => 'Acción Requerida';

  @override
  String get exploreColonies => 'EXPLORAR COLONIAS';

  @override
  String get searchByName => 'Buscar por nombre...';

  @override
  String get noColoniesFound => 'No se encontraron colonias';

  @override
  String get requestCancelled => 'Solicitud cancelada';

  @override
  String get viewSentRequests => 'VER SOLICITUDES ENVIADAS';

  @override
  String get joinRequests => 'SOLICITUDES';

  @override
  String get leaveColony => 'DEJAR COLONIA';

  @override
  String get ok => 'OK';

  @override
  String get colonyNotFound => 'Colonia no encontrada';

  @override
  String get requestRejected => 'Solicitud rechazada';

  @override
  String get requestPending => 'Solicitud pendiente';

  @override
  String get failedToCancelRequest => 'Error al cancelar la solicitud';

  @override
  String get declineRequest => 'Rechazar solicitud';

  @override
  String get successfullyJoinedColony =>
      'Te has unido a la colonia exitosamente';

  @override
  String get requestSentSuccessfully => 'Solicitud enviada exitosamente';

  @override
  String get requestToJoin => 'Solicitar unirse';

  @override
  String get memberPromotedToMod => 'Miembro ascendido a moderador';

  @override
  String promoteToModConfirm(String username) {
    return '¿Estás seguro de que quieres ascender a $username a Moderador?';
  }

  @override
  String promoteToLeaderConfirm(String username) {
    return '¿Estás seguro de que quieres ascender a $username a Líder? Perderás tus privilegios de Líder.';
  }

  @override
  String get leadershipTransferred => 'Liderazgo transferido';

  @override
  String get memberDemotedToMember => 'Miembro descendido a miembro';

  @override
  String demoteToMemberConfirm(String username) {
    return '¿Estás seguro de que quieres descender a $username a Miembro?';
  }

  @override
  String kickMemberConfirm(String username) {
    return '¿Estás seguro de que quieres exiliar a $username de la colonia?';
  }

  @override
  String get colonyDeleted => 'Colonia eliminada';

  @override
  String get deleteColony => 'Eliminar colonia';

  @override
  String get deleteColonyConfirm =>
      '¿Estás seguro de que quieres eliminar esta colonia?';

  @override
  String get kickMember => 'Exiliar miembro';

  @override
  String get kick => 'Exiliar';

  @override
  String get promoteToModerator => 'Ascender a moderador';

  @override
  String get promoteToLeader => 'Ascender a líder';

  @override
  String get demote => 'Descender';

  @override
  String get demoteToMember => 'Descender a miembro';

  @override
  String get transferLeadership => 'Transferir Liderazgo';

  @override
  String get promote => 'Ascender';

  @override
  String get cannotDelete => 'No se puede eliminar';

  @override
  String get cannotDeleteActiveMembers =>
      'No puedes eliminar una colonia con miembros activos';

  @override
  String get colonyUpdatedSuccessfully => 'Colonia actualizada exitosamente';

  @override
  String get colonyCreatedSuccessfully => 'Colonia creada exitosamente';

  @override
  String get accepted => 'aceptado';

  @override
  String get justNow => 'Justo ahora';

  @override
  String daysAgo(int days) {
    return 'hace ${days}d';
  }

  @override
  String hoursAgo(int hours) {
    return 'hace ${hours}h';
  }

  @override
  String minutesAgo(int minutes) {
    return 'hace ${minutes}m';
  }

  @override
  String get noDescription => 'Sin descripción';

  @override
  String get members => 'MIEMBROS';

  @override
  String get territories => 'TERRITORIOS';

  @override
  String get attack => 'ATAQUE';

  @override
  String get defense => 'DEFENSA';

  @override
  String get leader => 'LÍDER';

  @override
  String get moderators => 'MODERADORES';

  @override
  String get colonyMembers => 'MIEMBROS DE COLONIA';

  @override
  String get sentRequests => 'SOLICITUDES ENVIADAS';

  @override
  String get sortByOldest => 'Ordenar por más antiguo';

  @override
  String get sortByNewest => 'Ordenar por más reciente';

  @override
  String get cancelRequest => 'Cancelar solicitud';

  @override
  String get noPendingRequests => 'No hay solicitudes pendientes';

  @override
  String get noSentRequests => 'No has enviado ninguna solicitud de unión';

  @override
  String get results => 'Resultados';

  @override
  String get missionComplete => 'MISIÓN COMPLETADA';

  @override
  String get objectiveNotMet => 'OBJETIVO NO LOGRADO';

  @override
  String get claimedTerritory => 'TERRITORIO CONQUISTADO';

  @override
  String get territoryAttacked => 'TERRITORIO ATACADO';

  @override
  String get territoryDefended => 'TERRITORIO DEFENDIDO';

  @override
  String get territoryCaptured => 'TERRITORIO CONQUISTADO';

  @override
  String get healthPoints => 'PUNTOS DE SALUD';

  @override
  String get hexagonId => 'ID DE HEXÁGONO';

  @override
  String get visitColony => 'VISITAR COLONIA';

  @override
  String get claimed => 'CONQUISTADOS';

  @override
  String get impacted => 'IMPACTADOS';

  @override
  String get hexagons => 'HEXÁGONOS';

  @override
  String get captured => 'CAPTURADOS';

  @override
  String get attacked => 'ATACADOS';

  @override
  String get defended => 'DEFENDIDOS';

  @override
  String get backToMap => 'VOLVER AL MAPA';

  @override
  String get avgPace => 'RITMO PROMEDIO';

  @override
  String get savingActivity => 'Guardando excursión y aplicando impactos...';

  @override
  String get behind => 'DETRÁS';

  @override
  String get ahead => 'ADELANTE';

  @override
  String get activitySavedLocally =>
      'Sin conexión a internet. La excursión se guardó localmente y se subirá cuando vuelvas a estar en línea.';

  @override
  String get pendingActivitiesSynced =>
      'Las excursiones pendientes se han subido con éxito.';

  @override
  String get errorUnknown => 'Error desconocido';

  @override
  String get errorUnexpected =>
      'Ocurrió un error inesperado. Por favor, intenta de nuevo.';

  @override
  String get profileUpdatedSuccessfully => 'Perfil actualizado exitosamente';

  @override
  String get networkErrorUpdateProfile =>
      'No se puede actualizar el perfil sin conexión a internet.';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get boostMultiplierName => 'Multiplicador de Puntaje';

  @override
  String boostMultiplierDescription(double effect) {
    return 'Aplica x$effect puntos en cada impacto';
  }

  @override
  String get boostRadioName => 'Impacto en Área';

  @override
  String boostRadioDescription(int percent) {
    return 'Aplica $percent% puntos en cada territorio vecino después de un impacto';
  }

  @override
  String get boostDistanceName => 'Reductor de Distancia';

  @override
  String boostDistanceDescription(int percent) {
    return 'Reduce $percent% la distancia entre impactos';
  }

  @override
  String get boosts => 'Potenciadores';

  @override
  String get boostsInInventory => 'Potenciadores en Inventario';

  @override
  String get impact => 'Impacto';

  @override
  String get finalImpactMod => 'Modificador Final de Impacto';

  @override
  String get trainingImpactMod => 'Modificador de Impacto por Entrenamiento';

  @override
  String get ach_dist_1 => 'Fuera del nido';

  @override
  String get ach_dist_2 => 'Excursionista';

  @override
  String get ach_dist_3 => 'Nómada';

  @override
  String get ach_dist_4 => 'Exploradora';

  @override
  String get ach_dist_5 => 'Hormiga plateada del Sahara';

  @override
  String get ach_time_1 => 'Huevo';

  @override
  String get ach_time_2 => 'Larva';

  @override
  String get ach_time_3 => 'Pupa';

  @override
  String get ach_time_4 => 'Adulto';

  @override
  String get ach_time_5 => 'Reina';

  @override
  String get ach_terr_1 => 'Hormiga obrera';

  @override
  String get ach_terr_2 => 'Hormiga cosechadora';

  @override
  String get ach_terr_3 => 'Hormiga parásito';

  @override
  String get ach_terr_4 => 'Especie invasora';

  @override
  String get ach_terr_5 => 'Megacolonizadora';

  @override
  String get ach_atk_1 => 'Hormiga cazadora';

  @override
  String get ach_atk_2 => 'Hormiga de fuego';

  @override
  String get ach_atk_3 => 'Hormiga argentina';

  @override
  String get ach_atk_4 => 'Hormiga amarilla';

  @override
  String get ach_atk_5 => 'Hormiga bala';

  @override
  String get ach_def_1 => 'Hojas y ramas';

  @override
  String get ach_def_2 => 'Rastro de feromonas';

  @override
  String get ach_def_3 => 'Bivuoac hormiguero';

  @override
  String get ach_def_4 => 'Eusocial';

  @override
  String get ach_def_5 => 'Evolución convergente';

  @override
  String achievementTotalDistanceDescription(String distance) {
    return 'Recorre una distancia total de $distance km';
  }

  @override
  String achievementTotalTimeDescription(String time) {
    return 'Realiza un tiempo total de $time horas en excursiones';
  }

  @override
  String achievementTerritoriesCapturedDescription(String territories) {
    return 'Conquista $territories territorios';
  }

  @override
  String achievementTotalAttackDescription(String points) {
    return 'Produce un total de $points de puntos de ataque';
  }

  @override
  String achievementTotalDefenseDescription(String points) {
    return 'Producr un total de $points de puntos de defensa';
  }

  @override
  String get completed => 'Completado';

  @override
  String get locked => 'Bloqueado';

  @override
  String get unlocked => 'Desbloqueado';

  @override
  String get achievements => 'Logros';

  @override
  String get noAchievementsYet => 'Sin logros aún';

  @override
  String get noAchievements => 'Sin logros';

  @override
  String get noUnlockedAchievementsYet => 'Sin logros desbloqueados aún';

  @override
  String get noUnlockedAchievements => 'Sin logros desbloqueados';

  @override
  String get allAchievementsCompleted => '¡Todos los logros completados!';

  @override
  String get editAccountInfo => 'Editar información';

  @override
  String get shop => 'Tienda';

  @override
  String get customizeAvatar => 'Personalizar Avatar';

  @override
  String get howArePointsCalculated => '¿Cómo se calculan los puntos?';

  @override
  String get pointsCalculationTitle => 'Cálculo de Puntos e Impactos';

  @override
  String get pointsCalculationDescription =>
      'Cada 5 segundos de movimiento se considera 1 Unidad. Durante tu excursión, el reconocimiento de actividad en tiempo real (HAR) reconoce tu movimiento y acumula puntos según tu actividad y velocidad actual.';

  @override
  String get whatAreImpactsTitle => '¿Qué son los Impactos?';

  @override
  String whatAreImpactsDescription(int seconds, num meters) {
    return 'Mientras te desplazas, los puntos se acumulan cada unidad de ${seconds}s. Al completar ${meters}m, ocurre un Impacto, aplicando el total de puntos acumulados como daño de ataque o refuerzo de defensa al territorio. Los Potenciadores equipados aumentan tus impactos.';
  }

  @override
  String get harUnits => 'Unidades HAR';

  @override
  String unitEquals(int seconds) {
    return '1 UNIDAD = ${seconds}s';
  }

  @override
  String get realTimeHar => 'HAR EN TIEMPO REAL';

  @override
  String get trainingMultiplierTitle =>
      'Multiplicadores de Objetivo de Entrenamiento';

  @override
  String get trainingMultiplierDescription =>
      'Completar el objetivo de entrenamiento seleccionado (Distancia, Tiempo, Ritmo o Contrarreloj) aplica un multiplicador de bonificación a todos los puntos de impacto generados durante tu excursión. Si no logras el objetivo, no se aplicará el multiplicador.';

  @override
  String get unit => 'Unidad';

  @override
  String get activityStarted => 'Excursión iniciada';

  @override
  String get vehicleDetectedPaused =>
      'Movimiento en vehículo detectado. Actividad pausada.';

  @override
  String get suspectedInvalidTitle => 'Movimiento sospechoso detectado';

  @override
  String suspectedOnFootDescription(int limit) {
    return 'Movimiento sospechoso por más de $limit unidades consecutivas. Continúa a pie para resumir o presiona Resumir.';
  }

  @override
  String suspectedOnBikeDescription(int limit) {
    return 'Movimiento sospechoso por más de $limit unidades consecutivas. Continúa en bicicleta para resumir o presiona Resumir.';
  }

  @override
  String get autoResumed => 'Movimiento válido detectado. Excursión reanudada.';

  @override
  String get leaveExcursionTitle => '¿ABANDONAR EXCURSIÓN?';

  @override
  String get leaveExcursionDescription =>
      '¿Estás seguro de que deseas salir? El progreso de tu excursión y los impactos se perderán.';

  @override
  String get objectiveNotCompletedTitle => 'OBJETIVO INCOMPLETO';

  @override
  String get objectiveNotCompletedDescription =>
      'Aún no has completado el objetivo de esta excursión. ¿Estás seguro de que deseas finalizar?';

  @override
  String get byLabel => 'por:';

  @override
  String get difficulty => 'Dificultad';

  @override
  String get easy => 'Fácil';

  @override
  String get medium => 'Media';

  @override
  String get hard => 'Difícil';

  @override
  String get total_time => 'Tiempo Total';

  @override
  String get walk_time => 'Tiempo Caminando';

  @override
  String get run_time => 'Tiempo Corriendo';

  @override
  String get bike_time => 'Tiempo en Bicicleta';

  @override
  String get total_distance => 'Distancia Total';

  @override
  String get walk_distance => 'Distancia Caminando';

  @override
  String get run_distance => 'Distancia Corriendo';

  @override
  String get bike_distance => 'Distancia en Bicicleta';

  @override
  String get territories_captured => 'Territorios Capturados';

  @override
  String get route => 'Ruta';

  @override
  String totalDistanceChallengeDescription(int km) {
    return 'Completa ${km}km de actividad total';
  }

  @override
  String activityDistanceChallengeDescription(int km, String activity) {
    return 'Completa ${km}km de $activity';
  }

  @override
  String totalTimeChallengeDescription(int hours) {
    return 'Completa $hours horas de actividad total';
  }

  @override
  String activityTimeChallengeDescription(int hours, String activity) {
    return 'Completa $hours horas de $activity';
  }

  @override
  String territoriesCapturedChallengeDescription(int territories) {
    return 'Captura $territories territorios';
  }

  @override
  String get routeChallengeDescription => 'Completa la ruta de territorios';

  @override
  String get weekChallenges => 'Retos semanales';

  @override
  String get challengesProgress => 'Progreso de Retos';

  @override
  String get complete => 'Completa';

  @override
  String get hoursOfTotalActivity => 'horas en total de actividades';

  @override
  String get hoursOfWalkActivity => 'horas caminando';

  @override
  String get hoursOfRunActivity => 'horas trotando';

  @override
  String get hoursOfBikeActivity => 'horas en bicicleta';

  @override
  String get kmOfTotalActivity => 'km en total de actividades';

  @override
  String get kmOfWalkActivity => 'km caminando';

  @override
  String get kmOfRunActivity => 'km trotando';

  @override
  String get kmOfBikeActivity => 'km en bicicleta';

  @override
  String get capture => 'Captura';

  @override
  String get rewards => 'Recompensas';

  @override
  String get validSummary => 'Excursión Válida';

  @override
  String get standingTime => 'Inmóvil';

  @override
  String get vehicleTime => 'Vehículo';

  @override
  String get unknownTime => 'Inactivo/Otro';

  @override
  String get totalDuration => 'Tiempo Total Transcurrido';

  @override
  String get levelLabel => 'Nivel';

  @override
  String get xpLabel => 'XP';

  @override
  String get xpForNextLevelLabel => 'XP para siguiente nivel';

  @override
  String get events => 'Eventos';

  @override
  String get eventsSubtitle =>
      'Demuestra tu lealtad a la colonia, participando en eventos y compitiendo por recomensas.';

  @override
  String get noActiveEvents => 'No hay eventos activos';

  @override
  String get noActiveEventsDescription =>
      'Como administrador, puedes crear uno nuevo.';

  @override
  String get createNewEvent => 'CREAR NUEVO EVENTO';

  @override
  String get createEventTitle => 'CREAR EVENTO';

  @override
  String hexagonsSelected(int count) {
    return '$count hex';
  }

  @override
  String hexagonsInRoute(int count) {
    return '$count hexágono(s) en la ruta';
  }

  @override
  String get tapMapToSelectHexagons =>
      'Toca el mapa para seleccionar hexágonos';

  @override
  String get clearSelection => 'Limpiar';

  @override
  String get eventNameLabel => 'Nombre del Evento';

  @override
  String get dateAndTimeLabel => 'Fecha y Hora';

  @override
  String get rewardLabel => 'Recompensa';

  @override
  String get details => 'DETALLES';

  @override
  String get save => 'GUARDAR';

  @override
  String get eventDetailsTitle => 'DETALLES DEL EVENTO';

  @override
  String get excursionDetailsTitle => 'DETALLES DE LA EXCURSIÓN';

  @override
  String get editSelection => 'EDITAR SELECCIÓN';

  @override
  String get noBoost => 'SIN BOOST';

  @override
  String get eventNameHint => 'Medio maratón de la ciudad';

  @override
  String get selectRewardTitle => 'Seleccionar Recompensa (Boost)';

  @override
  String get confirmDetails => 'CONFIRMAR DETALLES';

  @override
  String eventSavedSuccess(String name) {
    return 'Evento \"$name\" guardado con éxito';
  }

  @override
  String get startTimestamp => 'Fecha y Hora Inicio';

  @override
  String get endTimestamp => 'Fecha y Hora Fin';

  @override
  String get selectStartTimestamp => 'Seleccionar fecha de inicio';

  @override
  String get selectEndTimestamp => 'Seleccionar fecha de fin';

  @override
  String get boostRewards => 'RECOMPENSAS DE BOOST';

  @override
  String get avatarItemRewards => 'RECOMPENSAS DE ITEMS DE AVATAR';

  @override
  String get selectOnlyOneAvatarItem => 'Selecciona solo un ítem';

  @override
  String get noAvatarItems => 'No hay items de avatar disponibles por ahora.';

  @override
  String get invalidDatesError =>
      'La fecha de fin debe ser posterior a la de inicio.';

  @override
  String get modeLabel => 'Modo';

  @override
  String get freePainting => 'Pintura libre';

  @override
  String get singlePainting => 'Pintura individual';

  @override
  String get eventMustEndBySunday =>
      'El evento debe terminar como máximo el domingo de esa misma semana.';

  @override
  String get eventScheduleLabel => 'HORARIO DEL EVENTO';

  @override
  String get startTimeLabel => 'HORA INICIO';

  @override
  String get endTimeLabel => 'HORA FIN';

  @override
  String get mondayShort => 'LU';

  @override
  String get tuesdayShort => 'MA';

  @override
  String get wednesdayShort => 'MI';

  @override
  String get thursdayShort => 'JU';

  @override
  String get fridayShort => 'VI';

  @override
  String get saturdayShort => 'SÁ';

  @override
  String get sundayShort => 'DO';

  @override
  String get januaryLabel => 'Enero';

  @override
  String get februaryLabel => 'Febrero';

  @override
  String get marchLabel => 'Marzo';

  @override
  String get aprilLabel => 'Abril';

  @override
  String get mayLabel => 'Mayo';

  @override
  String get juneLabel => 'Junio';

  @override
  String get julyLabel => 'Julio';

  @override
  String get augustLabel => 'Agosto';

  @override
  String get septemberLabel => 'Septiembre';

  @override
  String get octoberLabel => 'Octubre';

  @override
  String get novemberLabel => 'Noviembre';

  @override
  String get decemberLabel => 'Diciembre';

  @override
  String get publish => 'Publicar';

  @override
  String get downloadingModel => 'Descargando modelos...';

  @override
  String downloadingModelProgress(int progress) {
    return 'Descargando modelos ($progress%)';
  }

  @override
  String get checkingStorage => 'Verificando almacenamiento local...';

  @override
  String get avatarItemTypeHead => 'Cabeza';

  @override
  String get avatarItemTypeNeck => 'Cuello';

  @override
  String get avatarItemTypeBody => 'Cuerpo';

  @override
  String get avatarItemTypeFootwear => 'Calzado';

  @override
  String get noItemsForCategory =>
      'No hay items disponibles en esta categoría por ahora.';

  @override
  String get comingSoonLabel => 'Próximamente';

  @override
  String get inProgressLabel => 'En progreso';

  @override
  String get endedLabel => 'Terminado';

  @override
  String get editForNewEvent => 'Editar para nuevo';

  @override
  String get showRoute => 'Ver ruta';

  @override
  String get avatarUpdatedSuccess => 'Avatar actualizado';

  @override
  String get avatarUpdateError => 'Error al actualizar el avatar.';

  @override
  String get itemIsLocked => 'Ítem bloqueado';

  @override
  String get cannotSaveLockedItems =>
      'No puedes guardar cambios con ítems bloqueados.';

  @override
  String get profileImage => 'Imagen de Perfil';

  @override
  String get runningGlasses => 'Lentes Corredor';

  @override
  String get headband => 'Banda Deportiva';

  @override
  String get crown => 'Corona';

  @override
  String get cowboyHat => 'Sombrero de Vaquero';

  @override
  String get luchadorMask => 'Máscara de Luchador';

  @override
  String get bandana => 'Bandana';

  @override
  String get medal1 => 'Medalla 1';

  @override
  String get medal2 => 'Medalla 2';

  @override
  String get medal3 => 'Medalla 3';

  @override
  String get luchadorCape => 'Capa de Luchador';

  @override
  String get kingCape => 'Capa de Rey';

  @override
  String get luchadorBelt => 'Cinturón de Luchador';

  @override
  String get cowboyBelt => 'Cinturón de Vaquero';

  @override
  String get fannyPack => 'Riñonera';

  @override
  String get leaf => 'Hoja';

  @override
  String get tShirt => 'Playera';

  @override
  String get backpack => 'Mochila';

  @override
  String get cowboyBoots => 'Botas de Vaquero';

  @override
  String get runningShoes => 'Tennis Corredor';

  @override
  String get sandals => 'Sandalias';

  @override
  String notification_join_team_request_accepted(String colonyName) {
    return 'Has sido aceptado en la colonia $colonyName';
  }

  @override
  String notification_join_team_request_denied(String colonyName) {
    return 'Se te ha denegado unirte a la colonia $colonyName';
  }

  @override
  String notification_team_kick(String colonyName) {
    return 'Te han exiliado de la colonia $colonyName';
  }

  @override
  String notification_event(String eventName) {
    return '$eventName ocurrirá pronto. Visita la sección de Eventos.';
  }

  @override
  String get notificationsTitle => 'NOTIFICACIONES';

  @override
  String get globalNotifications => 'Global';

  @override
  String get personalNotifications => 'Personal';

  @override
  String get noGlobalNotifications => 'No hay notificaciones globales.';

  @override
  String get noPersonalNotifications => 'No hay notificaciones personales.';

  @override
  String get deleteNotification => 'Eliminar notificación';

  @override
  String excursionNotificationBody(
    Object activity,
    Object distance,
    Object time,
  ) {
    return 'Tiempo: $time | Distancia: $distance | Actividad: $activity';
  }

  @override
  String get blockedToExcursionTitle => 'HORMIGA SOLITARIA';

  @override
  String get blockedToExcursionText =>
      'Debes ser parte de una Colonia para empezar una excursión';

  @override
  String get item => 'Ítem';

  @override
  String get items => 'Ítems';

  @override
  String get bundle => 'Paquete';

  @override
  String get bundles => 'Paquetes';

  @override
  String get owned => 'ADQUIRIDO';

  @override
  String get buy => 'COMPRAR';

  @override
  String get confirmPurchase => 'CONFIRMAR COMPRA';

  @override
  String confirmPurchaseMessage(String name, int price) {
    return '¿Estás seguro de que deseas comprar \"$name\" por $price monedas?';
  }

  @override
  String get noItemOffers => 'No hay ofertas de ítems disponibles';

  @override
  String get noBundleOffers => 'No hay ofertas de paquetes disponibles';

  @override
  String successfullyPurchased(String name) {
    return '¡Compra exitosa de $name!';
  }

  @override
  String get purchaseFailed => 'Error al comprar';

  @override
  String get offline => 'Sin conexión';

  @override
  String get reconnect => 'Reconectar';

  @override
  String get stillOffline =>
      'Sigues sin conexión. Comprueba tu conexión a internet.';

  @override
  String get eventsUnavailableOffline =>
      'Los eventos no están disponibles sin conexión.';

  @override
  String get challengesUnavailableOffline =>
      'Los retos no están disponibles sin conexión.';

  @override
  String get loadingMap => 'CARGANDO MAPA...';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get lastWeek => 'SEMANA ANTERIOR';

  @override
  String get week => 'SEMANA';

  @override
  String get fee => 'Cuota';

  @override
  String get weeklyActivityChart => 'MINUTOS DE ACTIVIDAD';
}
