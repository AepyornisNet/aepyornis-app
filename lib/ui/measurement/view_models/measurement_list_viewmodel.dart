import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';

class MeasurementSaveParams {
  const MeasurementSaveParams({
    required this.date,
    this.weightKg,
    this.heightCm,
    this.steps,
    this.ftp,
    this.restingHeartRate,
    this.maxHeartRate,
  });

  final DateTime date;
  final double? weightKg;
  final double? heightCm;
  final int? steps;
  final double? ftp;
  final int? restingHeartRate;
  final int? maxHeartRate;
}

class MeasurementListViewModel extends ChangeNotifier {
  MeasurementListViewModel({
    required MeasurementRepository measurementRepository,
  }) : _measurementRepository = measurementRepository {
    loadMeasurements =
        Command.createAsyncNoParam(_loadMeasurements, initialValue: []);
    saveMeasurement = Command.createAsync(_saveMeasurement, initialValue: null);
    deleteMeasurement =
        Command.createAsync(_deleteMeasurement, initialValue: null);
  }

  final MeasurementRepository _measurementRepository;

  late Command<void, List<Measurement>> loadMeasurements;
  late Command<MeasurementSaveParams, Result<void>?> saveMeasurement;
  late Command<String, Result<void>?> deleteMeasurement;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Measurement> measurements = [];

  Future<List<Measurement>> _loadMeasurements() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updateRes = await _measurementRepository.updateMeasurements();
      if (updateRes.isError()) {
        _errorMessage = updateRes.exceptionOrNull()?.toString();
        return measurements;
      }

      final res = await _measurementRepository.getMeasurementsBetween();
      res.fold(
        (list) {
          final sorted = List<Measurement>.from(list)
            ..sort((a, b) => b.date.compareTo(a.date));
          measurements = sorted;
        },
        (err) => _errorMessage = err.toString(),
      );
      return measurements;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Result<void>> _saveMeasurement(MeasurementSaveParams params) async {
    final res = await _measurementRepository.upsertMeasurement(
      date: params.date,
      weightKg: params.weightKg,
      heightCm: params.heightCm,
      steps: params.steps,
      ftp: params.ftp,
      restingHeartRate: params.restingHeartRate,
      maxHeartRate: params.maxHeartRate,
    );
    if (res.isSuccess()) {
      await _loadMeasurements();
    }
    return res;
  }

  Future<Result<void>> _deleteMeasurement(String date) async {
    final res = await _measurementRepository.deleteMeasurement(date);
    if (res.isSuccess()) {
      final prefix = date.length >= 10 ? date.substring(0, 10) : date;
      measurements.removeWhere(
        (m) =>
            (m.date.length >= 10 ? m.date.substring(0, 10) : m.date) == prefix,
      );
      notifyListeners();
    }
    return res;
  }
}
