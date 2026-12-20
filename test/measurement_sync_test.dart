import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:result_dart/result_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/measurement_sync_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/ui/settings/view_models/garmin_settings_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/view_models/settings_viewmodel.dart';

class _FakeMeasurementRepository implements MeasurementRepository {
  _FakeMeasurementRepository({List<Measurement>? initial})
      : existing = List.of(initial ?? []);

  final List<Measurement> existing;
  final List<Map<String, dynamic>> upserts = [];

  @override
  Future<Result<Measurement>> getMeasurement({required DateTime date}) async {
    return Failure(Exception('not_implemented'));
  }

  @override
  Future<Result<List<Measurement>>> getMeasurementsBetween({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    return Success(existing);
  }

  @override
  Future<Result<void>> updateMeasurements() async => const Success(0);

  @override
  Future<Result<void>> upsertMeasurement({
    required DateTime date,
    int? steps,
    double? weightKg,
    double? heightCm,
    double? ftp,
    int? restingHeartRate,
    int? maxHeartRate,
  }) async {
    upserts.add({
      'date': DateFormat('yyyy-MM-dd').format(date),
      'steps': steps,
      'weightKg': weightKg,
      'heightCm': heightCm,
      'ftp': ftp,
      'restingHeartRate': restingHeartRate,
      'maxHeartRate': maxHeartRate,
    });
    return const Success(0);
  }

  @override
  Future<Result<void>> deleteMeasurement(String date) async => const Success(0);
}

class _FakeHealthConnectService extends HealthConnectService {
  bool ready = true;
  bool granted = true;
  bool bgGranted = true;
  int requestPermissionsCalls = 0;
  int requestBgPermissionsCalls = 0;
  final Map<String, DailyHealthMetrics> metricsByDate = {};

  @override
  Future<bool> isReady() async => ready;

  @override
  Future<bool> hasPermissions() async => granted;

  @override
  Future<bool> requestPermissions() async {
    requestPermissionsCalls++;
    return granted;
  }

  @override
  Future<bool> hasBackgroundReadPermission() async => bgGranted;

  @override
  Future<bool> requestBackgroundReadPermission() async {
    requestBgPermissionsCalls++;
    return bgGranted;
  }

  @override
  Future<DailyHealthMetrics?> readDailyMetrics(DateTime date) async {
    final key = DateFormat('yyyy-MM-dd').format(date);
    return metricsByDate[key];
  }
}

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

class _FakeGarminConnectService extends GarminConnectService {
  _FakeGarminConnectService()
      : super(storage: GarminStorageService(store: _InMemoryStore()));

  bool connected = true;
  Map<String, double> weights = {};
  Map<String, GarminDailySummary> summaries = {};

  @override
  Future<bool> isConnected() async => connected;

  @override
  Future<void> disconnect() async {
    connected = false;
  }

  @override
  Future<Map<String, double>> getWeightRange(
    DateTime startDate,
    DateTime endDate,
  ) async =>
      weights;

  @override
  Future<GarminDailySummary?> getDailySummary(DateTime date) async {
    final key = DateFormat('yyyy-MM-dd').format(date);
    return summaries[key];
  }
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('SharedPreferencesService auto-sync flags', () {
    test('default to false and persist updates', () async {
      final prefs = SharedPreferencesService();

      expect(await prefs.getAutoSyncHealthMeasurements(), isFalse);
      expect(await prefs.getAutoSyncGarminMeasurements(), isFalse);

      await prefs.setAutoSyncHealthMeasurements(true);
      await prefs.setAutoSyncGarminMeasurements(true);

      expect(await prefs.getAutoSyncHealthMeasurements(), isTrue);
      expect(await prefs.getAutoSyncGarminMeasurements(), isTrue);
    });
  });

  group('MeasurementSyncService', () {
    test(
        'syncHealthMeasurements skips existing dates and interactive prompt when backgrounded',
        () async {
      final today = DateTime.now();
      final startOfToday = DateTime(today.year, today.month, today.day);
      final yesterday = startOfToday.subtract(const Duration(days: 1));
      final todayKey = DateFormat('yyyy-MM-dd').format(startOfToday);
      final yesterdayKey = DateFormat('yyyy-MM-dd').format(yesterday);

      final repo = _FakeMeasurementRepository(
        initial: [
          Measurement(date: todayKey, steps: 1000, weight: null, height: null),
        ],
      );
      final health = _FakeHealthConnectService()
        ..metricsByDate[todayKey] = DailyHealthMetrics(
          date: startOfToday,
          steps: 5000,
        )
        ..metricsByDate[yesterdayKey] = DailyHealthMetrics(
          date: yesterday,
          steps: 8500,
          weightKg: 71.2,
        );

      final service = MeasurementSyncService(
        measurementRepository: repo,
        healthConnectService: health,
        garminService: _FakeGarminConnectService(),
        sharedPreferencesService: SharedPreferencesService(),
      );

      final result = await service.syncHealthMeasurements(
        2,
        allowInteractivePrompt: false,
        refreshCache: false,
      );

      expect(result.getOrNull(), 1);
      expect(repo.upserts.length, 1);
      expect(repo.upserts.first['date'], yesterdayKey);
      expect(repo.upserts.first['steps'], 8500);
      expect(health.requestPermissionsCalls, 0);

      // Does not prompt when permissions are missing in background mode
      health.granted = false;
      final deniedResult = await service.syncHealthMeasurements(
        2,
        allowInteractivePrompt: false,
        refreshCache: false,
      );
      expect(deniedResult.isError(), isTrue);
      expect(health.requestPermissionsCalls, 0);
    });

    test('syncGarminMeasurements skips existing dates and saves missing days',
        () async {
      final today = DateTime.now();
      final startOfToday = DateTime(today.year, today.month, today.day);
      final yesterday = startOfToday.subtract(const Duration(days: 1));
      final todayKey = DateFormat('yyyy-MM-dd').format(startOfToday);
      final yesterdayKey = DateFormat('yyyy-MM-dd').format(yesterday);

      final repo = _FakeMeasurementRepository(
        initial: [
          Measurement(date: todayKey, steps: 2000, weight: null, height: null),
        ],
      );
      final garmin = _FakeGarminConnectService()
        ..weights = {yesterdayKey: 70.5}
        ..summaries[yesterdayKey] = GarminDailySummary(
          date: yesterdayKey,
          steps: 9000,
          restingHeartRate: 54,
        );

      final service = MeasurementSyncService(
        measurementRepository: repo,
        healthConnectService: _FakeHealthConnectService(),
        garminService: garmin,
        sharedPreferencesService: SharedPreferencesService(),
      );

      final result =
          await service.syncGarminMeasurements(2, refreshCache: false);
      expect(result.getOrNull(), 1);
      expect(repo.upserts.length, 1);
      expect(repo.upserts.first['date'], yesterdayKey);
      expect(repo.upserts.first['steps'], 9000);
      expect(repo.upserts.first['weightKg'], 70.5);
      expect(repo.upserts.first['restingHeartRate'], 54);
    });
  });

  group('Auto-sync ViewModel toggles', () {
    test('GarminSettingsViewModel persists toggle and clears on disconnect',
        () async {
      final prefs = SharedPreferencesService();
      final garmin = _FakeGarminConnectService();
      final vm = GarminSettingsViewModel(
        garminService: garmin,
        measurementRepository: _FakeMeasurementRepository(),
        sharedPreferencesService: prefs,
      );
      await vm.loadConnectionStatus();
      expect(vm.isConnected, isTrue);
      expect(vm.isAutoSyncEnabled, isFalse);

      await vm.setAutoSync.runAsync(true);
      expect(vm.isAutoSyncEnabled, isTrue);
      expect(await prefs.getAutoSyncGarminMeasurements(), isTrue);

      await vm.disconnect.runAsync();
      expect(vm.isConnected, isFalse);
      expect(vm.isAutoSyncEnabled, isFalse);
      expect(await prefs.getAutoSyncGarminMeasurements(), isFalse);
    });

    test(
        'SettingsViewModel requests background read permission for Health Connect',
        () async {
      final prefs = SharedPreferencesService();
      await prefs.setSyncHealthConnect(true);
      final health = _FakeHealthConnectService()..bgGranted = false;
      final vm = SettingsViewModel(
        authRepository: _FakeAuthRepository(),
        sharedPreferencesService: prefs,
        healthConnectService: health,
        measurementRepository: _FakeMeasurementRepository(),
      );
      await vm.loadHealthStatus();

      final deniedRes = await vm.setHealthAutoSync.runAsync(true);
      expect(deniedRes?.isError(), isTrue);
      expect(vm.isHealthAutoSyncEnabled, isFalse);
      expect(health.requestBgPermissionsCalls, 1);

      health.bgGranted = true;
      final okRes = await vm.setHealthAutoSync.runAsync(true);
      expect(okRes?.isSuccess(), isTrue);
      expect(vm.isHealthAutoSyncEnabled, isTrue);
      expect(await prefs.getAutoSyncHealthMeasurements(), isTrue);
    });
  });
}
