import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/social/view_models/user_profile_viewmodel.dart';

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final profile = vm.profile;

        return Scaffold(
          appBar: AppBar(
            title: Text(profile?.displayName ?? vm.handle),
            actions: [
              if (profile != null &&
                  profile.isExternal &&
                  profile.remoteUrl != null &&
                  profile.remoteUrl!.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.open_in_new_rounded),
                  tooltip: l10n.openOnRemoteServer,
                  onPressed: () => _openRemoteUrl(profile.remoteUrl!),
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
                  : RefreshIndicator(
                      onRefresh: vm.load,
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          _buildHeaderCard(context, l10n, colorScheme, profile),
                          const SizedBox(height: 20),
                          Text(
                            l10n.routeSegments,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          if (vm.isLoadingSegments)
                            const Padding(
                              padding: EdgeInsets.all(24),
                              child: Center(child: CircularProgressIndicator()),
                            )
                          else if (vm.routeSegments.isEmpty)
                            Card(
                              margin: EdgeInsets.zero,
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Center(
                                  child: Text(
                                    l10n.noRouteSegmentsFound,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                ),
                              ),
                            )
                          else
                            ...vm.routeSegments.map(
                              (seg) => Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: const Icon(Icons.route_rounded),
                                  title: Text(seg.name),
                                  subtitle: Text(
                                    '${(seg.totalDistance / 1000).toStringAsFixed(2)} km • +${seg.totalUp.toStringAsFixed(0)} m',
                                  ),
                                  trailing: const Icon(
                                    Icons.chevron_right_rounded,
                                  ),
                                  onTap: () => context.push(
                                    Routes.routeSegmentDetail(seg.id),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
        );
      },
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    ActivityPubProfileSummary profile,
  ) {
    final avatarUrl = widget.viewModel.resolveUrl(profile.iconUrl);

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
                      Text(
                        profile.displayName,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        profile.handle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                      if (profile.isBlocked || profile.isMuted) ...[
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          children: [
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
                _StatColumn(label: l10n.postsCount, value: profile.postsCount),
                _StatColumn(
                  label: l10n.tabFollowers,
                  value: profile.followersCount,
                ),
                _StatColumn(
                  label: l10n.followingCountLabel,
                  value: profile.followingCount,
                ),
              ],
            ),
            if (!profile.isOwn) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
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
            ],
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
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
    );
  }
}
