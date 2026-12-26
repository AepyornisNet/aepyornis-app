import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:maplibre/maplibre.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/core/utils/workout_type_l10n.dart';
import 'package:aepyornis_app/ui/statistic/heatmap/view_models/heatmap_viewmodel.dart';

class HeatmapView extends StatefulWidget {
  const HeatmapView({super.key, required this.viewModel});

  final HeatmapViewModel viewModel;

  @override
  State<HeatmapView> createState() => _HeatmapViewState();
}

class _HeatmapViewState extends State<HeatmapView> {
  MapController? _mapController;
  bool _hasInitialFit = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onViewModelChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.viewModel.ensureLoaded();
      }
    });
  }

  @override
  void didUpdateWidget(covariant HeatmapView oldWidget) {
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
        widget.viewModel.tracks.isNotEmpty) {
      _hasInitialFit = true;
      _fitToTracks();
    }
  }

  Future<void> _fitToTracks() async {
    final controller = _mapController;
    if (controller == null) return;
    final pts = widget.viewModel.allTrackPointsSampled();
    if (pts.isEmpty) return;

    await controller.animateCamera(
      CameraUpdate.points(pts, padding: const EdgeInsets.all(48)),
      animation: const CameraAnimation.ease(
        duration: Duration(milliseconds: 500),
      ),
    );
  }

  MapStyle _mapStyleFromUrl(String url) {
    if (url.startsWith('asset://')) {
      return MapStyle.asset(url.substring('asset://'.length));
    }
    return MapStyle.url(url);
  }

  Color _sportColor(String type) {
    switch (type) {
      case 'running':
      case 'ultra':
      case 'obstacle':
        return const Color(0xFFFA7A1C);
      case 'cycling':
      case 'e_biking':
      case 'indoor_hand_cycling':
        return const Color(0xFF3B82F6);
      case 'hiking':
      case 'walking':
      case 'mountaineering':
      case 'expedition':
      case 'snowshoeing':
        return const Color(0xFF10B981);
      case 'swimming':
      case 'kayaking':
      case 'rowing':
      case 'paddling':
      case 'canoeing':
      case 'sailing':
      case 'stand_up_paddleboarding':
      case 'surfing':
        return const Color(0xFF06B6D4);
      case 'alpine_skiing':
      case 'cross_country_skiing':
      case 'snowboarding':
      case 'winter_sport':
        return const Color(0xFFA855F7);
      default:
        return const Color(0xFFEC4899);
    }
  }

  Future<void> _openSettingsSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final vm = widget.viewModel;

    var selectedType = vm.selectedType;
    var selectedSince = vm.selectedSince;
    var includeIndoor = vm.includeIndoor;
    var colorMode = vm.colorMode;
    var intensity = vm.intensity;
    var showStartPoints = vm.showStartPoints;

    final sinceOptions = [
      ('forever', l10n.forever),
      ('7 days', l10n.days7),
      ('30 days', l10n.days30),
      ('3 months', l10n.months3),
      ('6 months', l10n.months6),
      ('1 year', l10n.year1),
      ('2 years', l10n.years2),
      ('5 years', l10n.years5),
      ('10 years', l10n.years10),
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final types = vm.availableTypes;
            if (!types.contains(selectedType)) {
              selectedType = 'all';
            }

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
                      l10n.heatmap,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: selectedType,
                      decoration: InputDecoration(
                        labelText: l10n.workoutType,
                        border: const OutlineInputBorder(),
                      ),
                      items: types
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text(
                                getLocalizedWorkoutTypeName(context, t),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setModalState(() => selectedType = v);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedSince,
                      decoration: InputDecoration(
                        labelText: l10n.since,
                        border: const OutlineInputBorder(),
                      ),
                      items: sinceOptions
                          .map(
                            (opt) => DropdownMenuItem(
                              value: opt.$1,
                              child: Text(opt.$2),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setModalState(() => selectedSince = v);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.includeIndoor),
                      value: includeIndoor,
                      onChanged: (v) => setModalState(() => includeIndoor = v),
                    ),
                    const Divider(height: 20),
                    Text(
                      l10n.colorMode,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<HeatmapColorMode>(
                      segments: [
                        ButtonSegment(
                          value: HeatmapColorMode.fire,
                          label: Text(l10n.colorModeFire),
                        ),
                        ButtonSegment(
                          value: HeatmapColorMode.ocean,
                          label: Text(l10n.colorModeOcean),
                        ),
                        ButtonSegment(
                          value: HeatmapColorMode.sport,
                          label: Text(l10n.colorModeSport),
                        ),
                      ],
                      selected: {colorMode},
                      onSelectionChanged: (s) {
                        if (s.isNotEmpty) {
                          setModalState(() => colorMode = s.first);
                          vm.setColorMode(s.first);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(l10n.intensity),
                        Expanded(
                          child: Slider(
                            value: intensity,
                            min: 0.2,
                            max: 1.0,
                            divisions: 8,
                            onChanged: (v) {
                              setModalState(() => intensity = v);
                              vm.setIntensity(v);
                            },
                          ),
                        ),
                      ],
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.showStartPoints),
                      value: showStartPoints,
                      onChanged: (v) {
                        setModalState(() => showStartPoints = v);
                        vm.setShowStartPoints(v);
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _hasInitialFit = false;
                            vm.applyFilters(
                              type: 'all',
                              since: 'forever',
                              includeIndoor: false,
                            );
                          },
                          child: Text(l10n.clearFilters),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _hasInitialFit = false;
                            vm.applyFilters(
                              type: selectedType,
                              since: selectedSince,
                              includeIndoor: includeIndoor,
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
  }

  List<Layer> _buildTrackLayers(HeatmapViewModel vm) {
    final layers = <Layer>[];
    if (vm.tracks.isEmpty) return layers;

    final glowAlpha = (vm.intensity * 0.35).clamp(0.08, 0.45);
    final coreAlpha = (vm.intensity * 0.85).clamp(0.25, 0.95);

    if (vm.colorMode == HeatmapColorMode.sport) {
      final byColor = <Color, List<Feature<LineString>>>{};
      for (final item in vm.tracks) {
        final color = _sportColor(item.track.type);
        byColor.putIfAbsent(color, () => []).add(
              Feature(geometry: LineString.from(item.points)),
            );
      }
      for (final entry in byColor.entries) {
        layers.add(
          PolylineLayer(
            polylines: entry.value,
            color: Expression.literal(entry.key.withValues(alpha: glowAlpha)),
            width: const Expression.literal(6),
          ),
        );
        layers.add(
          PolylineLayer(
            polylines: entry.value,
            color: Expression.literal(entry.key.withValues(alpha: coreAlpha)),
            width: const Expression.literal(2.2),
          ),
        );
      }
    } else {
      final allLines = vm.tracks
          .map((t) => Feature(geometry: LineString.from(t.points)))
          .toList();
      final glowColor = vm.colorMode == HeatmapColorMode.fire
          ? const Color(0xFFF97316)
          : const Color(0xFF0EA5E9);
      final coreColor = vm.colorMode == HeatmapColorMode.fire
          ? const Color(0xFFFEF08A)
          : const Color(0xFFBAE6FD);

      layers.add(
        PolylineLayer(
          polylines: allLines,
          color: Expression.literal(glowColor.withValues(alpha: glowAlpha)),
          width: const Expression.literal(6.5),
        ),
      );
      layers.add(
        PolylineLayer(
          polylines: allLines,
          color: Expression.literal(coreColor.withValues(alpha: coreAlpha)),
          width: const Expression.literal(2.0),
        ),
      );
    }

    if (vm.showStartPoints) {
      final starts = vm.tracks
          .map((t) => Feature(geometry: Point(t.points.first)))
          .toList();
      layers.add(
        CircleLayer(
          points: starts,
          color: const Expression.literal(Color(0xFF10B981)),
          radius: const Expression.literal(4.5),
          strokeColor: const Expression.literal(Color(0xFFFFFFFF)),
          strokeWidth: const Expression.literal(1.5),
        ),
      );
    }

    if (vm.highlightedTrackId != null) {
      final highlighted =
          vm.tracks.where((t) => t.track.id == vm.highlightedTrackId).toList();
      if (highlighted.isNotEmpty) {
        final feat = [
          Feature(geometry: LineString.from(highlighted.first.points)),
        ];
        layers.add(
          PolylineLayer(
            polylines: feat,
            color: const Expression.literal(Color(0xFFFFFFFF)),
            width: const Expression.literal(7),
          ),
        );
        layers.add(
          PolylineLayer(
            polylines: feat,
            color: const Expression.literal(Color(0xFFEF4444)),
            width: const Expression.literal(4),
          ),
        );
      }
    }

    return layers;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final styleUrl = AppMapTheme.resolveStyleUrl(context: context);

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;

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
                if (vm.tracks.isNotEmpty && !_hasInitialFit) {
                  _hasInitialFit = true;
                  _fitToTracks();
                }
              },
              onClick: (event) {
                final zoom = _mapController?.getCamera().zoom ?? 10.0;
                vm.inspectNear(event.point, zoom);
              },
              layers: _buildTrackLayers(vm),
            ),

            // Top status overlay
            Positioned(
              top: 12,
              left: 12,
              right: 64,
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Material(
                    color: colorScheme.surface.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(20),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (vm.isLoading) ...[
                            const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            const SizedBox(width: 8),
                          ] else ...[
                            Icon(
                              Icons.map_outlined,
                              size: 16,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            vm.isLoading
                                ? l10n.loading
                                : '${vm.tracks.length} ${l10n.workoutsCount.toLowerCase()}',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Right floating action controls
            Positioned(
              top: 12,
              right: 12,
              child: Column(
                children: [
                  FloatingActionButton.small(
                    heroTag: 'heatmap_settings_btn',
                    onPressed: _openSettingsSheet,
                    tooltip: l10n.heatmap,
                    child: Badge(
                      isLabelVisible: vm.hasActiveFilters,
                      child: const Icon(Icons.tune_rounded),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FloatingActionButton.small(
                    heroTag: 'heatmap_fit_btn',
                    onPressed: vm.tracks.isEmpty ? null : _fitToTracks,
                    tooltip: l10n.fitToTracks,
                    child: const Icon(Icons.fit_screen_rounded),
                  ),
                ],
              ),
            ),

            // Empty / error state banner
            if (!vm.isLoading && vm.errorMessage != null)
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Card(
                  color: colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            vm.errorMessage!,
                            style:
                                TextStyle(color: colorScheme.onErrorContainer),
                          ),
                        ),
                        TextButton(
                          onPressed: vm.loadTracks,
                          child: Text(l10n.tryAgain),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else if (!vm.isLoading && vm.hasLoadedOnce && vm.tracks.isEmpty)
              Positioned(
                bottom: 24,
                left: 24,
                right: 24,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      l10n.noTracksFound,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

            // Route inspector bottom card
            if (vm.inspectedTracks.isNotEmpty)
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: _HeatmapRouteInspectorCard(
                  tracks: vm.inspectedTracks,
                  highlightedId: vm.highlightedTrackId,
                  onHighlight: vm.setHighlightedTrack,
                  onClose: vm.clearInspection,
                  onOpenWorkout: (track) =>
                      context.push(Routes.workoutWithId(track.id)),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _HeatmapRouteInspectorCard extends StatelessWidget {
  const _HeatmapRouteInspectorCard({
    required this.tracks,
    required this.highlightedId,
    required this.onHighlight,
    required this.onClose,
    required this.onOpenWorkout,
  });

  final List<HeatmapTrack> tracks;
  final int? highlightedId;
  final ValueChanged<int?> onHighlight;
  final VoidCallback onClose;
  final ValueChanged<HeatmapTrack> onOpenWorkout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 240),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 4),
              child: Row(
                children: [
                  Icon(Icons.route_rounded,
                      size: 18, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.workoutsAtThisSpot(tracks.length),
                      style: theme.textTheme.titleSmall?.copyWith(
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
            ),
            const Divider(height: 1),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: tracks.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final track = tracks[index];
                  final isHighlighted = track.id == highlightedId;
                  final wt = WorkoutType.fromJson(track.type);
                  final metaParts = <String>[
                    getLocalizedWorkoutTypeName(context, track.type),
                    if (track.totalDistance > 0)
                      '${(track.totalDistance / 1000).toStringAsFixed(1)} km',
                    if (track.totalDuration > 0)
                      formatWorkoutDuration(track.totalDuration),
                  ];
                  return ListTile(
                    dense: true,
                    selected: isHighlighted,
                    leading: Icon(wt.icon, size: 20),
                    title: Text(
                      track.name.isNotEmpty ? track.name : l10n.workoutDetail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${DateFormat.yMMMd().format(track.date.toLocal())} • ${metaParts.join(' · ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            isHighlighted
                                ? Icons.visibility_rounded
                                : Icons.visibility_outlined,
                            size: 18,
                          ),
                          onPressed: () => onHighlight(
                            isHighlighted ? null : track.id,
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                        const Icon(Icons.chevron_right_rounded, size: 18),
                      ],
                    ),
                    onTap: () => onOpenWorkout(track),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
