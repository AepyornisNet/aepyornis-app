import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/domain/models/garmin/garmin_models.dart';

class GarminApiException implements Exception {
  GarminApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class GarminDownloadedFile {
  const GarminDownloadedFile({
    required this.bytes,
    required this.filename,
  });

  final List<int> bytes;
  final String filename;
}

/// Client for the Garmin Connect Personal API (global endpoint).
class GarminConnectService {
  GarminConnectService({
    required GarminStorageService storage,
    http.Client? httpClient,
    DateTime Function()? clock,
  })  : _storage = storage,
        _httpClient = httpClient ?? http.Client(),
        _clock = clock ?? DateTime.now;

  static const String baseUrl = 'https://personal.connectapi.garmin.com';
  static const Duration _requestTimeout = Duration(seconds: 20);
  static final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');

  final GarminStorageService _storage;
  final http.Client _httpClient;
  final DateTime Function() _clock;

  Future<bool> isConnected() async {
    final apiKey = await _storage.getApiKey();
    return apiKey != null && apiKey.trim().isNotEmpty;
  }

  /// Validates [apiKey] against the Garmin Personal API token exchange
  /// endpoint and persists it on success.
  Future<void> connect(String apiKey) async {
    final trimmed = apiKey.trim();
    if (trimmed.isEmpty) {
      throw GarminApiException('Garmin Personal API key is required');
    }

    final token = await _exchangeApiKey(trimmed);
    await _storage.saveApiKey(trimmed);
    await _storage.saveCachedToken(token);
  }

  Future<void> disconnect() => _storage.clear();

  Future<GarminCachedToken> _exchangeApiKey(String apiKey) async {
    final uri = Uri.parse(
      '$baseUrl/personalapitoken-service/personal-api/personal-api-key/token',
    );
    final response = await _httpClient.post(
      uri,
      headers: {
        HttpHeaders.authorizationHeader: 'ApiKey $apiKey',
      },
    ).timeout(_requestTimeout);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw GarminApiException(
        'Garmin authentication failed (${response.statusCode})',
        statusCode: response.statusCode,
      );
    }

    final rawBody = utf8.decode(response.bodyBytes).trim();
    if (rawBody.isEmpty) {
      throw GarminApiException('Garmin token response was empty');
    }

    String? accessToken;
    int expiresInSeconds = 86400;

    if (rawBody.startsWith('{')) {
      final decoded = jsonDecode(rawBody);
      if (decoded is Map<String, dynamic>) {
        accessToken = (decoded['access_token'] as String?) ??
            (decoded['token'] as String?) ??
            (decoded['jwt'] as String?);
        final rawExpires = decoded['expires_in'] as num?;
        if (rawExpires != null && rawExpires > 0) {
          expiresInSeconds = rawExpires.toInt();
        }
      }
    } else {
      accessToken = rawBody.replaceAll('"', '');
    }

    if (accessToken == null || accessToken.isEmpty) {
      throw GarminApiException('Garmin token missing in response');
    }

    return GarminCachedToken(
      accessToken: accessToken,
      expiresAt: _clock().add(Duration(seconds: expiresInSeconds)),
    );
  }

  Future<String> _ensureAccessToken({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await _storage.getCachedToken();
      if (cached != null &&
          cached.expiresAt.isAfter(_clock().add(const Duration(minutes: 2)))) {
        return cached.accessToken;
      }
    }

    final apiKey = await _storage.getApiKey();
    if (apiKey == null || apiKey.trim().isEmpty) {
      throw GarminApiException('Garmin Connect is not configured');
    }

    final fresh = await _exchangeApiKey(apiKey);
    await _storage.saveCachedToken(fresh);
    return fresh.accessToken;
  }

  Future<http.Response> _authorizedGet(Uri uri) async {
    var token = await _ensureAccessToken();
    var response = await _httpClient.get(
      uri,
      headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      },
    ).timeout(_requestTimeout);

    if (response.statusCode == 401) {
      token = await _ensureAccessToken(forceRefresh: true);
      response = await _httpClient.get(
        uri,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
        },
      ).timeout(_requestTimeout);
    }

    return response;
  }

  /// Lists activities from Garmin Connect with optional pagination and filters.
  Future<List<GarminActivity>> listActivities({
    int start = 0,
    int limit = 50,
    DateTime? startDate,
    DateTime? endDate,
    String? activityType,
    String? search,
  }) async {
    final queryParameters = <String, String>{
      'start': start.toString(),
      'limit': limit.toString(),
    };

    if (startDate != null) {
      queryParameters['startDate'] = _dateFormat.format(startDate);
    }
    if (endDate != null) {
      queryParameters['endDate'] = _dateFormat.format(endDate);
    }
    final trimmedType = activityType?.trim();
    if (trimmedType != null && trimmedType.isNotEmpty) {
      queryParameters['activityType'] = trimmedType;
    }
    final trimmedSearch = search?.trim();
    if (trimmedSearch != null && trimmedSearch.isNotEmpty) {
      queryParameters['search'] = trimmedSearch;
    }

    final uri = Uri.parse(
      '$baseUrl/activitylist-service/activities/search/activities',
    ).replace(
      queryParameters: queryParameters,
    );

    final response = await _authorizedGet(uri);
    if (response.statusCode != 200) {
      throw GarminApiException(
        'Failed to load Garmin activities (${response.statusCode})',
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      return [];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(GarminActivity.fromJson)
        .where((a) => a.activityId > 0)
        .toList();
  }

  /// Downloads the raw activity file (.zip or .fit) for [activityId].
  Future<GarminDownloadedFile> downloadActivityFile(int activityId) async {
    final uri =
        Uri.parse('$baseUrl/download-service/files/activity/$activityId');
    final response = await _authorizedGet(uri);
    if (response.statusCode != 200) {
      throw GarminApiException(
        'Failed to download Garmin activity $activityId (${response.statusCode})',
        statusCode: response.statusCode,
      );
    }

    final bytes = response.bodyBytes;
    if (bytes.isEmpty) {
      throw GarminApiException('Downloaded Garmin activity file is empty');
    }

    final isZip = bytes.length >= 2 && bytes[0] == 0x50 && bytes[1] == 0x4B;
    final filename =
        isZip ? 'garmin_$activityId.zip' : 'garmin_$activityId.fit';
    return GarminDownloadedFile(bytes: bytes, filename: filename);
  }

  /// Fetches daily steps and resting heart rate for [date].
  Future<GarminDailySummary?> getDailySummary(DateTime date) async {
    final dateStr = _dateFormat.format(date);
    final uri = Uri.parse('$baseUrl/usersummary-service/usersummary/daily')
        .replace(queryParameters: {'calendarDate': dateStr});

    final response = await _authorizedGet(uri);
    if (response.statusCode == 404 || response.statusCode == 204) {
      return null;
    }
    if (response.statusCode != 200) {
      throw GarminApiException(
        'Failed to load Garmin daily summary (${response.statusCode})',
        statusCode: response.statusCode,
      );
    }

    final raw = utf8.decode(response.bodyBytes).trim();
    if (raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }

    final steps = (decoded['totalSteps'] as num?)?.toInt();
    final rhr = (decoded['restingHeartRate'] as num?)?.toInt();
    if (steps == null && rhr == null) {
      return null;
    }

    return GarminDailySummary(
      date: dateStr,
      steps: steps,
      restingHeartRate: rhr,
    );
  }

  /// Fetches weight entries (in kg) keyed by `yyyy-MM-dd` between [start] and [end].
  Future<Map<String, double>> getWeightRange(
    DateTime start,
    DateTime end,
  ) async {
    final startStr = _dateFormat.format(start);
    final endStr = _dateFormat.format(end);
    final uri =
        Uri.parse('$baseUrl/weight-service/weight/range/$startStr/$endStr');

    final response = await _authorizedGet(uri);
    if (response.statusCode == 404 || response.statusCode == 204) {
      return {};
    }
    if (response.statusCode != 200) {
      throw GarminApiException(
        'Failed to load Garmin weight data (${response.statusCode})',
        statusCode: response.statusCode,
      );
    }

    final raw = utf8.decode(response.bodyBytes).trim();
    if (raw.isEmpty) {
      return {};
    }

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return {};
    }

    final weights = <String, double>{};

    final dailySummaries = decoded['dailyWeightSummaries'];
    if (dailySummaries is List) {
      for (final entry in dailySummaries.whereType<Map<String, dynamic>>()) {
        final dateKey = (entry['summaryDate'] as String?) ??
            (entry['calendarDate'] as String?);
        final latest = entry['latestWeight'];
        final grams = latest is Map<String, dynamic>
            ? (latest['weight'] as num?)?.toDouble()
            : (entry['weight'] as num?)?.toDouble();
        if (dateKey != null && grams != null && grams > 0) {
          weights[dateKey] = grams / 1000.0;
        }
      }
    }

    final dateWeightList = decoded['dateWeightList'];
    if (dateWeightList is List) {
      for (final entry in dateWeightList.whereType<Map<String, dynamic>>()) {
        final dateKey = entry['calendarDate'] as String?;
        final grams = (entry['weight'] as num?)?.toDouble();
        if (dateKey != null && grams != null && grams > 0) {
          weights.putIfAbsent(dateKey, () => grams / 1000.0);
        }
      }
    }

    return weights;
  }
}
