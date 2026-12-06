import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/ui/route_segments/view_models/route_segments_map_viewmodel.dart';

void main() {
  group('Route Segments Map', () {
    test('RouteSegmentMapFeature.fromGeoJson parses Point and LineString', () {
      final pointFeature = RouteSegmentMapFeature.fromGeoJson({
        'type': 'Feature',
        'id': 1,
        'geometry': {
          'type': 'Point',
          'coordinates': [8.54, 47.37],
        },
        'properties': {
          'id': 1,
          'name': 'Hill Climb',
          'difficulty': 'difficult',
          'total_distance': 3200,
          'total_up': 240,
          'bidirectional': true,
          'circular': false,
        },
      });

      expect(pointFeature, isNotNull);
      expect(pointFeature!.isPoint, isTrue);
      expect(pointFeature.point!.lon, 8.54);
      expect(pointFeature.point!.lat, 47.37);
      expect(pointFeature.difficulty, 'difficult');
      expect(pointFeature.bidirectional, isTrue);

      final lineFeature = RouteSegmentMapFeature.fromGeoJson({
        'type': 'Feature',
        'id': 2,
        'geometry': {
          'type': 'LineString',
          'coordinates': [
            [8.50, 47.30],
            [8.52, 47.32],
          ],
        },
        'properties': {
          'id': 2,
          'name': 'River Loop',
          'difficulty': 'easy',
          'total_distance': 5000,
          'total_up': 45,
          'bidirectional': false,
          'circular': true,
        },
      });

      expect(lineFeature, isNotNull);
      expect(lineFeature!.isLineString, isTrue);
      expect(lineFeature.coordinates.length, 2);
      expect(lineFeature.circular, isTrue);
    });

    test('ApiClient.getRouteSegmentsMap sends bounds, zoom, and filters',
        () async {
      final mockHttp = MockClient((request) async {
        expect(request.url.path, '/api/v2/route-segments/map');
        expect(request.url.queryParameters['min_lat'], '47.0');
        expect(request.url.queryParameters['max_lng'], '9.0');
        expect(request.url.queryParameters['zoom'], '11.5');
        expect(request.url.queryParameters['difficulty'], 'moderate');
        expect(request.url.queryParameters['owner'], 'mine');

        return http.Response(
          jsonEncode({
            'results': {
              'type': 'FeatureCollection',
              'features': [
                {
                  'type': 'Feature',
                  'id': 10,
                  'geometry': {
                    'type': 'LineString',
                    'coordinates': [
                      [8.5, 47.3],
                      [8.51, 47.31],
                    ],
                  },
                  'properties': {
                    'id': 10,
                    'name': 'Lake Sprint',
                    'difficulty': 'moderate',
                    'total_distance': 1500,
                    'total_up': 15,
                    'bidirectional': false,
                    'circular': false,
                  },
                },
              ],
            },
          }),
          200,
        );
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';

      final res = await client.getRouteSegmentsMap(
        minLat: 47.0,
        minLng: 8.0,
        maxLat: 48.0,
        maxLng: 9.0,
        zoom: 11.5,
        filters: const RouteSegmentFilterParams(
          difficulty: 'moderate',
          owner: 'mine',
        ),
      );

      expect(res.isSuccess(), isTrue);
      expect(res.getOrNull()?.length, 1);
      expect(res.getOrNull()?.first.name, 'Lake Sprint');
    });

    test('RouteSegmentsMapViewModel loads viewport and selects nearest feature',
        () async {
      final mockHttp = MockClient((request) async {
        return http.Response(
          jsonEncode({
            'results': {
              'type': 'FeatureCollection',
              'features': [
                {
                  'type': 'Feature',
                  'id': 5,
                  'geometry': {
                    'type': 'Point',
                    'coordinates': [8.55, 47.38],
                  },
                  'properties': {
                    'id': 5,
                    'name': 'City Climb',
                    'difficulty': 'easy',
                    'total_distance': 800,
                    'total_up': 60,
                    'bidirectional': false,
                    'circular': false,
                  },
                },
              ],
            },
          }),
          200,
        );
      });

      final client = ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = () => 'https://example.com';
      final vm = RouteSegmentsMapViewModel(apiClient: client);

      vm.scheduleViewportFetch(
        minLat: 47.0,
        minLng: 8.0,
        maxLat: 48.0,
        maxLng: 9.0,
        zoom: 9.0,
        immediate: true,
      );

      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(vm.features.length, 1);

      vm.selectNearestFeature(const Geographic(lon: 8.551, lat: 47.381), 9.0);
      expect(vm.selectedFeature?.id, 5);

      vm.clearSelection();
      expect(vm.selectedFeature, isNull);
    });
  });
}
