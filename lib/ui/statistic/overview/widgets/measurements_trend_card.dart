import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';

class MeasurementsTrendCard extends StatefulWidget {
  const MeasurementsTrendCard({
    super.key,
    required this.measurements,
  });

  final List<Measurement> measurements;

  @override
  State<MeasurementsTrendCard> createState() => _MeasurementsTrendCardState();
}

class _MeasurementsTrendCardState extends State<MeasurementsTrendCard> {
  String _selectedMetric = 'weight';

  List<({DateTime date, double value})> _seriesFor(String metric) {
    final pts = <({DateTime date, double value})>[];
    for (final m in widget.measurements) {
      final parsed = DateTime.tryParse(m.date);
      if (parsed == null) continue;
      final double? val = switch (metric) {
        'rhr' => (m.restingHeartRate != null && m.restingHeartRate! > 0)
            ? m.restingHeartRate!.toDouble()
            : null,
        'ftp' => (m.ftp != null && m.ftp! > 0) ? m.ftp : null,
        _ => (m.weight != null && m.weight! > 0) ? m.weight : null,
      };
      if (val != null) {
        pts.add((date: parsed, value: val));
      }
    }
    pts.sort((a, b) => a.date.compareTo(b.date));
    return pts;
  }

  @override
  Widget build(BuildContext context) {
    final weightSeries = _seriesFor('weight');
    final rhrSeries = _seriesFor('rhr');
    final ftpSeries = _seriesFor('ftp');

    final available = <String>[
      if (weightSeries.length >= 2) 'weight',
      if (rhrSeries.length >= 2) 'rhr',
      if (ftpSeries.length >= 2) 'ftp',
    ];

    if (available.isEmpty) {
      return const SizedBox.shrink();
    }

    final activeMetric =
        available.contains(_selectedMetric) ? _selectedMetric : available.first;
    final series = switch (activeMetric) {
      'rhr' => rhrSeries,
      'ftp' => ftpSeries,
      _ => weightSeries,
    };

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final unit = switch (activeMetric) {
      'rhr' => 'bpm',
      'ftp' => 'W',
      _ => 'kg',
    };
    final lineColor = switch (activeMetric) {
      'rhr' => Colors.red.shade500,
      'ftp' => Colors.purple.shade500,
      _ => Colors.teal.shade600,
    };

    final minV = series.map((e) => e.value).reduce((a, b) => a < b ? a : b);
    final maxV = series.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final pad = ((maxV - minV) * 0.15).clamp(1.0, double.infinity);

    final spots = List<FlSpot>.generate(
      series.length,
      (i) => FlSpot(i.toDouble(), series[i].value),
    );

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
                Icon(Icons.monitor_weight_outlined,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.measurementsTrend,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${series.last.value.toStringAsFixed(activeMetric == 'weight' ? 1 : 0)} $unit',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: lineColor,
                  ),
                ),
              ],
            ),
            if (available.length > 1) ...[
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: available
                    .map(
                      (m) => ButtonSegment(
                        value: m,
                        label: Text(
                          switch (m) {
                            'rhr' => 'RHR',
                            'ftp' => 'FTP',
                            _ => l10n.weight,
                          },
                        ),
                      ),
                    )
                    .toList(),
                selected: {activeMetric},
                onSelectionChanged: (s) {
                  if (s.isNotEmpty) setState(() => _selectedMetric = s.first);
                },
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              height: 165,
              child: LineChart(
                LineChartData(
                  minY: minV - pad,
                  maxY: maxV + pad,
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
                        getTitlesWidget: (val, meta) => Text(
                          val.toStringAsFixed(0),
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        interval:
                            (series.length / 4).ceil().clamp(1, 100).toDouble(),
                        getTitlesWidget: (val, meta) {
                          final idx = val.toInt();
                          if (idx < 0 || idx >= series.length) {
                            return const SizedBox.shrink();
                          }
                          return Text(
                            DateFormat('d.M.').format(series[idx].date),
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
                      getTooltipItems: (touched) => touched.map((s) {
                        final pt = series[s.x.toInt()];
                        return LineTooltipItem(
                          '${DateFormat.yMMMd().format(pt.date)}\n'
                          '${pt.value.toStringAsFixed(activeMetric == 'weight' ? 1 : 0)} $unit',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      preventCurveOverShooting: true,
                      barWidth: 2.5,
                      color: lineColor,
                      dotData: FlDotData(show: series.length <= 20),
                      belowBarData: BarAreaData(
                        show: true,
                        color: lineColor.withValues(alpha: 0.14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
