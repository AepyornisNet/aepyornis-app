import 'package:health_connector/health_connector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/data/services/workout_sync_inbox_service.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/settings/view_models/combined_workouts_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/widgets/syncable_workouts_view.dart';

class CombinedWorkoutsScreen extends StatefulWidget {
  const CombinedWorkoutsScreen({super.key, required this.viewModel});

  final CombinedWorkoutsViewModel viewModel;

  @override
  State<CombinedWorkoutsScreen> createState() => _CombinedWorkoutsScreenState();
}

class _CombinedWorkoutsScreenState extends State<CombinedWorkoutsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadWorkouts.execute();
    widget.viewModel.syncAll.addListener(_onSyncAllResult);
    widget.viewModel.syncWorkout.addListener(_onSyncWorkoutResult);
  }

  @override
  void didUpdateWidget(covariant CombinedWorkoutsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.syncAll.removeListener(_onSyncAllResult);
    oldWidget.viewModel.syncWorkout.removeListener(_onSyncWorkoutResult);
    widget.viewModel.syncAll.addListener(_onSyncAllResult);
    widget.viewModel.syncWorkout.addListener(_onSyncWorkoutResult);
  }

  @override
  void dispose() {
    widget.viewModel.syncAll.removeListener(_onSyncAllResult);
    widget.viewModel.syncWorkout.removeListener(_onSyncWorkoutResult);
    super.dispose();
  }

  void _onSyncAllResult() {
    if (!mounted) return;
    final res = widget.viewModel.syncAll.value;
    if (res != null && res.isSuccess()) {
      final count = res.getOrNull() ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Successfully synced $count workout(s)')),
      );
    }
  }

  void _onSyncWorkoutResult() {
    if (!mounted) return;
    final res = widget.viewModel.syncWorkout.value;
    if (res != null && res.isError()) {
      final error = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sync failed: ${error?.toString() ?? "Unknown error"}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final healthLabel = Theme.of(context).platform == TargetPlatform.iOS
        ? 'Apple Health'
        : l10n.healthConnect;

    return SyncableWorkoutsView(
      title: l10n.availableWorkouts,
      viewModelListenable: widget.viewModel,
      isLoadingListenable: widget.viewModel.loadWorkouts.isExecuting,
      isSyncingAllListenable: widget.viewModel.syncAll.isExecuting,
      onRefresh: () => widget.viewModel.loadWorkouts.execute(),
      onSyncAll: () => widget.viewModel.syncAll.execute(),
      emptyText: l10n.noWorkoutsFound,
      appBarActions: [
        ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            if (widget.viewModel.workouts.isEmpty) {
              return const SizedBox.shrink();
            }
            return IconButton(
              icon: const Icon(Icons.done_all_rounded),
              tooltip: l10n.markAllAsRead,
              onPressed: () => widget.viewModel.markAllAsRead(),
            );
          },
        ),
      ],
      itemsBuilder: () => widget.viewModel.workouts.map((item) {
        final distanceKm = item.distanceMeters != null
            ? ' • ${(item.distanceMeters! / 1000).toStringAsFixed(2)} km'
            : '';

        return SyncableWorkoutDisplayItem(
          title: item.title,
          startTime: item.startTime,
          durationText:
              '${formatWorkoutDuration(item.duration.inSeconds)}$distanceKm',
          sourceLabel: item.source == WorkoutSyncSource.health
              ? healthLabel
              : l10n.garminConnect,
          icon: _getIcon(item),
          hasRoute: item.hasRoute,
          isSynced: item.isSynced,
          isSyncing: item.isSyncing,
          errorMessage: item.errorMessage,
          onSync: () => widget.viewModel.syncWorkout.execute(item),
          onMarkAsRead: () => widget.viewModel.markAsRead(item),
        );
      }).toList(),
    );
  }

  IconData _getIcon(PendingWorkoutItem item) {
    if (item.source == WorkoutSyncSource.health && item.healthItem != null) {
      switch (item.healthItem!.session.exerciseType) {
        case ExerciseType.running:
        case ExerciseType.runningTreadmill:
          return Icons.directions_run_rounded;
        case ExerciseType.cycling:
        case ExerciseType.cyclingStationary:
          return Icons.directions_bike_rounded;
        case ExerciseType.walking:
        case ExerciseType.hiking:
          return Icons.directions_walk_rounded;
        default:
          return Icons.fitness_center_rounded;
      }
    }
    final typeKey = item.garminActivity?.activityTypeKey.toLowerCase() ?? '';
    if (typeKey.contains('run')) return Icons.directions_run_rounded;
    if (typeKey.contains('cycl') || typeKey.contains('bik')) {
      return Icons.directions_bike_rounded;
    }
    if (typeKey.contains('walk') || typeKey.contains('hik')) {
      return Icons.directions_walk_rounded;
    }
    return Icons.fitness_center_rounded;
  }
}
