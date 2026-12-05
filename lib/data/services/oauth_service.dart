import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:http/http.dart' as http;
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/domain/models/auth/oauth_models.dart';

typedef WebAuthLauncher = Future<String> Function({
  required String url,
  required String callbackUrlScheme,
});

class OAuthException implements Exception {
  OAuthException(this.message, {this.errorCode});

  final String message;
  final String? errorCode;

  @override
  String toString() => message;
}

class OAuthInvalidGrantException extends OAuthException {
  OAuthInvalidGrantException(super.message, {super.errorCode});
}

/// Handles RFC 8414 discovery, RFC 7591 dynamic client registration,
/// OAuth 2.0 Authorization Code + PKCE (S256), single-flight token refresh,
/// and token revocation.
class OAuthService {
  OAuthService({
    required AuthStorageService storage,
    http.Client? httpClient,
    WebAuthLauncher? webAuthLauncher,
    DateTime Function()? clock,
  })  : _storage = storage,
        _httpClient = httpClient ?? http.Client(),
        _webAuthLauncher = webAuthLauncher ?? _defaultWebAuthLauncher,
        _clock = clock ?? DateTime.now;

  static const String redirectUri = 'aepyornis://callback';
  static const String callbackScheme = 'aepyornis';
  static const String clientName = 'Aepyornis Mobile';
  static const String defaultScope = 'read write';
  static const String _pkceCharset =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
  static const Duration _requestTimeout = Duration(seconds: 15);

  final AuthStorageService _storage;
  final http.Client _httpClient;
  final WebAuthLauncher _webAuthLauncher;
  final DateTime Function() _clock;

  Future<AuthTokens>? _inFlightRefresh;

  static Future<String> _defaultWebAuthLauncher({
    required String url,
    required String callbackUrlScheme,
  }) {
    return FlutterWebAuth2.authenticate(
      url: url,
      callbackUrlScheme: callbackUrlScheme,
    );
  }

  /// Discovers OAuth 2.0 server metadata via RFC 8414.
  Future<OAuthServerMetadata> discoverServer(String serverUrl) async {
    final normalized = AuthStorageService.normalizeServerUrl(serverUrl);
    final uri = Uri.parse('$normalized/.well-known/oauth-authorization-server');
    debugPrint('[OAuthService] Discovering server metadata at $uri');
    final response = await _httpClient.get(uri).timeout(_requestTimeout);

    if (response.statusCode != 200) {
      throw OAuthException(
        'Failed to discover OAuth server metadata (${response.statusCode})',
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw OAuthException('Invalid OAuth metadata response');
    }

    var metadata = OAuthServerMetadata.fromJson(decoded);
    if (metadata.codeChallengeMethodsSupported.isNotEmpty &&
        !metadata.codeChallengeMethodsSupported.contains('S256')) {
      throw OAuthException('Server does not support PKCE S256');
    }

    // For local/LAN HTTP dev servers whose configured issuer points to a
    // public domain (e.g. a tunnel that may be offline), keep using the
    // user-entered HTTP origin for OAuth endpoints.
    final serverUri = Uri.parse(normalized);
    final issuerUri = Uri.tryParse(metadata.issuer);
    if (serverUri.scheme == 'http' &&
        issuerUri != null &&
        issuerUri.authority != serverUri.authority) {
      metadata = metadata.copyWith(
        authorizationEndpoint:
            _rewriteOrigin(metadata.authorizationEndpoint, serverUri),
        tokenEndpoint: _rewriteOrigin(metadata.tokenEndpoint, serverUri),
        registrationEndpoint: metadata.registrationEndpoint != null
            ? _rewriteOrigin(metadata.registrationEndpoint!, serverUri)
            : null,
        revocationEndpoint: metadata.revocationEndpoint != null
            ? _rewriteOrigin(metadata.revocationEndpoint!, serverUri)
            : null,
      );
    }

    return metadata;
  }

  String _rewriteOrigin(String endpoint, Uri targetOrigin) {
    final parsed = Uri.tryParse(endpoint);
    if (parsed == null) return endpoint;
    return parsed
        .replace(
          scheme: targetOrigin.scheme,
          host: targetOrigin.host,
          port: targetOrigin.hasPort ? targetOrigin.port : null,
        )
        .toString();
  }

  /// Returns a cached client registration or registers dynamically via RFC 7591.
  Future<OAuthClientRegistration> ensureClientRegistered(
    String serverUrl,
    OAuthServerMetadata metadata, {
    bool forceReregister = false,
  }) async {
    final normalized = AuthStorageService.normalizeServerUrl(serverUrl);
    if (!forceReregister) {
      final existing = await _storage.getClientRegistration(normalized);
      if (existing != null) {
        final updated = existing.copyWith(metadata: metadata);
        if (updated != existing) {
          await _storage.saveClientRegistration(updated);
        }
        return updated;
      }
    }

    final registrationEndpoint = metadata.registrationEndpoint;
    if (registrationEndpoint == null || registrationEndpoint.isEmpty) {
      throw OAuthException(
        'Server does not advertise a dynamic client registration endpoint',
      );
    }

    debugPrint('[OAuthService] Registering client at $registrationEndpoint');
    final response = await _httpClient
        .post(
          Uri.parse(registrationEndpoint),
          headers: {HttpHeaders.contentTypeHeader: 'application/json'},
          body: jsonEncode({
            'client_name': clientName,
            'redirect_uris': [redirectUri],
            'grant_types': ['authorization_code', 'refresh_token'],
            'response_types': ['code'],
            'scope': defaultScope,
            'token_endpoint_auth_method': 'none',
          }),
        )
        .timeout(_requestTimeout);

    if (response.statusCode != 201 && response.statusCode != 200) {
      final errorCode = _extractOAuthError(response.bodyBytes);
      throw OAuthException(
        'Client registration failed (${response.statusCode}) at $registrationEndpoint${errorCode != null ? ': $errorCode' : ''}',
        errorCode: errorCode,
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw OAuthException('Invalid client registration response');
    }

    final clientId = decoded['client_id'] as String?;
    if (clientId == null || clientId.isEmpty) {
      throw OAuthException('Server did not return a client_id');
    }

    final registration = OAuthClientRegistration(
      serverUrl: normalized,
      clientId: clientId,
      redirectUri: redirectUri,
      metadata: metadata,
    );
    await _storage.saveClientRegistration(registration);
    return registration;
  }

  /// Runs the full Authorization Code + PKCE flow in the system browser.
  Future<AuthTokens> authorize(String serverUrl) async {
    final normalized = AuthStorageService.normalizeServerUrl(serverUrl);
    final metadata = await discoverServer(normalized);
    final registration = await ensureClientRegistered(normalized, metadata);

    final codeVerifier = _generateRandomUrlSafe(64);
    final codeChallenge = _computeS256Challenge(codeVerifier);
    final state = _generateRandomUrlSafe(32);

    final authBaseUri = Uri.parse(metadata.authorizationEndpoint);
    final authUri = authBaseUri.replace(
      queryParameters: {
        ...authBaseUri.queryParameters,
        'client_id': registration.clientId,
        'redirect_uri': registration.redirectUri,
        'response_type': 'code',
        'code_challenge': codeChallenge,
        'code_challenge_method': 'S256',
        'scope': defaultScope,
        'state': state,
      },
    );

    debugPrint('[OAuthService] Launching browser auth: $authUri');
    final callbackResult = await _webAuthLauncher(
      url: authUri.toString(),
      callbackUrlScheme: callbackScheme,
    );
    debugPrint('[OAuthService] Received callback: $callbackResult');

    final callbackUri = Uri.parse(callbackResult);
    final error = callbackUri.queryParameters['error'];
    if (error != null && error.isNotEmpty) {
      final description = callbackUri.queryParameters['error_description'];
      throw OAuthException(
        description ?? 'Authorization cancelled or denied ($error)',
        errorCode: error,
      );
    }

    final returnedState = callbackUri.queryParameters['state'];
    if (returnedState != state) {
      throw OAuthException('OAuth state mismatch');
    }

    final code = callbackUri.queryParameters['code'];
    if (code == null || code.isEmpty) {
      throw OAuthException('Authorization code missing in callback');
    }

    final tokens = await _exchangeAuthorizationCode(
      registration: registration,
      code: code,
      codeVerifier: codeVerifier,
    );

    await _storage.saveTokens(normalized, tokens);
    await _storage.setActiveServerUrl(normalized);
    return tokens;
  }

  Future<AuthTokens> _exchangeAuthorizationCode({
    required OAuthClientRegistration registration,
    required String code,
    required String codeVerifier,
  }) async {
    final response = await _httpClient
        .post(
          Uri.parse(registration.metadata.tokenEndpoint),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/x-www-form-urlencoded',
          },
          body: {
            'grant_type': 'authorization_code',
            'code': code,
            'redirect_uri': registration.redirectUri,
            'client_id': registration.clientId,
            'code_verifier': codeVerifier,
          },
        )
        .timeout(_requestTimeout);

    if (response.statusCode != 200) {
      final errorCode = _extractOAuthError(response.bodyBytes);
      if (errorCode == 'invalid_client') {
        await _storage.deleteClientRegistration(registration.serverUrl);
      }
      throw OAuthException(
        'Token exchange failed (${response.statusCode}${errorCode != null ? ': $errorCode' : ''})',
        errorCode: errorCode,
      );
    }

    return _parseTokenResponse(response.bodyBytes);
  }

  /// Refreshes the access token using a single-flight lock so concurrent 401s
  /// coalesce into a single refresh request and atomically persist the rotated
  /// refresh token.
  Future<AuthTokens> refreshAccessToken({String? serverUrl}) async {
    if (_inFlightRefresh != null) {
      return await _inFlightRefresh!;
    }

    final future = _performRefresh(serverUrl: serverUrl);
    _inFlightRefresh = future;
    try {
      return await future;
    } finally {
      _inFlightRefresh = null;
    }
  }

  Future<AuthTokens> _performRefresh({String? serverUrl}) async {
    final targetUrl = serverUrl != null
        ? AuthStorageService.normalizeServerUrl(serverUrl)
        : await _storage.getActiveServerUrl();
    if (targetUrl == null) {
      throw OAuthInvalidGrantException('No active server configured');
    }

    final tokens = await _storage.getTokens(targetUrl);
    final registration = await _storage.getClientRegistration(targetUrl);
    if (tokens == null || registration == null) {
      throw OAuthInvalidGrantException('No stored OAuth session');
    }

    final response = await _httpClient
        .post(
          Uri.parse(registration.metadata.tokenEndpoint),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/x-www-form-urlencoded',
          },
          body: {
            'grant_type': 'refresh_token',
            'refresh_token': tokens.refreshToken,
            'client_id': registration.clientId,
          },
        )
        .timeout(_requestTimeout);

    if (response.statusCode == 200) {
      final newTokens = _parseTokenResponse(
        response.bodyBytes,
        fallbackRefreshToken: tokens.refreshToken,
      );
      await _storage.saveTokens(targetUrl, newTokens);
      return newTokens;
    }

    final errorCode = _extractOAuthError(response.bodyBytes);
    if (response.statusCode == 400 || response.statusCode == 401) {
      if (errorCode == 'invalid_client') {
        await _storage.deleteClientRegistration(targetUrl);
      }
      await _storage.deleteTokens(targetUrl);
      throw OAuthInvalidGrantException(
        'Session expired (${errorCode ?? response.statusCode})',
        errorCode: errorCode,
      );
    }

    throw OAuthException(
      'Token refresh failed (${response.statusCode})',
      errorCode: errorCode,
    );
  }

  /// Revokes the refresh token (best effort) and clears stored tokens while
  /// keeping the dynamic client registration cached for future logins.
  Future<void> logout({String? serverUrl}) async {
    final targetUrl = serverUrl != null
        ? AuthStorageService.normalizeServerUrl(serverUrl)
        : await _storage.getActiveServerUrl();
    if (targetUrl == null) {
      return;
    }

    final tokens = await _storage.getTokens(targetUrl);
    final registration = await _storage.getClientRegistration(targetUrl);
    final revocationEndpoint = registration?.metadata.revocationEndpoint;

    if (tokens != null &&
        registration != null &&
        revocationEndpoint != null &&
        revocationEndpoint.isNotEmpty) {
      try {
        await _httpClient.post(
          Uri.parse(revocationEndpoint),
          headers: {HttpHeaders.contentTypeHeader: 'application/json'},
          body: jsonEncode({
            'token': tokens.refreshToken,
            'client_id': registration.clientId,
          }),
        );
      } catch (_) {
        // Best-effort revocation; local tokens must still be cleared.
      }
    }

    await _storage.deleteTokens(targetUrl);
    await _storage.setActiveServerUrl(null);
  }

  AuthTokens _parseTokenResponse(
    List<int> bodyBytes, {
    String? fallbackRefreshToken,
  }) {
    final decoded = jsonDecode(utf8.decode(bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw OAuthException('Invalid token response');
    }

    final accessToken = decoded['access_token'] as String?;
    final refreshToken =
        (decoded['refresh_token'] as String?) ?? fallbackRefreshToken;
    if (accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty) {
      throw OAuthException('Token response missing access or refresh token');
    }

    final expiresIn = (decoded['expires_in'] as num?)?.toInt() ?? 900;
    final tokenType = (decoded['token_type'] as String?) ?? 'Bearer';
    final scope = decoded['scope'] as String?;

    return AuthTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiresAt: _clock().add(Duration(seconds: expiresIn)),
      tokenType: tokenType,
      scope: scope,
    );
  }

  String? _extractOAuthError(List<int> bodyBytes) {
    try {
      final decoded = jsonDecode(utf8.decode(bodyBytes));
      if (decoded is Map<String, dynamic>) {
        return decoded['error'] as String?;
      }
    } catch (_) {
      // Ignore non-JSON error bodies.
    }
    return null;
  }

  static String _generateRandomUrlSafe(int length) {
    final random = Random.secure();
    return List<String>.generate(
      length,
      (_) => _pkceCharset[random.nextInt(_pkceCharset.length)],
    ).join();
  }

  static String _computeS256Challenge(String codeVerifier) {
    final digest = sha256.convert(ascii.encode(codeVerifier));
    return base64UrlEncode(digest.bytes).replaceAll('=', '');
  }
}
