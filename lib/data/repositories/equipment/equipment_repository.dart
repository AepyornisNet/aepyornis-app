import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';

abstract class EquipmentRepository {
  Future<Result<List<Equipment>>> getEquipment();
  Future<Result<Equipment>> getEquipmentById(int id);
  Future<Result<Equipment>> createEquipment(Map<String, dynamic> payload);
  Future<Result<Equipment>> updateEquipment(
      int id, Map<String, dynamic> payload);
  Future<Result<void>> deleteEquipment(int id);
}
