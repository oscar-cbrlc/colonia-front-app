import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @coloniaTitle.
  ///
  /// In es, this message translates to:
  /// **'Colonia'**
  String get coloniaTitle;

  /// No description provided for @downloadModelsTitle.
  ///
  /// In es, this message translates to:
  /// **'Descargar Modelos'**
  String get downloadModelsTitle;

  /// No description provided for @downloadModelsMessage.
  ///
  /// In es, this message translates to:
  /// **'Para ver y personalizar avatares, necesitas descargar los modelos. Recomendamos conectarte a Wi-Fi. ¿Deseas descargarlos ahora?'**
  String get downloadModelsMessage;

  /// No description provided for @downloadingModelsTitle.
  ///
  /// In es, this message translates to:
  /// **'Descargando Modelos...'**
  String get downloadingModelsTitle;

  /// No description provided for @downloadModelsProgress.
  ///
  /// In es, this message translates to:
  /// **'Descargando modelos de avatar ({progress}%)'**
  String downloadModelsProgress(Object progress);

  /// No description provided for @download.
  ///
  /// In es, this message translates to:
  /// **'Descargar'**
  String get download;

  /// No description provided for @downloadModels.
  ///
  /// In es, this message translates to:
  /// **'Descargar Modelos de Avatar'**
  String get downloadModels;

  /// No description provided for @checkingForModelUpdatesTitle.
  ///
  /// In es, this message translates to:
  /// **'Buscando Actualizaciones...'**
  String get checkingForModelUpdatesTitle;

  /// No description provided for @checkingForModelUpdatesMessage.
  ///
  /// In es, this message translates to:
  /// **'Comprobando actualizaciones de modelos...'**
  String get checkingForModelUpdatesMessage;

  /// No description provided for @newModelsAvailableTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevos Modelos Disponibles'**
  String get newModelsAvailableTitle;

  /// No description provided for @newModelsAvailableMessage.
  ///
  /// In es, this message translates to:
  /// **'Hay nuevos modelos disponibles para descargar. Para ver y personalizar avatares, necesitas descargar los modelos. Recomendamos conectarte a Wi-Fi. ¿Deseas descargarlos ahora?'**
  String get newModelsAvailableMessage;

  /// No description provided for @versionNotesTitle.
  ///
  /// In es, this message translates to:
  /// **'NOTAS DE LA VERSIÓN {version}'**
  String versionNotesTitle(String version);

  /// No description provided for @versionNotesSummary.
  ///
  /// In es, this message translates to:
  /// **'• Seguimiento de actividad en tiempo real\n• Captura de territorios\n• Participación por equipos\n• Potenciadores e inventario\n• Desafios semanales y eventos\n• Personalización y tienda de avatares\n'**
  String get versionNotesSummary;

  /// No description provided for @tutorial.
  ///
  /// In es, this message translates to:
  /// **'Tutorial'**
  String get tutorial;

  /// No description provided for @tutorialTitle.
  ///
  /// In es, this message translates to:
  /// **'EMPIEZA TU EXCURSIÓN'**
  String get tutorialTitle;

  /// No description provided for @tutorialInfo.
  ///
  /// In es, this message translates to:
  /// **'El mundo es tuyo para conquistar.\nParticipa con otras hormigas para hacer crecer la Colonia, protegerla e invadir territorios en su nombre.'**
  String get tutorialInfo;

  /// No description provided for @tutorialTeamSubtitle.
  ///
  /// In es, this message translates to:
  /// **'1. Únete a una Colonia o crea la tuya'**
  String get tutorialTeamSubtitle;

  /// No description provided for @tutorialTeamInfo1.
  ///
  /// In es, this message translates to:
  /// **'Visita Colonias, conoce a sus miembros y su influencia. Únete y forma parte de algo más grande.'**
  String get tutorialTeamInfo1;

  /// No description provided for @tutorialTeamInfo2.
  ///
  /// In es, this message translates to:
  /// **'Crea tu propia Colonia y empieza desde abajo a crecer tu influencia para que otros te sigan.'**
  String get tutorialTeamInfo2;

  /// No description provided for @tutorialActivitySubtitle.
  ///
  /// In es, this message translates to:
  /// **'2. Inicia una Excursión'**
  String get tutorialActivitySubtitle;

  /// No description provided for @tutorialActivityInfo1.
  ///
  /// In es, this message translates to:
  /// **'Escoge tu recorrido'**
  String get tutorialActivityInfo1;

  /// No description provided for @tutorialActivityInfo2.
  ///
  /// In es, this message translates to:
  /// **'Define tu objetivo'**
  String get tutorialActivityInfo2;

  /// No description provided for @tutorialActivityInfo3.
  ///
  /// In es, this message translates to:
  /// **'Empieza tu excursión y conquista territorios'**
  String get tutorialActivityInfo3;

  /// No description provided for @tutorialProfileSubtitle.
  ///
  /// In es, this message translates to:
  /// **'3. Visita tu Perfil'**
  String get tutorialProfileSubtitle;

  /// No description provided for @tutorialProfileInfo1.
  ///
  /// In es, this message translates to:
  /// **'Cambia tu nombre'**
  String get tutorialProfileInfo1;

  /// No description provided for @tutorialProfileInfo2.
  ///
  /// In es, this message translates to:
  /// **'Modifica tu avatar'**
  String get tutorialProfileInfo2;

  /// No description provided for @tutorialProfileInfo3.
  ///
  /// In es, this message translates to:
  /// **'Revisa tus logros y progreso'**
  String get tutorialProfileInfo3;

  /// No description provided for @tutorialChallengesAndEventsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'4. Completa retos y participa en eventos por recompensas'**
  String get tutorialChallengesAndEventsSubtitle;

  /// No description provided for @tutorialChallengesAndEventsInfo1.
  ///
  /// In es, this message translates to:
  /// **'Participa en desafíos semanales para subir tu experiencia.'**
  String get tutorialChallengesAndEventsInfo1;

  /// No description provided for @tutorialChallengesAndEventsInfo2.
  ///
  /// In es, this message translates to:
  /// **'Explora eventos próximos y participa con la comunidad.'**
  String get tutorialChallengesAndEventsInfo2;

  /// No description provided for @tutorialSectionInfo.
  ///
  /// In es, this message translates to:
  /// **'Info'**
  String get tutorialSectionInfo;

  /// No description provided for @tutorialSectionTeam.
  ///
  /// In es, this message translates to:
  /// **'Colonia'**
  String get tutorialSectionTeam;

  /// No description provided for @tutorialSectionActivity.
  ///
  /// In es, this message translates to:
  /// **'Excursión'**
  String get tutorialSectionActivity;

  /// No description provided for @tutorialSectionProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get tutorialSectionProfile;

  /// No description provided for @tutorialSectionChallenges.
  ///
  /// In es, this message translates to:
  /// **'Retos'**
  String get tutorialSectionChallenges;

  /// No description provided for @tutorialSectionEvents.
  ///
  /// In es, this message translates to:
  /// **'Eventos'**
  String get tutorialSectionEvents;

  /// No description provided for @tutorialSectionChallengesAndEvents.
  ///
  /// In es, this message translates to:
  /// **'Retos y Eventos'**
  String get tutorialSectionChallengesAndEvents;

  /// No description provided for @tutorialNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get tutorialNext;

  /// No description provided for @tutorialPrevious.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get tutorialPrevious;

  /// No description provided for @tutorialFinish.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get tutorialFinish;

  /// No description provided for @tutorialSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get tutorialSkip;

  /// No description provided for @tutorialOnFoot.
  ///
  /// In es, this message translates to:
  /// **'A PIE'**
  String get tutorialOnFoot;

  /// No description provided for @tutorialOnBike.
  ///
  /// In es, this message translates to:
  /// **'EN BICICLETA'**
  String get tutorialOnBike;

  /// No description provided for @tutorialTerritoriesTitle.
  ///
  /// In es, this message translates to:
  /// **'Territorios y HP'**
  String get tutorialTerritoriesTitle;

  /// No description provided for @tutorialTerritoriesInfo.
  ///
  /// In es, this message translates to:
  /// **'El mapa está dividido en territorios. Cada territorio posee Puntos de Vida (HP). Al realizar excursiones generas puntos de impacto: si un territorio enemigo llega a 0 HP, tu Colonia lo conquista; si pertenece a tu Colonia, restauras sus HP para defenderlo.'**
  String get tutorialTerritoriesInfo;

  /// No description provided for @tutorialObjectivesTitle.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVOS DE ENTRENAMIENTO'**
  String get tutorialObjectivesTitle;

  /// No description provided for @avatar.
  ///
  /// In es, this message translates to:
  /// **'Avatar'**
  String get avatar;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get about;

  /// No description provided for @aboutTitle.
  ///
  /// In es, this message translates to:
  /// **'ACERCA DE COLONIA'**
  String get aboutTitle;

  /// No description provided for @modelDesignerAttribution.
  ///
  /// In es, this message translates to:
  /// **'Modelos por'**
  String get modelDesignerAttribution;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @deleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Cuenta'**
  String get deleteAccount;

  /// No description provided for @deleteAccountDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar Cuenta?'**
  String get deleteAccountDialogTitle;

  /// No description provided for @deleteAccountDialogMessage.
  ///
  /// In es, this message translates to:
  /// **'Esta acción es permanente y no se puede deshacer. Todo tu progreso, objetos y datos de perfil se borrarán.'**
  String get deleteAccountDialogMessage;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Estás completamente seguro?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Esta es tu última advertencia. Tu cuenta se eliminará permanentemente y no se podrá recuperar.'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @yesDelete.
  ///
  /// In es, this message translates to:
  /// **'Sí, Eliminar'**
  String get yesDelete;

  /// No description provided for @startYourExcursion.
  ///
  /// In es, this message translates to:
  /// **'Empieza tu excursión'**
  String get startYourExcursion;

  /// No description provided for @loginOrSignUp.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión o registrarse'**
  String get loginOrSignUp;

  /// No description provided for @continueWithEmail.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Email'**
  String get continueWithEmail;

  /// No description provided for @continueWithGoogle.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Apple'**
  String get continueWithApple;

  /// No description provided for @selectYourAuthPref.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu método de preferencia para iniciar tu cuenta'**
  String get selectYourAuthPref;

  /// No description provided for @ifCreatingNewAccount.
  ///
  /// In es, this message translates to:
  /// **'Si estás creando una nueva cuenta, '**
  String get ifCreatingNewAccount;

  /// No description provided for @selectingThisBoxConfirms.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar esta caja confirma que aceptas el '**
  String get selectingThisBoxConfirms;

  /// No description provided for @privacyNotice.
  ///
  /// In es, this message translates to:
  /// **'Aviso de Privacidad'**
  String get privacyNotice;

  /// No description provided for @termsAndConditions.
  ///
  /// In es, this message translates to:
  /// **'Términos y Condiciones'**
  String get termsAndConditions;

  /// No description provided for @and.
  ///
  /// In es, this message translates to:
  /// **'y'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get privacyPolicy;

  /// No description provided for @willApply.
  ///
  /// In es, this message translates to:
  /// **'se aplicarán'**
  String get willApply;

  /// No description provided for @notValidInput.
  ///
  /// In es, this message translates to:
  /// **'No es una entrada válida'**
  String get notValidInput;

  /// No description provided for @enterYourEmail.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email para iniciar sesión o crear una cuenta'**
  String get enterYourEmail;

  /// No description provided for @emailAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección email'**
  String get emailAddress;

  /// No description provided for @continueM.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueM;

  /// No description provided for @createPass.
  ///
  /// In es, this message translates to:
  /// **'Crear contraseña'**
  String get createPass;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In es, this message translates to:
  /// **'Confirmar contraseña'**
  String get confirmPassword;

  /// No description provided for @register.
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get register;

  /// No description provided for @yourPasswordMustInclude.
  ///
  /// In es, this message translates to:
  /// **'Tu contraseña debe incluir:'**
  String get yourPasswordMustInclude;

  /// No description provided for @atLeast8Characters.
  ///
  /// In es, this message translates to:
  /// **'Al menos 8 caracteres'**
  String get atLeast8Characters;

  /// No description provided for @oneUppercaseLetter.
  ///
  /// In es, this message translates to:
  /// **'Una letra mayúscula'**
  String get oneUppercaseLetter;

  /// No description provided for @oneLowercaseLetter.
  ///
  /// In es, this message translates to:
  /// **'Una letra minúscula'**
  String get oneLowercaseLetter;

  /// No description provided for @oneNumber.
  ///
  /// In es, this message translates to:
  /// **'Un número'**
  String get oneNumber;

  /// No description provided for @oneSpecialCharacter.
  ///
  /// In es, this message translates to:
  /// **'Un carácter especial'**
  String get oneSpecialCharacter;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginTitle;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordLabel;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginButton;

  /// No description provided for @errorEmptyPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña no puede estar vacía'**
  String get errorEmptyPassword;

  /// No description provided for @createUsername.
  ///
  /// In es, this message translates to:
  /// **'Crea tu nombre de usuario'**
  String get createUsername;

  /// No description provided for @usernameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de usuario'**
  String get usernameLabel;

  /// No description provided for @usernameCannotBeEmpty.
  ///
  /// In es, this message translates to:
  /// **'El nombre de usuario no puede estar vacío'**
  String get usernameCannotBeEmpty;

  /// No description provided for @usernameHint.
  ///
  /// In es, this message translates to:
  /// **'Cataglyphis-Maximus-99'**
  String get usernameHint;

  /// No description provided for @usernameGuide.
  ///
  /// In es, this message translates to:
  /// **'Guía de nombre:'**
  String get usernameGuide;

  /// No description provided for @beBetween4and16Chars.
  ///
  /// In es, this message translates to:
  /// **'Entre 4-16 characters'**
  String get beBetween4and16Chars;

  /// No description provided for @onlyContainUsernameChars.
  ///
  /// In es, this message translates to:
  /// **'Se permiten letras, números, -, _, ?, !'**
  String get onlyContainUsernameChars;

  /// No description provided for @createANameToIdentifyYou.
  ///
  /// In es, this message translates to:
  /// **'Crea un nombre para que otros te identifiquen'**
  String get createANameToIdentifyYou;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get saveChanges;

  /// No description provided for @map.
  ///
  /// In es, this message translates to:
  /// **'Mapa'**
  String get map;

  /// No description provided for @team.
  ///
  /// In es, this message translates to:
  /// **'Colonia'**
  String get team;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @startActivity.
  ///
  /// In es, this message translates to:
  /// **'Empezar excursión'**
  String get startActivity;

  /// No description provided for @onFoot.
  ///
  /// In es, this message translates to:
  /// **'A pie'**
  String get onFoot;

  /// No description provided for @onBike.
  ///
  /// In es, this message translates to:
  /// **'En Bicicleta'**
  String get onBike;

  /// No description provided for @walk.
  ///
  /// In es, this message translates to:
  /// **'Caminar'**
  String get walk;

  /// No description provided for @run.
  ///
  /// In es, this message translates to:
  /// **'Correr'**
  String get run;

  /// No description provided for @bike.
  ///
  /// In es, this message translates to:
  /// **'Bicicleta'**
  String get bike;

  /// No description provided for @vehicle.
  ///
  /// In es, this message translates to:
  /// **'Vehículo'**
  String get vehicle;

  /// No description provided for @standing.
  ///
  /// In es, this message translates to:
  /// **'Inmóvil'**
  String get standing;

  /// No description provided for @suspicious.
  ///
  /// In es, this message translates to:
  /// **'Sospechosa'**
  String get suspicious;

  /// No description provided for @unknown.
  ///
  /// In es, this message translates to:
  /// **'Descnonocido'**
  String get unknown;

  /// No description provided for @analyzing.
  ///
  /// In es, this message translates to:
  /// **'Analizando'**
  String get analyzing;

  /// No description provided for @activity.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get activity;

  /// No description provided for @training.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento'**
  String get training;

  /// No description provided for @free.
  ///
  /// In es, this message translates to:
  /// **'Libre'**
  String get free;

  /// No description provided for @distance.
  ///
  /// In es, this message translates to:
  /// **'Distancia'**
  String get distance;

  /// No description provided for @time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo'**
  String get time;

  /// No description provided for @pace.
  ///
  /// In es, this message translates to:
  /// **'Ritmo'**
  String get pace;

  /// No description provided for @timeTrial.
  ///
  /// In es, this message translates to:
  /// **'Contrarreloj'**
  String get timeTrial;

  /// No description provided for @setObjective.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get setObjective;

  /// No description provided for @speed.
  ///
  /// In es, this message translates to:
  /// **'Velocidad'**
  String get speed;

  /// No description provided for @speedAbr.
  ///
  /// In es, this message translates to:
  /// **'vel'**
  String get speedAbr;

  /// No description provided for @speedModifier.
  ///
  /// In es, this message translates to:
  /// **'Modificador de Velocidad'**
  String get speedModifier;

  /// No description provided for @km.
  ///
  /// In es, this message translates to:
  /// **'km'**
  String get km;

  /// No description provided for @meters.
  ///
  /// In es, this message translates to:
  /// **'metros'**
  String get meters;

  /// No description provided for @hours.
  ///
  /// In es, this message translates to:
  /// **'horas'**
  String get hours;

  /// No description provided for @min.
  ///
  /// In es, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @sec.
  ///
  /// In es, this message translates to:
  /// **'seg'**
  String get sec;

  /// No description provided for @targetPace.
  ///
  /// In es, this message translates to:
  /// **'Ritmo objetivo'**
  String get targetPace;

  /// No description provided for @confirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @pause.
  ///
  /// In es, this message translates to:
  /// **'Pausa'**
  String get pause;

  /// No description provided for @stop.
  ///
  /// In es, this message translates to:
  /// **'Detener'**
  String get stop;

  /// No description provided for @resume.
  ///
  /// In es, this message translates to:
  /// **'Reanudar'**
  String get resume;

  /// No description provided for @finish.
  ///
  /// In es, this message translates to:
  /// **'Finalizar'**
  String get finish;

  /// No description provided for @thumbnailUploaded.
  ///
  /// In es, this message translates to:
  /// **'Miniatura subida exitosamente'**
  String get thumbnailUploaded;

  /// No description provided for @equipped.
  ///
  /// In es, this message translates to:
  /// **'EQUIPADO'**
  String get equipped;

  /// No description provided for @teamRoleLeader.
  ///
  /// In es, this message translates to:
  /// **'Líder'**
  String get teamRoleLeader;

  /// No description provided for @teamRoleModerator.
  ///
  /// In es, this message translates to:
  /// **'Moderador'**
  String get teamRoleModerator;

  /// No description provided for @teamRoleMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro'**
  String get teamRoleMember;

  /// No description provided for @setUpActivity.
  ///
  /// In es, this message translates to:
  /// **'Configurar excursión'**
  String get setUpActivity;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'Iniciar'**
  String get start;

  /// No description provided for @timeUp.
  ///
  /// In es, this message translates to:
  /// **'Tiempo terminado'**
  String get timeUp;

  /// No description provided for @objectiveAchieved.
  ///
  /// In es, this message translates to:
  /// **'Objetivo logrado'**
  String get objectiveAchieved;

  /// No description provided for @objectiveFailed.
  ///
  /// In es, this message translates to:
  /// **'Objetivo no logrado'**
  String get objectiveFailed;

  /// No description provided for @success.
  ///
  /// In es, this message translates to:
  /// **'Éxito'**
  String get success;

  /// No description provided for @remaining.
  ///
  /// In es, this message translates to:
  /// **'Restante'**
  String get remaining;

  /// No description provided for @failed.
  ///
  /// In es, this message translates to:
  /// **'Fallido'**
  String get failed;

  /// No description provided for @trainingFinished.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento terminado'**
  String get trainingFinished;

  /// No description provided for @activitySummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen de excursión'**
  String get activitySummary;

  /// No description provided for @errorSavingActivity.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar la excursión'**
  String get errorSavingActivity;

  /// No description provided for @nextImpact.
  ///
  /// In es, this message translates to:
  /// **'Próximo impacto'**
  String get nextImpact;

  /// No description provided for @youNotHaveTeam.
  ///
  /// In es, this message translates to:
  /// **'No eres miembro de una Colonia'**
  String get youNotHaveTeam;

  /// No description provided for @createTeam.
  ///
  /// In es, this message translates to:
  /// **'Crear una Colonia'**
  String get createTeam;

  /// No description provided for @joinATeam.
  ///
  /// In es, this message translates to:
  /// **'Unirse a una Colonia'**
  String get joinATeam;

  /// No description provided for @joinTeam.
  ///
  /// In es, this message translates to:
  /// **'Unirse a Colonia'**
  String get joinTeam;

  /// No description provided for @description.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get description;

  /// No description provided for @teamMembers.
  ///
  /// In es, this message translates to:
  /// **'Miembros de Colonia'**
  String get teamMembers;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// No description provided for @accessType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de acceso'**
  String get accessType;

  /// No description provided for @location.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get location;

  /// No description provided for @private.
  ///
  /// In es, this message translates to:
  /// **'Privado'**
  String get private;

  /// No description provided for @public.
  ///
  /// In es, this message translates to:
  /// **'Público'**
  String get public;

  /// No description provided for @color.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @info.
  ///
  /// In es, this message translates to:
  /// **'Info'**
  String get info;

  /// Message shown when a member has joined from the team
  ///
  /// In es, this message translates to:
  /// **'{username} se ha unido a la colonia'**
  String teamJoin(String username);

  /// Message shown when a member has been exiled from the team
  ///
  /// In es, this message translates to:
  /// **'{userTrigger} ha exiliado a {username} de la colonia'**
  String teamKick(String userTrigger, String username);

  /// Message shown when a member has left from the team
  ///
  /// In es, this message translates to:
  /// **'{username} ha abandonado la colonia'**
  String teamExit(String username);

  /// Message shown when a member request has been accepted into the team
  ///
  /// In es, this message translates to:
  /// **'{userTrigger} ha aceptado a {username} en la colonia'**
  String teamAccept(String userTrigger, String username);

  /// Message shown when a member has been promoted in the team
  ///
  /// In es, this message translates to:
  /// **'{userTrigger} ha ascendido a {username}'**
  String teamPromote(String userTrigger, String username);

  /// Message shown when a member has been demoted in the team
  ///
  /// In es, this message translates to:
  /// **'{userTrigger} ha degradado a {username}'**
  String teamDemote(String userTrigger, String username);

  /// No description provided for @myTrainings.
  ///
  /// In es, this message translates to:
  /// **'MIS EXCURSIONES'**
  String get myTrainings;

  /// No description provided for @excursions.
  ///
  /// In es, this message translates to:
  /// **'Excursiones'**
  String get excursions;

  /// No description provided for @myTrainingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Historial de excursiones y estadísticas de territorio'**
  String get myTrainingsSubtitle;

  /// No description provided for @noTrainingsYet.
  ///
  /// In es, this message translates to:
  /// **'No hay excursiones registradas aún'**
  String get noTrainingsYet;

  /// No description provided for @noTrainingsYetDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa una excursión para ver tu historial y estadísticas aquí.'**
  String get noTrainingsYetDescription;

  /// No description provided for @trainingsUnavailableOffline.
  ///
  /// In es, this message translates to:
  /// **'Las excursiones no están disponibles sin conexión'**
  String get trainingsUnavailableOffline;

  /// No description provided for @boostUsed.
  ///
  /// In es, this message translates to:
  /// **'POTENCIADOR USADO'**
  String get boostUsed;

  /// No description provided for @activities.
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDADES'**
  String get activities;

  /// No description provided for @colonyChat.
  ///
  /// In es, this message translates to:
  /// **'Chat'**
  String get colonyChat;

  /// No description provided for @noMessagesYet.
  ///
  /// In es, this message translates to:
  /// **'No hay mensajes aún'**
  String get noMessagesYet;

  /// No description provided for @typeMessage.
  ///
  /// In es, this message translates to:
  /// **'Escribe un mensaje...'**
  String get typeMessage;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @memberKicked.
  ///
  /// In es, this message translates to:
  /// **'Miembro expulsado de la colonia'**
  String get memberKicked;

  /// No description provided for @leaderLeaveError.
  ///
  /// In es, this message translates to:
  /// **'No puedes dejar la colonia como Líder. Por favor, promueve a otro miembro a Líder primero.'**
  String get leaderLeaveError;

  /// No description provided for @onlyMemberDeleteError.
  ///
  /// In es, this message translates to:
  /// **'Eres el único miembro. Por favor, elimina la colonia en su lugar.'**
  String get onlyMemberDeleteError;

  /// No description provided for @leaveColonyTitle.
  ///
  /// In es, this message translates to:
  /// **'Dejar Colonia'**
  String get leaveColonyTitle;

  /// No description provided for @leaveColonyConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres dejar esta colonia?'**
  String get leaveColonyConfirm;

  /// No description provided for @leave.
  ///
  /// In es, this message translates to:
  /// **'Dejar'**
  String get leave;

  /// No description provided for @leftColony.
  ///
  /// In es, this message translates to:
  /// **'Has dejado la colonia'**
  String get leftColony;

  /// No description provided for @actionRequired.
  ///
  /// In es, this message translates to:
  /// **'Acción Requerida'**
  String get actionRequired;

  /// No description provided for @exploreColonies.
  ///
  /// In es, this message translates to:
  /// **'EXPLORAR COLONIAS'**
  String get exploreColonies;

  /// No description provided for @searchByName.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre...'**
  String get searchByName;

  /// No description provided for @noColoniesFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron colonias'**
  String get noColoniesFound;

  /// No description provided for @requestCancelled.
  ///
  /// In es, this message translates to:
  /// **'Solicitud cancelada'**
  String get requestCancelled;

  /// No description provided for @viewSentRequests.
  ///
  /// In es, this message translates to:
  /// **'VER SOLICITUDES ENVIADAS'**
  String get viewSentRequests;

  /// No description provided for @joinRequests.
  ///
  /// In es, this message translates to:
  /// **'SOLICITUDES'**
  String get joinRequests;

  /// No description provided for @leaveColony.
  ///
  /// In es, this message translates to:
  /// **'DEJAR COLONIA'**
  String get leaveColony;

  /// No description provided for @ok.
  ///
  /// In es, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @colonyNotFound.
  ///
  /// In es, this message translates to:
  /// **'Colonia no encontrada'**
  String get colonyNotFound;

  /// No description provided for @requestRejected.
  ///
  /// In es, this message translates to:
  /// **'Solicitud rechazada'**
  String get requestRejected;

  /// No description provided for @requestPending.
  ///
  /// In es, this message translates to:
  /// **'Solicitud pendiente'**
  String get requestPending;

  /// No description provided for @failedToCancelRequest.
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar la solicitud'**
  String get failedToCancelRequest;

  /// No description provided for @declineRequest.
  ///
  /// In es, this message translates to:
  /// **'Rechazar solicitud'**
  String get declineRequest;

  /// No description provided for @successfullyJoinedColony.
  ///
  /// In es, this message translates to:
  /// **'Te has unido a la colonia exitosamente'**
  String get successfullyJoinedColony;

  /// No description provided for @requestSentSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Solicitud enviada exitosamente'**
  String get requestSentSuccessfully;

  /// No description provided for @requestToJoin.
  ///
  /// In es, this message translates to:
  /// **'Solicitar unirse'**
  String get requestToJoin;

  /// No description provided for @memberPromotedToMod.
  ///
  /// In es, this message translates to:
  /// **'Miembro ascendido a moderador'**
  String get memberPromotedToMod;

  /// No description provided for @promoteToModConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres ascender a {username} a Moderador?'**
  String promoteToModConfirm(String username);

  /// No description provided for @promoteToLeaderConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres ascender a {username} a Líder? Perderás tus privilegios de Líder.'**
  String promoteToLeaderConfirm(String username);

  /// No description provided for @leadershipTransferred.
  ///
  /// In es, this message translates to:
  /// **'Liderazgo transferido'**
  String get leadershipTransferred;

  /// No description provided for @memberDemotedToMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro descendido a miembro'**
  String get memberDemotedToMember;

  /// No description provided for @demoteToMemberConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres descender a {username} a Miembro?'**
  String demoteToMemberConfirm(String username);

  /// No description provided for @kickMemberConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres exiliar a {username} de la colonia?'**
  String kickMemberConfirm(String username);

  /// No description provided for @colonyDeleted.
  ///
  /// In es, this message translates to:
  /// **'Colonia eliminada'**
  String get colonyDeleted;

  /// No description provided for @deleteColony.
  ///
  /// In es, this message translates to:
  /// **'Eliminar colonia'**
  String get deleteColony;

  /// No description provided for @deleteColonyConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres eliminar esta colonia?'**
  String get deleteColonyConfirm;

  /// No description provided for @kickMember.
  ///
  /// In es, this message translates to:
  /// **'Exiliar miembro'**
  String get kickMember;

  /// No description provided for @kick.
  ///
  /// In es, this message translates to:
  /// **'Exiliar'**
  String get kick;

  /// No description provided for @promoteToModerator.
  ///
  /// In es, this message translates to:
  /// **'Ascender a moderador'**
  String get promoteToModerator;

  /// No description provided for @promoteToLeader.
  ///
  /// In es, this message translates to:
  /// **'Ascender a líder'**
  String get promoteToLeader;

  /// No description provided for @demote.
  ///
  /// In es, this message translates to:
  /// **'Descender'**
  String get demote;

  /// No description provided for @demoteToMember.
  ///
  /// In es, this message translates to:
  /// **'Descender a miembro'**
  String get demoteToMember;

  /// No description provided for @transferLeadership.
  ///
  /// In es, this message translates to:
  /// **'Transferir Liderazgo'**
  String get transferLeadership;

  /// No description provided for @promote.
  ///
  /// In es, this message translates to:
  /// **'Ascender'**
  String get promote;

  /// No description provided for @cannotDelete.
  ///
  /// In es, this message translates to:
  /// **'No se puede eliminar'**
  String get cannotDelete;

  /// No description provided for @cannotDeleteActiveMembers.
  ///
  /// In es, this message translates to:
  /// **'No puedes eliminar una colonia con miembros activos'**
  String get cannotDeleteActiveMembers;

  /// No description provided for @colonyUpdatedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Colonia actualizada exitosamente'**
  String get colonyUpdatedSuccessfully;

  /// No description provided for @colonyCreatedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Colonia creada exitosamente'**
  String get colonyCreatedSuccessfully;

  /// No description provided for @accepted.
  ///
  /// In es, this message translates to:
  /// **'aceptado'**
  String get accepted;

  /// No description provided for @justNow.
  ///
  /// In es, this message translates to:
  /// **'Justo ahora'**
  String get justNow;

  /// No description provided for @daysAgo.
  ///
  /// In es, this message translates to:
  /// **'hace {days}d'**
  String daysAgo(int days);

  /// No description provided for @hoursAgo.
  ///
  /// In es, this message translates to:
  /// **'hace {hours}h'**
  String hoursAgo(int hours);

  /// No description provided for @minutesAgo.
  ///
  /// In es, this message translates to:
  /// **'hace {minutes}m'**
  String minutesAgo(int minutes);

  /// No description provided for @noDescription.
  ///
  /// In es, this message translates to:
  /// **'Sin descripción'**
  String get noDescription;

  /// No description provided for @members.
  ///
  /// In es, this message translates to:
  /// **'MIEMBROS'**
  String get members;

  /// No description provided for @territories.
  ///
  /// In es, this message translates to:
  /// **'TERRITORIOS'**
  String get territories;

  /// No description provided for @attack.
  ///
  /// In es, this message translates to:
  /// **'ATAQUE'**
  String get attack;

  /// No description provided for @defense.
  ///
  /// In es, this message translates to:
  /// **'DEFENSA'**
  String get defense;

  /// No description provided for @leader.
  ///
  /// In es, this message translates to:
  /// **'LÍDER'**
  String get leader;

  /// No description provided for @moderators.
  ///
  /// In es, this message translates to:
  /// **'MODERADORES'**
  String get moderators;

  /// No description provided for @colonyMembers.
  ///
  /// In es, this message translates to:
  /// **'MIEMBROS DE COLONIA'**
  String get colonyMembers;

  /// No description provided for @sentRequests.
  ///
  /// In es, this message translates to:
  /// **'SOLICITUDES ENVIADAS'**
  String get sentRequests;

  /// No description provided for @sortByOldest.
  ///
  /// In es, this message translates to:
  /// **'Ordenar por más antiguo'**
  String get sortByOldest;

  /// No description provided for @sortByNewest.
  ///
  /// In es, this message translates to:
  /// **'Ordenar por más reciente'**
  String get sortByNewest;

  /// No description provided for @cancelRequest.
  ///
  /// In es, this message translates to:
  /// **'Cancelar solicitud'**
  String get cancelRequest;

  /// No description provided for @noPendingRequests.
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes pendientes'**
  String get noPendingRequests;

  /// No description provided for @noSentRequests.
  ///
  /// In es, this message translates to:
  /// **'No has enviado ninguna solicitud de unión'**
  String get noSentRequests;

  /// No description provided for @results.
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get results;

  /// No description provided for @missionComplete.
  ///
  /// In es, this message translates to:
  /// **'MISIÓN COMPLETADA'**
  String get missionComplete;

  /// No description provided for @objectiveNotMet.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO NO LOGRADO'**
  String get objectiveNotMet;

  /// No description provided for @claimedTerritory.
  ///
  /// In es, this message translates to:
  /// **'TERRITORIO CONQUISTADO'**
  String get claimedTerritory;

  /// No description provided for @territoryAttacked.
  ///
  /// In es, this message translates to:
  /// **'TERRITORIO ATACADO'**
  String get territoryAttacked;

  /// No description provided for @territoryDefended.
  ///
  /// In es, this message translates to:
  /// **'TERRITORIO DEFENDIDO'**
  String get territoryDefended;

  /// No description provided for @territoryCaptured.
  ///
  /// In es, this message translates to:
  /// **'TERRITORIO CONQUISTADO'**
  String get territoryCaptured;

  /// No description provided for @healthPoints.
  ///
  /// In es, this message translates to:
  /// **'PUNTOS DE SALUD'**
  String get healthPoints;

  /// No description provided for @hexagonId.
  ///
  /// In es, this message translates to:
  /// **'ID DE HEXÁGONO'**
  String get hexagonId;

  /// No description provided for @visitColony.
  ///
  /// In es, this message translates to:
  /// **'VISITAR COLONIA'**
  String get visitColony;

  /// No description provided for @claimed.
  ///
  /// In es, this message translates to:
  /// **'CONQUISTADOS'**
  String get claimed;

  /// No description provided for @impacted.
  ///
  /// In es, this message translates to:
  /// **'IMPACTADOS'**
  String get impacted;

  /// No description provided for @hexagons.
  ///
  /// In es, this message translates to:
  /// **'HEXÁGONOS'**
  String get hexagons;

  /// No description provided for @captured.
  ///
  /// In es, this message translates to:
  /// **'CAPTURADOS'**
  String get captured;

  /// No description provided for @attacked.
  ///
  /// In es, this message translates to:
  /// **'ATACADOS'**
  String get attacked;

  /// No description provided for @defended.
  ///
  /// In es, this message translates to:
  /// **'DEFENDIDOS'**
  String get defended;

  /// No description provided for @backToMap.
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL MAPA'**
  String get backToMap;

  /// No description provided for @avgPace.
  ///
  /// In es, this message translates to:
  /// **'RITMO PROMEDIO'**
  String get avgPace;

  /// No description provided for @savingActivity.
  ///
  /// In es, this message translates to:
  /// **'Guardando excursión y aplicando impactos...'**
  String get savingActivity;

  /// No description provided for @behind.
  ///
  /// In es, this message translates to:
  /// **'DETRÁS'**
  String get behind;

  /// No description provided for @ahead.
  ///
  /// In es, this message translates to:
  /// **'ADELANTE'**
  String get ahead;

  /// No description provided for @activitySavedLocally.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet. La excursión se guardó localmente y se subirá cuando vuelvas a estar en línea.'**
  String get activitySavedLocally;

  /// No description provided for @pendingActivitiesSynced.
  ///
  /// In es, this message translates to:
  /// **'Las excursiones pendientes se han subido con éxito.'**
  String get pendingActivitiesSynced;

  /// No description provided for @errorUnknown.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get errorUnknown;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado. Por favor, intenta de nuevo.'**
  String get errorUnexpected;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado exitosamente'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @networkErrorUpdateProfile.
  ///
  /// In es, this message translates to:
  /// **'No se puede actualizar el perfil sin conexión a internet.'**
  String get networkErrorUpdateProfile;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logout;

  /// No description provided for @boostMultiplierName.
  ///
  /// In es, this message translates to:
  /// **'Multiplicador de Puntaje'**
  String get boostMultiplierName;

  /// No description provided for @boostMultiplierDescription.
  ///
  /// In es, this message translates to:
  /// **'Aplica x{effect} puntos en cada impacto'**
  String boostMultiplierDescription(double effect);

  /// No description provided for @boostRadioName.
  ///
  /// In es, this message translates to:
  /// **'Impacto en Área'**
  String get boostRadioName;

  /// No description provided for @boostRadioDescription.
  ///
  /// In es, this message translates to:
  /// **'Aplica {percent}% puntos en cada territorio vecino después de un impacto'**
  String boostRadioDescription(int percent);

  /// No description provided for @boostDistanceName.
  ///
  /// In es, this message translates to:
  /// **'Reductor de Distancia'**
  String get boostDistanceName;

  /// No description provided for @boostDistanceDescription.
  ///
  /// In es, this message translates to:
  /// **'Reduce {percent}% la distancia entre impactos'**
  String boostDistanceDescription(int percent);

  /// No description provided for @boosts.
  ///
  /// In es, this message translates to:
  /// **'Potenciadores'**
  String get boosts;

  /// No description provided for @boostsInInventory.
  ///
  /// In es, this message translates to:
  /// **'Potenciadores en Inventario'**
  String get boostsInInventory;

  /// No description provided for @impact.
  ///
  /// In es, this message translates to:
  /// **'Impacto'**
  String get impact;

  /// No description provided for @finalImpactMod.
  ///
  /// In es, this message translates to:
  /// **'Modificador Final de Impacto'**
  String get finalImpactMod;

  /// No description provided for @trainingImpactMod.
  ///
  /// In es, this message translates to:
  /// **'Modificador de Impacto por Entrenamiento'**
  String get trainingImpactMod;

  /// No description provided for @ach_dist_1.
  ///
  /// In es, this message translates to:
  /// **'Fuera del nido'**
  String get ach_dist_1;

  /// No description provided for @ach_dist_2.
  ///
  /// In es, this message translates to:
  /// **'Excursionista'**
  String get ach_dist_2;

  /// No description provided for @ach_dist_3.
  ///
  /// In es, this message translates to:
  /// **'Nómada'**
  String get ach_dist_3;

  /// No description provided for @ach_dist_4.
  ///
  /// In es, this message translates to:
  /// **'Exploradora'**
  String get ach_dist_4;

  /// No description provided for @ach_dist_5.
  ///
  /// In es, this message translates to:
  /// **'Hormiga plateada del Sahara'**
  String get ach_dist_5;

  /// No description provided for @ach_time_1.
  ///
  /// In es, this message translates to:
  /// **'Huevo'**
  String get ach_time_1;

  /// No description provided for @ach_time_2.
  ///
  /// In es, this message translates to:
  /// **'Larva'**
  String get ach_time_2;

  /// No description provided for @ach_time_3.
  ///
  /// In es, this message translates to:
  /// **'Pupa'**
  String get ach_time_3;

  /// No description provided for @ach_time_4.
  ///
  /// In es, this message translates to:
  /// **'Adulto'**
  String get ach_time_4;

  /// No description provided for @ach_time_5.
  ///
  /// In es, this message translates to:
  /// **'Reina'**
  String get ach_time_5;

  /// No description provided for @ach_terr_1.
  ///
  /// In es, this message translates to:
  /// **'Hormiga obrera'**
  String get ach_terr_1;

  /// No description provided for @ach_terr_2.
  ///
  /// In es, this message translates to:
  /// **'Hormiga cosechadora'**
  String get ach_terr_2;

  /// No description provided for @ach_terr_3.
  ///
  /// In es, this message translates to:
  /// **'Hormiga parásito'**
  String get ach_terr_3;

  /// No description provided for @ach_terr_4.
  ///
  /// In es, this message translates to:
  /// **'Especie invasora'**
  String get ach_terr_4;

  /// No description provided for @ach_terr_5.
  ///
  /// In es, this message translates to:
  /// **'Megacolonizadora'**
  String get ach_terr_5;

  /// No description provided for @ach_atk_1.
  ///
  /// In es, this message translates to:
  /// **'Hormiga cazadora'**
  String get ach_atk_1;

  /// No description provided for @ach_atk_2.
  ///
  /// In es, this message translates to:
  /// **'Hormiga de fuego'**
  String get ach_atk_2;

  /// No description provided for @ach_atk_3.
  ///
  /// In es, this message translates to:
  /// **'Hormiga argentina'**
  String get ach_atk_3;

  /// No description provided for @ach_atk_4.
  ///
  /// In es, this message translates to:
  /// **'Hormiga amarilla'**
  String get ach_atk_4;

  /// No description provided for @ach_atk_5.
  ///
  /// In es, this message translates to:
  /// **'Hormiga bala'**
  String get ach_atk_5;

  /// No description provided for @ach_def_1.
  ///
  /// In es, this message translates to:
  /// **'Hojas y ramas'**
  String get ach_def_1;

  /// No description provided for @ach_def_2.
  ///
  /// In es, this message translates to:
  /// **'Rastro de feromonas'**
  String get ach_def_2;

  /// No description provided for @ach_def_3.
  ///
  /// In es, this message translates to:
  /// **'Bivuoac hormiguero'**
  String get ach_def_3;

  /// No description provided for @ach_def_4.
  ///
  /// In es, this message translates to:
  /// **'Eusocial'**
  String get ach_def_4;

  /// No description provided for @ach_def_5.
  ///
  /// In es, this message translates to:
  /// **'Evolución convergente'**
  String get ach_def_5;

  /// No description provided for @achievementTotalDistanceDescription.
  ///
  /// In es, this message translates to:
  /// **'Recorre una distancia total de {distance} km'**
  String achievementTotalDistanceDescription(String distance);

  /// No description provided for @achievementTotalTimeDescription.
  ///
  /// In es, this message translates to:
  /// **'Realiza un tiempo total de {time} horas en excursiones'**
  String achievementTotalTimeDescription(String time);

  /// No description provided for @achievementTerritoriesCapturedDescription.
  ///
  /// In es, this message translates to:
  /// **'Conquista {territories} territorios'**
  String achievementTerritoriesCapturedDescription(String territories);

  /// No description provided for @achievementTotalAttackDescription.
  ///
  /// In es, this message translates to:
  /// **'Produce un total de {points} de puntos de ataque'**
  String achievementTotalAttackDescription(String points);

  /// No description provided for @achievementTotalDefenseDescription.
  ///
  /// In es, this message translates to:
  /// **'Producr un total de {points} de puntos de defensa'**
  String achievementTotalDefenseDescription(String points);

  /// No description provided for @completed.
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get completed;

  /// No description provided for @locked.
  ///
  /// In es, this message translates to:
  /// **'Bloqueado'**
  String get locked;

  /// No description provided for @unlocked.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueado'**
  String get unlocked;

  /// No description provided for @achievements.
  ///
  /// In es, this message translates to:
  /// **'Logros'**
  String get achievements;

  /// No description provided for @noAchievementsYet.
  ///
  /// In es, this message translates to:
  /// **'Sin logros aún'**
  String get noAchievementsYet;

  /// No description provided for @noAchievements.
  ///
  /// In es, this message translates to:
  /// **'Sin logros'**
  String get noAchievements;

  /// No description provided for @noUnlockedAchievementsYet.
  ///
  /// In es, this message translates to:
  /// **'Sin logros desbloqueados aún'**
  String get noUnlockedAchievementsYet;

  /// No description provided for @noUnlockedAchievements.
  ///
  /// In es, this message translates to:
  /// **'Sin logros desbloqueados'**
  String get noUnlockedAchievements;

  /// No description provided for @allAchievementsCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Todos los logros completados!'**
  String get allAchievementsCompleted;

  /// No description provided for @editAccountInfo.
  ///
  /// In es, this message translates to:
  /// **'Editar información'**
  String get editAccountInfo;

  /// No description provided for @shop.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get shop;

  /// No description provided for @customizeAvatar.
  ///
  /// In es, this message translates to:
  /// **'Personalizar Avatar'**
  String get customizeAvatar;

  /// No description provided for @howArePointsCalculated.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo se calculan los puntos?'**
  String get howArePointsCalculated;

  /// No description provided for @pointsCalculationTitle.
  ///
  /// In es, this message translates to:
  /// **'Cálculo de Puntos e Impactos'**
  String get pointsCalculationTitle;

  /// No description provided for @pointsCalculationDescription.
  ///
  /// In es, this message translates to:
  /// **'Cada 5 segundos de movimiento se considera 1 Unidad. Durante tu excursión, el reconocimiento de actividad en tiempo real (HAR) reconoce tu movimiento y acumula puntos según tu actividad y velocidad actual.'**
  String get pointsCalculationDescription;

  /// No description provided for @whatAreImpactsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué son los Impactos?'**
  String get whatAreImpactsTitle;

  /// No description provided for @whatAreImpactsDescription.
  ///
  /// In es, this message translates to:
  /// **'Mientras te desplazas, los puntos se acumulan cada unidad de {seconds}s. Al completar {meters}m, ocurre un Impacto, aplicando el total de puntos acumulados como daño de ataque o refuerzo de defensa al territorio. Los Potenciadores equipados aumentan tus impactos.'**
  String whatAreImpactsDescription(int seconds, num meters);

  /// No description provided for @harUnits.
  ///
  /// In es, this message translates to:
  /// **'Unidades HAR'**
  String get harUnits;

  /// No description provided for @unitEquals.
  ///
  /// In es, this message translates to:
  /// **'1 UNIDAD = {seconds}s'**
  String unitEquals(int seconds);

  /// No description provided for @realTimeHar.
  ///
  /// In es, this message translates to:
  /// **'HAR EN TIEMPO REAL'**
  String get realTimeHar;

  /// No description provided for @trainingMultiplierTitle.
  ///
  /// In es, this message translates to:
  /// **'Multiplicadores de Objetivo de Entrenamiento'**
  String get trainingMultiplierTitle;

  /// No description provided for @trainingMultiplierDescription.
  ///
  /// In es, this message translates to:
  /// **'Completar el objetivo de entrenamiento seleccionado (Distancia, Tiempo, Ritmo o Contrarreloj) aplica un multiplicador de bonificación a todos los puntos de impacto generados durante tu excursión. Si no logras el objetivo, no se aplicará el multiplicador.'**
  String get trainingMultiplierDescription;

  /// No description provided for @unit.
  ///
  /// In es, this message translates to:
  /// **'Unidad'**
  String get unit;

  /// No description provided for @activityStarted.
  ///
  /// In es, this message translates to:
  /// **'Excursión iniciada'**
  String get activityStarted;

  /// No description provided for @vehicleDetectedPaused.
  ///
  /// In es, this message translates to:
  /// **'Movimiento en vehículo detectado. Actividad pausada.'**
  String get vehicleDetectedPaused;

  /// No description provided for @suspectedInvalidTitle.
  ///
  /// In es, this message translates to:
  /// **'Movimiento sospechoso detectado'**
  String get suspectedInvalidTitle;

  /// No description provided for @suspectedOnFootDescription.
  ///
  /// In es, this message translates to:
  /// **'Movimiento sospechoso por más de {limit} unidades consecutivas. Continúa a pie para resumir o presiona Resumir.'**
  String suspectedOnFootDescription(int limit);

  /// No description provided for @suspectedOnBikeDescription.
  ///
  /// In es, this message translates to:
  /// **'Movimiento sospechoso por más de {limit} unidades consecutivas. Continúa en bicicleta para resumir o presiona Resumir.'**
  String suspectedOnBikeDescription(int limit);

  /// No description provided for @autoResumed.
  ///
  /// In es, this message translates to:
  /// **'Movimiento válido detectado. Excursión reanudada.'**
  String get autoResumed;

  /// No description provided for @leaveExcursionTitle.
  ///
  /// In es, this message translates to:
  /// **'¿ABANDONAR EXCURSIÓN?'**
  String get leaveExcursionTitle;

  /// No description provided for @leaveExcursionDescription.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir? El progreso de tu excursión y los impactos se perderán.'**
  String get leaveExcursionDescription;

  /// No description provided for @objectiveNotCompletedTitle.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO INCOMPLETO'**
  String get objectiveNotCompletedTitle;

  /// No description provided for @objectiveNotCompletedDescription.
  ///
  /// In es, this message translates to:
  /// **'Aún no has completado el objetivo de esta excursión. ¿Estás seguro de que deseas finalizar?'**
  String get objectiveNotCompletedDescription;

  /// No description provided for @byLabel.
  ///
  /// In es, this message translates to:
  /// **'por:'**
  String get byLabel;

  /// No description provided for @difficulty.
  ///
  /// In es, this message translates to:
  /// **'Dificultad'**
  String get difficulty;

  /// No description provided for @easy.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get easy;

  /// No description provided for @medium.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get medium;

  /// No description provided for @hard.
  ///
  /// In es, this message translates to:
  /// **'Difícil'**
  String get hard;

  /// No description provided for @total_time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo Total'**
  String get total_time;

  /// No description provided for @walk_time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo Caminando'**
  String get walk_time;

  /// No description provided for @run_time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo Corriendo'**
  String get run_time;

  /// No description provided for @bike_time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo en Bicicleta'**
  String get bike_time;

  /// No description provided for @total_distance.
  ///
  /// In es, this message translates to:
  /// **'Distancia Total'**
  String get total_distance;

  /// No description provided for @walk_distance.
  ///
  /// In es, this message translates to:
  /// **'Distancia Caminando'**
  String get walk_distance;

  /// No description provided for @run_distance.
  ///
  /// In es, this message translates to:
  /// **'Distancia Corriendo'**
  String get run_distance;

  /// No description provided for @bike_distance.
  ///
  /// In es, this message translates to:
  /// **'Distancia en Bicicleta'**
  String get bike_distance;

  /// No description provided for @territories_captured.
  ///
  /// In es, this message translates to:
  /// **'Territorios Capturados'**
  String get territories_captured;

  /// No description provided for @route.
  ///
  /// In es, this message translates to:
  /// **'Ruta'**
  String get route;

  /// No description provided for @totalDistanceChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa {km}km de actividad total'**
  String totalDistanceChallengeDescription(int km);

  /// No description provided for @activityDistanceChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa {km}km de {activity}'**
  String activityDistanceChallengeDescription(int km, String activity);

  /// No description provided for @totalTimeChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa {hours} horas de actividad total'**
  String totalTimeChallengeDescription(int hours);

  /// No description provided for @activityTimeChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa {hours} horas de {activity}'**
  String activityTimeChallengeDescription(int hours, String activity);

  /// No description provided for @territoriesCapturedChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Captura {territories} territorios'**
  String territoriesCapturedChallengeDescription(int territories);

  /// No description provided for @routeChallengeDescription.
  ///
  /// In es, this message translates to:
  /// **'Completa la ruta de territorios'**
  String get routeChallengeDescription;

  /// No description provided for @weekChallenges.
  ///
  /// In es, this message translates to:
  /// **'Retos semanales'**
  String get weekChallenges;

  /// No description provided for @challengesProgress.
  ///
  /// In es, this message translates to:
  /// **'Progreso de Retos'**
  String get challengesProgress;

  /// No description provided for @complete.
  ///
  /// In es, this message translates to:
  /// **'Completa'**
  String get complete;

  /// No description provided for @hoursOfTotalActivity.
  ///
  /// In es, this message translates to:
  /// **'horas en total de actividades'**
  String get hoursOfTotalActivity;

  /// No description provided for @hoursOfWalkActivity.
  ///
  /// In es, this message translates to:
  /// **'horas caminando'**
  String get hoursOfWalkActivity;

  /// No description provided for @hoursOfRunActivity.
  ///
  /// In es, this message translates to:
  /// **'horas trotando'**
  String get hoursOfRunActivity;

  /// No description provided for @hoursOfBikeActivity.
  ///
  /// In es, this message translates to:
  /// **'horas en bicicleta'**
  String get hoursOfBikeActivity;

  /// No description provided for @kmOfTotalActivity.
  ///
  /// In es, this message translates to:
  /// **'km en total de actividades'**
  String get kmOfTotalActivity;

  /// No description provided for @kmOfWalkActivity.
  ///
  /// In es, this message translates to:
  /// **'km caminando'**
  String get kmOfWalkActivity;

  /// No description provided for @kmOfRunActivity.
  ///
  /// In es, this message translates to:
  /// **'km trotando'**
  String get kmOfRunActivity;

  /// No description provided for @kmOfBikeActivity.
  ///
  /// In es, this message translates to:
  /// **'km en bicicleta'**
  String get kmOfBikeActivity;

  /// No description provided for @capture.
  ///
  /// In es, this message translates to:
  /// **'Captura'**
  String get capture;

  /// No description provided for @rewards.
  ///
  /// In es, this message translates to:
  /// **'Recompensas'**
  String get rewards;

  /// No description provided for @validSummary.
  ///
  /// In es, this message translates to:
  /// **'Excursión Válida'**
  String get validSummary;

  /// No description provided for @standingTime.
  ///
  /// In es, this message translates to:
  /// **'Inmóvil'**
  String get standingTime;

  /// No description provided for @vehicleTime.
  ///
  /// In es, this message translates to:
  /// **'Vehículo'**
  String get vehicleTime;

  /// No description provided for @unknownTime.
  ///
  /// In es, this message translates to:
  /// **'Inactivo/Otro'**
  String get unknownTime;

  /// No description provided for @totalDuration.
  ///
  /// In es, this message translates to:
  /// **'Tiempo Total Transcurrido'**
  String get totalDuration;

  /// No description provided for @levelLabel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get levelLabel;

  /// No description provided for @xpLabel.
  ///
  /// In es, this message translates to:
  /// **'XP'**
  String get xpLabel;

  /// No description provided for @xpForNextLevelLabel.
  ///
  /// In es, this message translates to:
  /// **'XP para siguiente nivel'**
  String get xpForNextLevelLabel;

  /// No description provided for @events.
  ///
  /// In es, this message translates to:
  /// **'Eventos'**
  String get events;

  /// No description provided for @eventsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Demuestra tu lealtad a la colonia, participando en eventos y compitiendo por recomensas.'**
  String get eventsSubtitle;

  /// No description provided for @noActiveEvents.
  ///
  /// In es, this message translates to:
  /// **'No hay eventos activos'**
  String get noActiveEvents;

  /// No description provided for @noActiveEventsDescription.
  ///
  /// In es, this message translates to:
  /// **'Como administrador, puedes crear uno nuevo.'**
  String get noActiveEventsDescription;

  /// No description provided for @createNewEvent.
  ///
  /// In es, this message translates to:
  /// **'CREAR NUEVO EVENTO'**
  String get createNewEvent;

  /// No description provided for @createEventTitle.
  ///
  /// In es, this message translates to:
  /// **'CREAR EVENTO'**
  String get createEventTitle;

  /// No description provided for @hexagonsSelected.
  ///
  /// In es, this message translates to:
  /// **'{count} hex'**
  String hexagonsSelected(int count);

  /// No description provided for @hexagonsInRoute.
  ///
  /// In es, this message translates to:
  /// **'{count} hexágono(s) en la ruta'**
  String hexagonsInRoute(int count);

  /// No description provided for @tapMapToSelectHexagons.
  ///
  /// In es, this message translates to:
  /// **'Toca el mapa para seleccionar hexágonos'**
  String get tapMapToSelectHexagons;

  /// No description provided for @clearSelection.
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get clearSelection;

  /// No description provided for @eventNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre del Evento'**
  String get eventNameLabel;

  /// No description provided for @dateAndTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha y Hora'**
  String get dateAndTimeLabel;

  /// No description provided for @rewardLabel.
  ///
  /// In es, this message translates to:
  /// **'Recompensa'**
  String get rewardLabel;

  /// No description provided for @details.
  ///
  /// In es, this message translates to:
  /// **'DETALLES'**
  String get details;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get save;

  /// No description provided for @eventDetailsTitle.
  ///
  /// In es, this message translates to:
  /// **'DETALLES DEL EVENTO'**
  String get eventDetailsTitle;

  /// No description provided for @excursionDetailsTitle.
  ///
  /// In es, this message translates to:
  /// **'DETALLES DE LA EXCURSIÓN'**
  String get excursionDetailsTitle;

  /// No description provided for @editSelection.
  ///
  /// In es, this message translates to:
  /// **'EDITAR SELECCIÓN'**
  String get editSelection;

  /// No description provided for @noBoost.
  ///
  /// In es, this message translates to:
  /// **'SIN BOOST'**
  String get noBoost;

  /// No description provided for @eventNameHint.
  ///
  /// In es, this message translates to:
  /// **'Medio maratón de la ciudad'**
  String get eventNameHint;

  /// No description provided for @selectRewardTitle.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Recompensa (Boost)'**
  String get selectRewardTitle;

  /// No description provided for @confirmDetails.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR DETALLES'**
  String get confirmDetails;

  /// No description provided for @eventSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento \"{name}\" guardado con éxito'**
  String eventSavedSuccess(String name);

  /// No description provided for @startTimestamp.
  ///
  /// In es, this message translates to:
  /// **'Fecha y Hora Inicio'**
  String get startTimestamp;

  /// No description provided for @endTimestamp.
  ///
  /// In es, this message translates to:
  /// **'Fecha y Hora Fin'**
  String get endTimestamp;

  /// No description provided for @selectStartTimestamp.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar fecha de inicio'**
  String get selectStartTimestamp;

  /// No description provided for @selectEndTimestamp.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar fecha de fin'**
  String get selectEndTimestamp;

  /// No description provided for @boostRewards.
  ///
  /// In es, this message translates to:
  /// **'RECOMPENSAS DE BOOST'**
  String get boostRewards;

  /// No description provided for @avatarItemRewards.
  ///
  /// In es, this message translates to:
  /// **'RECOMPENSAS DE ITEMS DE AVATAR'**
  String get avatarItemRewards;

  /// No description provided for @selectOnlyOneAvatarItem.
  ///
  /// In es, this message translates to:
  /// **'Selecciona solo un ítem'**
  String get selectOnlyOneAvatarItem;

  /// No description provided for @noAvatarItems.
  ///
  /// In es, this message translates to:
  /// **'No hay items de avatar disponibles por ahora.'**
  String get noAvatarItems;

  /// No description provided for @invalidDatesError.
  ///
  /// In es, this message translates to:
  /// **'La fecha de fin debe ser posterior a la de inicio.'**
  String get invalidDatesError;

  /// No description provided for @modeLabel.
  ///
  /// In es, this message translates to:
  /// **'Modo'**
  String get modeLabel;

  /// No description provided for @freePainting.
  ///
  /// In es, this message translates to:
  /// **'Pintura libre'**
  String get freePainting;

  /// No description provided for @singlePainting.
  ///
  /// In es, this message translates to:
  /// **'Pintura individual'**
  String get singlePainting;

  /// No description provided for @eventMustEndBySunday.
  ///
  /// In es, this message translates to:
  /// **'El evento debe terminar como máximo el domingo de esa misma semana.'**
  String get eventMustEndBySunday;

  /// No description provided for @eventScheduleLabel.
  ///
  /// In es, this message translates to:
  /// **'HORARIO DEL EVENTO'**
  String get eventScheduleLabel;

  /// No description provided for @startTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'HORA INICIO'**
  String get startTimeLabel;

  /// No description provided for @endTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'HORA FIN'**
  String get endTimeLabel;

  /// No description provided for @mondayShort.
  ///
  /// In es, this message translates to:
  /// **'LU'**
  String get mondayShort;

  /// No description provided for @tuesdayShort.
  ///
  /// In es, this message translates to:
  /// **'MA'**
  String get tuesdayShort;

  /// No description provided for @wednesdayShort.
  ///
  /// In es, this message translates to:
  /// **'MI'**
  String get wednesdayShort;

  /// No description provided for @thursdayShort.
  ///
  /// In es, this message translates to:
  /// **'JU'**
  String get thursdayShort;

  /// No description provided for @fridayShort.
  ///
  /// In es, this message translates to:
  /// **'VI'**
  String get fridayShort;

  /// No description provided for @saturdayShort.
  ///
  /// In es, this message translates to:
  /// **'SÁ'**
  String get saturdayShort;

  /// No description provided for @sundayShort.
  ///
  /// In es, this message translates to:
  /// **'DO'**
  String get sundayShort;

  /// No description provided for @januaryLabel.
  ///
  /// In es, this message translates to:
  /// **'Enero'**
  String get januaryLabel;

  /// No description provided for @februaryLabel.
  ///
  /// In es, this message translates to:
  /// **'Febrero'**
  String get februaryLabel;

  /// No description provided for @marchLabel.
  ///
  /// In es, this message translates to:
  /// **'Marzo'**
  String get marchLabel;

  /// No description provided for @aprilLabel.
  ///
  /// In es, this message translates to:
  /// **'Abril'**
  String get aprilLabel;

  /// No description provided for @mayLabel.
  ///
  /// In es, this message translates to:
  /// **'Mayo'**
  String get mayLabel;

  /// No description provided for @juneLabel.
  ///
  /// In es, this message translates to:
  /// **'Junio'**
  String get juneLabel;

  /// No description provided for @julyLabel.
  ///
  /// In es, this message translates to:
  /// **'Julio'**
  String get julyLabel;

  /// No description provided for @augustLabel.
  ///
  /// In es, this message translates to:
  /// **'Agosto'**
  String get augustLabel;

  /// No description provided for @septemberLabel.
  ///
  /// In es, this message translates to:
  /// **'Septiembre'**
  String get septemberLabel;

  /// No description provided for @octoberLabel.
  ///
  /// In es, this message translates to:
  /// **'Octubre'**
  String get octoberLabel;

  /// No description provided for @novemberLabel.
  ///
  /// In es, this message translates to:
  /// **'Noviembre'**
  String get novemberLabel;

  /// No description provided for @decemberLabel.
  ///
  /// In es, this message translates to:
  /// **'Diciembre'**
  String get decemberLabel;

  /// No description provided for @publish.
  ///
  /// In es, this message translates to:
  /// **'Publicar'**
  String get publish;

  /// No description provided for @downloadingModel.
  ///
  /// In es, this message translates to:
  /// **'Descargando modelos...'**
  String get downloadingModel;

  /// No description provided for @downloadingModelProgress.
  ///
  /// In es, this message translates to:
  /// **'Descargando modelos ({progress}%)'**
  String downloadingModelProgress(int progress);

  /// No description provided for @checkingStorage.
  ///
  /// In es, this message translates to:
  /// **'Verificando almacenamiento local...'**
  String get checkingStorage;

  /// No description provided for @avatarItemTypeHead.
  ///
  /// In es, this message translates to:
  /// **'Cabeza'**
  String get avatarItemTypeHead;

  /// No description provided for @avatarItemTypeNeck.
  ///
  /// In es, this message translates to:
  /// **'Cuello'**
  String get avatarItemTypeNeck;

  /// No description provided for @avatarItemTypeBody.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo'**
  String get avatarItemTypeBody;

  /// No description provided for @avatarItemTypeFootwear.
  ///
  /// In es, this message translates to:
  /// **'Calzado'**
  String get avatarItemTypeFootwear;

  /// No description provided for @noItemsForCategory.
  ///
  /// In es, this message translates to:
  /// **'No hay items disponibles en esta categoría por ahora.'**
  String get noItemsForCategory;

  /// No description provided for @comingSoonLabel.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get comingSoonLabel;

  /// No description provided for @inProgressLabel.
  ///
  /// In es, this message translates to:
  /// **'En progreso'**
  String get inProgressLabel;

  /// No description provided for @endedLabel.
  ///
  /// In es, this message translates to:
  /// **'Terminado'**
  String get endedLabel;

  /// No description provided for @editForNewEvent.
  ///
  /// In es, this message translates to:
  /// **'Editar para nuevo'**
  String get editForNewEvent;

  /// No description provided for @showRoute.
  ///
  /// In es, this message translates to:
  /// **'Ver ruta'**
  String get showRoute;

  /// No description provided for @avatarUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Avatar actualizado'**
  String get avatarUpdatedSuccess;

  /// No description provided for @avatarUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar el avatar.'**
  String get avatarUpdateError;

  /// No description provided for @itemIsLocked.
  ///
  /// In es, this message translates to:
  /// **'Ítem bloqueado'**
  String get itemIsLocked;

  /// No description provided for @cannotSaveLockedItems.
  ///
  /// In es, this message translates to:
  /// **'No puedes guardar cambios con ítems bloqueados.'**
  String get cannotSaveLockedItems;

  /// No description provided for @profileImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen de Perfil'**
  String get profileImage;

  /// No description provided for @runningGlasses.
  ///
  /// In es, this message translates to:
  /// **'Lentes Corredor'**
  String get runningGlasses;

  /// No description provided for @headband.
  ///
  /// In es, this message translates to:
  /// **'Banda Deportiva'**
  String get headband;

  /// No description provided for @crown.
  ///
  /// In es, this message translates to:
  /// **'Corona'**
  String get crown;

  /// No description provided for @cowboyHat.
  ///
  /// In es, this message translates to:
  /// **'Sombrero de Vaquero'**
  String get cowboyHat;

  /// No description provided for @luchadorMask.
  ///
  /// In es, this message translates to:
  /// **'Máscara de Luchador'**
  String get luchadorMask;

  /// No description provided for @bandana.
  ///
  /// In es, this message translates to:
  /// **'Bandana'**
  String get bandana;

  /// No description provided for @medal1.
  ///
  /// In es, this message translates to:
  /// **'Medalla 1'**
  String get medal1;

  /// No description provided for @medal2.
  ///
  /// In es, this message translates to:
  /// **'Medalla 2'**
  String get medal2;

  /// No description provided for @medal3.
  ///
  /// In es, this message translates to:
  /// **'Medalla 3'**
  String get medal3;

  /// No description provided for @luchadorCape.
  ///
  /// In es, this message translates to:
  /// **'Capa de Luchador'**
  String get luchadorCape;

  /// No description provided for @kingCape.
  ///
  /// In es, this message translates to:
  /// **'Capa de Rey'**
  String get kingCape;

  /// No description provided for @luchadorBelt.
  ///
  /// In es, this message translates to:
  /// **'Cinturón de Luchador'**
  String get luchadorBelt;

  /// No description provided for @cowboyBelt.
  ///
  /// In es, this message translates to:
  /// **'Cinturón de Vaquero'**
  String get cowboyBelt;

  /// No description provided for @fannyPack.
  ///
  /// In es, this message translates to:
  /// **'Riñonera'**
  String get fannyPack;

  /// No description provided for @leaf.
  ///
  /// In es, this message translates to:
  /// **'Hoja'**
  String get leaf;

  /// No description provided for @tShirt.
  ///
  /// In es, this message translates to:
  /// **'Playera'**
  String get tShirt;

  /// No description provided for @backpack.
  ///
  /// In es, this message translates to:
  /// **'Mochila'**
  String get backpack;

  /// No description provided for @cowboyBoots.
  ///
  /// In es, this message translates to:
  /// **'Botas de Vaquero'**
  String get cowboyBoots;

  /// No description provided for @runningShoes.
  ///
  /// In es, this message translates to:
  /// **'Tennis Corredor'**
  String get runningShoes;

  /// No description provided for @sandals.
  ///
  /// In es, this message translates to:
  /// **'Sandalias'**
  String get sandals;

  /// No description provided for @notification_join_team_request_accepted.
  ///
  /// In es, this message translates to:
  /// **'Has sido aceptado en la colonia {colonyName}'**
  String notification_join_team_request_accepted(String colonyName);

  /// No description provided for @notification_join_team_request_denied.
  ///
  /// In es, this message translates to:
  /// **'Se te ha denegado unirte a la colonia {colonyName}'**
  String notification_join_team_request_denied(String colonyName);

  /// No description provided for @notification_team_kick.
  ///
  /// In es, this message translates to:
  /// **'Te han exiliado de la colonia {colonyName}'**
  String notification_team_kick(String colonyName);

  /// No description provided for @notification_event.
  ///
  /// In es, this message translates to:
  /// **'{eventName} ocurrirá pronto. Visita la sección de Eventos.'**
  String notification_event(String eventName);

  /// No description provided for @notificationsTitle.
  ///
  /// In es, this message translates to:
  /// **'NOTIFICACIONES'**
  String get notificationsTitle;

  /// No description provided for @globalNotifications.
  ///
  /// In es, this message translates to:
  /// **'Global'**
  String get globalNotifications;

  /// No description provided for @personalNotifications.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get personalNotifications;

  /// No description provided for @noGlobalNotifications.
  ///
  /// In es, this message translates to:
  /// **'No hay notificaciones globales.'**
  String get noGlobalNotifications;

  /// No description provided for @noPersonalNotifications.
  ///
  /// In es, this message translates to:
  /// **'No hay notificaciones personales.'**
  String get noPersonalNotifications;

  /// No description provided for @deleteNotification.
  ///
  /// In es, this message translates to:
  /// **'Eliminar notificación'**
  String get deleteNotification;

  /// No description provided for @excursionNotificationBody.
  ///
  /// In es, this message translates to:
  /// **'Tiempo: {time} | Distancia: {distance} | Actividad: {activity}'**
  String excursionNotificationBody(
    Object activity,
    Object distance,
    Object time,
  );

  /// No description provided for @blockedToExcursionTitle.
  ///
  /// In es, this message translates to:
  /// **'HORMIGA SOLITARIA'**
  String get blockedToExcursionTitle;

  /// No description provided for @blockedToExcursionText.
  ///
  /// In es, this message translates to:
  /// **'Debes ser parte de una Colonia para empezar una excursión'**
  String get blockedToExcursionText;

  /// No description provided for @item.
  ///
  /// In es, this message translates to:
  /// **'Ítem'**
  String get item;

  /// No description provided for @items.
  ///
  /// In es, this message translates to:
  /// **'Ítems'**
  String get items;

  /// No description provided for @bundle.
  ///
  /// In es, this message translates to:
  /// **'Paquete'**
  String get bundle;

  /// No description provided for @bundles.
  ///
  /// In es, this message translates to:
  /// **'Paquetes'**
  String get bundles;

  /// No description provided for @owned.
  ///
  /// In es, this message translates to:
  /// **'ADQUIRIDO'**
  String get owned;

  /// No description provided for @buy.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR'**
  String get buy;

  /// No description provided for @confirmPurchase.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR COMPRA'**
  String get confirmPurchase;

  /// No description provided for @confirmPurchaseMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas comprar \"{name}\" por {price} monedas?'**
  String confirmPurchaseMessage(String name, int price);

  /// No description provided for @noItemOffers.
  ///
  /// In es, this message translates to:
  /// **'No hay ofertas de ítems disponibles'**
  String get noItemOffers;

  /// No description provided for @noBundleOffers.
  ///
  /// In es, this message translates to:
  /// **'No hay ofertas de paquetes disponibles'**
  String get noBundleOffers;

  /// No description provided for @successfullyPurchased.
  ///
  /// In es, this message translates to:
  /// **'¡Compra exitosa de {name}!'**
  String successfullyPurchased(String name);

  /// No description provided for @purchaseFailed.
  ///
  /// In es, this message translates to:
  /// **'Error al comprar'**
  String get purchaseFailed;

  /// No description provided for @offline.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión'**
  String get offline;

  /// No description provided for @reconnect.
  ///
  /// In es, this message translates to:
  /// **'Reconectar'**
  String get reconnect;

  /// No description provided for @stillOffline.
  ///
  /// In es, this message translates to:
  /// **'Sigues sin conexión. Comprueba tu conexión a internet.'**
  String get stillOffline;

  /// No description provided for @eventsUnavailableOffline.
  ///
  /// In es, this message translates to:
  /// **'Los eventos no están disponibles sin conexión.'**
  String get eventsUnavailableOffline;

  /// No description provided for @challengesUnavailableOffline.
  ///
  /// In es, this message translates to:
  /// **'Los retos no están disponibles sin conexión.'**
  String get challengesUnavailableOffline;

  /// No description provided for @loadingMap.
  ///
  /// In es, this message translates to:
  /// **'CARGANDO MAPA...'**
  String get loadingMap;

  /// No description provided for @thisWeek.
  ///
  /// In es, this message translates to:
  /// **'ESTA SEMANA'**
  String get thisWeek;

  /// No description provided for @lastWeek.
  ///
  /// In es, this message translates to:
  /// **'SEMANA ANTERIOR'**
  String get lastWeek;

  /// No description provided for @week.
  ///
  /// In es, this message translates to:
  /// **'SEMANA'**
  String get week;

  /// No description provided for @fee.
  ///
  /// In es, this message translates to:
  /// **'Cuota'**
  String get fee;

  /// No description provided for @weeklyActivityChart.
  ///
  /// In es, this message translates to:
  /// **'MINUTOS DE ACTIVIDAD'**
  String get weeklyActivityChart;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
