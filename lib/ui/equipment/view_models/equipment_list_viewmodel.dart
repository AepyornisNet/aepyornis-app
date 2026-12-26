import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/equipment/equipment_repository.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';

class EquipmentListViewModel extends ChangeNotifier {
  EquipmentListViewModel({required EquipmentRepository equipmentRepository})
      : _equipmentRepository = equipmentRepository;

  final EquipmentRepository _equipmentRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Equipment> _items = const [];
  List<Equipment> get items => _items;

  Future<void> loadEquipment() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final res = await _equipmentRepository.getEquipment();
    res.fold(
      (list) => _items = list,
      (err) => _errorMessage = err.toString(),
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<Result<void>> deleteEquipment(int id) async {
    final res = await _equipmentRepository.deleteEquipment(id);
    if (res.isSuccess()) {
      _items = _items.where((e) => e.id != id).toList();
      notifyListeners();
    }
    return res;
  }
}
