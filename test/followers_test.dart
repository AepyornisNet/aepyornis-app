import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/follow_request/follow_request.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/ui/settings/view_models/followers_viewmodel.dart';

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository(this._user);

  final User _user;

  @override
  User? get currentUser => _user;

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
  Future<Result<User>> getProfile() async => Success(_user);

  @override
  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async =>
      Success(_user);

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
  group('Followers & Follow Requests', () {
    test('FollowRequest deserializes actor_iri and created_at', () {
      final req = FollowRequest.fromJson({
        'id': 42,
        'actor_iri': 'https://social.example/users/alice',
        'created_at': '2026-12-06T10:00:00Z',
      });

      expect(req.id, 42);
      expect(req.actorIri, 'https://social.example/users/alice');
      expect(req.createdAt, '2026-12-06T10:00:00Z');
    });

    test('FollowersViewModel loads requests and removes accepted request',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/profile/follow-requests' &&
            request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': [
                {
                  'id': 1,
                  'actor_iri': 'https://fediverse.test/users/alice',
                  'created_at': '2026-12-06T10:00:00Z',
                },
                {
                  'id': 2,
                  'actor_iri': 'https://fediverse.test/users/bob',
                  'created_at': '2026-12-06T11:00:00Z',
                },
              ],
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile/follow-requests/1/accept' &&
            request.method == 'POST') {
          return http.Response(
            jsonEncode({
              'results': {
                'id': 1,
                'actor_iri': 'https://fediverse.test/users/alice',
                'created_at': '2026-12-06T10:00:00Z',
              },
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final vm = FollowersViewModel(
        authRepository: _FakeAuthRepository(
          const User(id: 1, name: 'Alex', activityPub: true),
        ),
        apiClient: client,
      );

      await vm.loadRequests.runAsync();
      expect(vm.isActivityPubEnabled, isTrue);
      expect(vm.requests.length, 2);

      final acceptRes = await vm.acceptRequest.runAsync(1);
      expect(acceptRes?.isSuccess(), isTrue);
      expect(vm.requests.length, 1);
      expect(vm.requests.first.id, 2);
    });
  });
}
