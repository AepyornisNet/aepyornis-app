import 'dart:math' as math;
import 'package:maplibre/maplibre.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/map_point/map_point.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

enum RouteColorMode {
  solid,
  speed,
  elevation,
  heartRate,
  power,
  cadence,
  grade,
}

class RouteSplitMarker {
  const RouteSplitMarker({
    required this.point,
    required this.label,
    required this.pointIndex,
    required this.distanceMeters,
  });

  final Geographic point;
  final String label;
  final int pointIndex;
  final double distanceMeters;
}

class RouteDirectionMarker {
  const RouteDirectionMarker({
    required this.point,
    required this.bearingRadians,
  });

  final Geographic point;
  final double bearingRadians;
}

class ColoredRouteData {
  const ColoredRouteData({
    required this.buckets,
    required this.minValue,
    required this.maxValue,
    required this.validPointIndices,
  });

  final Map<Color, List<Feature<LineString>>> buckets;
  final double minValue;
  final double maxValue;
  final List<int> validPointIndices;
}

/// Extracts a raw metric value for [point] in [mode].
/// Note: speed is returned in m/s (or converted via [speedUnit] when formatted).
double? rawMetricValue(
  List<MapPoint> points,
  int index,
  RouteColorMode mode,
) {
  final point = points[index];
  switch (mode) {
    case RouteColorMode.solid:
      return null;
    case RouteColorMode.speed:
      final speedVal = point.extraMetrics['speed'];
      final mps = (speedVal is num && speedVal > 0)
          ? speedVal.toDouble()
          : point.speedInKmH / 3.6;
      return mps > 0 && mps.isFinite ? mps : null;
    case RouteColorMode.elevation:
      return point.elevation.isFinite ? point.elevation : null;
    case RouteColorMode.heartRate:
      final hr = point.extraMetrics['heart-rate'] ??
          point.extraMetrics['heart_rate'] ??
          point.extraMetrics['hr'];
      return (hr is num && hr > 0 && hr.isFinite) ? hr.toDouble() : null;
    case RouteColorMode.power:
      final pow = point.extraMetrics['power'];
      return (pow is num && pow > 0 && pow.isFinite) ? pow.toDouble() : null;
    case RouteColorMode.cadence:
      final cad = point.extraMetrics['cadence'];
      return (cad is num && cad > 0 && cad.isFinite) ? cad.toDouble() : null;
    case RouteColorMode.grade:
      return localGradePercent(points, index);
  }
}

/// Computes a smoothed local slope/grade percentage around [index].
double localGradePercent(List<MapPoint> points, int index) {
  if (points.length < 2) return 0.0;
  final window = 3;
  final start = math.max(0, index - window);
  final end = math.min(points.length - 1, index + window);
  final dDist = points[end].totalDistance - points[start].totalDistance;
  if (dDist < 5.0) return 0.0;
  final dElev = points[end].elevation - points[start].elevation;
  return ((dElev / dDist) * 100.0).clamp(-30.0, 30.0);
}

bool isValidGeoPoint(MapPoint p) => p.lat != 0.0 || p.lng != 0.0;

/// Returns the list of [RouteColorMode]s supported by [points].
List<RouteColorMode> availableRouteColorModes(List<MapPoint> points) {
  final modes = <RouteColorMode>[RouteColorMode.solid];
  if (points.length < 2) return modes;

  bool hasPositive(RouteColorMode mode) {
    for (var i = 0; i < points.length; i++) {
      final v = rawMetricValue(points, i, mode);
      if (v != null && v > 0) return true;
    }
    return false;
  }

  if (hasPositive(RouteColorMode.speed)) modes.add(RouteColorMode.speed);

  final elevations = points.map((p) => p.elevation).where((e) => e.isFinite);
  if (elevations.isNotEmpty) {
    final minE = elevations.reduce(math.min);
    final maxE = elevations.reduce(math.max);
    if ((maxE - minE).abs() > 0.5) {
      modes.add(RouteColorMode.elevation);
      modes.add(RouteColorMode.grade);
    }
  }

  if (hasPositive(RouteColorMode.heartRate)) {
    modes.add(RouteColorMode.heartRate);
  }
  if (hasPositive(RouteColorMode.power)) modes.add(RouteColorMode.power);
  if (hasPositive(RouteColorMode.cadence)) modes.add(RouteColorMode.cadence);

  return modes;
}

/// Maps normalized [t] in `[0, 1]` to a perceptual color for [mode].
Color colorForRouteMetricValue(double t, RouteColorMode mode) {
  final v = t.clamp(0.0, 1.0);
  if (mode == RouteColorMode.solid) {
    return const Color(0xFF0055FF);
  }
  if (mode == RouteColorMode.grade) {
    // Blue (descent) -> Green (flat) -> Amber -> Red (steep climb)
    return _multiStopGradient(v, const [
      Color(0xFF2563EB),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFFDC2626),
    ]);
  }
  if (mode == RouteColorMode.elevation) {
    return _multiStopGradient(v, const [
      Color(0xFF10B981),
      Color(0xFFFACC15),
      Color(0xFFF97316),
      Color(0xFFB91C1C),
    ]);
  }
  if (mode == RouteColorMode.heartRate) {
    return _multiStopGradient(v, const [
      Color(0xFF38BDF8),
      Color(0xFF22C55E),
      Color(0xFFF59E0B),
      Color(0xFFEF4444),
    ]);
  }
  if (mode == RouteColorMode.power) {
    return _multiStopGradient(v, const [
      Color(0xFF60A5FA),
      Color(0xFF34D399),
      Color(0xFFA855F7),
      Color(0xFFEC4899),
    ]);
  }
  // Speed / Cadence: cool blue -> cyan -> green -> orange -> red
  return _multiStopGradient(v, const [
    Color(0xFF3B82F6),
    Color(0xFF06B6D4),
    Color(0xFF22C55E),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
  ]);
}

Color _multiStopGradient(double t, List<Color> stops) {
  if (stops.length == 1) return stops.first;
  final scaled = t.clamp(0.0, 1.0) * (stops.length - 1);
  final idx = scaled.floor().clamp(0, stops.length - 2);
  final localT = scaled - idx;
  return Color.lerp(stops[idx], stops[idx + 1], localT) ?? stops[idx];
}

List<Color> legendColorsForMode(RouteColorMode mode) {
  return List<Color>.generate(
    5,
    (i) => colorForRouteMetricValue(i / 4.0, mode),
  );
}

/// Formats a metric value for legends and telemetry cards.
String formatRouteMetricValue(
  double value,
  RouteColorMode mode, {
  String? workoutType,
  String speedUnit = 'km/h',
}) {
  switch (mode) {
    case RouteColorMode.solid:
      return '';
    case RouteColorMode.speed:
      return formatSpeedOrPace(
        value,
        workoutType: workoutType,
        speedUnit: speedUnit,
        decimals: 1,
      );
    case RouteColorMode.elevation:
      return '${value.round()} m';
    case RouteColorMode.heartRate:
      return '${value.round()} bpm';
    case RouteColorMode.power:
      return '${value.round()} W';
    case RouteColorMode.cadence:
      return '${value.round()} rpm';
    case RouteColorMode.grade:
      return '${value >= 0 ? '+' : ''}${value.toStringAsFixed(1)}%';
  }
}

/// Groups consecutive route segments into [bucketCount] quantized colors so
/// MapLibre renders only a small number of `PolylineLayer`s.
ColoredRouteData buildColoredRouteSegments(
  List<MapPoint> points,
  RouteColorMode mode, {
  int bucketCount = 12,
  bool isPace = false,
}) {
  final validIndices = <int>[];
  for (var i = 0; i < points.length; i++) {
    if (isValidGeoPoint(points[i])) validIndices.add(i);
  }

  if (validIndices.length < 2) {
    return ColoredRouteData(
      buckets: const {},
      minValue: 0,
      maxValue: 0,
      validPointIndices: validIndices,
    );
  }

  if (mode == RouteColorMode.solid) {
    final coords = validIndices
        .map((i) => Geographic(lon: points[i].lng, lat: points[i].lat))
        .toList();
    return ColoredRouteData(
      buckets: {
        colorForRouteMetricValue(0, RouteColorMode.solid): [
          Feature(geometry: LineString.from(coords)),
        ],
      },
      minValue: 0,
      maxValue: 0,
      validPointIndices: validIndices,
    );
  }

  double minVal = double.infinity;
  double maxVal = -double.infinity;
  final values = <int, double>{};

  for (final idx in validIndices) {
    final v = rawMetricValue(points, idx, mode);
    if (v != null) {
      values[idx] = v;
      if (v < minVal) minVal = v;
      if (v > maxVal) maxVal = v;
    }
  }

  if (mode == RouteColorMode.grade) {
    // Symmetric range centered at 0% so flat is consistently green.
    final bound = math.max(minVal.abs(), maxVal.abs()).clamp(4.0, 20.0);
    minVal = -bound;
    maxVal = bound;
  }

  if (!minVal.isFinite || !maxVal.isFinite || (maxVal - minVal).abs() < 1e-6) {
    final coords = validIndices
        .map((i) => Geographic(lon: points[i].lng, lat: points[i].lat))
        .toList();
    return ColoredRouteData(
      buckets: {
        colorForRouteMetricValue(0.5, mode): [
          Feature(geometry: LineString.from(coords)),
        ],
      },
      minValue: minVal.isFinite ? minVal : 0,
      maxValue: maxVal.isFinite ? maxVal : 0,
      validPointIndices: validIndices,
    );
  }

  final range = maxVal - minVal;
  final buckets = <Color, List<Feature<LineString>>>{};
  final stepColors = List<Color>.generate(
    bucketCount,
    (b) => colorForRouteMetricValue(b / (bucketCount - 1), mode),
  );

  // Merge adjacent segments that share the same color bucket to minimize features.
  Color? currentColor;
  List<Geographic>? currentRun;

  void flushRun() {
    if (currentColor != null && currentRun != null && currentRun!.length >= 2) {
      buckets.putIfAbsent(currentColor!, () => []).add(
            Feature(geometry: LineString.from(currentRun!)),
          );
    }
    currentColor = null;
    currentRun = null;
  }

  for (var k = 0; k < validIndices.length - 1; k++) {
    final i0 = validIndices[k];
    final i1 = validIndices[k + 1];
    final v0 = values[i0];
    final v1 = values[i1];
    final double t;
    if (v0 != null && v1 != null) {
      t = (((v0 + v1) / 2.0) - minVal) / range;
    } else if (v0 != null) {
      t = (v0 - minVal) / range;
    } else if (v1 != null) {
      t = (v1 - minVal) / range;
    } else {
      t = 0.5;
    }
    final norm = isPace && mode == RouteColorMode.speed ? (1.0 - t) : t;
    final bucketIdx = (norm.clamp(0.0, 1.0) * (bucketCount - 1))
        .round()
        .clamp(0, bucketCount - 1);
    final segColor = stepColors[bucketIdx];
    final p0 = Geographic(lon: points[i0].lng, lat: points[i0].lat);
    final p1 = Geographic(lon: points[i1].lng, lat: points[i1].lat);

    if (currentColor == segColor && currentRun != null) {
      currentRun!.add(p1);
    } else {
      flushRun();
      currentColor = segColor;
      currentRun = [p0, p1];
    }
  }
  flushRun();

  return ColoredRouteData(
    buckets: buckets,
    minValue: minVal,
    maxValue: maxVal,
    validPointIndices: validIndices,
  );
}

/// Finds the index into [points] of the closest valid GPS point to [tapPoint]
/// within [maxMeters], or `null` if no point is close enough.
int? findNearestMapPointIndex(
  List<MapPoint> points,
  Geographic tapPoint, {
  required double maxMeters,
}) {
  if (points.isEmpty) return null;
  final cosLat = math.cos(tapPoint.lat * math.pi / 180.0);
  const metersPerDegLat = 111320.0;
  final metersPerDegLon = 111320.0 * cosLat.abs().clamp(0.01, 1.0);

  int? bestIdx;
  var bestDistSq = maxMeters * maxMeters;

  for (var i = 0; i < points.length; i++) {
    final p = points[i];
    if (!isValidGeoPoint(p)) continue;
    final dx = (p.lng - tapPoint.lon) * metersPerDegLon;
    final dy = (p.lat - tapPoint.lat) * metersPerDegLat;
    final distSq = dx * dx + dy * dy;
    if (distSq <= bestDistSq) {
      bestDistSq = distSq;
      bestIdx = i;
    }
  }
  return bestIdx;
}

/// Builds clean distance split markers (`km` or `mi`), dynamically choosing an
/// interval (`1`, `2`, `5`, `10`, `20`, `50`) so long workouts stay uncluttered.
List<RouteSplitMarker> buildDistanceSplits(
  List<MapPoint> points, {
  required bool useMiles,
  int maxMarkers = 18,
}) {
  if (points.length < 2) return const [];
  final unitMeters = useMiles ? 1609.344 : 1000.0;
  final totalDist = points.last.totalDistance;
  if (totalDist < unitMeters) return const [];

  final totalUnits = totalDist / unitMeters;
  int interval = 1;
  for (final candidate in const [1, 2, 5, 10, 20, 25, 50, 100]) {
    if (totalUnits / candidate <= maxMarkers) {
      interval = candidate;
      break;
    }
  }

  final splits = <RouteSplitMarker>[];
  var nextTargetUnit = interval;

  for (var i = 0; i < points.length; i++) {
    final p = points[i];
    if (!isValidGeoPoint(p)) continue;
    final targetMeters = nextTargetUnit * unitMeters;
    if (p.totalDistance >= targetMeters) {
      splits.add(
        RouteSplitMarker(
          point: Geographic(lon: p.lng, lat: p.lat),
          label: '$nextTargetUnit',
          pointIndex: i,
          distanceMeters: p.totalDistance,
        ),
      );
      nextTargetUnit += interval;
    }
  }
  return splits;
}

/// Generates evenly spaced direction arrows along the route.
List<RouteDirectionMarker> buildDirectionArrows(
  List<MapPoint> points, {
  int maxArrows = 10,
}) {
  final valid = <MapPoint>[];
  for (final p in points) {
    if (isValidGeoPoint(p)) valid.add(p);
  }
  if (valid.length < 10) return const [];

  final arrows = <RouteDirectionMarker>[];
  final step = math.max(1, valid.length ~/ (maxArrows + 1));

  for (var i = step; i < valid.length - 1; i += step) {
    if (arrows.length >= maxArrows) break;
    final a = valid[i - 1];
    final b = valid[math.min(i + 2, valid.length - 1)];
    final dLon = b.lng - a.lng;
    final dLat = b.lat - a.lat;
    if (dLon.abs() < 1e-6 && dLat.abs() < 1e-6) continue;
    // Screen rotation where 0 rad points right (+east) -> subtract pi/2 for north-up arrow
    final bearing = math.atan2(dLon * math.cos(a.lat * math.pi / 180.0), dLat);
    arrows.add(
      RouteDirectionMarker(
        point: Geographic(lon: valid[i].lng, lat: valid[i].lat),
        bearingRadians: bearing,
      ),
    );
  }
  return arrows;
}

/// Finds `(startIndex, endIndex)` inside [points] matching `[startDist, endDist]`.
(int, int)? computeSegmentRange(
  List<MapPoint> points,
  double startDistMeters,
  double endDistMeters,
) {
  if (points.length < 2 || endDistMeters <= startDistMeters) return null;
  int? startIdx;
  int? endIdx;

  for (var i = 0; i < points.length; i++) {
    final d = points[i].totalDistance;
    if (startIdx == null && d >= startDistMeters) {
      startIdx = i;
    }
    if (d <= endDistMeters) {
      endIdx = i;
    }
  }
  if (startIdx == null || endIdx == null || endIdx <= startIdx) return null;
  return (startIdx, endIdx);
}
