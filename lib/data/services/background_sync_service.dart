import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository_remote.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository_remote.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/measurement_sync_service.dart';
import 'package:aepyornis_app/data/services/oauth_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';

const String measurementAutoSyncTaskUniqueName =
    'net.aepyornis.app.measurementAutoSync';
const String measurementAutoSyncTaskName = 'measurementAutoSync';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      final prefs = SharedPreferencesService();
      final syncHealth = await prefs.getAutoSyncHealthMeasurements();
      final syncGarmin = await prefs.getAutoSyncGarminMeasurements();
      if (!syncHealth && !syncGarmin) {
        return true;
      }

      final apiClient = ApiClient();
      final authStorage = AuthStorageService();
      final oauthService = OAuthService(storage: authStorage);
      final authRepository = AuthRepositoryRemote(
        apiClient: apiClient,
        oauthService: oauthService,
        authStorageService: authStorage,
      );

      final isAuthenticated = await authRepository.isAuthenticated;
      if (!isAuthenticated) {
        return true;
      }

      final measurementRepository =
          MeasurementRepositoryRemote(apiClient: apiClient);
      final healthService = HealthConnectService();
      final garminService =
          GarminConnectService(storage: GarminStorageService());
      final syncService = MeasurementSyncService(
        measurementRepository: measurementRepository,
        healthConnectService: healthService,
        garminService: garminService,
        sharedPreferencesService: prefs,
      );

      if (syncHealth) {
        await syncService.syncHealthMeasurements(
          MeasurementSyncService.defaultAutoSyncDays,
          allowInteractivePrompt: false,
          refreshCache: false,
        );
      }
      if (syncGarmin) {
        await syncService.syncGarminMeasurements(
          MeasurementSyncService.defaultAutoSyncDays,
          refreshCache: false,
        );
      }

      return true;
    } catch (e) {
      debugPrint('[BackgroundSync] Task $task failed: $e');
      return false;
    }
  });
}

/// Manages periodic background measurement sync scheduling via [Workmanager].
class BackgroundSyncService {
  BackgroundSyncService({
    required SharedPreferencesService sharedPreferencesService,
  }) : _sharedPreferencesService = sharedPreferencesService;

  final SharedPreferencesService _sharedPreferencesService;
  bool _initialized = false;

  static const Duration syncFrequency = Duration(hours: 6);

  bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<void> initialize() async {
    if (!_isSupportedPlatform || _initialized) {
      return;
    }
    await Workmanager().initialize(callbackDispatcher);
    _initialized = true;
    await syncScheduleWithPreferences();
  }

  Future<void> syncScheduleWithPreferences() async {
    if (!_isSupportedPlatform) {
      return;
    }
    final syncHealth =
        await _sharedPreferencesService.getAutoSyncHealthMeasurements();
    final syncGarmin =
        await _sharedPreferencesService.getAutoSyncGarminMeasurements();

    if (syncHealth || syncGarmin) {
      await Workmanager().registerPeriodicTask(
        measurementAutoSyncTaskUniqueName,
        measurementAutoSyncTaskName,
        frequency: syncFrequency,
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
        constraints: Constraints(
          networkType: NetworkType.connected,
        ),
      );
    } else {
      await Workmanager().cancelByUniqueName(measurementAutoSyncTaskUniqueName);
    }
  }

  /// Runs a silent catch-up sync in the foreground if auto-sync is enabled.
  Future<void> runCatchUpSyncIfEnabled({
    required MeasurementSyncService syncService,
  }) async {
    final syncHealth =
        await _sharedPreferencesService.getAutoSyncHealthMeasurements();
    final syncGarmin =
        await _sharedPreferencesService.getAutoSyncGarminMeasurements();

    if (syncHealth) {
      await syncService.syncHealthMeasurements(
        MeasurementSyncService.defaultAutoSyncDays,
        allowInteractivePrompt: false,
      );
    }
    if (syncGarmin) {
      await syncService.syncGarminMeasurements(
        MeasurementSyncService.defaultAutoSyncDays,
      );
    }
  }
}
