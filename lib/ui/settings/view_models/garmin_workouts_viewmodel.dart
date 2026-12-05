import 'package:flutter/foundation.dart';
import 'package:flutter_command/flutter_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';

class GarminWorkoutItem {
  GarminWorkoutItem({
    required this.activity,
    required this.isSynced,
    this.isSyncing = false,
    this.errorMessage,
  });

  final GarminActivity activity;
  bool isSynced;
  bool isSyncing;
  String? errorMessage;
}

class GarminWorkoutsViewModel extends ChangeNotifier {
  GarminWorkoutsViewModel({
    required GarminConnectService garminService,
    required GarminStorageService garminStorage,
    required WorkoutRepository workoutRepository,
    required ApiClient apiClient,
  })  : _garminService = garminService,
        _garminStorage = garminStorage,
        _workoutRepository = workoutRepository,
        _apiClient = apiClient {
    loadWorkouts = Command.createAsyncNoParam(_loadWorkouts, initialValue: []);
    syncWorkout = Command.createAsync(_syncWorkout, initialValue: null);
    syncAll = Command.createAsyncNoParam(_syncAll, initialValue: null);
  }

  final GarminConnectService _garminService;
  final GarminStorageService _garminStorage;
  final WorkoutRepository _workoutRepository;
  final ApiClient _apiClient;

  List<GarminWorkoutItem> workouts = [];
  int daysToLoad = 14;

  late Command<void, List<GarminWorkoutItem>> loadWorkouts;
  late Command<GarminWorkoutItem, Result<void>?> syncWorkout;
  late Command<void, Result<int>?> syncAll;

  Future<List<GarminWorkoutItem>> _loadWorkouts() async {
    final cutoff = DateTime.now().subtract(Duration(days: daysToLoad));
    final activities = await _garminService.listActivities(limit: 50);
    final recentActivities =
        activities.where((a) => !a.startTime.isBefore(cutoff)).toList();

    final syncedIds = await _garminStorage.getSyncedActivityIds();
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

    final items = <GarminWorkoutItem>[];
    for (final activity in recentActivities) {
      if (syncedIds.contains(activity.activityId) ||
          isActivityAlreadySynced(activity, existingWorkouts)) {
        continue;
      }
      items.add(GarminWorkoutItem(activity: activity, isSynced: false));
    }

    workouts = items;
    notifyListeners();
    return items;
  }

  static bool isActivityAlreadySynced(
    GarminActivity activity,
    List<Workout> existingWorkouts,
  ) {
    final activityStart = activity.startTime.toUtc();
    final activityDurSec = activity.durationSeconds.round();

    for (final w in existingWorkouts) {
      final wStart = w.date.toUtc();
      final diffSeconds = (wStart.difference(activityStart)).inSeconds.abs();
      if (diffSeconds <= 120) {
        final wDurSec = w.totalDuration;
        if (wDurSec == 0 || (wDurSec - activityDurSec).abs() <= 10) {
          return true;
        }
      }
    }
    return false;
  }

  Future<Result<void>> _syncWorkout(GarminWorkoutItem item) async {
    if (item.isSyncing || item.isSynced) {
      return const Success(0);
    }

    item.isSyncing = true;
    item.errorMessage = null;
    notifyListeners();

    try {
      final downloaded =
          await _garminService.downloadActivityFile(item.activity.activityId);

      final result = await _apiClient.uploadWorkoutFile(
        bytes: downloaded.bytes,
        filename: downloaded.filename,
      );

      if (result.isSuccess()) {
        await _garminStorage.markActivitySynced(item.activity.activityId);
        item.isSynced = true;
        item.isSyncing = false;
        notifyListeners();
        return const Success(0);
      } else {
        final err = result.exceptionOrNull();
        item.errorMessage = err?.toString() ?? 'Upload failed';
        item.isSyncing = false;
        notifyListeners();
        return Failure(err ?? Exception('Upload failed'));
      }
    } on Exception catch (e) {
      item.errorMessage = e.toString();
      item.isSyncing = false;
      notifyListeners();
      return Failure(e);
    } catch (e) {
      item.errorMessage = e.toString();
      item.isSyncing = false;
      notifyListeners();
      return Failure(Exception(e.toString()));
    }
  }

  Future<Result<int>> _syncAll() async {
    var count = 0;
    for (final item in workouts) {
      if (!item.isSynced) {
        final res = await _syncWorkout(item);
        if (res.isSuccess()) {
          count++;
        }
      }
    }
    return Success(count);
  }
}
