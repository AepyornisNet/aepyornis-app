import 'package:file_picker/file_picker.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:maplibre/maplibre.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/themes/map_theme.dart';
import 'package:aepyornis_app/ui/core/ui/image_lightbox_screen.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/route_segments/view_models/route_segment_detail_viewmodel.dart';
import 'package:aepyornis_app/ui/workout/shared/workout_comments_widget.dart';

class RouteSegmentDetailScreen extends StatefulWidget {
  const RouteSegmentDetailScreen({super.key, required this.viewModel});

  final RouteSegmentDetailViewModel viewModel;

  @override
  State<RouteSegmentDetailScreen> createState() =>
      _RouteSegmentDetailScreenState();
}

class _RouteSegmentDetailScreenState extends State<RouteSegmentDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    widget.viewModel.downloadGpx.addListener(_onDownloadResult);
    widget.viewModel.updateSegment.addListener(_onUpdateResult);
    widget.viewModel.refreshSegment.addListener(_onActionResult);
    widget.viewModel.findMatches.addListener(_onFindMatchesResult);
    widget.viewModel.deleteSegment.addListener(_onDeleteResult);
    widget.viewModel.loadSegment.run();
  }

  @override
  void didUpdateWidget(covariant RouteSegmentDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.downloadGpx.removeListener(_onDownloadResult);
      oldWidget.viewModel.updateSegment.removeListener(_onUpdateResult);
      oldWidget.viewModel.refreshSegment.removeListener(_onActionResult);
      oldWidget.viewModel.findMatches.removeListener(_onFindMatchesResult);
      oldWidget.viewModel.deleteSegment.removeListener(_onDeleteResult);

      widget.viewModel.downloadGpx.addListener(_onDownloadResult);
      widget.viewModel.updateSegment.addListener(_onUpdateResult);
      widget.viewModel.refreshSegment.addListener(_onActionResult);
      widget.viewModel.findMatches.addListener(_onFindMatchesResult);
      widget.viewModel.deleteSegment.addListener(_onDeleteResult);
      widget.viewModel.loadSegment.run();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    widget.viewModel.downloadGpx.removeListener(_onDownloadResult);
    widget.viewModel.updateSegment.removeListener(_onUpdateResult);
    widget.viewModel.refreshSegment.removeListener(_onActionResult);
    widget.viewModel.findMatches.removeListener(_onFindMatchesResult);
    widget.viewModel.deleteSegment.removeListener(_onDeleteResult);
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 250) {
      widget.viewModel.loadMoreMatches();
    }
  }

  Future<void> _onDownloadResult() async {
    if (!mounted) return;
    final res = widget.viewModel.downloadGpx.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      final bytes = res.getOrNull();
      final seg = widget.viewModel.segment;
      if (bytes == null || seg == null) return;
      final fileName = seg.filename.isNotEmpty
          ? seg.filename
          : 'route_segment_${seg.id}.gpx';
      await FilePicker.saveFile(
        dialogTitle: l10n.downloadGpx,
        fileName: fileName,
        bytes: bytes,
      );
    } else {
      _showError('${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}');
    }
  }

  void _onUpdateResult() {
    if (!mounted) return;
    final res = widget.viewModel.updateSegment.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;
    if (res.isSuccess()) {
      _showMessage(l10n.segmentUpdated);
    } else {
      _showError('${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}');
    }
  }

  void _onActionResult() {
    if (!mounted) return;
    final res = widget.viewModel.refreshSegment.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;
    if (res.isSuccess()) {
      final msg = res.getOrNull();
      _showMessage(
        (msg != null && msg.isNotEmpty) ? msg : l10n.segmentRefreshed,
      );
    } else {
      _showError('${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}');
    }
  }

  void _onFindMatchesResult() {
    if (!mounted) return;
    final res = widget.viewModel.findMatches.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;
    if (res.isSuccess()) {
      final msg = res.getOrNull();
      _showMessage(
        (msg != null && msg.isNotEmpty) ? msg : l10n.matchesRefreshed,
      );
    } else {
      _showError('${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}');
    }
  }

  void _onDeleteResult() {
    if (!mounted) return;
    final res = widget.viewModel.deleteSegment.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;
    if (res.isSuccess()) {
      _showMessage(l10n.segmentDeleted);
      context.pop(true);
    } else {
      _showError('${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}');
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  Future<void> _openEditModal(RouteSegmentDetail seg) async {
    final l10n = AppLocalizations.of(context)!;
    var name = seg.name;
    var description = seg.description ?? '';
    var notes = seg.notes ?? '';
    var subcategory = seg.subcategory ?? '';
    var tagsText = seg.tags.join(', ');
    var durationMinutes = seg.estimatedDuration > 0
        ? (seg.estimatedDuration / 60).round().toString()
        : '';
    var difficulty = seg.difficulty ?? '';
    var visibility = seg.visibility;
    var bidirectional = seg.bidirectional;
    var circular = seg.circular;

    final payload = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.editSegment,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: name,
                      onChanged: (v) => name = v,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.displayName,
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: const [
                        '',
                        'easy',
                        'moderate',
                        'difficult',
                      ].contains(difficulty)
                          ? difficulty
                          : '',
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.difficultyLabel,
                      ),
                      items: [
                        DropdownMenuItem(
                            value: '', child: Text(l10n.mapStyleDefault)),
                        DropdownMenuItem(
                            value: 'easy', child: Text(l10n.difficultyEasy)),
                        DropdownMenuItem(
                            value: 'moderate',
                            child: Text(l10n.difficultyModerate)),
                        DropdownMenuItem(
                            value: 'difficult',
                            child: Text(l10n.difficultyDifficult)),
                      ],
                      onChanged: (v) {
                        if (v != null) setModalState(() => difficulty = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue:
                          const ['', 'followers', 'public'].contains(visibility)
                              ? visibility
                              : '',
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.defaultWorkoutVisibility,
                      ),
                      items: [
                        DropdownMenuItem(
                            value: '', child: Text(l10n.visibilityPrivate)),
                        DropdownMenuItem(
                            value: 'followers',
                            child: Text(l10n.visibilityFollowers)),
                        DropdownMenuItem(
                            value: 'public',
                            child: Text(l10n.visibilityPublic)),
                      ],
                      onChanged: (v) {
                        if (v != null) setModalState(() => visibility = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: description,
                      onChanged: (v) => description = v,
                      maxLines: 2,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.descriptionLabel,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: notes,
                      onChanged: (v) => notes = v,
                      maxLines: 2,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.notesLabel,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: subcategory,
                      onChanged: (v) => subcategory = v,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.subcategoryLabel,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: tagsText,
                      onChanged: (v) => tagsText = v,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: l10n.tagsLabel,
                        hintText: 'gravel, climb, scenic',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: durationMinutes,
                      keyboardType: TextInputType.number,
                      onChanged: (v) => durationMinutes = v,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: '${l10n.estimatedDurationLabel} (min)',
                      ),
                    ),
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.bidirectional),
                      value: bidirectional,
                      onChanged: (v) =>
                          setModalState(() => bidirectional = v ?? false),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.circular),
                      value: circular,
                      onChanged: (v) =>
                          setModalState(() => circular = v ?? false),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.cancel),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            if (name.trim().isEmpty) return;
                            final parsedTags = tagsText
                                .split(',')
                                .map((t) => t.trim())
                                .where((t) => t.isNotEmpty)
                                .toList();
                            final mins =
                                double.tryParse(durationMinutes.trim());
                            Navigator.of(context).pop({
                              'name': name.trim(),
                              'description': description.trim(),
                              'notes': notes.trim(),
                              'subcategory': subcategory.trim(),
                              'tags': parsedTags,
                              'estimated_duration':
                                  mins != null && mins > 0 ? mins * 60 : 0.0,
                              'difficulty': difficulty,
                              'visibility': visibility,
                              'bidirectional': bidirectional,
                              'circular': circular,
                              if (seg.category != null)
                                'category': seg.category,
                            });
                          },
                          child: Text(l10n.saveProfile),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (payload != null && mounted) {
      widget.viewModel.updateSegment.run(payload);
    }
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteSegment),
        content: Text(l10n.deleteSegmentConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      widget.viewModel.deleteSegment.run();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            return Text(widget.viewModel.segment?.name ?? l10n.routeSegments);
          },
        ),
        actions: [
          ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final seg = widget.viewModel.segment;
              if (seg == null) return const SizedBox.shrink();
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (seg.isRemote &&
                      seg.remoteUrl != null &&
                      seg.remoteUrl!.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.open_in_new_rounded),
                      tooltip: l10n.openOnRemoteServer,
                      onPressed: () {
                        final uri = Uri.tryParse(seg.remoteUrl!);
                        if (uri != null) {
                          launchUrl(uri, mode: LaunchMode.externalApplication);
                        }
                      },
                    ),
                  ValueListenableBuilder<bool>(
                    valueListenable: widget.viewModel.downloadGpx.isRunning,
                    builder: (context, isDownloading, _) {
                      return IconButton(
                        onPressed: isDownloading
                            ? null
                            : () => widget.viewModel.downloadGpx.run(),
                        tooltip: l10n.downloadGpx,
                        icon: isDownloading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.download_rounded),
                      );
                    },
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      switch (value) {
                        case 'edit':
                          _openEditModal(seg);
                        case 'refresh':
                          widget.viewModel.refreshSegment.run();
                        case 'matches':
                          widget.viewModel.findMatches.run();
                        case 'delete':
                          _confirmDelete();
                      }
                    },
                    itemBuilder: (context) => [
                      if (seg.canEdit)
                        PopupMenuItem(
                          value: 'edit',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.edit_outlined),
                            title: Text(l10n.editSegment),
                          ),
                        ),
                      if (seg.canEdit)
                        PopupMenuItem(
                          value: 'refresh',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.refresh_rounded),
                            title: Text(l10n.refresh),
                          ),
                        ),
                      PopupMenuItem(
                        value: 'matches',
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.route_rounded),
                          title: Text(l10n.findMatches),
                        ),
                      ),
                      if (seg.canDelete)
                        PopupMenuItem(
                          value: 'delete',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.delete_outline_rounded,
                              color: colorScheme.error,
                            ),
                            title: Text(
                              l10n.delete,
                              style: TextStyle(color: colorScheme.error),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          if (widget.viewModel.isLoading && widget.viewModel.segment == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (widget.viewModel.errorMessage != null &&
              widget.viewModel.segment == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(widget.viewModel.errorMessage!),
              ),
            );
          }

          final seg = widget.viewModel.segment;
          if (seg == null) return const SizedBox.shrink();

          final points = seg.points
              .where((p) => p.lat != 0 || p.lng != 0)
              .map((p) => Geographic(lon: p.lng, lat: p.lat))
              .toList();

          return RefreshIndicator(
            onRefresh: () => widget.viewModel.loadSegment.runAsync(),
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              children: [
                if (points.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 220,
                      child: _SegmentPreviewMap(points: points),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        seg.name,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ValueListenableBuilder<bool>(
                      valueListenable: widget.viewModel.toggleLike.isRunning,
                      builder: (context, isLiking, _) {
                        return FilledButton.tonalIcon(
                          onPressed: isLiking
                              ? null
                              : () => widget.viewModel.toggleLike.run(),
                          icon: Icon(
                            seg.hasLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: seg.hasLiked ? colorScheme.error : null,
                          ),
                          label: Text('${seg.likeCount}'),
                        );
                      },
                    ),
                  ],
                ),
                if ((seg.profileName != null && seg.profileName!.isNotEmpty) ||
                    (seg.profileHandle != null &&
                        seg.profileHandle!.isNotEmpty)) ...[
                  const SizedBox(height: 10),
                  _buildAuthorRow(context, seg, l10n, colorScheme),
                ],
                if (seg.addressString != null &&
                    seg.addressString!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          seg.addressString!,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (seg.category != null && seg.category!.isNotEmpty)
                      Chip(
                        label: Text(
                          (seg.subcategory != null &&
                                  seg.subcategory!.isNotEmpty)
                              ? '${seg.category!} • ${seg.subcategory!}'
                              : seg.category!,
                        ),
                        visualDensity: VisualDensity.compact,
                      )
                    else if (seg.subcategory != null &&
                        seg.subcategory!.isNotEmpty)
                      Chip(
                        label: Text(seg.subcategory!),
                        visualDensity: VisualDensity.compact,
                      ),
                    if (seg.difficulty != null && seg.difficulty!.isNotEmpty)
                      Chip(
                        label: Text(seg.difficulty!),
                        visualDensity: VisualDensity.compact,
                      ),
                    if (seg.estimatedDuration > 0)
                      Chip(
                        avatar: const Icon(Icons.timer_outlined, size: 16),
                        label: Text(
                          formatWorkoutDuration(seg.estimatedDuration.round()),
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    if (seg.bidirectional)
                      Chip(
                        label: Text(l10n.bidirectional),
                        visualDensity: VisualDensity.compact,
                      ),
                    if (seg.circular)
                      Chip(
                        label: Text(l10n.circular),
                        visualDensity: VisualDensity.compact,
                      ),
                    for (final tag in seg.tags)
                      Chip(
                        label: Text('#$tag'),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildMetricsCard(context, seg, l10n),
                if (seg.points.any(
                  (p) => p.elevation != null && p.totalDistance != null,
                )) ...[
                  const SizedBox(height: 16),
                  _SegmentElevationChart(
                    points: seg.points,
                    title: l10n.elevationProfile,
                  ),
                ],
                if (seg.previewImageUrl != null &&
                    seg.previewImageUrl!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _buildPreviewImageCard(context, seg),
                ],
                if (seg.stats?.courseRecord != null) ...[
                  const SizedBox(height: 16),
                  _buildCourseRecordCard(
                    context,
                    seg.stats!.courseRecord!,
                    l10n,
                  ),
                ],
                const SizedBox(height: 20),
                _buildLeaderboardSection(context, l10n),
                const SizedBox(height: 24),
                Text(
                  seg.repliesCount > 0
                      ? '${l10n.tabComments} (${seg.repliesCount})'
                      : l10n.tabComments,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                WorkoutCommentsWidget(
                  replies: widget.viewModel.replies,
                  isLoading: widget.viewModel.isLoadingReplies,
                  isSubmitting: widget.viewModel.isSubmittingReply,
                  resolveUrl: widget.viewModel.resolveUrl,
                  headersForUrl: widget.viewModel.headersForUrl,
                  canDeleteReply: (_) => widget.viewModel.canDeleteReplies,
                  onSubmit: widget.viewModel.createReply,
                  onDeleteReply: widget.viewModel.deleteReply,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAuthorRow(
    BuildContext context,
    RouteSegmentDetail seg,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) {
    final authorName = (seg.profileName?.trim().isNotEmpty == true)
        ? seg.profileName!.trim()
        : (seg.profileUsername ?? '');
    final handle = (seg.profileHandle?.trim().isNotEmpty == true)
        ? seg.profileHandle!.trim()
        : (seg.profileUsername ?? '');
    final avatarUrl = widget.viewModel.resolveUrl(seg.profileAvatarUrl);

    return InkWell(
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
              headers: widget.viewModel.headersForUrl(avatarUrl),
              radius: 16,
              isExternal: seg.isRemote,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authorName,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (handle.isNotEmpty)
                    Text(
                      handle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (seg.isRemote)
              Chip(
                avatar: const Icon(Icons.public, size: 14),
                label: Text(l10n.remoteContentBadge),
                visualDensity: VisualDensity.compact,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewImageCard(
    BuildContext context,
    RouteSegmentDetail seg,
  ) {
    final url = widget.viewModel.resolveUrl(seg.previewImageUrl);
    if (url == null) return const SizedBox.shrink();
    final headers = widget.viewModel.headersForUrl(url);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => ImageLightboxScreen.open(
          context,
          images: [
            LightboxImageItem(url: url, headers: headers, title: seg.name),
          ],
        ),
        child: Image.network(
          url,
          headers: headers,
          height: 160,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      ),
    );
  }

  Widget _buildMetricsCard(
    BuildContext context,
    RouteSegmentDetail seg,
    AppLocalizations l10n,
  ) {
    final distKm = (seg.totalDistance / 1000).toStringAsFixed(2);
    final efforts = seg.stats?.totalEfforts ?? seg.matchCount;
    final athletes = seg.stats?.uniqueAthletes ?? 0;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    label: l10n.distanceUnitLabel,
                    value: '$distKm km',
                  ),
                ),
                Expanded(
                  child: _MetricTile(
                    label: l10n.elevationUnitLabel,
                    value:
                        '+${seg.totalUp.round()} / -${seg.totalDown.round()} m',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    label: l10n.minMaxElevation,
                    value:
                        '${seg.minElevation.round()}–${seg.maxElevation.round()} m',
                  ),
                ),
                Expanded(
                  child: _MetricTile(
                    label: l10n.effortsLabel,
                    value: '$efforts ($athletes)',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseRecordCard(
    BuildContext context,
    CourseRecordInfo cr,
    AppLocalizations l10n,
  ) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: const Icon(Icons.emoji_events_rounded, color: Colors.amber),
        title: Text(l10n.courseRecord),
        subtitle: Text('${cr.profileName} • ${cr.workoutName}'),
        trailing: Text(
          formatWorkoutDuration(cr.duration.round()),
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        onTap: cr.workoutId > 0
            ? () => context.push(Routes.workoutWithId(cr.workoutId))
            : null,
      ),
    );
  }

  Widget _buildLeaderboardSection(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final matches = widget.viewModel.matches;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.leaderboard,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'best', label: Text(l10n.sortBest)),
                ButtonSegment(value: 'newest', label: Text(l10n.sortNewest)),
              ],
              selected: {widget.viewModel.matchesSort},
              onSelectionChanged: (s) {
                if (s.isNotEmpty) {
                  widget.viewModel.loadMatches(sort: s.first);
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (widget.viewModel.isLoadingMatches)
          const Center(child: CircularProgressIndicator())
        else if (matches.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                l10n.noSegmentMatches,
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...matches.asMap().entries.map((entry) {
            final idx = entry.key;
            final m = entry.value;
            final actor = m.profileName ?? m.userName ?? m.workoutName;
            final speedText = formatSpeedOrPace(
              m.averageSpeed,
              workoutType: widget.viewModel.segment?.category,
              speedUnit: preferredSpeedUnit(context),
            );
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: CircleAvatar(
                  child: Text('${idx + 1}'),
                ),
                title: Text(actor),
                subtitle: Text('${m.workoutName} • $speedText'),
                trailing: Text(
                  formatWorkoutDuration(m.duration.round()),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onTap: m.workoutId > 0
                    ? () => context.push(Routes.workoutWithId(m.workoutId))
                    : null,
              ),
            );
          }),
        if (widget.viewModel.isLoadingMoreMatches)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _SegmentElevationChart extends StatelessWidget {
  const _SegmentElevationChart({
    required this.points,
    required this.title,
  });

  final List<RouteSegmentPoint> points;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final spots = <FlSpot>[];
    for (final p in points) {
      if (p.elevation != null && p.totalDistance != null) {
        spots.add(FlSpot(p.totalDistance! / 1000.0, p.elevation!));
      }
    }
    if (spots.length < 2) return const SizedBox.shrink();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 150,
              child: LineChart(
                LineChartData(
                  gridData:
                      const FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        getTitlesWidget: (val, _) => Text(
                          '${val.toStringAsFixed(1)} km',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        getTitlesWidget: (val, _) => Text(
                          '${val.round()}m',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      dotData: const FlDotData(show: false),
                      color: colorScheme.primary,
                      barWidth: 2.5,
                      belowBarData: BarAreaData(
                        show: true,
                        color: colorScheme.primary.withValues(alpha: 0.18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentPreviewMap extends StatelessWidget {
  const _SegmentPreviewMap({required this.points});

  final List<Geographic> points;

  MapStyle _mapStyleFromUrl(String url) {
    if (url.startsWith('asset://')) {
      return MapStyle.asset(url.substring('asset://'.length));
    }
    return MapStyle.url(url);
  }

  @override
  Widget build(BuildContext context) {
    final styleUrl = AppMapTheme.resolveStyleUrl(context: context);
    return MapLibreMap(
      options: MapOptions(
        style: _mapStyleFromUrl(styleUrl),
        initCamera: CameraUpdate.points(
          points,
          padding: const EdgeInsets.all(28),
        ),
      ),
      layers: [
        PolylineLayer(
          polylines: [Feature(geometry: LineString.from(points))],
          color: const Expression.literal(Color(0xFF3B82F6)),
          width: const Expression.literal(4),
        ),
      ],
      children: [
        WidgetLayer(
          markers: [
            Marker(
              point: points.first,
              size: const Size.square(24),
              child: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.play_arrow, color: Colors.white, size: 14),
              ),
            ),
            Marker(
              point: points.last,
              size: const Size.square(24),
              child: const CircleAvatar(
                backgroundColor: Colors.red,
                child: Icon(Icons.flag, color: Colors.white, size: 14),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
