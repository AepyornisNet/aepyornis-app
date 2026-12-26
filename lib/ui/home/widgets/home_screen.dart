import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/home/view_models/home_viewmodel.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_feed_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(
      initialScrollOffset: widget.viewModel.savedScrollOffset,
    );
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    widget.viewModel.savedScrollOffset = _scrollController.offset;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      widget.viewModel.loadMoreFeed();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: ListenableBuilder(
                listenable: widget.viewModel,
                builder: (context, _) {
                  final unreadCount = widget.viewModel.unreadNotificationsCount;
                  return Row(
                    children: [
                      SegmentedButton<String>(
                        segments: [
                          ButtonSegment<String>(
                            value: 'following',
                            label: Text(l10n?.following ?? 'Following'),
                            icon: const Icon(Icons.people_outline, size: 18),
                          ),
                          ButtonSegment<String>(
                            value: 'global',
                            label: Text(l10n?.global ?? 'Global'),
                            icon: const Icon(Icons.public, size: 18),
                          ),
                        ],
                        selected: {widget.viewModel.feedScope},
                        onSelectionChanged: (Set<String> newSelection) {
                          if (newSelection.isNotEmpty) {
                            widget.viewModel.setFeedScope(newSelection.first);
                          }
                        },
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.person_search_rounded),
                        tooltip: l10n?.searchUsers ?? 'Search users',
                        onPressed: () => context.push(Routes.userSearch),
                      ),
                      IconButton(
                        icon: Badge(
                          isLabelVisible: unreadCount > 0,
                          label: Text('$unreadCount'),
                          child: const Icon(Icons.notifications_outlined),
                        ),
                        tooltip: l10n?.notifications ?? 'Notifications',
                        onPressed: () async {
                          await context.push(Routes.notifications);
                          widget.viewModel.loadUnreadNotificationsCount();
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            ListenableBuilder(
              listenable: widget.viewModel,
              builder: (context, _) {
                final pendingCount =
                    widget.viewModel.unreadPendingWorkoutsCount;
                if (pendingCount == 0) {
                  return const SizedBox.shrink();
                }

                final hasHealth = widget.viewModel.hasPendingHealthWorkouts;
                final hasGarmin = widget.viewModel.hasPendingGarminWorkouts;
                final healthLabel =
                    Theme.of(context).platform == TargetPlatform.iOS
                        ? 'Apple Health'
                        : (l10n?.healthConnect ?? 'Health Connect');
                final garminLabel = l10n?.garminConnect ?? 'Garmin Connect';
                final sourceText = switch ((hasHealth, hasGarmin)) {
                  (true, true) => '$healthLabel & $garminLabel',
                  (true, false) => healthLabel,
                  (false, true) => garminLabel,
                  _ => '',
                };

                return Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8.0),
                  child: Card(
                    margin: EdgeInsets.zero,
                    color: colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10.0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.fitness_center_rounded,
                            color: colorScheme.onPrimaryContainer,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n?.newWorkoutsAvailable(pendingCount) ??
                                      '$pendingCount new workout(s) available',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: colorScheme.onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (sourceText.isNotEmpty)
                                  Text(
                                    sourceText,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              await context.push(Routes.syncWorkouts);
                              if (!mounted) return;
                              widget.viewModel.loadUnreadPendingWorkouts();
                              widget.viewModel.loadInitialFeed();
                            },
                            child: Text(l10n?.viewAndSync ?? 'Sync'),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close_rounded),
                            tooltip: l10n?.markAsRead ?? 'Mark as read',
                            color: colorScheme.onPrimaryContainer,
                            onPressed: () {
                              widget.viewModel.markAllPendingWorkoutsAsRead();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: widget.viewModel,
                builder: (context, _) {
                  final vm = widget.viewModel;

                  if (vm.isLoading && vm.workouts.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (vm.errorMessage != null && vm.workouts.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline,
                                size: 48, color: colorScheme.error),
                            const SizedBox(height: 12),
                            Text(
                              l10n?.failedToLoadFeed ?? 'Failed to load feed',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              vm.errorMessage!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            FilledButton.icon(
                              onPressed: vm.loadInitialFeed,
                              icon: const Icon(Icons.refresh),
                              label: Text(l10n?.tryAgain ?? 'Try Again'),
                            )
                          ],
                        ),
                      ),
                    );
                  }

                  if (vm.workouts.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: vm.loadInitialFeed,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.5,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.fitness_center_outlined,
                                      size: 64,
                                      color: colorScheme.onSurfaceVariant
                                          .withValues(alpha: 0.5)),
                                  const SizedBox(height: 16),
                                  Text(
                                    l10n?.noActivitiesFound ??
                                        'No activities found',
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    vm.feedScope == 'following'
                                        ? (l10n?.emptyFeedFollowing ??
                                            'Follow users to see their activities here.')
                                        : (l10n?.emptyFeedGlobal ??
                                            'No global activities yet.'),
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: vm.loadInitialFeed,
                    child: ListView.separated(
                      key: const PageStorageKey('home_feed_list'),
                      controller: _scrollController,
                      padding: const EdgeInsets.only(top: 4, bottom: 24),
                      itemCount:
                          vm.workouts.length + (vm.isLoadingMore ? 1 : 0),
                      separatorBuilder: (context, index) => Container(
                        height: 8,
                        color: colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                      ),
                      itemBuilder: (context, index) {
                        if (index == vm.workouts.length) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        final workout = vm.workouts[index];
                        return WorkoutFeedCard(
                          key: ValueKey(
                            'home_feed_card_${workout.publicUUID ?? workout.id ?? index}',
                          ),
                          workout: workout,
                          isOwnWorkout: vm.isOwnWorkout(workout),
                          resolveUrl: vm.resolveUrl,
                          headersForUrl: vm.headersForUrl,
                          replies: workout.id != null
                              ? (vm.workoutReplies[workout.id!] ?? const [])
                              : const [],
                          isLoadingReplies: workout.id != null &&
                              (vm.loadingReplies[workout.id!] ?? false),
                          isSubmittingReply: workout.id != null &&
                              (vm.replyingState[workout.id!] ?? false),
                          canEditReply: vm.canEditReply,
                          canDeleteReply: (reply) =>
                              vm.canDeleteReply(workout, reply),
                          onToggleLike: () => vm.toggleLike(workout),
                          onLoadReplies: () {
                            if (workout.id != null) vm.loadReplies(workout.id!);
                          },
                          onSubmitReply: (content) =>
                              vm.postReply(workout.id!, content),
                          onEditReply: (replyId, content) =>
                              vm.updateReply(workout.id!, replyId, content),
                          onDeleteReply: (replyId) =>
                              vm.deleteReply(workout.id!, replyId),
                          onTapAuthor: (handle) =>
                              context.push(Routes.userProfile(handle)),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
