import 'dart:convert';

import 'package:aepyornis_app/data/services/auth_storage_service.dart';

class GarminCachedToken {
  const GarminCachedToken({
    required this.accessToken,
    required this.expiresAt,
  });

  final String accessToken;
  final DateTime expiresAt;
}

/// Persists Garmin Connect Personal API credentials and synced activity IDs
/// in secure storage.
class GarminStorageService {
  GarminStorageService({SecureKeyValueStore? store})
      : _store = store ?? FlutterSecureKeyValueStore();

  static const _apiKeyStorageKey = 'garmin_personal_api_key';
  static const _accessTokenKey = 'garmin_access_token';
  static const _tokenExpiresAtKey = 'garmin_token_expires_at';
  static const _syncedActivityIdsKey = 'garmin_synced_activity_ids';

  final SecureKeyValueStore _store;

  Future<String?> getApiKey() => _store.read(key: _apiKeyStorageKey);

  Future<void> saveApiKey(String apiKey) async {
    await _store.write(key: _apiKeyStorageKey, value: apiKey.trim());
  }

  Future<GarminCachedToken?> getCachedToken() async {
    final token = await _store.read(key: _accessTokenKey);
    final rawExpiry = await _store.read(key: _tokenExpiresAtKey);
    if (token == null || token.isEmpty || rawExpiry == null) {
      return null;
    }
    final expiresAt = DateTime.tryParse(rawExpiry);
    if (expiresAt == null) {
      return null;
    }
    return GarminCachedToken(accessToken: token, expiresAt: expiresAt);
  }

  Future<void> saveCachedToken(GarminCachedToken token) async {
    await _store.write(key: _accessTokenKey, value: token.accessToken);
    await _store.write(
      key: _tokenExpiresAtKey,
      value: token.expiresAt.toUtc().toIso8601String(),
    );
  }

  Future<void> deleteCachedToken() async {
    await _store.delete(key: _accessTokenKey);
    await _store.delete(key: _tokenExpiresAtKey);
  }

  Future<Set<int>> getSyncedActivityIds() async {
    final raw = await _store.read(key: _syncedActivityIdsKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<num>().map((e) => e.toInt()).toSet();
      }
    } catch (_) {
      // Ignore malformed stored IDs.
    }
    return {};
  }

  Future<void> markActivitySynced(int activityId) async {
    final ids = await getSyncedActivityIds();
    if (ids.add(activityId)) {
      await _store.write(
        key: _syncedActivityIdsKey,
        value: jsonEncode(ids.toList()),
      );
    }
  }

  Future<void> clear() async {
    await _store.delete(key: _apiKeyStorageKey);
    await deleteCachedToken();
  }
}
