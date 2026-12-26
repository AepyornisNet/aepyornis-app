import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/equipment/equipment_repository.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';

class EquipmentEditViewModel extends ChangeNotifier {
  EquipmentEditViewModel({
    required EquipmentRepository equipmentRepository,
    this.equipmentId,
  }) : _equipmentRepository = equipmentRepository;

  final EquipmentRepository _equipmentRepository;
  final int? equipmentId;

  bool get isEditMode => equipmentId != null;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String name = '';
  String description = '';
  String notes = '';
  bool active = true;

  final Set<String> _defaultFor = {};
  List<String> get defaultFor => _defaultFor.toList();

  String _workoutTypeQuery = '';
  String get workoutTypeQuery => _workoutTypeQuery;

  void setWorkoutTypeQuery(String query) {
    if (query != _workoutTypeQuery) {
      _workoutTypeQuery = query;
      notifyListeners();
    }
  }

  void clearWorkoutTypeQuery() => setWorkoutTypeQuery('');

  bool isDefaultForSelected(String workoutTypeValue) =>
      _defaultFor.contains(workoutTypeValue);

  void toggleDefaultFor(String workoutTypeValue) {
    if (_defaultFor.contains(workoutTypeValue)) {
      _defaultFor.remove(workoutTypeValue);
    } else {
      _defaultFor.add(workoutTypeValue);
    }
    notifyListeners();
  }

  void removeDefaultFor(String workoutTypeValue) {
    if (_defaultFor.remove(workoutTypeValue)) {
      notifyListeners();
    }
  }

  void clearDefaultFor() {
    if (_defaultFor.isNotEmpty) {
      _defaultFor.clear();
      notifyListeners();
    }
  }

  List<WorkoutTypeOption> filteredWorkoutTypes(
    String Function(String value) labelResolver,
  ) {
    final q = _workoutTypeQuery.trim().toLowerCase();
    if (q.isEmpty) return kWorkoutTypes;
    return kWorkoutTypes.where((wt) {
      final label = labelResolver(wt.value).toLowerCase();
      return label.contains(q) || wt.value.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> loadExisting() async {
    final id = equipmentId;
    if (id == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final res = await _equipmentRepository.getEquipmentById(id);
    res.fold(
      (item) {
        name = item.name;
        description = item.description;
        notes = item.notes;
        active = item.active;
        _defaultFor
          ..clear()
          ..addAll(item.defaultFor);
      },
      (err) {
        _errorMessage = err.toString();
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<Result<Equipment>> save() async {
    if (name.trim().isEmpty) {
      _errorMessage = 'Name is required';
      notifyListeners();
      return Failure(Exception('Name is required'));
    }

    _isSaving = true;
    _errorMessage = null;
    notifyListeners();

    final payload = <String, dynamic>{
      'name': name.trim(),
      'description': description.trim(),
      'notes': notes.trim(),
      'active': active,
      'default_for': _defaultFor.toList(),
    };

    final Result<Equipment> res = isEditMode
        ? await _equipmentRepository.updateEquipment(equipmentId!, payload)
        : await _equipmentRepository.createEquipment(payload);

    _isSaving = false;
    if (res.isError()) {
      _errorMessage = res.exceptionOrNull()?.toString();
    }
    notifyListeners();
    return res;
  }
}
