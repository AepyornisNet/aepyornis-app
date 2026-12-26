import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/ui/core/utils/polyline_decoder.dart';

enum HeatmapColorMode { fire, ocean, sport }

class DecodedHeatmapTrack {
  DecodedHeatmapTrack({
    required this.track,
    required this.points,
    required this.bounds,
  });

  final HeatmapTrack track;
  final List<Geographic> points;
  final GeoBox bounds;
}

class HeatmapViewModel extends ChangeNotifier {
  HeatmapViewModel({
    required StatisticsRepository statisticsRepository,
  }) : _statisticsRepository = statisticsRepository;

  final StatisticsRepository _statisticsRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _hasLoadedOnce = false;
  bool get hasLoadedOnce => _hasLoadedOnce;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<DecodedHeatmapTrack> _tracks = const [];
  List<DecodedHeatmapTrack> get tracks => _tracks;

  // Filters
  String _selectedType = 'all';
  String get selectedType => _selectedType;

  String _selectedSince = 'forever';
  String get selectedSince => _selectedSince;

  bool _includeIndoor = false;
  bool get includeIndoor => _includeIndoor;

  final Set<String> _knownTypes = {'all'};
  List<String> get availableTypes => _knownTypes.toList();

  // Display controls
  HeatmapColorMode _colorMode = HeatmapColorMode.fire;
  HeatmapColorMode get colorMode => _colorMode;

  double _intensity = 0.6;
  double get intensity => _intensity;

  bool _showStartPoints = false;
  bool get showStartPoints => _showStartPoints;

  // Route inspection
  List<HeatmapTrack> _inspectedTracks = const [];
  List<HeatmapTrack> get inspectedTracks => _inspectedTracks;

  int? _highlightedTrackId;
  int? get highlightedTrackId => _highlightedTrackId;

  int _requestVersion = 0;

  bool get hasActiveFilters =>
      _selectedType != 'all' || _selectedSince != 'forever' || _includeIndoor;

  Future<void> ensureLoaded() async {
    if (_hasLoadedOnce || _isLoading) return;
    await loadTracks();
  }

  Future<void> loadTracks() async {
    final version = ++_requestVersion;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final res = await _statisticsRepository.getWorkoutTracks(
      type: _selectedType == 'all' ? null : _selectedType,
      since: _selectedSince == 'forever' ? null : _selectedSince,
      includeIndoor: _includeIndoor,
    );

    if (version != _requestVersion) return;

    res.fold(
      (rawTracks) {
        final decoded = <DecodedHeatmapTrack>[];
        for (final track in rawTracks) {
          if (track.type.isNotEmpty) {
            _knownTypes.add(track.type);
          }
          final pts = decodePolyline(track.polyline);
          if (pts.length < 2) continue;
          decoded.add(
            DecodedHeatmapTrack(
              track: track,
              points: pts,
              bounds: GeoBox.from(pts),
            ),
          );
        }
        _tracks = decoded;
        _hasLoadedOnce = true;
        _inspectedTracks = const [];
        _highlightedTrackId = null;
      },
      (err) {
        _errorMessage = err.toString();
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  void applyFilters({
    String? type,
    String? since,
    bool? includeIndoor,
  }) {
    var changed = false;
    if (type != null && type != _selectedType) {
      _selectedType = type;
      changed = true;
    }
    if (since != null && since != _selectedSince) {
      _selectedSince = since;
      changed = true;
    }
    if (includeIndoor != null && includeIndoor != _includeIndoor) {
      _includeIndoor = includeIndoor;
      changed = true;
    }
    if (changed) {
      notifyListeners();
      loadTracks();
    }
  }

  void setColorMode(HeatmapColorMode mode) {
    if (mode != _colorMode) {
      _colorMode = mode;
      notifyListeners();
    }
  }

  void setIntensity(double value) {
    final clamped = value.clamp(0.2, 1.0);
    if (clamped != _intensity) {
      _intensity = clamped;
      notifyListeners();
    }
  }

  void setShowStartPoints(bool value) {
    if (value != _showStartPoints) {
      _showStartPoints = value;
      notifyListeners();
    }
  }

  void setHighlightedTrack(int? trackId) {
    if (trackId != _highlightedTrackId) {
      _highlightedTrackId = trackId;
      notifyListeners();
    }
  }

  void clearInspection() {
    if (_inspectedTracks.isNotEmpty || _highlightedTrackId != null) {
      _inspectedTracks = const [];
      _highlightedTrackId = null;
      notifyListeners();
    }
  }

  /// Finds all tracks passing near [tapPoint] for the current [zoom] level.
  List<HeatmapTrack> inspectNear(Geographic tapPoint, double zoom) {
    final thresholdMeters =
        (45000.0 / math.pow(2, zoom)).clamp(20.0, 25000.0).toDouble();
    final matches = findTracksNear(tapPoint, maxMeters: thresholdMeters);
    _inspectedTracks = matches;
    _highlightedTrackId = matches.isNotEmpty ? matches.first.id : null;
    notifyListeners();
    return matches;
  }

  /// Pure spatial search helper (easy to unit test).
  List<HeatmapTrack> findTracksNear(
    Geographic tapPoint, {
    required double maxMeters,
  }) {
    final degBuffer = (maxMeters / 111000.0) * 1.5;
    final hits = <(HeatmapTrack, double)>[];

    for (final item in _tracks) {
      final b = item.bounds;
      if (tapPoint.lat < b.south - degBuffer ||
          tapPoint.lat > b.north + degBuffer ||
          tapPoint.lon < b.west - degBuffer ||
          tapPoint.lon > b.east + degBuffer) {
        continue;
      }

      final minDist = _minDistanceToPolylineMeters(tapPoint, item.points);
      if (minDist <= maxMeters) {
        hits.add((item.track, minDist));
      }
    }

    hits.sort((a, b) => b.$1.date.compareTo(a.$1.date));
    return hits.map((e) => e.$1).toList();
  }

  List<Geographic> allTrackPointsSampled({int maxTotalPoints = 4000}) {
    if (_tracks.isEmpty) return const [];
    final all = <Geographic>[];
    final perTrackLimit = math.max(2, maxTotalPoints ~/ _tracks.length);
    for (final item in _tracks) {
      final pts = item.points;
      if (pts.length <= perTrackLimit) {
        all.addAll(pts);
      } else {
        final step = pts.length / perTrackLimit;
        for (var i = 0; i < perTrackLimit; i++) {
          all.add(pts[(i * step).floor()]);
        }
        all.add(pts.last);
      }
    }
    return all;
  }

  static double _minDistanceToPolylineMeters(
    Geographic p,
    List<Geographic> line,
  ) {
    var best = double.infinity;
    final cosLat = math.cos(p.lat * math.pi / 180.0);
    const metersPerDegLat = 111320.0;
    final metersPerDegLon = 111320.0 * cosLat.abs().clamp(0.01, 1.0);

    for (var i = 0; i < line.length - 1; i++) {
      final a = line[i];
      final b = line[i + 1];
      final ax = (a.lon - p.lon) * metersPerDegLon;
      final ay = (a.lat - p.lat) * metersPerDegLat;
      final bx = (b.lon - p.lon) * metersPerDegLon;
      final by = (b.lat - p.lat) * metersPerDegLat;

      final dx = bx - ax;
      final dy = by - ay;
      final lenSq = dx * dx + dy * dy;
      final double t =
          lenSq == 0 ? 0.0 : ((-ax * dx - ay * dy) / lenSq).clamp(0.0, 1.0);
      final projX = ax + t * dx;
      final projY = ay + t * dy;
      final dist = math.sqrt(projX * projX + projY * projY);
      if (dist < best) best = dist;
    }
    return best;
  }
}
