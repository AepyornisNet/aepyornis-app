import 'package:material_ui/material_ui.dart';
import 'package:health_connector/health_connector.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/settings/view_models/health_workouts_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/widgets/syncable_workouts_view.dart';

class HealthWorkoutsScreen extends StatefulWidget {
  const HealthWorkoutsScreen({super.key, required this.viewModel});

  final HealthWorkoutsViewModel viewModel;

  @override
  State<HealthWorkoutsScreen> createState() => _HealthWorkoutsScreenState();
}

class _HealthWorkoutsScreenState extends State<HealthWorkoutsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadWorkouts.execute();
    widget.viewModel.syncAll.addListener(_onSyncAllResult);
    widget.viewModel.syncWorkout.addListener(_onSyncWorkoutResult);
  }

  @override
  void didUpdateWidget(covariant HealthWorkoutsScreen oldWidget) {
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
    if (!mounted) {
      return;
    }
    final res = widget.viewModel.syncAll.value;
    if (res != null && res.isSuccess()) {
      final count = res.getOrNull() ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Successfully synced $count workout(s)')),
      );
    }
  }

  void _onSyncWorkoutResult() {
    if (!mounted) {
      return;
    }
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

    return SyncableWorkoutsView(
      title: l10n.healthWorkouts,
      viewModelListenable: widget.viewModel,
      isLoadingListenable: widget.viewModel.loadWorkouts.isExecuting,
      isSyncingAllListenable: widget.viewModel.syncAll.isExecuting,
      onRefresh: () => widget.viewModel.loadWorkouts.execute(),
      onSyncAll: () => widget.viewModel.syncAll.execute(),
      emptyText: l10n.noWorkoutsFound,
      onLoadMore: widget.viewModel.loadMore,
      loadMoreLabel:
          'Load older workouts (${widget.viewModel.daysToLoad} days)',
      emptyLoadMoreLabel: 'Load older (${widget.viewModel.daysToLoad}d)',
      itemsBuilder: () => widget.viewModel.workouts
          .map(
            (item) => SyncableWorkoutDisplayItem(
              title: item.title,
              startTime: item.session.startTime,
              durationText: formatWorkoutDuration(item.duration.inSeconds),
              icon: _getExerciseIcon(item.session.exerciseType),
              hasRoute: item.hasRoute,
              isSynced: item.isSynced,
              isSyncing: item.isSyncing,
              errorMessage: item.errorMessage,
              onSync: () => widget.viewModel.syncWorkout.execute(item),
            ),
          )
          .toList(),
    );
  }

  IconData _getExerciseIcon(ExerciseType type) {
    switch (type) {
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
}
