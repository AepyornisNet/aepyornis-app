import 'dart:async';

import 'package:health_connector/health_connector.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/fit_exporter.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/ui/settings/view_models/garmin_workouts_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/view_models/health_workouts_viewmodel.dart';

enum WorkoutSyncSource { health, garmin }

class PendingWorkoutItem {
  PendingWorkoutItem.health({
    required HealthWorkoutItem healthItem,
    this.isRead = false,
  })  : source = WorkoutSyncSource.health,
        readKey = 'hc:${healthItem.session.id}',
        healthItem = healthItem,
        garminActivity = null,
        title = healthItem.title,
        startTime = healthItem.session.startTime,
        duration = healthItem.duration,
        distanceMeters = null,
        hasRoute = healthItem.hasRoute,
        isSynced = healthItem.isSynced,
        isSyncing = healthItem.isSyncing,
        errorMessage = healthItem.errorMessage;

  PendingWorkoutItem.garmin({
    required GarminActivity activity,
    this.isRead = false,
  })  : source = WorkoutSyncSource.garmin,
        readKey = 'garmin:${activity.activityId}',
        healthItem = null,
        garminActivity = activity,
        title = activity.activityName,
        startTime = activity.startTime.toLocal(),
        duration = activity.duration,
        distanceMeters = activity.distanceMeters,
        hasRoute = false,
        isSynced = false,
        isSyncing = false,
        errorMessage = null;

  final WorkoutSyncSource source;
  final String readKey;
  final HealthWorkoutItem? healthItem;
  final GarminActivity? garminActivity;
  final String title;
  final DateTime startTime;
  final Duration duration;
  final double? distanceMeters;
  final bool hasRoute;
  bool isRead;
  bool isSynced;
  bool isSyncing;
  String? errorMessage;
}

/// Discovers, deduplicates, and syncs pending workouts from Health Connect and Garmin Connect.
class WorkoutSyncInboxService {
  WorkoutSyncInboxService({
    required HealthConnectService healthConnectService,
    required GarminConnectService garminService,
    required GarminStorageService garminStorage,
    required WorkoutRepository workoutRepository,
    required SharedPreferencesService sharedPreferencesService,
    required ApiClient apiClient,
  })  : _healthConnectService = healthConnectService,
        _garminService = garminService,
        _garminStorage = garminStorage,
        _workoutRepository = workoutRepository,
        _sharedPreferencesService = sharedPreferencesService,
        _apiClient = apiClient;

  final HealthConnectService _healthConnectService;
  final GarminConnectService _garminService;
  final GarminStorageService _garminStorage;
  final WorkoutRepository _workoutRepository;
  final SharedPreferencesService _sharedPreferencesService;
  final ApiClient _apiClient;

  /// Fetches unsynced workouts across enabled integrations, sorted newest first.
  Future<List<PendingWorkoutItem>> fetchPendingWorkouts({
    int healthDays = 7,
    int garminDays = 7,
    bool includeRead = false,
  }) async {
    final now = DateTime.now();
    final healthCutoff = now.subtract(Duration(days: healthDays));
    final garminCutoff = now.subtract(Duration(days: garminDays));
    final oldestCutoff =
        healthCutoff.isBefore(garminCutoff) ? healthCutoff : garminCutoff;

    final readIds = await _sharedPreferencesService.getReadWorkoutIds();
    final existingWorkouts = await _fetchServerWorkoutsSince(oldestCutoff);
    final items = <PendingWorkoutItem>[];

    // 1. Health Connect / Apple Health
    try {
      final healthEnabled =
          await _sharedPreferencesService.getSyncHealthConnect();
      if (healthEnabled &&
          await _healthConnectService.isReady() &&
          await _healthConnectService.hasPermissions()) {
        final sessions = await _healthConnectService.readExerciseSessions(
          startTime: healthCutoff,
        );
        for (final session in sessions) {
          if (_isHealthSessionSynced(session, existingWorkouts)) {
            continue;
          }
          final readKey = 'hc:${session.id}';
          final isRead = readIds.contains(readKey);
          if (!includeRead && isRead) {
            continue;
          }
          final route =
              await _healthConnectService.readExerciseRoute(session.id);
          items.add(
            PendingWorkoutItem.health(
              healthItem: HealthWorkoutItem(
                session: session,
                isSynced: false,
                route: route,
              ),
              isRead: isRead,
            ),
          );
        }
      }
    } catch (_) {
      // Keep Garmin results if Health Connect fails.
    }

    // 2. Garmin Connect
    try {
      if (await _garminService.isConnected()) {
        final activities = await _garminService.listActivities(limit: 50);
        final syncedIds = await _garminStorage.getSyncedActivityIds();
        for (final activity in activities) {
          if (activity.startTime.isBefore(garminCutoff)) {
            continue;
          }
          if (syncedIds.contains(activity.activityId) ||
              GarminWorkoutsViewModel.isActivityAlreadySynced(
                activity,
                existingWorkouts,
              )) {
            continue;
          }
          final readKey = 'garmin:${activity.activityId}';
          final isRead = readIds.contains(readKey);
          if (!includeRead && isRead) {
            continue;
          }
          items.add(
            PendingWorkoutItem.garmin(
              activity: activity,
              isRead: isRead,
            ),
          );
        }
      }
    } catch (_) {
      // Keep Health Connect results if Garmin fails.
    }

    items.sort((a, b) => b.startTime.compareTo(a.startTime));
    return items;
  }

  Future<List<Workout>> _fetchServerWorkoutsSince(DateTime cutoff) async {
    final existingWorkouts = <Workout>[];
    try {
      var page = 1;
      var hasMore = true;
      while (hasMore) {
        final repoResult =
            await _workoutRepository.getWorkoutsPage(page: page, limit: 50);
        final pageItems = repoResult.getOrDefault([]);
        if (pageItems.isEmpty) {
          break;
        }
        existingWorkouts.addAll(pageItems);
        final oldestDate = pageItems.last.date;
        if (oldestDate.isBefore(cutoff) || pageItems.length < 50) {
          hasMore = false;
        } else {
          page++;
        }
      }
    } catch (_) {}
    return existingWorkouts;
  }

  bool _isHealthSessionSynced(
    ExerciseSessionRecord session,
    List<Workout> existingWorkouts,
  ) {
    for (final w in existingWorkouts) {
      final diff = session.startTime.difference(w.date).inMinutes.abs();
      if (diff <= 3) {
        return true;
      }
    }
    return false;
  }

  Future<Result<void>> syncPendingWorkout(PendingWorkoutItem item) async {
    if (item.source == WorkoutSyncSource.health) {
      return _syncHealthWorkout(item);
    } else {
      return _syncGarminWorkout(item);
    }
  }

  Future<Result<void>> _syncHealthWorkout(PendingWorkoutItem item) async {
    final healthItem = item.healthItem;
    if (healthItem == null) {
      return Failure(Exception('Missing Health Connect session'));
    }

    final session = healthItem.session;
    final route = healthItem.route ??
        await _healthConnectService.readExerciseRoute(session.id);

    final heartRates = await _healthConnectService.readHeartRates(
      session.startTime,
      session.endTime,
    );
    final cadences = await _healthConnectService.readCadence(
      session.startTime,
      session.endTime,
    );
    final powers = await _healthConnectService.readPower(
      session.startTime,
      session.endTime,
    );
    final totalDistance = await _healthConnectService.readDistance(
      session.startTime,
      session.endTime,
    );
    final totalCalories = await _healthConnectService.readCalories(
      session.startTime,
      session.endTime,
    );

    double? fallbackDistance = totalDistance;
    if (fallbackDistance == null && session.lapEvents.isNotEmpty) {
      double sum = 0;
      var hasDist = false;
      for (final lap in session.lapEvents) {
        if (lap.distance != null) {
          sum += lap.distance!.inMeters;
          hasDist = true;
        }
      }
      if (hasDist) {
        fallbackDistance = sum;
      }
    }

    final fitBytes = FitExporter.buildFit(
      title: healthItem.title,
      exerciseType: session.exerciseType,
      startTime: session.startTime,
      endTime: session.endTime,
      locations: route?.locations ?? [],
      heartRates: heartRates,
      cadences: cadences,
      powers: powers,
      totalDistance: fallbackDistance,
      totalCalories: totalCalories,
    );

    final filename = 'workout_${session.startTime.millisecondsSinceEpoch}.fit';
    final uploadResult = await _apiClient.uploadWorkoutFile(
      bytes: fitBytes,
      filename: filename,
      type: session.exerciseType.name,
      notes: session.notes ?? '',
    );

    if (uploadResult.isSuccess()) {
      final uploadedWorkout = uploadResult.getOrNull();
      if (uploadedWorkout != null) {
        _workoutRepository.addWorkout(uploadedWorkout);
      }
      unawaited(_workoutRepository.updateWorkouts());
      return const Success(0);
    }

    final err = uploadResult.exceptionOrNull();
    if (err is ApiException && err.isWorkoutAlreadyExists) {
      unawaited(_workoutRepository.updateWorkouts());
      return const Success(0);
    }

    return Failure(
      err ?? Exception('Upload failed'),
    );
  }

  Future<Result<void>> _syncGarminWorkout(PendingWorkoutItem item) async {
    final activity = item.garminActivity;
    if (activity == null) {
      return Failure(Exception('Missing Garmin activity'));
    }

    final downloaded =
        await _garminService.downloadActivityFile(activity.activityId);
    final uploadResult = await _apiClient.uploadWorkoutFile(
      bytes: downloaded.bytes,
      filename: downloaded.filename,
    );

    if (uploadResult.isSuccess()) {
      await _garminStorage.markActivitySynced(activity.activityId);
      final uploadedWorkout = uploadResult.getOrNull();
      if (uploadedWorkout != null) {
        _workoutRepository.addWorkout(uploadedWorkout);
      }
      unawaited(_workoutRepository.updateWorkouts());
      return const Success(0);
    }

    final err = uploadResult.exceptionOrNull();
    if (err is ApiException && err.isWorkoutAlreadyExists) {
      await _garminStorage.markActivitySynced(activity.activityId);
      unawaited(_workoutRepository.updateWorkouts());
      return const Success(0);
    }

    return Failure(
      err ?? Exception('Upload failed'),
    );
  }
}
