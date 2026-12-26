import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/core/utils/workout_type_l10n.dart';

class SportBreakdownCard extends StatelessWidget {
  const SportBreakdownCard({
    super.key,
    required this.buckets,
    this.onSelectSport,
  });

  final Map<String, StatisticBuckets> buckets;
  final ValueChanged<String>? onSelectSport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final items = <_SportAggregate>[];
    double grandDuration = 0;

    for (final entry in buckets.entries) {
      final sportKey = entry.key;
      final sportBuckets = entry.value.buckets;
      if (sportBuckets == null || sportBuckets.isEmpty) continue;

      var workouts = 0;
      var duration = 0.0;
      var distance = 0.0;
      for (final b in sportBuckets.values) {
        workouts += b.workouts ?? 0;
        duration += b.durationSeconds ?? (b.duration ?? 0);
        distance += b.distance ?? 0;
      }
      if (workouts == 0) continue;
      grandDuration += duration;
      items.add(
        _SportAggregate(
          sportKey: sportKey,
          workouts: workouts,
          durationSeconds: duration,
          distance: distance,
        ),
      );
    }

    if (items.length < 2) {
      return const SizedBox.shrink();
    }

    items.sort((a, b) => b.durationSeconds.compareTo(a.durationSeconds));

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
                Icon(Icons.donut_large_rounded,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  l10n.sportBreakdown,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...items.take(8).map((item) {
              final share = grandDuration > 0
                  ? (item.durationSeconds / grandDuration).clamp(0.0, 1.0)
                  : 0.0;
              final wt = WorkoutType.fromJson(item.sportKey);
              final label = getLocalizedWorkoutTypeName(context, item.sportKey);
              return InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: onSelectSport != null
                    ? () => onSelectSport!(item.sportKey)
                    : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(wt.icon, size: 16, color: colorScheme.primary),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              label,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '${item.workouts} · ${formatWorkoutDuration(item.durationSeconds.round())}'
                            '${item.distance > 0 ? ' · ${(item.distance / 1000).toStringAsFixed(0)} km' : ''}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: share,
                          minHeight: 6,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _SportAggregate {
  const _SportAggregate({
    required this.sportKey,
    required this.workouts,
    required this.durationSeconds,
    required this.distance,
  });

  final String sportKey;
  final int workouts;
  final double durationSeconds;
  final double distance;
}
