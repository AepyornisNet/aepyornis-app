import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:result_dart/result_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';
import 'package:aepyornis_app/data/services/api/model/api_response/api_response.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/data/services/workout_sync_inbox_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';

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
  _FakeGarminService()
      : super(storage: GarminStorageService(store: _InMemoryStore()));

  @override
  Future<GarminDownloadedFile> downloadActivityFile(int activityId) async =>
      GarminDownloadedFile(
        bytes: Uint8List.fromList([1, 2, 3]),
        filename: 'g_$activityId.fit',
      );
}

class _DuplicateUploadApiClient extends ApiClient {
  @override
  Future<Result<Workout>> uploadWorkoutFile({
    required List<int> bytes,
    required String filename,
    String? type,
    String? notes,
  }) async =>
      const Failure(
        ApiException(
          statusCode: 409,
          errors: ['Workout already exists'],
          errorCodes: [ApiErrorCodes.workoutAlreadyExists],
        ),
      );
}

class _FakeWorkoutRepo implements WorkoutRepository {
  @override
  Future<Result<void>> updateWorkouts() async => const Success(0);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHealthConnectService extends HealthConnectService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ApiException', () {
    test('parses errors and error_codes from JSON response', () {
      final response = http.Response(
        jsonEncode({
          'results': null,
          'errors': ['Workout already exists'],
          'error_codes': ['workout_already_exists'],
        }),
        409,
      );

      final ex = ApiException.fromResponse(response);
      expect(ex.statusCode, 409);
      expect(ex.errors, ['Workout already exists']);
      expect(ex.errorCodes, ['workout_already_exists']);
      expect(ex.isWorkoutAlreadyExists, isTrue);
      expect(ex.hasErrorCode('other_code'), isFalse);
      expect(ex.message, 'Workout already exists');
      expect(ex.toString(), 'Workout already exists');
    });

    test('joins multiple errors and falls back gracefully on non-JSON bodies',
        () {
      final multi = http.Response(
        jsonEncode({
          'errors': ['First error', 'Second error'],
          'error_codes': [],
        }),
        400,
      );
      expect(
        ApiException.fromResponse(multi).message,
        'First error\nSecond error',
      );

      final empty = http.Response('', 502);
      expect(
        ApiException.fromResponse(empty).message,
        'Request failed (502)',
      );

      final html = http.Response('<html>Bad Gateway</html>', 502);
      expect(
        ApiException.fromResponse(html, fallbackMessage: 'Server error')
            .message,
        'Server error',
      );
    });
  });

  group('ApiResponse.fromJson', () {
    test('returns Failure(ApiException) preserving error_codes', () {
      final res = ApiResponse.fromJson<Object, dynamic>(
        {
          'results': [],
          'errors': ['Duplicate workout'],
          'error_codes': ['workout_already_exists'],
        },
        (raw) => raw as Object,
      );

      expect(res.isError(), isTrue);
      final err = res.exceptionOrNull();
      expect(err, isNotNull);
      expect(err!.isWorkoutAlreadyExists, isTrue);
      expect(err.message, 'Duplicate workout');
    });
  });

  group('WorkoutSyncInboxService duplicate handling', () {
    test('treats workout_already_exists as synced and stores Garmin ID',
        () async {
      final garminStorage = GarminStorageService(store: _InMemoryStore());
      final inbox = WorkoutSyncInboxService(
        healthConnectService: _FakeHealthConnectService(),
        garminService: _FakeGarminService(),
        garminStorage: garminStorage,
        workoutRepository: _FakeWorkoutRepo(),
        sharedPreferencesService: SharedPreferencesService(),
        apiClient: _DuplicateUploadApiClient(),
      );

      final item = PendingWorkoutItem.garmin(
        activity: GarminActivity(
          activityId: 42,
          activityName: 'Duplicate Run',
          activityTypeKey: 'running',
          startTime: DateTime.utc(2026, 12, 15, 8, 0),
          durationSeconds: 1800,
        ),
      );

      final result = await inbox.syncPendingWorkout(item);
      expect(result.isSuccess(), isTrue);
      expect(await garminStorage.getSyncedActivityIds(), contains(42));
    });
  });
}
