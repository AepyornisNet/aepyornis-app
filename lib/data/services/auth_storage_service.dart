import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:aepyornis_app/domain/models/auth/oauth_models.dart';

/// Abstraction over secure key-value storage for OAuth credentials and tokens.
abstract class SecureKeyValueStore {
  Future<String?> read({required String key});
  Future<void> write({required String key, required String value});
  Future<void> delete({required String key});
}

/// Default [SecureKeyValueStore] backed by [FlutterSecureStorage].
class FlutterSecureKeyValueStore implements SecureKeyValueStore {
  FlutterSecureKeyValueStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read({required String key}) => _storage.read(key: key);

  @override
  Future<void> write({required String key, required String value}) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete({required String key}) => _storage.delete(key: key);
}

/// Persists per-server OAuth client registrations and rotating tokens in secure storage.
class AuthStorageService {
  AuthStorageService({SecureKeyValueStore? store})
      : _store = store ?? FlutterSecureKeyValueStore();

  static const _activeServerKey = 'oauth_active_server_url';
  static const _knownServersKey = 'oauth_known_server_urls';
  static const _clientPrefix = 'oauth_client_';
  static const _tokensPrefix = 'oauth_tokens_';

  final SecureKeyValueStore _store;

  static String normalizeServerUrl(String rawUrl) {
    var trimmed = rawUrl.trim();
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      trimmed = 'https://$trimmed';
    }
    while (trimmed.endsWith('/')) {
      trimmed = trimmed.substring(0, trimmed.length - 1);
    }
    return trimmed;
  }

  String _serverKey(String prefix, String serverUrl) {
    final normalized = normalizeServerUrl(serverUrl);
    final encoded = base64Url.encode(utf8.encode(normalized));
    return '$prefix$encoded';
  }

  Future<String?> getActiveServerUrl() => _store.read(key: _activeServerKey);

  Future<void> setActiveServerUrl(String? serverUrl) async {
    if (serverUrl == null || serverUrl.trim().isEmpty) {
      await _store.delete(key: _activeServerKey);
      return;
    }
    final normalized = normalizeServerUrl(serverUrl);
    await _store.write(key: _activeServerKey, value: normalized);
    await addKnownServerUrl(normalized);
  }

  Future<List<String>> getKnownServerUrls() async {
    final raw = await _store.read(key: _knownServersKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<String>().toList();
      }
    } catch (_) {
      // Ignore malformed stored list.
    }
    return [];
  }

  Future<void> addKnownServerUrl(String serverUrl) async {
    final normalized = normalizeServerUrl(serverUrl);
    final existing = await getKnownServerUrls();
    final updated = [
      normalized,
      ...existing.where((u) => u != normalized),
    ];
    await _store.write(key: _knownServersKey, value: jsonEncode(updated));
  }

  Future<OAuthClientRegistration?> getClientRegistration(
      String serverUrl) async {
    final raw =
        await _store.read(key: _serverKey(_clientPrefix, serverUrl));
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      return OAuthClientRegistration.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveClientRegistration(
      OAuthClientRegistration registration) async {
    final normalizedUrl = normalizeServerUrl(registration.serverUrl);
    final normalized = registration.copyWith(serverUrl: normalizedUrl);
    await _store.write(
      key: _serverKey(_clientPrefix, normalizedUrl),
      value: jsonEncode(normalized.toJson()),
    );
  }

  Future<void> deleteClientRegistration(String serverUrl) async {
    await _store.delete(key: _serverKey(_clientPrefix, serverUrl));
  }

  Future<AuthTokens?> getTokens(String serverUrl) async {
    final raw =
        await _store.read(key: _serverKey(_tokensPrefix, serverUrl));
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      return AuthTokens.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveTokens(String serverUrl, AuthTokens tokens) async {
    await _store.write(
      key: _serverKey(_tokensPrefix, serverUrl),
      value: jsonEncode(tokens.toJson()),
    );
  }

  Future<void> deleteTokens(String serverUrl) async {
    await _store.delete(key: _serverKey(_tokensPrefix, serverUrl));
  }
}
