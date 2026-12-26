import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/image_lightbox_screen.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_detail_map.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_comments_widget.dart';

class WorkoutFeedCard extends StatefulWidget {
  const WorkoutFeedCard({
    super.key,
    required this.workout,
    required this.isOwnWorkout,
    required this.resolveUrl,
    required this.headersForUrl,
    required this.replies,
    required this.isLoadingReplies,
    required this.isSubmittingReply,
    required this.canEditReply,
    required this.canDeleteReply,
    required this.onToggleLike,
    required this.onLoadReplies,
    required this.onSubmitReply,
    required this.onEditReply,
    required this.onDeleteReply,
    this.onTapAuthor,
  });

  final Workout workout;
  final bool isOwnWorkout;
  final String? Function(String?) resolveUrl;
  final Map<String, String>? Function(String?) headersForUrl;
  final List<WorkoutReply> replies;
  final bool isLoadingReplies;
  final bool isSubmittingReply;
  final bool Function(WorkoutReply) canEditReply;
  final bool Function(WorkoutReply) canDeleteReply;
  final VoidCallback onToggleLike;
  final VoidCallback onLoadReplies;
  final Future<bool> Function(String content) onSubmitReply;
  final Future<bool> Function(int replyId, String content) onEditReply;
  final Future<bool> Function(int replyId) onDeleteReply;
  final void Function(String handle)? onTapAuthor;

  @override
  State<WorkoutFeedCard> createState() => _WorkoutFeedCardState();
}

class _WorkoutFeedCardState extends State<WorkoutFeedCard> {
  bool _commentsExpanded = false;
  int _mediaIndex = 0;
  final PageController _pageController = PageController();

  @override
  void didUpdateWidget(covariant WorkoutFeedCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldKey = oldWidget.workout.apiRef ?? oldWidget.workout.id?.toString();
    final newKey = widget.workout.apiRef ?? widget.workout.id?.toString();
    if (oldKey != newKey) {
      _commentsExpanded = false;
      _mediaIndex = 0;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleComments() {
    setState(() {
      _commentsExpanded = !_commentsExpanded;
    });

    if (_commentsExpanded && widget.workout.id != null) {
      widget.onLoadReplies();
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
    final avatarUrl = widget.resolveUrl(workout.user?.iconUrl);
    final authorName = _formatAuthorName(workout, context);
    final authorHandle = _getAuthorHandle(workout);
    final l10n = AppLocalizations.of(context);
    final isOwn = widget.isOwnWorkout;
    final isRemote = workout.isRemote || (workout.user?.isExternal ?? false);

    final routeImage = workout.routeImageAttachment;
    final photos = workout.photoAttachments;
    final routeImageUrl = widget.resolveUrl(routeImage?.url);

    final imageSlides = <LightboxImageItem>[
      if (routeImageUrl != null)
        LightboxImageItem(
          id: routeImage?.id,
          url: routeImageUrl,
          headers: widget.headersForUrl(routeImageUrl),
          title: routeImage?.filename,
        ),
      for (final p in photos)
        if (widget.resolveUrl(p.url) != null)
          LightboxImageItem(
            id: p.id,
            url: widget.resolveUrl(p.url)!,
            headers: widget.headersForUrl(
              widget.resolveUrl(p.url),
            ),
            title: p.filename,
          ),
    ];

    final showMapSlide = routeImageUrl == null && _hasMapData(workout);
    final totalSlides = imageSlides.length + (showMapSlide ? 1 : 0);
    final tapAuthor = authorHandle != null && widget.onTapAuthor != null
        ? () => widget.onTapAuthor!(authorHandle)
        : null;

    return InkWell(
      onTap: workout.id != null
          ? () => context.push(Routes.workoutWithId(workout.id!))
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: tapAuthor,
                  child: UserAvatar(
                    displayName: authorName,
                    imageUrl: avatarUrl,
                    headers: widget.headersForUrl(avatarUrl),
                    radius: 20,
                    isExternal: isRemote,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: tapAuthor,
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
            Text(
              workout.name,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),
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
            if (totalSlides > 0) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (totalSlides == 1)
                        _buildMediaSlide(
                          context: context,
                          colorScheme: colorScheme,
                          workout: workout,
                          imageSlides: imageSlides,
                          hasRouteImage: routeImageUrl != null,
                          showMapSlide: showMapSlide,
                          idx: 0,
                        )
                      else
                        PageView.builder(
                          controller: _pageController,
                          physics: const PageScrollPhysics(
                            parent: ClampingScrollPhysics(),
                          ),
                          itemCount: totalSlides,
                          onPageChanged: (idx) =>
                              setState(() => _mediaIndex = idx),
                          itemBuilder: (context, idx) => _buildMediaSlide(
                            context: context,
                            colorScheme: colorScheme,
                            workout: workout,
                            imageSlides: imageSlides,
                            hasRouteImage: routeImageUrl != null,
                            showMapSlide: showMapSlide,
                            idx: idx,
                          ),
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
                    onPressed: widget.onToggleLike,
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
            if (_commentsExpanded && workout.id != null) ...[
              const SizedBox(height: 8),
              WorkoutCommentsWidget(
                replies: widget.replies,
                isLoading: widget.isLoadingReplies,
                isSubmitting: widget.isSubmittingReply,
                resolveUrl: widget.resolveUrl,
                headersForUrl: widget.headersForUrl,
                canEditReply: widget.canEditReply,
                canDeleteReply: widget.canDeleteReply,
                onSubmit: widget.onSubmitReply,
                onEditReply: widget.onEditReply,
                onDeleteReply: widget.onDeleteReply,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMediaSlide({
    required BuildContext context,
    required ColorScheme colorScheme,
    required Workout workout,
    required List<LightboxImageItem> imageSlides,
    required bool hasRouteImage,
    required bool showMapSlide,
    required int idx,
  }) {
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
    final isRouteImageSlide = hasRouteImage && imgIndex == 0;
    return GestureDetector(
      onTap: isRouteImageSlide
          ? (workout.id != null
              ? () => context.push(Routes.workoutWithId(workout.id!))
              : null)
          : () => ImageLightboxScreen.open(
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
        gaplessPlayback: true,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: double.infinity,
            height: 220,
            color: colorScheme.surfaceContainerHighest,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (_, __, ___) => Container(
          width: double.infinity,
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
