import 'package:maplibre/maplibre.dart';

class RouteSegmentFilterParams {
  const RouteSegmentFilterParams({
    this.q,
    this.category,
    this.difficulty,
    this.bidirectional,
    this.circular,
    this.owner,
    this.handle,
  });

  final String? q;
  final String? category;
  final String? difficulty;
  final bool? bidirectional;
  final bool? circular;
  final String? owner; // 'all' | 'mine'
  final String? handle;

  bool get hasActiveFilters =>
      (q != null && q!.trim().isNotEmpty) ||
      (category != null && category!.isNotEmpty) ||
      (difficulty != null && difficulty!.isNotEmpty) ||
      bidirectional == true ||
      circular == true ||
      owner == 'mine' ||
      (handle != null && handle!.trim().isNotEmpty);

  Map<String, String> toQueryParameters() {
    final params = <String, String>{};
    if (q != null && q!.trim().isNotEmpty) params['q'] = q!.trim();
    if (category != null && category!.isNotEmpty) {
      params['category'] = category!;
    }
    if (difficulty != null && difficulty!.isNotEmpty) {
      params['difficulty'] = difficulty!;
    }
    if (bidirectional == true) params['bidirectional'] = 'true';
    if (circular == true) params['circular'] = 'true';
    if (owner != null && owner!.isNotEmpty) params['owner'] = owner!;
    if (handle != null && handle!.trim().isNotEmpty) {
      params['handle'] = handle!.trim();
    }
    return params;
  }
}

class RouteSegmentMapFeature {
  const RouteSegmentMapFeature({
    required this.id,
    required this.name,
    required this.totalDistance,
    required this.totalUp,
    required this.bidirectional,
    required this.circular,
    this.category,
    this.difficulty,
    this.addressString,
    this.point,
    this.coordinates = const [],
  });

  final int id;
  final String name;
  final String? category;
  final String? difficulty;
  final String? addressString;
  final double totalDistance;
  final double totalUp;
  final bool bidirectional;
  final bool circular;
  final Geographic? point;
  final List<Geographic> coordinates;

  bool get isPoint => point != null;
  bool get isLineString => coordinates.isNotEmpty;

  static RouteSegmentMapFeature? fromGeoJson(Map<String, dynamic> feature) {
    final geometry = feature['geometry'];
    if (geometry is! Map<String, dynamic>) return null;
    final props = feature['properties'];
    final propMap =
        props is Map<String, dynamic> ? props : const <String, dynamic>{};

    final id = (propMap['id'] as num?)?.toInt() ??
        (feature['id'] as num?)?.toInt() ??
        0;
    final name = (propMap['name'] as String?) ?? '#$id';
    final category = propMap['category'] as String?;
    final difficulty = propMap['difficulty'] as String?;
    final addressString = propMap['address_string'] as String?;
    final totalDistance = (propMap['total_distance'] as num?)?.toDouble() ?? 0;
    final totalUp = (propMap['total_up'] as num?)?.toDouble() ?? 0;
    final bidirectional = propMap['bidirectional'] == true;
    final circular = propMap['circular'] == true;

    final geomType = geometry['type'] as String?;
    final rawCoords = geometry['coordinates'];

    Geographic? point;
    var lineCoords = const <Geographic>[];

    if (geomType == 'Point' && rawCoords is List && rawCoords.length >= 2) {
      final lon = (rawCoords[0] as num?)?.toDouble();
      final lat = (rawCoords[1] as num?)?.toDouble();
      if (lon != null && lat != null) {
        point = Geographic(lon: lon, lat: lat);
      }
    } else if (geomType == 'LineString' && rawCoords is List) {
      final parsed = <Geographic>[];
      for (final item in rawCoords) {
        if (item is List && item.length >= 2) {
          final lon = (item[0] as num?)?.toDouble();
          final lat = (item[1] as num?)?.toDouble();
          if (lon != null && lat != null) {
            parsed.add(Geographic(lon: lon, lat: lat));
          }
        }
      }
      lineCoords = parsed;
    }

    if (point == null && lineCoords.isEmpty) {
      return null;
    }

    return RouteSegmentMapFeature(
      id: id,
      name: name,
      category: category,
      difficulty: difficulty,
      addressString: addressString,
      totalDistance: totalDistance,
      totalUp: totalUp,
      bidirectional: bidirectional,
      circular: circular,
      point: point,
      coordinates: lineCoords,
    );
  }
}
