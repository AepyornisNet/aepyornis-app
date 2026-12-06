import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository_remote.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/ui/measurement/view_models/measurement_list_viewmodel.dart';

void main() {
  group('Measurements Feature', () {
    test('Measurement deserializes ftp and max_heart_rate', () {
      final m = Measurement.fromJson({
        'id': 1,
        'date': '2026-12-06',
        'weight': 71.5,
        'height': 180.0,
        'steps': 10200,
        'ftp': 285,
        'resting_heart_rate': 50,
        'max_heart_rate': 192,
      });

      expect(m.ftp, 285);
      expect(m.maxHeartRate, 192);
      expect(m.restingHeartRate, 50);
    });

    test('MeasurementListViewModel loads, sorts, saves, and deletes', () async {
      final serverRows = <Map<String, dynamic>>[
        {
          'id': 1,
          'date': '2026-12-04',
          'weight': 72.0,
          'height': 180.0,
          'steps': 8000,
          'ftp': 270,
          'resting_heart_rate': 52,
          'max_heart_rate': 190,
        },
        {
          'id': 2,
          'date': '2026-12-05',
          'weight': 71.5,
          'height': 180.0,
          'steps': 9500,
          'ftp': 275,
          'resting_heart_rate': 51,
          'max_heart_rate': 191,
        },
      ];

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/measurements' &&
            request.method == 'GET') {
          return http.Response(jsonEncode({'results': serverRows}), 200);
        }
        if (request.url.path == '/api/v2/measurements' &&
            request.method == 'POST') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body['ftp'], 280);
          expect(body['max_heart_rate'], 193);
          serverRows.add({
            'id': 3,
            'date': body['date'],
            'weight': body['weight'],
            'height': body['height'],
            'steps': body['steps'] ?? 0,
            'ftp': body['ftp'],
            'resting_heart_rate': body['resting_heart_rate'],
            'max_heart_rate': body['max_heart_rate'],
          });
          return http.Response(jsonEncode({'results': {}}), 200);
        }
        if (request.url.path == '/api/v2/measurements/2026-12-04' &&
            request.method == 'DELETE') {
          serverRows.removeWhere((r) => r['date'] == '2026-12-04');
          return http.Response('', 204);
        }
        return http.Response('Not found', 404);
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';
      final repo = MeasurementRepositoryRemote(apiClient: client);
      final vm = MeasurementListViewModel(measurementRepository: repo);

      await vm.loadMeasurements.runAsync();
      expect(vm.measurements.length, 2);
      // Sorted newest first
      expect(vm.measurements.first.date, '2026-12-05');

      final saveRes = await vm.saveMeasurement.runAsync(
        MeasurementSaveParams(
          date: DateTime(2026, 12, 6),
          weightKg: 71.0,
          ftp: 280,
          maxHeartRate: 193,
        ),
      );
      expect(saveRes?.isSuccess(), isTrue);
      expect(vm.measurements.length, 3);
      expect(vm.measurements.first.date, '2026-12-06');
      expect(vm.measurements.first.ftp, 280);

      final delRes = await vm.deleteMeasurement.runAsync('2026-12-04');
      expect(delRes?.isSuccess(), isTrue);
      expect(vm.measurements.any((m) => m.date == '2026-12-04'), isFalse);
    });
  });
}
