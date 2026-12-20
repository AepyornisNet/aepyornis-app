import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/image_lightbox_screen.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/home/view_models/home_viewmodel.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_map.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_comments_widget.dart';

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
                        return _FeedPostItem(
                          workout: workout,
                          viewModel: vm,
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

class _FeedPostItem extends StatefulWidget {
  const _FeedPostItem({
    required this.workout,
    required this.viewModel,
  });

  final Workout workout;
  final HomeViewModel viewModel;

  @override
  State<_FeedPostItem> createState() => _FeedPostItemState();
}

class _FeedPostItemState extends State<_FeedPostItem> {
  bool _commentsExpanded = false;
  int _mediaIndex = 0;

  void _toggleComments() {
    setState(() {
      _commentsExpanded = !_commentsExpanded;
    });

    if (_commentsExpanded && widget.workout.id != null) {
      widget.viewModel.loadReplies(widget.workout.id!);
    }
  }

  String _formatAuthorName(Workout workout, BuildContext context) {
    final user = workout.user;
    if (user != null) {
      final name = user.name.trim();
      if (name.isNotEmpty) return name;
      final handle = user.handle.trim();
      if (handle.isNotEmpty) return handle;
      final username = user.username.trim();
      if (username.isNotEmpty) return username;
    }
    return AppLocalizations.of(context)?.athlete ?? 'Athlete';
  }

  String? _getAuthorHandle(Workout workout) {
    final handle = workout.user?.handle.trim();
    if (handle != null && handle.isNotEmpty) return handle;
    final username = workout.user?.username.trim();
    if (username != null && username.isNotEmpty) return username;
    return null;
  }

  String? _getUserAvatarUrl(Workout workout) {
    return widget.viewModel.resolveUrl(workout.user?.iconUrl);
  }

  bool _hasMapData(Workout workout) {
    final points = workout.data?.details?.points;
    if (points != null && points.isNotEmpty) {
      return points.any((p) => p.lat != 0.0 || p.lng != 0.0);
    }
    return workout.data?.center != null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final workout = widget.workout;
    final avatarUrl = _getUserAvatarUrl(workout);
    final authorName = _formatAuthorName(workout, context);
    final authorHandle = _getAuthorHandle(workout);
    final l10n = AppLocalizations.of(context);
    final isOwn = widget.viewModel.isOwnWorkout(workout);
    final isRemote = workout.isRemote || (workout.user?.isExternal ?? false);

    final routeImage = workout.routeImageAttachment;
    final photos = workout.photoAttachments;
    final routeImageUrl = widget.viewModel.resolveUrl(routeImage?.url);

    final imageSlides = <LightboxImageItem>[
      if (routeImageUrl != null)
        LightboxImageItem(
          id: routeImage?.id,
          url: routeImageUrl,
          headers: widget.viewModel.headersForUrl(routeImageUrl),
          title: routeImage?.filename,
        ),
      for (final p in photos)
        if (widget.viewModel.resolveUrl(p.url) != null)
          LightboxImageItem(
            id: p.id,
            url: widget.viewModel.resolveUrl(p.url)!,
            headers: widget.viewModel.headersForUrl(
              widget.viewModel.resolveUrl(p.url),
            ),
            title: p.filename,
          ),
    ];

    final showMapSlide = routeImageUrl == null && _hasMapData(workout);
    final totalSlides = imageSlides.length + (showMapSlide ? 1 : 0);

    return InkWell(
      onTap: workout.id != null
          ? () => context.push(Routes.workoutWithId(workout.id!))
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User header
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: authorHandle != null
                      ? () => context.push(Routes.userProfile(authorHandle))
                      : null,
                  child: UserAvatar(
                    displayName: authorName,
                    imageUrl: avatarUrl,
                    headers: widget.viewModel.headersForUrl(avatarUrl),
                    radius: 20,
                    isExternal: isRemote,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: authorHandle != null
                        ? () => context.push(Routes.userProfile(authorHandle))
                        : null,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authorName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (isRemote && authorHandle != null)
                          Text(
                            authorHandle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.primary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        else if (workout.addressString != null &&
                            workout.addressString!.isNotEmpty)
                          Text(
                            workout.addressString!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat.yMMMd().format(workout.date.toLocal()),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color:
                            colorScheme.primaryContainer.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(workout.type.icon,
                              size: 14, color: colorScheme.primary),
                          const SizedBox(width: 4),
                          Text(
                            workout.type.value.replaceAll('-', ' '),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Title
            Text(
              workout.name,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: -0.3,
              ),
            ),

            const SizedBox(height: 12),

            // Key Stats Row
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                if (workout.totalDistance > 0)
                  _StatBadge(
                    icon: Icons.straighten,
                    value:
                        '${(workout.totalDistance / 1000).toStringAsFixed(2)} km',
                  ),
                if (workout.totalDuration > 0)
                  _StatBadge(
                    icon: Icons.timer_outlined,
                    value: formatWorkoutDuration(workout.totalDuration),
                  ),
                if (workout.totalUp > 0)
                  _StatBadge(
                    icon: Icons.landscape,
                    value: '${workout.totalUp.toStringAsFixed(0)} m',
                  ),
                if (workout.totalWeight > 0)
                  _StatBadge(
                    icon: Icons.fitness_center,
                    value: '${workout.totalWeight.toStringAsFixed(1)} kg',
                  ),
                if (workout.totalRepetitions > 0)
                  _StatBadge(
                    icon: Icons.repeat,
                    value: '${workout.totalRepetitions}',
                  ),
              ],
            ),

            // Preview Image / Map & Photo Carousel
            if (totalSlides > 0) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      PageView.builder(
                        itemCount: totalSlides,
                        onPageChanged: (idx) =>
                            setState(() => _mediaIndex = idx),
                        itemBuilder: (context, idx) {
                          if (showMapSlide && idx == 0) {
                            return IgnorePointer(
                              child: WorkoutDetailMap(
                                workout: workout,
                                mapPadding: const EdgeInsets.all(20),
                                interactive: false,
                              ),
                            );
                          }
                          final imgIndex = showMapSlide ? idx - 1 : idx;
                          final item = imageSlides[imgIndex];
                          return GestureDetector(
                            onTap: () => ImageLightboxScreen.open(
                              context,
                              images: imageSlides,
                              initialIndex: imgIndex,
                            ),
                            child: Image.network(
                              item.url,
                              headers: item.headers,
                              width: double.infinity,
                              height: 220,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  height: 220,
                                  color: colorScheme.surfaceContainerHighest,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                );
                              },
                              errorBuilder: (_, __, ___) => Container(
                                height: 220,
                                color: colorScheme.surfaceContainerHighest,
                                child: Center(
                                  child: Icon(
                                    Icons.broken_image_outlined,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (totalSlides > 1)
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${_mediaIndex + 1}/$totalSlides',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 10),

            // Social Action Footer
            Row(
              children: [
                Text(
                  l10n?.likesAndComments(
                          workout.likesCount, workout.repliesCount) ??
                      '${workout.likesCount} likes • ${workout.repliesCount} comments',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                if (!isOwn)
                  IconButton(
                    icon: Icon(
                      workout.likedByMe
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: workout.likedByMe ? Colors.red : null,
                    ),
                    onPressed: () => widget.viewModel.toggleLike(workout),
                    tooltip: l10n?.like ?? 'Like',
                  ),
                IconButton(
                  icon: Icon(
                    _commentsExpanded
                        ? Icons.chat_bubble
                        : Icons.chat_bubble_outline,
                    color: _commentsExpanded ? colorScheme.primary : null,
                  ),
                  onPressed: _toggleComments,
                  tooltip: l10n?.comments ?? 'Comments',
                ),
              ],
            ),

            // Expanded Comments Drawer
            if (_commentsExpanded && workout.id != null) ...[
              const SizedBox(height: 8),
              WorkoutCommentsWidget(
                replies: widget.viewModel.workoutReplies[workout.id!] ?? [],
                isLoading:
                    widget.viewModel.loadingReplies[workout.id!] ?? false,
                isSubmitting:
                    widget.viewModel.replyingState[workout.id!] ?? false,
                resolveUrl: widget.viewModel.resolveUrl,
                headersForUrl: widget.viewModel.headersForUrl,
                canEditReply: widget.viewModel.canEditReply,
                canDeleteReply: (reply) =>
                    widget.viewModel.canDeleteReply(workout, reply),
                onSubmit: (content) =>
                    widget.viewModel.postReply(workout.id!, content),
                onEditReply: (replyId, content) =>
                    widget.viewModel.updateReply(workout.id!, replyId, content),
                onDeleteReply: (replyId) =>
                    widget.viewModel.deleteReply(workout.id!, replyId),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  const _StatBadge({
    required this.icon,
    required this.value,
  });

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
