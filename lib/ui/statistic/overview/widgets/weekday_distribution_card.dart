import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class WeekdayDistributionCard extends StatefulWidget {
  const WeekdayDistributionCard({
    super.key,
    required this.weekdayTotals,
  });

  final List<WeekdaySummary> weekdayTotals;

  @override
  State<WeekdayDistributionCard> createState() =>
      _WeekdayDistributionCardState();
}

class _WeekdayDistributionCardState extends State<WeekdayDistributionCard> {
  String _metric = 'duration';

  @override
  Widget build(BuildContext context) {
    if (widget.weekdayTotals.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final byDay = {for (final w in widget.weekdayTotals) w.weekday: w};
    final values = List<double>.generate(7, (idx) {
      final w = byDay[idx];
      if (w == null) return 0;
      switch (_metric) {
        case 'distance':
          return w.distance / 1000.0;
        case 'workouts':
          return w.workouts.toDouble();
        default:
          return w.durationSeconds / 3600.0;
      }
    });

    final maxVal = values.fold<double>(0, (a, b) => a > b ? a : b);
    if (maxVal <= 0) return const SizedBox.shrink();

    const dayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_view_week_rounded,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.weekdayDistribution,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: 'duration',
                  label: Text(l10n.total_duration,
                      overflow: TextOverflow.ellipsis),
                ),
                ButtonSegment(
                  value: 'distance',
                  label: Text(l10n.total_distance,
                      overflow: TextOverflow.ellipsis),
                ),
                ButtonSegment(
                  value: 'workouts',
                  label:
                      Text(l10n.workoutsCount, overflow: TextOverflow.ellipsis),
                ),
              ],
              selected: {_metric},
              onSelectionChanged: (s) {
                if (s.isNotEmpty) setState(() => _metric = s.first);
              },
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 170,
              child: BarChart(
                BarChartData(
                  maxY: maxVal * 1.18,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (val, meta) {
                          if (val <= 0) return const SizedBox.shrink();
                          final text = switch (_metric) {
                            'distance' => '${val.toStringAsFixed(0)}k',
                            'workouts' => val.toInt().toString(),
                            _ => '${val.toStringAsFixed(1)}h',
                          };
                          return Text(
                            text,
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        getTitlesWidget: (val, meta) {
                          final i = val.toInt();
                          if (i < 0 || i >= 7) return const SizedBox.shrink();
                          return Text(
                            dayLabels[i],
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final w = byDay[group.x];
                        final formatted = switch (_metric) {
                          'distance' =>
                            '${((w?.distance ?? 0) / 1000).toStringAsFixed(1)} km',
                          'workouts' => '${w?.workouts ?? 0}',
                          _ => formatWorkoutDuration(
                              (w?.durationSeconds ?? 0).round()),
                        };
                        return BarTooltipItem(
                          '${dayLabels[group.x]}\n$formatted',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  barGroups: List.generate(
                    7,
                    (i) => BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: values[i],
                          color: colorScheme.primary,
                          width: 18,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
