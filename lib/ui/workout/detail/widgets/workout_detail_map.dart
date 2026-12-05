import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';

class WorkoutDetailMap extends StatefulWidget {
  const WorkoutDetailMap({
    super.key,
    required this.workout,
    this.mapPadding = const EdgeInsets.all(40),
    this.interactive = true,
    this.mapTheme,
    this.onRecenter,
  });

  final Workout workout;
  final EdgeInsets mapPadding;
  final bool interactive;
  final String? mapTheme;
  final VoidCallback? onRecenter;

  @override
  State<WorkoutDetailMap> createState() => _WorkoutDetailMapState();
}

class _WorkoutDetailMapState extends State<WorkoutDetailMap> {
  MapController? _mapController;
  List<Geographic> _points = [];
  Geographic? _center;
  String? _currentStyleUrl;

  @override
  void initState() {
    super.initState();
    _initPoints();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _applyThemeIfNeeded();
  }

  @override
  void didUpdateWidget(covariant WorkoutDetailMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workout != widget.workout ||
        oldWidget.mapPadding != widget.mapPadding) {
      _initPoints();
      _fitBoundsOrCenter(animated: false);
    }
    if (oldWidget.mapTheme != widget.mapTheme) {
      _applyThemeIfNeeded();
    }
  }

  void _initPoints() {
    final pointsData = widget.workout.data?.details?.points ?? [];
    final validPoints = pointsData
        .where((p) => p.lat != 0.0 || p.lng != 0.0)
        .map((p) => Geographic(lon: p.lng, lat: p.lat))
        .toList();

    _points = validPoints;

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

  CameraUpdate? _buildCameraUpdate() {
    if (_points.isNotEmpty) {
      return CameraUpdate.points(_points, padding: widget.mapPadding);
    }
    if (_center != null) {
      return CameraUpdate.position(center: _center, zoom: 14.0);
    }
    return null;
  }

  void _fitBoundsOrCenter({bool animated = true}) {
    if (_mapController == null) return;
    final update = _buildCameraUpdate();
    if (update == null) return;
    if (animated) {
      _mapController!.animateCamera(
        update,
        animation: const CameraAnimation.ease(
          duration: Duration(milliseconds: 600),
        ),
      );
    } else {
      _mapController!.moveCamera(update);
    }
  }

  void _recenterMap() {
    _fitBoundsOrCenter(animated: true);
    widget.onRecenter?.call();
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
          layers: [
            if (_points.isNotEmpty)
              PolylineLayer(
                polylines: [
                  Feature(
                    geometry: LineString.from(_points),
                  ),
                ],
                color: const Expression.literal(Color(0xFF0055FF)),
                width: const Expression.literal(5),
              ),
          ],
          children: [
            if (_points.isNotEmpty)
              WidgetLayer(
                markers: [
                  Marker(
                    point: _points.first,
                    size: const Size.square(32),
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
                        size: 20,
                      ),
                    ),
                  ),
                  Marker(
                    point: _points.last,
                    size: const Size.square(32),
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
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
        if (widget.interactive)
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
