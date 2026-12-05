import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/settings/view_models/garmin_workouts_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/widgets/syncable_workouts_view.dart';

class GarminWorkoutsScreen extends StatefulWidget {
  const GarminWorkoutsScreen({super.key, required this.viewModel});

  final GarminWorkoutsViewModel viewModel;

  @override
  State<GarminWorkoutsScreen> createState() => _GarminWorkoutsScreenState();
}

class _GarminWorkoutsScreenState extends State<GarminWorkoutsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadWorkouts.execute();
    widget.viewModel.syncAll.addListener(_onSyncAllResult);
    widget.viewModel.syncWorkout.addListener(_onSyncWorkoutResult);
  }

  @override
  void didUpdateWidget(covariant GarminWorkoutsScreen oldWidget) {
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

    return SyncableWorkoutsView(
      title: l10n.garminWorkouts,
      viewModelListenable: widget.viewModel,
      isLoadingListenable: widget.viewModel.loadWorkouts.isExecuting,
      isSyncingAllListenable: widget.viewModel.syncAll.isExecuting,
      onRefresh: () => widget.viewModel.loadWorkouts.execute(),
      onSyncAll: () => widget.viewModel.syncAll.execute(),
      emptyText: l10n.garminNoUnsyncedWorkouts,
      itemsBuilder: () => widget.viewModel.workouts.map((item) {
        final activity = item.activity;
        final distanceKm = activity.distanceMeters != null
            ? ' • ${(activity.distanceMeters! / 1000).toStringAsFixed(2)} km'
            : '';

        return SyncableWorkoutDisplayItem(
          title: activity.activityName,
          startTime: activity.startTime.toLocal(),
          durationText:
              '${formatWorkoutDuration(activity.duration.inSeconds)}$distanceKm',
          icon: _getActivityIcon(activity.activityTypeKey),
          isSynced: item.isSynced,
          isSyncing: item.isSyncing,
          errorMessage: item.errorMessage,
          onSync: () => widget.viewModel.syncWorkout.execute(item),
        );
      }).toList(),
    );
  }

  IconData _getActivityIcon(String typeKey) {
    final lower = typeKey.toLowerCase();
    if (lower.contains('run')) {
      return Icons.directions_run_rounded;
    }
    if (lower.contains('cycl') || lower.contains('bik')) {
      return Icons.directions_bike_rounded;
    }
    if (lower.contains('walk') || lower.contains('hik')) {
      return Icons.directions_walk_rounded;
    }
    return Icons.fitness_center_rounded;
  }
}
