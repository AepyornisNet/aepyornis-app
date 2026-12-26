import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/workout/detail/view_models/workout_detail_viewmodel.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_climbs_widget.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_chart.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_data.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_map.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_map_fullscreen_screen.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_photos_widget.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_planned_widget.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_records_widget.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_route_segments_widget.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_zone_distribution_widget.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_comments_widget.dart';

extension WorkoutGeoInfo on Workout {
  bool get hasGeoInfo {
    final points = data?.details?.points;
    if (points != null && points.any((p) => p.lat != 0.0 || p.lng != 0.0)) {
      return true;
    }
    if (data?.center != null &&
        (data!.center!.lat != 0.0 || data!.center!.lng != 0.0)) {
      return true;
    }
    return false;
  }
}

class WorkoutDetailScreen extends StatefulWidget {
  const WorkoutDetailScreen({super.key, required this.viewModel});

  final WorkoutDetailViewModel viewModel;

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  Future<void> _openRemoteUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _openFullScreenMap(
    Workout workout, {
    (int, int)? highlightRange,
    String? highlightLabel,
  }) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (context) => WorkoutMapFullscreenScreen(
          workout: workout,
          initialHighlightRange: highlightRange,
          initialHighlightLabel: highlightLabel,
        ),
      ),
    );
  }

  Future<void> _showLikesSheet() async {
    final l10n = AppLocalizations.of(context);
    widget.viewModel.loadLikes();
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            final likes = widget.viewModel.likes;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n?.likedBy ?? 'Liked by',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.viewModel.isLoadingLikes)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (likes.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(l10n?.noActivitiesFound ?? 'None yet'),
                      )
                    else
                      Flexible(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: likes.length,
                          itemBuilder: (context, index) {
                            final like = likes[index];
                            final name = like.user?.name.isNotEmpty == true
                                ? like.user!.name
                                : (like.actorName ??
                                    like.user?.username ??
                                    'User');
                            final handle = like.user?.handle.isNotEmpty == true
                                ? like.user!.handle
                                : (like.user?.username ?? '');
                            final avatarUrl = widget.viewModel.resolveUrl(
                              like.avatarUrl ?? like.user?.iconUrl,
                            );
                            return ListTile(
                              leading: UserAvatar(
                                displayName: name,
                                imageUrl: avatarUrl,
                                headers:
                                    widget.viewModel.headersForUrl(avatarUrl),
                                isExternal: like.user?.isExternal ?? false,
                              ),
                              title: Text(name),
                              subtitle: handle.isNotEmpty ? Text(handle) : null,
                              onTap: handle.isNotEmpty
                                  ? () {
                                      Navigator.of(context).pop();
                                      context.push(Routes.userProfile(handle));
                                    }
                                  : null,
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = widget.viewModel;

    return ListenableBuilder(
      listenable: Listenable.merge([vm, vm.loadWorkout]),
      builder: (context, _) {
        final workout = vm.workout;
        final isOwner = vm.isCurrentOwner;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n?.workoutDetail ?? 'Workout Detail'),
            elevation: 0,
            actions: [
              if (workout != null &&
                  workout.isRemote &&
                  workout.remoteUrl != null &&
                  workout.remoteUrl!.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.open_in_new_rounded),
                  tooltip: l10n?.openOnRemoteServer ?? 'Open on remote server',
                  onPressed: () => _openRemoteUrl(workout.remoteUrl!),
                ),
              if (workout != null && isOwner && !workout.isRemote) ...[
                if (workout.locked)
                  IconButton(
                    icon: const Icon(Icons.lock_rounded, size: 20),
                    tooltip: 'Locked',
                    onPressed: () => _toggleLock(context),
                  ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert),
                  onSelected: (value) => _handleAction(context, value, workout),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit_rounded, size: 20),
                          SizedBox(width: 12),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    if (workout.hasFile)
                      const PopupMenuItem(
                        value: 'refresh',
                        child: Row(
                          children: [
                            Icon(Icons.refresh_rounded, size: 20),
                            SizedBox(width: 12),
                            Text('Refresh'),
                          ],
                        ),
                      ),
                    if (vm.canRepublish)
                      PopupMenuItem(
                        value: 'republish',
                        child: Row(
                          children: [
                            const Icon(Icons.public_rounded, size: 20),
                            const SizedBox(width: 12),
                            Text(
                              l10n?.republishToActivityPub ??
                                  'Republish to ActivityPub',
                            ),
                          ],
                        ),
                      ),
                    PopupMenuItem(
                      value: 'toggleLock',
                      child: Row(
                        children: [
                          Icon(
                            workout.locked
                                ? Icons.lock_open_rounded
                                : Icons.lock_rounded,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(workout.locked ? 'Unlock' : 'Lock'),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline_rounded,
                              size: 20, color: Colors.red),
                          SizedBox(width: 12),
                          Text('Delete', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
          body: workout == null
              ? const Center(child: CircularProgressIndicator())
              : _buildTabbedBody(context, workout, l10n),
        );
      },
    );
  }

  Widget _buildTabbedBody(
    BuildContext context,
    Workout workout,
    AppLocalizations? l10n,
  ) {
    final vm = widget.viewModel;
    final details = workout.data?.details;
    final hasPoints = details != null && details.points.isNotEmpty;
    final hasPlanned = workout.hasPlannedWorkout;
    final photos = workout.photoAttachments;
    final showPhotosTab =
        photos.isNotEmpty || (vm.isCurrentOwner && !workout.isRemote);
    final showMap = workout.hasGeoInfo;

    Tab buildIconTab(IconData icon, String label) => Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(label),
            ],
          ),
        );

    final tabs = <Tab>[
      buildIconTab(Icons.info_outline_rounded, l10n?.tabOverview ?? 'Overview'),
      if (hasPoints)
        buildIconTab(Icons.show_chart_rounded, l10n?.tabAnalysis ?? 'Analysis'),
      if (hasPlanned)
        buildIconTab(
          Icons.track_changes_rounded,
          l10n?.tabPlanned ?? 'Planned',
        ),
      if (showPhotosTab)
        buildIconTab(
          Icons.photo_library_outlined,
          photos.isNotEmpty
              ? '${l10n?.tabPhotos ?? 'Photos'} (${photos.length})'
              : (l10n?.tabPhotos ?? 'Photos'),
        ),
      buildIconTab(
        Icons.chat_bubble_outline_rounded,
        workout.repliesCount > 0
            ? '${l10n?.tabComments ?? 'Comments'} (${workout.repliesCount})'
            : (l10n?.tabComments ?? 'Comments'),
      ),
    ];

    final tabViews = <Widget>[
      _buildOverviewTab(context, workout, hasPoints),
      if (hasPoints) _buildAnalysisTab(workout),
      if (hasPlanned)
        WorkoutPlannedWidget(
          plannedWorkout: workout.plannedWorkout!,
          workoutType: workout.type.value,
          onSelectStep: showMap
              ? (range, label) => _openFullScreenMap(
                    workout,
                    highlightRange: range,
                    highlightLabel: label,
                  )
              : null,
        ),
      if (showPhotosTab)
        SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 32),
          child: WorkoutPhotosWidget(
            photos: photos,
            canEdit: vm.isCurrentOwner && !workout.isRemote,
            isUploading: vm.isUploadingPhotos,
            deletingIds: vm.deletingAttachmentIds,
            resolveUrl: vm.resolveUrl,
            headersForUrl: vm.headersForUrl,
            onUploadPhotos: (files) async {
              final res = await vm.uploadPhotos(files);
              if (res.isError() && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('${res.exceptionOrNull() ?? "Upload failed"}'),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              }
            },
            onDeletePhoto: vm.deletePhoto,
          ),
        ),
      _buildCommentsTab(context, workout),
    ];

    return DefaultTabController(
      key: ValueKey('workout_detail_tabs_${workout.id}_${tabs.length}'),
      length: tabs.length,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          if (showMap)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 240,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    GestureDetector(
                      onTap: () => _openFullScreenMap(workout),
                      child: WorkoutDetailMap(
                        workout: workout,
                        mapPadding: const EdgeInsets.all(24),
                        interactive: false,
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 12,
                      child: FloatingActionButton.small(
                        heroTag: 'expand_workout_map_${workout.id}',
                        onPressed: () => _openFullScreenMap(workout),
                        child: const Icon(Icons.fullscreen_rounded),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                _WorkoutHeader(
                  workout: workout,
                  viewModel: vm,
                  onShowLikes: _showLikesSheet,
                ),
              ],
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverTabBarDelegate(
              TabBar(
                isScrollable: true,
                tabs: tabs,
              ),
            ),
          ),
        ],
        body: TabBarView(children: tabViews),
      ),
    );
  }

  Widget _buildOverviewTab(
    BuildContext context,
    Workout workout,
    bool hasPoints,
  ) {
    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 32),
      children: [
        WorkoutDetailData(workout),
        if (hasPoints) WorkoutRouteSegmentsWidget(workout: workout),
      ],
    );
  }

  Widget _buildAnalysisTab(Workout workout) {
    final details = workout.data!.details!;
    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 32),
      children: [
        WorkoutDetailChart(
          workoutDetails: details,
          workoutType: workout.type.value,
          plannedWorkout: workout.plannedWorkout,
        ),
        WorkoutZoneDistributionWidget(
          workoutDetails: details,
          maxHeartRate: workout.maxHeartRate,
          maxPower: workout.maxPower,
        ),
        WorkoutClimbsWidget(
          workout: workout,
          workoutDetails: details,
          onSelectClimb: workout.hasGeoInfo
              ? (range, label) => _openFullScreenMap(
                    workout,
                    highlightRange: range,
                    highlightLabel: label,
                  )
              : null,
        ),
        WorkoutRecordsWidget(
          workout: workout,
          workoutDetails: details,
        ),
      ],
    );
  }

  Widget _buildCommentsTab(BuildContext context, Workout workout) {
    final vm = widget.viewModel;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        WorkoutCommentsWidget(
          replies: vm.replies,
          isLoading: vm.isLoadingReplies,
          isSubmitting: vm.isSubmittingReply,
          resolveUrl: vm.resolveUrl,
          headersForUrl: vm.headersForUrl,
          canEditReply: vm.canEditReply,
          canDeleteReply: vm.canDeleteReply,
          onSubmit: vm.createReply,
          onEditReply: vm.updateReply,
          onDeleteReply: vm.deleteReply,
        ),
      ],
    );
  }

  Future<void> _toggleLock(BuildContext context) async {
    final result = await widget.viewModel.toggleLock();
    if (result.isSuccess() && context.mounted) {
      final isLocked = result.getOrThrow().locked;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isLocked ? 'Workout locked' : 'Workout unlocked'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _handleAction(
      BuildContext context, String action, Workout workout) async {
    final l10n = AppLocalizations.of(context);
    switch (action) {
      case 'edit':
        if (workout.id != null) {
          context.push(Routes.workoutEdit(workout.id!));
        }
        break;
      case 'toggleLock':
        await _toggleLock(context);
        break;
      case 'republish':
        final res = await widget.viewModel.republishToActivityPub();
        if (res.isSuccess() && context.mounted) {
          final msg = res.getOrNull();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                (msg != null && msg.isNotEmpty)
                    ? msg
                    : (l10n?.workoutRepublished ??
                        'Workout republished to ActivityPub'),
              ),
            ),
          );
        } else if (res.isError() && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${res.exceptionOrNull()}'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
        break;
      case 'refresh':
        final res = await widget.viewModel.refreshWorkout();
        if (res.isSuccess() && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Workout refreshed')),
          );
        } else if (res.isError() && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Failed to refresh: ${res.exceptionOrNull()}')),
          );
        }
        break;
      case 'delete':
        await _confirmAndDelete(context, workout);
        break;
    }
  }

  Future<void> _confirmAndDelete(BuildContext context, Workout workout) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Workout'),
        content: Text(
          'Are you sure you want to delete "${workout.name}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final res = await widget.viewModel.deleteWorkout();
      if (res.isSuccess() && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Workout deleted')),
        );
        context.go(Routes.workouts);
      } else if (res.isError() && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete: ${res.exceptionOrNull()}'),
          ),
        );
      }
    }
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: overlapsContent ? 1 : 0,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) =>
      _tabBar != oldDelegate._tabBar;
}

class _WorkoutHeader extends StatelessWidget {
  const _WorkoutHeader({
    required this.workout,
    required this.viewModel,
    required this.onShowLikes,
  });

  final Workout workout;
  final WorkoutDetailViewModel viewModel;
  final VoidCallback onShowLikes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final dateStr = DateFormat.yMMMMd().format(workout.date.toLocal());
    final timeStr = DateFormat.jm().format(workout.date.toLocal());
    final user = workout.user;
    final authorName = (user?.name.trim().isNotEmpty == true)
        ? user!.name.trim()
        : (user?.username ?? '');
    final handle = (user?.handle.trim().isNotEmpty == true)
        ? user!.handle.trim()
        : (user?.username ?? '');
    final avatarUrl = viewModel.resolveUrl(user?.iconUrl);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (authorName.isNotEmpty) ...[
            InkWell(
              onTap: handle.isNotEmpty
                  ? () => context.push(Routes.userProfile(handle))
                  : null,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    UserAvatar(
                      displayName: authorName,
                      imageUrl: avatarUrl,
                      headers: viewModel.headersForUrl(avatarUrl),
                      radius: 16,
                      isExternal:
                          workout.isRemote || (user?.isExternal ?? false),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            authorName,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (handle.isNotEmpty)
                            Text(
                              handle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                    if (workout.isRemote)
                      Chip(
                        avatar: const Icon(Icons.public, size: 14),
                        label: Text(l10n?.remoteContentBadge ?? 'Remote'),
                        visualDensity: VisualDensity.compact,
                      )
                    else if (workout.activityPubPublished)
                      const Padding(
                        padding: EdgeInsets.only(left: 6),
                        child: Icon(Icons.public, size: 16),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  workout.type.icon,
                  size: 24,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.name,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$dateStr • $timeStr',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              if (!viewModel.isCurrentOwner)
                IconButton(
                  icon: Icon(
                    workout.likedByMe ? Icons.favorite : Icons.favorite_border,
                    color: workout.likedByMe ? Colors.red : null,
                  ),
                  onPressed:
                      viewModel.isTogglingLike ? null : viewModel.toggleLike,
                  tooltip: l10n?.like ?? 'Like',
                ),
              InkWell(
                onTap: workout.likesCount > 0 ? onShowLikes : null,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Text(
                    l10n?.likesAndComments(
                            workout.likesCount, workout.repliesCount) ??
                        '${workout.likesCount} likes • ${workout.repliesCount} comments',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
