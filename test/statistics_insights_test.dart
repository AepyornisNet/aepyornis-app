import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/ui/statistic/overview/view_models/statistic_overview_viewmodel.dart';

class _FakeStatsRepository extends Fake implements StatisticsRepository {
  String? lastStatsType;
  String? lastStatsPer;
  String? lastInsightsType;

  @override
  Future<Result<StatisticsResponse>> getStatistics({
    String? since,
    String? per,
    String? workoutType,
  }) async {
    lastStatsType = workoutType;
    lastStatsPer = per;
    return Success(
      StatisticsResponse.fromJson({
        'user_id': 1,
        'bucket_format': 'YYYY-MM',
        'buckets': {
          if (workoutType == null || workoutType == 'running')
            'running': {
              'workout_type': 'running',
              'buckets': {
                '2026-12': {
                  'bucket': '2026-12',
                  'workouts': 5,
                  'duration_seconds': 14400.0,
                  'distance': 45000.0,
                  'up': 650.0,
                  'down': 640.0,
                  'average_heart_rate': 152.0,
                  'average_power': 240.0,
                  'average_cadence': 174.0,
                },
              },
            },
          if (workoutType == null || workoutType == 'cycling')
            'cycling': {
              'workout_type': 'cycling',
              'buckets': {
                '2026-12': {
                  'bucket': '2026-12',
                  'workouts': 3,
                  'duration_seconds': 18000.0,
                  'distance': 120000.0,
                  'up': 1200.0,
                },
              },
            },
        },
      }),
    );
  }

  @override
  Future<Result<StatisticsInsights>> getStatisticsInsights({
    String? since,
    String? workoutType,
  }) async {
    lastInsightsType = workoutType;
    return Success(
      StatisticsInsights.fromJson({
        'current': {
          'workouts': 8,
          'distance': 165000.0,
          'duration_seconds': 32400.0,
          'up': 1850.0,
          'active_days': 7,
        },
        'previous': {
          'workouts': 6,
          'distance': 120000.0,
          'duration_seconds': 25000.0,
          'up': 1200.0,
          'active_days': 5,
        },
        'current_streak_days': 4,
        'longest_streak_days': 12,
        'daily_activity': [
          {
            'date': '2026-12-25',
            'workouts': 1,
            'distance': 10000.0,
            'duration_seconds': 3000.0,
            'up': 120.0,
          },
        ],
        'weekday_totals': [
          {
            'weekday': 0,
            'workouts': 3,
            'distance': 30000.0,
            'duration_seconds': 9000.0,
            'up': 300.0,
          },
        ],
        'yearly_comparison': [
          {
            'year': 2026,
            'months': [
              {
                'month': 12,
                'workouts': 8,
                'distance': 165000.0,
                'duration_seconds': 32400.0,
                'up': 1850.0,
              },
            ],
          },
        ],
        'active_equipment': [
          {
            'id': 3,
            'name': 'Road Bike',
            'workouts': 3,
            'distance': 120000.0,
            'duration_seconds': 18000.0,
          },
        ],
      }),
    );
  }

  @override
  Future<Result<List<WorkoutRecord>>> getRecords({String? handle}) async =>
      const Success([]);
}

void main() {
  group('Statistics Insights & Expanded Buckets', () {
    test('ApiClient.getStatistics passes workout_type and parses new metrics',
        () async {
      Uri? statsUri;
      Uri? insightsUri;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/statistics') {
          statsUri = request.url;
          return http.Response(
            jsonEncode({
              'results': {
                'user_id': 1,
                'bucket_format': 'YYYY-MM',
                'buckets': {
                  'running': {
                    'workout_type': 'running',
                    'buckets': {
                      '2026-12': {
                        'bucket': '2026-12',
                        'workouts': 4,
                        'duration_seconds': 7200.0,
                        'distance': 20000.0,
                        'up': 350.0,
                        'down': 345.0,
                        'repetitions': 120,
                        'weight': 500.0,
                        'average_heart_rate': 148.5,
                        'average_power': 260.0,
                        'average_cadence': 176.0,
                      },
                    },
                  },
                },
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/statistics/insights') {
          insightsUri = request.url;
          return http.Response(
            jsonEncode({
              'results': {
                'current': {
                  'workouts': 4,
                  'distance': 20000.0,
                  'duration_seconds': 7200.0,
                  'up': 350.0,
                  'active_days': 4,
                },
                'current_streak_days': 2,
                'longest_streak_days': 9,
                'daily_activity': [],
                'weekday_totals': [],
                'yearly_comparison': [],
                'active_equipment': [],
              },
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final statsRes = await client.getStatistics(
        since: 'ytd',
        per: 'week',
        workoutType: 'running',
      );
      expect(statsUri?.queryParameters['since'], 'ytd');
      expect(statsUri?.queryParameters['per'], 'week');
      expect(statsUri?.queryParameters['workout_type'], 'running');

      final bucket =
          statsRes.getOrThrow().buckets!['running']!.buckets!['2026-12']!;
      expect(bucket.up, 350.0);
      expect(bucket.down, 345.0);
      expect(bucket.repetitions, 120);
      expect(bucket.weight, 500.0);
      expect(bucket.averageHeartRate, 148.5);
      expect(bucket.averagePower, 260.0);
      expect(bucket.averageCadence, 176.0);

      final insightsRes = await client.getStatisticsInsights(
        since: 'ytd',
        workoutType: 'running',
      );
      expect(insightsUri?.queryParameters['since'], 'ytd');
      expect(insightsUri?.queryParameters['workout_type'], 'running');
      expect(insightsRes.getOrThrow().current.activeDays, 4);
      expect(insightsRes.getOrThrow().longestStreakDays, 9);
    });

    test(
        'StatisticOverviewViewModel resolves auto per and preserves sport types',
        () async {
      expect(StatisticOverviewViewModel.resolvePer('auto', '7 days'), 'day');
      expect(StatisticOverviewViewModel.resolvePer('auto', '30 days'), 'day');
      expect(StatisticOverviewViewModel.resolvePer('auto', 'ytd'), 'week');
      expect(StatisticOverviewViewModel.resolvePer('auto', '1 year'), 'month');
      expect(StatisticOverviewViewModel.resolvePer('auto', 'forever'), 'year');
      expect(StatisticOverviewViewModel.resolvePer('week', '1 year'), 'week');

      final repo = _FakeStatsRepository();
      final vm = StatisticOverviewViewModel(statisticsRepository: repo);

      await vm.loadData();
      expect(repo.lastStatsPer, 'month');
      expect(
          vm.availableWorkoutTypes, containsAll(['all', 'running', 'cycling']));
      expect(vm.insights?.currentStreakDays, 4);

      vm.setWorkoutType('running');
      await Future<void>.delayed(Duration.zero);
      expect(repo.lastStatsType, 'running');
      expect(repo.lastInsightsType, 'running');
      // Full sport list stays available even when filtered to running
      expect(
          vm.availableWorkoutTypes, containsAll(['all', 'running', 'cycling']));
    });
  });
}
