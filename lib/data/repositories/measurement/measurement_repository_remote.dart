import 'package:result_dart/result_dart.dart';

import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';

class MeasurementRepositoryRemote implements MeasurementRepository {
  MeasurementRepositoryRemote({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;

  List<Measurement>? _cachedMeasurements;
  DateTime? _lastUpdate;

  @override
  Future<Result<Measurement>> getMeasurement({required DateTime date}) async {
    if (_cachedMeasurements == null ||
        (DateTime.now().difference(_lastUpdate!).inMinutes > 5)) {
      final result = await updateMeasurements();
      if (result.isError()) {
        return Failure(Exception('Failed to fetch measurements'));
      }
    }

    final measurement = _cachedMeasurements!.firstWhere(
      (element) =>
          element.date.substring(0, 10) ==
          date.toIso8601String().substring(0, 10),
      orElse: () => Measurement(
        date: date.toIso8601String().substring(0, 10),
        weight: null,
        height: null,
        restingHeartRate: null,
      ),
    );

    return measurement.toSuccess();
  }

  @override
  Future<Result<List<Measurement>>> getMeasurementsBetween({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (_cachedMeasurements == null ||
        DateTime.now().difference(_lastUpdate!).inMinutes > 5) {
      final result = await updateMeasurements();
      if (result.isError()) {
        return Failure(Exception('Failed to fetch measurements'));
      }
    }

    final measurements = _cachedMeasurements!
        .where((element) {
          DateTime measurementDate = DateTime.parse(element.date);
          return (startDate == null || measurementDate.isAfter(startDate)) &&
              (endDate == null ||
                  measurementDate.isBefore(endDate.add(Duration(hours: 23))));
        })
        .toList()
        .reversed
        .toList();

    return measurements.toSuccess();
  }

  @override
  Future<Result<void>> updateMeasurements() async {
    final result = await _apiClient.getDailyMeasurements();
    try {
      final response = result.getOrThrow();
      _cachedMeasurements = response;
      _lastUpdate = DateTime.now();
      return Success(0);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void>> upsertMeasurement({
    required DateTime date,
    int? steps,
    double? weightKg,
    double? heightCm,
    double? ftp,
    int? restingHeartRate,
    int? maxHeartRate,
  }) async {
    final response = await _apiClient.upsertMeasurement(
      date: date,
      steps: steps,
      weightKg: weightKg,
      heightCm: heightCm,
      ftp: ftp,
      restingHeartRate: restingHeartRate,
      maxHeartRate: maxHeartRate,
    );

    try {
      response.getOrThrow();
      _cachedMeasurements = null;
      return Success(0);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void>> deleteMeasurement(String date) async {
    final response = await _apiClient.deleteMeasurement(date);
    if (response.isSuccess()) {
      final datePrefix = date.length >= 10 ? date.substring(0, 10) : date;
      _cachedMeasurements?.removeWhere(
        (m) =>
            (m.date.length >= 10 ? m.date.substring(0, 10) : m.date) ==
            datePrefix,
      );
    }
    return response;
  }
}
