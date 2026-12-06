import 'package:go_router/go_router.dart';
import 'package:maplibre/maplibre.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:aepyornis_app/ui/route_segments/view_models/route_segments_map_viewmodel.dart';

class RouteSegmentsMapScreen extends StatefulWidget {
  const RouteSegmentsMapScreen({super.key, required this.viewModel});

  final RouteSegmentsMapViewModel viewModel;

  @override
  State<RouteSegmentsMapScreen> createState() => _RouteSegmentsMapScreenState();
}

class _RouteSegmentsMapScreenState extends State<RouteSegmentsMapScreen> {
  MapController? _mapController;
  bool _hasInitialFit = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onViewModelChanged);
  }

  @override
  void didUpdateWidget(covariant RouteSegmentsMapScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.removeListener(_onViewModelChanged);
      widget.viewModel.addListener(_onViewModelChanged);
    }
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onViewModelChanged);
    super.dispose();
  }

  void _onViewModelChanged() {
    if (!mounted) return;
    if (!_hasInitialFit &&
        _mapController != null &&
        widget.viewModel.features.isNotEmpty) {
      _hasInitialFit = true;
      _fitToFeatures(widget.viewModel.features);
    }
  }

  Future<void> _fitToFeatures(List<RouteSegmentMapFeature> features) async {
    final controller = _mapController;
    if (controller == null) return;

    final allPts = <Geographic>[];
    for (final f in features) {
      if (f.point != null) allPts.add(f.point!);
      allPts.addAll(f.coordinates);
    }
    if (allPts.isEmpty) return;

    await controller.animateCamera(
      CameraUpdate.points(allPts, padding: const EdgeInsets.all(48)),
      animation: const CameraAnimation.ease(
        duration: Duration(milliseconds: 500),
      ),
    );
  }

  void _syncViewportFromController({bool immediate = false}) {
    final controller = _mapController;
    if (controller == null) return;
    try {
      final bounds = controller.getVisibleBounds();
      final cam = controller.getCamera();
      widget.viewModel.scheduleViewportFetch(
        minLat: bounds.south,
        minLng: bounds.west,
        maxLat: bounds.north,
        maxLng: bounds.east,
        zoom: cam.zoom,
        immediate: immediate,
      );
    } catch (_) {}
  }

  MapStyle _mapStyleFromUrl(String url) {
    if (url.startsWith('asset://')) {
      return MapStyle.asset(url.substring('asset://'.length));
    }
    return MapStyle.url(url);
  }

  Color _colorForDifficulty(String? difficulty) {
    switch (difficulty) {
      case 'easy':
        return const Color(0xFF10B981);
      case 'moderate':
        return const Color(0xFFF59E0B);
      case 'difficult':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF3B82F6);
    }
  }

  Future<void> _openFiltersSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final current = widget.viewModel.filters;
    var query = current.q ?? '';
    var difficulty = current.difficulty ?? '';
    var owner = current.owner ?? 'all';
    var bidirectional = current.bidirectional ?? false;
    var circular = current.circular ?? false;

    final result = await showModalBottomSheet<RouteSegmentFilterParams>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.filterSegments,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: query,
                      onChanged: (v) => query = v,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.searchSegments,
                        prefixIcon: const Icon(Icons.search_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: difficulty,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.difficultyLabel,
                      ),
                      items: [
                        DropdownMenuItem(
                            value: '', child: Text(l10n.workoutTypeAll)),
                        DropdownMenuItem(
                            value: 'easy', child: Text(l10n.difficultyEasy)),
                        DropdownMenuItem(
                            value: 'moderate',
                            child: Text(l10n.difficultyModerate)),
                        DropdownMenuItem(
                            value: 'difficult',
                            child: Text(l10n.difficultyDifficult)),
                      ],
                      onChanged: (v) {
                        if (v != null) {
                          setModalState(() => difficulty = v);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'all',
                          label: Text(l10n.workoutTypeAll),
                        ),
                        ButtonSegment(
                          value: 'mine',
                          label: Text(l10n.mySegments),
                        ),
                      ],
                      selected: {owner},
                      onSelectionChanged: (s) {
                        if (s.isNotEmpty) {
                          setModalState(() => owner = s.first);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.bidirectional),
                      value: bidirectional,
                      onChanged: (v) =>
                          setModalState(() => bidirectional = v ?? false),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.circular),
                      value: circular,
                      onChanged: (v) =>
                          setModalState(() => circular = v ?? false),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context)
                                .pop(const RouteSegmentFilterParams());
                          },
                          child: Text(l10n.clearFilters),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            Navigator.of(context).pop(
                              RouteSegmentFilterParams(
                                q: query,
                                difficulty:
                                    difficulty.isEmpty ? null : difficulty,
                                owner: owner == 'mine' ? 'mine' : null,
                                bidirectional: bidirectional ? true : null,
                                circular: circular ? true : null,
                              ),
                            );
                          },
                          child: Text(l10n.applyFilters),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result != null && mounted) {
      widget.viewModel.setFilters(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final styleUrl = AppMapTheme.resolveStyleUrl(context: context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.routeSegments),
        actions: [
          ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final hasFilters = widget.viewModel.filters.hasActiveFilters;
              return IconButton(
                onPressed: _openFiltersSheet,
                tooltip: l10n.filterSegments,
                icon: Badge(
                  isLabelVisible: hasFilters,
                  child: const Icon(Icons.filter_list_rounded),
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          final features = widget.viewModel.features;
          final pointFeatures = features.where((f) => f.isPoint).toList();
          final lineFeatures = features.where((f) => f.isLineString).toList();

          // Group lines by difficulty for color styling
          final linesByColor = <Color, List<Feature<LineString>>>{};
          for (final f in lineFeatures) {
            final c = _colorForDifficulty(f.difficulty);
            linesByColor.putIfAbsent(c, () => []).add(
                  Feature(geometry: LineString.from(f.coordinates)),
                );
          }

          // Group points by difficulty for color styling
          final pointsByColor = <Color, List<Feature<Point>>>{};
          for (final f in pointFeatures) {
            final c = _colorForDifficulty(f.difficulty);
            pointsByColor.putIfAbsent(c, () => []).add(
                  Feature(geometry: Point(f.point!)),
                );
          }

          return Stack(
            children: [
              MapLibreMap(
                options: MapOptions(
                  style: _mapStyleFromUrl(styleUrl),
                  initCamera: const CameraUpdate.position(
                    center: Geographic(lon: 8.5, lat: 48.0),
                    zoom: 4,
                  ),
                ),
                onMapCreated: (controller) {
                  _mapController = controller;
                  _syncViewportFromController(immediate: true);
                },
                onCameraMoveEnd: (_) {
                  _syncViewportFromController();
                },
                onClick: (event) {
                  final zoom = _mapController?.getCamera().zoom ??
                      widget.viewModel.zoomLevel;
                  widget.viewModel.selectNearestFeature(event.point, zoom);
                },
                layers: [
                  if (lineFeatures.isNotEmpty)
                    PolylineLayer(
                      polylines: lineFeatures
                          .map((f) =>
                              Feature(geometry: LineString.from(f.coordinates)))
                          .toList(),
                      color: const Expression.literal(Color(0xFFFFFFFF)),
                      width: const Expression.literal(6),
                    ),
                  for (final entry in linesByColor.entries)
                    PolylineLayer(
                      polylines: entry.value,
                      color: Expression.literal(entry.key),
                      width: const Expression.literal(3.5),
                    ),
                  for (final entry in pointsByColor.entries)
                    CircleLayer(
                      points: entry.value,
                      color: Expression.literal(entry.key),
                      radius: const Expression.literal(7),
                      strokeColor: const Expression.literal(Color(0xFFFFFFFF)),
                      strokeWidth: const Expression.literal(2),
                    ),
                ],
              ),
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _StatusChip(
                      label: l10n.segmentsCount(features.length),
                      backgroundColor:
                          colorScheme.surface.withValues(alpha: 0.9),
                      foregroundColor: colorScheme.onSurface,
                    ),
                    if (widget.viewModel.zoomLevel < 10)
                      _StatusChip(
                        label: l10n.zoomInForRouteLines,
                        backgroundColor: colorScheme.secondaryContainer
                            .withValues(alpha: 0.92),
                        foregroundColor: colorScheme.onSecondaryContainer,
                      ),
                    if (widget.viewModel.isLoading)
                      _StatusChip(
                        label: l10n.loading,
                        backgroundColor: colorScheme.primaryContainer
                            .withValues(alpha: 0.95),
                        foregroundColor: colorScheme.onPrimaryContainer,
                        showSpinner: true,
                      ),
                  ],
                ),
              ),
              if (widget.viewModel.errorMessage != null)
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Card(
                    color: colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        widget.viewModel.errorMessage!,
                        style: TextStyle(color: colorScheme.onErrorContainer),
                      ),
                    ),
                  ),
                ),
              if (widget.viewModel.selectedFeature != null)
                Positioned(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  child: _SelectedSegmentCard(
                    feature: widget.viewModel.selectedFeature!,
                    difficultyColor: _colorForDifficulty(
                      widget.viewModel.selectedFeature!.difficulty,
                    ),
                    onTap: () => context.push(
                      Routes.routeSegmentDetail(
                        widget.viewModel.selectedFeature!.id,
                      ),
                    ),
                    onClose: widget.viewModel.clearSelection,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.showSpinner = false,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool showSpinner;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showSpinner) ...[
              SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foregroundColor,
                ),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: foregroundColor,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectedSegmentCard extends StatelessWidget {
  const _SelectedSegmentCard({
    required this.feature,
    required this.difficultyColor,
    required this.onTap,
    required this.onClose,
  });

  final RouteSegmentMapFeature feature;
  final Color difficultyColor;
  final VoidCallback onTap;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final distKm = (feature.totalDistance / 1000).toStringAsFixed(2);
    final upM = feature.totalUp.round();

    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: difficultyColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      feature.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: onClose,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              if (feature.addressString != null &&
                  feature.addressString!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  feature.addressString!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Chip(
                    label: Text('$distKm km'),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    label: Text('+$upM m'),
                    visualDensity: VisualDensity.compact,
                  ),
                  if (feature.difficulty != null &&
                      feature.difficulty!.isNotEmpty)
                    Chip(
                      label: Text(_difficultyLabel(feature.difficulty!, l10n)),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (feature.bidirectional)
                    Chip(
                      label: Text(l10n.bidirectional),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (feature.circular)
                    Chip(
                      label: Text(l10n.circular),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _difficultyLabel(String diff, AppLocalizations l10n) {
    switch (diff) {
      case 'easy':
        return l10n.difficultyEasy;
      case 'moderate':
        return l10n.difficultyModerate;
      case 'difficult':
        return l10n.difficultyDifficult;
      default:
        return diff;
    }
  }
}
