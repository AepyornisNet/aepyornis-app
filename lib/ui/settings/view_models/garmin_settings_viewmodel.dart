import 'package:flutter/foundation.dart';
import 'package:flutter_command/flutter_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/services/background_sync_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/measurement_sync_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';

class GarminSettingsViewModel extends ChangeNotifier {
  GarminSettingsViewModel({
    required GarminConnectService garminService,
    required MeasurementRepository measurementRepository,
    SharedPreferencesService? sharedPreferencesService,
    MeasurementSyncService? measurementSyncService,
    BackgroundSyncService? backgroundSyncService,
  })  : _garminService = garminService,
        _sharedPreferencesService =
            sharedPreferencesService ?? SharedPreferencesService(),
        _measurementSyncService = measurementSyncService ??
            MeasurementSyncService(
              measurementRepository: measurementRepository,
              healthConnectService: HealthConnectService(),
              garminService: garminService,
              sharedPreferencesService:
                  sharedPreferencesService ?? SharedPreferencesService(),
            ),
        _backgroundSyncService = backgroundSyncService {
    connect = Command.createAsync(_connect, initialValue: null);
    disconnect = Command.createAsyncNoParam(_disconnect, initialValue: null);
    syncMeasurements =
        Command.createAsync(_syncMeasurements, initialValue: null);
    setAutoSync = Command.createAsync(_setAutoSync, initialValue: null);
    loadConnectionStatus();
  }

  final GarminConnectService _garminService;
  final SharedPreferencesService _sharedPreferencesService;
  final MeasurementSyncService _measurementSyncService;
  final BackgroundSyncService? _backgroundSyncService;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  bool _isLoadingStatus = true;
  bool get isLoadingStatus => _isLoadingStatus;

  bool _isAutoSyncEnabled = false;
  bool get isAutoSyncEnabled => _isAutoSyncEnabled;

  late Command<String, Result<void>?> connect;
  late Command<void, Result<void>?> disconnect;
  late Command<int, Result<int>?> syncMeasurements;
  late Command<bool, Result<bool>?> setAutoSync;

  Future<void> loadConnectionStatus() async {
    _isConnected = await _garminService.isConnected();
    _isAutoSyncEnabled = _isConnected &&
        await _sharedPreferencesService.getAutoSyncGarminMeasurements();
    _isLoadingStatus = false;
    notifyListeners();
  }

  Future<Result<void>> _connect(String apiKey) async {
    try {
      await _garminService.connect(apiKey);
      _isConnected = true;
      notifyListeners();
      return const Success(0);
    } on Exception catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  Future<Result<void>> _disconnect() async {
    try {
      await _garminService.disconnect();
      await _sharedPreferencesService.setAutoSyncGarminMeasurements(false);
      await _backgroundSyncService?.syncScheduleWithPreferences();
      _isConnected = false;
      _isAutoSyncEnabled = false;
      notifyListeners();
      return const Success(0);
    } on Exception catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  Future<Result<bool>> _setAutoSync(bool enabled) async {
    await _sharedPreferencesService.setAutoSyncGarminMeasurements(enabled);
    await _backgroundSyncService?.syncScheduleWithPreferences();
    _isAutoSyncEnabled = enabled;
    notifyListeners();
    return Success(enabled);
  }

  Future<Result<int>> _syncMeasurements(int days) {
    return _measurementSyncService.syncGarminMeasurements(days);
  }
}
