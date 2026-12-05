import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/ui/settings/view_models/hammerhead_settings_viewmodel.dart';

void main() {
  group('Hammerhead Integration', () {
    test('loads status, completes mobile OAuth connect, and disconnects',
        () async {
      var connected = false;

      final mockHttp = MockClient((request) async {
        expect(request.headers['authorization'], 'Bearer test_jwt');
        if (request.url.path == '/api/v2/profile/apps/hammerhead' &&
            request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': connected
                  ? {'connected': true, 'hammerhead_user_id': 'hh_user_42'}
                  : {'connected': false},
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile/apps/hammerhead/connect' &&
            request.method == 'POST') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body['return_to'], 'aepyornis://hammerhead');
          return http.Response(
            jsonEncode({
              'results': {
                'authorize_url':
                    'https://api.hammerhead.io/v1/auth/oauth/authorize?state=signed_123',
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile/apps/hammerhead' &&
            request.method == 'DELETE') {
          connected = false;
          return http.Response(
            jsonEncode({
              'results': {'message': 'Hammerhead disconnected'},
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final apiClient = ApiClient(httpClient: mockHttp);
      apiClient.apiUrlProvider = () => 'https://aepyornis.org';
      apiClient.authHeaderProvider = () => 'Bearer test_jwt';

      final vm = HammerheadSettingsViewModel(
        apiClient: apiClient,
        webAuthLauncher: ({
          required String url,
          required String callbackUrlScheme,
        }) async {
          expect(callbackUrlScheme, 'aepyornis');
          expect(url, contains('api.hammerhead.io'));
          connected = true;
          return 'aepyornis://hammerhead?hammerhead=connected';
        },
      );

      await Future<void>.delayed(Duration.zero);
      expect(vm.connection.connected, isFalse);

      await vm.connect.executeWithFuture();
      expect(vm.connect.value?.isSuccess(), isTrue);
      expect(vm.connection.connected, isTrue);
      expect(vm.connection.hammerheadUserId, 'hh_user_42');

      await vm.disconnect.executeWithFuture();
      expect(vm.disconnect.value?.isSuccess(), isTrue);
      expect(vm.connection.connected, isFalse);
    });

    test('connect returns failure when callback reports error status',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/profile/apps/hammerhead' &&
            request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': {'connected': false},
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/profile/apps/hammerhead/connect') {
          return http.Response(
            jsonEncode({
              'results': {
                'authorize_url':
                    'https://api.hammerhead.io/v1/auth/oauth/authorize?state=signed_123',
              },
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final apiClient = ApiClient(httpClient: mockHttp);
      apiClient.apiUrlProvider = () => 'https://aepyornis.org';
      apiClient.authHeaderProvider = () => 'Bearer test_jwt';

      final vm = HammerheadSettingsViewModel(
        apiClient: apiClient,
        webAuthLauncher: ({required url, required callbackUrlScheme}) async {
          return 'aepyornis://hammerhead?hammerhead=invalid_state';
        },
      );

      await Future<void>.delayed(Duration.zero);
      await vm.connect.executeWithFuture();

      expect(vm.connect.value?.isError(), isTrue);
      expect(vm.connection.connected, isFalse);
    });

    test('parses configured=false when Hammerhead is not configured on server',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/profile/apps/hammerhead') {
          return http.Response(
            jsonEncode({
              'results': {'configured': false, 'connected': false},
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final apiClient = ApiClient(httpClient: mockHttp);
      apiClient.apiUrlProvider = () => 'https://aepyornis.org';
      apiClient.authHeaderProvider = () => 'Bearer test_jwt';

      final res = await apiClient.getHammerheadConnection();
      expect(res.isSuccess(), isTrue);
      expect(res.getOrThrow().configured, isFalse);
      expect(res.getOrThrow().connected, isFalse);
    });
  });
}
