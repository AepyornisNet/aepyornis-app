import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/equipment/equipment_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/ui/equipment/view_models/equipment_edit_viewmodel.dart';

class _FakeEquipmentRepository extends Fake implements EquipmentRepository {
  Map<String, dynamic>? lastCreatedPayload;
  Map<String, dynamic>? lastUpdatedPayload;

  @override
  Future<Result<Equipment>> getEquipmentById(int id) async {
    return Success(
      Equipment(
        id: id,
        name: 'Gravel Bike',
        description: 'Carbon gravel',
        notes: 'New chain 2026',
        active: true,
        defaultFor: ['cycling', 'e_biking'],
      ),
    );
  }

  @override
  Future<Result<Equipment>> createEquipment(
      Map<String, dynamic> payload) async {
    lastCreatedPayload = payload;
    return Success(Equipment.fromJson({'id': 9, ...payload}));
  }

  @override
  Future<Result<Equipment>> updateEquipment(
    int id,
    Map<String, dynamic> payload,
  ) async {
    lastUpdatedPayload = payload;
    return Success(Equipment.fromJson({'id': id, ...payload}));
  }
}

void main() {
  group('Equipment Management', () {
    test('Equipment.fromJson parses notes, default_for, profile_id, and usage',
        () {
      final eq = Equipment.fromJson({
        'id': 7,
        'name': 'Trail Shoes',
        'description': 'Grippy trail runners',
        'notes': 'Replace after 600km',
        'active': true,
        'profile_id': 4,
        'default_for': ['running', 'hiking'],
        'usage': {
          'workouts': 22,
          'distance': 245000.0,
          'duration_seconds': 82000.0,
          'repetitions': 0,
          'last_used_at': '2026-12-24T09:00:00Z',
        },
      });

      expect(eq.id, 7);
      expect(eq.userID, 4);
      expect(eq.notes, 'Replace after 600km');
      expect(eq.defaultFor, ['running', 'hiking']);
      expect(eq.usage?.workouts, 22);
      expect(eq.usage?.distance, 245000.0);
    });

    test('ApiClient equipment CRUD endpoints work', () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/equipment/7' &&
            request.method == 'GET') {
          return http.Response(
            jsonEncode({
              'results': {
                'id': 7,
                'name': 'Road Bike',
                'active': true,
                'default_for': ['cycling'],
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/equipment' &&
            request.method == 'POST') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'results': {'id': 8, ...body},
            }),
            201,
          );
        }
        if (request.url.path == '/api/v2/equipment/8' &&
            request.method == 'PUT') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'results': {'id': 8, ...body},
            }),
            200,
          );
        }
        if (request.url.path == '/api/v2/equipment/8' &&
            request.method == 'DELETE') {
          return http.Response('', 204);
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final detail = await client.getEquipmentById(7);
      expect(detail.getOrThrow().name, 'Road Bike');

      final created = await client.createEquipment({
        'name': 'New Shoes',
        'active': true,
        'default_for': ['running'],
      });
      expect(created.getOrThrow().id, 8);

      final updated = await client.updateEquipment(8, {
        'name': 'Updated Shoes',
        'active': false,
        'default_for': ['running', 'walking'],
      });
      expect(updated.getOrThrow().name, 'Updated Shoes');
      expect(updated.getOrThrow().defaultFor, ['running', 'walking']);

      final deleted = await client.deleteEquipment(8);
      expect(deleted.isSuccess(), isTrue);
    });

    test('EquipmentEditViewModel filters workout types and toggles defaults',
        () async {
      final repo = _FakeEquipmentRepository();
      final vm = EquipmentEditViewModel(equipmentRepository: repo);

      vm.name = 'Carbon Bike';
      vm.setWorkoutTypeQuery('cycl');
      final filtered = vm.filteredWorkoutTypes((v) => v);
      expect(filtered.any((o) => o.value == 'cycling'), isTrue);
      expect(filtered.any((o) => o.value == 'running'), isFalse);

      vm.toggleDefaultFor('cycling');
      vm.toggleDefaultFor('e_biking');
      expect(vm.defaultFor, containsAll(['cycling', 'e_biking']));

      vm.removeDefaultFor('e_biking');
      expect(vm.defaultFor, ['cycling']);

      final res = await vm.save();
      expect(res.isSuccess(), isTrue);
      expect(repo.lastCreatedPayload?['default_for'], ['cycling']);
    });
  });
}
