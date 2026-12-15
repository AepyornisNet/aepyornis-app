import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';

/// Display model for a workout item in [SyncableWorkoutsView].
class SyncableWorkoutDisplayItem {
  const SyncableWorkoutDisplayItem({
    required this.title,
    required this.startTime,
    required this.durationText,
    required this.icon,
    required this.isSynced,
    required this.isSyncing,
    required this.onSync,
    this.sourceLabel,
    this.onMarkAsRead,
    this.hasRoute = false,
    this.errorMessage,
  });

  final String title;
  final DateTime startTime;
  final String durationText;
  final IconData icon;
  final String? sourceLabel;
  final bool hasRoute;
  final bool isSynced;
  final bool isSyncing;
  final String? errorMessage;
  final VoidCallback onSync;
  final VoidCallback? onMarkAsRead;
}

/// Shared workout sync list scaffold used by Health Connect and Garmin Connect.
class SyncableWorkoutsView extends StatelessWidget {
  SyncableWorkoutsView({
    super.key,
    required this.title,
    required this.viewModelListenable,
    required this.isLoadingListenable,
    required this.isSyncingAllListenable,
    required this.itemsBuilder,
    required this.onRefresh,
    required this.onSyncAll,
    required this.emptyText,
    this.appBarActions,
    this.header,
    this.onLoadMore,
    this.loadMoreLabel,
    this.emptyLoadMoreLabel,
    this.isLoadingMore = false,
  });

  final String title;
  final Listenable viewModelListenable;
  final ValueListenable<bool> isLoadingListenable;
  final ValueListenable<bool> isSyncingAllListenable;
  final List<SyncableWorkoutDisplayItem> Function() itemsBuilder;
  final VoidCallback onRefresh;
  final VoidCallback onSyncAll;
  final String emptyText;
  final List<Widget>? appBarActions;
  final Widget? header;
  final VoidCallback? onLoadMore;
  final String? loadMoreLabel;
  final String? emptyLoadMoreLabel;
  final bool isLoadingMore;

  final DateFormat _dateFormat = DateFormat.yMMMd().add_jm();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: appBarActions,
      ),
      floatingActionButton: ListenableBuilder(
        listenable: Listenable.merge([
          viewModelListenable,
          isSyncingAllListenable,
        ]),
        builder: (context, child) {
          final items = itemsBuilder();
          final hasUnsynced = items.any((w) => !w.isSynced);
          if (!hasUnsynced) {
            return const SizedBox.shrink();
          }

          final isSyncingAll = isSyncingAllListenable.value;

          return FloatingActionButton.extended(
            onPressed: isSyncingAll ? null : onSyncAll,
            icon: isSyncingAll
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.sync_rounded),
            label:
                Text(isSyncingAll ? l10n.syncingWorkout : l10n.syncAllWorkouts),
          );
        },
      ),
      body: Column(
        children: [
          if (header != null) header!,
          Expanded(
            child: ListenableBuilder(
              listenable: Listenable.merge([
                viewModelListenable,
                isLoadingListenable,
              ]),
              builder: (context, child) {
                final items = itemsBuilder();
                final isLoading = isLoadingListenable.value;
                if (isLoading && items.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                final hasLoadMore = onLoadMore != null && loadMoreLabel != null;

                return RefreshIndicator(
                  onRefresh: () async {
                    onRefresh();
                  },
                  child: items.isEmpty
                      ? _buildEmptyView(context, l10n)
                      : ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 16.0,
                            right: 16.0,
                            top: 16.0,
                            bottom: 88.0,
                          ),
                          itemCount: items.length + (hasLoadMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (hasLoadMore && index == items.length) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(
                                  child: OutlinedButton.icon(
                                    onPressed:
                                        isLoadingMore ? null : onLoadMore,
                                    icon: isLoadingMore
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Icon(Icons.history_rounded),
                                    label: Text(loadMoreLabel!),
                                  ),
                                ),
                              );
                            }
                            return _buildWorkoutCard(
                              context,
                              items[index],
                              l10n,
                              colorScheme,
                            );
                          },
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyView(BuildContext context, AppLocalizations l10n) {
    return ListView(
      children: [
        const SizedBox(height: 80),
        Center(
          child: Column(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                emptyText,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton.icon(
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l10n.refresh),
                  ),
                  if (onLoadMore != null && emptyLoadMoreLabel != null) ...[
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: isLoadingMore ? null : onLoadMore,
                      icon: isLoadingMore
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.history_rounded),
                      label: Text(emptyLoadMoreLabel!),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWorkoutCard(
    BuildContext context,
    SyncableWorkoutDisplayItem item,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.title,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item.hasRoute) ...[
                        const SizedBox(width: 6),
                        Icon(
                          Icons.route_rounded,
                          size: 18,
                          color: colorScheme.tertiary,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.sourceLabel != null
                        ? '${item.sourceLabel} • ${_dateFormat.format(item.startTime)}'
                        : _dateFormat.format(item.startTime),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.durationText,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _buildSyncAction(item, l10n, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildSyncAction(
    SyncableWorkoutDisplayItem item,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) {
    if (item.isSyncing) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      );
    }

    if (item.isSynced) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_rounded,
              size: 16,
              color: colorScheme.onSecondaryContainer,
            ),
            const SizedBox(width: 4),
            Text(
              l10n.workoutSynced,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSecondaryContainer,
              ),
            ),
          ],
        ),
      );
    }

    if (item.errorMessage != null) {
      return OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.error,
          side: BorderSide(color: colorScheme.error),
        ),
        onPressed: item.onSync,
        icon: const Icon(Icons.error_outline_rounded, size: 16),
        label: const Text('Retry'),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.onMarkAsRead != null)
          IconButton(
            onPressed: item.onMarkAsRead,
            icon: const Icon(Icons.done_rounded),
            tooltip: l10n.markAsRead,
          ),
        IconButton.filledTonal(
          onPressed: item.onSync,
          icon: const Icon(Icons.cloud_upload_rounded),
          tooltip: l10n.syncWorkout,
        ),
      ],
    );
  }
}
