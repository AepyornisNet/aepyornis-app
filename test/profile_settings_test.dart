import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/app_info/app_info.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository(this._user);

  User? _user;
  Map<String, dynamic>? lastUpdatePayload;
  bool? lastPurgeDisabledData;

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
  Future<Result<User>> getProfile() async {
    return Success(_user!);
  }

  @override
  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async {
    lastUpdatePayload = payload;
    _user = User.fromJson({
      'id': 1,
      'name': payload['name'],
      'birthdate': payload['birthdate'],
      'profile': payload,
    });
    notifyListeners();
    return Success(_user!);
  }

  @override
  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  }) async {
    lastPurgeDisabledData = purgeDisabledData;
    return const Success(5);
  }

  @override
  Future<Result<bool>> enableActivityPub() async {
    _user = _user?.copyWith(activityPub: true);
    notifyListeners();
    return const Success(true);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('Profile Settings', () {
    test('User and Profile deserialize snake_case profile fields', () {
      final user = User.fromJson({
        'id': 1,
        'name': 'Alex',
        'birthdate': '1992-05-14T00:00:00Z',
        'profile': {
          'theme': 'dark',
          'language': 'de',
          'map_style': 'liberty',
          'timezone': 'Europe/Berlin',
          'totals_show': 'running',
          'prefer_full_date': true,
          'default_workout_visibility': 'followers',
          'store_original_file': false,
          'default_metric_preferences': {
            'heart-rate': {'store': false, 'visibility': ''},
          },
          'api_active': true,
          'auto_import_directory': '/imports/alex/',
          'preferred_units': {
            'speed': 'mph',
            'distance': 'mi',
            'elevation': 'ft',
            'weight': 'lbs',
            'height': 'in',
          },
        },
      });

      expect(user.birthdate, '1992-05-14T00:00:00Z');
      expect(user.profile?.theme, 'dark');
      expect(user.profile?.language, 'de');
      expect(user.profile?.mapTheme, 'liberty');
      expect(user.profile?.defaultWorkoutVisibility, 'followers');
      expect(user.profile?.storeOriginalFile, isFalse);
      expect(
        (user.profile?.defaultMetricPreferences?['heart-rate'] as Map)['store'],
        isFalse,
      );
      expect(user.profile?.preferFullDate, isTrue);
      expect(user.profile?.preferredUnits?.speed, 'mph');
      expect(user.profile?.preferredUnits?.distance, 'mi');
      expect(user.profile?.preferredUnits?.elevation, 'ft');
      expect(user.profile?.preferredUnits?.weight, 'lbs');
      expect(user.profile?.preferredUnits?.height, 'in');
    });

    test(
        'ProfileSettingsViewModel loads, saves, and applies metric preferences',
        () async {
      final initialUser = User.fromJson({
        'id': 1,
        'name': 'Alex',
        'birthdate': '1992-05-14T00:00:00Z',
        'profile': {
          'theme': 'browser',
          'language': 'en',
          'map_style': 'default',
          'timezone': 'UTC',
          'totals_show': 'all',
          'prefer_full_date': false,
          'default_workout_visibility': '',
          'store_original_file': true,
          'api_active': true,
          'auto_import_directory': '/imports/alex/',
          'preferred_units': {
            'speed': 'km/h',
            'distance': 'km',
            'elevation': 'm',
            'weight': 'kg',
            'height': 'cm',
          },
        },
      });

      final repo = _FakeAuthRepository(initialUser);
      final vm = ProfileSettingsViewModel(authRepository: repo);

      await vm.loadProfile.runAsync();
      expect(vm.name, 'Alex');
      expect(vm.birthdate, '1992-05-14');

      vm.theme = 'dark';
      vm.language = 'de';
      vm.mapStyle = 'positron';
      vm.distanceUnit = 'mi';
      vm.defaultWorkoutVisibility = 'public';
      vm.storeOriginalFile = true;
      vm.setMetricStore('heart-rate', false);
      vm.setMetricVisibility('power', 'followers');
      expect(vm.hasUnstoredWithOriginalFile, isTrue);

      final saveRes = await vm.saveProfile.runAsync();
      expect(saveRes?.isSuccess(), isTrue);
      expect(repo.lastUpdatePayload?['theme'], 'dark');
      expect(repo.lastUpdatePayload?['language'], 'de');
      expect(repo.lastUpdatePayload?['map_style'], 'positron');
      expect(repo.lastUpdatePayload?['default_workout_visibility'], 'public');
      expect(repo.lastUpdatePayload?['store_original_file'], isTrue);
      final prefsPayload =
          repo.lastUpdatePayload?['default_metric_preferences'] as Map;
      expect((prefsPayload['heart-rate'] as Map)['store'], isFalse);
      expect((prefsPayload['power'] as Map)['visibility'], 'followers');
      expect(repo.lastUpdatePayload?['api_active'], isTrue);
      expect(
          repo.lastUpdatePayload?['auto_import_directory'], '/imports/alex/');
      expect(
        (repo.lastUpdatePayload?['preferred_units'] as Map)['distance'],
        'mi',
      );

      final applyRes = await vm.applyMetricPreferences.runAsync(true);
      expect(applyRes?.getOrNull(), 5);
      expect(repo.lastPurgeDisabledData, isTrue);

      // When server disables auto-import, saving clears auto_import_directory.
      vm.appInfo = const AppInfo(autoImportEnabled: false);
      await vm.saveProfile.runAsync();
      expect(repo.lastUpdatePayload?['auto_import_directory'], '');
    });

    test('ApiClient getProfile, updateProfile, and applyMetricPreferences work',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/profile' && request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': {
                'id': 1,
                'name': 'Alex',
                'profile': {'theme': 'light', 'language': 'en'},
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile' && request.method == 'PUT') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'results': {
                'id': 1,
                'name': body['name'],
                'profile': {
                  'theme': body['theme'],
                  'language': body['language']
                },
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile/apply-metric-preferences' &&
            request.method == 'POST') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body['purge_disabled_data'], isFalse);
          return http.Response(
            jsonEncode({
              'results': {'updated_workouts': 12},
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final getRes = await client.getProfile();
      expect(getRes.getOrNull()?.profile?.theme, 'light');

      final putRes = await client.updateProfile({
        'name': 'Alex',
        'theme': 'dark',
        'language': 'de',
      });
      expect(putRes.getOrNull()?.profile?.theme, 'dark');
      expect(putRes.getOrNull()?.profile?.language, 'de');

      final applyRes =
          await client.applyMetricPreferences(purgeDisabledData: false);
      expect(applyRes.getOrNull(), 12);
    });
  });
}
