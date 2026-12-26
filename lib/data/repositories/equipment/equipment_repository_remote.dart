import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/equipment/equipment_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';

class EquipmentRepositoryRemote implements EquipmentRepository {
  EquipmentRepositoryRemote({required ApiClient apiClient})
      : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<Result<List<Equipment>>> getEquipment() => _apiClient.getEquipment();

  @override
  Future<Result<Equipment>> getEquipmentById(int id) =>
      _apiClient.getEquipmentById(id);

  @override
  Future<Result<Equipment>> createEquipment(Map<String, dynamic> payload) =>
      _apiClient.createEquipment(payload);

  @override
  Future<Result<Equipment>> updateEquipment(
    int id,
    Map<String, dynamic> payload,
  ) =>
      _apiClient.updateEquipment(id, payload);

  @override
  Future<Result<void>> deleteEquipment(int id) =>
      _apiClient.deleteEquipment(id);
}
