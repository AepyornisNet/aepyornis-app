import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository_remote.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/oauth_service.dart';

class InMemorySecureStore implements SecureKeyValueStore {
  final Map<String, String> _data = {};

  @override
  Future<void> delete({required String key}) async {
    _data.remove(key);
  }

  @override
  Future<String?> read({required String key}) async => _data[key];

  @override
  Future<void> write({required String key, required String value}) async {
    _data[key] = value;
  }
}

Map<String, dynamic> _metadataJson(String baseUrl) => {
      'issuer': baseUrl,
      'authorization_endpoint': '$baseUrl/oauth/authorize',
      'token_endpoint': '$baseUrl/oauth/token',
      'registration_endpoint': '$baseUrl/oauth/register',
      'revocation_endpoint': '$baseUrl/oauth/revoke',
      'response_types_supported': ['code'],
      'grant_types_supported': ['authorization_code', 'refresh_token'],
      'code_challenge_methods_supported': ['S256'],
      'token_endpoint_auth_methods_supported': ['none'],
      'scopes_supported': ['read', 'write'],
    };

void main() {
  group('OAuth2 + PKCE + Dynamic Client Registration', () {
    test('discovers server metadata and caches client registration per server',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);
      var registerCount = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.toString() ==
            'https://fit.example.com/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://fit.example.com')),
            200,
          );
        }
        if (request.url.toString() ==
                'https://fit.example.com/oauth/register' &&
            request.method == 'POST') {
          registerCount++;
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body['client_name'], 'Aepyornis Mobile');
          expect(body['redirect_uris'], ['aepyornis://callback']);
          expect(body['token_endpoint_auth_method'], 'none');
          return http.Response(
            jsonEncode({
              'client_id': 'app_123',
              'client_name': 'Aepyornis Mobile',
              'redirect_uris': ['aepyornis://callback'],
            }),
            201,
          );
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(storage: storage, httpClient: mockHttp);

      final metadata = await oauth.discoverServer('fit.example.com/');
      expect(metadata.authorizationEndpoint,
          'https://fit.example.com/oauth/authorize');

      final reg1 =
          await oauth.ensureClientRegistered('fit.example.com', metadata);
      final reg2 = await oauth.ensureClientRegistered(
          'https://fit.example.com/', metadata);

      expect(reg1.clientId, 'app_123');
      expect(reg2.clientId, 'app_123');
      expect(registerCount, 1);
    });

    test('completes PKCE S256 authorization flow and exchanges code for tokens',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);
      String? capturedChallenge;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://fit.example.com')),
            200,
          );
        }
        if (request.url.path == '/oauth/register') {
          return http.Response(jsonEncode({'client_id': 'app_pkce'}), 201);
        }
        if (request.url.path == '/oauth/token') {
          final form = Uri.splitQueryString(request.body);
          expect(form['grant_type'], 'authorization_code');
          expect(form['code'], 'auth_code_xyz');
          expect(form['client_id'], 'app_pkce');
          expect(form['redirect_uri'], 'aepyornis://callback');

          final verifier = form['code_verifier']!;
          final expectedChallenge =
              base64UrlEncode(sha256.convert(ascii.encode(verifier)).bytes)
                  .replaceAll('=', '');
          expect(expectedChallenge, capturedChallenge);

          return http.Response(
            jsonEncode({
              'access_token': 'jwt_access_1',
              'token_type': 'Bearer',
              'expires_in': 900,
              'refresh_token': 'refresh_1',
              'scope': 'read write',
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(
        storage: storage,
        httpClient: mockHttp,
        webAuthLauncher: ({
          required String url,
          required String callbackUrlScheme,
        }) async {
          expect(callbackUrlScheme, 'aepyornis');
          final uri = Uri.parse(url);
          expect(uri.queryParameters['code_challenge_method'], 'S256');
          capturedChallenge = uri.queryParameters['code_challenge'];
          final state = uri.queryParameters['state'];
          return 'aepyornis://callback?code=auth_code_xyz&state=$state';
        },
      );

      final tokens = await oauth.authorize('fit.example.com');
      expect(tokens.accessToken, 'jwt_access_1');
      expect(tokens.refreshToken, 'refresh_1');

      final stored = await storage.getTokens('https://fit.example.com');
      expect(stored?.refreshToken, 'refresh_1');
      expect(await storage.getActiveServerUrl(), 'https://fit.example.com');
    });

    test('coalesces parallel 401s into a single refresh and rotates token',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);

      var refreshCalls = 0;
      var equipmentCalls = 0;
      var notificationsCalls = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://fit.example.com')),
            200,
          );
        }
        if (request.url.path == '/oauth/register') {
          return http.Response(jsonEncode({'client_id': 'app_1'}), 201);
        }
        if (request.url.path == '/oauth/token') {
          final form = Uri.splitQueryString(request.body);
          if (form['grant_type'] == 'authorization_code') {
            return http.Response(
              jsonEncode({
                'access_token': 'expired_access',
                'refresh_token': 'refresh_v1',
                'expires_in': 900,
              }),
              200,
            );
          }
          if (form['grant_type'] == 'refresh_token') {
            refreshCalls++;
            expect(form['refresh_token'], 'refresh_v1');
            // Simulate network delay so concurrent 401s overlap.
            await Future<void>.delayed(const Duration(milliseconds: 20));
            return http.Response(
              jsonEncode({
                'access_token': 'fresh_access',
                'refresh_token': 'refresh_v2',
                'expires_in': 900,
              }),
              200,
            );
          }
        }
        if (request.url.path == '/api/v2/whoami') {
          return http.Response(
            jsonEncode({
              'results': {'id': 1, 'username': 'alice', 'name': 'Alice'}
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/equipment') {
          equipmentCalls++;
          if (request.headers['authorization'] == 'Bearer expired_access') {
            return http.Response('Unauthorized', 401);
          }
          expect(request.headers['authorization'], 'Bearer fresh_access');
          return http.Response(jsonEncode({'results': []}), 200);
        }
        if (request.url.path == '/api/v2/notifications') {
          notificationsCalls++;
          if (request.headers['authorization'] == 'Bearer expired_access') {
            return http.Response('Unauthorized', 401);
          }
          expect(request.headers['authorization'], 'Bearer fresh_access');
          return http.Response(jsonEncode({'results': []}), 200);
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(
        storage: storage,
        httpClient: mockHttp,
        webAuthLauncher: ({required url, required callbackUrlScheme}) async {
          final state = Uri.parse(url).queryParameters['state'];
          return 'aepyornis://callback?code=c1&state=$state';
        },
      );
      final apiClient = ApiClient(httpClient: mockHttp);
      final authRepo = AuthRepositoryRemote(
        apiClient: apiClient,
        oauthService: oauth,
        authStorageService: storage,
      );

      final loginResult =
          await authRepo.loginWithOAuth(serverUrl: 'https://fit.example.com');
      expect(loginResult.isSuccess(), isTrue);

      final results = await Future.wait([
        apiClient.getEquipment(),
        apiClient.getNotifications(),
      ]);

      expect(results[0].isSuccess(), isTrue);
      expect(results[1].isSuccess(), isTrue);
      expect(refreshCalls, 1);
      expect(equipmentCalls, 2);
      expect(notificationsCalls, 2);

      final updatedTokens =
          await storage.getTokens('https://fit.example.com');
      expect(updatedTokens?.accessToken, 'fresh_access');
      expect(updatedTokens?.refreshToken, 'refresh_v2');
    });

    test('logout revokes refresh token and clears tokens but keeps client_id',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);
      Map<String, dynamic>? revokePayload;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://fit.example.com')),
            200,
          );
        }
        if (request.url.path == '/oauth/register') {
          return http.Response(jsonEncode({'client_id': 'app_keep'}), 201);
        }
        if (request.url.path == '/oauth/token') {
          return http.Response(
            jsonEncode({
              'access_token': 'acc_1',
              'refresh_token': 'ref_1',
              'expires_in': 900,
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/whoami') {
          return http.Response(
            jsonEncode({
              'results': {'id': 1, 'username': 'alice', 'name': 'Alice'}
            }),
            200,
          );
        }
        if (request.url.path == '/oauth/revoke') {
          revokePayload = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response('', 200);
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(
        storage: storage,
        httpClient: mockHttp,
        webAuthLauncher: ({required url, required callbackUrlScheme}) async {
          final state = Uri.parse(url).queryParameters['state'];
          return 'aepyornis://callback?code=c1&state=$state';
        },
      );
      final apiClient = ApiClient(httpClient: mockHttp);
      final authRepo = AuthRepositoryRemote(
        apiClient: apiClient,
        oauthService: oauth,
        authStorageService: storage,
      );

      await authRepo.loginWithOAuth(serverUrl: 'https://fit.example.com');
      final logoutRes = await authRepo.logout();

      expect(logoutRes.isSuccess(), isTrue);
      expect(revokePayload, {'token': 'ref_1', 'client_id': 'app_keep'});
      expect(await storage.getTokens('https://fit.example.com'), isNull);
      expect(
        (await storage.getClientRegistration('https://fit.example.com'))
            ?.clientId,
        'app_keep',
      );
      expect(await authRepo.isAuthenticated, isFalse);
    });

    test('invalid_grant on refresh clears tokens and transitions to unauthenticated',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://fit.example.com')),
            200,
          );
        }
        if (request.url.path == '/oauth/register') {
          return http.Response(jsonEncode({'client_id': 'app_1'}), 201);
        }
        if (request.url.path == '/oauth/token') {
          final form = Uri.splitQueryString(request.body);
          if (form['grant_type'] == 'authorization_code') {
            return http.Response(
              jsonEncode({
                'access_token': 'acc_1',
                'refresh_token': 'ref_1',
                'expires_in': 900,
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({'error': 'invalid_grant'}),
            400,
          );
        }
        if (request.url.path == '/api/v2/whoami') {
          return http.Response(
            jsonEncode({
              'results': {'id': 1, 'username': 'alice', 'name': 'Alice'}
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/equipment') {
          return http.Response('Unauthorized', 401);
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(
        storage: storage,
        httpClient: mockHttp,
        webAuthLauncher: ({required url, required callbackUrlScheme}) async {
          final state = Uri.parse(url).queryParameters['state'];
          return 'aepyornis://callback?code=c1&state=$state';
        },
      );
      final apiClient = ApiClient(httpClient: mockHttp);
      final authRepo = AuthRepositoryRemote(
        apiClient: apiClient,
        oauthService: oauth,
        authStorageService: storage,
      );

      var notified = 0;
      authRepo.addListener(() => notified++);

      await authRepo.loginWithOAuth(serverUrl: 'https://fit.example.com');
      await apiClient.getEquipment();

      expect(await authRepo.isAuthenticated, isFalse);
      expect(await storage.getTokens('https://fit.example.com'), isNull);
      expect(notified, greaterThanOrEqualTo(2));
    });

    test(
        'rewrites OAuth endpoints to local HTTP origin when dev server advertises another issuer',
        () async {
      final store = InMemorySecureStore();
      final storage = AuthStorageService(store: store);

      final mockHttp = MockClient((request) async {
        expect(request.url.scheme, 'http');
        expect(request.url.host, '192.168.178.93');
        expect(request.url.port, 8080);

        if (request.url.path == '/.well-known/oauth-authorization-server') {
          return http.Response(
            jsonEncode(_metadataJson('https://dev-public-test.birne.dev')),
            200,
          );
        }
        if (request.url.path == '/oauth/register') {
          return http.Response(jsonEncode({'client_id': 'app_local'}), 201);
        }
        return http.Response('Not found', 404);
      });

      final oauth = OAuthService(storage: storage, httpClient: mockHttp);
      final metadata =
          await oauth.discoverServer('http://192.168.178.93:8080');
      expect(metadata.registrationEndpoint,
          'http://192.168.178.93:8080/oauth/register');

      final reg = await oauth.ensureClientRegistered(
          'http://192.168.178.93:8080', metadata);
      expect(reg.clientId, 'app_local');
    });
  });
}
