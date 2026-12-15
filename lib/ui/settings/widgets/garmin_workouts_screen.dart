import 'package:intl/intl.dart';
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
  static final DateFormat _shortDateFormat = DateFormat.MMMd();

  static const List<(String?, String)> _activityTypeOptions = [
    (null, 'All types'),
    ('running', 'Running'),
    ('cycling', 'Cycling'),
    ('walking', 'Walking'),
    ('hiking', 'Hiking'),
    ('swimming', 'Swimming'),
    ('strength_training', 'Strength'),
  ];

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController =
        TextEditingController(text: widget.viewModel.searchQuery);
    widget.viewModel.loadWorkouts.run();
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
    _searchController.dispose();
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

  Future<void> _showActivityTypeSheet(AppLocalizations l10n) async {
    final selected = await showModalBottomSheet<String?>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final option in _activityTypeOptions)
                ListTile(
                  leading: Icon(
                    option.$1 == null
                        ? Icons.list_rounded
                        : _getActivityIcon(option.$1!),
                  ),
                  title: Text(
                    option.$1 == null ? l10n.garminFilterAllTypes : option.$2,
                  ),
                  trailing: widget.viewModel.selectedActivityType == option.$1
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.of(context).pop(option.$1),
                ),
            ],
          ),
        );
      },
    );

    if (!mounted) return;
    if (selected != widget.viewModel.selectedActivityType) {
      widget.viewModel.setActivityType(selected);
    }
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final initialRange =
        widget.viewModel.startDate != null && widget.viewModel.endDate != null
            ? DateTimeRange(
                start: widget.viewModel.startDate!,
                end: widget.viewModel.endDate!,
              )
            : null;

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2005),
      lastDate: now,
      initialDateRange: initialRange,
    );

    if (!mounted || picked == null) return;
    widget.viewModel.setDateRange(picked.start, picked.end);
  }

  String _activityTypeLabel(AppLocalizations l10n, String? typeKey) {
    if (typeKey == null) return l10n.garminFilterActivityType;
    for (final option in _activityTypeOptions) {
      if (option.$1 == typeKey) return option.$2;
    }
    return typeKey;
  }

  String _dateRangeLabel(AppLocalizations l10n) {
    final start = widget.viewModel.startDate;
    final end = widget.viewModel.endDate;
    if (start == null || end == null) {
      return l10n.garminFilterDateRange;
    }
    return '${_shortDateFormat.format(start)} – ${_shortDateFormat.format(end)}';
  }

  Widget _buildFilterHeader(AppLocalizations l10n) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final colorScheme = Theme.of(context).colorScheme;
        final hasDateRange = vm.startDate != null && vm.endDate != null;

        return Material(
          color: colorScheme.surface,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l10n.garminSearchWorkouts,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              vm.setSearchQuery('');
                              setState(() {});
                            },
                          )
                        : null,
                    isDense: true,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                  onSubmitted: vm.setSearchQuery,
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        avatar: Icon(
                          vm.selectedActivityType == null
                              ? Icons.filter_list_rounded
                              : _getActivityIcon(vm.selectedActivityType!),
                          size: 18,
                        ),
                        label: Text(
                          _activityTypeLabel(l10n, vm.selectedActivityType),
                        ),
                        selected: vm.selectedActivityType != null,
                        onSelected: (_) => _showActivityTypeSheet(l10n),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        avatar: const Icon(Icons.date_range_rounded, size: 18),
                        label: Text(_dateRangeLabel(l10n)),
                        selected: hasDateRange,
                        onSelected: (_) => _pickDateRange(),
                        onDeleted: hasDateRange
                            ? () => vm.setDateRange(null, null)
                            : null,
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.garminFilterShowSynced),
                        selected: vm.showSynced,
                        onSelected: vm.setShowSynced,
                      ),
                      if (vm.hasActiveFilters) ...[
                        const SizedBox(width: 8),
                        ActionChip(
                          avatar: const Icon(Icons.clear_all_rounded, size: 18),
                          label: Text(l10n.garminClearFilters),
                          onPressed: () {
                            _searchController.clear();
                            vm.clearFilters();
                            setState(() {});
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.viewModel,
        widget.viewModel.loadMore.isRunning,
      ]),
      builder: (context, _) {
        final isLoadingMore = widget.viewModel.loadMore.isRunning.value;

        return SyncableWorkoutsView(
          title: l10n.garminWorkouts,
          viewModelListenable: widget.viewModel,
          isLoadingListenable: widget.viewModel.loadWorkouts.isRunning,
          isSyncingAllListenable: widget.viewModel.syncAll.isRunning,
          onRefresh: () => widget.viewModel.loadWorkouts.run(),
          onSyncAll: () => widget.viewModel.syncAll.run(),
          emptyText: l10n.garminNoUnsyncedWorkouts,
          header: _buildFilterHeader(l10n),
          onLoadMore: widget.viewModel.hasMore
              ? () => widget.viewModel.loadMore.run()
              : null,
          loadMoreLabel: l10n.garminLoadMoreWorkouts,
          emptyLoadMoreLabel: l10n.garminLoadMoreShort,
          isLoadingMore: isLoadingMore,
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
              onSync: () => widget.viewModel.syncWorkout.run(item),
            );
          }).toList(),
        );
      },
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
    if (lower.contains('swim')) {
      return Icons.pool_rounded;
    }
    return Icons.fitness_center_rounded;
  }
}
