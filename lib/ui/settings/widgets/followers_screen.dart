import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/settings/view_models/followers_viewmodel.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key, required this.viewModel});

  final FollowersViewModel viewModel;

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.acceptRequest.addListener(_onAcceptResult);
    widget.viewModel.loadRequests.run();
  }

  @override
  void didUpdateWidget(covariant FollowersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.acceptRequest.removeListener(_onAcceptResult);
      widget.viewModel.acceptRequest.addListener(_onAcceptResult);
      widget.viewModel.loadRequests.run();
    }
  }

  @override
  void dispose() {
    widget.viewModel.acceptRequest.removeListener(_onAcceptResult);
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.followers),
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          if (widget.viewModel.isLoading && widget.viewModel.requests.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () => widget.viewModel.loadRequests.runAsync(),
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Row(
                  children: [
                    Text(
                      l10n.openFollowRequests,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(width: 8),
                    Badge(
                      label: Text('${widget.viewModel.requests.length}'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (!widget.viewModel.isActivityPubEnabled)
                  Card(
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
                            child: Text(
                              l10n.enableActivityPubHint,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (widget.viewModel.requests.isEmpty)
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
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
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...widget.viewModel.requests.map((request) {
                    final isAccepting =
                        widget.viewModel.acceptingIds.contains(request.id);
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10.0),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colorScheme.primaryContainer,
                          child: Icon(
                            Icons.person_add_alt_1_rounded,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        title: Text(
                          request.actorIri,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: FilledButton.tonal(
                          onPressed: isAccepting
                              ? null
                              : () => widget.viewModel.acceptRequest
                                  .run(request.id),
                          child: isAccepting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(l10n.accept),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          );
        },
      ),
    );
  }
}
