import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';

abstract class ApiResponse<T> {
  static const String _jsonNodeResults = "results";
  static const String _jsonNodeErrors = "errors";

  static ResultDart<T, ApiException> fromJson<T extends Object, U>(
    Map<String, dynamic> json,
    T Function(U) mapper,
  ) {
    final errors = json[_jsonNodeErrors];
    if (errors is List && errors.isNotEmpty) {
      return Failure(ApiException.fromJson(json));
    } else if (json[_jsonNodeResults] != null) {
      return Success(mapper(json[_jsonNodeResults]));
    } else {
      return const Failure(
        ApiException(fallbackMessage: 'Invalid response'),
      );
    }
  }
}
