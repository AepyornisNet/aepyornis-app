import 'package:flutter/foundation.dart';
import 'package:flutter_command/flutter_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/data/services/workout_sync_inbox_service.dart';

class CombinedWorkoutsViewModel extends ChangeNotifier {
  CombinedWorkoutsViewModel({
    required WorkoutSyncInboxService inboxService,
    required SharedPreferencesService sharedPreferencesService,
  })  : _inboxService = inboxService,
        _sharedPreferencesService = sharedPreferencesService {
    loadWorkouts = Command.createAsyncNoParam(_loadWorkouts, initialValue: []);
    syncWorkout = Command.createAsync(_syncWorkout, initialValue: null);
    syncAll = Command.createAsyncNoParam(_syncAll, initialValue: null);
  }

  final WorkoutSyncInboxService _inboxService;
  final SharedPreferencesService _sharedPreferencesService;

  List<PendingWorkoutItem> workouts = [];

  late Command<void, List<PendingWorkoutItem>> loadWorkouts;
  late Command<PendingWorkoutItem, Result<void>?> syncWorkout;
  late Command<void, Result<int>?> syncAll;

  Future<List<PendingWorkoutItem>> _loadWorkouts() async {
    final items = await _inboxService.fetchPendingWorkouts(includeRead: false);
    workouts = items;
    notifyListeners();
    return items;
  }

  Future<void> markAsRead(PendingWorkoutItem item) async {
    await _sharedPreferencesService.markWorkoutAsRead(item.readKey);
    workouts.remove(item);
    notifyListeners();
  }

  Future<void> markAllAsRead() async {
    if (workouts.isEmpty) return;
    await _sharedPreferencesService.markWorkoutsAsRead(
      workouts.map((w) => w.readKey),
    );
    workouts = [];
    notifyListeners();
  }

  Future<Result<void>> _syncWorkout(PendingWorkoutItem item) async {
    if (item.isSynced || item.isSyncing) {
      return const Success(0);
    }

    item.isSyncing = true;
    item.errorMessage = null;
    notifyListeners();

    final result = await _inboxService.syncPendingWorkout(item);
    if (result.isSuccess()) {
      await _sharedPreferencesService.markWorkoutAsRead(item.readKey);
      item.isSynced = true;
      item.isSyncing = false;
      notifyListeners();

      await Future<void>.delayed(const Duration(milliseconds: 1200));
      workouts.remove(item);
      notifyListeners();
      return const Success(0);
    }

    item.isSyncing = false;
    item.errorMessage = result.exceptionOrNull()?.toString() ?? 'Upload failed';
    notifyListeners();
    return Failure(result.exceptionOrNull() ?? Exception('Upload failed'));
  }

  Future<Result<int>> _syncAll() async {
    final unsynced = workouts.where((w) => !w.isSynced).toList();
    if (unsynced.isEmpty) {
      return const Success(0);
    }

    var syncedCount = 0;
    for (final item in unsynced) {
      final res = await _syncWorkout(item);
      if (res.isSuccess()) {
        syncedCount++;
      }
    }
    return Success(syncedCount);
  }
}
