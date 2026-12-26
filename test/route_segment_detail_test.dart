import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';
import 'package:aepyornis_app/ui/route_segments/view_models/route_segment_detail_viewmodel.dart';

class _FakeAuthRepo extends Fake implements AuthRepository {
  _FakeAuthRepo(this._user);
  final User? _user;

  @override
  User? get currentUser => _user;
}

void main() {
  group('Route Segment Detail & Workout Matches', () {
    test('Workout.fromJson deserializes route_segment_matches', () {
      final workout = Workout.fromJson({
        'id': 1,
        'name': 'Morning Ride',
        'date': '2026-12-06T08:00:00Z',
        'type': 'cycling',
        'route_segment_matches': [
          {
            'id': 10,
            'route_segment_id': 42,
            'workout_id': 1,
            'distance': 2500,
            'duration': 310,
            'route_segment': {
              'id': 42,
              'name': 'River Sprint',
              'category': 'cycling',
            },
          },
        ],
      });

      expect(workout.routeSegmentMatches.length, 1);
      final match =
          RouteSegmentMatch.fromJson(workout.routeSegmentMatches.first);
      expect(match.routeSegmentId, 42);
      expect(match.segmentName, 'River Sprint');
      expect(match.distance, 2500);
      expect(match.duration, 310);
    });

    test('RouteSegmentDetailViewModel loads detail, leaderboard, like & GPX',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/route-segments/42' &&
            request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': {
                'id': 42,
                'name': 'River Sprint',
                'visibility': 'public',
                'filename': 'river_sprint.gpx',
                'total_distance': 2500,
                'min_elevation': 400,
                'max_elevation': 450,
                'total_up': 60,
                'total_down': 10,
                'bidirectional': true,
                'circular': false,
                'match_count': 4,
                'like_count': 2,
                'has_liked': false,
                'can_edit': false,
                'can_delete': false,
                'points': [
                  {'lat': 47.3, 'lng': 8.5, 'elevation': 400},
                  {'lat': 47.31, 'lng': 8.51, 'elevation': 450},
                ],
                'stats': {
                  'total_efforts': 4,
                  'unique_athletes': 3,
                  'avg_duration': 320,
                  'avg_speed': 7.8,
                  'course_record': {
                    'workout_id': 99,
                    'workout_name': 'Fast Ride',
                    'profile_id': 1,
                    'profile_name': 'Alex',
                    'duration': 290,
                    'speed': 8.6,
                  },
                },
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/route-segments/42/matches' &&
            request.method == 'GET') {
          final sort = request.url.queryParameters['sort'] ?? 'best';
          final page = int.tryParse(
                request.url.queryParameters['page'] ?? '1',
              ) ??
              1;
          return http.Response(
            jsonEncode({
              'results': [
                {
                  'workout_id': page == 2 ? 101 : (sort == 'best' ? 99 : 100),
                  'workout_name': page == 2
                      ? 'Page 2 Ride'
                      : (sort == 'best' ? 'Fast Ride' : 'Latest Ride'),
                  'profile_name': 'Alex',
                  'distance': 2500,
                  'duration': page == 2 ? 380 : (sort == 'best' ? 290 : 350),
                  'average_speed': 8.6,
                },
              ],
              'total_pages': sort == 'best' ? 2 : 1,
              'total_count': sort == 'best' ? 2 : 1,
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/route-segments/42/like' &&
            request.method == 'POST') {
          return http.Response(
            jsonEncode({
              'results': {'liked': true, 'like_count': 3},
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/route-segments/42/download' &&
            request.method == 'GET') {
          return http.Response('<gpx></gpx>', 200);
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';
      final vm = RouteSegmentDetailViewModel(apiClient: client, segmentId: 42);

      await vm.loadSegment.runAsync();
      expect(vm.segment?.name, 'River Sprint');
      expect(vm.segment?.canEdit, isFalse);
      expect(vm.segment?.stats?.courseRecord?.workoutId, 99);
      expect(vm.matches.length, 1);
      expect(vm.matches.first.workoutId, 99);
      expect(vm.hasMoreMatches, isTrue);

      await vm.loadMoreMatches();
      expect(vm.matches.length, 2);
      expect(vm.matches.last.workoutId, 101);
      expect(vm.hasMoreMatches, isFalse);

      await vm.loadMatches(sort: 'newest');
      expect(vm.matches.length, 1);
      expect(vm.matches.first.workoutId, 100);

      await vm.toggleLike.runAsync();
      expect(vm.segment?.hasLiked, isTrue);
      expect(vm.segment?.likeCount, 3);

      final gpxRes = await vm.downloadGpx.runAsync();
      expect(utf8.decode(gpxRes!.getOrThrow()), '<gpx></gpx>');
    });

    test(
        'reply author can delete own route segment reply without segment edit permission',
        () {
      final client = ApiClient()..apiUrlProvider = () => 'https://example.com';
      final vm = RouteSegmentDetailViewModel(
        apiClient: client,
        segmentId: 42,
        authRepository: _FakeAuthRepo(const User(id: 7, admin: false)),
      );
      vm.segment = RouteSegmentDetail.fromJson({
        'id': 42,
        'name': 'River Sprint',
        'can_edit': false,
      });

      final ownReply = const WorkoutReply(id: 1, userId: 7, content: 'Nice!');
      final otherReply =
          const WorkoutReply(id: 2, userId: 99, content: 'Great');

      expect(vm.canDeleteReply(ownReply), isTrue);
      expect(vm.canDeleteReply(otherReply), isFalse);
    });
  });
}
