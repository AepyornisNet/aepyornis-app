import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/map_point/map_point.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/workout/detail/utils/route_map_helpers.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_map.dart';

class WorkoutMapFullscreenScreen extends StatefulWidget {
  const WorkoutMapFullscreenScreen({
    super.key,
    required this.workout,
    this.initialColorMode = RouteColorMode.solid,
    this.initialHighlightRange,
    this.initialHighlightLabel,
    this.initialSelectedPointIndex,
  });

  final Workout workout;
  final RouteColorMode initialColorMode;
  final (int, int)? initialHighlightRange;
  final String? initialHighlightLabel;
  final int? initialSelectedPointIndex;

  @override
  State<WorkoutMapFullscreenScreen> createState() =>
      _WorkoutMapFullscreenScreenState();
}

class _WorkoutMapFullscreenScreenState
    extends State<WorkoutMapFullscreenScreen> {
  late RouteColorMode _colorMode;
  late List<RouteColorMode> _availableModes;
  late List<MapPoint> _points;
  (int, int)? _highlightRange;
  String? _highlightLabel;
  int? _selectedIndex;
  String? _mapThemeOverride;
  bool _showSplits = false;
  bool _showDirectionArrows = false;
  bool _is3DPitch = false;
  bool _showScrubber = true;

  @override
  void initState() {
    super.initState();
    _points = widget.workout.data?.details?.points ?? const [];
    _availableModes = availableRouteColorModes(_points);
    _colorMode = _availableModes.contains(widget.initialColorMode)
        ? widget.initialColorMode
        : _availableModes.first;
    _highlightRange = widget.initialHighlightRange;
    _highlightLabel = widget.initialHighlightLabel;
    _selectedIndex = widget.initialSelectedPointIndex;
  }

  String _modeLabel(RouteColorMode mode, AppLocalizations l10n) {
    switch (mode) {
      case RouteColorMode.solid:
        return l10n.mapColorSolid;
      case RouteColorMode.speed:
        return isPaceWorkoutType(widget.workout.type.value)
            ? l10n.pace
            : l10n.speed;
      case RouteColorMode.elevation:
        return l10n.elevation;
      case RouteColorMode.heartRate:
        return l10n.heartRate;
      case RouteColorMode.power:
        return l10n.power;
      case RouteColorMode.cadence:
        return l10n.cadence;
      case RouteColorMode.grade:
        return l10n.mapColorGrade;
    }
  }

  Future<void> _openStyleSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final options = [
      ('liberty', 'OpenFreeMap Liberty'),
      ('dark', 'Dark'),
      ('positron', 'Positron'),
      ('bright', 'Bright'),
    ];
    final activeStyleUrl = AppMapTheme.resolveStyleUrl(
      context: context,
      explicitTheme: _mapThemeOverride,
      listen: false,
    );
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.defaultMapStyle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              ...options.map((opt) {
                final isSelected = activeStyleUrl ==
                    AppMapTheme.getStyleUrlForTheme(theme: opt.$1);
                return ListTile(
                  leading: Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                  ),
                  title: Text(opt.$2),
                  onTap: () {
                    setState(() => _mapThemeOverride = opt.$1);
                    Navigator.of(context).pop();
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openOverlaysSheet() async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: Text(l10n.mapShowSplits),
                  secondary: const Icon(Icons.pin_drop_outlined),
                  value: _showSplits,
                  onChanged: (v) {
                    setModalState(() => _showSplits = v);
                    setState(() => _showSplits = v);
                  },
                ),
                SwitchListTile(
                  title: Text(l10n.mapShowArrows),
                  secondary: const Icon(Icons.navigation_outlined),
                  value: _showDirectionArrows,
                  onChanged: (v) {
                    setModalState(() => _showDirectionArrows = v);
                    setState(() => _showDirectionArrows = v);
                  },
                ),
                SwitchListTile(
                  title: Text(l10n.map3DPitch),
                  secondary: const Icon(Icons.view_in_ar_rounded),
                  value: _is3DPitch,
                  onChanged: (v) {
                    setModalState(() => _is3DPitch = v);
                    setState(() => _is3DPitch = v);
                  },
                ),
                SwitchListTile(
                  title: Text(l10n.mapShowProfile),
                  secondary: const Icon(Icons.show_chart_rounded),
                  value: _showScrubber,
                  onChanged: (v) {
                    setModalState(() => _showScrubber = v);
                    setState(() => _showScrubber = v);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final speedUnit = preferredSpeedUnit(context);
    final useMiles = speedUnit == 'mph';
    final isPace = isPaceWorkoutType(widget.workout.type.value);

    final coloredData = _colorMode == RouteColorMode.solid
        ? null
        : buildColoredRouteSegments(_points, _colorMode, isPace: isPace);

    final selectedPoint = (_selectedIndex != null &&
            _selectedIndex! >= 0 &&
            _selectedIndex! < _points.length)
        ? _points[_selectedIndex!]
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workout.name),
        actions: [
          IconButton(
            tooltip: l10n.defaultMapStyle,
            icon: const Icon(Icons.layers_outlined),
            onPressed: _openStyleSheet,
          ),
          IconButton(
            tooltip: l10n.mapOverlays,
            icon: const Icon(Icons.tune_rounded),
            onPressed: _openOverlaysSheet,
          ),
        ],
      ),
      body: Stack(
        children: [
          WorkoutDetailMap(
            workout: widget.workout,
            mapPadding: EdgeInsets.fromLTRB(
              32,
              80,
              32,
              (_showScrubber && _points.length >= 2) ? 190 : 48,
            ),
            mapTheme: _mapThemeOverride,
            colorMode: _colorMode,
            highlightRange: _highlightRange,
            selectedPointIndex: _selectedIndex,
            showSplits: _showSplits,
            useMiles: useMiles,
            showDirectionArrows: _showDirectionArrows,
            pitch: _is3DPitch ? 50.0 : 0.0,
            onPointSelected: (idx) {
              setState(() => _selectedIndex = idx);
            },
          ),

          // Metric color selector bar + optional highlight pill
          Positioned(
            top: 8,
            left: 12,
            right: 68,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_availableModes.length > 1)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _availableModes.map((mode) {
                        final selected = mode == _colorMode;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(
                              _modeLabel(mode, l10n),
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: selected,
                            visualDensity: VisualDensity.compact,
                            onSelected: (isSel) {
                              if (isSel) setState(() => _colorMode = mode);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                if (_highlightLabel != null && _highlightRange != null) ...[
                  const SizedBox(height: 4),
                  InputChip(
                    avatar: const Icon(Icons.terrain_rounded, size: 16),
                    label: Text(_highlightLabel!),
                    visualDensity: VisualDensity.compact,
                    onDeleted: () => setState(() {
                      _highlightRange = null;
                      _highlightLabel = null;
                    }),
                  ),
                ],
                if (coloredData != null &&
                    (coloredData.maxValue - coloredData.minValue).abs() >
                        1e-6) ...[
                  const SizedBox(height: 6),
                  _LegendPill(
                    mode: _colorMode,
                    minValue: coloredData.minValue,
                    maxValue: coloredData.maxValue,
                    workoutType: widget.workout.type.value,
                    speedUnit: speedUnit,
                  ),
                ],
              ],
            ),
          ),

          // Selected point telemetry + mini scrubber card
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (selectedPoint != null && _selectedIndex != null) ...[
                  _TelemetryInspectorCard(
                    points: _points,
                    index: _selectedIndex!,
                    workoutType: widget.workout.type.value,
                    speedUnit: speedUnit,
                    onClose: () {
                      setState(() => _selectedIndex = null);
                    },
                  ),
                  const SizedBox(height: 8),
                ],
                if (_showScrubber && _points.length >= 2)
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 4,
                    color: colorScheme.surface.withValues(alpha: 0.94),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: SizedBox(
                        height: 68,
                        child: _MiniScrubberChart(
                          points: _points,
                          mode: _colorMode == RouteColorMode.solid
                              ? (_availableModes
                                      .contains(RouteColorMode.elevation)
                                  ? RouteColorMode.elevation
                                  : (_availableModes
                                          .contains(RouteColorMode.speed)
                                      ? RouteColorMode.speed
                                      : RouteColorMode.elevation))
                              : _colorMode,
                          selectedIndex: _selectedIndex,
                          onScrubIndex: (idx) {
                            setState(() => _selectedIndex = idx);
                          },
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendPill extends StatelessWidget {
  const _LegendPill({
    required this.mode,
    required this.minValue,
    required this.maxValue,
    required this.workoutType,
    required this.speedUnit,
  });

  final RouteColorMode mode;
  final double minValue;
  final double maxValue;
  final String workoutType;
  final String speedUnit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatRouteMetricValue(
                minValue,
                mode,
                workoutType: workoutType,
                speedUnit: speedUnit,
              ),
              style: theme.textTheme.labelSmall,
            ),
            const SizedBox(width: 6),
            Container(
              width: 72,
              height: 7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: LinearGradient(
                  colors: legendColorsForMode(mode),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              formatRouteMetricValue(
                maxValue,
                mode,
                workoutType: workoutType,
                speedUnit: speedUnit,
              ),
              style: theme.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _TelemetryInspectorCard extends StatelessWidget {
  const _TelemetryInspectorCard({
    required this.points,
    required this.index,
    required this.workoutType,
    required this.speedUnit,
    required this.onClose,
  });

  final List<MapPoint> points;
  final int index;
  final String workoutType;
  final String speedUnit;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final p = points[index];
    final theme = Theme.of(context);
    final distKm = p.totalDistance / 1000.0;
    final elapsedSec = (p.totalDuration / 1000000000.0).round();
    final speedVal = rawMetricValue(points, index, RouteColorMode.speed);
    final hrVal = rawMetricValue(points, index, RouteColorMode.heartRate);
    final powVal = rawMetricValue(points, index, RouteColorMode.power);
    final cadVal = rawMetricValue(points, index, RouteColorMode.cadence);
    final gradeVal = localGradePercent(points, index);

    final items = <(String, String)>[
      ('Dist', '${distKm.toStringAsFixed(2)} km'),
      ('Time', formatWorkoutDuration(elapsedSec)),
      if (speedVal != null)
        (
          isPaceWorkoutType(workoutType) ? 'Pace' : 'Speed',
          formatSpeedOrPace(
            speedVal,
            workoutType: workoutType,
            speedUnit: speedUnit,
            decimals: 1,
          ),
        ),
      ('Elev', '${p.elevation.round()} m'),
      ('Grade', '${gradeVal >= 0 ? '+' : ''}${gradeVal.toStringAsFixed(1)}%'),
      if (hrVal != null) ('HR', '${hrVal.round()} bpm'),
      if (powVal != null) ('Power', '${powVal.round()} W'),
      if (cadVal != null) ('Cad', '${cadVal.round()} rpm'),
    ];

    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      color: theme.colorScheme.surface.withValues(alpha: 0.95),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
        child: Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 14,
                runSpacing: 6,
                children: items
                    .map(
                      (e) => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.$1,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            e.$2,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded, size: 18),
              onPressed: onClose,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniScrubberChart extends StatelessWidget {
  const _MiniScrubberChart({
    required this.points,
    required this.mode,
    required this.selectedIndex,
    required this.onScrubIndex,
  });

  final List<MapPoint> points;
  final RouteColorMode mode;
  final int? selectedIndex;
  final ValueChanged<int> onScrubIndex;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final spots = <FlSpot>[];
    final targetCount = 160;
    final step = math.max(1, points.length ~/ targetCount);

    double minY = double.infinity;
    double maxY = -double.infinity;
    final indexMap = <int, int>{};

    for (var i = 0; i < points.length; i += step) {
      final v = rawMetricValue(points, i, mode) ?? points[i].elevation;
      final spotIdx = spots.length;
      indexMap[spotIdx] = i;
      spots.add(FlSpot(i.toDouble(), v));
      if (v < minY) minY = v;
      if (v > maxY) maxY = v;
    }
    if (spots.isEmpty) return const SizedBox.shrink();
    if (!minY.isFinite || !maxY.isFinite || (maxY - minY).abs() < 1e-3) {
      minY = 0;
      maxY = math.max(1, maxY + 1);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        void handleTouch(Offset localPos) {
          final frac = (localPos.dx / constraints.maxWidth).clamp(0.0, 1.0);
          final idx = (frac * (points.length - 1)).round();
          onScrubIndex(idx);
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (d) => handleTouch(d.localPosition),
          onHorizontalDragUpdate: (d) => handleTouch(d.localPosition),
          onTapDown: (d) => handleTouch(d.localPosition),
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: (points.length - 1).toDouble(),
              minY: minY,
              maxY: maxY,
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              extraLinesData: ExtraLinesData(
                verticalLines: [
                  if (selectedIndex != null)
                    VerticalLine(
                      x: selectedIndex!.toDouble(),
                      color: const Color(0xFFFA7A1C),
                      strokeWidth: 2,
                    ),
                ],
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  preventCurveOverShooting: true,
                  barWidth: 2,
                  color: color,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: color.withValues(alpha: 0.16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
