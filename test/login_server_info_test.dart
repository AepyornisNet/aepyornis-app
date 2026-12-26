import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/ui/auth/login/view_models/login_viewmodel.dart';

class _FakeAuthRepo extends Fake implements AuthRepository {
  @override
  Future<List<String>> getKnownServerUrls() async => ['https://run.example'];
}

void main() {
  group('Login Server Info Preview (aeab9dea)', () {
    test('fetchServerInfo parses instance_name and instance_description',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.toString() == 'https://run.example/api/v2/app-info') {
          return http.Response(
            jsonEncode({
              'results': {
                'version': '2.0.0',
                'instance_name': 'Mountain Club',
                'instance_description': 'Self-hosted workout tracker',
                'activity_pub_active': true,
              },
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final vm = LoginViewModel(
        authRepository: _FakeAuthRepo(),
        httpClient: mockHttp,
      );

      final info = await vm.fetchServerInfo('run.example');
      expect(info?.instanceName, 'Mountain Club');
      expect(info?.instanceDescription, 'Self-hosted workout tracker');
      expect(vm.serverInfo?.instanceName, 'Mountain Club');
    });

    test('fetchServerInfo clears info gracefully when server unreachable',
        () async {
      final mockHttp = MockClient((_) async => http.Response('Error', 500));
      final vm = LoginViewModel(
        authRepository: _FakeAuthRepo(),
        httpClient: mockHttp,
      );

      final info = await vm.fetchServerInfo('https://offline.example');
      expect(info, isNull);
      expect(vm.serverInfo, isNull);
    });
  });
}
