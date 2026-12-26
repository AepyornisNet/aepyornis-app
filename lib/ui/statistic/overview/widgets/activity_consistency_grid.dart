import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class ActivityConsistencyGrid extends StatefulWidget {
  const ActivityConsistencyGrid({
    super.key,
    required this.dailyActivity,
  });

  final List<DailyActivityPoint> dailyActivity;

  @override
  State<ActivityConsistencyGrid> createState() =>
      _ActivityConsistencyGridState();
}

class _ActivityConsistencyGridState extends State<ActivityConsistencyGrid> {
  DailyActivityPoint? _selectedDay;

  @override
  Widget build(BuildContext context) {
    if (widget.dailyActivity.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final byDate = <String, DailyActivityPoint>{};
    double maxDuration = 0;
    for (final pt in widget.dailyActivity) {
      final key = pt.date.length >= 10 ? pt.date.substring(0, 10) : pt.date;
      byDate[key] = pt;
      if (pt.durationSeconds > maxDuration) {
        maxDuration = pt.durationSeconds;
      }
    }

    // Build last 26 weeks (182 days) aligned to Monday..Sunday
    final today = DateTime.now();
    final endDate = DateTime(today.year, today.month, today.day);
    final rawStart = endDate.subtract(const Duration(days: 181));
    final startDate =
        rawStart.subtract(Duration(days: rawStart.weekday - DateTime.monday));

    final weeks = <List<DateTime?>>[];
    var cursor = startDate;
    while (!cursor.isAfter(endDate)) {
      final week = <DateTime?>[];
      for (var d = 0; d < 7; d++) {
        final day = cursor.add(Duration(days: d));
        week.add(day.isAfter(endDate) ? null : day);
      }
      weeks.add(week);
      cursor = cursor.add(const Duration(days: 7));
    }

    Color cellColor(DailyActivityPoint? pt) {
      if (pt == null || pt.workouts == 0) {
        return colorScheme.surfaceContainerHighest;
      }
      final ratio = maxDuration > 0
          ? (pt.durationSeconds / maxDuration).clamp(0.0, 1.0)
          : 0.5;
      if (ratio < 0.25) return colorScheme.primary.withValues(alpha: 0.30);
      if (ratio < 0.50) return colorScheme.primary.withValues(alpha: 0.55);
      if (ratio < 0.75) return colorScheme.primary.withValues(alpha: 0.78);
      return colorScheme.primary;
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
                Icon(Icons.grid_view_rounded,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  l10n.activityConsistency,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: weeks.map((week) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 3),
                    child: Column(
                      children: week.map((day) {
                        if (day == null) {
                          return const SizedBox(width: 13, height: 13);
                        }
                        final key = DateFormat('yyyy-MM-dd').format(day);
                        final pt = byDate[key];
                        final isSelected =
                            _selectedDay?.date.startsWith(key) == true;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDay =
                                  pt ?? DailyActivityPoint(date: key);
                            });
                          },
                          child: Container(
                            width: 13,
                            height: 13,
                            margin: const EdgeInsets.only(bottom: 3),
                            decoration: BoxDecoration(
                              color: cellColor(pt),
                              borderRadius: BorderRadius.circular(3),
                              border: isSelected
                                  ? Border.all(
                                      color: colorScheme.onSurface,
                                      width: 1.5,
                                    )
                                  : null,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
            if (_selectedDay != null) ...[
              const SizedBox(height: 10),
              Text(
                _formatDaySummary(_selectedDay!),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDaySummary(DailyActivityPoint pt) {
    final parsed = DateTime.tryParse(pt.date);
    final dateStr =
        parsed != null ? DateFormat.yMMMd().format(parsed) : pt.date;
    if (pt.workouts == 0) {
      return '$dateStr · 0 workouts';
    }
    final parts = <String>[
      '$dateStr · ${pt.workouts}',
      if (pt.durationSeconds > 0)
        formatWorkoutDuration(pt.durationSeconds.round()),
      if (pt.distance > 0) '${(pt.distance / 1000).toStringAsFixed(1)} km',
    ];
    return parts.join(' · ');
  }
}
