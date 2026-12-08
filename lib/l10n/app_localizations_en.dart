// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get coloniaTitle => 'Colonia';

  @override
  String get downloadModelsTitle => 'Download Models';

  @override
  String get downloadModelsMessage =>
      'To view and customize avatars, you need to download the models. We recommend connecting to Wi-Fi. Do you want to download them now?';

  @override
  String get downloadingModelsTitle => 'Downloading Models...';

  @override
  String downloadModelsProgress(Object progress) {
    return 'Downloading avatar models ($progress%)';
  }

  @override
  String get download => 'Download';

  @override
  String get downloadModels => 'Download Avatar Models';

  @override
  String get checkingForModelUpdatesTitle => 'Checking for Updates...';

  @override
  String get checkingForModelUpdatesMessage => 'Checking for model updates...';

  @override
  String get newModelsAvailableTitle => 'New Models Available';

  @override
  String get newModelsAvailableMessage =>
      'New models are available to download. To view and customize avatars, you need to download the models. We recommend connecting to Wi-Fi. Do you want to download them now?';

  @override
  String versionNotesTitle(String version) {
    return 'VERSION $version NOTES';
  }

  @override
  String get versionNotesSummary =>
      '• Real time activity recognition\n• Territory capture\n• Team participation\n• Boosts and inventory\n• Weekly challenges and events\n• Customization and avatar shop';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get tutorialTitle => 'START YOUR EXCURSION';

  @override
  String get tutorialInfo =>
      'The world is yours to conquer.\nParticipate with other ants to grow the Colony, protect it, and invade territories in its name';

  @override
  String get tutorialTeamSubtitle => '1. Join a Colony or create your own';

  @override
  String get tutorialTeamInfo1 =>
      'Visit Colonies, meet their members and see their influence. Join and be part of something bigger';

  @override
  String get tutorialTeamInfo2 =>
      'Create your own Colony and start from scratch to grow your influence so others follow you';

  @override
  String get tutorialActivitySubtitle => '2. Start an Excursion';

  @override
  String get tutorialActivityInfo1 => 'Choose your route';

  @override
  String get tutorialActivityInfo2 => 'Define your objective';

  @override
  String get tutorialActivityInfo3 =>
      'Start your excursion and conquer territories';

  @override
  String get tutorialProfileSubtitle => '3. Visit your Profile';

  @override
  String get tutorialProfileInfo1 => 'Change your name';

  @override
  String get tutorialProfileInfo2 => 'Modify your avatar';

  @override
  String get tutorialProfileInfo3 => 'Review your achievements and progress';

  @override
  String get tutorialChallengesAndEventsSubtitle =>
      '4. Complete challenges and participate in events for rewards';

  @override
  String get tutorialChallengesAndEventsInfo1 =>
      'Participate in weekly challenges to increase your experience';

  @override
  String get tutorialChallengesAndEventsInfo2 =>
      'Explore upcoming events and participate with the community';

  @override
  String get tutorialSectionInfo => 'Info';

  @override
  String get tutorialSectionTeam => 'Team';

  @override
  String get tutorialSectionActivity => 'Activity';

  @override
  String get tutorialSectionProfile => 'Profile';

  @override
  String get tutorialSectionChallenges => 'Challenges';

  @override
  String get tutorialSectionEvents => 'Events';

  @override
  String get tutorialSectionChallengesAndEvents => 'Challenges & Events';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialPrevious => 'Previous';

  @override
  String get tutorialFinish => 'Got it';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialOnFoot => 'ON FOOT';

  @override
  String get tutorialOnBike => 'ON BIKE';

  @override
  String get tutorialTerritoriesTitle => 'Territories and HP';

  @override
  String get tutorialTerritoriesInfo =>
      'The map is divided into territories. Each territory has Health Points (HP). Excursions generate impact points: if an enemy territory reaches 0 HP, your Colony conquers it; if it belongs to your Colony, you restore its HP to defend it.';

  @override
  String get tutorialObjectivesTitle => 'TRAINING OBJECTIVES';

  @override
  String get avatar => 'Avatar';

  @override
  String get settings => 'Settings';

  @override
  String get about => 'About';

  @override
  String get aboutTitle => 'ABOUT COLONIA';

  @override
  String get modelDesignerAttribution => 'Models by';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Español';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountDialogTitle => 'Delete Account?';

  @override
  String get deleteAccountDialogMessage =>
      'This action is permanent and cannot be undone. All your progress, items, and profile data will be erased.';

  @override
  String get deleteAccountConfirmTitle => 'Are you absolutely sure?';

  @override
  String get deleteAccountConfirmMessage =>
      'This is your final warning. Your account will be permanently deleted and cannot be recovered.';

  @override
  String get yesDelete => 'Yes, Delete';

  @override
  String get startYourExcursion => 'Start your excursion';

  @override
  String get loginOrSignUp => 'Login or sign up';

  @override
  String get continueWithEmail => 'Continue with Email';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get selectYourAuthPref =>
      'Select your preferred method to continue setting up your account';

  @override
  String get ifCreatingNewAccount => 'If you are creating a new account, ';

  @override
  String get selectingThisBoxConfirms =>
      'Selecting this box confirms you accept the ';

  @override
  String get privacyNotice => 'Privacy Notice';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get and => 'and';

  @override
  String get privacyPolicy => 'Privace Policy';

  @override
  String get willApply => 'will apply';

  @override
  String get notValidInput => 'Not a valid input';

  @override
  String get enterYourEmail => 'Enter your email to log in or sign up';

  @override
  String get emailAddress => 'Email address';

  @override
  String get continueM => 'Continue';

  @override
  String get createPass => 'Create password';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get register => 'Register';

  @override
  String get yourPasswordMustInclude => 'Your password must include:';

  @override
  String get atLeast8Characters => 'At least 8 characters';

  @override
  String get oneUppercaseLetter => 'One uppercase letter';

  @override
  String get oneLowercaseLetter => 'One lowercase letter';

  @override
  String get oneNumber => 'One number';

  @override
  String get oneSpecialCharacter => 'One special character';

  @override
  String get loginTitle => 'Log In';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordsDoNotMatch => 'Passwords don\'t match';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get loginButton => 'Log in';

  @override
  String get errorEmptyPassword => 'Password cannot be empty';

  @override
  String get createUsername => 'Create your username';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameCannotBeEmpty => 'Username cannot be empty';

  @override
  String get usernameHint => 'Cataglyphis-Maximus-99';

  @override
  String get usernameGuide => 'User name guide:';

  @override
  String get beBetween4and16Chars => 'Between 4-16 characters';

  @override
  String get onlyContainUsernameChars => 'Allowed letters, numbers, -, _, ?, !';

  @override
  String get createANameToIdentifyYou => 'Create a name so others identify you';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get map => 'Map';

  @override
  String get team => 'Colony';

  @override
  String get profile => 'Profile';

  @override
  String get startActivity => 'Start excursion';

  @override
  String get onFoot => 'On Foot';

  @override
  String get onBike => 'On Bike';

  @override
  String get walk => 'Walk';

  @override
  String get run => 'Run';

  @override
  String get bike => 'Bike';

  @override
  String get vehicle => 'Vehicle';

  @override
  String get standing => 'Standing';

  @override
  String get suspicious => 'Suspicious';

  @override
  String get unknown => 'Unknown';

  @override
  String get analyzing => 'Analyzing';

  @override
  String get activity => 'Excursion';

  @override
  String get training => 'Training';

  @override
  String get free => 'Free';

  @override
  String get distance => 'Distance';

  @override
  String get time => 'Time';

  @override
  String get pace => 'Pace';

  @override
  String get timeTrial => 'Time Trial';

  @override
  String get setObjective => 'Objective';

  @override
  String get speed => 'Speed';

  @override
  String get speedAbr => 'spd';

  @override
  String get speedModifier => 'Speed Modifier';

  @override
  String get km => 'km';

  @override
  String get meters => 'meters';

  @override
  String get hours => 'hours';

  @override
  String get min => 'min';

  @override
  String get sec => 'sec';

  @override
  String get targetPace => 'Target pace';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get pause => 'Pause';

  @override
  String get stop => 'Stop';

  @override
  String get resume => 'Resume';

  @override
  String get finish => 'Finish';

  @override
  String get thumbnailUploaded => 'Thumbnail uploaded successfully';

  @override
  String get equipped => 'EQUIPPED';

  @override
  String get teamRoleLeader => 'Leader';

  @override
  String get teamRoleModerator => 'Moderator';

  @override
  String get teamRoleMember => 'Member';

  @override
  String get setUpActivity => 'Set up excursion';

  @override
  String get start => 'Start';

  @override
  String get timeUp => 'Time up';

  @override
  String get objectiveAchieved => 'Objective achieved';

  @override
  String get objectiveFailed => 'Objective failed';

  @override
  String get success => 'Success';

  @override
  String get remaining => 'Remaining';

  @override
  String get failed => 'Failed';

  @override
  String get trainingFinished => 'Training finished';

  @override
  String get activitySummary => 'Activity summary';

  @override
  String get errorSavingActivity => 'Error saving excursion';

  @override
  String get nextImpact => 'Next impact';

  @override
  String get youNotHaveTeam => 'You are not part of a Colony';

  @override
  String get createTeam => 'Create a Colony';

  @override
  String get joinATeam => 'Join a Colony';

  @override
  String get joinTeam => 'Join Colony';

  @override
  String get description => 'Description';

  @override
  String get teamMembers => 'Colony members';

  @override
  String get name => 'Name';

  @override
  String get accessType => 'Access type';

  @override
  String get location => 'Location';

  @override
  String get private => 'Private';

  @override
  String get public => 'Public';

  @override
  String get color => 'Color';

  @override
  String get info => 'Info';

  @override
  String teamJoin(String username) {
    return '$username joined the colony';
  }

  @override
  String teamKick(String userTrigger, String username) {
    return '$userTrigger exiled $username from the colony';
  }

  @override
  String teamExit(String username) {
    return '$username has abandoned the colony';
  }

  @override
  String teamAccept(String userTrigger, String username) {
    return '$userTrigger accepted $username into the colony';
  }

  @override
  String teamPromote(String userTrigger, String username) {
    return '$userTrigger promoted $username';
  }

  @override
  String teamDemote(String userTrigger, String username) {
    return '$userTrigger demoted $username';
  }

  @override
  String get myTrainings => 'MY EXCURSIONS';

  @override
  String get excursions => 'Excursions';

  @override
  String get myTrainingsSubtitle =>
      'History of completed excursions and territory impacts';

  @override
  String get noTrainingsYet => 'No excursions recorded yet';

  @override
  String get noTrainingsYetDescription =>
      'Complete a workout to view your history and stats here.';

  @override
  String get trainingsUnavailableOffline =>
      'Excursions are unavailable while offline';

  @override
  String get boostUsed => 'BOOST USED';

  @override
  String get activities => 'ACTIVITIES';

  @override
  String get colonyChat => 'Chat';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get typeMessage => 'Type a message...';

  @override
  String get delete => 'Delete';

  @override
  String get memberKicked => 'Member exiled from colony';

  @override
  String get leaderLeaveError =>
      'You cannot leave the colony as a Leader. Please promote another member to Leader first.';

  @override
  String get onlyMemberDeleteError =>
      'You are the only member. Please delete the colony instead.';

  @override
  String get leaveColonyTitle => 'Leave Colony';

  @override
  String get leaveColonyConfirm =>
      'Are you sure you want to leave this colony?';

  @override
  String get leave => 'Leave';

  @override
  String get leftColony => 'You have left the colony';

  @override
  String get actionRequired => 'Action Required';

  @override
  String get exploreColonies => 'EXPLORE COLONIES';

  @override
  String get searchByName => 'Search by name...';

  @override
  String get noColoniesFound => 'No colonies found';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get viewSentRequests => 'VIEW SENT REQUESTS';

  @override
  String get joinRequests => 'JOIN';

  @override
  String get leaveColony => 'LEAVE COLONY';

  @override
  String get ok => 'OK';

  @override
  String get colonyNotFound => 'Colony not found';

  @override
  String get requestRejected => 'Request rejected';

  @override
  String get requestPending => 'Request pending';

  @override
  String get failedToCancelRequest => 'Failed to cancel request';

  @override
  String get declineRequest => 'Decline request';

  @override
  String get successfullyJoinedColony => 'Successfully joined the colony';

  @override
  String get requestSentSuccessfully => 'Request sent successfully';

  @override
  String get requestToJoin => 'Request to join';

  @override
  String get memberPromotedToMod => 'Member promoted to moderator';

  @override
  String promoteToModConfirm(String username) {
    return 'Are you sure you want to promote $username to Moderator?';
  }

  @override
  String promoteToLeaderConfirm(String username) {
    return 'Are you sure you want to promote $username to Leader? You will lose Leader privileges.';
  }

  @override
  String get leadershipTransferred => 'Leadership transferred';

  @override
  String get memberDemotedToMember => 'Member demoted to member';

  @override
  String demoteToMemberConfirm(String username) {
    return 'Are you sure you want to demote $username to Member?';
  }

  @override
  String kickMemberConfirm(String username) {
    return 'Are you sure you want to exile $username from the colony?';
  }

  @override
  String get colonyDeleted => 'Colony deleted';

  @override
  String get deleteColony => 'Delete colony';

  @override
  String get deleteColonyConfirm =>
      'Are you sure you want to delete this colony?';

  @override
  String get kickMember => 'Exile member';

  @override
  String get kick => 'Exile';

  @override
  String get promoteToModerator => 'Promote to moderator';

  @override
  String get promoteToLeader => 'Promote to leader';

  @override
  String get demote => 'Demote';

  @override
  String get demoteToMember => 'Demote to member';

  @override
  String get transferLeadership => 'Transfer Leadership';

  @override
  String get promote => 'Promote';

  @override
  String get cannotDelete => 'Cannot Delete';

  @override
  String get cannotDeleteActiveMembers =>
      'You cannot delete a colony with active members';

  @override
  String get colonyUpdatedSuccessfully => 'Colony updated successfully';

  @override
  String get colonyCreatedSuccessfully => 'Colony created successfully';

  @override
  String get accepted => 'accepted';

  @override
  String get justNow => 'Just now';

  @override
  String daysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String minutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String get noDescription => 'No description';

  @override
  String get members => 'MEMBERS';

  @override
  String get territories => 'TERRITORIES';

  @override
  String get attack => 'ATTACK';

  @override
  String get defense => 'DEFENSE';

  @override
  String get leader => 'LEADER';

  @override
  String get moderators => 'MODERATORS';

  @override
  String get colonyMembers => 'COLONY MEMBERS';

  @override
  String get sentRequests => 'SENT REQUESTS';

  @override
  String get sortByOldest => 'Sort by Oldest';

  @override
  String get sortByNewest => 'Sort by Newest';

  @override
  String get cancelRequest => 'Cancel Request';

  @override
  String get noPendingRequests => 'No pending requests';

  @override
  String get noSentRequests => 'You haven\'t sent any join requests';

  @override
  String get results => 'Results';

  @override
  String get missionComplete => 'MISSION COMPLETE';

  @override
  String get objectiveNotMet => 'OBJECTIVE NOT MET';

  @override
  String get claimedTerritory => 'CONQUERED TERRITORY';

  @override
  String get territoryAttacked => 'TERRITORY ATTACKED';

  @override
  String get territoryDefended => 'TERRITORY DEFENDED';

  @override
  String get territoryCaptured => 'TERRITORY CONQUERED';

  @override
  String get healthPoints => 'HEALTH POINTS';

  @override
  String get hexagonId => 'HEXAGON ID';

  @override
  String get visitColony => 'VISIT COLONY';

  @override
  String get claimed => 'CONQUERED';

  @override
  String get impacted => 'IMPACTED';

  @override
  String get hexagons => 'HEXAGONS';

  @override
  String get captured => 'CAPTURED';

  @override
  String get attacked => 'ATTACKED';

  @override
  String get defended => 'DEFENDED';

  @override
  String get backToMap => 'BACK TO MAP';

  @override
  String get avgPace => 'AVG PACE';

  @override
  String get savingActivity =>
      'Saving excursion & applying territory impacts...';

  @override
  String get behind => 'BEHIND';

  @override
  String get ahead => 'AHEAD';

  @override
  String get activitySavedLocally =>
      'No internet connection. Activity saved locally and will be uploaded when back online.';

  @override
  String get pendingActivitiesSynced =>
      'Pending excursions have been successfully uploaded.';

  @override
  String get errorUnknown => 'Unknown error';

  @override
  String get errorUnexpected =>
      'An unexpected error occurred. Please try again.';

  @override
  String get profileUpdatedSuccessfully => 'Profile updated successfully';

  @override
  String get networkErrorUpdateProfile =>
      'Cannot update profile without an internet connection.';

  @override
  String get logout => 'Log out';

  @override
  String get boostMultiplierName => 'Score Multiplier';

  @override
  String boostMultiplierDescription(double effect) {
    return 'Applies x$effect points every impact';
  }

  @override
  String get boostRadioName => 'Impact Area';

  @override
  String boostRadioDescription(int percent) {
    return 'Applies $percent% points in every neighboring territory after an impact';
  }

  @override
  String get boostDistanceName => 'Distance Reducer';

  @override
  String boostDistanceDescription(int percent) {
    return 'Reduces the distance between impacts by $percent%';
  }

  @override
  String get boosts => 'Boosts';

  @override
  String get boostsInInventory => 'Boosts in Inventory';

  @override
  String get impact => 'Impact';

  @override
  String get finalImpactMod => 'Final Impact Modifier';

  @override
  String get trainingImpactMod => 'Training Impact Modifier';

  @override
  String get ach_dist_1 => 'Out of the nest';

  @override
  String get ach_dist_2 => 'Excursionist';

  @override
  String get ach_dist_3 => 'Nomad';

  @override
  String get ach_dist_4 => 'Explorer';

  @override
  String get ach_dist_5 => 'Sahara desert ant';

  @override
  String get ach_time_1 => 'Egg';

  @override
  String get ach_time_2 => 'Larvae';

  @override
  String get ach_time_3 => 'Pupe';

  @override
  String get ach_time_4 => 'Adult';

  @override
  String get ach_time_5 => 'Queen';

  @override
  String get ach_terr_1 => 'Worker ant';

  @override
  String get ach_terr_2 => 'Harvester ant';

  @override
  String get ach_terr_3 => 'Parasitic ant';

  @override
  String get ach_terr_4 => 'Invasive species';

  @override
  String get ach_terr_5 => 'Mega-colonizer';

  @override
  String get ach_atk_1 => 'Hunter ant';

  @override
  String get ach_atk_2 => 'Fire ant';

  @override
  String get ach_atk_3 => 'Argentine ant';

  @override
  String get ach_atk_4 => 'Yellow ant';

  @override
  String get ach_atk_5 => 'Bullet ant';

  @override
  String get ach_def_1 => 'Leaves and sticks';

  @override
  String get ach_def_2 => 'Pheromone trail';

  @override
  String get ach_def_3 => 'Ant bivuoac';

  @override
  String get ach_def_4 => 'Eusocial';

  @override
  String get ach_def_5 => 'Convergent evolution';

  @override
  String achievementTotalDistanceDescription(String distance) {
    return 'Complete a total of ${distance}km covered';
  }

  @override
  String achievementTotalTimeDescription(String time) {
    return 'Complete a total of $time hours in excursions';
  }

  @override
  String achievementTerritoriesCapturedDescription(String territories) {
    return 'Conquer $territories territories';
  }

  @override
  String achievementTotalAttackDescription(String points) {
    return 'Produce a total of $points attack points';
  }

  @override
  String achievementTotalDefenseDescription(String points) {
    return 'Produce a total of $points defense points';
  }

  @override
  String get completed => 'Completed';

  @override
  String get locked => 'Locked';

  @override
  String get unlocked => 'Unlocked';

  @override
  String get achievements => 'Achievements';

  @override
  String get noAchievementsYet => 'No achievements yet';

  @override
  String get noAchievements => 'No achievements';

  @override
  String get noUnlockedAchievementsYet => 'No unlocked achievements yet';

  @override
  String get noUnlockedAchievements => 'No unlocked achievements';

  @override
  String get allAchievementsCompleted => 'All achievements completed!';

  @override
  String get editAccountInfo => 'Edit info';

  @override
  String get shop => 'Shop';

  @override
  String get customizeAvatar => 'Customize Avatar';

  @override
  String get howArePointsCalculated => 'How are points calculated?';

  @override
  String get pointsCalculationTitle => 'Point Calculation & Impacts';

  @override
  String get pointsCalculationDescription =>
      'Every 5 seconds of motion is considered 1 Unit. During your excursion, real-time Human Activity Recognition (HAR) detects your motion and accumulates points based on your activity and current speed.';

  @override
  String get whatAreImpactsTitle => 'What are Impacts?';

  @override
  String whatAreImpactsDescription(int seconds, num meters) {
    return 'While you move, points accumulate every ${seconds}s unit. Upon reaching ${meters}m, an Impact occurs, dealing your total accumulated points as attack damage or defense reinforcement to the territory. Equipped Boosts and territory multipliers boost your impacts.';
  }

  @override
  String get harUnits => 'HAR Units';

  @override
  String unitEquals(int seconds) {
    return '1 UNIT = ${seconds}s';
  }

  @override
  String get realTimeHar => 'REAL-TIME HAR';

  @override
  String get trainingMultiplierTitle => 'Training Objective Multipliers';

  @override
  String get trainingMultiplierDescription =>
      'Completing your selected Training objective (Distance, Time, Pace, or Time Trial) applies a bonus multiplier to all impact points generated during your excursion. If the objective is not met, no training multiplier is applied.';

  @override
  String get unit => 'Unit';

  @override
  String get activityStarted => 'Excursion started';

  @override
  String get vehicleDetectedPaused =>
      'Vehicle motion detected. Activity paused.';

  @override
  String get suspectedInvalidTitle => 'Suspected Invalid Motion';

  @override
  String suspectedOnFootDescription(int limit) {
    return 'Suspicious motion for $limit consecutive units. Resume on foot to auto-resume, or tap Resume.';
  }

  @override
  String suspectedOnBikeDescription(int limit) {
    return 'Suspicious motion for $limit consecutive units. Resume on bike to auto-resume, or tap Resume.';
  }

  @override
  String get autoResumed => 'Valid motion detected. Excursion resumed.';

  @override
  String get leaveExcursionTitle => 'ABANDON EXCURSION?';

  @override
  String get leaveExcursionDescription =>
      'Are you sure you want to leave? Your excursion progress and territory impacts will be lost.';

  @override
  String get objectiveNotCompletedTitle => 'OBJECTIVE INCOMPLETE';

  @override
  String get objectiveNotCompletedDescription =>
      'You have not yet completed the objective of this excursion. Are you sure you want to finish?';

  @override
  String get byLabel => 'by:';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get medium => 'Medium';

  @override
  String get hard => 'Hard';

  @override
  String get total_time => 'Total Time';

  @override
  String get walk_time => 'Walk Time';

  @override
  String get run_time => 'Run Time';

  @override
  String get bike_time => 'Bike Time';

  @override
  String get total_distance => 'Total Distance';

  @override
  String get walk_distance => 'Walk Distance';

  @override
  String get run_distance => 'Run Distance';

  @override
  String get bike_distance => 'Bike Distance';

  @override
  String get territories_captured => 'Territories Captured';

  @override
  String get route => 'Route';

  @override
  String totalDistanceChallengeDescription(int km) {
    return 'Complete ${distance}km of total activity';
  }

  @override
  String activityDistanceChallengeDescription(int km, String activity) {
    return 'Complete ${km}km of $activity activity';
  }

  @override
  String totalTimeChallengeDescription(int hours) {
    return 'Complete $hours hours of total activity';
  }

  @override
  String activityTimeChallengeDescription(int hours, String activity) {
    return 'Complete $hours of $activity activity';
  }

  @override
  String territoriesCapturedChallengeDescription(int territories) {
    return 'Capture $territories territories';
  }

  @override
  String get routeChallengeDescription => 'Complete the territory route';

  @override
  String get weekChallenges => 'Challenges of the week';

  @override
  String get challengesProgress => 'Challenges Progress';

  @override
  String get complete => 'Complete';

  @override
  String get hoursOfTotalActivity => 'hours of total activity';

  @override
  String get hoursOfWalkActivity => 'hours of walking';

  @override
  String get hoursOfRunActivity => 'hours of running';

  @override
  String get hoursOfBikeActivity => 'hours of cycling';

  @override
  String get kmOfTotalActivity => 'km of total activity';

  @override
  String get kmOfWalkActivity => 'km of walking';

  @override
  String get kmOfRunActivity => 'km of running';

  @override
  String get kmOfBikeActivity => 'km of cycling';

  @override
  String get capture => 'Capture';

  @override
  String get rewards => 'Rewards';

  @override
  String get validSummary => 'Valid Excursion';

  @override
  String get standingTime => 'Standing';

  @override
  String get vehicleTime => 'Vehicle';

  @override
  String get unknownTime => 'Inactive/Other';

  @override
  String get totalDuration => 'Total Elapsed';

  @override
  String get levelLabel => 'Level';

  @override
  String get xpLabel => 'XP';

  @override
  String get xpForNextLevelLabel => 'XP for Next Level';

  @override
  String get events => 'Events';

  @override
  String get eventsSubtitle =>
      'Demonstrate your loyalty to the colony, by participating in events and competing for rewards.';

  @override
  String get noActiveEvents => 'No active events';

  @override
  String get noActiveEventsDescription =>
      'As an Admin you can create a new one.';

  @override
  String get createNewEvent => 'CREATE NEW EVENT';

  @override
  String get createEventTitle => 'Creating Event';

  @override
  String hexagonsSelected(int count) {
    return '$count hex';
  }

  @override
  String hexagonsInRoute(int count) {
    return '$count hexagon(s) in route';
  }

  @override
  String get tapMapToSelectHexagons => 'Tap the map to select hexagons';

  @override
  String get clearSelection => 'Clear';

  @override
  String get eventNameLabel => 'Event Name';

  @override
  String get dateAndTimeLabel => 'Date and Time';

  @override
  String get rewardLabel => 'Reward';

  @override
  String get details => 'DETAILS';

  @override
  String get save => 'SAVE';

  @override
  String get eventDetailsTitle => 'EVENT DETAILS';

  @override
  String get excursionDetailsTitle => 'EXCURSION DETAILS';

  @override
  String get editSelection => 'EDIT SELECTION';

  @override
  String get noBoost => 'NO BOOST';

  @override
  String get eventNameHint => 'City\'s half marathon';

  @override
  String get selectRewardTitle => 'Select Reward (Boost)';

  @override
  String get confirmDetails => 'CONFIRM DETAILS';

  @override
  String eventSavedSuccess(String name) {
    return 'Event \"$name\" saved successfully';
  }

  @override
  String get startTimestamp => 'Start Datetime';

  @override
  String get endTimestamp => 'End Datetime';

  @override
  String get selectStartTimestamp => 'Select start time';

  @override
  String get selectEndTimestamp => 'Select end time';

  @override
  String get boostRewards => 'BOOST REWARDS';

  @override
  String get avatarItemRewards => 'AVATAR ITEM REWARDS';

  @override
  String get selectOnlyOneAvatarItem => 'Select only one item';

  @override
  String get noAvatarItems => 'No avatar items available at the moment.';

  @override
  String get invalidDatesError => 'End time must be after start time.';

  @override
  String get modeLabel => 'Mode';

  @override
  String get freePainting => 'Free Painting';

  @override
  String get singlePainting => 'Single Painting';

  @override
  String get eventMustEndBySunday =>
      'Event must end by Sunday of the same week.';

  @override
  String get eventScheduleLabel => 'EVENT SCHEDULE';

  @override
  String get startTimeLabel => 'START TIME';

  @override
  String get endTimeLabel => 'END TIME';

  @override
  String get mondayShort => 'MO';

  @override
  String get tuesdayShort => 'TU';

  @override
  String get wednesdayShort => 'WE';

  @override
  String get thursdayShort => 'TH';

  @override
  String get fridayShort => 'FR';

  @override
  String get saturdayShort => 'SA';

  @override
  String get sundayShort => 'SU';

  @override
  String get januaryLabel => 'January';

  @override
  String get februaryLabel => 'February';

  @override
  String get marchLabel => 'March';

  @override
  String get aprilLabel => 'April';

  @override
  String get mayLabel => 'May';

  @override
  String get juneLabel => 'June';

  @override
  String get julyLabel => 'July';

  @override
  String get augustLabel => 'August';

  @override
  String get septemberLabel => 'September';

  @override
  String get octoberLabel => 'October';

  @override
  String get novemberLabel => 'November';

  @override
  String get decemberLabel => 'December';

  @override
  String get publish => 'Publish';

  @override
  String get downloadingModel => 'Downloading models...';

  @override
  String downloadingModelProgress(int progress) {
    return 'Downloading models ($progress%)';
  }

  @override
  String get checkingStorage => 'Checking local storage...';

  @override
  String get avatarItemTypeHead => 'Head';

  @override
  String get avatarItemTypeNeck => 'Neck';

  @override
  String get avatarItemTypeBody => 'Body';

  @override
  String get avatarItemTypeFootwear => 'Footwear';

  @override
  String get noItemsForCategory => 'No items available in this category.';

  @override
  String get comingSoonLabel => 'Coming soon';

  @override
  String get inProgressLabel => 'In progress';

  @override
  String get endedLabel => 'Ended';

  @override
  String get editForNewEvent => 'Edit for new';

  @override
  String get showRoute => 'Show route';

  @override
  String get avatarUpdatedSuccess => 'Avatar updated';

  @override
  String get avatarUpdateError => 'Failed to update avatar.';

  @override
  String get itemIsLocked => 'Locked item';

  @override
  String get cannotSaveLockedItems => 'Cannot save changes with locked items.';

  @override
  String get profileImage => 'Profile image';

  @override
  String get runningGlasses => 'Running Glasses';

  @override
  String get headband => 'Headband';

  @override
  String get crown => 'Crown';

  @override
  String get cowboyHat => 'Cowboy Hat';

  @override
  String get luchadorMask => 'Luchador Mask';

  @override
  String get bandana => 'Bandana';

  @override
  String get medal1 => 'Medal 1';

  @override
  String get medal2 => 'Medal 2';

  @override
  String get medal3 => 'Medal 3';

  @override
  String get luchadorCape => 'Luchador Cape';

  @override
  String get kingCape => 'King Cape';

  @override
  String get luchadorBelt => 'Luchador Belt';

  @override
  String get cowboyBelt => 'Cowboy Belt';

  @override
  String get fannyPack => 'Fanny Pack';

  @override
  String get leaf => 'Leaf';

  @override
  String get tShirt => 'T-Shirt';

  @override
  String get backpack => 'Backpack';

  @override
  String get cowboyBoots => 'Cowboy Boots';

  @override
  String get runningShoes => 'Running Shoes';

  @override
  String get sandals => 'Sandals';

  @override
  String notification_join_team_request_accepted(String colonyName) {
    return 'You have been accepted into the colony $colonyName. Take a visit.';
  }

  @override
  String notification_join_team_request_denied(String colonyName) {
    return 'You have been denied entry to the colony $colonyName';
  }

  @override
  String notification_team_kick(String colonyName) {
    return 'You have been exiled from the colony $colonyName';
  }

  @override
  String notification_event(String eventName) {
    return '$eventName is coming soon. Take a look in the Events.';
  }

  @override
  String get notificationsTitle => 'NOTIFICATIONS';

  @override
  String get globalNotifications => 'Global';

  @override
  String get personalNotifications => 'Personal';

  @override
  String get noGlobalNotifications => 'No global notifications.';

  @override
  String get noPersonalNotifications => 'No personal notifications.';

  @override
  String get deleteNotification => 'Delete notification';

  @override
  String excursionNotificationBody(
    Object activity,
    Object distance,
    Object time,
  ) {
    return 'Time: $time | Distance: $distance | Activity: $activity';
  }

  @override
  String get blockedToExcursionTitle => 'LONELY ANT';

  @override
  String get blockedToExcursionText =>
      'You must be part of a Colony to start an excursion';

  @override
  String get item => 'item';

  @override
  String get items => 'items';

  @override
  String get bundle => 'Bundle';

  @override
  String get bundles => 'Bundles';

  @override
  String get owned => 'OWNED';

  @override
  String get buy => 'BUY';

  @override
  String get confirmPurchase => 'CONFIRM PURCHASE';

  @override
  String confirmPurchaseMessage(String name, int price) {
    return 'Are you sure you want to buy \"$name\" for $price coins?';
  }

  @override
  String get noItemOffers => 'No item offers available';

  @override
  String get noBundleOffers => 'No bundle offers available';

  @override
  String successfullyPurchased(String name) {
    return 'Successfully purchased $name!';
  }

  @override
  String get purchaseFailed => 'Purchase failed';

  @override
  String get offline => 'Offline';

  @override
  String get reconnect => 'Reconnect';

  @override
  String get stillOffline => 'Still offline. Check your internet connection.';

  @override
  String get eventsUnavailableOffline => 'Events are unavailable offline.';

  @override
  String get challengesUnavailableOffline =>
      'Challenges are unavailable offline.';

  @override
  String get loadingMap => 'LOADING MAP...';

  @override
  String get thisWeek => 'THIS WEEK';

  @override
  String get lastWeek => 'LAST WEEK';

  @override
  String get week => 'WEEK';

  @override
  String get fee => 'Fee';

  @override
  String get weeklyActivityChart => 'MINUTES OF ACTIVITY';
}
