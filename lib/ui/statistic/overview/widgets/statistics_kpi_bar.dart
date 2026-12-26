import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class StatisticsKpiBar extends StatelessWidget {
  const StatisticsKpiBar({
    super.key,
    required this.insights,
  });

  final StatisticsInsights insights;

  double? _deltaPct(num current, num? previous) {
    if (previous == null || previous <= 0) return null;
    return ((current - previous) / previous) * 100.0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cur = insights.current;
    final prev = insights.previous;

    final tiles = [
      _KpiItem(
        label: l10n.workoutsCount,
        value: '${cur.workouts}',
        icon: Icons.fitness_center_rounded,
        color: colorScheme.primary,
        deltaPct: _deltaPct(cur.workouts, prev?.workouts),
      ),
      _KpiItem(
        label: l10n.total_distance,
        value: '${(cur.distance / 1000).toStringAsFixed(1)} km',
        icon: Icons.straighten_rounded,
        color: Colors.green.shade600,
        deltaPct: _deltaPct(cur.distance, prev?.distance),
      ),
      _KpiItem(
        label: l10n.total_duration,
        value: formatWorkoutDuration(cur.durationSeconds.round()),
        icon: Icons.timer_outlined,
        color: Colors.orange.shade700,
        deltaPct: _deltaPct(cur.durationSeconds, prev?.durationSeconds),
      ),
      _KpiItem(
        label: l10n.total_up,
        value: '${cur.up.round()} m',
        icon: Icons.terrain_rounded,
        color: Colors.teal.shade600,
        deltaPct: _deltaPct(cur.up, prev?.up),
      ),
      _KpiItem(
        label: l10n.activeDays,
        value: '${cur.activeDays}',
        icon: Icons.calendar_today_rounded,
        color: Colors.indigo.shade500,
        deltaPct: _deltaPct(cur.activeDays, prev?.activeDays),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = (constraints.maxWidth - 16) / 2;
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tiles
                  .map(
                    (tile) => SizedBox(
                      width: itemWidth,
                      child: _KpiTile(item: tile),
                    ),
                  )
                  .toList(),
            );
          },
        ),
        if (insights.currentStreakDays > 0 ||
            insights.longestStreakDays > 0) ...[
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            elevation: 0.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.local_fire_department_rounded,
                    color: Colors.deepOrange.shade500,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${l10n.currentStreak}: ${insights.currentStreakDays}d',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.emoji_events_outlined,
                    color: Colors.amber.shade700,
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${l10n.longestStreak}: ${insights.longestStreakDays}d',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _KpiItem {
  const _KpiItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.deltaPct,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final double? deltaPct;
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({required this.item});

  final _KpiItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final delta = item.deltaPct;
    final isPositive = delta != null && delta >= 0;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(item.icon, color: item.color, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    item.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    item.value,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (delta != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: (isPositive ? Colors.green : Colors.red)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${isPositive ? '+' : ''}${delta.round()}%',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isPositive
                            ? Colors.green.shade700
                            : Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
