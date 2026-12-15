import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/settings/view_models/garmin_workouts_viewmodel.dart';

class InMemoryGarminStore implements SecureKeyValueStore {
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

class _RecordedQuery {
  _RecordedQuery({
    required this.start,
    required this.limit,
    this.startDate,
    this.endDate,
    this.activityType,
    this.search,
  });

  final int start;
  final int limit;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? activityType;
  final String? search;
}

class _PagedFakeGarminService extends GarminConnectService {
  _PagedFakeGarminService({required this.handler})
      : super(storage: GarminStorageService(store: InMemoryGarminStore()));

  final List<GarminActivity> Function(_RecordedQuery query) handler;
  final List<_RecordedQuery> queries = [];

  @override
  Future<List<GarminActivity>> listActivities({
    int start = 0,
    int limit = 50,
    DateTime? startDate,
    DateTime? endDate,
    String? activityType,
    String? search,
  }) async {
    final query = _RecordedQuery(
      start: start,
      limit: limit,
      startDate: startDate,
      endDate: endDate,
      activityType: activityType,
      search: search,
    );
    queries.add(query);
    return handler(query);
  }
}

class _FakeWorkoutRepo implements WorkoutRepository {
  @override
  Future<Result<List<Workout>>> getWorkoutsPage({
    int page = 1,
    int limit = 20,
  }) async =>
      const Success([]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeApiClient extends ApiClient {}

void main() {
  group('GarminConnectService', () {
    test('exchanges Personal API key for JWT and caches token', () async {
      final storage = GarminStorageService(store: InMemoryGarminStore());
      var tokenCalls = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.path ==
            '/personalapitoken-service/personal-api/personal-api-key/token') {
          tokenCalls++;
          expect(request.method, 'POST');
          expect(request.headers['authorization'], 'ApiKey my-garmin-key');
          return http.Response(
            jsonEncode({'access_token': 'jwt_garmin_1', 'expires_in': 3600}),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final service = GarminConnectService(
        storage: storage,
        httpClient: mockHttp,
        clock: () => DateTime.utc(2026, 12, 5, 12, 0),
      );

      await service.connect('my-garmin-key');
      expect(await service.isConnected(), isTrue);
      expect(await storage.getApiKey(), 'my-garmin-key');
      expect((await storage.getCachedToken())?.accessToken, 'jwt_garmin_1');
      expect(tokenCalls, 1);

      await service.disconnect();
      expect(await service.isConnected(), isFalse);
      expect(await storage.getCachedToken(), isNull);
    });

    test('re-exchanges API key on 401 and downloads .zip or .fit activity file',
        () async {
      final storage = GarminStorageService(store: InMemoryGarminStore());
      await storage.saveApiKey('my-garmin-key');
      await storage.saveCachedToken(
        GarminCachedToken(
          accessToken: 'stale_jwt',
          expiresAt: DateTime.utc(2026, 12, 5, 18, 0),
        ),
      );

      var tokenCalls = 0;
      var activityCalls = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.path ==
            '/personalapitoken-service/personal-api/personal-api-key/token') {
          tokenCalls++;
          return http.Response('fresh_jwt_string', 200);
        }
        if (request.url.path ==
            '/activitylist-service/activities/search/activities') {
          activityCalls++;
          if (request.headers['authorization'] == 'Bearer stale_jwt') {
            return http.Response('Unauthorized', 401);
          }
          expect(request.headers['authorization'], 'Bearer fresh_jwt_string');
          return http.Response(
            jsonEncode([
              {
                'activityId': 123456,
                'activityName': 'Morning Run',
                'activityType': {'typeKey': 'running'},
                'startTimeGMT': '2026-12-05 08:00:00',
                'duration': 1800.0,
                'distance': 5000.0,
                'calories': 350.0,
              }
            ]),
            200,
          );
        }
        if (request.url.path == '/download-service/files/activity/123456') {
          expect(request.headers['authorization'], 'Bearer fresh_jwt_string');
          return http.Response.bytes([0x50, 0x4B, 0x03, 0x04], 200);
        }
        return http.Response('Not found', 404);
      });

      final service = GarminConnectService(
        storage: storage,
        httpClient: mockHttp,
        clock: () => DateTime.utc(2026, 12, 5, 12, 0),
      );

      final activities = await service.listActivities();
      expect(activities, hasLength(1));
      expect(activities.first.activityId, 123456);
      expect(activities.first.activityName, 'Morning Run');
      expect(tokenCalls, 1);
      expect(activityCalls, 2);

      final file = await service.downloadActivityFile(123456);
      expect(file.filename, 'garmin_123456.zip');
      expect(file.bytes, [0x50, 0x4B, 0x03, 0x04]);
    });

    test('parses daily summary and weight range (grams to kg)', () async {
      final storage = GarminStorageService(store: InMemoryGarminStore());
      await storage.saveApiKey('my-garmin-key');
      await storage.saveCachedToken(
        GarminCachedToken(
          accessToken: 'valid_jwt',
          expiresAt: DateTime.utc(2026, 12, 5, 18, 0),
        ),
      );

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/usersummary-service/usersummary/daily') {
          expect(request.url.queryParameters['calendarDate'], '2026-12-05');
          return http.Response(
            jsonEncode({'totalSteps': 9876, 'restingHeartRate': 52}),
            200,
          );
        }
        if (request.url.path ==
            '/weight-service/weight/range/2026-12-01/2026-12-05') {
          return http.Response(
            jsonEncode({
              'dailyWeightSummaries': [
                {
                  'summaryDate': '2026-12-05',
                  'latestWeight': {'weight': 72400},
                }
              ],
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final service = GarminConnectService(
        storage: storage,
        httpClient: mockHttp,
        clock: () => DateTime.utc(2026, 12, 5, 12, 0),
      );

      final summary = await service.getDailySummary(DateTime(2026, 12, 5));
      expect(summary?.steps, 9876);
      expect(summary?.restingHeartRate, 52);

      final weights = await service.getWeightRange(
        DateTime(2026, 12, 1),
        DateTime(2026, 12, 5),
      );
      expect(weights['2026-12-05'], 72.4);
    });

    test('forwards pagination and filter query parameters to listActivities',
        () async {
      final storage = GarminStorageService(store: InMemoryGarminStore());
      await storage.saveApiKey('my-garmin-key');
      await storage.saveCachedToken(
        GarminCachedToken(
          accessToken: 'valid_jwt',
          expiresAt: DateTime.utc(2026, 12, 5, 18, 0),
        ),
      );

      Map<String, String>? capturedParams;
      final mockHttp = MockClient((request) async {
        if (request.url.path ==
            '/activitylist-service/activities/search/activities') {
          capturedParams = request.url.queryParameters;
          return http.Response(jsonEncode([]), 200);
        }
        return http.Response('Not found', 404);
      });

      final service = GarminConnectService(
        storage: storage,
        httpClient: mockHttp,
        clock: () => DateTime.utc(2026, 12, 5, 12, 0),
      );

      await service.listActivities(
        start: 50,
        limit: 25,
        startDate: DateTime(2026, 1, 2),
        endDate: DateTime(2026, 6, 30),
        activityType: 'running',
        search: 'tempo',
      );

      expect(capturedParams, {
        'start': '50',
        'limit': '25',
        'startDate': '2026-01-02',
        'endDate': '2026-06-30',
        'activityType': 'running',
        'search': 'tempo',
      });

      await service.listActivities(
        start: 0,
        limit: 50,
        activityType: '  ',
        search: '',
      );

      expect(capturedParams, {
        'start': '0',
        'limit': '50',
      });
    });
  });

  group('GarminWorkoutsViewModel deduplication', () {
    test('detects already synced workout by timestamp and duration', () {
      final activity = GarminActivity(
        activityId: 99,
        activityName: 'Evening Ride',
        activityTypeKey: 'cycling',
        startTime: DateTime.utc(2026, 12, 5, 17, 0, 0),
        durationSeconds: 3600,
      );

      final matching = Workout(
        id: 1,
        name: 'Evening Ride',
        type: WorkoutType.cycling_,
        date: DateTime.utc(2026, 12, 5, 17, 0, 30),
        totalDuration: 3602,
      );
      final nonMatching = Workout(
        id: 2,
        name: 'Previous Ride',
        type: WorkoutType.cycling_,
        date: DateTime.utc(2026, 12, 4, 17, 0, 0),
        totalDuration: 3600,
      );

      expect(
        GarminWorkoutsViewModel.isActivityAlreadySynced(activity, [matching]),
        isTrue,
      );
      expect(
        GarminWorkoutsViewModel.isActivityAlreadySynced(
            activity, [nonMatching]),
        isFalse,
      );
    });
  });

  group('GarminWorkoutsViewModel pagination & filters', () {
    GarminActivity makeActivity(int id, {String type = 'running'}) =>
        GarminActivity(
          activityId: id,
          activityName: 'Activity $id',
          activityTypeKey: type,
          startTime: DateTime.utc(2026, 12, 10).subtract(Duration(days: id)),
          durationSeconds: 1800,
        );

    test('paginates with loadMore, deduplicates overlap, and updates hasMore',
        () async {
      final garmin = _PagedFakeGarminService(
        handler: (q) {
          if (q.start == 0) {
            return List.generate(50, (i) => makeActivity(i + 1));
          }
          // Return an overlapping activityId (50) plus two older activities.
          return [makeActivity(50), makeActivity(51), makeActivity(52)];
        },
      );

      final vm = GarminWorkoutsViewModel(
        garminService: garmin,
        garminStorage: GarminStorageService(store: InMemoryGarminStore()),
        workoutRepository: _FakeWorkoutRepo(),
        apiClient: _FakeApiClient(),
      );

      await vm.loadWorkouts.runAsync();
      expect(vm.workouts, hasLength(50));
      expect(vm.hasMore, isTrue);

      await vm.loadMore.runAsync();
      expect(garmin.queries.last.start, 50);
      expect(vm.workouts, hasLength(52));
      expect(vm.hasMore, isFalse);
    });

    test('resets pagination when filters change and toggles showSynced',
        () async {
      final storage = GarminStorageService(store: InMemoryGarminStore());
      await storage.markActivitySynced(1);

      final garmin = _PagedFakeGarminService(
        handler: (q) => [makeActivity(1), makeActivity(2)],
      );

      final vm = GarminWorkoutsViewModel(
        garminService: garmin,
        garminStorage: storage,
        workoutRepository: _FakeWorkoutRepo(),
        apiClient: _FakeApiClient(),
      );

      await vm.loadWorkouts.runAsync();
      expect(vm.workouts.map((w) => w.activity.activityId), [2]);

      vm.setShowSynced(true);
      await vm.loadWorkouts.runAsync();
      expect(vm.workouts.map((w) => w.activity.activityId), [1, 2]);
      expect(vm.workouts.first.isSynced, isTrue);

      vm.setActivityType('cycling');
      await vm.loadWorkouts.runAsync();
      expect(garmin.queries.last.start, 0);
      expect(garmin.queries.last.activityType, 'cycling');

      vm.setSearchQuery('tempo');
      await vm.loadWorkouts.runAsync();
      expect(garmin.queries.last.search, 'tempo');

      vm.clearFilters();
      await vm.loadWorkouts.runAsync();
      expect(vm.hasActiveFilters, isFalse);
      expect(garmin.queries.last.activityType, isNull);
      expect(garmin.queries.last.search, isNull);
      expect(vm.workouts.map((w) => w.activity.activityId), [2]);
    });
  });
}
