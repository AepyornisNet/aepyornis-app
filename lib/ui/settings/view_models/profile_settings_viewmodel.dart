import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/app_info/app_info.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';

class MetricPreference {
  const MetricPreference({
    this.store = true,
    this.visibility = 'public',
  });

  final bool store;
  final String visibility;

  MetricPreference copyWith({bool? store, String? visibility}) {
    return MetricPreference(
      store: store ?? this.store,
      visibility: visibility ?? this.visibility,
    );
  }

  Map<String, dynamic> toJson() => {
        'store': store,
        'visibility': visibility,
      };
}

class ProfileSettingsViewModel extends ChangeNotifier {
  ProfileSettingsViewModel({
    required AuthRepository authRepository,
    ApiClient? apiClient,
  })  : _authRepository = authRepository,
        _apiClient = apiClient {
    loadProfile = Command.createAsyncNoParam(_loadProfile, initialValue: null);
    saveProfile = Command.createAsyncNoParam(_saveProfile, initialValue: null);
    applyMetricPreferences =
        Command.createAsync(_applyMetricPreferences, initialValue: null);
    enableActivityPub =
        Command.createAsyncNoParam(_enableActivityPub, initialValue: null);
    saveActivityPubSettings = Command.createAsyncNoParam(
        _saveActivityPubSettings,
        initialValue: null);
    uploadAvatar = Command.createAsync(_uploadAvatar, initialValue: null);
    deleteAvatar =
        Command.createAsyncNoParam(_deleteAvatar, initialValue: null);
    refreshWorkouts =
        Command.createAsyncNoParam(_refreshWorkouts, initialValue: null);
    _applyUser(_authRepository.currentUser);
  }

  static const int maxAvatarBytes = 5 * 1024 * 1024;

  static const List<String> allMetricKeys = [
    'heart-rate',
    'cadence',
    'speed',
    'power',
    'temperature',
    'elevation',
    'respiration-rate',
  ];

  final AuthRepository _authRepository;
  final ApiClient? _apiClient;

  late Command<void, Result<User>?> loadProfile;
  late Command<void, Result<User>?> saveProfile;
  late Command<bool, Result<int>?> applyMetricPreferences;
  late Command<void, Result<bool>?> enableActivityPub;
  late Command<void, Result<User>?> saveActivityPubSettings;
  late Command<({List<int> bytes, String filename}), Result<User>?>
      uploadAvatar;
  late Command<void, Result<User>?> deleteAvatar;
  late Command<void, Result<String>?> refreshWorkouts;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  AppInfo? appInfo;
  bool get isActivityPubEnabledOnServer => appInfo?.activityPubActive ?? true;

  bool activityPub = false;
  bool manuallyApprovesFollowers = false;
  String bio = '';
  String? actorIri;
  bool hasApKeys = false;
  String? publicKeyFingerprint;
  String username = '';
  String? domain;
  String? iconUrl;

  String? get resolvedAvatarUrl => _apiClient?.resolveUrl(iconUrl);
  Map<String, String>? get avatarHeaders =>
      _apiClient?.headersForUrl(resolvedAvatarUrl);

  String get fullHandle {
    if (username.isEmpty) return '';
    if (domain != null && domain!.trim().isNotEmpty) {
      return '@$username@${domain!.trim()}';
    }
    return '@$username';
  }

  // Editable fields
  String name = '';
  String birthdate = '';
  String totalsShow = 'all';
  String timezone = 'UTC';
  String language = 'browser';
  String theme = 'browser';
  String mapStyle = 'default';
  bool preferFullDate = false;
  String defaultWorkoutVisibility = '';
  bool storeOriginalFile = true;
  Map<String, MetricPreference> defaultMetricPreferences =
      _defaultMetricPreferences();

  // Preferred units
  String speedUnit = 'km/h';
  String distanceUnit = 'km';
  String elevationUnit = 'm';
  String weightUnit = 'kg';
  String heightUnit = 'cm';

  // Preserved server-only flags so PUT /profile doesn't overwrite them
  bool _apiActive = false;
  String _autoImportDirectory = '';

  bool get hasUnstoredWithOriginalFile {
    if (!storeOriginalFile) return false;
    return allMetricKeys.any(
      (k) => !(defaultMetricPreferences[k]?.store ?? true),
    );
  }

  static const List<String> _privateByDefaultMetrics = [
    'heart-rate',
    'respiration-rate',
  ];

  static String _defaultVisibilityForMetric(String key) =>
      _privateByDefaultMetrics.contains(key) ? '' : 'public';

  static Map<String, MetricPreference> _defaultMetricPreferences() {
    return {
      for (final key in allMetricKeys)
        key: MetricPreference(visibility: _defaultVisibilityForMetric(key)),
    };
  }

  static Map<String, MetricPreference> _normalizeMetricPreferences(
    Map<String, dynamic>? raw,
  ) {
    final base = _defaultMetricPreferences();
    if (raw == null) return base;
    for (final key in allMetricKeys) {
      final entry = raw[key];
      if (entry is Map<String, dynamic>) {
        final store = entry['store'] is bool ? entry['store'] as bool : true;
        final vis = entry['visibility'] is String
            ? entry['visibility'] as String
            : _defaultVisibilityForMetric(key);
        base[key] = MetricPreference(store: store, visibility: vis);
      }
    }
    return base;
  }

  void setMetricStore(String key, bool store) {
    final current = defaultMetricPreferences[key] ?? const MetricPreference();
    defaultMetricPreferences[key] = current.copyWith(store: store);
    notifyListeners();
  }

  void setMetricVisibility(String key, String visibility) {
    final current = defaultMetricPreferences[key] ?? const MetricPreference();
    defaultMetricPreferences[key] = current.copyWith(visibility: visibility);
    notifyListeners();
  }

  void _applyUser(User? user) {
    if (user == null) return;
    name = user.name;
    username = user.username;
    domain = user.domain;
    iconUrl = user.iconUrl;
    activityPub = user.activityPub;
    manuallyApprovesFollowers = user.manuallyApprovesFollowers;
    bio = user.bio;
    actorIri = user.actorIri;
    hasApKeys = user.hasApKeys;
    publicKeyFingerprint = user.publicKeyFingerprint;
    final rawBirthdate = user.birthdate ?? '';
    birthdate = rawBirthdate.contains('T')
        ? rawBirthdate.split('T').first
        : rawBirthdate;

    final p = user.profile;
    if (p != null) {
      totalsShow = p.totalsShow?.toJson() ?? 'all';
      if (totalsShow.isEmpty) totalsShow = 'all';
      timezone = p.timezone.isNotEmpty ? p.timezone : 'UTC';
      language = p.language.isNotEmpty ? p.language : 'browser';
      theme = p.theme == 'system'
          ? 'browser'
          : (p.theme.isNotEmpty ? p.theme : 'browser');
      mapStyle = (p.mapTheme != null && p.mapTheme!.isNotEmpty)
          ? p.mapTheme!
          : 'default';
      preferFullDate = p.preferFullDate;
      defaultWorkoutVisibility = p.defaultWorkoutVisibility;
      storeOriginalFile = p.storeOriginalFile;
      defaultMetricPreferences =
          _normalizeMetricPreferences(p.defaultMetricPreferences);
      _apiActive = p.apiActive;
      _autoImportDirectory = p.autoImportDirectory ?? '';

      final u = p.preferredUnits;
      if (u != null) {
        speedUnit = u.speed == 'kmh' ? 'km/h' : u.speed;
        distanceUnit = u.distance;
        elevationUnit = u.elevation;
        weightUnit = u.weight;
        heightUnit = u.height;
      }
    }
  }

  Future<Result<User>> _loadProfile() async {
    _isLoading = true;
    notifyListeners();
    if (_apiClient != null) {
      final infoRes = await _apiClient.getAppInfo();
      infoRes.fold(
        (info) => appInfo = info,
        (_) {},
      );
    }
    final res = await _authRepository.getProfile();
    res.fold(
      (user) => _applyUser(user),
      (_) {},
    );
    _isLoading = false;
    notifyListeners();
    return res;
  }

  Future<Result<User>> _saveProfile() async {
    final payload = <String, dynamic>{
      'name': name.trim(),
      if (birthdate.trim().isNotEmpty) 'birthdate': birthdate.trim(),
      'totals_show': totalsShow,
      'timezone': timezone.trim().isNotEmpty ? timezone.trim() : 'UTC',
      'language': language,
      'theme': theme,
      'map_style': mapStyle,
      'auto_import_directory': _autoImportDirectory,
      'api_active': _apiActive,
      'default_workout_visibility': defaultWorkoutVisibility,
      'store_original_file': storeOriginalFile,
      'default_metric_preferences': {
        for (final key in allMetricKeys)
          key: (defaultMetricPreferences[key] ?? const MetricPreference())
              .toJson(),
      },
      'prefer_full_date': preferFullDate,
      'preferred_units': {
        'speed': speedUnit,
        'distance': distanceUnit,
        'elevation': elevationUnit,
        'weight': weightUnit,
        'height': heightUnit,
      },
    };

    final res = await _authRepository.updateProfile(payload);
    res.fold(
      (user) {
        _applyUser(user);
        notifyListeners();
      },
      (_) {},
    );
    return res;
  }

  Future<Result<int>> _applyMetricPreferences(bool purgeDisabledData) async {
    final saveRes = await _saveProfile();
    if (saveRes.isError()) {
      return Failure(
        saveRes.exceptionOrNull() ?? Exception('Failed to save profile'),
      );
    }
    return _authRepository.applyMetricPreferences(
      purgeDisabledData: purgeDisabledData,
    );
  }

  Future<Result<bool>> _enableActivityPub() async {
    final res = await _authRepository.enableActivityPub();
    res.fold(
      (enabled) {
        activityPub = enabled;
        notifyListeners();
      },
      (_) {},
    );
    return res;
  }

  Future<Result<User>> _saveActivityPubSettings() async {
    final res = await _authRepository.updateActivityPubSettings(
      activityPub: activityPub,
      manuallyApprovesFollowers: manuallyApprovesFollowers,
      bio: bio.trim(),
    );
    res.fold(
      (user) {
        _applyUser(user);
        notifyListeners();
      },
      (_) {},
    );
    return res;
  }

  Future<Result<User>> _uploadAvatar(
    ({List<int> bytes, String filename}) input,
  ) async {
    final res =
        await _authRepository.uploadProfileAvatar(input.bytes, input.filename);
    res.fold(
      (user) {
        _applyUser(user);
        notifyListeners();
      },
      (_) {},
    );
    return res;
  }

  Future<Result<User>> _deleteAvatar() async {
    final res = await _authRepository.deleteProfileAvatar();
    res.fold(
      (user) {
        _applyUser(user);
        notifyListeners();
      },
      (_) {},
    );
    return res;
  }

  Future<Result<String>> _refreshWorkouts() {
    return _authRepository.refreshWorkouts();
  }
}
