import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';
import 'package:aepyornis_app/data/services/api/model/api_response/api_response.dart';
import 'package:aepyornis_app/data/services/api/model/paginated_result.dart';
import 'package:aepyornis_app/domain/models/app_info/app_info.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/domain/models/follow_request/follow_request.dart';
import 'package:aepyornis_app/domain/models/hammerhead/hammerhead_connection.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/domain/models/notification/app_notification.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/domain/models/social/following_entry.dart';
import 'package:aepyornis_app/domain/models/social/profile_block.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_attachment/workout_attachment.dart';
import 'package:aepyornis_app/domain/models/workout_like/workout_like.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';

typedef AuthHeaderProvider = String? Function();
typedef ApiUrlProvider = String? Function();
typedef UnauthorizedRefreshHandler = Future<bool> Function();

class ApiClient {
  ApiClient({
    String? base,
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;
  AuthHeaderProvider? _authHeaderProvider;
  ApiUrlProvider? _apiUrlProvider;
  UnauthorizedRefreshHandler? _onUnauthorizedRefresh;

  set apiUrlProvider(ApiUrlProvider value) {
    _apiUrlProvider = value;
  }

  set authHeaderProvider(AuthHeaderProvider value) {
    _authHeaderProvider = value;
  }

  set onUnauthorizedRefresh(UnauthorizedRefreshHandler? value) {
    _onUnauthorizedRefresh = value;
  }

  Failure<T, Exception> _apiErrorFromResponse<T extends Object>(
    http.Response response, {
    String? fallbackMessage,
  }) =>
      Failure(
        ApiException.fromResponse(
          response,
          fallbackMessage: fallbackMessage,
        ),
      );

  Map<String, String> get authHeaders {
    final headers = <String, String>{};
    final authHeader = _authHeaderProvider?.call();
    if (authHeader != null) {
      headers[HttpHeaders.authorizationHeader] = authHeader;
    }
    return headers;
  }

  String? resolveUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }
    final base = _apiUrlProvider?.call();
    if (base == null || base.isEmpty) return path;
    final cleanBase =
        base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final cleanPath = path.startsWith('/') ? path : '/$path';
    return '$cleanBase$cleanPath';
  }

  /// Returns [authHeaders] only when [url] targets the configured server origin
  /// (or is a relative path), preventing token leakage to remote ActivityPub hosts.
  Map<String, String>? headersForUrl(String? url) {
    if (url == null || url.isEmpty) return null;
    final headers = authHeaders;
    if (headers.isEmpty) return null;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return headers;
    }
    final base = _apiUrlProvider?.call();
    if (base == null || base.isEmpty) return null;
    final baseUri = Uri.tryParse(base);
    final targetUri = Uri.tryParse(url);
    if (baseUri == null || targetUri == null) return null;
    if (baseUri.scheme == targetUri.scheme &&
        baseUri.host == targetUri.host &&
        baseUri.port == targetUri.port) {
      return headers;
    }
    return null;
  }

  Uri _url(String path) {
    final base = _apiUrlProvider?.call();
    if (base == null) {
      throw Exception('Base URL is not set');
    }

    return Uri.parse('$base$path');
  }

  Future<Map<String, String>> _headers() async {
    final headers = <String, String>{};
    final authHeader = _authHeaderProvider?.call();
    if (authHeader != null) {
      headers[HttpHeaders.authorizationHeader] = authHeader;
    }

    return headers;
  }

  Future<http.Response> _authorizedRequest(
    Future<http.Response> Function(Map<String, String> headers) send, {
    Map<String, String>? extraHeaders,
  }) async {
    final headers = <String, String>{
      ...?extraHeaders,
      ...await _headers(),
    };
    var response = await send(headers);
    if (response.statusCode == 401 && _onUnauthorizedRefresh != null) {
      final refreshed = await _onUnauthorizedRefresh!.call();
      if (refreshed) {
        final retryHeaders = <String, String>{
          ...?extraHeaders,
          ...await _headers(),
        };
        response = await send(retryHeaders);
      }
    }
    return response;
  }

  Future<http.Response> _get(Uri uri) =>
      _authorizedRequest((headers) => _httpClient.get(uri, headers: headers));

  Future<http.Response> _post(
    Uri uri, {
    Map<String, String>? extraHeaders,
    Object? body,
  }) =>
      _authorizedRequest(
        (headers) => _httpClient.post(uri, headers: headers, body: body),
        extraHeaders: extraHeaders,
      );

  Future<http.Response> _put(
    Uri uri, {
    Map<String, String>? extraHeaders,
    Object? body,
  }) =>
      _authorizedRequest(
        (headers) => _httpClient.put(uri, headers: headers, body: body),
        extraHeaders: extraHeaders,
      );

  Future<http.Response> _delete(Uri uri) => _authorizedRequest(
      (headers) => _httpClient.delete(uri, headers: headers));

  Future<http.Response> _sendMultipart(
    Future<http.MultipartRequest> Function() buildRequest,
  ) async {
    Future<http.Response> sendOnce() async {
      final request = await buildRequest();
      request.headers.addAll(await _headers());
      final streamedResponse = await _httpClient.send(request);
      return http.Response.fromStream(streamedResponse);
    }

    var response = await sendOnce();
    if (response.statusCode == 401 && _onUnauthorizedRefresh != null) {
      final refreshed = await _onUnauthorizedRefresh!.call();
      if (refreshed) {
        response = await sendOnce();
      }
    }
    return response;
  }

  Future<Result<List<Measurement>>> getDailyMeasurements() async {
    try {
      final response = await _get(_url('/api/v2/measurements'));
      if (response.statusCode == 200) {
        final apiResponse =
            ApiResponse.fromJson<List<Measurement>, List<dynamic>>(
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
          (results) => results
              .map((e) => Measurement.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
        try {
          final data = apiResponse.getOrThrow();
          return Success(data);
        } on Exception catch (e) {
          return Failure(e);
        }
      } else {
        return Failure(HttpException("Invalid response"));
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> upsertMeasurement({
    required DateTime date,
    int? steps,
    double? weightKg,
    double? heightCm,
    double? ftp,
    int? restingHeartRate,
    int? maxHeartRate,
  }) async {
    final payload = <String, dynamic>{
      'date': date.toIso8601String().substring(0, 10),
    };

    if (steps != null) {
      payload['steps'] = steps;
    }
    if (weightKg != null) {
      payload['weight'] = weightKg;
    }
    if (heightCm != null) {
      payload['height'] = heightCm;
    }
    if (ftp != null) {
      payload['ftp'] = ftp;
    }
    if (restingHeartRate != null) {
      payload['resting_heart_rate'] = restingHeartRate;
    }
    if (maxHeartRate != null) {
      payload['max_heart_rate'] = maxHeartRate;
    }

    if (payload.length == 1) {
      return Failure(Exception('No measurement data supplied'));
    }

    try {
      final response = await _post(
        _url('/api/v2/measurements'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Success(0);
      } else {
        return Failure(HttpException("Invalid response"));
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteMeasurement(String date) async {
    try {
      final dateStr = date.length >= 10 ? date.substring(0, 10) : date;
      final response = await _delete(_url('/api/v2/measurements/$dateStr'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<Workout>>> getWorkouts({int page = 1, int? limit}) async {
    try {
      final baseUri = _url('/api/v2/workouts');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      if (limit != null) {
        queryParams['limit'] = limit.toString();
      }
      final uri = baseUri.replace(queryParameters: queryParams);

      final response = await _get(uri);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<Workout>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => Workout.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => Workout.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Workout>> getWorkout(int id) async {
    try {
      final response = await _get(_url('/api/v2/workouts/$id'));
      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson<Workout, dynamic>(
            jsonDecode(utf8.decode(response.bodyBytes)),
            (json) => Workout.fromJson(json));
        try {
          final data = apiResponse.getOrThrow();
          return Success(data);
        } on Exception catch (e) {
          return Failure(e);
        }
      } else {
        return Failure(HttpException("Invalid response"));
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Result<User> _parseUserResponse(http.Response response) {
    if (response.statusCode == 200) {
      final apiResponse = ApiResponse.fromJson<User, dynamic>(
          jsonDecode(utf8.decode(response.bodyBytes)),
          (json) => User.fromJson(json));
      try {
        return Success(apiResponse.getOrThrow());
      } on Exception catch (e) {
        return Failure(e);
      }
    } else if (response.statusCode == 401 || response.statusCode == 403) {
      return _apiErrorFromResponse(
        response,
        fallbackMessage: 'Unauthorized',
      );
    } else {
      return _apiErrorFromResponse(response);
    }
  }

  Future<Result<User>> whoAmI() async {
    try {
      final response = await _get(_url('/api/v2/whoami'));
      return _parseUserResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<User>> getProfile() async {
    try {
      final response = await _get(_url('/api/v2/profile'));
      return _parseUserResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async {
    try {
      final response = await _put(
        _url('/api/v2/profile'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      return _parseUserResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  }) async {
    try {
      final response = await _post(
        _url('/api/v2/profile/apply-metric-preferences'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'purge_disabled_data': purgeDisabledData}),
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final updated = results is Map<String, dynamic>
            ? (results['updated_workouts'] as num?)?.toInt() ?? 0
            : 0;
        return Success(updated);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<bool>> enableActivityPub() async {
    try {
      final response = await _post(
        _url('/api/v2/profile/enable-activity-pub'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final enabled = results is Map<String, dynamic>
            ? (results['activity_pub'] as bool?) ?? true
            : true;
        return Success(enabled);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<FollowRequest>>> getFollowRequests() async {
    try {
      final response = await _get(_url('/api/v2/profile/follow-requests'));
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final list = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(FollowRequest.fromJson)
                .toList()
            : <FollowRequest>[];
        return Success(list);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<FollowRequest>> acceptFollowRequest(int id) async {
    try {
      final response = await _post(
        _url('/api/v2/profile/follow-requests/$id/accept'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson<FollowRequest, dynamic>(
          jsonDecode(utf8.decode(response.bodyBytes)),
          (json) => FollowRequest.fromJson(json),
        );
        return Success(apiResponse.getOrThrow());
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Workout>> uploadWorkoutFile({
    required List<int> bytes,
    required String filename,
    String? type,
    String? notes,
  }) async {
    try {
      final uri = _url('/api/v2/workouts');
      final response = await _sendMultipart(() async {
        final request = http.MultipartRequest('POST', uri);
        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            bytes,
            filename: filename,
            contentType: MediaType('application', 'octet-stream'),
          ),
        );
        if (type != null) {
          request.fields['type'] = type;
        }
        if (notes != null) {
          request.fields['notes'] = notes;
        }
        return request;
      });
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Object, dynamic>(
            decoded,
            (raw) => raw as Object,
          );
          try {
            final data = apiResponse.getOrThrow();
            if (data is List && data.isNotEmpty) {
              return Success(
                  Workout.fromJson(data.first as Map<String, dynamic>));
            } else if (data is Map<String, dynamic>) {
              return Success(Workout.fromJson(data));
            }
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List && decoded.isNotEmpty) {
          return Success(
              Workout.fromJson(decoded.first as Map<String, dynamic>));
        }
        return Failure(HttpException('Unexpected response payload'));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<Workout>>> getRecentWorkouts({
    int limit = 10,
    int offset = 0,
    String scope = 'following',
    String? handle,
  }) async {
    try {
      final baseUri = _url('/api/v2/workouts/recent');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['limit'] = limit.toString();
      queryParams['offset'] = offset.toString();
      if (handle != null && handle.isNotEmpty) {
        queryParams['handle'] = handle;
      } else {
        queryParams['scope'] = scope;
      }
      final uri = baseUri.replace(queryParameters: queryParams);

      final response = await _get(uri);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<Workout>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => Workout.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => Workout.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Map<String, dynamic>>> likeWorkout(int id) async {
    try {
      final response = await _post(_url('/api/v2/workouts/$id/like'));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> && decoded.containsKey('results')) {
          final results = decoded['results'];
          if (results is Map<String, dynamic>) {
            return Success(results);
          }
        }
        return Success({'liked': true});
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<WorkoutReply>>> getWorkoutReplies(int workoutId) async {
    try {
      final response = await _get(_url('/api/v2/workouts/$workoutId/replies'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<WorkoutReply>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => WorkoutReply.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => WorkoutReply.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<WorkoutReply>> createReply(
      int workoutId, String content) async {
    try {
      final response = await _post(
        _url('/api/v2/workouts/$workoutId/replies'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'content': content}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<WorkoutReply, dynamic>(
            decoded,
            (json) => WorkoutReply.fromJson(json as Map<String, dynamic>),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException("Invalid response structure"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<StatisticsResponse>> getStatistics({
    String? since,
    String? per,
    String? workoutType,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (since != null && since.isNotEmpty) queryParams['since'] = since;
      if (per != null && per.isNotEmpty) queryParams['per'] = per;
      if (workoutType != null &&
          workoutType.isNotEmpty &&
          workoutType != 'all') {
        queryParams['workout_type'] = workoutType;
      }

      final uri = _url('/api/v2/statistics').replace(
          queryParameters: queryParams.isNotEmpty ? queryParams : null);
      final response = await _get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<StatisticsResponse, dynamic>(
            decoded,
            (json) => StatisticsResponse.fromJson(json as Map<String, dynamic>),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException("Invalid response structure"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<StatisticsInsights>> getStatisticsInsights({
    String? since,
    String? workoutType,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (since != null && since.isNotEmpty) queryParams['since'] = since;
      if (workoutType != null &&
          workoutType.isNotEmpty &&
          workoutType != 'all') {
        queryParams['workout_type'] = workoutType;
      }

      final uri = _url('/api/v2/statistics/insights').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      final response = await _get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<StatisticsInsights, dynamic>(
            decoded,
            (json) => StatisticsInsights.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid insights response structure'));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<HeatmapTrack>>> getWorkoutTracks({
    String? type,
    String? subType,
    String? since,
    bool includeIndoor = false,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (type != null && type.isNotEmpty && type != 'all') {
        queryParams['type'] = type;
      }
      if (subType != null && subType.isNotEmpty) {
        queryParams['sub_type'] = subType;
      }
      if (since != null && since.isNotEmpty) {
        queryParams['since'] = since;
      }
      if (includeIndoor) {
        queryParams['include_indoor'] = 'true';
      }

      final uri = _url('/api/v2/workouts/tracks').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      final response = await _get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<HeatmapTrack>, List<dynamic>>(
            decoded,
            (results) => results
                .whereType<Map<String, dynamic>>()
                .map(HeatmapTrack.fromJson)
                .toList(),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          return Success(
            decoded
                .whereType<Map<String, dynamic>>()
                .map(HeatmapTrack.fromJson)
                .toList(),
          );
        }
        return Failure(HttpException('Invalid workout tracks response'));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<Totals>>> getTotals({String? handle}) async {
    try {
      final queryParams = <String, String>{};
      if (handle != null && handle.isNotEmpty) queryParams['handle'] = handle;

      final uri = _url('/api/v2/totals').replace(
          queryParameters: queryParams.isNotEmpty ? queryParams : null);
      final response = await _get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<List<Totals>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => Totals.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => Totals.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response structure"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<WorkoutRecord>>> getRecords({String? handle}) async {
    try {
      final queryParams = <String, String>{};
      if (handle != null && handle.isNotEmpty) queryParams['handle'] = handle;

      final uri = _url('/api/v2/records').replace(
          queryParameters: queryParams.isNotEmpty ? queryParams : null);
      final response = await _get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<WorkoutRecord>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => WorkoutRecord.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => WorkoutRecord.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response structure"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<DistanceRecordEntry>>> getDistanceRecordRanking({
    required String workoutType,
    required String label,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final baseUri = _url('/api/v2/records/ranking');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['workout_type'] = workoutType;
      queryParams['label'] = label;
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      final uri = baseUri.replace(queryParameters: queryParams);

      final response = await _get(uri);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<DistanceRecordEntry>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) =>
                    DistanceRecordEntry.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) =>
                  DistanceRecordEntry.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response structure"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<Workout>>> uploadWorkoutFiles({
    required List<PlatformFile> files,
    String? type,
    String? notes,
  }) async {
    try {
      final uri = _url('/api/v2/workouts');
      final response = await _sendMultipart(() async {
        final request = http.MultipartRequest('POST', uri);

        for (final file in files) {
          if (file.path != null && file.path!.isNotEmpty) {
            request.files.add(
              await http.MultipartFile.fromPath(
                'file',
                file.path!,
                filename: file.name,
                contentType: MediaType('application', 'octet-stream'),
              ),
            );
          } else {
            final bytes = await file.readAsBytes();
            request.files.add(
              http.MultipartFile.fromBytes(
                'file',
                bytes,
                filename: file.name,
                contentType: MediaType('application', 'octet-stream'),
              ),
            );
          }
        }

        if (type != null && type.isNotEmpty && type != 'auto') {
          request.fields['type'] = type;
        }
        if (notes != null && notes.isNotEmpty) {
          request.fields['notes'] = notes;
        }

        return request;
      });
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<Workout>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => Workout.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Unexpected response payload'));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Workout>> createWorkoutManual(Map<String, dynamic> data) async {
    try {
      final response = await _post(
        _url('/api/v2/workouts'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(data),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Workout, dynamic>(
            decoded,
            (json) => Workout.fromJson(json as Map<String, dynamic>),
          );
          try {
            final workout = apiResponse.getOrThrow();
            return Success(workout);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException("Invalid response payload"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<Equipment>>> getEquipment() async {
    try {
      final uri = _url('/api/v2/equipment');
      final response = await _get(uri);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<Equipment>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => Equipment.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => Equipment.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
      }
      return Success([]);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Equipment>> getEquipmentById(int id) async {
    try {
      final response = await _get(_url('/api/v2/equipment/$id'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Equipment, dynamic>(
            decoded,
            (json) => Equipment.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid equipment payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Equipment>> createEquipment(
      Map<String, dynamic> payload) async {
    try {
      final response = await _post(
        _url('/api/v2/equipment'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Equipment, dynamic>(
            decoded,
            (json) => Equipment.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid equipment payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Equipment>> updateEquipment(
    int id,
    Map<String, dynamic> payload,
  ) async {
    try {
      final response = await _put(
        _url('/api/v2/equipment/$id'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Equipment, dynamic>(
            decoded,
            (json) => Equipment.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid equipment payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteEquipment(int id) async {
    try {
      final response = await _delete(_url('/api/v2/equipment/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Workout>> updateWorkout(
      int id, Map<String, dynamic> data) async {
    try {
      final response = await _put(
        _url('/api/v2/workouts/$id'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(data),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Workout, dynamic>(
            decoded,
            (json) => Workout.fromJson(json as Map<String, dynamic>),
          );
          try {
            final workout = apiResponse.getOrThrow();
            return Success(workout);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException("Invalid response payload"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteWorkout(int id) async {
    try {
      final response = await _delete(_url('/api/v2/workouts/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return Success(0);
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: "Failed to delete workout (${response.statusCode})",
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Workout>> toggleWorkoutLock(int id) async {
    try {
      final response = await _post(_url('/api/v2/workouts/$id/toggle-lock'));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<Workout, dynamic>(
            decoded,
            (json) => Workout.fromJson(json as Map<String, dynamic>),
          );
          try {
            final workout = apiResponse.getOrThrow();
            return Success(workout);
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException("Invalid response payload"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> refreshWorkout(int id) async {
    try {
      final response = await _post(_url('/api/v2/workouts/$id/refresh'));
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Success(0);
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: "Failed to refresh workout (${response.statusCode})",
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<AppNotification>>> getNotifications() async {
    try {
      final response = await _get(_url('/api/v2/notifications'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse =
              ApiResponse.fromJson<List<AppNotification>, List<dynamic>>(
            decoded,
            (results) => results
                .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
          try {
            final data = apiResponse.getOrThrow();
            return Success(data);
          } on Exception catch (e) {
            return Failure(e);
          }
        } else if (decoded is List) {
          final list = decoded
              .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
              .toList();
          return Success(list);
        }
        return Failure(HttpException("Invalid response"));
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> markNotificationsAsRead([List<int>? ids]) async {
    try {
      final payload = <String, dynamic>{};
      if (ids != null && ids.isNotEmpty) {
        payload['ids'] = ids;
      }
      final response = await _post(
        _url('/api/v2/notifications/read'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Success(0);
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage:
              "Failed to mark notifications as read (${response.statusCode})",
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<RouteSegmentMapFeature>>> getRouteSegmentsMap({
    double? minLat,
    double? minLng,
    double? maxLat,
    double? maxLng,
    double? zoom,
    RouteSegmentFilterParams? filters,
  }) async {
    try {
      final baseUri = _url('/api/v2/route-segments/map');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      if (minLat != null) queryParams['min_lat'] = minLat.toString();
      if (minLng != null) queryParams['min_lng'] = minLng.toString();
      if (maxLat != null) queryParams['max_lat'] = maxLat.toString();
      if (maxLng != null) queryParams['max_lng'] = maxLng.toString();
      if (zoom != null) queryParams['zoom'] = zoom.toString();
      if (filters != null) {
        queryParams.addAll(filters.toQueryParameters());
      }

      final uri = baseUri.replace(queryParameters: queryParams);
      final response = await _get(uri);
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final rawFeatures =
            results is Map<String, dynamic> ? results['features'] : null;
        final features = rawFeatures is List
            ? rawFeatures
                .whereType<Map<String, dynamic>>()
                .map(RouteSegmentMapFeature.fromGeoJson)
                .whereType<RouteSegmentMapFeature>()
                .toList()
            : <RouteSegmentMapFeature>[];
        return Success(features);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<RouteSegmentDetail>> getRouteSegment(int id) async {
    try {
      final response = await _get(_url('/api/v2/route-segments/$id'));
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success(RouteSegmentDetail.fromJson(results));
        }
        return Failure(Exception('Invalid route segment payload'));
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<
      Result<
          ({
            List<RouteSegmentMatch> items,
            int totalPages,
            int totalCount,
          })>> getRouteSegmentMatches(
    int id, {
    int page = 1,
    int perPage = 20,
    String sort = 'best',
  }) async {
    try {
      final baseUri = _url('/api/v2/route-segments/$id/matches');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      queryParams['sort'] = sort;
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final list = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(RouteSegmentMatch.fromJson)
                .toList()
            : <RouteSegmentMatch>[];
        final totalPages = json is Map<String, dynamic>
            ? (json['total_pages'] as num?)?.toInt() ??
                (list.length >= perPage ? page + 1 : page)
            : page;
        final totalCount = json is Map<String, dynamic>
            ? (json['total_count'] as num?)?.toInt() ?? list.length
            : list.length;
        return Success((
          items: list,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<({bool liked, int likeCount})>> setRouteSegmentLike(
    int id, {
    required bool like,
  }) async {
    try {
      final uri = _url('/api/v2/route-segments/$id/like');
      final response = like
          ? await _post(
              uri,
              extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
              body: jsonEncode({}),
            )
          : await _delete(uri);
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success((
            liked: results['liked'] == true,
            likeCount: (results['like_count'] as num?)?.toInt() ?? 0,
          ));
        }
        return Success((liked: like, likeCount: 0));
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Uint8List>> downloadRouteSegment(int id) async {
    try {
      final response = await _get(_url('/api/v2/route-segments/$id/download'));
      if (response.statusCode == 200) {
        return Success(response.bodyBytes);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<RouteSegmentDetail>> updateRouteSegment(
    int id,
    Map<String, dynamic> payload,
  ) async {
    try {
      final response = await _put(
        _url('/api/v2/route-segments/$id'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success(RouteSegmentDetail.fromJson(results));
        }
        return Failure(Exception('Invalid route segment payload'));
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<String>> refreshRouteSegment(int id) =>
      _postRouteSegmentAction('/api/v2/route-segments/$id/refresh');

  Future<Result<String>> findRouteSegmentMatches(int id) =>
      _postRouteSegmentAction('/api/v2/route-segments/$id/matches');

  Future<Result<String>> _postRouteSegmentAction(String path) async {
    try {
      final response = await _post(
        _url(path),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        final results = json is Map<String, dynamic> ? json['results'] : null;
        final msg = results is Map<String, dynamic>
            ? (results['message'] as String?) ?? ''
            : '';
        return Success(msg);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteRouteSegment(int id) async {
    try {
      final response = await _delete(_url('/api/v2/route-segments/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        return _apiErrorFromResponse(
          response,
          fallbackMessage: 'Unauthorized',
        );
      } else {
        return _apiErrorFromResponse(response);
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<HammerheadConnection>> getHammerheadConnection() async {
    try {
      final response = await _get(_url('/api/v2/profile/apps/hammerhead'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> &&
            decoded['results'] is Map<String, dynamic>) {
          return Success(
            HammerheadConnection.fromJson(
              decoded['results'] as Map<String, dynamic>,
            ),
          );
        }
        return Failure(HttpException('Invalid response structure'));
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage:
              'Failed to load Hammerhead connection (${response.statusCode})',
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<String>> connectHammerhead({
    String returnTo = 'aepyornis://hammerhead',
  }) async {
    try {
      final response = await _post(
        _url('/api/v2/profile/apps/hammerhead/connect'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'return_to': returnTo}),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> &&
            decoded['results'] is Map<String, dynamic>) {
          final results = decoded['results'] as Map<String, dynamic>;
          final authorizeUrl = results['authorize_url'] as String?;
          if (authorizeUrl != null && authorizeUrl.isNotEmpty) {
            return Success(authorizeUrl);
          }
        }
        return Failure(HttpException('Authorize URL missing in response'));
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage:
              'Failed to start Hammerhead connection (${response.statusCode})',
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<String>> disconnectHammerhead() async {
    try {
      final response = await _delete(_url('/api/v2/profile/apps/hammerhead'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> &&
            decoded['results'] is Map<String, dynamic>) {
          final results = decoded['results'] as Map<String, dynamic>;
          final message = results['message'] as String?;
          if (message != null && message.isNotEmpty) {
            return Success(message);
          }
        }
        return const Success('Hammerhead disconnected');
      } else {
        return _apiErrorFromResponse(
          response,
          fallbackMessage:
              'Failed to disconnect Hammerhead (${response.statusCode})',
        );
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<AppInfo>> getAppInfo() async {
    try {
      final response = await _get(_url('/api/v2/app-info'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> &&
            decoded['results'] is Map<String, dynamic>) {
          return Success(
            AppInfo.fromJson(decoded['results'] as Map<String, dynamic>),
          );
        }
        return Failure(HttpException('Invalid app-info response'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Map<String, dynamic>>> unlikeWorkout(int id) async {
    try {
      final response = await _delete(_url('/api/v2/workouts/$id/like'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> &&
            decoded['results'] is Map<String, dynamic>) {
          return Success(decoded['results'] as Map<String, dynamic>);
        }
        return const Success({'liked': false});
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<WorkoutLike>>> getWorkoutLikes(int workoutId) async {
    try {
      final response = await _get(_url('/api/v2/workouts/$workoutId/likes'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is List) {
          return Success(
            results
                .whereType<Map<String, dynamic>>()
                .map(WorkoutLike.fromJson)
                .toList(),
          );
        }
        return const Success([]);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<WorkoutReply>> updateWorkoutReply(
    int workoutId,
    int replyId,
    String content,
  ) async {
    try {
      final response = await _put(
        _url('/api/v2/workouts/$workoutId/replies/$replyId'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'content': content}),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<WorkoutReply, dynamic>(
            decoded,
            (json) => WorkoutReply.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid reply payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteWorkoutReply(int workoutId, int replyId) async {
    try {
      final response =
          await _delete(_url('/api/v2/workouts/$workoutId/replies/$replyId'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<String>> republishWorkout(int id) async {
    try {
      final response = await _post(
        _url('/api/v2/workouts/$id/republish'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final msg = results is Map<String, dynamic>
            ? (results['message'] as String?) ?? ''
            : '';
        return Success(msg);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<WorkoutAttachment>>> uploadWorkoutAttachments(
    int workoutId,
    List<PlatformFile> files,
  ) async {
    try {
      final uri = _url('/api/v2/workouts/$workoutId/attachments');
      final response = await _sendMultipart(() async {
        final request = http.MultipartRequest('POST', uri);
        for (final file in files) {
          final ext = file.name.split('.').last.toLowerCase();
          final subtype = switch (ext) {
            'jpg' || 'jpeg' => 'jpeg',
            'gif' => 'gif',
            _ => 'png',
          };
          if (file.path != null && file.path!.isNotEmpty) {
            request.files.add(
              await http.MultipartFile.fromPath(
                'file',
                file.path!,
                filename: file.name,
                contentType: MediaType('image', subtype),
              ),
            );
          } else {
            final bytes = await file.readAsBytes();
            request.files.add(
              http.MultipartFile.fromBytes(
                'file',
                bytes,
                filename: file.name,
                contentType: MediaType('image', subtype),
              ),
            );
          }
        }
        return request;
      });
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is List) {
          return Success(
            results
                .whereType<Map<String, dynamic>>()
                .map(WorkoutAttachment.fromJson)
                .toList(),
          );
        }
        return const Success([]);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<WorkoutAttachment>>> deleteWorkoutAttachment(
    int workoutId,
    int attachmentId,
  ) async {
    try {
      final response = await _delete(
        _url('/api/v2/workouts/$workoutId/attachments/$attachmentId'),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is List) {
          return Success(
            results
                .whereType<Map<String, dynamic>>()
                .map(WorkoutAttachment.fromJson)
                .toList(),
          );
        }
        return const Success([]);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<User>> uploadProfileAvatar(
    List<int> bytes,
    String filename,
  ) async {
    try {
      final uri = _url('/api/v2/profile/avatar');
      final response = await _sendMultipart(() async {
        final request = http.MultipartRequest('POST', uri);
        final ext = filename.split('.').last.toLowerCase();
        final subtype = switch (ext) {
          'jpg' || 'jpeg' => 'jpeg',
          'gif' => 'gif',
          _ => 'png',
        };
        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            bytes,
            filename: filename,
            contentType: MediaType('image', subtype),
          ),
        );
        return request;
      });
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<User, dynamic>(
            decoded,
            (json) => User.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid profile response'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<User>> deleteProfileAvatar() async {
    try {
      final response = await _delete(_url('/api/v2/profile/avatar'));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<User, dynamic>(
            decoded,
            (json) => User.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid profile response'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<User>> updateActivityPubSettings({
    bool? activityPub,
    bool? manuallyApprovesFollowers,
    String? bio,
  }) async {
    try {
      final payload = <String, dynamic>{
        if (activityPub != null) 'activity_pub': activityPub,
        if (manuallyApprovesFollowers != null)
          'manually_approves_followers': manuallyApprovesFollowers,
        if (bio != null) 'bio': bio,
      };
      final response = await _put(
        _url('/api/v2/profile/activity-pub'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<User, dynamic>(
            decoded,
            (json) => User.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid profile response'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<FollowRequest>> rejectFollowRequest(int id) async {
    try {
      final response = await _post(
        _url('/api/v2/profile/follow-requests/$id/reject'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<FollowRequest, dynamic>(
            decoded,
            (json) => FollowRequest.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid follow request response'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<PaginatedResult<UserSummary>>> getUserFollowers({
    String? handle,
    int page = 1,
    int perPage = 20,
  }) =>
      _getUserSocialList(
        '/api/v2/user-profile/followers',
        handle: handle,
        page: page,
        perPage: perPage,
      );

  Future<Result<PaginatedResult<UserSummary>>> getUserFollowing({
    String? handle,
    int page = 1,
    int perPage = 20,
  }) =>
      _getUserSocialList(
        '/api/v2/user-profile/following',
        handle: handle,
        page: page,
        perPage: perPage,
      );

  Future<Result<PaginatedResult<UserSummary>>> _getUserSocialList(
    String path, {
    String? handle,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final baseUri = _url(path);
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      if (handle != null && handle.trim().isNotEmpty) {
        queryParams['handle'] = handle.trim();
      }
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(UserSummary.fromJson)
                .toList()
            : <UserSummary>[];
        final totalPages = decoded is Map<String, dynamic>
            ? (decoded['total_pages'] as num?)?.toInt() ?? 1
            : 1;
        final totalCount = decoded is Map<String, dynamic>
            ? (decoded['total_count'] as num?)?.toInt() ?? items.length
            : items.length;
        return Success(PaginatedResult(
          items: items,
          page: page,
          perPage: perPage,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<PaginatedResult<FollowRequest>>> getFollowers({
    int page = 1,
    int perPage = 25,
    String? q,
  }) async {
    try {
      final baseUri = _url('/api/v2/profile/followers');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      if (q != null && q.trim().isNotEmpty) {
        queryParams['q'] = q.trim();
      }
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(FollowRequest.fromJson)
                .toList()
            : <FollowRequest>[];
        final totalPages = decoded is Map<String, dynamic>
            ? (decoded['total_pages'] as num?)?.toInt() ?? 1
            : 1;
        final totalCount = decoded is Map<String, dynamic>
            ? (decoded['total_count'] as num?)?.toInt() ?? items.length
            : items.length;
        return Success(PaginatedResult(
          items: items,
          page: page,
          perPage: perPage,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> removeFollower(int id) async {
    try {
      final response = await _delete(_url('/api/v2/profile/followers/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<PaginatedResult<FollowingEntry>>> getFollowing({
    int page = 1,
    int perPage = 25,
    String? q,
  }) async {
    try {
      final baseUri = _url('/api/v2/profile/following');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      if (q != null && q.trim().isNotEmpty) {
        queryParams['q'] = q.trim();
      }
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(FollowingEntry.fromJson)
                .toList()
            : <FollowingEntry>[];
        final totalPages = decoded is Map<String, dynamic>
            ? (decoded['total_pages'] as num?)?.toInt() ?? 1
            : 1;
        final totalCount = decoded is Map<String, dynamic>
            ? (decoded['total_count'] as num?)?.toInt() ?? items.length
            : items.length;
        return Success(PaginatedResult(
          items: items,
          page: page,
          perPage: perPage,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<ProfileBlock>>> getBlocks({String? blockType}) async {
    try {
      final baseUri = _url('/api/v2/profile/blocks');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      if (blockType != null && blockType.isNotEmpty) {
        queryParams['block_type'] = blockType;
      }
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(ProfileBlock.fromJson)
                .toList()
            : <ProfileBlock>[];
        return Success(items);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<ProfileBlock>> createBlock({
    int? profileId,
    String? handle,
    required String blockType,
  }) async {
    try {
      final payload = <String, dynamic>{
        'block_type': blockType,
        if (profileId != null) 'profile_id': profileId,
        if (handle != null && handle.isNotEmpty) 'handle': handle,
      };
      final response = await _post(
        _url('/api/v2/profile/blocks'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode(payload),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success(ProfileBlock.fromJson(results));
        }
        return Failure(HttpException('Invalid block payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteBlock(int id) async {
    try {
      final response = await _delete(_url('/api/v2/profile/blocks/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<List<ActivityPubProfileSummary>>> searchProfiles(
    String query,
  ) async {
    try {
      final baseUri = _url('/api/v2/user-profile/search');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['q'] = query.trim();
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(ActivityPubProfileSummary.fromJson)
                .toList()
            : <ActivityPubProfileSummary>[];
        return Success(items);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<ActivityPubProfileSummary>> getUserProfileSummary({
    String? handle,
  }) async {
    try {
      final baseUri = _url('/api/v2/user-profile');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      if (handle != null && handle.trim().isNotEmpty) {
        queryParams['handle'] = handle.trim();
      }
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success(ActivityPubProfileSummary.fromJson(results));
        }
        return Failure(HttpException('Invalid profile summary payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<Map<String, dynamic>>> followUserByHandle(String handle) async {
    try {
      final response = await _post(
        _url('/api/v2/user-profile/follow'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'handle': handle.trim()}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is Map<String, dynamic>) {
          return Success(results);
        }
        return const Success({'follow_status': 'approved'});
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> unfollowUserByHandle(String handle) async {
    try {
      final response = await _post(
        _url('/api/v2/user-profile/unfollow'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'handle': handle.trim()}),
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<PaginatedResult<WorkoutReply>>> getRouteSegmentReplies(
    int id, {
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final baseUri = _url('/api/v2/route-segments/$id/replies');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(WorkoutReply.fromJson)
                .toList()
            : <WorkoutReply>[];
        final totalPages = decoded is Map<String, dynamic>
            ? (decoded['total_pages'] as num?)?.toInt() ?? 1
            : 1;
        final totalCount = decoded is Map<String, dynamic>
            ? (decoded['total_count'] as num?)?.toInt() ?? items.length
            : items.length;
        return Success(PaginatedResult(
          items: items,
          page: page,
          perPage: perPage,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<WorkoutReply>> createRouteSegmentReply(
    int id,
    String content,
  ) async {
    try {
      final response = await _post(
        _url('/api/v2/route-segments/$id/replies'),
        extraHeaders: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: jsonEncode({'content': content}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final apiResponse = ApiResponse.fromJson<WorkoutReply, dynamic>(
            decoded,
            (json) => WorkoutReply.fromJson(json as Map<String, dynamic>),
          );
          try {
            return Success(apiResponse.getOrThrow());
          } on Exception catch (e) {
            return Failure(e);
          }
        }
        return Failure(HttpException('Invalid reply payload'));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<void>> deleteRouteSegmentReply(int id, int replyId) async {
    try {
      final response =
          await _delete(_url('/api/v2/route-segments/$id/replies/$replyId'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Success(0);
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<Result<PaginatedResult<RouteSegmentDetail>>> getRouteSegments({
    RouteSegmentFilterParams? filters,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final baseUri = _url('/api/v2/route-segments');
      final queryParams = Map<String, String>.from(baseUri.queryParameters);
      queryParams['page'] = page.toString();
      queryParams['per_page'] = perPage.toString();
      if (filters != null) {
        queryParams.addAll(filters.toQueryParameters());
      }
      final response =
          await _get(baseUri.replace(queryParameters: queryParams));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        final items = results is List
            ? results
                .whereType<Map<String, dynamic>>()
                .map(RouteSegmentDetail.fromJson)
                .toList()
            : <RouteSegmentDetail>[];
        final totalPages = decoded is Map<String, dynamic>
            ? (decoded['total_pages'] as num?)?.toInt() ?? 1
            : 1;
        final totalCount = decoded is Map<String, dynamic>
            ? (decoded['total_count'] as num?)?.toInt() ?? items.length
            : items.length;
        return Success(PaginatedResult(
          items: items,
          page: page,
          perPage: perPage,
          totalPages: totalPages,
          totalCount: totalCount,
        ));
      }
      return _apiErrorFromResponse(response);
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
