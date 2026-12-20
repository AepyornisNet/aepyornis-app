import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:command_it/command_it.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/background_sync_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_connect_service.dart';
import 'package:aepyornis_app/data/services/garmin/garmin_storage_service.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/measurement_sync_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';

class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel({
    required AuthRepository authRepository,
    required SharedPreferencesService sharedPreferencesService,
    required HealthConnectService healthConnectService,
    required MeasurementRepository measurementRepository,
    MeasurementSyncService? measurementSyncService,
    BackgroundSyncService? backgroundSyncService,
    ApiClient? apiClient,
  })  : _authRepository = authRepository,
        _sharedPreferencesService = sharedPreferencesService,
        _healthConnectService = healthConnectService,
        _measurementSyncService = measurementSyncService ??
            MeasurementSyncService(
              measurementRepository: measurementRepository,
              healthConnectService: healthConnectService,
              garminService:
                  GarminConnectService(storage: GarminStorageService()),
              sharedPreferencesService: sharedPreferencesService,
            ),
        _backgroundSyncService = backgroundSyncService,
        _apiClient = apiClient {
    logout = Command.createAsyncNoParam(_logout, initialValue: null);
    connectHealth =
        Command.createAsyncNoParam(_connectHealth, initialValue: null);
    disconnectHealth =
        Command.createAsyncNoParam(_disconnectHealth, initialValue: null);
    syncHealthMeasurements =
        Command.createAsync(_syncHealthMeasurements, initialValue: null);
    setHealthAutoSync =
        Command.createAsync(_setHealthAutoSync, initialValue: null);
    _authRepository.addListener(_onAuthChanged);
    _checkHammerheadAvailability();
    loadHealthStatus();
  }

  void _onAuthChanged() => notifyListeners();

  @override
  void dispose() {
    _authRepository.removeListener(_onAuthChanged);
    super.dispose();
  }

  User? get currentUser => _authRepository.currentUser;

  String get displayName {
    final u = currentUser;
    if (u == null) return '';
    if (u.name.trim().isNotEmpty) return u.name.trim();
    return u.username;
  }

  String get fullHandle {
    final u = currentUser;
    if (u == null || u.username.isEmpty) return '';
    if (u.domain != null && u.domain!.trim().isNotEmpty) {
      return '@${u.username}@${u.domain!.trim()}';
    }
    return '@${u.username}';
  }

  String? get resolvedAvatarUrl => _apiClient?.resolveUrl(currentUser?.iconUrl);

  Map<String, String>? get avatarHeaders =>
      _apiClient?.headersForUrl(resolvedAvatarUrl);

  final AuthRepository _authRepository;
  final SharedPreferencesService _sharedPreferencesService;
  final HealthConnectService _healthConnectService;
  final MeasurementSyncService _measurementSyncService;
  final BackgroundSyncService? _backgroundSyncService;
  final ApiClient? _apiClient;

  bool _isHammerheadAvailable = false;
  bool get isHammerheadAvailable => _isHammerheadAvailable;

  bool _isHealthConnected = false;
  bool get isHealthConnected => _isHealthConnected;

  bool _isLoadingHealthStatus = true;
  bool get isLoadingHealthStatus => _isLoadingHealthStatus;

  bool _isHealthAutoSyncEnabled = false;
  bool get isHealthAutoSyncEnabled => _isHealthAutoSyncEnabled;

  Future<void> loadHealthStatus() async {
    final autoSync =
        await _sharedPreferencesService.getAutoSyncHealthMeasurements();
    final enabled = await _sharedPreferencesService.getSyncHealthConnect();
    if (!enabled) {
      _isHealthConnected = false;
      _isHealthAutoSyncEnabled = false;
      _isLoadingHealthStatus = false;
      notifyListeners();
      return;
    }
    final ready = await _healthConnectService.isReady();
    final granted = ready && await _healthConnectService.hasPermissions();
    _isHealthConnected = granted;
    _isHealthAutoSyncEnabled = granted && autoSync;
    _isLoadingHealthStatus = false;
    notifyListeners();
  }

  Future<void> _checkHammerheadAvailability() async {
    final client = _apiClient;
    if (client == null) return;
    final res = await client.getHammerheadConnection();
    res.fold(
      (conn) {
        _isHammerheadAvailable = conn.configured || conn.connected;
        notifyListeners();
      },
      (_) {},
    );
  }

  late Command<void, Result<void>?> logout;
  late Command<void, bool?> connectHealth;
  late Command<void, void> disconnectHealth;
  late Command<int, Result<int>?> syncHealthMeasurements;
  late Command<bool, Result<bool>?> setHealthAutoSync;

  Future<Result<void>?> _logout() async {
    return await _authRepository.logout();
  }

  Future<void> _disconnectHealth() async {
    await _sharedPreferencesService.setSyncHealthConnect(false);
    await _sharedPreferencesService.setAutoSyncHealthMeasurements(false);
    await _backgroundSyncService?.syncScheduleWithPreferences();
    _isHealthConnected = false;
    _isHealthAutoSyncEnabled = false;
    notifyListeners();
  }

  Future<bool> _connectHealth() async {
    final ready = await _healthConnectService.isReady();
    if (!ready) {
      await _sharedPreferencesService.setSyncHealthConnect(false);
      _isHealthConnected = false;
      notifyListeners();
      return false;
    }

    final alreadyGranted = await _healthConnectService.hasPermissions();
    if (alreadyGranted) {
      await _sharedPreferencesService.setSyncHealthConnect(true);
      _isHealthConnected = true;
      notifyListeners();
      return true;
    }

    final granted = await _healthConnectService.requestPermissions();
    await _sharedPreferencesService.setSyncHealthConnect(granted);
    _isHealthConnected = granted;
    notifyListeners();
    return granted;
  }

  Future<Result<bool>> _setHealthAutoSync(bool enabled) async {
    if (enabled) {
      final hasBg =
          await _healthConnectService.requestBackgroundReadPermission();
      if (!hasBg) {
        await _sharedPreferencesService.setAutoSyncHealthMeasurements(false);
        await _backgroundSyncService?.syncScheduleWithPreferences();
        _isHealthAutoSyncEnabled = false;
        notifyListeners();
        return Failure(Exception('health_background_permission_denied'));
      }
    }

    await _sharedPreferencesService.setAutoSyncHealthMeasurements(enabled);
    await _backgroundSyncService?.syncScheduleWithPreferences();
    _isHealthAutoSyncEnabled = enabled;
    notifyListeners();
    return Success(enabled);
  }

  Future<Result<int>> _syncHealthMeasurements(int days) {
    return _measurementSyncService.syncHealthMeasurements(
      days,
      allowInteractivePrompt: true,
    );
  }
}
