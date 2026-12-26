import 'package:flutter_test/flutter_test.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/domain/models/map_point/map_point.dart';
import 'package:aepyornis_app/ui/workout/detail/utils/route_map_helpers.dart';

List<MapPoint> _samplePoints() {
  final base = DateTime.utc(2026, 12, 26, 10, 0);
  return List.generate(30, (i) {
    final dist = i * 200.0; // 0 .. 5800m
    final elev = 100.0 + (i < 15 ? i * 10.0 : (30 - i) * 10.0);
    return MapPoint(
      distance: 200.0,
      duration: 60000000000, // 60s
      elevation: elev,
      extraMetrics: {
        'speed': 3.0 + (i % 5) * 0.4,
        'heart-rate': 130 + i,
        'power': 200 + i * 3,
        'cadence': 85 + (i % 10),
      },
      lat: 48.0 + i * 0.001,
      lng: 8.5 + i * 0.001,
      time: base.add(Duration(minutes: i)),
      totalDistance: dist,
      totalDuration: i * 60000000000,
    );
  });
}

void main() {
  group('Route Map Helpers', () {
    test('availableRouteColorModes detects available metrics', () {
      final pts = _samplePoints();
      final modes = availableRouteColorModes(pts);
      expect(
        modes,
        containsAll([
          RouteColorMode.solid,
          RouteColorMode.speed,
          RouteColorMode.elevation,
          RouteColorMode.grade,
          RouteColorMode.heartRate,
          RouteColorMode.power,
          RouteColorMode.cadence,
        ]),
      );

      final minimal = [
        MapPoint(
          distance: 0,
          duration: 0,
          elevation: 50,
          lat: 48.0,
          lng: 8.5,
          time: DateTime.utc(2026),
          totalDistance: 0,
          totalDuration: 0,
        ),
      ];
      expect(availableRouteColorModes(minimal), [RouteColorMode.solid]);
    });

    test('buildColoredRouteSegments quantizes segments into color buckets', () {
      final pts = _samplePoints();
      final solid = buildColoredRouteSegments(pts, RouteColorMode.solid);
      expect(solid.buckets.length, 1);

      final hr = buildColoredRouteSegments(
        pts,
        RouteColorMode.heartRate,
        bucketCount: 8,
      );
      expect(hr.buckets.length, greaterThan(1));
      expect(hr.buckets.length, lessThanOrEqualTo(8));
      expect(hr.minValue, 130);
      expect(hr.maxValue, 159);
    });

    test('findNearestMapPointIndex snaps within threshold and rejects far taps',
        () {
      final pts = _samplePoints();
      final hit = findNearestMapPointIndex(
        pts,
        const Geographic(lon: 8.505, lat: 48.005),
        maxMeters: 150,
      );
      expect(hit, 5);

      final miss = findNearestMapPointIndex(
        pts,
        const Geographic(lon: 9.0, lat: 49.0),
        maxMeters: 500,
      );
      expect(miss, isNull);
    });

    test('buildDistanceSplits generates km and mi splits', () {
      final pts = _samplePoints(); // 5.8 km
      final kmSplits = buildDistanceSplits(pts, useMiles: false);
      expect(kmSplits.map((s) => s.label).toList(), ['1', '2', '3', '4', '5']);

      final miSplits = buildDistanceSplits(pts, useMiles: true);
      expect(miSplits.map((s) => s.label).toList(), ['1', '2', '3']);
    });

    test('computeSegmentRange slices matching distance window', () {
      final pts = _samplePoints();
      final range = computeSegmentRange(pts, 1000, 2600);
      expect(range, isNotNull);
      expect(range!.$1, 5);
      expect(range.$2, 13);

      expect(computeSegmentRange(pts, 2000, 1000), isNull);
    });
  });
}
