import 'package:flutter/foundation.dart';
import 'package:command_it/command_it.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';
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
    loadMore = Command.createAsyncNoParam(_loadMore, initialValue: []);
    syncWorkout = Command.createAsync(_syncWorkout, initialValue: null);
    syncAll = Command.createAsyncNoParam(_syncAll, initialValue: null);
  }

  static const int pageSize = 50;

  final GarminConnectService _garminService;
  final GarminStorageService _garminStorage;
  final WorkoutRepository _workoutRepository;
  final ApiClient _apiClient;

  List<GarminWorkoutItem> workouts = [];
  bool hasMore = true;
  int _nextStart = 0;

  String searchQuery = '';
  String? selectedActivityType;
  DateTime? startDate;
  DateTime? endDate;
  bool showSynced = false;

  final List<Workout> _cachedServerWorkouts = [];
  int _nextServerPage = 1;
  bool _hasMoreServerPages = true;
  final Set<int> _loadedActivityIds = {};

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty ||
      selectedActivityType != null ||
      startDate != null ||
      endDate != null ||
      showSynced;

  late Command<void, List<GarminWorkoutItem>> loadWorkouts;
  late Command<void, List<GarminWorkoutItem>> loadMore;
  late Command<GarminWorkoutItem, Result<void>?> syncWorkout;
  late Command<void, Result<int>?> syncAll;

  Future<List<GarminWorkoutItem>> _loadWorkouts() async {
    _nextStart = 0;
    hasMore = true;
    _loadedActivityIds.clear();
    _cachedServerWorkouts.clear();
    _nextServerPage = 1;
    _hasMoreServerPages = true;

    final items = await _fetchPage(reset: true);
    workouts = items;
    notifyListeners();
    return items;
  }

  Future<List<GarminWorkoutItem>> _loadMore() async {
    if (!hasMore) {
      return workouts;
    }

    final newItems = await _fetchPage(reset: false);
    if (newItems.isNotEmpty) {
      workouts = [...workouts, ...newItems];
    }
    notifyListeners();
    return workouts;
  }

  Future<List<GarminWorkoutItem>> _fetchPage({required bool reset}) async {
    final activities = await _garminService.listActivities(
      start: _nextStart,
      limit: pageSize,
      startDate: startDate,
      endDate: endDate,
      activityType: selectedActivityType,
      search: searchQuery.trim().isEmpty ? null : searchQuery.trim(),
    );

    _nextStart += activities.length;
    hasMore = activities.length == pageSize;

    if (activities.isEmpty) {
      return [];
    }

    final oldestActivityDate = activities
        .map((a) => a.startTime)
        .reduce((a, b) => a.isBefore(b) ? a : b);

    await _ensureServerWorkoutsLoadedUntil(oldestActivityDate);
    final syncedIds = await _garminStorage.getSyncedActivityIds();

    final items = <GarminWorkoutItem>[];
    for (final activity in activities) {
      if (!_loadedActivityIds.add(activity.activityId)) {
        continue;
      }

      final isAlreadySynced = syncedIds.contains(activity.activityId) ||
          isActivityAlreadySynced(activity, _cachedServerWorkouts);

      if (isAlreadySynced && !showSynced) {
        continue;
      }

      items.add(
        GarminWorkoutItem(
          activity: activity,
          isSynced: isAlreadySynced,
        ),
      );
    }

    return items;
  }

  Future<void> _ensureServerWorkoutsLoadedUntil(DateTime cutoff) async {
    try {
      while (_hasMoreServerPages) {
        if (_cachedServerWorkouts.isNotEmpty &&
            _cachedServerWorkouts.last.date.isBefore(cutoff)) {
          break;
        }
        final repoResult = await _workoutRepository.getWorkoutsPage(
          page: _nextServerPage,
          limit: pageSize,
        );
        final pageItems = repoResult.getOrDefault([]);
        if (pageItems.isEmpty) {
          _hasMoreServerPages = false;
          break;
        }
        _cachedServerWorkouts.addAll(pageItems);
        if (pageItems.length < pageSize) {
          _hasMoreServerPages = false;
        } else {
          _nextServerPage++;
        }
      }
    } catch (_) {}
  }

  void setSearchQuery(String query) {
    final trimmed = query.trim();
    if (trimmed == searchQuery) {
      return;
    }
    searchQuery = trimmed;
    notifyListeners();
    loadWorkouts.run();
  }

  void setActivityType(String? type) {
    if (type == selectedActivityType) {
      return;
    }
    selectedActivityType = type;
    notifyListeners();
    loadWorkouts.run();
  }

  void setDateRange(DateTime? start, DateTime? end) {
    if (start == startDate && end == endDate) {
      return;
    }
    startDate = start;
    endDate = end;
    notifyListeners();
    loadWorkouts.run();
  }

  void setShowSynced(bool value) {
    if (value == showSynced) {
      return;
    }
    showSynced = value;
    notifyListeners();
    loadWorkouts.run();
  }

  void clearFilters() {
    if (!hasActiveFilters) {
      return;
    }
    searchQuery = '';
    selectedActivityType = null;
    startDate = null;
    endDate = null;
    showSynced = false;
    notifyListeners();
    loadWorkouts.run();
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
        if (err is ApiException && err.isWorkoutAlreadyExists) {
          await _garminStorage.markActivitySynced(item.activity.activityId);
          item.isSynced = true;
          item.isSyncing = false;
          notifyListeners();
          return const Success(0);
        }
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
