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
  LngLatBounds? _bounds;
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
      _bounds = LngLatBounds.fromPoints(_points);
      _center = Geographic(
        lon: (_bounds!.longitudeWest + _bounds!.longitudeEast) / 2,
        lat: (_bounds!.latitudeSouth + _bounds!.latitudeNorth) / 2,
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
    if (_currentStyleUrl != null && _currentStyleUrl != styleUrl) {
      _currentStyleUrl = styleUrl;
      _mapController?.setStyle(styleUrl);
    } else {
      _currentStyleUrl = styleUrl;
    }
  }

  void _onMapCreated(MapController controller) {
    _mapController = controller;
    _fitBoundsOrCenter(animated: false);
  }

  void _fitBoundsOrCenter({bool animated = true}) {
    if (_mapController == null) return;
    if (_bounds != null) {
      _mapController!.fitBounds(
        bounds: _bounds!,
        padding: widget.mapPadding,
        nativeDuration: animated
            ? const Duration(milliseconds: 600)
            : const Duration(milliseconds: 1),
      );
    } else if (_center != null) {
      if (animated) {
        _mapController!.animateCamera(
          center: _center,
          zoom: 14.0,
          nativeDuration: const Duration(milliseconds: 600),
        );
      } else {
        _mapController!.moveCamera(
          center: _center,
          zoom: 14.0,
        );
      }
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
            initStyle: styleUrl,
            initCenter: initialCenter,
            initZoom: _bounds != null ? 10 : 14,
            gestures: widget.interactive
                ? const MapGestures.all()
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
                color: const Color(0xFF0055FF),
                width: 5,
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
