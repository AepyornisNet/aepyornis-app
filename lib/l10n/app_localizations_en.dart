// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get url => 'Server URL';

  @override
  String get apiKey => 'API Key';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get loginWithEmail => 'Email & Password';

  @override
  String get loginWithApiKey => 'API Key';

  @override
  String get login => 'Login';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInWithServerHint =>
      'Sign in with your self-hosted Aepyornis server';

  @override
  String get recentServers => 'Recent servers';

  @override
  String get serverUrlRequired => 'Please enter server URL';

  @override
  String get serverUrlInvalid => 'Please enter a valid server URL';

  @override
  String get logout => 'Logout';

  @override
  String get home => 'Home';

  @override
  String get trainings => 'Trainings';

  @override
  String get recording => 'Recording';

  @override
  String get statistics => 'Statistics';

  @override
  String get settings => 'Settings';

  @override
  String get loginError => 'Could not login';

  @override
  String get location => 'Location';

  @override
  String get source => 'Source';

  @override
  String get total_duration => 'Total duration';

  @override
  String get time_paused => 'Time paused';

  @override
  String get total_distance => 'Total distance';

  @override
  String get average_speed => 'Average speed';

  @override
  String get average_speed_no_pause => 'Average speed (no pause)';

  @override
  String get average_tempo => 'Average tempo';

  @override
  String get average_tempo_no_pause => 'Average tempo (no pause)';

  @override
  String get max_speed => 'Max speed';

  @override
  String get min_elevation => 'Min elevation';

  @override
  String get max_elevation => 'Max elevation';

  @override
  String get total_up => 'Total up';

  @override
  String get total_down => 'Total down';

  @override
  String get est_calories_burned => 'Est. calories burned';

  @override
  String get equipment => 'Equipment';

  @override
  String get extra_metrics => 'Extra metrics';

  @override
  String get total_repetitions => 'Total repetitions';

  @override
  String get total_weight => 'Total weight';

  @override
  String get steps => 'Steps';

  @override
  String get connectHealth => 'Connect Health';

  @override
  String get connectHealthSuccess => 'Health access granted';

  @override
  String get connectHealthFailure => 'Health permission denied';

  @override
  String get healthConnected => 'Connected';

  @override
  String get disconnectHealth => 'Disconnect';

  @override
  String get syncHealthDaysLabel => 'Days to sync';

  @override
  String get syncHealthDescription =>
      'Number of recent days to import from health store.';

  @override
  String get syncHealthButton => 'Sync measurements';

  @override
  String syncHealthSuccess(int count) {
    return 'Synced $count day(s) from health store';
  }

  @override
  String get syncHealthFailure => 'Health sync failed';

  @override
  String get syncHealthInvalidDays => 'Enter at least one day';

  @override
  String get healthConnect => 'Health Connect';

  @override
  String get healthKit => 'Apple Health';

  @override
  String get healthConnectSubtitle =>
      'Configure step tracking and body measurements sync';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get garminConnectSubtitle =>
      'Sync measurements and workouts using a Personal API Key';

  @override
  String get garminStatusConnected => 'Connected to Garmin Connect';

  @override
  String get garminStatusDisconnected => 'Not connected';

  @override
  String get garminApiKeyDescription =>
      'Generate a Personal API Key in your Garmin Connect account settings and paste it below.';

  @override
  String get garminApiKey => 'Personal API Key';

  @override
  String get garminApiKeyRequired =>
      'Please enter your Garmin Personal API Key';

  @override
  String get garminConnectButton => 'Connect';

  @override
  String get garminDisconnectButton => 'Disconnect';

  @override
  String get garminConnectSuccess => 'Connected to Garmin Connect';

  @override
  String get garminConnectFailure => 'Failed to connect to Garmin Connect';

  @override
  String get garminDisconnected => 'Disconnected from Garmin Connect';

  @override
  String get garminWorkouts => 'Garmin Workouts';

  @override
  String get garminWorkoutsSubtitle =>
      'Browse and import activities from Garmin Connect';

  @override
  String get garminNoUnsyncedWorkouts => 'No unsynced Garmin workouts found';

  @override
  String get garminLoadMoreWorkouts => 'Load older workouts';

  @override
  String get garminLoadMoreShort => 'Load older';

  @override
  String get garminSearchWorkouts => 'Search workouts';

  @override
  String get garminFilterAllTypes => 'All types';

  @override
  String get garminFilterActivityType => 'Type';

  @override
  String get garminFilterDateRange => 'Date range';

  @override
  String get garminFilterShowSynced => 'Show synced';

  @override
  String get garminClearFilters => 'Clear filters';

  @override
  String get workoutAlreadyExists => 'This workout already exists';

  @override
  String get syncAll => 'Sync All';

  @override
  String get refresh => 'Refresh';

  @override
  String get cancel => 'Cancel';

  @override
  String get hammerhead => 'Hammerhead';

  @override
  String get hammerheadSubtitle => 'Auto-sync completed rides from Hammerhead';

  @override
  String get hammerheadDescription =>
      'Sync completed activities from Hammerhead and automatically create workouts on your server.';

  @override
  String get hammerheadConnected => 'Connected to Hammerhead';

  @override
  String get hammerheadNotConnected => 'Not connected';

  @override
  String get hammerheadConnectButton => 'Connect Hammerhead';

  @override
  String get hammerheadDisconnectButton => 'Disconnect';

  @override
  String get hammerheadDisconnectConfirm =>
      'Disconnect Hammerhead from your account?';

  @override
  String get hammerheadConnectSuccess => 'Hammerhead connected';

  @override
  String get hammerheadConnectFailure => 'Failed to connect Hammerhead';

  @override
  String get hammerheadDisconnected => 'Hammerhead disconnected';

  @override
  String get hammerheadDisconnectFailure => 'Failed to disconnect Hammerhead';

  @override
  String get hammerheadNotConfigured =>
      'Hammerhead OAuth is not configured on this server.';

  @override
  String hammerheadUserIdLabel(String userId) {
    return 'Hammerhead User ID: $userId';
  }

  @override
  String get aboutTitle => 'About Workout Tracker';

  @override
  String get aboutSubtitle => 'Version 1.0.0+1';

  @override
  String get sectionIntegrations => 'Integrations';

  @override
  String get sectionGeneral => 'General';

  @override
  String get sectionAccount => 'Account';

  @override
  String get healthWorkouts => 'Health Workouts';

  @override
  String get healthWorkoutsSubtitle =>
      'List and upload exercise sessions from health store';

  @override
  String get syncAllWorkouts => 'Sync All Unsynced';

  @override
  String get workoutSynced => 'Synced';

  @override
  String get syncWorkout => 'Sync';

  @override
  String get syncingWorkout => 'Syncing...';

  @override
  String get noWorkoutsFound => 'No exercise sessions found in health store';

  @override
  String get hasGpsRoute => 'GPS Route';

  @override
  String get workoutDetail => 'Workout Detail';

  @override
  String get following => 'Following';

  @override
  String get global => 'Global';

  @override
  String get failedToLoadFeed => 'Failed to load feed';

  @override
  String get tryAgain => 'Try again';

  @override
  String get noActivitiesFound => 'No activities found';

  @override
  String get emptyFeedFollowing => 'Follow users to see their activities here.';

  @override
  String get emptyFeedGlobal => 'No global activities yet.';

  @override
  String get athlete => 'Athlete';

  @override
  String likesAndComments(int likesCount, int repliesCount) {
    return '$likesCount likes • $repliesCount comments';
  }

  @override
  String get noCommentsYet => 'No comments yet. Be the first to comment!';

  @override
  String get addComment => 'Add a comment...';

  @override
  String get like => 'Like';

  @override
  String get comments => 'Comments';

  @override
  String get summary => 'Summary';

  @override
  String get metricsAndDetails => 'Metrics & Details';

  @override
  String get notes => 'Notes';

  @override
  String get avgHeartRate => 'Avg Heart Rate';

  @override
  String get maxHeartRate => 'Max Heart Rate';

  @override
  String get avgCadence => 'Avg Cadence';

  @override
  String get maxCadence => 'Max Cadence';

  @override
  String get avgPower => 'Avg Power';

  @override
  String get maxPower => 'Max Power';

  @override
  String get speed => 'Speed';

  @override
  String get elevation => 'Elevation';

  @override
  String get heartRate => 'Heart Rate';

  @override
  String get cadence => 'Cadence';

  @override
  String get power => 'Power';

  @override
  String get timeMin => 'Time (min)';

  @override
  String get distKm => 'Dist (km)';

  @override
  String noDataForMetric(String metricName) {
    return 'No data for $metricName';
  }

  @override
  String get overview => 'Overview';

  @override
  String get records => 'Records';

  @override
  String get since => 'Since';

  @override
  String get per => 'Per';

  @override
  String get day => 'Day';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String get days7 => '7 days';

  @override
  String get month1 => '1 month';

  @override
  String get months3 => '3 months';

  @override
  String get months6 => '6 months';

  @override
  String get year1 => '1 year';

  @override
  String get years2 => '2 years';

  @override
  String get years5 => '5 years';

  @override
  String get years10 => '10 years';

  @override
  String get forever => 'Forever';

  @override
  String get noStatisticsAvailable => 'No statistics available';

  @override
  String get noRecordsAvailable => 'No records available';

  @override
  String get workoutsCount => 'Workouts';

  @override
  String get distanceKm => 'Distance (km)';

  @override
  String get addWorkout => 'Add a workout';

  @override
  String get createWorkout => 'Create Workout';

  @override
  String get useAFile => 'Use a file';

  @override
  String get manual => 'Manual';

  @override
  String get selectFile => 'Select file(s)';

  @override
  String get autoDetect => 'Auto-detect';

  @override
  String get pleaseSelectFile => 'Please select at least one file';

  @override
  String get workoutCreatedSuccessfully => 'Workout created successfully';

  @override
  String get workoutsCreatedSuccessfully => 'Successfully created workout(s)';

  @override
  String get workoutType => 'Workout type';

  @override
  String get selectWorkoutType => 'Select...';

  @override
  String get customType => 'Custom type';

  @override
  String get visibility => 'Visibility';

  @override
  String get private => 'Private';

  @override
  String get followers => 'Followers';

  @override
  String get public => 'Public';

  @override
  String get durationHours => 'Hours';

  @override
  String get durationMinutes => 'Minutes';

  @override
  String get durationSeconds => 'Seconds';

  @override
  String get repetitions => 'Repetitions';

  @override
  String get weight => 'Weight';

  @override
  String get name => 'Name';

  @override
  String get date => 'Date';

  @override
  String get all => 'All';

  @override
  String get workoutTypeGeneric => 'Generic Activity';

  @override
  String get workoutTypeRunning => 'Running';

  @override
  String get workoutTypeCycling => 'Cycling';

  @override
  String get workoutTypeTransition => 'Multisport Transition';

  @override
  String get workoutTypeFitnessEquipment => 'Fitness Equipment';

  @override
  String get workoutTypeSwimming => 'Swimming';

  @override
  String get workoutTypeBasketball => 'Basketball';

  @override
  String get workoutTypeSoccer => 'Soccer';

  @override
  String get workoutTypeTennis => 'Tennis';

  @override
  String get workoutTypeAmericanFootball => 'American Football';

  @override
  String get workoutTypeTraining => 'Training';

  @override
  String get workoutTypeWalking => 'Walking';

  @override
  String get workoutTypeCrossCountrySkiing => 'Cross Country Skiing';

  @override
  String get workoutTypeAlpineSkiing => 'Alpine Skiing';

  @override
  String get workoutTypeSnowboarding => 'Snowboarding';

  @override
  String get workoutTypeRowing => 'Rowing';

  @override
  String get workoutTypeMountaineering => 'Mountaineering';

  @override
  String get workoutTypeHiking => 'Hiking';

  @override
  String get workoutTypeMultisport => 'Multisport';

  @override
  String get workoutTypePaddling => 'Paddling';

  @override
  String get workoutTypeFlying => 'Flying';

  @override
  String get workoutTypeEBiking => 'E-Biking';

  @override
  String get workoutTypeMotorcycling => 'Motorcycling';

  @override
  String get workoutTypeBoating => 'Boating';

  @override
  String get workoutTypeDriving => 'Driving';

  @override
  String get workoutTypeGolf => 'Golf';

  @override
  String get workoutTypeHangGliding => 'Hang Gliding';

  @override
  String get workoutTypeHorsebackRiding => 'Horseback Riding';

  @override
  String get workoutTypeHunting => 'Hunting';

  @override
  String get workoutTypeFishing => 'Fishing';

  @override
  String get workoutTypeInlineSkating => 'Inline Skating';

  @override
  String get workoutTypeRockClimbing => 'Rock Climbing';

  @override
  String get workoutTypeSailing => 'Sailing';

  @override
  String get workoutTypeIceSkating => 'Ice Skating';

  @override
  String get workoutTypeSkyDiving => 'Sky Diving';

  @override
  String get workoutTypeSnowshoeing => 'Snowshoeing';

  @override
  String get workoutTypeSnowmobiling => 'Snowmobiling';

  @override
  String get workoutTypeStandUpPaddleboarding => 'Stand Up Paddleboarding';

  @override
  String get workoutTypeSurfing => 'Surfing';

  @override
  String get workoutTypeWakeboarding => 'Wakeboarding';

  @override
  String get workoutTypeWaterSkiing => 'Water Skiing';

  @override
  String get workoutTypeKayaking => 'Kayaking';

  @override
  String get workoutTypeRafting => 'Rafting';

  @override
  String get workoutTypeWindsurfing => 'Windsurfing';

  @override
  String get workoutTypeKitesurfing => 'Kitesurfing';

  @override
  String get workoutTypeTactical => 'Tactical';

  @override
  String get workoutTypeJumpmaster => 'Jumpmaster';

  @override
  String get workoutTypeBoxing => 'Boxing';

  @override
  String get workoutTypeFloorClimbing => 'Floor Climbing';

  @override
  String get workoutTypeBaseball => 'Baseball';

  @override
  String get workoutTypeDiving => 'Diving';

  @override
  String get workoutTypeShooting => 'Sport Shooting';

  @override
  String get workoutTypeWinterSport => 'Winter Sport';

  @override
  String get workoutTypeGrinding => 'Grinding';

  @override
  String get workoutTypeHiit => 'HIIT';

  @override
  String get workoutTypeVideoGaming => 'Video Gaming';

  @override
  String get workoutTypeRacket => 'Racket Sport';

  @override
  String get workoutTypeWheelchairPushWalk => 'Wheelchair Push Walk';

  @override
  String get workoutTypeWheelchairPushRun => 'Wheelchair Push Run';

  @override
  String get workoutTypeMeditation => 'Meditation';

  @override
  String get workoutTypeParaSport => 'Para Sport';

  @override
  String get workoutTypeDiscGolf => 'Disc Golf';

  @override
  String get workoutTypeTeamSport => 'Team Sport';

  @override
  String get workoutTypeCricket => 'Cricket';

  @override
  String get workoutTypeRugby => 'Rugby';

  @override
  String get workoutTypeHockey => 'Hockey';

  @override
  String get workoutTypeLacrosse => 'Lacrosse';

  @override
  String get workoutTypeVolleyball => 'Volleyball';

  @override
  String get workoutTypeWaterTubing => 'Water Tubing';

  @override
  String get workoutTypeWakesurfing => 'Wakesurfing';

  @override
  String get workoutTypeWaterSport => 'Water Sport';

  @override
  String get workoutTypeArchery => 'Archery';

  @override
  String get workoutTypeMixedMartialArts => 'Mixed Martial Arts';

  @override
  String get workoutTypeMotorSports => 'Motor Sports';

  @override
  String get workoutTypeSnorkeling => 'Snorkeling';

  @override
  String get workoutTypeDance => 'Dance';

  @override
  String get workoutTypeJumpRope => 'Jump Rope';

  @override
  String get workoutTypeMobility => 'Mobility';

  @override
  String get workoutTypeGeocaching => 'Geocaching';

  @override
  String get workoutTypeCanoeing => 'Canoeing';

  @override
  String get workoutTypeIndoorHandCycling => 'Indoor Hand Cycling';

  @override
  String get workoutTypeOverland => 'Overland';

  @override
  String get workoutTypeTrollingMotor => 'Trolling Motor';

  @override
  String get workoutTypeObstacle => 'Obstacle Course';

  @override
  String get workoutTypeVirtualActivity => 'Virtual Activity';

  @override
  String get workoutTypeExpedition => 'Expedition';

  @override
  String get workoutTypeUltra => 'Ultramarathon';

  @override
  String get workoutTypeAll => 'All Sports';

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get noNotificationsDescription => 'You\'re all caught up!';

  @override
  String get autoSyncMeasurements => 'Auto-sync measurements';

  @override
  String get autoSyncMeasurementsSubtitle =>
      'Automatically sync daily measurements in the background';

  @override
  String get healthBackgroundPermissionDenied =>
      'Background health read permission was denied';

  @override
  String newWorkoutsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new workouts available',
      one: '1 new workout available',
    );
    return '$_temp0';
  }

  @override
  String get viewAndSync => 'Sync';

  @override
  String get markAsRead => 'Mark as read';

  @override
  String get availableWorkouts => 'Available Workouts';

  @override
  String get garminOpenApiTokenPage => 'Open Garmin API Token Settings';

  @override
  String get profileSettings => 'Profile & Preferences';

  @override
  String get profileSettingsSubtitle => 'Appearance, units & personal info';

  @override
  String get personalInfo => 'Personal Info';

  @override
  String get personalInfoAndPrivacy => 'Personal Info & Privacy';

  @override
  String get privacySettings => 'Privacy';

  @override
  String get privacySettingsSubtitle =>
      'Default visibility, metric storage & ActivityPub';

  @override
  String get activityPub => 'ActivityPub';

  @override
  String get activityPubCannotDisable => 'It cannot be disabled afterwards.';

  @override
  String get activityPubEnabledMessage =>
      'ActivityPub is enabled for this account';

  @override
  String get enable => 'Enable';

  @override
  String get followersSubtitle => 'Manage pending follow requests';

  @override
  String get openFollowRequests => 'Open follow requests';

  @override
  String get noPendingFollowRequests => 'No pending follow requests';

  @override
  String get enableActivityPubHint =>
      'Enable ActivityPub in Privacy settings to receive follow requests.';

  @override
  String get accept => 'Accept';

  @override
  String get followRequestAccepted => 'Follow request accepted';

  @override
  String get displayName => 'Display name';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get birthdate => 'Birthdate';

  @override
  String get birthdateHelper => 'Used to estimate maximum heart rate';

  @override
  String get defaultWorkoutVisibility => 'Default workout visibility';

  @override
  String get visibilityPrivate => 'Private';

  @override
  String get visibilityFollowers => 'Followers';

  @override
  String get visibilityPublic => 'Public';

  @override
  String get generalSettings => 'General Settings';

  @override
  String get themeLabel => 'Theme';

  @override
  String get systemDefault => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageLabel => 'Language';

  @override
  String get defaultMapStyle => 'Default map style';

  @override
  String get mapStyleDefault => 'Default';

  @override
  String get totalsToShow => 'Totals to show on dashboard';

  @override
  String get timezoneLabel => 'Time zone';

  @override
  String get preferFullDate => 'Prefer full date';

  @override
  String get preferredUnits => 'Preferred Units';

  @override
  String get speedUnitLabel => 'Speed';

  @override
  String get distanceUnitLabel => 'Distance';

  @override
  String get elevationUnitLabel => 'Elevation';

  @override
  String get weightUnitLabel => 'Weight';

  @override
  String get heightUnitLabel => 'Height';

  @override
  String get saveProfile => 'Save';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get profileUpdateFailed => 'Failed to update profile';

  @override
  String get metricStorageAndVisibility => 'Metric Storage & Visibility';

  @override
  String get storeOriginalFiles => 'Store original uploaded workout files';

  @override
  String get originalFileStorageWarning =>
      'Original file storage is enabled while one or more metrics are disabled. The raw uploaded file still contains all original sensor streams.';

  @override
  String get metricHeartRate => 'Heart rate';

  @override
  String get metricCadence => 'Cadence';

  @override
  String get metricPower => 'Power';

  @override
  String get metricTemperature => 'Temperature';

  @override
  String get metricRespirationRate => 'Respiration rate';

  @override
  String get applyVisibilityToExisting =>
      'Apply visibility to existing workouts';

  @override
  String get applyAndPurgeExisting =>
      'Apply & purge disabled data from existing workouts';

  @override
  String get applyAndPurgeMetricsTitle => 'Purge disabled metric data?';

  @override
  String get applyAndPurgeMetricsConfirm =>
      'This will permanently remove disabled metrics and original files (if disabled) from your existing workouts. Continue?';

  @override
  String get continueButton => 'Continue';

  @override
  String updatedExistingWorkouts(int count) {
    return 'Updated $count existing workout(s)';
  }

  @override
  String get actionsSettings => 'Actions';

  @override
  String get actionsSettingsSubtitle =>
      'Apply metric visibility to existing workouts';

  @override
  String get refreshAllWorkouts => 'Refresh all your workouts';

  @override
  String get refreshAllWorkoutsSubtitle =>
      'This will recalculate statistics for all your workouts';

  @override
  String get refreshAllWorkoutsConfirm =>
      'Are you sure you want to refresh all your workouts? This may take several minutes.';

  @override
  String get workoutsRefreshed => 'Workouts refreshed';

  @override
  String get measurements => 'Measurements';

  @override
  String get measurementsSubtitle => 'Weight, height, steps, FTP & heart rate';

  @override
  String get addMeasurement => 'Add measurement';

  @override
  String get editMeasurement => 'Edit measurement';

  @override
  String get deleteMeasurement => 'Delete measurement';

  @override
  String get deleteMeasurementConfirm =>
      'Are you sure you want to delete this measurement?';

  @override
  String get delete => 'Delete';

  @override
  String get dateLabel => 'Date';

  @override
  String get stepsLabel => 'Steps';

  @override
  String get ftpLabel => 'FTP';

  @override
  String get restingHrLabel => 'Resting HR';

  @override
  String get maxHrLabel => 'Max HR';

  @override
  String get noMeasurementsFound => 'No measurements found';

  @override
  String get measurementSaved => 'Measurement saved';

  @override
  String get measurementDeleted => 'Measurement deleted';

  @override
  String get routeSegments => 'Segments';

  @override
  String segmentsCount(int count) {
    return '$count segments';
  }

  @override
  String get zoomInForRouteLines => 'Zoom in to see route lines';

  @override
  String get loading => 'Loading...';

  @override
  String get filterSegments => 'Filter segments';

  @override
  String get searchSegments => 'Search by name or location';

  @override
  String get difficultyLabel => 'Difficulty';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyModerate => 'Moderate';

  @override
  String get difficultyDifficult => 'Difficult';

  @override
  String get mySegments => 'Mine';

  @override
  String get bidirectional => 'Bidirectional';

  @override
  String get circular => 'Circular';

  @override
  String get clearFilters => 'Clear';

  @override
  String get applyFilters => 'Apply';

  @override
  String get downloadGpx => 'Download GPX';

  @override
  String get editSegment => 'Edit segment';

  @override
  String get findMatches => 'Find matches';

  @override
  String get deleteSegment => 'Delete segment';

  @override
  String get deleteSegmentConfirm =>
      'Are you sure you want to delete this route segment?';

  @override
  String get segmentUpdated => 'Segment updated';

  @override
  String get segmentRefreshed => 'Segment refreshed';

  @override
  String get matchesRefreshed => 'Matches updated';

  @override
  String get segmentDeleted => 'Segment deleted';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get notesLabel => 'Notes';

  @override
  String get minMaxElevation => 'Min / Max elevation';

  @override
  String get effortsLabel => 'Efforts (athletes)';

  @override
  String get courseRecord => 'Course record';

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get sortBest => 'Best';

  @override
  String get sortNewest => 'Newest';

  @override
  String get noSegmentMatches => 'No matching workouts found';

  @override
  String get pace => 'Pace';

  @override
  String get average_pace => 'Average pace';

  @override
  String get average_pace_no_pause => 'Average pace (no pause)';

  @override
  String get max_pace => 'Max pace';

  @override
  String get activityPubDisabledOnInstance =>
      'ActivityPub is disabled on this server';

  @override
  String get enableActivityPub => 'Enable ActivityPub';

  @override
  String get manuallyApproveFollowers => 'Manually approve followers';

  @override
  String get manuallyApproveFollowersSubtitle =>
      'Require your approval for new follow requests';

  @override
  String get profileBio => 'Bio';

  @override
  String get actorIri => 'Actor IRI';

  @override
  String get publicKeyFingerprint => 'Public key fingerprint';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get republishToActivityPub => 'Republish to ActivityPub';

  @override
  String get workoutRepublished => 'Workout republished to ActivityPub';

  @override
  String get remoteContentBadge => 'Remote';

  @override
  String get openOnRemoteServer => 'Open on remote server';

  @override
  String get reject => 'Reject';

  @override
  String get followRequestRejected => 'Follow request rejected';

  @override
  String get tabRequests => 'Requests';

  @override
  String get tabFollowers => 'Followers';

  @override
  String get tabFollowing => 'Following';

  @override
  String get tabBlockedMuted => 'Blocked & Muted';

  @override
  String get removeFollower => 'Remove follower';

  @override
  String get removeFollowerConfirm => 'Remove this follower?';

  @override
  String get follow => 'Follow';

  @override
  String get followingStatus => 'Following';

  @override
  String get followPending => 'Requested';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get cancelFollowRequest => 'Cancel request';

  @override
  String get blockUser => 'Block';

  @override
  String get unblockUser => 'Unblock';

  @override
  String get muteUser => 'Mute';

  @override
  String get unmuteUser => 'Unmute';

  @override
  String get searchUsers => 'Search users';

  @override
  String get searchUsersHint => 'Search username or @user@instance';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get changeAvatar => 'Change avatar';

  @override
  String get removeAvatar => 'Remove avatar';

  @override
  String get avatarTooLarge => 'Avatar image exceeds 5 MB limit';

  @override
  String get photos => 'Photos';

  @override
  String get addPhotos => 'Add photos';

  @override
  String get deletePhoto => 'Delete photo';

  @override
  String get deletePhotoConfirm => 'Delete this photo from the workout?';

  @override
  String get photoLimitExceeded => 'Maximum 10 photos per workout';

  @override
  String get photoTooLarge => 'Image exceeds 10 MB limit';

  @override
  String get editComment => 'Edit comment';

  @override
  String get deleteComment => 'Delete comment';

  @override
  String get deleteCommentConfirm => 'Delete this comment?';

  @override
  String get tabOverview => 'Overview';

  @override
  String get tabAnalysis => 'Analysis';

  @override
  String get tabPhotos => 'Photos';

  @override
  String get tabComments => 'Comments';

  @override
  String get likedBy => 'Liked by';

  @override
  String get subcategoryLabel => 'Subcategory';

  @override
  String get tagsLabel => 'Tags';

  @override
  String get estimatedDurationLabel => 'Estimated duration';

  @override
  String get elevationProfile => 'Elevation profile';

  @override
  String get postsCount => 'Posts';

  @override
  String get followingCountLabel => 'Following';

  @override
  String get noFollowersYet => 'No followers yet';

  @override
  String get notFollowingAnyone => 'Not following anyone yet';

  @override
  String get noBlockedOrMuted => 'No blocked or muted accounts';

  @override
  String get mutedLabel => 'Muted';

  @override
  String get blockedLabel => 'Blocked';

  @override
  String get searchLabel => 'Search';

  @override
  String get loadMore => 'Load more';

  @override
  String get noRouteSegmentsFound => 'No route segments found';

  @override
  String get workoutsTab => 'Workouts';

  @override
  String get noProfileWorkoutsFound => 'No workouts found';

  @override
  String get totalsLabel => 'Totals';

  @override
  String get personalRecordsLabel => 'Personal records';

  @override
  String get memberSinceLabel => 'Member since';

  @override
  String get remoteProfileBadge => 'Remote';

  @override
  String get approvalRequiredLabel => 'Approval required';

  @override
  String get editProfileLabel => 'Edit profile';

  @override
  String get cropAvatarTitle => 'Crop profile picture';

  @override
  String get cropAvatarHint => 'Pinch to zoom and drag to adjust';

  @override
  String get cropAndUpload => 'Upload';

  @override
  String get tabPlanned => 'Planned';

  @override
  String get plannedWorkout => 'Planned workout';

  @override
  String get inTarget => 'In target';

  @override
  String get belowTarget => 'Below';

  @override
  String get aboveTarget => 'Above';

  @override
  String get showTargets => 'Targets';

  @override
  String get planned => 'Planned';

  @override
  String get actual => 'Actual';

  @override
  String get target => 'Target';

  @override
  String get actualAvg => 'Actual avg';

  @override
  String get step => 'Step';

  @override
  String get open => 'Open';

  @override
  String get skipped => 'Skipped';

  @override
  String get intensityWarmup => 'Warmup';

  @override
  String get intensityActive => 'Active';

  @override
  String get intensityRest => 'Rest';

  @override
  String get intensityRecovery => 'Recovery';

  @override
  String get intensityCooldown => 'Cooldown';

  @override
  String get intensityInterval => 'Interval';

  @override
  String get heatmap => 'Heatmap';

  @override
  String get colorMode => 'Color mode';

  @override
  String get colorModeFire => 'Fire';

  @override
  String get colorModeOcean => 'Ocean';

  @override
  String get colorModeSport => 'By sport';

  @override
  String get intensity => 'Intensity';

  @override
  String get showStartPoints => 'Show start points';

  @override
  String get includeIndoor => 'Include indoor workouts';

  @override
  String get fitToTracks => 'Fit to tracks';

  @override
  String workoutsAtThisSpot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workouts pass here',
      one: '1 workout at this spot',
    );
    return '$_temp0';
  }

  @override
  String get noTracksFound => 'No GPS tracks found for these filters';

  @override
  String get yearToDate => 'Year to date';

  @override
  String get days30 => '30 days';

  @override
  String get auto => 'Auto';

  @override
  String get activeDays => 'Active days';

  @override
  String get currentStreak => 'Current streak';

  @override
  String get longestStreak => 'Longest streak';

  @override
  String get sportBreakdown => 'Sport breakdown';

  @override
  String get activityConsistency => 'Activity consistency';

  @override
  String get weekdayDistribution => 'Weekday distribution';

  @override
  String get yearlyComparison => 'Yearly comparison';

  @override
  String get activeEquipment => 'Active equipment';

  @override
  String get measurementsTrend => 'Measurements trend';

  @override
  String get edit => 'Edit';

  @override
  String get equipmentSubtitle => 'Manage gear and default workout types';

  @override
  String get addEquipment => 'Add equipment';

  @override
  String get editEquipment => 'Edit equipment';

  @override
  String get deleteEquipment => 'Delete equipment';

  @override
  String deleteEquipmentConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get defaultForWorkoutTypes => 'Default for workout types';

  @override
  String get filterWorkoutTypes => 'Filter workout types...';

  @override
  String get clearAll => 'Clear all';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get usageStats => 'Usage statistics';

  @override
  String get lastUsed => 'Last used';

  @override
  String get noEquipmentFound => 'No equipment found';

  @override
  String get equipmentSaved => 'Equipment saved';

  @override
  String get equipmentDeleted => 'Equipment deleted';

  @override
  String purgeMetricsAndFileOnSave(String metrics) {
    return 'Permanently purge $metrics and original file on save';
  }

  @override
  String get purgeFileOnSave => 'Permanently purge original file on save';

  @override
  String purgeMetricsOnSave(String metrics) {
    return 'Permanently purge $metrics data on save';
  }

  @override
  String get mapColorSolid => 'Route';

  @override
  String get mapColorGrade => 'Grade';

  @override
  String get mapOverlays => 'Map overlays';

  @override
  String get mapShowSplits => 'Distance splits';

  @override
  String get mapShowArrows => 'Direction arrows';

  @override
  String get map3DPitch => '3D view';

  @override
  String get mapShowProfile => 'Profile scrubber';
}
