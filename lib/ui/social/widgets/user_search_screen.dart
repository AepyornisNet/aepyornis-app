import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/social/view_models/user_search_viewmodel.dart';

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key, required this.viewModel});

  final UserSearchViewModel viewModel;

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onToggleFollow(ActivityPubProfileSummary profile) async {
    final err = await widget.viewModel.toggleFollow(profile);
    if (err != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.searchUsers),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.searchUsersHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          widget.viewModel.search('');
                          setState(() {});
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: widget.viewModel.search,
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: widget.viewModel,
              builder: (context, _) {
                final vm = widget.viewModel;
                if (vm.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (vm.errorMessage != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        vm.errorMessage!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.error),
                      ),
                    ),
                  );
                }

                if (vm.lastQuery.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.searchUsersHint,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                  );
                }

                if (vm.results.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.noUsersFound,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: vm.results.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final profile = vm.results[index];
                    final avatarUrl = vm.resolveUrl(profile.iconUrl);
                    final handleKey = profile.handle.isNotEmpty
                        ? profile.handle
                        : profile.username;
                    final isBusy = vm.togglingFollowHandles.contains(handleKey);

                    return Card(
                      margin: EdgeInsets.zero,
                      child: ListTile(
                        leading: UserAvatar(
                          displayName: profile.displayName,
                          imageUrl: avatarUrl,
                          headers: vm.headersForUrl(avatarUrl),
                          isExternal: profile.isExternal,
                        ),
                        title: Text(
                          profile.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.handle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (profile.bio.isNotEmpty)
                              Text(
                                profile.bio,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                              ),
                          ],
                        ),
                        trailing: profile.isOwn
                            ? null
                            : _buildFollowButton(l10n, profile, isBusy),
                        onTap: () {
                          if (handleKey.isNotEmpty) {
                            context.push(Routes.userProfile(handleKey));
                          }
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFollowButton(
    AppLocalizations l10n,
    ActivityPubProfileSummary profile,
    bool isBusy,
  ) {
    if (isBusy) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    if (profile.isApprovedFollow) {
      return FilledButton.tonal(
        onPressed: () => _onToggleFollow(profile),
        child: Text(l10n.followingStatus),
      );
    }
    if (profile.isPendingFollow) {
      return OutlinedButton(
        onPressed: () => _onToggleFollow(profile),
        child: Text(l10n.followPending),
      );
    }
    return FilledButton(
      onPressed: () => _onToggleFollow(profile),
      child: Text(l10n.follow),
    );
  }
}
