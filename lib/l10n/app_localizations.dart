import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en')
  ];

  /// No description provided for @url.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get url;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get apiKey;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @loginWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Email & Password'**
  String get loginWithEmail;

  /// No description provided for @loginWithApiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get loginWithApiKey;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInWithServerHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your self-hosted Aepyornis server'**
  String get signInWithServerHint;

  /// No description provided for @recentServers.
  ///
  /// In en, this message translates to:
  /// **'Recent servers'**
  String get recentServers;

  /// No description provided for @serverUrlRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter server URL'**
  String get serverUrlRequired;

  /// No description provided for @serverUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid server URL'**
  String get serverUrlInvalid;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @trainings.
  ///
  /// In en, this message translates to:
  /// **'Trainings'**
  String get trainings;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recording;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @loginError.
  ///
  /// In en, this message translates to:
  /// **'Could not login'**
  String get loginError;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @total_duration.
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get total_duration;

  /// No description provided for @time_paused.
  ///
  /// In en, this message translates to:
  /// **'Time paused'**
  String get time_paused;

  /// No description provided for @total_distance.
  ///
  /// In en, this message translates to:
  /// **'Total distance'**
  String get total_distance;

  /// No description provided for @average_speed.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get average_speed;

  /// No description provided for @average_speed_no_pause.
  ///
  /// In en, this message translates to:
  /// **'Average speed (no pause)'**
  String get average_speed_no_pause;

  /// No description provided for @average_tempo.
  ///
  /// In en, this message translates to:
  /// **'Average tempo'**
  String get average_tempo;

  /// No description provided for @average_tempo_no_pause.
  ///
  /// In en, this message translates to:
  /// **'Average tempo (no pause)'**
  String get average_tempo_no_pause;

  /// No description provided for @max_speed.
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get max_speed;

  /// No description provided for @min_elevation.
  ///
  /// In en, this message translates to:
  /// **'Min elevation'**
  String get min_elevation;

  /// No description provided for @max_elevation.
  ///
  /// In en, this message translates to:
  /// **'Max elevation'**
  String get max_elevation;

  /// No description provided for @total_up.
  ///
  /// In en, this message translates to:
  /// **'Total up'**
  String get total_up;

  /// No description provided for @total_down.
  ///
  /// In en, this message translates to:
  /// **'Total down'**
  String get total_down;

  /// No description provided for @est_calories_burned.
  ///
  /// In en, this message translates to:
  /// **'Est. calories burned'**
  String get est_calories_burned;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// No description provided for @extra_metrics.
  ///
  /// In en, this message translates to:
  /// **'Extra metrics'**
  String get extra_metrics;

  /// No description provided for @total_repetitions.
  ///
  /// In en, this message translates to:
  /// **'Total repetitions'**
  String get total_repetitions;

  /// No description provided for @total_weight.
  ///
  /// In en, this message translates to:
  /// **'Total weight'**
  String get total_weight;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @connectHealth.
  ///
  /// In en, this message translates to:
  /// **'Connect Health'**
  String get connectHealth;

  /// No description provided for @connectHealthSuccess.
  ///
  /// In en, this message translates to:
  /// **'Health access granted'**
  String get connectHealthSuccess;

  /// No description provided for @connectHealthFailure.
  ///
  /// In en, this message translates to:
  /// **'Health permission denied'**
  String get connectHealthFailure;

  /// No description provided for @healthConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get healthConnected;

  /// No description provided for @disconnectHealth.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectHealth;

  /// No description provided for @syncHealthDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days to sync'**
  String get syncHealthDaysLabel;

  /// No description provided for @syncHealthDescription.
  ///
  /// In en, this message translates to:
  /// **'Number of recent days to import from health store.'**
  String get syncHealthDescription;

  /// No description provided for @syncHealthButton.
  ///
  /// In en, this message translates to:
  /// **'Sync measurements'**
  String get syncHealthButton;

  /// No description provided for @syncHealthSuccess.
  ///
  /// In en, this message translates to:
  /// **'Synced {count} day(s) from health store'**
  String syncHealthSuccess(int count);

  /// No description provided for @syncHealthFailure.
  ///
  /// In en, this message translates to:
  /// **'Health sync failed'**
  String get syncHealthFailure;

  /// No description provided for @syncHealthInvalidDays.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one day'**
  String get syncHealthInvalidDays;

  /// No description provided for @healthConnect.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthConnect;

  /// No description provided for @healthKit.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get healthKit;

  /// No description provided for @healthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure step tracking and body measurements sync'**
  String get healthConnectSubtitle;

  /// No description provided for @garminConnect.
  ///
  /// In en, this message translates to:
  /// **'Garmin Connect'**
  String get garminConnect;

  /// No description provided for @garminConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync measurements and workouts using a Personal API Key'**
  String get garminConnectSubtitle;

  /// No description provided for @garminStatusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected to Garmin Connect'**
  String get garminStatusConnected;

  /// No description provided for @garminStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get garminStatusDisconnected;

  /// No description provided for @garminApiKeyDescription.
  ///
  /// In en, this message translates to:
  /// **'Generate a Personal API Key in your Garmin Connect account settings and paste it below.'**
  String get garminApiKeyDescription;

  /// No description provided for @garminApiKey.
  ///
  /// In en, this message translates to:
  /// **'Personal API Key'**
  String get garminApiKey;

  /// No description provided for @garminApiKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Garmin Personal API Key'**
  String get garminApiKeyRequired;

  /// No description provided for @garminConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get garminConnectButton;

  /// No description provided for @garminDisconnectButton.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get garminDisconnectButton;

  /// No description provided for @garminConnectSuccess.
  ///
  /// In en, this message translates to:
  /// **'Connected to Garmin Connect'**
  String get garminConnectSuccess;

  /// No description provided for @garminConnectFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to Garmin Connect'**
  String get garminConnectFailure;

  /// No description provided for @garminDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected from Garmin Connect'**
  String get garminDisconnected;

  /// No description provided for @garminWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Garmin Workouts'**
  String get garminWorkouts;

  /// No description provided for @garminWorkoutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse and import activities from Garmin Connect'**
  String get garminWorkoutsSubtitle;

  /// No description provided for @garminNoUnsyncedWorkouts.
  ///
  /// In en, this message translates to:
  /// **'No unsynced Garmin workouts found'**
  String get garminNoUnsyncedWorkouts;

  /// No description provided for @garminLoadMoreWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Load older workouts'**
  String get garminLoadMoreWorkouts;

  /// No description provided for @garminLoadMoreShort.
  ///
  /// In en, this message translates to:
  /// **'Load older'**
  String get garminLoadMoreShort;

  /// No description provided for @garminSearchWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Search workouts'**
  String get garminSearchWorkouts;

  /// No description provided for @garminFilterAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get garminFilterAllTypes;

  /// No description provided for @garminFilterActivityType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get garminFilterActivityType;

  /// No description provided for @garminFilterDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get garminFilterDateRange;

  /// No description provided for @garminFilterShowSynced.
  ///
  /// In en, this message translates to:
  /// **'Show synced'**
  String get garminFilterShowSynced;

  /// No description provided for @garminClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get garminClearFilters;

  /// No description provided for @workoutAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This workout already exists'**
  String get workoutAlreadyExists;

  /// No description provided for @syncAll.
  ///
  /// In en, this message translates to:
  /// **'Sync All'**
  String get syncAll;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @hammerhead.
  ///
  /// In en, this message translates to:
  /// **'Hammerhead'**
  String get hammerhead;

  /// No description provided for @hammerheadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync completed rides from Hammerhead'**
  String get hammerheadSubtitle;

  /// No description provided for @hammerheadDescription.
  ///
  /// In en, this message translates to:
  /// **'Sync completed activities from Hammerhead and automatically create workouts on your server.'**
  String get hammerheadDescription;

  /// No description provided for @hammerheadConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected to Hammerhead'**
  String get hammerheadConnected;

  /// No description provided for @hammerheadNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get hammerheadNotConnected;

  /// No description provided for @hammerheadConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect Hammerhead'**
  String get hammerheadConnectButton;

  /// No description provided for @hammerheadDisconnectButton.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get hammerheadDisconnectButton;

  /// No description provided for @hammerheadDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Hammerhead from your account?'**
  String get hammerheadDisconnectConfirm;

  /// No description provided for @hammerheadConnectSuccess.
  ///
  /// In en, this message translates to:
  /// **'Hammerhead connected'**
  String get hammerheadConnectSuccess;

  /// No description provided for @hammerheadConnectFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect Hammerhead'**
  String get hammerheadConnectFailure;

  /// No description provided for @hammerheadDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Hammerhead disconnected'**
  String get hammerheadDisconnected;

  /// No description provided for @hammerheadDisconnectFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to disconnect Hammerhead'**
  String get hammerheadDisconnectFailure;

  /// No description provided for @hammerheadNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Hammerhead OAuth is not configured on this server.'**
  String get hammerheadNotConfigured;

  /// No description provided for @hammerheadUserIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Hammerhead User ID: {userId}'**
  String hammerheadUserIdLabel(String userId);

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Workout Tracker'**
  String get aboutTitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0+1'**
  String get aboutSubtitle;

  /// No description provided for @sectionIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get sectionIntegrations;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @healthWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Health Workouts'**
  String get healthWorkouts;

  /// No description provided for @healthWorkoutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'List and upload exercise sessions from health store'**
  String get healthWorkoutsSubtitle;

  /// No description provided for @syncAllWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Sync All Unsynced'**
  String get syncAllWorkouts;

  /// No description provided for @workoutSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get workoutSynced;

  /// No description provided for @syncWorkout.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get syncWorkout;

  /// No description provided for @syncingWorkout.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncingWorkout;

  /// No description provided for @noWorkoutsFound.
  ///
  /// In en, this message translates to:
  /// **'No exercise sessions found in health store'**
  String get noWorkoutsFound;

  /// No description provided for @hasGpsRoute.
  ///
  /// In en, this message translates to:
  /// **'GPS Route'**
  String get hasGpsRoute;

  /// No description provided for @workoutDetail.
  ///
  /// In en, this message translates to:
  /// **'Workout Detail'**
  String get workoutDetail;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @global.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get global;

  /// No description provided for @failedToLoadFeed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load feed'**
  String get failedToLoadFeed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @noActivitiesFound.
  ///
  /// In en, this message translates to:
  /// **'No activities found'**
  String get noActivitiesFound;

  /// No description provided for @emptyFeedFollowing.
  ///
  /// In en, this message translates to:
  /// **'Follow users to see their activities here.'**
  String get emptyFeedFollowing;

  /// No description provided for @emptyFeedGlobal.
  ///
  /// In en, this message translates to:
  /// **'No global activities yet.'**
  String get emptyFeedGlobal;

  /// No description provided for @athlete.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get athlete;

  /// No description provided for @likesAndComments.
  ///
  /// In en, this message translates to:
  /// **'{likesCount} likes • {repliesCount} comments'**
  String likesAndComments(int likesCount, int repliesCount);

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first to comment!'**
  String get noCommentsYet;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get addComment;

  /// No description provided for @like.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @metricsAndDetails.
  ///
  /// In en, this message translates to:
  /// **'Metrics & Details'**
  String get metricsAndDetails;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @avgHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Avg Heart Rate'**
  String get avgHeartRate;

  /// No description provided for @maxHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Max Heart Rate'**
  String get maxHeartRate;

  /// No description provided for @avgCadence.
  ///
  /// In en, this message translates to:
  /// **'Avg Cadence'**
  String get avgCadence;

  /// No description provided for @maxCadence.
  ///
  /// In en, this message translates to:
  /// **'Max Cadence'**
  String get maxCadence;

  /// No description provided for @avgPower.
  ///
  /// In en, this message translates to:
  /// **'Avg Power'**
  String get avgPower;

  /// No description provided for @maxPower.
  ///
  /// In en, this message translates to:
  /// **'Max Power'**
  String get maxPower;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @elevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get elevation;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get heartRate;

  /// No description provided for @cadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence'**
  String get cadence;

  /// No description provided for @power.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get power;

  /// No description provided for @timeMin.
  ///
  /// In en, this message translates to:
  /// **'Time (min)'**
  String get timeMin;

  /// No description provided for @distKm.
  ///
  /// In en, this message translates to:
  /// **'Dist (km)'**
  String get distKm;

  /// No description provided for @noDataForMetric.
  ///
  /// In en, this message translates to:
  /// **'No data for {metricName}'**
  String noDataForMetric(String metricName);

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @since.
  ///
  /// In en, this message translates to:
  /// **'Since'**
  String get since;

  /// No description provided for @per.
  ///
  /// In en, this message translates to:
  /// **'Per'**
  String get per;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @days7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get days7;

  /// No description provided for @month1.
  ///
  /// In en, this message translates to:
  /// **'1 month'**
  String get month1;

  /// No description provided for @months3.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get months3;

  /// No description provided for @months6.
  ///
  /// In en, this message translates to:
  /// **'6 months'**
  String get months6;

  /// No description provided for @year1.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get year1;

  /// No description provided for @years2.
  ///
  /// In en, this message translates to:
  /// **'2 years'**
  String get years2;

  /// No description provided for @years5.
  ///
  /// In en, this message translates to:
  /// **'5 years'**
  String get years5;

  /// No description provided for @years10.
  ///
  /// In en, this message translates to:
  /// **'10 years'**
  String get years10;

  /// No description provided for @forever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get forever;

  /// No description provided for @noStatisticsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No statistics available'**
  String get noStatisticsAvailable;

  /// No description provided for @noRecordsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No records available'**
  String get noRecordsAvailable;

  /// No description provided for @workoutsCount.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsCount;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'Distance (km)'**
  String get distanceKm;

  /// No description provided for @addWorkout.
  ///
  /// In en, this message translates to:
  /// **'Add a workout'**
  String get addWorkout;

  /// No description provided for @createWorkout.
  ///
  /// In en, this message translates to:
  /// **'Create Workout'**
  String get createWorkout;

  /// No description provided for @useAFile.
  ///
  /// In en, this message translates to:
  /// **'Use a file'**
  String get useAFile;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @selectFile.
  ///
  /// In en, this message translates to:
  /// **'Select file(s)'**
  String get selectFile;

  /// No description provided for @autoDetect.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect'**
  String get autoDetect;

  /// No description provided for @pleaseSelectFile.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one file'**
  String get pleaseSelectFile;

  /// No description provided for @workoutCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Workout created successfully'**
  String get workoutCreatedSuccessfully;

  /// No description provided for @workoutsCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Successfully created workout(s)'**
  String get workoutsCreatedSuccessfully;

  /// No description provided for @workoutType.
  ///
  /// In en, this message translates to:
  /// **'Workout type'**
  String get workoutType;

  /// No description provided for @selectWorkoutType.
  ///
  /// In en, this message translates to:
  /// **'Select...'**
  String get selectWorkoutType;

  /// No description provided for @customType.
  ///
  /// In en, this message translates to:
  /// **'Custom type'**
  String get customType;

  /// No description provided for @visibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get durationHours;

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get durationMinutes;

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get durationSeconds;

  /// No description provided for @repetitions.
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get repetitions;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @workoutTypeGeneric.
  ///
  /// In en, this message translates to:
  /// **'Generic Activity'**
  String get workoutTypeGeneric;

  /// No description provided for @workoutTypeRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get workoutTypeRunning;

  /// No description provided for @workoutTypeCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get workoutTypeCycling;

  /// No description provided for @workoutTypeTransition.
  ///
  /// In en, this message translates to:
  /// **'Multisport Transition'**
  String get workoutTypeTransition;

  /// No description provided for @workoutTypeFitnessEquipment.
  ///
  /// In en, this message translates to:
  /// **'Fitness Equipment'**
  String get workoutTypeFitnessEquipment;

  /// No description provided for @workoutTypeSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get workoutTypeSwimming;

  /// No description provided for @workoutTypeBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get workoutTypeBasketball;

  /// No description provided for @workoutTypeSoccer.
  ///
  /// In en, this message translates to:
  /// **'Soccer'**
  String get workoutTypeSoccer;

  /// No description provided for @workoutTypeTennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get workoutTypeTennis;

  /// No description provided for @workoutTypeAmericanFootball.
  ///
  /// In en, this message translates to:
  /// **'American Football'**
  String get workoutTypeAmericanFootball;

  /// No description provided for @workoutTypeTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get workoutTypeTraining;

  /// No description provided for @workoutTypeWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get workoutTypeWalking;

  /// No description provided for @workoutTypeCrossCountrySkiing.
  ///
  /// In en, this message translates to:
  /// **'Cross Country Skiing'**
  String get workoutTypeCrossCountrySkiing;

  /// No description provided for @workoutTypeAlpineSkiing.
  ///
  /// In en, this message translates to:
  /// **'Alpine Skiing'**
  String get workoutTypeAlpineSkiing;

  /// No description provided for @workoutTypeSnowboarding.
  ///
  /// In en, this message translates to:
  /// **'Snowboarding'**
  String get workoutTypeSnowboarding;

  /// No description provided for @workoutTypeRowing.
  ///
  /// In en, this message translates to:
  /// **'Rowing'**
  String get workoutTypeRowing;

  /// No description provided for @workoutTypeMountaineering.
  ///
  /// In en, this message translates to:
  /// **'Mountaineering'**
  String get workoutTypeMountaineering;

  /// No description provided for @workoutTypeHiking.
  ///
  /// In en, this message translates to:
  /// **'Hiking'**
  String get workoutTypeHiking;

  /// No description provided for @workoutTypeMultisport.
  ///
  /// In en, this message translates to:
  /// **'Multisport'**
  String get workoutTypeMultisport;

  /// No description provided for @workoutTypePaddling.
  ///
  /// In en, this message translates to:
  /// **'Paddling'**
  String get workoutTypePaddling;

  /// No description provided for @workoutTypeFlying.
  ///
  /// In en, this message translates to:
  /// **'Flying'**
  String get workoutTypeFlying;

  /// No description provided for @workoutTypeEBiking.
  ///
  /// In en, this message translates to:
  /// **'E-Biking'**
  String get workoutTypeEBiking;

  /// No description provided for @workoutTypeMotorcycling.
  ///
  /// In en, this message translates to:
  /// **'Motorcycling'**
  String get workoutTypeMotorcycling;

  /// No description provided for @workoutTypeBoating.
  ///
  /// In en, this message translates to:
  /// **'Boating'**
  String get workoutTypeBoating;

  /// No description provided for @workoutTypeDriving.
  ///
  /// In en, this message translates to:
  /// **'Driving'**
  String get workoutTypeDriving;

  /// No description provided for @workoutTypeGolf.
  ///
  /// In en, this message translates to:
  /// **'Golf'**
  String get workoutTypeGolf;

  /// No description provided for @workoutTypeHangGliding.
  ///
  /// In en, this message translates to:
  /// **'Hang Gliding'**
  String get workoutTypeHangGliding;

  /// No description provided for @workoutTypeHorsebackRiding.
  ///
  /// In en, this message translates to:
  /// **'Horseback Riding'**
  String get workoutTypeHorsebackRiding;

  /// No description provided for @workoutTypeHunting.
  ///
  /// In en, this message translates to:
  /// **'Hunting'**
  String get workoutTypeHunting;

  /// No description provided for @workoutTypeFishing.
  ///
  /// In en, this message translates to:
  /// **'Fishing'**
  String get workoutTypeFishing;

  /// No description provided for @workoutTypeInlineSkating.
  ///
  /// In en, this message translates to:
  /// **'Inline Skating'**
  String get workoutTypeInlineSkating;

  /// No description provided for @workoutTypeRockClimbing.
  ///
  /// In en, this message translates to:
  /// **'Rock Climbing'**
  String get workoutTypeRockClimbing;

  /// No description provided for @workoutTypeSailing.
  ///
  /// In en, this message translates to:
  /// **'Sailing'**
  String get workoutTypeSailing;

  /// No description provided for @workoutTypeIceSkating.
  ///
  /// In en, this message translates to:
  /// **'Ice Skating'**
  String get workoutTypeIceSkating;

  /// No description provided for @workoutTypeSkyDiving.
  ///
  /// In en, this message translates to:
  /// **'Sky Diving'**
  String get workoutTypeSkyDiving;

  /// No description provided for @workoutTypeSnowshoeing.
  ///
  /// In en, this message translates to:
  /// **'Snowshoeing'**
  String get workoutTypeSnowshoeing;

  /// No description provided for @workoutTypeSnowmobiling.
  ///
  /// In en, this message translates to:
  /// **'Snowmobiling'**
  String get workoutTypeSnowmobiling;

  /// No description provided for @workoutTypeStandUpPaddleboarding.
  ///
  /// In en, this message translates to:
  /// **'Stand Up Paddleboarding'**
  String get workoutTypeStandUpPaddleboarding;

  /// No description provided for @workoutTypeSurfing.
  ///
  /// In en, this message translates to:
  /// **'Surfing'**
  String get workoutTypeSurfing;

  /// No description provided for @workoutTypeWakeboarding.
  ///
  /// In en, this message translates to:
  /// **'Wakeboarding'**
  String get workoutTypeWakeboarding;

  /// No description provided for @workoutTypeWaterSkiing.
  ///
  /// In en, this message translates to:
  /// **'Water Skiing'**
  String get workoutTypeWaterSkiing;

  /// No description provided for @workoutTypeKayaking.
  ///
  /// In en, this message translates to:
  /// **'Kayaking'**
  String get workoutTypeKayaking;

  /// No description provided for @workoutTypeRafting.
  ///
  /// In en, this message translates to:
  /// **'Rafting'**
  String get workoutTypeRafting;

  /// No description provided for @workoutTypeWindsurfing.
  ///
  /// In en, this message translates to:
  /// **'Windsurfing'**
  String get workoutTypeWindsurfing;

  /// No description provided for @workoutTypeKitesurfing.
  ///
  /// In en, this message translates to:
  /// **'Kitesurfing'**
  String get workoutTypeKitesurfing;

  /// No description provided for @workoutTypeTactical.
  ///
  /// In en, this message translates to:
  /// **'Tactical'**
  String get workoutTypeTactical;

  /// No description provided for @workoutTypeJumpmaster.
  ///
  /// In en, this message translates to:
  /// **'Jumpmaster'**
  String get workoutTypeJumpmaster;

  /// No description provided for @workoutTypeBoxing.
  ///
  /// In en, this message translates to:
  /// **'Boxing'**
  String get workoutTypeBoxing;

  /// No description provided for @workoutTypeFloorClimbing.
  ///
  /// In en, this message translates to:
  /// **'Floor Climbing'**
  String get workoutTypeFloorClimbing;

  /// No description provided for @workoutTypeBaseball.
  ///
  /// In en, this message translates to:
  /// **'Baseball'**
  String get workoutTypeBaseball;

  /// No description provided for @workoutTypeDiving.
  ///
  /// In en, this message translates to:
  /// **'Diving'**
  String get workoutTypeDiving;

  /// No description provided for @workoutTypeShooting.
  ///
  /// In en, this message translates to:
  /// **'Sport Shooting'**
  String get workoutTypeShooting;

  /// No description provided for @workoutTypeWinterSport.
  ///
  /// In en, this message translates to:
  /// **'Winter Sport'**
  String get workoutTypeWinterSport;

  /// No description provided for @workoutTypeGrinding.
  ///
  /// In en, this message translates to:
  /// **'Grinding'**
  String get workoutTypeGrinding;

  /// No description provided for @workoutTypeHiit.
  ///
  /// In en, this message translates to:
  /// **'HIIT'**
  String get workoutTypeHiit;

  /// No description provided for @workoutTypeVideoGaming.
  ///
  /// In en, this message translates to:
  /// **'Video Gaming'**
  String get workoutTypeVideoGaming;

  /// No description provided for @workoutTypeRacket.
  ///
  /// In en, this message translates to:
  /// **'Racket Sport'**
  String get workoutTypeRacket;

  /// No description provided for @workoutTypeWheelchairPushWalk.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair Push Walk'**
  String get workoutTypeWheelchairPushWalk;

  /// No description provided for @workoutTypeWheelchairPushRun.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair Push Run'**
  String get workoutTypeWheelchairPushRun;

  /// No description provided for @workoutTypeMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get workoutTypeMeditation;

  /// No description provided for @workoutTypeParaSport.
  ///
  /// In en, this message translates to:
  /// **'Para Sport'**
  String get workoutTypeParaSport;

  /// No description provided for @workoutTypeDiscGolf.
  ///
  /// In en, this message translates to:
  /// **'Disc Golf'**
  String get workoutTypeDiscGolf;

  /// No description provided for @workoutTypeTeamSport.
  ///
  /// In en, this message translates to:
  /// **'Team Sport'**
  String get workoutTypeTeamSport;

  /// No description provided for @workoutTypeCricket.
  ///
  /// In en, this message translates to:
  /// **'Cricket'**
  String get workoutTypeCricket;

  /// No description provided for @workoutTypeRugby.
  ///
  /// In en, this message translates to:
  /// **'Rugby'**
  String get workoutTypeRugby;

  /// No description provided for @workoutTypeHockey.
  ///
  /// In en, this message translates to:
  /// **'Hockey'**
  String get workoutTypeHockey;

  /// No description provided for @workoutTypeLacrosse.
  ///
  /// In en, this message translates to:
  /// **'Lacrosse'**
  String get workoutTypeLacrosse;

  /// No description provided for @workoutTypeVolleyball.
  ///
  /// In en, this message translates to:
  /// **'Volleyball'**
  String get workoutTypeVolleyball;

  /// No description provided for @workoutTypeWaterTubing.
  ///
  /// In en, this message translates to:
  /// **'Water Tubing'**
  String get workoutTypeWaterTubing;

  /// No description provided for @workoutTypeWakesurfing.
  ///
  /// In en, this message translates to:
  /// **'Wakesurfing'**
  String get workoutTypeWakesurfing;

  /// No description provided for @workoutTypeWaterSport.
  ///
  /// In en, this message translates to:
  /// **'Water Sport'**
  String get workoutTypeWaterSport;

  /// No description provided for @workoutTypeArchery.
  ///
  /// In en, this message translates to:
  /// **'Archery'**
  String get workoutTypeArchery;

  /// No description provided for @workoutTypeMixedMartialArts.
  ///
  /// In en, this message translates to:
  /// **'Mixed Martial Arts'**
  String get workoutTypeMixedMartialArts;

  /// No description provided for @workoutTypeMotorSports.
  ///
  /// In en, this message translates to:
  /// **'Motor Sports'**
  String get workoutTypeMotorSports;

  /// No description provided for @workoutTypeSnorkeling.
  ///
  /// In en, this message translates to:
  /// **'Snorkeling'**
  String get workoutTypeSnorkeling;

  /// No description provided for @workoutTypeDance.
  ///
  /// In en, this message translates to:
  /// **'Dance'**
  String get workoutTypeDance;

  /// No description provided for @workoutTypeJumpRope.
  ///
  /// In en, this message translates to:
  /// **'Jump Rope'**
  String get workoutTypeJumpRope;

  /// No description provided for @workoutTypeMobility.
  ///
  /// In en, this message translates to:
  /// **'Mobility'**
  String get workoutTypeMobility;

  /// No description provided for @workoutTypeGeocaching.
  ///
  /// In en, this message translates to:
  /// **'Geocaching'**
  String get workoutTypeGeocaching;

  /// No description provided for @workoutTypeCanoeing.
  ///
  /// In en, this message translates to:
  /// **'Canoeing'**
  String get workoutTypeCanoeing;

  /// No description provided for @workoutTypeIndoorHandCycling.
  ///
  /// In en, this message translates to:
  /// **'Indoor Hand Cycling'**
  String get workoutTypeIndoorHandCycling;

  /// No description provided for @workoutTypeOverland.
  ///
  /// In en, this message translates to:
  /// **'Overland'**
  String get workoutTypeOverland;

  /// No description provided for @workoutTypeTrollingMotor.
  ///
  /// In en, this message translates to:
  /// **'Trolling Motor'**
  String get workoutTypeTrollingMotor;

  /// No description provided for @workoutTypeObstacle.
  ///
  /// In en, this message translates to:
  /// **'Obstacle Course'**
  String get workoutTypeObstacle;

  /// No description provided for @workoutTypeVirtualActivity.
  ///
  /// In en, this message translates to:
  /// **'Virtual Activity'**
  String get workoutTypeVirtualActivity;

  /// No description provided for @workoutTypeExpedition.
  ///
  /// In en, this message translates to:
  /// **'Expedition'**
  String get workoutTypeExpedition;

  /// No description provided for @workoutTypeUltra.
  ///
  /// In en, this message translates to:
  /// **'Ultramarathon'**
  String get workoutTypeUltra;

  /// No description provided for @workoutTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All Sports'**
  String get workoutTypeAll;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noNotificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up!'**
  String get noNotificationsDescription;

  /// No description provided for @autoSyncMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync measurements'**
  String get autoSyncMeasurements;

  /// No description provided for @autoSyncMeasurementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically sync daily measurements in the background'**
  String get autoSyncMeasurementsSubtitle;

  /// No description provided for @healthBackgroundPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Background health read permission was denied'**
  String get healthBackgroundPermissionDenied;

  /// No description provided for @newWorkoutsAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new workout available} other{{count} new workouts available}}'**
  String newWorkoutsAvailable(int count);

  /// No description provided for @viewAndSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get viewAndSync;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// No description provided for @availableWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Available Workouts'**
  String get availableWorkouts;

  /// No description provided for @garminOpenApiTokenPage.
  ///
  /// In en, this message translates to:
  /// **'Open Garmin API Token Settings'**
  String get garminOpenApiTokenPage;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile & Preferences'**
  String get profileSettings;

  /// No description provided for @profileSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance, units & personal info'**
  String get profileSettingsSubtitle;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get personalInfo;

  /// No description provided for @personalInfoAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Personal Info & Privacy'**
  String get personalInfoAndPrivacy;

  /// No description provided for @privacySettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacySettings;

  /// No description provided for @privacySettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Default visibility, metric storage & ActivityPub'**
  String get privacySettingsSubtitle;

  /// No description provided for @activityPub.
  ///
  /// In en, this message translates to:
  /// **'ActivityPub'**
  String get activityPub;

  /// No description provided for @activityPubCannotDisable.
  ///
  /// In en, this message translates to:
  /// **'It cannot be disabled afterwards.'**
  String get activityPubCannotDisable;

  /// No description provided for @activityPubEnabledMessage.
  ///
  /// In en, this message translates to:
  /// **'ActivityPub is enabled for this account'**
  String get activityPubEnabledMessage;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @followersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage pending follow requests'**
  String get followersSubtitle;

  /// No description provided for @openFollowRequests.
  ///
  /// In en, this message translates to:
  /// **'Open follow requests'**
  String get openFollowRequests;

  /// No description provided for @noPendingFollowRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending follow requests'**
  String get noPendingFollowRequests;

  /// No description provided for @enableActivityPubHint.
  ///
  /// In en, this message translates to:
  /// **'Enable ActivityPub in Privacy settings to receive follow requests.'**
  String get enableActivityPubHint;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @followRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Follow request accepted'**
  String get followRequestAccepted;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @birthdate.
  ///
  /// In en, this message translates to:
  /// **'Birthdate'**
  String get birthdate;

  /// No description provided for @birthdateHelper.
  ///
  /// In en, this message translates to:
  /// **'Used to estimate maximum heart rate'**
  String get birthdateHelper;

  /// No description provided for @defaultWorkoutVisibility.
  ///
  /// In en, this message translates to:
  /// **'Default workout visibility'**
  String get defaultWorkoutVisibility;

  /// No description provided for @visibilityPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get visibilityPrivate;

  /// No description provided for @visibilityFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get visibilityFollowers;

  /// No description provided for @visibilityPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get visibilityPublic;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettings;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @defaultMapStyle.
  ///
  /// In en, this message translates to:
  /// **'Default map style'**
  String get defaultMapStyle;

  /// No description provided for @mapStyleDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get mapStyleDefault;

  /// No description provided for @totalsToShow.
  ///
  /// In en, this message translates to:
  /// **'Totals to show on dashboard'**
  String get totalsToShow;

  /// No description provided for @timezoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get timezoneLabel;

  /// No description provided for @preferFullDate.
  ///
  /// In en, this message translates to:
  /// **'Prefer full date'**
  String get preferFullDate;

  /// No description provided for @preferredUnits.
  ///
  /// In en, this message translates to:
  /// **'Preferred Units'**
  String get preferredUnits;

  /// No description provided for @speedUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedUnitLabel;

  /// No description provided for @distanceUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distanceUnitLabel;

  /// No description provided for @elevationUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get elevationUnitLabel;

  /// No description provided for @weightUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightUnitLabel;

  /// No description provided for @heightUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get heightUnitLabel;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveProfile;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile'**
  String get profileUpdateFailed;

  /// No description provided for @metricStorageAndVisibility.
  ///
  /// In en, this message translates to:
  /// **'Metric Storage & Visibility'**
  String get metricStorageAndVisibility;

  /// No description provided for @storeOriginalFiles.
  ///
  /// In en, this message translates to:
  /// **'Store original uploaded workout files'**
  String get storeOriginalFiles;

  /// No description provided for @originalFileStorageWarning.
  ///
  /// In en, this message translates to:
  /// **'Original file storage is enabled while one or more metrics are disabled. The raw uploaded file still contains all original sensor streams.'**
  String get originalFileStorageWarning;

  /// No description provided for @metricHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get metricHeartRate;

  /// No description provided for @metricCadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence'**
  String get metricCadence;

  /// No description provided for @metricPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get metricPower;

  /// No description provided for @metricTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get metricTemperature;

  /// No description provided for @metricRespirationRate.
  ///
  /// In en, this message translates to:
  /// **'Respiration rate'**
  String get metricRespirationRate;

  /// No description provided for @applyVisibilityToExisting.
  ///
  /// In en, this message translates to:
  /// **'Apply visibility to existing workouts'**
  String get applyVisibilityToExisting;

  /// No description provided for @applyAndPurgeExisting.
  ///
  /// In en, this message translates to:
  /// **'Apply & purge disabled data from existing workouts'**
  String get applyAndPurgeExisting;

  /// No description provided for @applyAndPurgeMetricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Purge disabled metric data?'**
  String get applyAndPurgeMetricsTitle;

  /// No description provided for @applyAndPurgeMetricsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove disabled metrics and original files (if disabled) from your existing workouts. Continue?'**
  String get applyAndPurgeMetricsConfirm;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @updatedExistingWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Updated {count} existing workout(s)'**
  String updatedExistingWorkouts(int count);

  /// No description provided for @actionsSettings.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actionsSettings;

  /// No description provided for @actionsSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Apply metric visibility to existing workouts'**
  String get actionsSettingsSubtitle;

  /// No description provided for @refreshAllWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Refresh all your workouts'**
  String get refreshAllWorkouts;

  /// No description provided for @refreshAllWorkoutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This will recalculate statistics for all your workouts'**
  String get refreshAllWorkoutsSubtitle;

  /// No description provided for @refreshAllWorkoutsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to refresh all your workouts? This may take several minutes.'**
  String get refreshAllWorkoutsConfirm;

  /// No description provided for @workoutsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Workouts refreshed'**
  String get workoutsRefreshed;

  /// No description provided for @measurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get measurements;

  /// No description provided for @measurementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weight, height, steps, FTP & heart rate'**
  String get measurementsSubtitle;

  /// No description provided for @addMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Add measurement'**
  String get addMeasurement;

  /// No description provided for @editMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Edit measurement'**
  String get editMeasurement;

  /// No description provided for @deleteMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Delete measurement'**
  String get deleteMeasurement;

  /// No description provided for @deleteMeasurementConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this measurement?'**
  String get deleteMeasurementConfirm;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @stepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get stepsLabel;

  /// No description provided for @ftpLabel.
  ///
  /// In en, this message translates to:
  /// **'FTP'**
  String get ftpLabel;

  /// No description provided for @restingHrLabel.
  ///
  /// In en, this message translates to:
  /// **'Resting HR'**
  String get restingHrLabel;

  /// No description provided for @maxHrLabel.
  ///
  /// In en, this message translates to:
  /// **'Max HR'**
  String get maxHrLabel;

  /// No description provided for @noMeasurementsFound.
  ///
  /// In en, this message translates to:
  /// **'No measurements found'**
  String get noMeasurementsFound;

  /// No description provided for @measurementSaved.
  ///
  /// In en, this message translates to:
  /// **'Measurement saved'**
  String get measurementSaved;

  /// No description provided for @measurementDeleted.
  ///
  /// In en, this message translates to:
  /// **'Measurement deleted'**
  String get measurementDeleted;

  /// No description provided for @routeSegments.
  ///
  /// In en, this message translates to:
  /// **'Segments'**
  String get routeSegments;

  /// No description provided for @segmentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} segments'**
  String segmentsCount(int count);

  /// No description provided for @zoomInForRouteLines.
  ///
  /// In en, this message translates to:
  /// **'Zoom in to see route lines'**
  String get zoomInForRouteLines;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @filterSegments.
  ///
  /// In en, this message translates to:
  /// **'Filter segments'**
  String get filterSegments;

  /// No description provided for @searchSegments.
  ///
  /// In en, this message translates to:
  /// **'Search by name or location'**
  String get searchSegments;

  /// No description provided for @difficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyLabel;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get difficultyModerate;

  /// No description provided for @difficultyDifficult.
  ///
  /// In en, this message translates to:
  /// **'Difficult'**
  String get difficultyDifficult;

  /// No description provided for @mySegments.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get mySegments;

  /// No description provided for @bidirectional.
  ///
  /// In en, this message translates to:
  /// **'Bidirectional'**
  String get bidirectional;

  /// No description provided for @circular.
  ///
  /// In en, this message translates to:
  /// **'Circular'**
  String get circular;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearFilters;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFilters;

  /// No description provided for @downloadGpx.
  ///
  /// In en, this message translates to:
  /// **'Download GPX'**
  String get downloadGpx;

  /// No description provided for @editSegment.
  ///
  /// In en, this message translates to:
  /// **'Edit segment'**
  String get editSegment;

  /// No description provided for @findMatches.
  ///
  /// In en, this message translates to:
  /// **'Find matches'**
  String get findMatches;

  /// No description provided for @deleteSegment.
  ///
  /// In en, this message translates to:
  /// **'Delete segment'**
  String get deleteSegment;

  /// No description provided for @deleteSegmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this route segment?'**
  String get deleteSegmentConfirm;

  /// No description provided for @segmentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Segment updated'**
  String get segmentUpdated;

  /// No description provided for @segmentRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Segment refreshed'**
  String get segmentRefreshed;

  /// No description provided for @matchesRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Matches updated'**
  String get matchesRefreshed;

  /// No description provided for @segmentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Segment deleted'**
  String get segmentDeleted;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @minMaxElevation.
  ///
  /// In en, this message translates to:
  /// **'Min / Max elevation'**
  String get minMaxElevation;

  /// No description provided for @effortsLabel.
  ///
  /// In en, this message translates to:
  /// **'Efforts (athletes)'**
  String get effortsLabel;

  /// No description provided for @courseRecord.
  ///
  /// In en, this message translates to:
  /// **'Course record'**
  String get courseRecord;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboard;

  /// No description provided for @sortBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get sortBest;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @noSegmentMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching workouts found'**
  String get noSegmentMatches;

  /// No description provided for @pace.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get pace;

  /// No description provided for @average_pace.
  ///
  /// In en, this message translates to:
  /// **'Average pace'**
  String get average_pace;

  /// No description provided for @average_pace_no_pause.
  ///
  /// In en, this message translates to:
  /// **'Average pace (no pause)'**
  String get average_pace_no_pause;

  /// No description provided for @max_pace.
  ///
  /// In en, this message translates to:
  /// **'Max pace'**
  String get max_pace;

  /// No description provided for @activityPubDisabledOnInstance.
  ///
  /// In en, this message translates to:
  /// **'ActivityPub is disabled on this server'**
  String get activityPubDisabledOnInstance;

  /// No description provided for @enableActivityPub.
  ///
  /// In en, this message translates to:
  /// **'Enable ActivityPub'**
  String get enableActivityPub;

  /// No description provided for @manuallyApproveFollowers.
  ///
  /// In en, this message translates to:
  /// **'Manually approve followers'**
  String get manuallyApproveFollowers;

  /// No description provided for @manuallyApproveFollowersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Require your approval for new follow requests'**
  String get manuallyApproveFollowersSubtitle;

  /// No description provided for @profileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profileBio;

  /// No description provided for @actorIri.
  ///
  /// In en, this message translates to:
  /// **'Actor IRI'**
  String get actorIri;

  /// No description provided for @publicKeyFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Public key fingerprint'**
  String get publicKeyFingerprint;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @republishToActivityPub.
  ///
  /// In en, this message translates to:
  /// **'Republish to ActivityPub'**
  String get republishToActivityPub;

  /// No description provided for @workoutRepublished.
  ///
  /// In en, this message translates to:
  /// **'Workout republished to ActivityPub'**
  String get workoutRepublished;

  /// No description provided for @remoteContentBadge.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remoteContentBadge;

  /// No description provided for @openOnRemoteServer.
  ///
  /// In en, this message translates to:
  /// **'Open on remote server'**
  String get openOnRemoteServer;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @followRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Follow request rejected'**
  String get followRequestRejected;

  /// No description provided for @tabRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get tabRequests;

  /// No description provided for @tabFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get tabFollowers;

  /// No description provided for @tabFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get tabFollowing;

  /// No description provided for @tabBlockedMuted.
  ///
  /// In en, this message translates to:
  /// **'Blocked & Muted'**
  String get tabBlockedMuted;

  /// No description provided for @removeFollower.
  ///
  /// In en, this message translates to:
  /// **'Remove follower'**
  String get removeFollower;

  /// No description provided for @removeFollowerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this follower?'**
  String get removeFollowerConfirm;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @followingStatus.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingStatus;

  /// No description provided for @followPending.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get followPending;

  /// No description provided for @unfollow.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollow;

  /// No description provided for @cancelFollowRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get cancelFollowRequest;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockUser;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockUser;

  /// No description provided for @muteUser.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get muteUser;

  /// No description provided for @unmuteUser.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmuteUser;

  /// No description provided for @searchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search users'**
  String get searchUsers;

  /// No description provided for @searchUsersHint.
  ///
  /// In en, this message translates to:
  /// **'Search username or @user@instance'**
  String get searchUsersHint;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @changeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get changeAvatar;

  /// No description provided for @removeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Remove avatar'**
  String get removeAvatar;

  /// No description provided for @avatarTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Avatar image exceeds 5 MB limit'**
  String get avatarTooLarge;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @addPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get addPhotos;

  /// No description provided for @deletePhoto.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get deletePhoto;

  /// No description provided for @deletePhotoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this photo from the workout?'**
  String get deletePhotoConfirm;

  /// No description provided for @photoLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Maximum 10 photos per workout'**
  String get photoLimitExceeded;

  /// No description provided for @photoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image exceeds 10 MB limit'**
  String get photoTooLarge;

  /// No description provided for @editComment.
  ///
  /// In en, this message translates to:
  /// **'Edit comment'**
  String get editComment;

  /// No description provided for @deleteComment.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get deleteComment;

  /// No description provided for @deleteCommentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this comment?'**
  String get deleteCommentConfirm;

  /// No description provided for @tabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tabOverview;

  /// No description provided for @tabAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get tabAnalysis;

  /// No description provided for @tabPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get tabPhotos;

  /// No description provided for @tabComments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get tabComments;

  /// No description provided for @likedBy.
  ///
  /// In en, this message translates to:
  /// **'Liked by'**
  String get likedBy;

  /// No description provided for @subcategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Subcategory'**
  String get subcategoryLabel;

  /// No description provided for @tagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagsLabel;

  /// No description provided for @estimatedDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated duration'**
  String get estimatedDurationLabel;

  /// No description provided for @elevationProfile.
  ///
  /// In en, this message translates to:
  /// **'Elevation profile'**
  String get elevationProfile;

  /// No description provided for @postsCount.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get postsCount;

  /// No description provided for @followingCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingCountLabel;

  /// No description provided for @noFollowersYet.
  ///
  /// In en, this message translates to:
  /// **'No followers yet'**
  String get noFollowersYet;

  /// No description provided for @notFollowingAnyone.
  ///
  /// In en, this message translates to:
  /// **'Not following anyone yet'**
  String get notFollowingAnyone;

  /// No description provided for @noBlockedOrMuted.
  ///
  /// In en, this message translates to:
  /// **'No blocked or muted accounts'**
  String get noBlockedOrMuted;

  /// No description provided for @mutedLabel.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get mutedLabel;

  /// No description provided for @blockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedLabel;

  /// No description provided for @searchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchLabel;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @noRouteSegmentsFound.
  ///
  /// In en, this message translates to:
  /// **'No route segments found'**
  String get noRouteSegmentsFound;

  /// No description provided for @workoutsTab.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsTab;

  /// No description provided for @noProfileWorkoutsFound.
  ///
  /// In en, this message translates to:
  /// **'No workouts found'**
  String get noProfileWorkoutsFound;

  /// No description provided for @totalsLabel.
  ///
  /// In en, this message translates to:
  /// **'Totals'**
  String get totalsLabel;

  /// No description provided for @personalRecordsLabel.
  ///
  /// In en, this message translates to:
  /// **'Personal records'**
  String get personalRecordsLabel;

  /// No description provided for @memberSinceLabel.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSinceLabel;

  /// No description provided for @remoteProfileBadge.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remoteProfileBadge;

  /// No description provided for @approvalRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Approval required'**
  String get approvalRequiredLabel;

  /// No description provided for @editProfileLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileLabel;

  /// No description provided for @cropAvatarTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop profile picture'**
  String get cropAvatarTitle;

  /// No description provided for @cropAvatarHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom and drag to adjust'**
  String get cropAvatarHint;

  /// No description provided for @cropAndUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get cropAndUpload;

  /// No description provided for @tabPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get tabPlanned;

  /// No description provided for @plannedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Planned workout'**
  String get plannedWorkout;

  /// No description provided for @inTarget.
  ///
  /// In en, this message translates to:
  /// **'In target'**
  String get inTarget;

  /// No description provided for @belowTarget.
  ///
  /// In en, this message translates to:
  /// **'Below'**
  String get belowTarget;

  /// No description provided for @aboveTarget.
  ///
  /// In en, this message translates to:
  /// **'Above'**
  String get aboveTarget;

  /// No description provided for @showTargets.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get showTargets;

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get planned;

  /// No description provided for @actual.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get actual;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @actualAvg.
  ///
  /// In en, this message translates to:
  /// **'Actual avg'**
  String get actualAvg;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get step;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @intensityWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warmup'**
  String get intensityWarmup;

  /// No description provided for @intensityActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get intensityActive;

  /// No description provided for @intensityRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get intensityRest;

  /// No description provided for @intensityRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get intensityRecovery;

  /// No description provided for @intensityCooldown.
  ///
  /// In en, this message translates to:
  /// **'Cooldown'**
  String get intensityCooldown;

  /// No description provided for @intensityInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get intensityInterval;

  /// No description provided for @heatmap.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get heatmap;

  /// No description provided for @colorMode.
  ///
  /// In en, this message translates to:
  /// **'Color mode'**
  String get colorMode;

  /// No description provided for @colorModeFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get colorModeFire;

  /// No description provided for @colorModeOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get colorModeOcean;

  /// No description provided for @colorModeSport.
  ///
  /// In en, this message translates to:
  /// **'By sport'**
  String get colorModeSport;

  /// No description provided for @intensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get intensity;

  /// No description provided for @showStartPoints.
  ///
  /// In en, this message translates to:
  /// **'Show start points'**
  String get showStartPoints;

  /// No description provided for @includeIndoor.
  ///
  /// In en, this message translates to:
  /// **'Include indoor workouts'**
  String get includeIndoor;

  /// No description provided for @fitToTracks.
  ///
  /// In en, this message translates to:
  /// **'Fit to tracks'**
  String get fitToTracks;

  /// No description provided for @workoutsAtThisSpot.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 workout at this spot} other{{count} workouts pass here}}'**
  String workoutsAtThisSpot(int count);

  /// No description provided for @noTracksFound.
  ///
  /// In en, this message translates to:
  /// **'No GPS tracks found for these filters'**
  String get noTracksFound;

  /// No description provided for @yearToDate.
  ///
  /// In en, this message translates to:
  /// **'Year to date'**
  String get yearToDate;

  /// No description provided for @days30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get days30;

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// No description provided for @activeDays.
  ///
  /// In en, this message translates to:
  /// **'Active days'**
  String get activeDays;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @longestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get longestStreak;

  /// No description provided for @sportBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Sport breakdown'**
  String get sportBreakdown;

  /// No description provided for @activityConsistency.
  ///
  /// In en, this message translates to:
  /// **'Activity consistency'**
  String get activityConsistency;

  /// No description provided for @weekdayDistribution.
  ///
  /// In en, this message translates to:
  /// **'Weekday distribution'**
  String get weekdayDistribution;

  /// No description provided for @yearlyComparison.
  ///
  /// In en, this message translates to:
  /// **'Yearly comparison'**
  String get yearlyComparison;

  /// No description provided for @activeEquipment.
  ///
  /// In en, this message translates to:
  /// **'Active equipment'**
  String get activeEquipment;

  /// No description provided for @measurementsTrend.
  ///
  /// In en, this message translates to:
  /// **'Measurements trend'**
  String get measurementsTrend;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @equipmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage gear and default workout types'**
  String get equipmentSubtitle;

  /// No description provided for @addEquipment.
  ///
  /// In en, this message translates to:
  /// **'Add equipment'**
  String get addEquipment;

  /// No description provided for @editEquipment.
  ///
  /// In en, this message translates to:
  /// **'Edit equipment'**
  String get editEquipment;

  /// No description provided for @deleteEquipment.
  ///
  /// In en, this message translates to:
  /// **'Delete equipment'**
  String get deleteEquipment;

  /// No description provided for @deleteEquipmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteEquipmentConfirm(String name);

  /// No description provided for @defaultForWorkoutTypes.
  ///
  /// In en, this message translates to:
  /// **'Default for workout types'**
  String get defaultForWorkoutTypes;

  /// No description provided for @filterWorkoutTypes.
  ///
  /// In en, this message translates to:
  /// **'Filter workout types...'**
  String get filterWorkoutTypes;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @usageStats.
  ///
  /// In en, this message translates to:
  /// **'Usage statistics'**
  String get usageStats;

  /// No description provided for @lastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used'**
  String get lastUsed;

  /// No description provided for @noEquipmentFound.
  ///
  /// In en, this message translates to:
  /// **'No equipment found'**
  String get noEquipmentFound;

  /// No description provided for @equipmentSaved.
  ///
  /// In en, this message translates to:
  /// **'Equipment saved'**
  String get equipmentSaved;

  /// No description provided for @equipmentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Equipment deleted'**
  String get equipmentDeleted;

  /// No description provided for @purgeMetricsAndFileOnSave.
  ///
  /// In en, this message translates to:
  /// **'Permanently purge {metrics} and original file on save'**
  String purgeMetricsAndFileOnSave(String metrics);

  /// No description provided for @purgeFileOnSave.
  ///
  /// In en, this message translates to:
  /// **'Permanently purge original file on save'**
  String get purgeFileOnSave;

  /// No description provided for @purgeMetricsOnSave.
  ///
  /// In en, this message translates to:
  /// **'Permanently purge {metrics} data on save'**
  String purgeMetricsOnSave(String metrics);

  /// No description provided for @mapColorSolid.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get mapColorSolid;

  /// No description provided for @mapColorGrade.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get mapColorGrade;

  /// No description provided for @mapOverlays.
  ///
  /// In en, this message translates to:
  /// **'Map overlays'**
  String get mapOverlays;

  /// No description provided for @mapShowSplits.
  ///
  /// In en, this message translates to:
  /// **'Distance splits'**
  String get mapShowSplits;

  /// No description provided for @mapShowArrows.
  ///
  /// In en, this message translates to:
  /// **'Direction arrows'**
  String get mapShowArrows;

  /// No description provided for @map3DPitch.
  ///
  /// In en, this message translates to:
  /// **'3D view'**
  String get map3DPitch;

  /// No description provided for @mapShowProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile scrubber'**
  String get mapShowProfile;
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
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
