import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class WorkoutRouteSegmentsWidget extends StatelessWidget {
  const WorkoutRouteSegmentsWidget({super.key, required this.workout});

  final Workout workout;

  @override
  Widget build(BuildContext context) {
    final matches = workout.routeSegmentMatches
        .map(RouteSegmentMatch.fromJson)
        .where((m) => (m.routeSegmentId ?? 0) > 0)
        .toList();
    if (matches.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.route_rounded, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                l10n.routeSegments,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < matches.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _buildMatchTile(context, matches[i], theme),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchTile(
    BuildContext context,
    RouteSegmentMatch match,
    ThemeData theme,
  ) {
    final distKm = (match.distance / 1000).toStringAsFixed(2);
    final durationStr = formatWorkoutDuration(match.duration.round());
    final segmentId = match.routeSegmentId!;

    return ListTile(
      title: Text(
        match.segmentName ?? '#$segmentId',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text('$distKm km • $durationStr'),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.push(Routes.routeSegmentDetail(segmentId)),
    );
  }
}
