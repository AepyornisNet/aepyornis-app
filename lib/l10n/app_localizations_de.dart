// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get url => 'Server-URL';

  @override
  String get apiKey => 'API-Schlüssel';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get loginWithEmail => 'E-Mail & Passwort';

  @override
  String get loginWithApiKey => 'API-Schlüssel';

  @override
  String get login => 'Anmelden';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signInWithServerHint =>
      'Mit deinem selbstgehosteten Aepyornis-Server anmelden';

  @override
  String get recentServers => 'Letzte Server';

  @override
  String get serverUrlRequired => 'Bitte Server-URL eingeben';

  @override
  String get serverUrlInvalid => 'Bitte eine gültige Server-URL eingeben';

  @override
  String get logout => 'Abmelden';

  @override
  String get home => 'Home';

  @override
  String get trainings => 'Trainings';

  @override
  String get recording => 'Aufzeichnung';

  @override
  String get statistics => 'Statistiken';

  @override
  String get settings => 'Einstellungen';

  @override
  String get loginError => 'Anmeldung fehlgeschlagen';

  @override
  String get location => 'Ort';

  @override
  String get source => 'Quelle';

  @override
  String get total_duration => 'Gesamtdauer';

  @override
  String get time_paused => 'Pausenzeit';

  @override
  String get total_distance => 'Gesamtdistanz';

  @override
  String get average_speed => 'Ø Geschwindigkeit';

  @override
  String get average_speed_no_pause => 'Ø Geschwindigkeit (ohne Pause)';

  @override
  String get average_tempo => 'Ø Tempo';

  @override
  String get average_tempo_no_pause => 'Ø Tempo (ohne Pause)';

  @override
  String get max_speed => 'Max. Geschwindigkeit';

  @override
  String get min_elevation => 'Min. Höhe';

  @override
  String get max_elevation => 'Max. Höhe';

  @override
  String get total_up => 'Höhenmeter auf';

  @override
  String get total_down => 'Höhenmeter ab';

  @override
  String get est_calories_burned => 'Geschätzte Kalorien';

  @override
  String get equipment => 'Ausrüstung';

  @override
  String get extra_metrics => 'Zusätzliche Metriken';

  @override
  String get total_repetitions => 'Wiederholungen gesamt';

  @override
  String get total_weight => 'Gesamtgewicht';

  @override
  String get steps => 'Schritte';

  @override
  String get connectHealth => 'Health verbinden';

  @override
  String get connectHealthSuccess => 'Zugriff gewährt';

  @override
  String get connectHealthFailure => 'Zugriff verweigert';

  @override
  String get healthConnected => 'Verbunden';

  @override
  String get disconnectHealth => 'Trennen';

  @override
  String get syncHealthDaysLabel => 'Tage zum Synchronisieren';

  @override
  String get syncHealthDescription =>
      'Anzahl der letzten Tage, die importiert werden sollen.';

  @override
  String get syncHealthButton => 'Messungen synchronisieren';

  @override
  String syncHealthSuccess(int count) {
    return '$count Tag(e) importiert';
  }

  @override
  String get syncHealthFailure => 'Synchronisierung fehlgeschlagen';

  @override
  String get syncHealthInvalidDays => 'Bitte mindestens einen Tag angeben';

  @override
  String get healthConnect => 'Health Connect';

  @override
  String get healthKit => 'Apple Health';

  @override
  String get healthConnectSubtitle =>
      'Schritt- und Körperwert-Synchronisierung verwalten';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get garminConnectSubtitle =>
      'Messwerte und Workouts mit Personal API Key synchronisieren';

  @override
  String get garminStatusConnected => 'Mit Garmin Connect verbunden';

  @override
  String get garminStatusDisconnected => 'Nicht verbunden';

  @override
  String get garminApiKeyDescription =>
      'Erstelle einen Personal API Key in deinen Garmin-Connect-Kontoeinstellungen und füge ihn hier ein.';

  @override
  String get garminApiKey => 'Personal API Key';

  @override
  String get garminApiKeyRequired => 'Bitte Garmin Personal API Key eingeben';

  @override
  String get garminConnectButton => 'Verbinden';

  @override
  String get garminDisconnectButton => 'Trennen';

  @override
  String get garminConnectSuccess => 'Mit Garmin Connect verbunden';

  @override
  String get garminConnectFailure =>
      'Verbindung zu Garmin Connect fehlgeschlagen';

  @override
  String get garminDisconnected => 'Verbindung zu Garmin Connect getrennt';

  @override
  String get garminWorkouts => 'Garmin Workouts';

  @override
  String get garminWorkoutsSubtitle =>
      'Aktivitäten von Garmin Connect durchsuchen und importieren';

  @override
  String get garminNoUnsyncedWorkouts =>
      'Keine nicht synchronisierten Garmin-Workouts gefunden';

  @override
  String get garminLoadMoreWorkouts => 'Ältere Workouts laden';

  @override
  String get garminLoadMoreShort => 'Ältere laden';

  @override
  String get garminSearchWorkouts => 'Workouts suchen';

  @override
  String get garminFilterAllTypes => 'Alle Typen';

  @override
  String get garminFilterActivityType => 'Typ';

  @override
  String get garminFilterDateRange => 'Zeitraum';

  @override
  String get garminFilterShowSynced => 'Synchronisierte anzeigen';

  @override
  String get garminClearFilters => 'Filter zurücksetzen';

  @override
  String get workoutAlreadyExists => 'Dieses Workout existiert bereits';

  @override
  String get syncAll => 'Alle synchronisieren';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get hammerhead => 'Hammerhead';

  @override
  String get hammerheadSubtitle =>
      'Abgeschlossene Fahrten von Hammerhead automatisch synchronisieren';

  @override
  String get hammerheadDescription =>
      'Synchronisiere abgeschlossene Aktivitäten von Hammerhead und erstelle automatisch Workouts auf deinem Server.';

  @override
  String get hammerheadConnected => 'Mit Hammerhead verbunden';

  @override
  String get hammerheadNotConnected => 'Nicht verbunden';

  @override
  String get hammerheadConnectButton => 'Hammerhead verbinden';

  @override
  String get hammerheadDisconnectButton => 'Trennen';

  @override
  String get hammerheadDisconnectConfirm =>
      'Hammerhead von deinem Konto trennen?';

  @override
  String get hammerheadConnectSuccess => 'Hammerhead verbunden';

  @override
  String get hammerheadConnectFailure =>
      'Verbindung zu Hammerhead fehlgeschlagen';

  @override
  String get hammerheadDisconnected => 'Hammerhead getrennt';

  @override
  String get hammerheadDisconnectFailure =>
      'Trennen von Hammerhead fehlgeschlagen';

  @override
  String get hammerheadNotConfigured =>
      'Hammerhead OAuth ist auf diesem Server nicht konfiguriert.';

  @override
  String hammerheadUserIdLabel(String userId) {
    return 'Hammerhead-Benutzer-ID: $userId';
  }

  @override
  String get aboutTitle => 'Über Workout Tracker';

  @override
  String get aboutSubtitle => 'Version 1.0.0+1';

  @override
  String get sectionIntegrations => 'Integrationen';

  @override
  String get sectionGeneral => 'Allgemein';

  @override
  String get sectionAccount => 'Konto';

  @override
  String get healthWorkouts => 'Health Workouts';

  @override
  String get healthWorkoutsSubtitle =>
      'Trainingseinheiten anzeigen und hochladen';

  @override
  String get syncAllWorkouts => 'Alle synchronisieren';

  @override
  String get workoutSynced => 'Synchronisiert';

  @override
  String get syncWorkout => 'Synchronisieren';

  @override
  String get syncingWorkout => 'Synchronisiere...';

  @override
  String get noWorkoutsFound =>
      'Keine Trainingseinheiten im Health-Speicher gefunden';

  @override
  String get hasGpsRoute => 'GPS Route';

  @override
  String get workoutDetail => 'Trainingsdetails';

  @override
  String get following => 'Gefolgt';

  @override
  String get global => 'Global';

  @override
  String get failedToLoadFeed => 'Feed konnte nicht geladen werden';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get noActivitiesFound => 'Keine Aktivitäten gefunden';

  @override
  String get emptyFeedFollowing =>
      'Folge Nutzern, um hier ihre Aktivitäten zu sehen.';

  @override
  String get emptyFeedGlobal => 'Noch keine globalen Aktivitäten.';

  @override
  String get athlete => 'Athlet';

  @override
  String likesAndComments(int likesCount, int repliesCount) {
    return '$likesCount Likes • $repliesCount Kommentare';
  }

  @override
  String get noCommentsYet =>
      'Noch keine Kommentare. Schreibe den ersten Kommentar!';

  @override
  String get addComment => 'Kommentar hinzufügen...';

  @override
  String get like => 'Gefällt mir';

  @override
  String get comments => 'Kommentare';

  @override
  String get summary => 'Zusammenfassung';

  @override
  String get metricsAndDetails => 'Metriken & Details';

  @override
  String get notes => 'Notizen';

  @override
  String get avgHeartRate => 'Ø Herzfrequenz';

  @override
  String get maxHeartRate => 'Max. Herzfrequenz';

  @override
  String get avgCadence => 'Ø Trittfrequenz';

  @override
  String get maxCadence => 'Max. Trittfrequenz';

  @override
  String get avgPower => 'Ø Leistung';

  @override
  String get maxPower => 'Max. Leistung';

  @override
  String get speed => 'Geschwindigkeit';

  @override
  String get elevation => 'Höhe';

  @override
  String get heartRate => 'Herzfrequenz';

  @override
  String get cadence => 'Trittfrequenz';

  @override
  String get power => 'Leistung';

  @override
  String get timeMin => 'Zeit (min)';

  @override
  String get distKm => 'Distanz (km)';

  @override
  String noDataForMetric(String metricName) {
    return 'Keine Daten für $metricName';
  }

  @override
  String get overview => 'Übersicht';

  @override
  String get records => 'Rekorde';

  @override
  String get since => 'Seit';

  @override
  String get per => 'Pro';

  @override
  String get day => 'Tag';

  @override
  String get week => 'Woche';

  @override
  String get month => 'Monat';

  @override
  String get year => 'Jahr';

  @override
  String get days7 => '7 Tage';

  @override
  String get month1 => '1 Monat';

  @override
  String get months3 => '3 Monate';

  @override
  String get months6 => '6 Monate';

  @override
  String get year1 => '1 Jahr';

  @override
  String get years2 => '2 Jahre';

  @override
  String get years5 => '5 Jahre';

  @override
  String get years10 => '10 Jahre';

  @override
  String get forever => 'Für immer';

  @override
  String get noStatisticsAvailable => 'Keine Statistiken verfügbar';

  @override
  String get noRecordsAvailable => 'Keine Rekorde verfügbar';

  @override
  String get workoutsCount => 'Workouts';

  @override
  String get distanceKm => 'Distanz (km)';

  @override
  String get addWorkout => 'Workout hinzufügen';

  @override
  String get createWorkout => 'Workout erstellen';

  @override
  String get useAFile => 'Datei verwenden';

  @override
  String get manual => 'Manuell';

  @override
  String get selectFile => 'Datei(en) auswählen';

  @override
  String get autoDetect => 'Automatisch erkennen';

  @override
  String get pleaseSelectFile => 'Bitte mindestens eine Datei auswählen';

  @override
  String get workoutCreatedSuccessfully => 'Workout erfolgreich erstellt';

  @override
  String get workoutsCreatedSuccessfully => 'Workout(s) erfolgreich erstellt';

  @override
  String get workoutType => 'Workout-Typ';

  @override
  String get selectWorkoutType => 'Auswählen...';

  @override
  String get customType => 'Eigener Typ';

  @override
  String get visibility => 'Sichtbarkeit';

  @override
  String get private => 'Privat';

  @override
  String get followers => 'Follower';

  @override
  String get public => 'Öffentlich';

  @override
  String get durationHours => 'Stunden';

  @override
  String get durationMinutes => 'Minuten';

  @override
  String get durationSeconds => 'Sekunden';

  @override
  String get repetitions => 'Wiederholungen';

  @override
  String get weight => 'Gewicht';

  @override
  String get name => 'Name';

  @override
  String get date => 'Datum';

  @override
  String get all => 'Alle';

  @override
  String get workoutTypeGeneric => 'Allgemeine Aktivität';

  @override
  String get workoutTypeRunning => 'Laufen';

  @override
  String get workoutTypeCycling => 'Radsport';

  @override
  String get workoutTypeTransition => 'Wechselzone';

  @override
  String get workoutTypeFitnessEquipment => 'Fitnessgeräte';

  @override
  String get workoutTypeSwimming => 'Schwimmen';

  @override
  String get workoutTypeBasketball => 'Basketball';

  @override
  String get workoutTypeSoccer => 'Fußball';

  @override
  String get workoutTypeTennis => 'Tennis';

  @override
  String get workoutTypeAmericanFootball => 'American Football';

  @override
  String get workoutTypeTraining => 'Krafttraining';

  @override
  String get workoutTypeWalking => 'Gehen';

  @override
  String get workoutTypeCrossCountrySkiing => 'Langlauf';

  @override
  String get workoutTypeAlpineSkiing => 'Ski Alpin';

  @override
  String get workoutTypeSnowboarding => 'Snowboarden';

  @override
  String get workoutTypeRowing => 'Rudern';

  @override
  String get workoutTypeMountaineering => 'Bergsteigen';

  @override
  String get workoutTypeHiking => 'Wandern';

  @override
  String get workoutTypeMultisport => 'Multisport';

  @override
  String get workoutTypePaddling => 'Paddeln';

  @override
  String get workoutTypeFlying => 'Fliegen';

  @override
  String get workoutTypeEBiking => 'E-Bike';

  @override
  String get workoutTypeMotorcycling => 'Motorradfahren';

  @override
  String get workoutTypeBoating => 'Bootfahren';

  @override
  String get workoutTypeDriving => 'Fahren';

  @override
  String get workoutTypeGolf => 'Golf';

  @override
  String get workoutTypeHangGliding => 'Drachenfliegen';

  @override
  String get workoutTypeHorsebackRiding => 'Reiten';

  @override
  String get workoutTypeHunting => 'Jagen';

  @override
  String get workoutTypeFishing => 'Angeln';

  @override
  String get workoutTypeInlineSkating => 'Inlineskaten';

  @override
  String get workoutTypeRockClimbing => 'Klettern';

  @override
  String get workoutTypeSailing => 'Segeln';

  @override
  String get workoutTypeIceSkating => 'Schlittschuhlaufen';

  @override
  String get workoutTypeSkyDiving => 'Fallschirmspringen';

  @override
  String get workoutTypeSnowshoeing => 'Schneeschuhwandern';

  @override
  String get workoutTypeSnowmobiling => 'Schneemobil';

  @override
  String get workoutTypeStandUpPaddleboarding => 'Stand-Up-Paddling';

  @override
  String get workoutTypeSurfing => 'Surfen';

  @override
  String get workoutTypeWakeboarding => 'Wakeboarden';

  @override
  String get workoutTypeWaterSkiing => 'Wasserski';

  @override
  String get workoutTypeKayaking => 'Kajakfahren';

  @override
  String get workoutTypeRafting => 'Rafting';

  @override
  String get workoutTypeWindsurfing => 'Windsurfen';

  @override
  String get workoutTypeKitesurfing => 'Kitesurfen';

  @override
  String get workoutTypeTactical => 'Taktik';

  @override
  String get workoutTypeJumpmaster => 'Jumpmaster';

  @override
  String get workoutTypeBoxing => 'Boxen';

  @override
  String get workoutTypeFloorClimbing => 'Treppensteigen';

  @override
  String get workoutTypeBaseball => 'Baseball';

  @override
  String get workoutTypeDiving => 'Tauchen';

  @override
  String get workoutTypeShooting => 'Sportschießen';

  @override
  String get workoutTypeWinterSport => 'Wintersport';

  @override
  String get workoutTypeGrinding => 'Grinding';

  @override
  String get workoutTypeHiit => 'HIIT';

  @override
  String get workoutTypeVideoGaming => 'E-Sport';

  @override
  String get workoutTypeRacket => 'Racketsport';

  @override
  String get workoutTypeWheelchairPushWalk => 'Rollstuhl Gehen';

  @override
  String get workoutTypeWheelchairPushRun => 'Rollstuhl Laufen';

  @override
  String get workoutTypeMeditation => 'Meditation';

  @override
  String get workoutTypeParaSport => 'Parasport';

  @override
  String get workoutTypeDiscGolf => 'Disc-Golf';

  @override
  String get workoutTypeTeamSport => 'Teamsport';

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
  String get workoutTypeWaterTubing => 'Water-Tubing';

  @override
  String get workoutTypeWakesurfing => 'Wakesurfen';

  @override
  String get workoutTypeWaterSport => 'Wassersport';

  @override
  String get workoutTypeArchery => 'Bogenschießen';

  @override
  String get workoutTypeMixedMartialArts => 'MMA';

  @override
  String get workoutTypeMotorSports => 'Motorsport';

  @override
  String get workoutTypeSnorkeling => 'Schnorcheln';

  @override
  String get workoutTypeDance => 'Tanzen';

  @override
  String get workoutTypeJumpRope => 'Seilspringen';

  @override
  String get workoutTypeMobility => 'Mobilität';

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
  String get notifications => 'Benachrichtigungen';

  @override
  String get markAllAsRead => 'Alle als gelesen markieren';

  @override
  String get noNotifications => 'Keine Benachrichtigungen';

  @override
  String get noNotificationsDescription => 'Du bist auf dem neuesten Stand!';

  @override
  String get autoSyncMeasurements => 'Messwerte automatisch synchronisieren';

  @override
  String get autoSyncMeasurementsSubtitle =>
      'Tägliche Messwerte automatisch im Hintergrund synchronisieren';

  @override
  String get healthBackgroundPermissionDenied =>
      'Berechtigung für Hintergrundzugriff auf Gesundheitsdaten verweigert';

  @override
  String newWorkoutsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Workouts verfügbar',
      one: '1 neues Workout verfügbar',
    );
    return '$_temp0';
  }

  @override
  String get viewAndSync => 'Synchronisieren';

  @override
  String get markAsRead => 'Als gelesen markieren';

  @override
  String get availableWorkouts => 'Verfügbare Workouts';

  @override
  String get garminOpenApiTokenPage => 'Garmin API-Token-Einstellungen öffnen';

  @override
  String get profileSettings => 'Profil & Einstellungen';

  @override
  String get profileSettingsSubtitle => 'Design, Einheiten & persönliche Daten';

  @override
  String get personalInfo => 'Persönliche Daten';

  @override
  String get personalInfoAndPrivacy => 'Persönliche Daten & Datenschutz';

  @override
  String get privacySettings => 'Datenschutz';

  @override
  String get privacySettingsSubtitle =>
      'Standardsichtbarkeit, Metrik-Speicherung & ActivityPub';

  @override
  String get activityPub => 'ActivityPub';

  @override
  String get activityPubCannotDisable =>
      'Kann danach nicht mehr deaktiviert werden.';

  @override
  String get activityPubEnabledMessage =>
      'ActivityPub ist für dieses Konto aktiviert';

  @override
  String get enable => 'Aktivieren';

  @override
  String get followersSubtitle => 'Offene Follow-Anfragen verwalten';

  @override
  String get openFollowRequests => 'Offene Follow-Anfragen';

  @override
  String get noPendingFollowRequests => 'Keine offenen Follow-Anfragen';

  @override
  String get enableActivityPubHint =>
      'Aktiviere ActivityPub in den Datenschutzeinstellungen, um Follow-Anfragen zu erhalten.';

  @override
  String get accept => 'Akzeptieren';

  @override
  String get followRequestAccepted => 'Follow-Anfrage akzeptiert';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get fieldRequired => 'Dieses Feld ist erforderlich';

  @override
  String get birthdate => 'Geburtsdatum';

  @override
  String get birthdateHelper =>
      'Wird zur Schätzung der maximalen Herzfrequenz verwendet';

  @override
  String get defaultWorkoutVisibility => 'Standard-Sichtbarkeit für Workouts';

  @override
  String get visibilityPrivate => 'Privat';

  @override
  String get visibilityFollowers => 'Follower';

  @override
  String get visibilityPublic => 'Öffentlich';

  @override
  String get generalSettings => 'Allgemeine Einstellungen';

  @override
  String get themeLabel => 'Design';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get defaultMapStyle => 'Standard-Kartenstil';

  @override
  String get mapStyleDefault => 'Standard';

  @override
  String get totalsToShow => 'Angezeigte Summen auf dem Dashboard';

  @override
  String get timezoneLabel => 'Zeitzone';

  @override
  String get preferFullDate => 'Vollständiges Datum bevorzugen';

  @override
  String get preferredUnits => 'Bevorzugte Einheiten';

  @override
  String get speedUnitLabel => 'Geschwindigkeit';

  @override
  String get distanceUnitLabel => 'Distanz';

  @override
  String get elevationUnitLabel => 'Höhe';

  @override
  String get weightUnitLabel => 'Gewicht';

  @override
  String get heightUnitLabel => 'Größe';

  @override
  String get saveProfile => 'Speichern';

  @override
  String get profileUpdated => 'Profil aktualisiert';

  @override
  String get profileUpdateFailed => 'Profil konnte nicht aktualisiert werden';

  @override
  String get metricStorageAndVisibility => 'Metrik-Speicherung & Sichtbarkeit';

  @override
  String get storeOriginalFiles =>
      'Hochgeladene Original-Workout-Dateien speichern';

  @override
  String get originalFileStorageWarning =>
      'Die Speicherung der Originaldateien ist aktiviert, während eine oder mehrere Metriken deaktiviert sind. Die hochgeladene Rohdatei enthält weiterhin alle ursprünglichen Sensordaten.';

  @override
  String get metricHeartRate => 'Herzfrequenz';

  @override
  String get metricCadence => 'Tritt-/Schrittfrequenz';

  @override
  String get metricPower => 'Leistung';

  @override
  String get metricTemperature => 'Temperatur';

  @override
  String get metricRespirationRate => 'Atemfrequenz';

  @override
  String get applyVisibilityToExisting =>
      'Sichtbarkeit auf bestehende Workouts anwenden';

  @override
  String get applyAndPurgeExisting =>
      'Anwenden & deaktivierte Daten aus bestehenden Workouts löschen';

  @override
  String get applyAndPurgeMetricsTitle => 'Deaktivierte Metrikdaten löschen?';

  @override
  String get applyAndPurgeMetricsConfirm =>
      'Dadurch werden deaktivierte Metriken und Originaldateien (falls deaktiviert) dauerhaft aus deinen bestehenden Workouts entfernt. Fortfahren?';

  @override
  String get continueButton => 'Fortfahren';

  @override
  String updatedExistingWorkouts(int count) {
    return '$count bestehende(s) Workout(s) aktualisiert';
  }

  @override
  String get actionsSettings => 'Aktionen';

  @override
  String get actionsSettingsSubtitle =>
      'Metrik-Sichtbarkeit auf bestehende Workouts anwenden';

  @override
  String get refreshAllWorkouts => 'Alle Workouts aktualisieren';

  @override
  String get refreshAllWorkoutsSubtitle =>
      'Dadurch werden die Statistiken für alle deine Workouts neu berechnet';

  @override
  String get refreshAllWorkoutsConfirm =>
      'Möchtest du wirklich alle Workouts aktualisieren? Dies kann einige Minuten dauern.';

  @override
  String get workoutsRefreshed => 'Workouts aktualisiert';

  @override
  String get measurements => 'Messwerte';

  @override
  String get measurementsSubtitle =>
      'Gewicht, Größe, Schritte, FTP & Herzfrequenz';

  @override
  String get addMeasurement => 'Messwert hinzufügen';

  @override
  String get editMeasurement => 'Messwert bearbeiten';

  @override
  String get deleteMeasurement => 'Messwert löschen';

  @override
  String get deleteMeasurementConfirm =>
      'Möchtest du diesen Messwert wirklich löschen?';

  @override
  String get delete => 'Löschen';

  @override
  String get dateLabel => 'Datum';

  @override
  String get stepsLabel => 'Schritte';

  @override
  String get ftpLabel => 'FTP';

  @override
  String get restingHrLabel => 'Ruhepuls';

  @override
  String get maxHrLabel => 'Maximalpuls';

  @override
  String get noMeasurementsFound => 'Keine Messwerte gefunden';

  @override
  String get measurementSaved => 'Messwert gespeichert';

  @override
  String get measurementDeleted => 'Messwert gelöscht';

  @override
  String get routeSegments => 'Segmente';

  @override
  String segmentsCount(int count) {
    return '$count Segmente';
  }

  @override
  String get zoomInForRouteLines => 'Heranzoomen, um Routenlinien zu sehen';

  @override
  String get loading => 'Laden...';

  @override
  String get filterSegments => 'Segmente filtern';

  @override
  String get searchSegments => 'Nach Name oder Ort suchen';

  @override
  String get difficultyLabel => 'Schwierigkeit';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyModerate => 'Mittel';

  @override
  String get difficultyDifficult => 'Schwer';

  @override
  String get mySegments => 'Meine';

  @override
  String get bidirectional => 'Bidirektional';

  @override
  String get circular => 'Rundkurs';

  @override
  String get clearFilters => 'Zurücksetzen';

  @override
  String get applyFilters => 'Anwenden';

  @override
  String get downloadGpx => 'GPX herunterladen';

  @override
  String get editSegment => 'Segment bearbeiten';

  @override
  String get findMatches => 'Treffer suchen';

  @override
  String get deleteSegment => 'Segment löschen';

  @override
  String get deleteSegmentConfirm =>
      'Möchtest du dieses Routensegment wirklich löschen?';

  @override
  String get segmentUpdated => 'Segment aktualisiert';

  @override
  String get segmentRefreshed => 'Segment aktualisiert';

  @override
  String get matchesRefreshed => 'Treffer aktualisiert';

  @override
  String get segmentDeleted => 'Segment gelöscht';

  @override
  String get descriptionLabel => 'Beschreibung';

  @override
  String get notesLabel => 'Notizen';

  @override
  String get minMaxElevation => 'Min. / Max. Höhe';

  @override
  String get effortsLabel => 'Versuche (Athleten)';

  @override
  String get courseRecord => 'Streckenrekord';

  @override
  String get leaderboard => 'Bestenliste';

  @override
  String get sortBest => 'Beste';

  @override
  String get sortNewest => 'Neueste';

  @override
  String get noSegmentMatches => 'Keine passenden Workouts gefunden';

  @override
  String get pace => 'Tempo';

  @override
  String get average_pace => 'Ø Tempo';

  @override
  String get average_pace_no_pause => 'Ø Tempo (ohne Pause)';

  @override
  String get max_pace => 'Max. Tempo';

  @override
  String get activityPubDisabledOnInstance =>
      'ActivityPub ist auf diesem Server deaktiviert';

  @override
  String get enableActivityPub => 'ActivityPub aktivieren';

  @override
  String get manuallyApproveFollowers => 'Follower manuell bestätigen';

  @override
  String get manuallyApproveFollowersSubtitle =>
      'Neue Folgeanfragen müssen bestätigt werden';

  @override
  String get profileBio => 'Biografie';

  @override
  String get actorIri => 'Actor-IRI';

  @override
  String get publicKeyFingerprint =>
      'Fingerabdruck des öffentlichen Schlüssels';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get republishToActivityPub =>
      'Erneut über ActivityPub veröffentlichen';

  @override
  String get workoutRepublished =>
      'Workout erneut über ActivityPub veröffentlicht';

  @override
  String get remoteContentBadge => 'Extern';

  @override
  String get openOnRemoteServer => 'Auf externem Server öffnen';

  @override
  String get reject => 'Ablehnen';

  @override
  String get followRequestRejected => 'Folgeanfrage abgelehnt';

  @override
  String get tabRequests => 'Anfragen';

  @override
  String get tabFollowers => 'Follower';

  @override
  String get tabFollowing => 'Folge ich';

  @override
  String get tabBlockedMuted => 'Blockiert & Stumm';

  @override
  String get removeFollower => 'Follower entfernen';

  @override
  String get removeFollowerConfirm => 'Diesen Follower entfernen?';

  @override
  String get follow => 'Folgen';

  @override
  String get followingStatus => 'Folge ich';

  @override
  String get followPending => 'Angefragt';

  @override
  String get unfollow => 'Entfolgen';

  @override
  String get cancelFollowRequest => 'Anfrage abbrechen';

  @override
  String get blockUser => 'Blockieren';

  @override
  String get unblockUser => 'Entsperren';

  @override
  String get muteUser => 'Stummschalten';

  @override
  String get unmuteUser => 'Stummschaltung aufheben';

  @override
  String get searchUsers => 'Nutzer suchen';

  @override
  String get searchUsersHint => 'Benutzername oder @user@instanz suchen';

  @override
  String get noUsersFound => 'Keine Nutzer gefunden';

  @override
  String get changeAvatar => 'Profilbild ändern';

  @override
  String get removeAvatar => 'Profilbild entfernen';

  @override
  String get avatarTooLarge => 'Profilbild überschreitet das 5-MB-Limit';

  @override
  String get photos => 'Fotos';

  @override
  String get addPhotos => 'Fotos hinzufügen';

  @override
  String get deletePhoto => 'Foto löschen';

  @override
  String get deletePhotoConfirm => 'Dieses Foto aus dem Workout löschen?';

  @override
  String get photoLimitExceeded => 'Maximal 10 Fotos pro Workout';

  @override
  String get photoTooLarge => 'Bild überschreitet das 10-MB-Limit';

  @override
  String get editComment => 'Kommentar bearbeiten';

  @override
  String get deleteComment => 'Kommentar löschen';

  @override
  String get deleteCommentConfirm => 'Diesen Kommentar löschen?';

  @override
  String get tabOverview => 'Übersicht';

  @override
  String get tabAnalysis => 'Analyse';

  @override
  String get tabPhotos => 'Fotos';

  @override
  String get tabComments => 'Kommentare';

  @override
  String get likedBy => 'Gefällt';

  @override
  String get subcategoryLabel => 'Unterkategorie';

  @override
  String get tagsLabel => 'Schlagwörter';

  @override
  String get estimatedDurationLabel => 'Geschätzte Dauer';

  @override
  String get elevationProfile => 'Höhenprofil';

  @override
  String get postsCount => 'Beiträge';

  @override
  String get followingCountLabel => 'Folge ich';

  @override
  String get noFollowersYet => 'Noch keine Follower';

  @override
  String get notFollowingAnyone => 'Du folgst noch niemandem';

  @override
  String get noBlockedOrMuted =>
      'Keine blockierten oder stummgeschalteten Konten';

  @override
  String get mutedLabel => 'Stummgeschaltet';

  @override
  String get blockedLabel => 'Blockiert';

  @override
  String get searchLabel => 'Suchen';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String get noRouteSegmentsFound => 'Keine Routensegmente gefunden';

  @override
  String get workoutsTab => 'Workouts';

  @override
  String get noProfileWorkoutsFound => 'Keine Workouts gefunden';

  @override
  String get totalsLabel => 'Summen';

  @override
  String get personalRecordsLabel => 'Persönliche Rekorde';

  @override
  String get memberSinceLabel => 'Mitglied seit';

  @override
  String get remoteProfileBadge => 'Extern';

  @override
  String get approvalRequiredLabel => 'Bestätigung erforderlich';

  @override
  String get editProfileLabel => 'Profil bearbeiten';

  @override
  String get cropAvatarTitle => 'Profilbild zuschneiden';

  @override
  String get cropAvatarHint => 'Zum Zoomen und Verschieben ziehen';

  @override
  String get cropAndUpload => 'Hochladen';

  @override
  String get tabPlanned => 'Geplant';

  @override
  String get plannedWorkout => 'Geplantes Workout';

  @override
  String get inTarget => 'Im Ziel';

  @override
  String get belowTarget => 'Darunter';

  @override
  String get aboveTarget => 'Darüber';

  @override
  String get showTargets => 'Ziele';

  @override
  String get planned => 'Geplant';

  @override
  String get actual => 'Tatsächlich';

  @override
  String get target => 'Ziel';

  @override
  String get actualAvg => 'Ist Ø';

  @override
  String get step => 'Schritt';

  @override
  String get open => 'Offen';

  @override
  String get skipped => 'Übersprungen';

  @override
  String get intensityWarmup => 'Aufwärmen';

  @override
  String get intensityActive => 'Aktiv';

  @override
  String get intensityRest => 'Pause';

  @override
  String get intensityRecovery => 'Erholung';

  @override
  String get intensityCooldown => 'Auslaufen';

  @override
  String get intensityInterval => 'Intervall';

  @override
  String get heatmap => 'Heatmap';

  @override
  String get colorMode => 'Farbmodus';

  @override
  String get colorModeFire => 'Feuer';

  @override
  String get colorModeOcean => 'Ozean';

  @override
  String get colorModeSport => 'Nach Sportart';

  @override
  String get intensity => 'Intensität';

  @override
  String get showStartPoints => 'Startpunkte anzeigen';

  @override
  String get includeIndoor => 'Indoor-Workouts einschließen';

  @override
  String get fitToTracks => 'Auf Tracks zentrieren';

  @override
  String workoutsAtThisSpot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Workouts führen hier vorbei',
      one: '1 Workout an dieser Stelle',
    );
    return '$_temp0';
  }

  @override
  String get noTracksFound => 'Keine GPS-Tracks für diese Filter gefunden';

  @override
  String get yearToDate => 'Dieses Jahr';

  @override
  String get days30 => '30 Tage';

  @override
  String get auto => 'Automatisch';

  @override
  String get activeDays => 'Aktive Tage';

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String get longestStreak => 'Längste Serie';

  @override
  String get sportBreakdown => 'Sportarten-Verteilung';

  @override
  String get activityConsistency => 'Aktivitäts-Konstanz';

  @override
  String get weekdayDistribution => 'Wochentags-Verteilung';

  @override
  String get yearlyComparison => 'Jahresvergleich';

  @override
  String get activeEquipment => 'Aktive Ausrüstung';

  @override
  String get measurementsTrend => 'Messwerte-Verlauf';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get equipmentSubtitle => 'Ausrüstung & Standard-Sportarten verwalten';

  @override
  String get addEquipment => 'Ausrüstung hinzufügen';

  @override
  String get editEquipment => 'Ausrüstung bearbeiten';

  @override
  String get deleteEquipment => 'Ausrüstung löschen';

  @override
  String deleteEquipmentConfirm(String name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String get defaultForWorkoutTypes => 'Standard für Sportarten';

  @override
  String get filterWorkoutTypes => 'Sportarten filtern...';

  @override
  String get clearAll => 'Alle entfernen';

  @override
  String get active => 'Aktiv';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get usageStats => 'Nutzungsstatistiken';

  @override
  String get lastUsed => 'Zuletzt verwendet';

  @override
  String get noEquipmentFound => 'Keine Ausrüstung gefunden';

  @override
  String get equipmentSaved => 'Ausrüstung gespeichert';

  @override
  String get equipmentDeleted => 'Ausrüstung gelöscht';

  @override
  String purgeMetricsAndFileOnSave(String metrics) {
    return '$metrics und Originaldatei beim Speichern dauerhaft löschen';
  }

  @override
  String get purgeFileOnSave =>
      'Originaldatei beim Speichern dauerhaft löschen';

  @override
  String purgeMetricsOnSave(String metrics) {
    return '$metrics-Daten beim Speichern dauerhaft löschen';
  }

  @override
  String get mapColorSolid => 'Route';

  @override
  String get mapColorGrade => 'Steigung';

  @override
  String get mapOverlays => 'Karten-Overlays';

  @override
  String get mapShowSplits => 'Distanz-Splits';

  @override
  String get mapShowArrows => 'Richtungspfeile';

  @override
  String get map3DPitch => '3D-Ansicht';

  @override
  String get mapShowProfile => 'Profil-Slider';
}
