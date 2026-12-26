import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class YearlyComparisonCard extends StatefulWidget {
  const YearlyComparisonCard({
    super.key,
    required this.series,
  });

  final List<YearlyComparisonSeries> series;

  @override
  State<YearlyComparisonCard> createState() => _YearlyComparisonCardState();
}

class _YearlyComparisonCardState extends State<YearlyComparisonCard> {
  String _metric = 'distance';

  static const _palette = [
    Color(0xFFFA7A1C),
    Color(0xFF3B82F6),
    Color(0xFF10B981),
    Color(0xFFA855F7),
    Color(0xFFEC4899),
  ];

  @override
  Widget build(BuildContext context) {
    if (widget.series.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final sortedYears = List<YearlyComparisonSeries>.from(widget.series)
      ..sort((a, b) => b.year.compareTo(a.year));
    final displayed = sortedYears.take(5).toList();

    double maxVal = 0;
    final bars = <LineChartBarData>[];

    for (var idx = 0; idx < displayed.length; idx++) {
      final yearData = displayed[idx];
      final byMonth = {for (final m in yearData.months) m.month: m};
      final spots = <FlSpot>[];

      for (var m = 1; m <= 12; m++) {
        final pt = byMonth[m];
        double val = 0;
        if (pt != null) {
          switch (_metric) {
            case 'duration':
              val = pt.durationSeconds / 3600.0;
              break;
            case 'workouts':
              val = pt.workouts.toDouble();
              break;
            default:
              val = pt.distance / 1000.0;
          }
        }
        if (val > maxVal) maxVal = val;
        spots.add(FlSpot((m - 1).toDouble(), val));
      }

      final color = _palette[idx % _palette.length];
      bars.add(
        LineChartBarData(
          spots: spots,
          isCurved: true,
          preventCurveOverShooting: true,
          barWidth: idx == 0 ? 3.0 : 1.8,
          color: color,
          dotData: FlDotData(show: idx == 0),
        ),
      );
    }

    if (maxVal <= 0) {
      return const SizedBox.shrink();
    }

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
                Icon(Icons.compare_arrows_rounded,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.yearlyComparison,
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
                  value: 'distance',
                  label: Text(l10n.total_distance,
                      overflow: TextOverflow.ellipsis),
                ),
                ButtonSegment(
                  value: 'duration',
                  label: Text(l10n.total_duration,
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
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: List.generate(displayed.length, (i) {
                final color = _palette[i % _palette.length];
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 3,
                      color: color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${displayed[i].year}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: i == 0 ? FontWeight.bold : null,
                      ),
                    ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 190,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  maxY: maxVal * 1.15,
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
                        reservedSize: 42,
                        getTitlesWidget: (val, meta) {
                          if (val <= 0) return const SizedBox.shrink();
                          final text = switch (_metric) {
                            'duration' => '${val.toStringAsFixed(0)}h',
                            'workouts' => val.toInt().toString(),
                            _ => '${val.toStringAsFixed(0)}k',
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
                        interval: 2,
                        getTitlesWidget: (val, meta) {
                          final m = val.toInt() + 1;
                          if (m < 1 || m > 12) return const SizedBox.shrink();
                          return Text(
                            DateFormat('MMM').format(DateTime(2024, m, 1)),
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (spots) {
                        return spots.map((spot) {
                          final year = displayed[spot.barIndex].year;
                          final valueStr = switch (_metric) {
                            'duration' =>
                              formatWorkoutDuration((spot.y * 3600).round()),
                            'workouts' => '${spot.y.round()}',
                            _ => '${spot.y.toStringAsFixed(1)} km',
                          };
                          return LineTooltipItem(
                            '$year: $valueStr',
                            TextStyle(
                              color: _palette[spot.barIndex % _palette.length],
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  lineBarsData: bars,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
