import 'dart:convert';

import 'package:http/http.dart' as http;

abstract final class ApiErrorCodes {
  static const String workoutAlreadyExists = 'workout_already_exists';
}

class ApiException implements Exception {
  const ApiException({
    this.statusCode,
    this.errors = const [],
    this.errorCodes = const [],
    this.fallbackMessage = 'Request failed',
  });

  final int? statusCode;
  final List<String> errors;
  final List<String> errorCodes;
  final String fallbackMessage;

  bool hasErrorCode(String code) => errorCodes.contains(code);

  bool get isWorkoutAlreadyExists =>
      hasErrorCode(ApiErrorCodes.workoutAlreadyExists);

  String get message =>
      errors.isNotEmpty ? errors.join('\n') : fallbackMessage;

  @override
  String toString() => message;

  factory ApiException.fromJson(
    Map<String, dynamic> json, {
    int? statusCode,
    String? fallbackMessage,
  }) {
    final errors = _extractStringList(json['errors']);
    final errorCodes = _extractStringList(json['error_codes']);
    return ApiException(
      statusCode: statusCode,
      errors: errors,
      errorCodes: errorCodes,
      fallbackMessage: fallbackMessage ??
          (statusCode != null
              ? 'Request failed ($statusCode)'
              : 'Request failed'),
    );
  }

  factory ApiException.fromResponse(
    http.Response response, {
    String? fallbackMessage,
  }) {
    final fallback =
        fallbackMessage ?? 'Request failed (${response.statusCode})';
    if (response.bodyBytes.isEmpty) {
      return ApiException(
        statusCode: response.statusCode,
        fallbackMessage: fallback,
      );
    }
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is Map<String, dynamic>) {
        return ApiException.fromJson(
          decoded,
          statusCode: response.statusCode,
          fallbackMessage: fallback,
        );
      }
    } catch (_) {
      // Non-JSON response body; fall back to clean message.
    }
    return ApiException(
      statusCode: response.statusCode,
      fallbackMessage: fallback,
    );
  }

  static List<String> _extractStringList(Object? raw) {
    if (raw is! List) return const [];
    return raw
        .map((e) => e?.toString().trim() ?? '')
        .where((s) => s.isNotEmpty)
        .toList();
  }
}
