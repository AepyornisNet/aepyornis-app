import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/ui/settings/view_models/followers_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';

class _FakeApAuthRepository extends AuthRepository {
  _FakeApAuthRepository(this._user);

  User _user;
  bool? lastActivityPub;
  bool? lastManualApproval;
  String? lastBio;

  @override
  User? get currentUser => _user;

  @override
  Future<Result<User>> getProfile() async => Success(_user);

  @override
  Future<Result<User>> updateActivityPubSettings({
    bool? activityPub,
    bool? manuallyApprovesFollowers,
    String? bio,
  }) async {
    lastActivityPub = activityPub;
    lastManualApproval = manuallyApprovesFollowers;
    lastBio = bio;
    _user = _user.copyWith(
      activityPub: activityPub ?? _user.activityPub,
      manuallyApprovesFollowers:
          manuallyApprovesFollowers ?? _user.manuallyApprovesFollowers,
      bio: bio ?? _user.bio,
    );
    notifyListeners();
    return Success(_user);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('ProfileSettingsViewModel AP & private metric defaults', () {
    test('defaults heart-rate and respiration-rate visibility to private', () {
      final repo = _FakeApAuthRepository(const User(id: 1, username: 'alice'));
      final vm = ProfileSettingsViewModel(authRepository: repo);

      expect(vm.defaultMetricPreferences['heart-rate']?.visibility, '');
      expect(vm.defaultMetricPreferences['respiration-rate']?.visibility, '');
      expect(vm.defaultMetricPreferences['cadence']?.visibility, 'public');
      expect(vm.defaultMetricPreferences['speed']?.visibility, 'public');
    });

    test('updates ActivityPub settings including bio and manual approval',
        () async {
      final repo = _FakeApAuthRepository(
        const User(id: 1, username: 'alice', activityPub: true),
      );
      final vm = ProfileSettingsViewModel(authRepository: repo);

      vm.activityPub = false;
      vm.manuallyApprovesFollowers = true;
      vm.bio = '  Trail runner  ';
      final res = await vm.saveActivityPubSettings.runAsync();

      expect(res?.isSuccess(), isTrue);
      expect(repo.lastActivityPub, isFalse);
      expect(repo.lastManualApproval, isTrue);
      expect(repo.lastBio, 'Trail runner');
      expect(vm.activityPub, isFalse);
    });
  });

  group('FollowersViewModel social management', () {
    test('rejects follow request and removes follower/block', () async {
      final mockHttp = MockClient((request) async {
        switch ('${request.method} ${request.url.path}') {
          case 'GET /api/v2/profile/follow-requests':
            return http.Response(
              jsonEncode({
                'results': [
                  {
                    'id': 11,
                    'username': 'bob',
                    'display_name': 'Bob',
                    'handle': '@bob@remote.example',
                    'actor_iri': 'https://remote.example/users/bob',
                    'is_external': true,
                  }
                ]
              }),
              200,
            );
          case 'POST /api/v2/profile/follow-requests/11/reject':
            return http.Response(
              jsonEncode({
                'results': {
                  'id': 11,
                  'actor_iri': 'https://remote.example/users/bob',
                }
              }),
              200,
            );
          case 'GET /api/v2/profile/followers':
            return http.Response(
              jsonEncode({
                'results': [
                  {
                    'id': 21,
                    'username': 'carol',
                    'display_name': 'Carol',
                    'handle': 'carol',
                    'actor_iri': 'https://fit.example.com/ap/users/carol',
                  }
                ],
                'total_pages': 1,
                'total_count': 1,
              }),
              200,
            );
          case 'DELETE /api/v2/profile/followers/21':
            return http.Response('', 204);
          case 'GET /api/v2/profile/blocks':
            return http.Response(
              jsonEncode({
                'results': [
                  {
                    'id': 31,
                    'blocked_profile_id': 99,
                    'block_type': 'mute',
                  }
                ]
              }),
              200,
            );
          case 'DELETE /api/v2/profile/blocks/31':
            return http.Response('', 204);
          default:
            return http.Response('Not found', 404);
        }
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = (() => 'https://fit.example.com')
        ..authHeaderProvider = (() => 'Bearer tok');
      final repo = _FakeApAuthRepository(
        const User(id: 1, username: 'alice', activityPub: true),
      );

      final vm = FollowersViewModel(authRepository: repo, apiClient: client);
      await vm.loadRequests.runAsync();
      await vm.loadFollowers();
      await vm.loadBlocks();

      expect(vm.requests, hasLength(1));
      expect(vm.followers, hasLength(1));
      expect(vm.blocks, hasLength(1));

      final rejRes = await vm.rejectRequest.runAsync(11);
      expect(rejRes?.isSuccess(), isTrue);
      expect(vm.requests, isEmpty);

      final remRes = await vm.removeFollower(21);
      expect(remRes.isSuccess(), isTrue);
      expect(vm.followers, isEmpty);

      final unmuteRes = await vm.deleteBlock(31);
      expect(unmuteRes.isSuccess(), isTrue);
      expect(vm.blocks, isEmpty);
    });
  });
}
