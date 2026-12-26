import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/model/api_exception.dart';
import 'package:aepyornis_app/data/services/share_intent_service.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';

class WorkoutCreateViewModel extends ChangeNotifier {
  static const List<String> supportedExtensions = [
    'fit',
    'ftb',
    'gpx',
    'tcx',
    'zip',
  ];

  WorkoutCreateViewModel({
    required WorkoutRepository workoutRepository,
    AuthRepository? authRepository,
    ShareIntentService? shareIntentService,
  })  : _workoutRepository = workoutRepository,
        _authRepository = authRepository,
        _shareIntentService = shareIntentService {
    _applyProfileMetricDefaults();
    _shareIntentService?.addListener(_onShareIntentChanged);
    _checkAndProcessShareIntent();
  }

  final WorkoutRepository _workoutRepository;
  final AuthRepository? _authRepository;
  final ShareIntentService? _shareIntentService;

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  bool _isEditMode = false;
  bool get isEditMode => _isEditMode;

  int? _editingWorkoutId;
  int? get editingWorkoutId => _editingWorkoutId;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _errorCode;
  String? get errorCode => _errorCode;

  bool get isWorkoutAlreadyExistsError =>
      _errorCode == ApiErrorCodes.workoutAlreadyExists;

  String? _successMessage;
  String? get successMessage => _successMessage;

  // Equipment
  List<Equipment> _equipmentList = [];
  List<Equipment> get equipmentList => _equipmentList;

  // File Upload State
  List<PlatformFile> _selectedFiles = [];
  List<PlatformFile> get selectedFiles => _selectedFiles;

  List<PlatformFile> _selectedPhotos = [];
  List<PlatformFile> get selectedPhotos => _selectedPhotos;

  static const int maxPhotos = 10;
  static const int maxPhotoBytes = 10 * 1024 * 1024;
  static const Set<String> allowedPhotoExtensions = {
    'png',
    'jpg',
    'jpeg',
    'gif',
  };

  String _fileUploadType = 'auto';
  String get fileUploadType => _fileUploadType;

  String _fileNotes = '';
  String get fileNotes => _fileNotes;

  // Manual Workout State
  String _manualWorkoutType = '';
  String get manualWorkoutType => _manualWorkoutType;

  String _name = '';
  String get name => _name;

  DateTime _date = DateTime.now();
  DateTime get date => _date;

  String _visibility = '';
  String get visibility => _visibility;

  String _location = '';
  String get location => _location;

  int _durationHours = 0;
  int get durationHours => _durationHours;

  int _durationMinutes = 0;
  int get durationMinutes => _durationMinutes;

  int _durationSeconds = 0;
  int get durationSeconds => _durationSeconds;

  double _distanceKm = 0.0;
  double get distanceKm => _distanceKm;

  int _repetitions = 0;
  int get repetitions => _repetitions;

  double _weightKg = 0.0;
  double get weightKg => _weightKg;

  String _manualNotes = '';
  String get manualNotes => _manualNotes;

  String _customType = '';
  String get customType => _customType;

  final List<int> _selectedEquipmentIds = [];
  List<int> get selectedEquipmentIds => _selectedEquipmentIds;

  // Per-workout metric storage & visibility (matching ab82926c)
  static const List<String> metricKeys = ProfileSettingsViewModel.allMetricKeys;
  static const List<String> _privateByDefaultMetrics = [
    'heart-rate',
    'respiration-rate',
  ];

  bool _hasOriginalFile = false;
  bool get hasOriginalFile => _hasOriginalFile;

  bool _storeOriginalFile = true;
  bool get storeOriginalFile => _storeOriginalFile;

  Map<String, MetricPreference> _metricPreferences =
      _defaultMetricPreferences();
  Map<String, MetricPreference> get metricPreferences => _metricPreferences;

  Map<String, MetricPreference> _initialMetricPreferences =
      _defaultMetricPreferences();

  bool _purgeDisabledData = false;
  bool get purgeDisabledData => _purgeDisabledData;

  bool get showOriginalFileWarning {
    if (!_storeOriginalFile) return false;
    return metricKeys.any((k) => !(_metricPreferences[k]?.store ?? true));
  }

  bool get willPurgeOriginalFile => !_storeOriginalFile && _hasOriginalFile;

  List<String> get newlyDisabledMetricKeys {
    return metricKeys
        .where((key) =>
            (_initialMetricPreferences[key]?.store ?? true) &&
            !(_metricPreferences[key]?.store ?? true))
        .toList();
  }

  bool get showPurgeOption =>
      _isEditMode &&
      (willPurgeOriginalFile || newlyDisabledMetricKeys.isNotEmpty);

  static String _defaultVisibilityForMetric(String key) =>
      _privateByDefaultMetrics.contains(key) ? '' : 'public';

  static Map<String, MetricPreference> _defaultMetricPreferences() {
    return {
      for (final key in metricKeys)
        key: MetricPreference(visibility: _defaultVisibilityForMetric(key)),
    };
  }

  static Map<String, MetricPreference> _normalizeMetricPreferences(
    Map<String, dynamic>? raw,
  ) {
    final base = _defaultMetricPreferences();
    if (raw == null) return base;
    for (final key in metricKeys) {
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

  void _applyProfileMetricDefaults() {
    final profile = _authRepository?.currentUser?.profile;
    if (profile == null) return;
    _storeOriginalFile = profile.storeOriginalFile;
    final normalized =
        _normalizeMetricPreferences(profile.defaultMetricPreferences);
    _metricPreferences = Map.of(normalized);
    _initialMetricPreferences = Map.of(normalized);
    _visibility = profile.defaultWorkoutVisibility;
  }

  void setStoreOriginalFile(bool value) {
    if (value != _storeOriginalFile) {
      _storeOriginalFile = value;
      if (!showPurgeOption) {
        _purgeDisabledData = false;
      }
      notifyListeners();
    }
  }

  void setMetricStore(String key, bool store) {
    final current = _metricPreferences[key] ?? const MetricPreference();
    _metricPreferences[key] = current.copyWith(store: store);
    if (!showPurgeOption) {
      _purgeDisabledData = false;
    }
    notifyListeners();
  }

  void setMetricVisibility(String key, String visibility) {
    final current = _metricPreferences[key] ?? const MetricPreference();
    _metricPreferences[key] = current.copyWith(visibility: visibility);
    notifyListeners();
  }

  void setPurgeDisabledData(bool value) {
    if (value != _purgeDisabledData) {
      _purgeDisabledData = value;
      notifyListeners();
    }
  }

  // Computed field visibility
  WorkoutTypeOption? get currentTypeOption {
    try {
      return kWorkoutTypes.firstWhere((t) => t.value == _manualWorkoutType);
    } catch (_) {
      return null;
    }
  }

  bool get showLocation => currentTypeOption?.location ?? false;
  bool get showDistance => currentTypeOption?.distance ?? false;
  bool get showDuration => currentTypeOption?.duration ?? false;
  bool get showRepetitions => currentTypeOption?.repetition ?? false;
  bool get showWeight => currentTypeOption?.weight ?? false;
  bool get showCustomType => _manualWorkoutType == 'other';

  void setSelectedTab(int index) {
    if (index != _selectedTabIndex) {
      _selectedTabIndex = index;
      _errorMessage = null;
      _errorCode = null;
      _successMessage = null;
      notifyListeners();
    }
  }

  void loadInitialData() async {
    final result = await _workoutRepository.getEquipment();
    result.fold(
      (data) {
        _equipmentList = data;
        notifyListeners();
      },
      (_) {},
    );
  }

  Future<void> loadWorkoutForEdit(int id) async {
    _isLoading = true;
    _isEditMode = true;
    _editingWorkoutId = id;
    _selectedTabIndex = 1;
    _errorMessage = null;
    notifyListeners();

    loadInitialData();

    final result = await _workoutRepository.getOne(id);
    _isLoading = false;

    result.fold(
      (workout) {
        if (!workout.isOwnedBy(_authRepository?.currentUser)) {
          _errorMessage = 'You cannot edit another user\'s workout';
          notifyListeners();
          return;
        }

        _manualWorkoutType = workout.type.value;
        _name = workout.name;
        _date = workout.date.toLocal();
        _visibility = workout.visibility ?? '';
        _location = workout.addressString ?? '';

        final totalSecs = workout.totalDuration;
        _durationHours = totalSecs ~/ 3600;
        _durationMinutes = (totalSecs % 3600) ~/ 60;
        _durationSeconds = totalSecs % 60;

        _distanceKm =
            workout.totalDistance > 0 ? workout.totalDistance / 1000.0 : 0.0;
        _repetitions = workout.totalRepetitions;
        _weightKg = workout.totalWeight;
        _manualNotes = workout.notes;
        _customType = workout.customType ?? '';

        _hasOriginalFile = workout.hasFile;
        _storeOriginalFile = workout.storeOriginalFile;
        final normalizedPrefs =
            _normalizeMetricPreferences(workout.metricPreferences);
        _initialMetricPreferences = Map.of(normalizedPrefs);
        _metricPreferences = Map.of(normalizedPrefs);
        _purgeDisabledData = false;

        _selectedEquipmentIds.clear();
        if (workout.equipment.isNotEmpty) {
          for (final eq in workout.equipment) {
            if (eq.id != null) {
              _selectedEquipmentIds.add(eq.id!);
            }
          }
        }

        notifyListeners();
      },
      (error) {
        _errorMessage = 'Failed to load workout for editing';
        notifyListeners();
      },
    );
  }

  void _onShareIntentChanged() {
    _checkAndProcessShareIntent();
  }

  void _checkAndProcessShareIntent() {
    if (_shareIntentService != null && _shareIntentService.hasNewFiles) {
      final sharedFiles = _shareIntentService.consumePendingFiles();
      addFiles(sharedFiles);
    }
  }

  static bool isSupportedFile(PlatformFile file) {
    final ext =
        file.name.contains('.') ? file.name.split('.').last.toLowerCase() : '';
    return supportedExtensions.contains(ext);
  }

  // File Upload Handlers
  void setFileUploadType(String type) {
    _fileUploadType = type;
    notifyListeners();
  }

  void setFileNotes(String notes) {
    _fileNotes = notes;
    notifyListeners();
  }

  void addFiles(List<PlatformFile> files) {
    if (files.isEmpty) return;

    final validFiles = files.where(isSupportedFile).toList();
    final invalidCount = files.length - validFiles.length;

    if (validFiles.isNotEmpty) {
      _selectedFiles = [..._selectedFiles, ...validFiles];
      if (invalidCount > 0) {
        _errorMessage =
            'Some files were ignored. Only supported file types (.fit, .ftb, .gpx, .tcx, .zip) can be chosen.';
      } else {
        _errorMessage = null;
      }
    } else {
      _errorMessage =
          'Unsupported file type. Only supported file types (.fit, .ftb, .gpx, .tcx, .zip) can be chosen.';
    }
    _selectedTabIndex = 0;
    notifyListeners();
  }

  Future<void> pickFiles() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: supportedExtensions,
      );

      if (files.isNotEmpty) {
        addFiles(files);
      }
    } catch (e) {
      _errorMessage = 'Failed to pick files: $e';
      notifyListeners();
    }
  }

  void removeFile(int index) {
    if (index >= 0 && index < _selectedFiles.length) {
      _selectedFiles.removeAt(index);
      notifyListeners();
    }
  }

  Future<void> pickPhotos() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.image,
      );
      if (files.isEmpty) return;

      final remaining = maxPhotos - _selectedPhotos.length;
      if (files.length > remaining) {
        _errorMessage = 'Maximum 10 photos per workout';
        notifyListeners();
        return;
      }

      for (final file in files) {
        final ext = file.name.split('.').last.toLowerCase();
        final bytes = await file.readAsBytes();
        if (!allowedPhotoExtensions.contains(ext) ||
            bytes.length > maxPhotoBytes) {
          _errorMessage = 'Images must be PNG, JPEG, or GIF and under 10 MB';
          notifyListeners();
          return;
        }
      }

      _selectedPhotos = [..._selectedPhotos, ...files];
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to pick photos: $e';
      notifyListeners();
    }
  }

  void removePhoto(int index) {
    if (index >= 0 && index < _selectedPhotos.length) {
      _selectedPhotos.removeAt(index);
      notifyListeners();
    }
  }

  Future<Result<List<Workout>>> uploadFiles() async {
    if (_selectedFiles.isEmpty) {
      _errorMessage = 'Please select at least one file';
      notifyListeners();
      return Failure(Exception('No files selected'));
    }

    _isLoading = true;
    _errorMessage = null;
    _errorCode = null;
    _successMessage = null;
    notifyListeners();

    final result = await _workoutRepository.uploadWorkoutFiles(
      files: _selectedFiles,
      type: _fileUploadType == 'auto' ? null : _fileUploadType,
      notes: _fileNotes.isEmpty ? null : _fileNotes,
    );

    _isLoading = false;
    if (result.isSuccess()) {
      final workouts = result.getOrThrow();
      if (_selectedPhotos.isNotEmpty && workouts.isNotEmpty) {
        final firstId = workouts.first.id;
        if (firstId != null) {
          await _workoutRepository.uploadWorkoutAttachments(
            firstId,
            _selectedPhotos,
          );
        }
      }
      _successMessage = 'Successfully uploaded ${workouts.length} workout(s)';
      _selectedFiles = [];
      _selectedPhotos = [];
      _fileNotes = '';
      notifyListeners();
    } else {
      final error = result.exceptionOrNull()!;
      if (error is ApiException) {
        _errorCode = error.isWorkoutAlreadyExists
            ? ApiErrorCodes.workoutAlreadyExists
            : error.errorCodes.isNotEmpty
                ? error.errorCodes.first
                : null;
        _errorMessage = error.message;
      } else {
        _errorCode = null;
        _errorMessage = error.toString();
      }
      notifyListeners();
    }

    return result;
  }

  // Manual Workout Handlers
  void setManualWorkoutType(String type, [String? localizedTypeName]) {
    _manualWorkoutType = type;
    if (type.isNotEmpty) {
      final typeLabel =
          (localizedTypeName != null && localizedTypeName.isNotEmpty)
              ? localizedTypeName
              : (type.replaceAll('-', ' ')[0].toUpperCase() +
                  type.replaceAll('-', ' ').substring(1));
      final timeStr = DateFormat('yyyy-MM-dd HH:mm').format(_date);
      _name = '$typeLabel - $timeStr';
    }
    notifyListeners();
  }

  void setName(String val) {
    _name = val;
    notifyListeners();
  }

  void setDate(DateTime val) {
    _date = val;
    notifyListeners();
  }

  void setVisibility(String val) {
    _visibility = val;
    notifyListeners();
  }

  void setLocation(String val) {
    _location = val;
    notifyListeners();
  }

  void setDurationHours(int val) {
    _durationHours = val;
    notifyListeners();
  }

  void setDurationMinutes(int val) {
    _durationMinutes = val;
    notifyListeners();
  }

  void setDurationSeconds(int val) {
    _durationSeconds = val;
    notifyListeners();
  }

  void setDistanceKm(double val) {
    _distanceKm = val;
    notifyListeners();
  }

  void setRepetitions(int val) {
    _repetitions = val;
    notifyListeners();
  }

  void setWeightKg(double val) {
    _weightKg = val;
    notifyListeners();
  }

  void setManualNotes(String val) {
    _manualNotes = val;
    notifyListeners();
  }

  void setCustomType(String val) {
    _customType = val;
    notifyListeners();
  }

  void toggleEquipment(int equipmentId) {
    if (_selectedEquipmentIds.contains(equipmentId)) {
      _selectedEquipmentIds.remove(equipmentId);
    } else {
      _selectedEquipmentIds.add(equipmentId);
    }
    notifyListeners();
  }

  Future<Result<Workout>> submitManualWorkout() async {
    if (_manualWorkoutType.isEmpty) {
      _errorMessage = 'Please select a workout type';
      notifyListeners();
      return Failure(Exception('Workout type missing'));
    }

    if (_name.isEmpty) {
      _errorMessage = 'Please enter a workout name';
      notifyListeners();
      return Failure(Exception('Name missing'));
    }

    _isLoading = true;
    _errorMessage = null;
    _errorCode = null;
    _successMessage = null;
    notifyListeners();

    final dateStr = DateFormat("yyyy-MM-dd'T'HH:mm").format(_date);
    final timezone = DateTime.now().timeZoneName;

    final Map<String, dynamic> payload = {
      'name': _name,
      'date': dateStr,
      'timezone': timezone,
      'type': _manualWorkoutType,
      'visibility': _visibility,
      'notes': _manualNotes,
      'equipment_ids': _selectedEquipmentIds,
      'store_original_file': _storeOriginalFile,
      'metric_preferences': {
        for (final key in metricKeys)
          key: (_metricPreferences[key] ?? const MetricPreference()).toJson(),
      },
      if (_isEditMode && showPurgeOption)
        'purge_disabled_data': _purgeDisabledData,
    };

    if (showLocation && _location.isNotEmpty) {
      payload['location'] = _location;
    }
    if (showDuration) {
      payload['duration_hours'] = _durationHours;
      payload['duration_minutes'] = _durationMinutes;
      payload['duration_seconds'] = _durationSeconds;
    }
    if (showDistance) {
      payload['distance'] = _distanceKm;
    }
    if (showRepetitions) {
      payload['repetitions'] = _repetitions;
    }
    if (showWeight) {
      payload['weight'] = _weightKg;
    }
    if (showCustomType && _customType.isNotEmpty) {
      payload['custom_type'] = _customType;
    }

    final Result<Workout> result;
    if (_isEditMode && _editingWorkoutId != null) {
      result =
          await _workoutRepository.updateWorkout(_editingWorkoutId!, payload);
    } else {
      result = await _workoutRepository.createWorkoutManual(payload);
    }

    _isLoading = false;
    if (result.isSuccess()) {
      final workout = result.getOrThrow();
      if (_selectedPhotos.isNotEmpty && workout.id != null) {
        await _workoutRepository.uploadWorkoutAttachments(
          workout.id!,
          _selectedPhotos,
        );
        _selectedPhotos = [];
      }
      _successMessage = _isEditMode
          ? 'Workout updated successfully'
          : 'Workout created successfully';
      notifyListeners();
    } else {
      final error = result.exceptionOrNull()!;
      if (error is ApiException) {
        _errorCode = error.isWorkoutAlreadyExists
            ? ApiErrorCodes.workoutAlreadyExists
            : error.errorCodes.isNotEmpty
                ? error.errorCodes.first
                : null;
        _errorMessage = error.message;
      } else {
        _errorCode = null;
        _errorMessage = error.toString();
      }
      notifyListeners();
    }

    return result;
  }

  @override
  void dispose() {
    _shareIntentService?.removeListener(_onShareIntentChanged);
    super.dispose();
  }
}
