import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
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
}
