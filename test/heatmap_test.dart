import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:maplibre/maplibre.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/ui/core/utils/polyline_decoder.dart';
import 'package:aepyornis_app/ui/statistic/heatmap/view_models/heatmap_viewmodel.dart';

class _FakeStatsRepo extends Fake implements StatisticsRepository {
  _FakeStatsRepo(this.tracks);
  final List<HeatmapTrack> tracks;

  @override
  Future<Result<List<HeatmapTrack>>> getWorkoutTracks({
    String? type,
    String? subType,
    String? since,
    bool includeIndoor = false,
  }) async {
    return Success(tracks);
  }
}

void main() {
  group('Heatmap & Polyline Decoder', () {
    test('decodePolyline decodes standard Google polyline', () {
      // Standard Google reference polyline:
      // (38.5, -120.2), (40.7, -120.95), (43.252, -126.453)
      final pts = decodePolyline('_p~iF~ps|U_ulLnnqC_mqNvxq`@');
      expect(pts.length, 3);
      expect(pts[0].lat, closeTo(38.5, 1e-5));
      expect(pts[0].lon, closeTo(-120.2, 1e-5));
      expect(pts[1].lat, closeTo(40.7, 1e-5));
      expect(pts[1].lon, closeTo(-120.95, 1e-5));
      expect(pts[2].lat, closeTo(43.252, 1e-5));
      expect(pts[2].lon, closeTo(-126.453, 1e-5));

      expect(decodePolyline(''), isEmpty);
    });

    test(
        'ApiClient.getWorkoutTracks sends filter query params and parses tracks',
        () async {
      Uri? capturedUri;
      final mockHttp = MockClient((request) async {
        capturedUri = request.url;
        return http.Response(
          jsonEncode({
            'results': [
              {
                'id': 10,
                'public_uuid': 'abc-123',
                'name': 'Morning Run',
                'type': 'running',
                'sub_type': 'trail',
                'date': '2026-12-20T07:00:00Z',
                'total_distance': 10500.0,
                'total_duration': 3120,
                'polyline': '_p~iF~ps|U_ulLnnqC_mqNvxq`@',
              },
            ],
          }),
          200,
        );
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final res = await client.getWorkoutTracks(
        type: 'running',
        since: '1 year',
        includeIndoor: true,
      );

      expect(res.isSuccess(), isTrue);
      expect(capturedUri?.path, '/api/v2/workouts/tracks');
      expect(capturedUri?.queryParameters['type'], 'running');
      expect(capturedUri?.queryParameters['since'], '1 year');
      expect(capturedUri?.queryParameters['include_indoor'], 'true');

      final tracks = res.getOrThrow();
      expect(tracks.length, 1);
      expect(tracks.first.name, 'Morning Run');
      expect(tracks.first.totalDuration, 3120);
    });

    test('HeatmapViewModel loads tracks and finds tracks near tapped point',
        () async {
      final repo = _FakeStatsRepo([
        HeatmapTrack(
          id: 1,
          name: 'California Ride',
          type: 'cycling',
          date: DateTime.utc(2026, 12, 20),
          totalDistance: 25000,
          totalDuration: 3600,
          polyline: '_p~iF~ps|U_ulLnnqC_mqNvxq`@',
        ),
      ]);

      final vm = HeatmapViewModel(statisticsRepository: repo);
      await vm.loadTracks();

      expect(vm.tracks.length, 1);
      expect(vm.availableTypes, contains('cycling'));

      final near = vm.findTracksNear(
        const Geographic(lon: -120.2, lat: 38.5),
        maxMeters: 500,
      );
      expect(near.length, 1);
      expect(near.first.id, 1);

      final far = vm.findTracksNear(
        const Geographic(lon: 8.5, lat: 48.0),
        maxMeters: 500,
      );
      expect(far, isEmpty);
    });
  });
}
