import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/domain/models/map_point/map_point.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/workout/detail/utils/route_map_helpers.dart';

class WorkoutDetailMap extends StatefulWidget {
  const WorkoutDetailMap({
    super.key,
    required this.workout,
    this.mapPadding = const EdgeInsets.all(40),
    this.interactive = true,
    this.mapTheme,
    this.colorMode = RouteColorMode.solid,
    this.highlightRange,
    this.selectedPointIndex,
    this.showSplits = false,
    this.useMiles = false,
    this.showDirectionArrows = false,
    this.pitch = 0.0,
    this.showRecenterButton = true,
    this.onPointSelected,
    this.onRecenter,
  });

  final Workout workout;
  final EdgeInsets mapPadding;
  final bool interactive;
  final String? mapTheme;
  final RouteColorMode colorMode;
  final (int, int)? highlightRange;
  final int? selectedPointIndex;
  final bool showSplits;
  final bool useMiles;
  final bool showDirectionArrows;
  final double pitch;
  final bool showRecenterButton;
  final ValueChanged<int?>? onPointSelected;
  final VoidCallback? onRecenter;

  @override
  State<WorkoutDetailMap> createState() => _WorkoutDetailMapState();
}

class _WorkoutDetailMapState extends State<WorkoutDetailMap> {
  MapController? _mapController;
  List<MapPoint> _rawPoints = [];
  List<Geographic> _points = [];
  ColoredRouteData? _coloredRoute;
  List<RouteSplitMarker> _splitMarkers = [];
  List<RouteDirectionMarker> _directionArrows = [];
  Geographic? _center;
  String? _currentStyleUrl;

  @override
  void initState() {
    super.initState();
    _rebuildGeometry();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _applyThemeIfNeeded();
  }

  @override
  void didUpdateWidget(covariant WorkoutDetailMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    final dataChanged = oldWidget.workout != widget.workout;
    final styleChanged = oldWidget.colorMode != widget.colorMode ||
        oldWidget.showSplits != widget.showSplits ||
        oldWidget.useMiles != widget.useMiles ||
        oldWidget.showDirectionArrows != widget.showDirectionArrows;

    if (dataChanged || styleChanged) {
      _rebuildGeometry();
    }
    if (dataChanged ||
        oldWidget.mapPadding != widget.mapPadding ||
        oldWidget.highlightRange != widget.highlightRange) {
      _fitBoundsOrCenter(animated: true);
    }
    if (oldWidget.pitch != widget.pitch) {
      _applyPitch();
    }
    if (oldWidget.mapTheme != widget.mapTheme) {
      _applyThemeIfNeeded();
    }
  }

  void _rebuildGeometry() {
    _rawPoints = widget.workout.data?.details?.points ?? const [];
    final validPoints = _rawPoints
        .where(isValidGeoPoint)
        .map((p) => Geographic(lon: p.lng, lat: p.lat))
        .toList();

    _points = validPoints;
    _coloredRoute = buildColoredRouteSegments(
      _rawPoints,
      widget.colorMode,
      isPace: isPaceWorkoutType(widget.workout.type.value),
    );
    _splitMarkers = widget.showSplits
        ? buildDistanceSplits(_rawPoints, useMiles: widget.useMiles)
        : const [];
    _directionArrows = widget.showDirectionArrows
        ? buildDirectionArrows(_rawPoints)
        : const [];

    if (_points.isNotEmpty) {
      final box = GeoBox.from(_points);
      _center = Geographic(
        lon: (box.west + box.east) / 2,
        lat: (box.south + box.north) / 2,
      );
    } else if (widget.workout.data?.center != null) {
      _center = Geographic(
        lon: widget.workout.data!.center!.lng,
        lat: widget.workout.data!.center!.lat,
      );
    } else {
      _center = null;
    }
  }

  void _applyThemeIfNeeded() {
    final styleUrl = AppMapTheme.resolveStyleUrl(
      context: context,
      explicitTheme: widget.mapTheme,
    );
    if (_currentStyleUrl != styleUrl) {
      if (mounted) {
        setState(() {
          _currentStyleUrl = styleUrl;
        });
      } else {
        _currentStyleUrl = styleUrl;
      }
    }
  }

  MapStyle _mapStyleFromUrl(String url) {
    if (url.startsWith('asset://')) {
      return MapStyle.asset(url.substring('asset://'.length));
    }
    return MapStyle.url(url);
  }

  void _onMapCreated(MapController controller) {
    _mapController = controller;
    _fitBoundsOrCenter(animated: false);
  }

  List<Geographic> _highlightPoints() {
    final range = widget.highlightRange;
    if (range == null || _rawPoints.isEmpty) return const [];
    final start = range.$1.clamp(0, _rawPoints.length - 1);
    final end = range.$2.clamp(0, _rawPoints.length - 1);
    if (end <= start) return const [];
    return _rawPoints
        .sublist(start, end + 1)
        .where(isValidGeoPoint)
        .map((p) => Geographic(lon: p.lng, lat: p.lat))
        .toList();
  }

  CameraUpdate? _buildCameraUpdate() {
    final hl = _highlightPoints();
    if (hl.length >= 2) {
      return CameraUpdate.points(
        hl,
        margin: widget.mapPadding,
        pitch: widget.pitch,
      );
    }
    if (_points.isNotEmpty) {
      return CameraUpdate.points(
        _points,
        margin: widget.mapPadding,
        pitch: widget.pitch,
      );
    }
    if (_center != null) {
      return CameraUpdate.position(
        center: _center,
        zoom: 14.0,
        pitch: widget.pitch,
      );
    }
    return null;
  }

  void _applyPitch() {
    final controller = _mapController;
    if (controller == null) return;
    controller.animateCamera(
      CameraUpdate.position(pitch: widget.pitch),
      animation: const CameraAnimation.ease(
        duration: Duration(milliseconds: 350),
      ),
    );
  }

  void _fitBoundsOrCenter({bool animated = true}) {
    final controller = _mapController;
    if (controller == null) return;
    final update = _buildCameraUpdate();
    if (update == null) return;
    if (animated) {
      controller.animateCamera(
        update,
        animation: const CameraAnimation.ease(
          duration: Duration(milliseconds: 550),
        ),
      );
    } else {
      controller.moveCamera(update);
    }
  }

  void _recenterMap() {
    _fitBoundsOrCenter(animated: true);
    widget.onRecenter?.call();
  }

  void _handleMapClick(Geographic tapPoint) {
    final callback = widget.onPointSelected;
    if (callback == null || _rawPoints.isEmpty) return;
    final zoom = _mapController?.getCamera().zoom ?? 13.0;
    final maxMeters =
        (60000.0 / math.pow(2, zoom)).clamp(25.0, 20000.0).toDouble();
    final idx = findNearestMapPointIndex(
      _rawPoints,
      tapPoint,
      maxMeters: maxMeters,
    );
    callback(idx);
  }

  Geographic? _selectedGeographic() {
    final idx = widget.selectedPointIndex;
    if (idx == null || idx < 0 || idx >= _rawPoints.length) return null;
    final p = _rawPoints[idx];
    if (!isValidGeoPoint(p)) return null;
    return Geographic(lon: p.lng, lat: p.lat);
  }

  @override
  Widget build(BuildContext context) {
    if (_center == null && _points.isEmpty) {
      return const Center(
        child: Text('No location data available'),
      );
    }

    final styleUrl = _currentStyleUrl ??
        AppMapTheme.resolveStyleUrl(
          context: context,
          explicitTheme: widget.mapTheme,
        );

    final initialCenter = _center ?? const Geographic(lon: 0, lat: 0);
    final coloredBuckets = _coloredRoute?.buckets ?? const {};
    final hasHighlight = _highlightPoints().length >= 2;
    final selectedGeo = _selectedGeographic();

    return Stack(
      children: [
        MapLibreMap(
          options: MapOptions(
            style: _mapStyleFromUrl(styleUrl),
            initCamera: _buildCameraUpdate() ??
                CameraUpdate.position(center: initialCenter, zoom: 14),
            gestures: widget.interactive
                ? const MapGestures()
                : const MapGestures.none(),
          ),
          onMapCreated: _onMapCreated,
          onClick: widget.onPointSelected != null
              ? (event) => _handleMapClick(event.point)
              : null,
          layers: [
            // Subtle white casing behind gradient routes for contrast
            if (_points.isNotEmpty && widget.colorMode != RouteColorMode.solid)
              PolylineLayer(
                polylines: [Feature(geometry: LineString.from(_points))],
                color: Expression.literal(
                  hasHighlight
                      ? const Color(0x66FFFFFF)
                      : const Color(0xCCFFFFFF),
                ),
                width: const Expression.literal(7),
              ),
            // Base / metric-colored route layers
            for (final entry in coloredBuckets.entries)
              PolylineLayer(
                polylines: entry.value,
                color: Expression.literal(
                  hasHighlight ? entry.key.withValues(alpha: 0.35) : entry.key,
                ),
                width: const Expression.literal(5),
              ),
            // Highlighted climb / planned step segment
            if (hasHighlight) ...[
              PolylineLayer(
                polylines: [
                  Feature(geometry: LineString.from(_highlightPoints())),
                ],
                color: const Expression.literal(Color(0xFFFFFFFF)),
                width: const Expression.literal(9),
              ),
              PolylineLayer(
                polylines: [
                  Feature(geometry: LineString.from(_highlightPoints())),
                ],
                color: const Expression.literal(Color(0xFFFA7A1C)),
                width: const Expression.literal(5.5),
              ),
            ],
            // Selected / scrubbed point halo + core circle
            if (selectedGeo != null)
              CircleLayer(
                points: [Feature(geometry: Point(selectedGeo))],
                color: const Expression.literal(Color(0xFFFA7A1C)),
                radius: const Expression.literal(8),
                strokeColor: const Expression.literal(Color(0xFFFFFFFF)),
                strokeWidth: const Expression.literal(3),
              ),
          ],
          children: [
            if (_points.isNotEmpty)
              WidgetLayer(
                markers: [
                  if (widget.showDirectionArrows)
                    for (final arrow in _directionArrows)
                      Marker(
                        point: arrow.point,
                        size: const Size.square(22),
                        child: Transform.rotate(
                          angle: arrow.bearingRadians,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.navigation_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  if (widget.showSplits)
                    for (final split in _splitMarkers)
                      Marker(
                        point: split.point,
                        size: const Size.square(24),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 1.8,
                            ),
                            boxShadow: const [
                              BoxShadow(color: Colors.black26, blurRadius: 3),
                            ],
                          ),
                          child: Text(
                            split.label,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                  Marker(
                    point: _points.first,
                    size: const Size.square(30),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 4)
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  Marker(
                    point: _points.last,
                    size: const Size.square(30),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 4)
                        ],
                      ),
                      child: const Icon(
                        Icons.flag,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
        if (widget.interactive && widget.showRecenterButton)
          Positioned(
            top: 16,
            right: 16,
            child: FloatingActionButton.small(
              heroTag: 'recenter_map_btn',
              onPressed: _recenterMap,
              backgroundColor: Theme.of(context).colorScheme.surface,
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              child: const Icon(Icons.my_location),
            ),
          ),
      ],
    );
  }
}
