import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/settings/view_models/followers_viewmodel.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key, required this.viewModel});

  final FollowersViewModel viewModel;

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  final TextEditingController _followersSearchController =
      TextEditingController();
  final TextEditingController _followingSearchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.acceptRequest.addListener(_onAcceptResult);
    widget.viewModel.rejectRequest.addListener(_onRejectResult);
    widget.viewModel.loadAll();
  }

  @override
  void didUpdateWidget(covariant FollowersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.acceptRequest.removeListener(_onAcceptResult);
      oldWidget.viewModel.rejectRequest.removeListener(_onRejectResult);
      widget.viewModel.acceptRequest.addListener(_onAcceptResult);
      widget.viewModel.rejectRequest.addListener(_onRejectResult);
      widget.viewModel.loadAll();
    }
  }

  @override
  void dispose() {
    widget.viewModel.acceptRequest.removeListener(_onAcceptResult);
    widget.viewModel.rejectRequest.removeListener(_onRejectResult);
    _followersSearchController.dispose();
    _followingSearchController.dispose();
    super.dispose();
  }

  void _onAcceptResult() {
    if (!mounted) return;
    final res = widget.viewModel.acceptRequest.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.followRequestAccepted)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.profileUpdateFailed}: ${err ?? ''}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _onRejectResult() {
    if (!mounted) return;
    final res = widget.viewModel.rejectRequest.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.followRequestRejected)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.profileUpdateFailed}: ${err ?? ''}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _confirmRemoveFollower(int id) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.removeFollower),
        content: Text(l10n.removeFollowerConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.removeFollower),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await widget.viewModel.removeFollower(id);
    }
  }

  void _openProfile(String? handle) {
    if (handle != null && handle.trim().isNotEmpty) {
      context.push(Routes.userProfile(handle.trim()));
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

        return DefaultTabController(
          length: 4,
          child: Scaffold(
            appBar: AppBar(
              title: Text(l10n.followers),
              actions: [
                IconButton(
                  icon: const Icon(Icons.person_search_rounded),
                  tooltip: l10n.searchUsers,
                  onPressed: () => context.push(Routes.userSearch),
                ),
              ],
              bottom: vm.isActivityPubEnabled
                  ? TabBar(
                      isScrollable: true,
                      tabs: [
                        Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(l10n.tabRequests),
                              if (vm.requests.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Badge(label: Text('${vm.requests.length}')),
                              ],
                            ],
                          ),
                        ),
                        Tab(text: l10n.tabFollowers),
                        Tab(text: l10n.tabFollowing),
                        Tab(text: l10n.tabBlockedMuted),
                      ],
                    )
                  : null,
            ),
            body: vm.isLoading && vm.requests.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : !vm.isActivityPubEnabled
                    ? Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Card(
                          margin: EdgeInsets.zero,
                          color: colorScheme.surfaceContainerHighest,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(l10n.enableActivityPubHint),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : TabBarView(
                        children: [
                          _buildRequestsTab(l10n, colorScheme, vm),
                          _buildFollowersTab(l10n, colorScheme, vm),
                          _buildFollowingTab(l10n, colorScheme, vm),
                          _buildBlocksTab(l10n, colorScheme, vm),
                        ],
                      ),
          ),
        );
      },
    );
  }

  Widget _buildRequestsTab(
    AppLocalizations l10n,
    ColorScheme colorScheme,
    FollowersViewModel vm,
  ) {
    return RefreshIndicator(
      onRefresh: () => vm.loadRequests.runAsync(),
      child: vm.requests.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.people_outline_rounded,
                          size: 48,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.noPendingFollowRequests,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: vm.requests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final request = vm.requests[index];
                final isAccepting = vm.acceptingIds.contains(request.id);
                final isRejecting = vm.rejectingIds.contains(request.id);
                final title = request.displayName.isNotEmpty
                    ? request.displayName
                    : (request.username.isNotEmpty
                        ? request.username
                        : request.actorIri);
                final subtitle = request.handle.isNotEmpty
                    ? request.handle
                    : request.actorIri;
                final avatarUrl = vm.resolveUrl(request.avatarUrl);

                return Card(
                  margin: EdgeInsets.zero,
                  child: ListTile(
                    leading: UserAvatar(
                      displayName: title,
                      imageUrl: avatarUrl,
                      headers: vm.headersForUrl(avatarUrl),
                      isExternal: request.isExternal,
                    ),
                    title: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.reject,
                          onPressed: (isAccepting || isRejecting)
                              ? null
                              : () => vm.rejectRequest.run(request.id),
                          icon: isRejecting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Icon(
                                  Icons.close_rounded,
                                  color: colorScheme.error,
                                ),
                        ),
                        const SizedBox(width: 4),
                        FilledButton.tonal(
                          onPressed: (isAccepting || isRejecting)
                              ? null
                              : () => vm.acceptRequest.run(request.id),
                          child: isAccepting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(l10n.accept),
                        ),
                      ],
                    ),
                    onTap: () => _openProfile(
                      request.handle.isNotEmpty
                          ? request.handle
                          : request.username,
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildFollowersTab(
    AppLocalizations l10n,
    ColorScheme colorScheme,
    FollowersViewModel vm,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _followersSearchController,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.searchLabel,
              prefixIcon: const Icon(Icons.search_rounded),
              isDense: true,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (q) => vm.loadFollowers(query: q),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => vm.loadFollowers(),
            child: vm.isLoadingFollowers && vm.followers.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : vm.followers.isEmpty
                    ? ListView(
                        padding: const EdgeInsets.all(24),
                        children: [
                          Center(child: Text(l10n.noFollowersYet)),
                        ],
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount:
                            vm.followers.length + (vm.hasMoreFollowers ? 1 : 0),
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          if (index == vm.followers.length) {
                            return Center(
                              child: OutlinedButton(
                                onPressed: vm.loadMoreFollowers,
                                child: Text(l10n.loadMore),
                              ),
                            );
                          }
                          final f = vm.followers[index];
                          final title = f.displayName.isNotEmpty
                              ? f.displayName
                              : (f.username.isNotEmpty
                                  ? f.username
                                  : f.actorIri);
                          final subtitle =
                              f.handle.isNotEmpty ? f.handle : f.actorIri;
                          final avatarUrl = vm.resolveUrl(f.avatarUrl);
                          final isRemoving =
                              vm.removingFollowerIds.contains(f.id);

                          return Card(
                            margin: EdgeInsets.zero,
                            child: ListTile(
                              leading: UserAvatar(
                                displayName: title,
                                imageUrl: avatarUrl,
                                headers: vm.headersForUrl(avatarUrl),
                                isExternal: f.isExternal,
                              ),
                              title: Text(title),
                              subtitle: Text(
                                subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: IconButton(
                                icon: isRemoving
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2),
                                      )
                                    : const Icon(Icons.person_remove_outlined),
                                tooltip: l10n.removeFollower,
                                onPressed: isRemoving
                                    ? null
                                    : () => _confirmRemoveFollower(f.id),
                              ),
                              onTap: () => _openProfile(
                                f.handle.isNotEmpty ? f.handle : f.username,
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildFollowingTab(
    AppLocalizations l10n,
    ColorScheme colorScheme,
    FollowersViewModel vm,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _followingSearchController,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.searchLabel,
              prefixIcon: const Icon(Icons.search_rounded),
              isDense: true,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (q) => vm.loadFollowing(query: q),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => vm.loadFollowing(),
            child: vm.isLoadingFollowing && vm.following.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : vm.following.isEmpty
                    ? ListView(
                        padding: const EdgeInsets.all(24),
                        children: [
                          Center(child: Text(l10n.notFollowingAnyone)),
                        ],
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount:
                            vm.following.length + (vm.hasMoreFollowing ? 1 : 0),
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          if (index == vm.following.length) {
                            return Center(
                              child: OutlinedButton(
                                onPressed: vm.loadMoreFollowing,
                                child: Text(l10n.loadMore),
                              ),
                            );
                          }
                          final entry = vm.following[index];
                          final p = entry.profile;
                          final title = (p?.name.isNotEmpty == true)
                              ? p!.name
                              : (p?.username ?? '#${entry.id}');
                          final handle = (p?.handle.isNotEmpty == true)
                              ? p!.handle
                              : (p?.username ?? '');
                          final avatarUrl = vm.resolveUrl(p?.iconUrl);
                          final isBusy = vm.unfollowingHandles.contains(handle);

                          return Card(
                            margin: EdgeInsets.zero,
                            child: ListTile(
                              leading: UserAvatar(
                                displayName: title,
                                imageUrl: avatarUrl,
                                headers: vm.headersForUrl(avatarUrl),
                                isExternal: p?.isExternal ?? false,
                              ),
                              title: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (entry.isPending) ...[
                                    const SizedBox(width: 6),
                                    Chip(
                                      label: Text(l10n.followPending),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  ],
                                ],
                              ),
                              subtitle: Text(
                                handle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: OutlinedButton(
                                onPressed: isBusy
                                    ? null
                                    : () => vm.unfollowEntry(entry),
                                child: Text(
                                  entry.isPending
                                      ? l10n.cancelFollowRequest
                                      : l10n.unfollow,
                                ),
                              ),
                              onTap: () => _openProfile(handle),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildBlocksTab(
    AppLocalizations l10n,
    ColorScheme colorScheme,
    FollowersViewModel vm,
  ) {
    return RefreshIndicator(
      onRefresh: vm.loadBlocks,
      child: vm.isLoadingBlocks && vm.blocks.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : vm.blocks.isEmpty
              ? ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Center(child: Text(l10n.noBlockedOrMuted)),
                  ],
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: vm.blocks.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final block = vm.blocks[index];
                    final p = block.profile;
                    final title = (p?.name.isNotEmpty == true)
                        ? p!.name
                        : (p?.username ?? '#${block.blockedProfileId}');
                    final handle = (p?.handle.isNotEmpty == true)
                        ? p!.handle
                        : (p?.username ?? '');
                    final avatarUrl = vm.resolveUrl(p?.iconUrl);
                    final isBusy = vm.deletingBlockIds.contains(block.id);

                    return Card(
                      margin: EdgeInsets.zero,
                      child: ListTile(
                        leading: UserAvatar(
                          displayName: title,
                          imageUrl: avatarUrl,
                          headers: vm.headersForUrl(avatarUrl),
                          isExternal: p?.isExternal ?? false,
                        ),
                        title: Text(title),
                        subtitle: Text(
                          '${block.isMute ? l10n.mutedLabel : l10n.blockedLabel} • $handle',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: OutlinedButton(
                          onPressed:
                              isBusy ? null : () => vm.deleteBlock(block.id),
                          child: Text(
                            block.isMute ? l10n.unmuteUser : l10n.unblockUser,
                          ),
                        ),
                        onTap: () => _openProfile(handle),
                      ),
                    );
                  },
                ),
    );
  }
}
