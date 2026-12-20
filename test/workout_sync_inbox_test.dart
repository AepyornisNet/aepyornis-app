import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:result_dart/result_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/data/services/workout_sync_inbox_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/domain/models/notification/app_notification.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/home/view_models/home_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/view_models/combined_workouts_viewmodel.dart';

class _InMemoryStore implements SecureKeyValueStore {
  final Map<String, String> _data = {};

  @override
  Future<void> delete({required String key}) async => _data.remove(key);

  @override
  Future<String?> read({required String key}) async => _data[key];

  @override
  Future<void> write({required String key, required String value}) async {
    _data[key] = value;
  }
}

class _FakeGarminService extends GarminConnectService {
  _FakeGarminService({required this.activities})
      : super(storage: GarminStorageService(store: _InMemoryStore()));

  final List<GarminActivity> activities;
  bool connected = true;

  @override
  Future<bool> isConnected() async => connected;

  @override
  Future<List<GarminActivity>> listActivities({
    int limit = 20,
    int start = 0,
    DateTime? startDate,
    DateTime? endDate,
    String? activityType,
    String? search,
  }) async =>
      activities;

  @override
  Future<GarminDownloadedFile> downloadActivityFile(
    int activityId,
  ) async =>
      GarminDownloadedFile(
        bytes: Uint8List.fromList([1, 2, 3]),
        filename: 'g_$activityId.fit',
      );
}

class _FakeWorkoutRepository implements WorkoutRepository {
  _FakeWorkoutRepository({this.existingWorkouts = const []});

  final List<Workout> existingWorkouts;

  @override
  Future<Result<List<Workout>>> getWorkoutsPage({
    int page = 1,
    int limit = 20,
  }) async =>
      Success(page == 1 ? existingWorkouts : const []);

  @override
  void addWorkout(Workout workout) {}

  @override
  Future<Result<void>> updateWorkouts() async => const Success(0);

  @override
  Future<Result<List<Workout>>> getRecentWorkouts({
    int limit = 10,
    int offset = 0,
    String scope = 'following',
    String? handle,
  }) async =>
      const Success([]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHealthConnectService extends HealthConnectService {
  @override
  Future<bool> isReady() async => false;

  @override
  Future<bool> hasPermissions() async => false;
}

class _FakeAuthRepository extends AuthRepository {
  @override
  User? get currentUser => null;

  @override
  String? get currentServerUrl => 'https://example.com';

  @override
  Future<bool> get isAuthenticated async => true;

  @override
  Future<List<String>> getKnownServerUrls() async => ['https://example.com'];

  @override
  Future<Result<void>> loginWithOAuth({required String serverUrl}) async =>
      const Success(0);

  @override
  Future<Result<void>> logout() async => const Success(0);

  @override
  Future<Result<User>> getProfile() async => Failure(Exception('not_impl'));

  @override
  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async =>
      Failure(Exception('not_impl'));

  @override
  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  }) async =>
      const Success(0);

  @override
  Future<Result<bool>> enableActivityPub() async => const Success(true);

  @override
  Future<Result<String>> refreshWorkouts() async => const Success('ok');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeMeasurementRepository implements MeasurementRepository {
  @override
  Future<Result<Measurement>> getMeasurement({required DateTime date}) =>
      Future.value(Failure(Exception('not_impl')));

  @override
  Future<Result<List<Measurement>>> getMeasurementsBetween({
    DateTime? startDate,
    DateTime? endDate,
  }) =>
      Future.value(const Success([]));

  @override
  Future<Result<void>> updateMeasurements() => Future.value(const Success(0));

  @override
  Future<Result<void>> upsertMeasurement({
    required DateTime date,
    int? steps,
    double? weightKg,
    double? heightCm,
    double? ftp,
    int? restingHeartRate,
    int? maxHeartRate,
  }) =>
      Future.value(const Success(0));

  @override
  Future<Result<void>> deleteMeasurement(String date) =>
      Future.value(const Success(0));
}

class _FakeApiClient extends ApiClient {
  @override
  Future<Result<List<AppNotification>>> getNotifications() async =>
      const Success([]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Workout Sync Inbox & Read State', () {
    test('SharedPreferencesService persists read workout IDs', () async {
      final prefs = SharedPreferencesService();
      expect(await prefs.getReadWorkoutIds(), isEmpty);

      await prefs.markWorkoutAsRead('garmin:101');
      await prefs.markWorkoutsAsRead(['hc:abc', 'garmin:102']);

      expect(
        await prefs.getReadWorkoutIds(),
        containsAll(['garmin:101', 'hc:abc', 'garmin:102']),
      );
    });

    test('WorkoutSyncInboxService filters out synced and read workouts',
        () async {
      final now = DateTime.now().toUtc();
      final prefs = SharedPreferencesService();
      await prefs.markWorkoutAsRead('garmin:2');

      final garmin = _FakeGarminService(
        activities: [
          GarminActivity(
            activityId: 1,
            activityName: 'Unread Run',
            activityTypeKey: 'running',
            startTime: now.subtract(const Duration(hours: 2)),
            durationSeconds: 1800,
          ),
          GarminActivity(
            activityId: 2,
            activityName: 'Read Run',
            activityTypeKey: 'running',
            startTime: now.subtract(const Duration(hours: 4)),
            durationSeconds: 1500,
          ),
          GarminActivity(
            activityId: 3,
            activityName: 'Already Synced Ride',
            activityTypeKey: 'cycling',
            startTime: now.subtract(const Duration(hours: 6)),
            durationSeconds: 3600,
          ),
          GarminActivity(
            activityId: 4,
            activityName: 'Old Run (10 days ago)',
            activityTypeKey: 'running',
            startTime: now.subtract(const Duration(days: 10)),
            durationSeconds: 2000,
          ),
        ],
      );

      final workoutRepo = _FakeWorkoutRepository(
        existingWorkouts: [
          Workout(
            id: 99,
            name: 'Synced Ride',
            date: now.subtract(const Duration(hours: 6)),
            totalDuration: 3600,
            type: WorkoutType.fromJson('cycling'),
          ),
        ],
      );

      final inbox = WorkoutSyncInboxService(
        healthConnectService: _FakeHealthConnectService(),
        garminService: garmin,
        garminStorage: GarminStorageService(store: _InMemoryStore()),
        workoutRepository: workoutRepo,
        sharedPreferencesService: prefs,
        apiClient: _FakeApiClient(),
      );

      final pending = await inbox.fetchPendingWorkouts(includeRead: false);
      expect(pending.length, 1);
      expect(pending.first.title, 'Unread Run');
    });

    test('CombinedWorkoutsViewModel hides workouts when marked as read',
        () async {
      final now = DateTime.now().toUtc();
      final prefs = SharedPreferencesService();
      final garmin = _FakeGarminService(
        activities: [
          GarminActivity(
            activityId: 10,
            activityName: 'Morning Run',
            activityTypeKey: 'running',
            startTime: now.subtract(const Duration(hours: 1)),
            durationSeconds: 1200,
          ),
          GarminActivity(
            activityId: 11,
            activityName: 'Evening Walk',
            activityTypeKey: 'walking',
            startTime: now.subtract(const Duration(hours: 3)),
            durationSeconds: 900,
          ),
        ],
      );

      final inbox = WorkoutSyncInboxService(
        healthConnectService: _FakeHealthConnectService(),
        garminService: garmin,
        garminStorage: GarminStorageService(store: _InMemoryStore()),
        workoutRepository: _FakeWorkoutRepository(),
        sharedPreferencesService: prefs,
        apiClient: _FakeApiClient(),
      );

      final vm = CombinedWorkoutsViewModel(
        inboxService: inbox,
        sharedPreferencesService: prefs,
      );

      await vm.loadWorkouts.runAsync();
      expect(vm.workouts.length, 2);

      await vm.markAsRead(vm.workouts.first);
      expect(vm.workouts.length, 1);
      expect(vm.workouts.first.title, 'Evening Walk');

      await vm.markAllAsRead();
      expect(vm.workouts, isEmpty);
      expect(
        await prefs.getReadWorkoutIds(),
        containsAll(['garmin:10', 'garmin:11']),
      );
    });

    test('HomeViewModel reports unread pending count and dismisses all',
        () async {
      final now = DateTime.now().toUtc();
      final prefs = SharedPreferencesService();
      final garmin = _FakeGarminService(
        activities: [
          GarminActivity(
            activityId: 20,
            activityName: 'Trail Run',
            activityTypeKey: 'running',
            startTime: now.subtract(const Duration(hours: 2)),
            durationSeconds: 2400,
          ),
        ],
      );

      final inbox = WorkoutSyncInboxService(
        healthConnectService: _FakeHealthConnectService(),
        garminService: garmin,
        garminStorage: GarminStorageService(store: _InMemoryStore()),
        workoutRepository: _FakeWorkoutRepository(),
        sharedPreferencesService: prefs,
        apiClient: _FakeApiClient(),
      );

      final homeVm = HomeViewModel(
        authRepository: _FakeAuthRepository(),
        measurementRepository: _FakeMeasurementRepository(),
        sharedPreferencesService: prefs,
        healthConnectService: _FakeHealthConnectService(),
        workoutRepository: _FakeWorkoutRepository(),
        apiClient: _FakeApiClient(),
        workoutSyncInboxService: inbox,
      );

      await homeVm.loadUnreadPendingWorkouts();
      expect(homeVm.unreadPendingWorkoutsCount, 1);
      expect(homeVm.hasPendingGarminWorkouts, isTrue);

      await homeVm.markAllPendingWorkoutsAsRead();
      expect(homeVm.unreadPendingWorkoutsCount, 0);
      expect(await prefs.getReadWorkoutIds(), contains('garmin:20'));
    });
  });
}
