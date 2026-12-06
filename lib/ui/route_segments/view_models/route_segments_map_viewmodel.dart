import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';

class RouteSegmentsMapViewModel extends ChangeNotifier {
  RouteSegmentsMapViewModel({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Timer? _debounceTimer;
  double? _lastMinLat;
  double? _lastMinLng;
  double? _lastMaxLat;
  double? _lastMaxLng;
  double _zoomLevel = 3.0;
  double get zoomLevel => _zoomLevel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<RouteSegmentMapFeature> _features = [];
  List<RouteSegmentMapFeature> get features => _features;

  RouteSegmentMapFeature? _selectedFeature;
  RouteSegmentMapFeature? get selectedFeature => _selectedFeature;

  RouteSegmentFilterParams _filters = const RouteSegmentFilterParams();
  RouteSegmentFilterParams get filters => _filters;

  void setFilters(RouteSegmentFilterParams next) {
    _filters = next;
    notifyListeners();
    refreshCurrentViewport(immediate: true);
  }

  void clearSelection() {
    if (_selectedFeature != null) {
      _selectedFeature = null;
      notifyListeners();
    }
  }

  void scheduleViewportFetch({
    required double minLat,
    required double minLng,
    required double maxLat,
    required double maxLng,
    required double zoom,
    bool immediate = false,
  }) {
    _lastMinLat = minLat;
    _lastMinLng = minLng;
    _lastMaxLat = maxLat;
    _lastMaxLng = maxLng;
    _zoomLevel = zoom;

    _debounceTimer?.cancel();
    if (immediate) {
      _fetchViewport();
    } else {
      _debounceTimer = Timer(
        const Duration(milliseconds: 300),
        _fetchViewport,
      );
    }
  }

  void refreshCurrentViewport({bool immediate = false}) {
    if (_lastMinLat == null) return;
    scheduleViewportFetch(
      minLat: _lastMinLat!,
      minLng: _lastMinLng!,
      maxLat: _lastMaxLat!,
      maxLng: _lastMaxLng!,
      zoom: _zoomLevel,
      immediate: immediate,
    );
  }

  Future<void> _fetchViewport() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final res = await _apiClient.getRouteSegmentsMap(
      minLat: _lastMinLat,
      minLng: _lastMinLng,
      maxLat: _lastMaxLat,
      maxLng: _lastMaxLng,
      zoom: _zoomLevel,
      filters: _filters,
    );

    res.fold(
      (list) {
        _features = list;
        if (_selectedFeature != null) {
          final selectedId = _selectedFeature!.id;
          _selectedFeature = list.cast<RouteSegmentMapFeature?>().firstWhere(
                (f) => f?.id == selectedId,
                orElse: () => null,
              );
        }
      },
      (err) {
        _errorMessage = err.toString();
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  /// Selects the nearest segment feature within a zoom-adjusted tap threshold.
  void selectNearestFeature(Geographic tapPoint, double zoom) {
    if (_features.isEmpty) {
      clearSelection();
      return;
    }

    // Approximate degree tolerance scaled by zoom level.
    final maxDegDist = 18.0 / math.pow(2.0, zoom).clamp(1.0, 65536.0);
    RouteSegmentMapFeature? best;
    var bestDist = double.infinity;

    for (final f in _features) {
      final d = _distanceToFeatureDeg(tapPoint, f);
      if (d < bestDist && d <= maxDegDist) {
        bestDist = d;
        best = f;
      }
    }

    if (_selectedFeature?.id != best?.id) {
      _selectedFeature = best;
      notifyListeners();
    }
  }

  double _distanceToFeatureDeg(Geographic tap, RouteSegmentMapFeature f) {
    if (f.point != null) {
      final dLon = tap.lon - f.point!.lon;
      final dLat = tap.lat - f.point!.lat;
      return math.sqrt(dLon * dLon + dLat * dLat);
    }
    if (f.coordinates.isEmpty) return double.infinity;
    var minDist = double.infinity;
    for (var i = 0; i < f.coordinates.length; i++) {
      final a = f.coordinates[i];
      if (i == f.coordinates.length - 1) {
        final dLon = tap.lon - a.lon;
        final dLat = tap.lat - a.lat;
        minDist = math.min(minDist, math.sqrt(dLon * dLon + dLat * dLat));
      } else {
        final b = f.coordinates[i + 1];
        minDist = math.min(minDist, _pointToSegmentDist(tap, a, b));
      }
    }
    return minDist;
  }

  double _pointToSegmentDist(Geographic p, Geographic a, Geographic b) {
    final dx = b.lon - a.lon;
    final dy = b.lat - a.lat;
    if (dx == 0 && dy == 0) {
      final dLon = p.lon - a.lon;
      final dLat = p.lat - a.lat;
      return math.sqrt(dLon * dLon + dLat * dLat);
    }
    final t =
        (((p.lon - a.lon) * dx + (p.lat - a.lat) * dy) / (dx * dx + dy * dy))
            .clamp(0.0, 1.0);
    final projLon = a.lon + t * dx;
    final projLat = a.lat + t * dy;
    final dLon = p.lon - projLon;
    final dLat = p.lat - projLat;
    return math.sqrt(dLon * dLon + dLat * dLat);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
