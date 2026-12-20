import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/app_platform_file.dart';

void main() {
  group('ApiClient URL & AP endpoints', () {
    test('headersForUrl only includes auth headers for same-origin URLs', () {
      final client = ApiClient()
        ..apiUrlProvider = (() => 'https://fit.example.com')
        ..authHeaderProvider = (() => 'Bearer secret-token');

      expect(
        client.resolveUrl('/api/v2/users/alice/avatar?v=123'),
        'https://fit.example.com/api/v2/users/alice/avatar?v=123',
      );
      expect(
        client.headersForUrl('/api/v2/users/alice/avatar?v=123'),
        {'authorization': 'Bearer secret-token'},
      );
      expect(
        client.headersForUrl('https://fit.example.com/api/v2/workouts/1/file'),
        {'authorization': 'Bearer secret-token'},
      );
      expect(
        client.headersForUrl('https://remote.mastodon.social/avatars/bob.png'),
        isNull,
      );
    });

    test('unlikeWorkout sends DELETE and update/delete reply work', () async {
      final requests = <({String method, String path, String? body})>[];
      final mockHttp = MockClient((request) async {
        requests.add((
          method: request.method,
          path: request.url.path,
          body: request.body.isEmpty ? null : request.body,
        ));
        if (request.method == 'DELETE' &&
            request.url.path == '/api/v2/workouts/12/like') {
          return http.Response(
            jsonEncode({
              'results': {'workout_id': 12, 'likes_count': 0, 'liked': false}
            }),
            200,
          );
        }
        if (request.method == 'PUT' &&
            request.url.path == '/api/v2/workouts/12/replies/5') {
          return http.Response(
            jsonEncode({
              'results': {
                'id': 5,
                'content': 'Updated comment',
              }
            }),
            200,
          );
        }
        if (request.method == 'DELETE' &&
            request.url.path == '/api/v2/workouts/12/replies/5') {
          return http.Response('', 204);
        }
        if (request.method == 'POST' &&
            request.url.path == '/api/v2/workouts/12/republish') {
          return http.Response(
            jsonEncode({
              'results': {'message': 'Workout republished to ActivityPub'}
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = (() => 'https://fit.example.com')
        ..authHeaderProvider = (() => 'Bearer tok');

      final unlikeRes = await client.unlikeWorkout(12);
      expect(unlikeRes.isSuccess(), isTrue);
      expect(unlikeRes.getOrThrow()['liked'], isFalse);

      final updateRes =
          await client.updateWorkoutReply(12, 5, 'Updated comment');
      expect(updateRes.isSuccess(), isTrue);
      expect(updateRes.getOrThrow().content, 'Updated comment');

      final deleteRes = await client.deleteWorkoutReply(12, 5);
      expect(deleteRes.isSuccess(), isTrue);

      final republishRes = await client.republishWorkout(12);
      expect(republishRes.isSuccess(), isTrue);
      expect(republishRes.getOrThrow(), 'Workout republished to ActivityPub');

      expect(requests.map((r) => '${r.method} ${r.path}').toList(), [
        'DELETE /api/v2/workouts/12/like',
        'PUT /api/v2/workouts/12/replies/5',
        'DELETE /api/v2/workouts/12/replies/5',
        'POST /api/v2/workouts/12/republish',
      ]);
    });

    test('uploadWorkoutAttachments and deleteWorkoutAttachment parse results',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.method == 'POST' &&
            request.url.path == '/api/v2/workouts/9/attachments') {
          return http.Response(
            jsonEncode({
              'results': [
                {
                  'id': 31,
                  'kind': 'image',
                  'filename': 'summit.jpg',
                  'content_type': 'image/jpeg',
                  'order': 1,
                  'url': '/api/v2/workouts/uuid-9/attachments/31?v=100',
                }
              ]
            }),
            201,
          );
        }
        if (request.method == 'DELETE' &&
            request.url.path == '/api/v2/workouts/9/attachments/31') {
          return http.Response(jsonEncode({'results': []}), 200);
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = (() => 'https://fit.example.com')
        ..authHeaderProvider = (() => 'Bearer tok');

      final uploadRes = await client.uploadWorkoutAttachments(9, [
        AppPlatformFile(
          name: 'summit.jpg',
          size: 3,
          bytes: Uint8List.fromList([0xFF, 0xD8, 0xFF]),
        ),
      ]);
      expect(uploadRes.isSuccess(), isTrue);
      expect(uploadRes.getOrThrow(), hasLength(1));
      expect(uploadRes.getOrThrow().first.id, 31);

      final delRes = await client.deleteWorkoutAttachment(9, 31);
      expect(delRes.isSuccess(), isTrue);
      expect(delRes.getOrThrow(), isEmpty);
    });

    test('social, profile AP settings, and app-info endpoints parse cleanly',
        () async {
      final mockHttp = MockClient((request) async {
        switch ('${request.method} ${request.url.path}') {
          case 'GET /api/v2/app-info':
            return http.Response(
              jsonEncode({
                'results': {
                  'version': 'v1.0.0',
                  'activity_pub_active': true,
                  'instance_name': 'Aepyornis Test',
                }
              }),
              200,
            );
          case 'PUT /api/v2/profile/activity-pub':
            return http.Response(
              jsonEncode({
                'results': {
                  'id': 1,
                  'username': 'alice',
                  'activity_pub': true,
                  'manually_approves_followers': true,
                  'bio': 'Runner',
                }
              }),
              200,
            );
          case 'GET /api/v2/user-profile':
            return http.Response(
              jsonEncode({
                'results': {
                  'id': 22,
                  'username': 'bob',
                  'name': 'Bob',
                  'handle': '@bob@remote.example',
                  'actor_url': 'https://remote.example/users/bob',
                  'icon_url': 'https://remote.example/bob.png',
                  'is_external': true,
                  'follow_status': 'pending',
                }
              }),
              200,
            );
          case 'GET /api/v2/profile/followers':
            return http.Response(
              jsonEncode({
                'results': [
                  {
                    'id': 3,
                    'username': 'carol',
                    'display_name': 'Carol',
                    'handle': '@carol@fed.example',
                    'actor_iri': 'https://fed.example/users/carol',
                    'is_external': true,
                  }
                ],
                'page': 1,
                'per_page': 25,
                'total_pages': 1,
                'total_count': 1,
              }),
              200,
            );
          default:
            return http.Response('Not found', 404);
        }
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = (() => 'https://fit.example.com')
        ..authHeaderProvider = (() => 'Bearer tok');

      final info = await client.getAppInfo();
      expect(info.isSuccess(), isTrue);
      expect(info.getOrThrow().activityPubActive, isTrue);
      expect(info.getOrThrow().instanceName, 'Aepyornis Test');

      final apUser = await client.updateActivityPubSettings(
        activityPub: true,
        manuallyApprovesFollowers: true,
        bio: 'Runner',
      );
      expect(apUser.isSuccess(), isTrue);
      expect(apUser.getOrThrow().manuallyApprovesFollowers, isTrue);
      expect(apUser.getOrThrow().bio, 'Runner');

      final profile =
          await client.getUserProfileSummary(handle: '@bob@remote.example');
      expect(profile.isSuccess(), isTrue);
      expect(profile.getOrThrow().isPendingFollow, isTrue);
      expect(profile.getOrThrow().isExternal, isTrue);

      final followers = await client.getFollowers();
      expect(followers.isSuccess(), isTrue);
      expect(followers.getOrThrow().items.first.handle, '@carol@fed.example');
    });
  });
}
