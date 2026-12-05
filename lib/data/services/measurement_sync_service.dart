import 'dart:async';

import 'package:intl/intl.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';

/// Shared service for syncing daily measurements from Health Connect and Garmin Connect.
class MeasurementSyncService {
  MeasurementSyncService({
    required MeasurementRepository measurementRepository,
    required HealthConnectService healthConnectService,
    required GarminConnectService garminService,
    required SharedPreferencesService sharedPreferencesService,
  })  : _measurementRepository = measurementRepository,
        _healthConnectService = healthConnectService,
        _garminService = garminService,
        _sharedPreferencesService = sharedPreferencesService;

  final MeasurementRepository _measurementRepository;
  final HealthConnectService _healthConnectService;
  final GarminConnectService _garminService;
  final SharedPreferencesService _sharedPreferencesService;

  final DateFormat _isoDateFormatter = DateFormat('yyyy-MM-dd');

  /// Default lookback window for automatic background measurement syncs.
  static const int defaultAutoSyncDays = 7;

  /// Syncs daily measurements from Health Connect / Apple Health for [days] days.
  Future<Result<int>> syncHealthMeasurements(
    int days, {
    bool allowInteractivePrompt = false,
    bool refreshCache = true,
  }) async {
    if (days <= 0) {
      return Failure(Exception('invalid_days'));
    }

    final ready = await _healthConnectService.isReady();
    if (!ready) {
      if (allowInteractivePrompt) {
        await _sharedPreferencesService.setSyncHealthConnect(false);
      }
      return Failure(Exception('health_connect_unavailable'));
    }

    var hasPermissions = await _healthConnectService.hasPermissions();
    if (!hasPermissions && allowInteractivePrompt) {
      hasPermissions = await _healthConnectService.requestPermissions();
    }
    if (!hasPermissions) {
      if (allowInteractivePrompt) {
        await _sharedPreferencesService.setSyncHealthConnect(false);
      }
      return Failure(Exception('health_connect_permissions_denied'));
    }

    List<Measurement> existingMeasurements;
    try {
      final existingResult =
          await _measurementRepository.getMeasurementsBetween();
      existingMeasurements = existingResult.getOrThrow();
    } on Exception catch (e) {
      return Failure(e);
    }

    final existingDates = existingMeasurements.map((m) => m.date).toSet();
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);

    var syncedCount = 0;
    for (int offset = 0; offset < days; offset++) {
      final date = startOfToday.subtract(Duration(days: offset));
      final dateKey = _isoDateFormatter.format(date);
      if (existingDates.contains(dateKey)) {
        continue;
      }

      final metrics = await _healthConnectService.readDailyMetrics(date);
      if (metrics == null || _isMetricsEmpty(metrics)) {
        continue;
      }

      final upsertResult = await _measurementRepository.upsertMeasurement(
        date: metrics.date,
        steps: metrics.steps > 0 ? metrics.steps : null,
        weightKg: metrics.weightKg,
        heightCm: metrics.heightCm,
        restingHeartRate: metrics.restingHeartRateBpm,
      );

      try {
        upsertResult.getOrThrow();
        syncedCount++;
        existingDates.add(dateKey);
      } on Exception catch (e) {
        return Failure(e);
      }
    }

    if (refreshCache) {
      unawaited(_measurementRepository.updateMeasurements());
    }

    return Success(syncedCount);
  }

  /// Syncs daily measurements from Garmin Connect for [days] days.
  Future<Result<int>> syncGarminMeasurements(
    int days, {
    bool refreshCache = true,
  }) async {
    if (days <= 0) {
      return Failure(Exception('invalid_days'));
    }

    if (!await _garminService.isConnected()) {
      return Failure(Exception('garmin_not_connected'));
    }

    List<Measurement> existingMeasurements;
    try {
      final existingResult =
          await _measurementRepository.getMeasurementsBetween();
      existingMeasurements = existingResult.getOrThrow();
    } on Exception catch (e) {
      return Failure(e);
    }

    final existingDates = existingMeasurements.map((m) => m.date).toSet();
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    final startDate = startOfToday.subtract(Duration(days: days - 1));

    Map<String, double> weightsByDate = {};
    try {
      weightsByDate = await _garminService.getWeightRange(
        startDate,
        startOfToday,
      );
    } catch (_) {
      // Weight endpoint is optional; continue syncing daily summaries.
    }

    var syncedCount = 0;
    for (var offset = 0; offset < days; offset++) {
      final date = startOfToday.subtract(Duration(days: offset));
      final dateKey = _isoDateFormatter.format(date);
      if (existingDates.contains(dateKey)) {
        continue;
      }

      try {
        final summary = await _garminService.getDailySummary(date);
        final weightKg = weightsByDate[dateKey];
        final steps = summary?.steps;
        final restingHeartRate = summary?.restingHeartRate;

        if (steps == null && weightKg == null && restingHeartRate == null) {
          continue;
        }

        final upsertResult = await _measurementRepository.upsertMeasurement(
          date: date,
          steps: steps,
          weightKg: weightKg,
          restingHeartRate: restingHeartRate,
        );
        if (upsertResult.isSuccess()) {
          syncedCount++;
          existingDates.add(dateKey);
        }
      } catch (_) {
        // Skip days that fail or have no data so remaining days can still sync.
      }
    }

    if (refreshCache && syncedCount > 0) {
      unawaited(_measurementRepository.updateMeasurements());
    }

    return Success(syncedCount);
  }

  bool _isMetricsEmpty(DailyHealthMetrics metrics) {
    return metrics.steps <= 0 &&
        metrics.weightKg == null &&
        metrics.heightCm == null &&
        metrics.restingHeartRateBpm == null;
  }
}
