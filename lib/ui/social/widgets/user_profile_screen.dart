import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';
import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/core/utils/workout_type_l10n.dart';
import 'package:aepyornis_app/ui/social/view_models/user_profile_viewmodel.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_feed_card.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key, required this.viewModel});

  final UserProfileViewModel viewModel;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
  }

  Future<void> _onToggleFollow() async {
    final err = await widget.viewModel.toggleFollow();
    if (err != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _onModerationAction(String blockType) async {
    final err = await widget.viewModel.toggleBlockType(blockType);
    if (err != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _openRemoteUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _copyText(String text, AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.copiedToClipboard)),
      );
    }
  }

  String? _formatMemberSince(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final parsed = DateTime.tryParse(raw.trim());
    if (parsed == null) return null;
    return DateFormat.yMMMd().format(parsed.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final profile = vm.profile;
        final showStatsTab = profile?.isExternal != true;
        final tabCount = showStatsTab ? 5 : 4;
        final followersTabIndex = showStatsTab ? 3 : 2;
        final followingTabIndex = showStatsTab ? 4 : 3;
        final remoteHref = (profile?.remoteUrl?.isNotEmpty == true)
            ? profile!.remoteUrl!
            : (profile?.actorUrl.isNotEmpty == true ? profile!.actorUrl : null);

        return Scaffold(
          appBar: AppBar(
            title: Text(profile?.displayName ?? vm.handle),
            actions: [
              if (profile != null && profile.isExternal && remoteHref != null)
                IconButton(
                  icon: const Icon(Icons.open_in_new_rounded),
                  tooltip: l10n.openOnRemoteServer,
                  onPressed: () => _openRemoteUrl(remoteHref),
                ),
              if (profile != null && !profile.isOwn)
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'mute') _onModerationAction('mute');
                    if (value == 'block') _onModerationAction('block');
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'mute',
                      child: Text(
                        profile.isMuted ? l10n.unmuteUser : l10n.muteUser,
                      ),
                    ),
                    PopupMenuItem(
                      value: 'block',
                      child: Text(
                        profile.isBlocked ? l10n.unblockUser : l10n.blockUser,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          body: vm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : profile == null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          vm.errorMessage ?? l10n.noUsersFound,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : DefaultTabController(
                      key: ValueKey('user_profile_tabs_$tabCount'),
                      length: tabCount,
                      child: Builder(
                        builder: (tabContext) => NestedScrollView(
                          headerSliverBuilder: (context, _) => [
                            SliverToBoxAdapter(
                              child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 16, 16, 8),
                                child: _buildHeaderCard(
                                  tabContext,
                                  l10n,
                                  colorScheme,
                                  profile,
                                  remoteHref,
                                  followersTabIndex: followersTabIndex,
                                  followingTabIndex: followingTabIndex,
                                ),
                              ),
                            ),
                            SliverPersistentHeader(
                              pinned: true,
                              delegate: _TabBarHeaderDelegate(
                                TabBar(
                                  isScrollable: true,
                                  tabAlignment: TabAlignment.start,
                                  onTap: (index) {
                                    if (index == followersTabIndex) {
                                      vm.ensureFollowersLoaded();
                                    } else if (index == followingTabIndex) {
                                      vm.ensureFollowingLoaded();
                                    }
                                  },
                                  tabs: [
                                    Tab(text: l10n.workoutsTab),
                                    Tab(text: l10n.routeSegments),
                                    if (showStatsTab)
                                      Tab(text: l10n.statistics),
                                    Tab(text: l10n.tabFollowers),
                                    Tab(text: l10n.followingCountLabel),
                                  ],
                                ),
                                colorScheme.surface,
                              ),
                            ),
                          ],
                          body: TabBarView(
                            children: [
                              _buildWorkoutsTab(context, l10n, colorScheme, vm),
                              _buildSegmentsTab(context, l10n, colorScheme, vm),
                              if (showStatsTab)
                                _buildStatsTab(context, l10n, colorScheme, vm),
                              _buildSocialListTab(
                                context: context,
                                colorScheme: colorScheme,
                                vm: vm,
                                users: vm.followers,
                                isLoading: vm.isLoadingFollowers,
                                isLoadingMore: vm.isLoadingMoreFollowers,
                                emptyText: l10n.noFollowersYet,
                                onEnsureLoaded: vm.ensureFollowersLoaded,
                                onLoadMore: vm.loadMoreFollowers,
                                l10n: l10n,
                              ),
                              _buildSocialListTab(
                                context: context,
                                colorScheme: colorScheme,
                                vm: vm,
                                users: vm.following,
                                isLoading: vm.isLoadingFollowing,
                                isLoadingMore: vm.isLoadingMoreFollowing,
                                emptyText: l10n.notFollowingAnyone,
                                onEnsureLoaded: vm.ensureFollowingLoaded,
                                onLoadMore: vm.loadMoreFollowing,
                                l10n: l10n,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
        );
      },
    );
  }

  Widget _buildWorkoutsTab(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    UserProfileViewModel vm,
  ) {
    if (vm.isLoadingWorkouts) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.workouts.isEmpty) {
      return RefreshIndicator(
        onRefresh: vm.load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 32),
            Center(
              child: Text(
                l10n.noProfileWorkoutsFound,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >=
            notification.metrics.maxScrollExtent - 300) {
          vm.loadMoreWorkouts();
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: vm.load,
        child: ListView.separated(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          itemCount: vm.workouts.length + (vm.isLoadingMoreWorkouts ? 1 : 0),
          separatorBuilder: (_, __) => Container(
            height: 8,
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          ),
          itemBuilder: (context, index) {
            if (index == vm.workouts.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final workout = vm.workouts[index];
            return WorkoutFeedCard(
              key: ValueKey(
                'profile_feed_card_${workout.publicUUID ?? workout.id ?? index}',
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
              canDeleteReply: (reply) => vm.canDeleteReply(workout, reply),
              onToggleLike: () => vm.toggleLike(workout),
              onLoadReplies: () {
                if (workout.id != null) vm.loadReplies(workout.id!);
              },
              onSubmitReply: (content) => vm.postReply(workout.id!, content),
              onEditReply: (replyId, content) =>
                  vm.updateReply(workout.id!, replyId, content),
              onDeleteReply: (replyId) => vm.deleteReply(workout.id!, replyId),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSegmentsTab(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    UserProfileViewModel vm,
  ) {
    if (vm.isLoadingSegments) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.routeSegments.isEmpty) {
      return RefreshIndicator(
        onRefresh: vm.load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 32),
            Center(
              child: Text(
                l10n.noRouteSegmentsFound,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >=
            notification.metrics.maxScrollExtent - 300) {
          vm.loadMoreSegments();
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: vm.load,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount:
              vm.routeSegments.length + (vm.isLoadingMoreSegments ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == vm.routeSegments.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final seg = vm.routeSegments[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.route_rounded),
                title: Text(seg.name),
                subtitle: Text(
                  '${(seg.totalDistance / 1000).toStringAsFixed(2)} km • +${seg.totalUp.toStringAsFixed(0)} m',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push(Routes.routeSegmentDetail(seg.id)),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSocialListTab({
    required BuildContext context,
    required ColorScheme colorScheme,
    required UserProfileViewModel vm,
    required List<UserSummary> users,
    required bool isLoading,
    required bool isLoadingMore,
    required String emptyText,
    required Future<void> Function() onEnsureLoaded,
    required Future<void> Function() onLoadMore,
    required AppLocalizations l10n,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onEnsureLoaded();
    });

    if (isLoading && users.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (users.isEmpty) {
      return RefreshIndicator(
        onRefresh: vm.load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 32),
            Center(
              child: Text(
                emptyText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >=
            notification.metrics.maxScrollExtent - 300) {
          onLoadMore();
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: vm.load,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: users.length + (isLoadingMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == users.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final user = users[index];
            final avatarUrl = vm.resolveUrl(user.iconUrl);
            final displayName =
                user.name.trim().isNotEmpty ? user.name.trim() : user.username;
            final targetHandle =
                user.handle.isNotEmpty ? user.handle : user.username;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: UserAvatar(
                  displayName: displayName,
                  imageUrl: avatarUrl,
                  headers: vm.headersForUrl(avatarUrl),
                  isExternal: user.isExternal,
                ),
                title: Row(
                  children: [
                    Flexible(
                      child: Text(
                        displayName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (user.isExternal) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          l10n.remoteProfileBadge,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: colorScheme.onSecondaryContainer,
                                  ),
                        ),
                      ),
                    ],
                  ],
                ),
                subtitle: targetHandle.isNotEmpty ? Text(targetHandle) : null,
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: targetHandle.isNotEmpty
                    ? () => context.push(Routes.userProfile(targetHandle))
                    : null,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatsTab(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    UserProfileViewModel vm,
  ) {
    if (vm.isLoadingStats) {
      return const Center(child: CircularProgressIndicator());
    }

    final activeTotals = vm.totals.where((t) => t.workouts > 0).toList();
    final activeRecords = vm.records
        .where((r) =>
            r.distance != null ||
            r.duration != null ||
            r.averageSpeed != null ||
            r.maxSpeed != null ||
            r.totalUp != null ||
            (r.distanceRecords?.isNotEmpty ?? false))
        .toList();

    return RefreshIndicator(
      onRefresh: vm.load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.totalsLabel,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (activeTotals.isEmpty)
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  l10n.noProfileWorkoutsFound,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            )
          else
            ...activeTotals
                .map((t) => _buildTotalCard(context, colorScheme, t)),
          const SizedBox(height: 20),
          Text(
            l10n.personalRecordsLabel,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (activeRecords.isEmpty)
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  l10n.noProfileWorkoutsFound,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            )
          else
            ...activeRecords.map(
              (rec) => _buildRecordCard(context, colorScheme, rec),
            ),
        ],
      ),
    );
  }

  Widget _buildTotalCard(
    BuildContext context,
    ColorScheme colorScheme,
    Totals total,
  ) {
    final label = getLocalizedWorkoutTypeName(context, total.workoutType);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  '${total.workouts}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 16,
              runSpacing: 6,
              children: [
                if (total.distance > 0)
                  _MiniMetric(
                    icon: Icons.straighten,
                    value: '${(total.distance / 1000).toStringAsFixed(1)} km',
                  ),
                if (total.duration > 0)
                  _MiniMetric(
                    icon: Icons.timer_outlined,
                    value: formatWorkoutDuration(total.duration),
                  ),
                if (total.up > 0)
                  _MiniMetric(
                    icon: Icons.landscape,
                    value: '+${total.up.toStringAsFixed(0)} m',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordCard(
    BuildContext context,
    ColorScheme colorScheme,
    WorkoutRecord rec,
  ) {
    final typeLabel = getLocalizedWorkoutTypeName(context, rec.workoutType);
    final entries = <({String label, String value, int? workoutId})>[
      if (rec.distance != null && (rec.distance!.value ?? 0) > 0)
        (
          label: 'Distance',
          value: '${((rec.distance!.value ?? 0) / 1000).toStringAsFixed(2)} km',
          workoutId: rec.distance!.workoutId,
        ),
      if (rec.duration != null && (rec.duration!.value ?? 0) > 0)
        (
          label: 'Duration',
          value: formatWorkoutDuration((rec.duration!.value ?? 0).round()),
          workoutId: rec.duration!.workoutId,
        ),
      if (rec.totalUp != null && (rec.totalUp!.value ?? 0) > 0)
        (
          label: 'Elevation',
          value: '+${(rec.totalUp!.value ?? 0).toStringAsFixed(0)} m',
          workoutId: rec.totalUp!.workoutId,
        ),
      if (rec.maxSpeed != null && (rec.maxSpeed!.value ?? 0) > 0)
        (
          label: 'Max speed',
          value:
              '${((rec.maxSpeed!.value ?? 0) * 3.6).toStringAsFixed(1)} km/h',
          workoutId: rec.maxSpeed!.workoutId,
        ),
      if (rec.distanceRecords != null)
        for (final dr in rec.distanceRecords!)
          if ((dr.durationSeconds ?? 0) > 0 && (dr.label ?? '').isNotEmpty)
            (
              label: dr.label!,
              value: formatWorkoutDuration((dr.durationSeconds ?? 0).round()),
              workoutId: dr.workoutId,
            ),
    ];

    if (entries.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (typeLabel.isNotEmpty)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Text(
                  typeLabel,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                ),
              ),
            ...entries.map(
              (e) => ListTile(
                dense: true,
                title: Text(e.label),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      e.value,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    if (e.workoutId != null && e.workoutId! > 0) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18),
                    ],
                  ],
                ),
                onTap: (e.workoutId != null && e.workoutId! > 0)
                    ? () => context.push(Routes.workoutWithId(e.workoutId!))
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    ActivityPubProfileSummary profile,
    String? remoteHref, {
    required int followersTabIndex,
    required int followingTabIndex,
  }) {
    final avatarUrl = widget.viewModel.resolveUrl(profile.iconUrl);
    final memberSinceFormatted = _formatMemberSince(profile.memberSince);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                UserAvatar(
                  displayName: profile.displayName,
                  imageUrl: avatarUrl,
                  headers: widget.viewModel.headersForUrl(avatarUrl),
                  radius: 32,
                  isExternal: profile.isExternal,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            profile.displayName,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          if (profile.isExternal)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.secondaryContainer,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                l10n.remoteProfileBadge,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: colorScheme.onSecondaryContainer,
                                    ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              profile.handle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy_rounded, size: 16),
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            constraints: const BoxConstraints(),
                            tooltip: l10n.copiedToClipboard,
                            onPressed: () => _copyText(profile.handle, l10n),
                          ),
                        ],
                      ),
                      if (memberSinceFormatted != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          '${l10n.memberSinceLabel}: $memberSinceFormatted',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                      if (profile.isBlocked ||
                          profile.isMuted ||
                          profile.manuallyApprovesFollowers) ...[
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            if (profile.manuallyApprovesFollowers)
                              Chip(
                                label: Text(l10n.approvalRequiredLabel),
                                visualDensity: VisualDensity.compact,
                              ),
                            if (profile.isBlocked)
                              Chip(
                                label: Text(l10n.blockedLabel),
                                visualDensity: VisualDensity.compact,
                              ),
                            if (profile.isMuted)
                              Chip(
                                label: Text(l10n.mutedLabel),
                                visualDensity: VisualDensity.compact,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (profile.bio.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(profile.bio),
            ],
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatColumn(
                  label: l10n.postsCount,
                  value: profile.postsCount,
                  onTap: () =>
                      DefaultTabController.maybeOf(context)?.animateTo(0),
                ),
                _StatColumn(
                  label: l10n.tabFollowers,
                  value: profile.followersCount,
                  onTap: () {
                    widget.viewModel.ensureFollowersLoaded();
                    DefaultTabController.maybeOf(context)
                        ?.animateTo(followersTabIndex);
                  },
                ),
                _StatColumn(
                  label: l10n.followingCountLabel,
                  value: profile.followingCount,
                  onTap: () {
                    widget.viewModel.ensureFollowingLoaded();
                    DefaultTabController.maybeOf(context)
                        ?.animateTo(followingTabIndex);
                  },
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (profile.isOwn && !profile.isExternal)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.push(Routes.settingsProfile),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: Text(l10n.editProfileLabel),
                ),
              )
            else if (!profile.isOwn)
              Row(
                children: [
                  Expanded(
                    child: widget.viewModel.isUpdatingFollow
                        ? const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : profile.isApprovedFollow
                            ? FilledButton.tonal(
                                onPressed: _onToggleFollow,
                                child: Text(l10n.followingStatus),
                              )
                            : profile.isPendingFollow
                                ? OutlinedButton(
                                    onPressed: _onToggleFollow,
                                    child: Text(l10n.followPending),
                                  )
                                : FilledButton(
                                    onPressed: _onToggleFollow,
                                    child: Text(l10n.follow),
                                  ),
                  ),
                  if (profile.isExternal && remoteHref != null) ...[
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () => _openRemoteUrl(remoteHref),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(l10n.openOnRemoteServer),
                    ),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TabBarHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarHeaderDelegate(this.tabBar, this.backgroundColor);

  final TabBar tabBar;
  final Color backgroundColor;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(
      color: backgroundColor,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarHeaderDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar ||
        backgroundColor != oldDelegate.backgroundColor;
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.value,
    this.onTap,
  });

  final String label;
  final int value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Column(
        children: [
          Text(
            '$value',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
    if (onTap == null) return child;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: child,
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
