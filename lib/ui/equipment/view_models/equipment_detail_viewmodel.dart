import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/equipment/equipment_repository.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';

class EquipmentDetailViewModel extends ChangeNotifier {
  EquipmentDetailViewModel({
    required EquipmentRepository equipmentRepository,
    required this.equipmentId,
  }) : _equipmentRepository = equipmentRepository;

  final EquipmentRepository _equipmentRepository;
  final int equipmentId;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Equipment? _equipment;
  Equipment? get equipment => _equipment;

  Future<void> loadEquipment() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final res = await _equipmentRepository.getEquipmentById(equipmentId);
    res.fold(
      (item) => _equipment = item,
      (err) => _errorMessage = err.toString(),
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<Result<void>> deleteEquipment() {
    return _equipmentRepository.deleteEquipment(equipmentId);
  }
}
