import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';

class WorkoutCommentsWidget extends StatefulWidget {
  const WorkoutCommentsWidget({
    super.key,
    required this.replies,
    required this.isLoading,
    required this.isSubmitting,
    required this.onSubmit,
    required this.resolveUrl,
    required this.headersForUrl,
    this.canEditReply,
    this.canDeleteReply,
    this.onEditReply,
    this.onDeleteReply,
  });

  final List<WorkoutReply> replies;
  final bool isLoading;
  final bool isSubmitting;
  final Future<bool> Function(String content) onSubmit;
  final String? Function(String? path) resolveUrl;
  final Map<String, String>? Function(String? url) headersForUrl;
  final bool Function(WorkoutReply reply)? canEditReply;
  final bool Function(WorkoutReply reply)? canDeleteReply;
  final Future<bool> Function(int replyId, String newContent)? onEditReply;
  final Future<bool> Function(int replyId)? onDeleteReply;

  @override
  State<WorkoutCommentsWidget> createState() => _WorkoutCommentsWidgetState();
}

class _WorkoutCommentsWidgetState extends State<WorkoutCommentsWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _cleanHtml(String html) {
    return html
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();
  }

  String _getAuthorName(WorkoutReply reply) {
    if (reply.user != null) {
      final name = reply.user!.name.trim();
      if (name.isNotEmpty) return name;
      if (reply.user!.username.isNotEmpty) return reply.user!.username;
    }
    if (reply.actorName != null && reply.actorName!.trim().isNotEmpty) {
      return reply.actorName!.trim();
    }
    return 'User';
  }

  String? _getAuthorHandle(WorkoutReply reply) {
    final handle = reply.user?.handle.trim();
    if (handle != null && handle.isNotEmpty) return handle;
    final username = reply.user?.username.trim();
    if (username != null && username.isNotEmpty) return username;
    return null;
  }

  Future<void> _submit() async {
    final text = _controller.text.trim();
    if (text.isEmpty || widget.isSubmitting) return;
    final ok = await widget.onSubmit(text);
    if (ok && mounted) {
      _controller.clear();
    }
  }

  Future<void> _promptEdit(WorkoutReply reply) async {
    if (widget.onEditReply == null) return;
    final l10n = AppLocalizations.of(context)!;
    final editController =
        TextEditingController(text: _cleanHtml(reply.content));
    final updated = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.editComment),
        content: TextField(
          controller: editController,
          maxLines: 4,
          autofocus: true,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(editController.text.trim()),
            child: Text(l10n.saveProfile),
          ),
        ],
      ),
    );
    editController.dispose();
    if (updated != null && updated.isNotEmpty && mounted) {
      await widget.onEditReply!(reply.id, updated);
    }
  }

  Future<void> _confirmDelete(WorkoutReply reply) async {
    if (widget.onDeleteReply == null) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteComment),
        content: Text(l10n.deleteCommentConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.deleteComment),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await widget.onDeleteReply!(reply.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.isLoading && widget.replies.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else if (widget.replies.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                l10n?.noCommentsYet ??
                    'No comments yet. Be the first to comment!',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.replies.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final reply = widget.replies[index];
                final authorName = _getAuthorName(reply);
                final handle = _getAuthorHandle(reply);
                final rawAvatar = reply.avatarUrl ?? reply.user?.iconUrl;
                final avatarUrl = widget.resolveUrl(rawAvatar);
                final content = _cleanHtml(reply.content);
                final canEdit = widget.onEditReply != null &&
                    (widget.canEditReply?.call(reply) ?? false);
                final canDelete = widget.onDeleteReply != null &&
                    (widget.canDeleteReply?.call(reply) ?? false);

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: handle != null
                          ? () => context.push(Routes.userProfile(handle))
                          : null,
                      child: UserAvatar(
                        displayName: authorName,
                        imageUrl: avatarUrl,
                        headers: widget.headersForUrl(avatarUrl),
                        radius: 14,
                        isExternal: reply.user?.isExternal ?? false,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: handle != null
                                        ? () => context
                                            .push(Routes.userProfile(handle))
                                        : null,
                                    child: Text(
                                      authorName,
                                      style:
                                          theme.textTheme.labelLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                if (canEdit || canDelete)
                                  PopupMenuButton<String>(
                                    padding: EdgeInsets.zero,
                                    iconSize: 18,
                                    icon: const Icon(Icons.more_horiz_rounded),
                                    onSelected: (value) {
                                      if (value == 'edit') {
                                        _promptEdit(reply);
                                      } else if (value == 'delete') {
                                        _confirmDelete(reply);
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      if (canEdit)
                                        PopupMenuItem(
                                          value: 'edit',
                                          child: Text(
                                            l10n?.editComment ?? 'Edit comment',
                                          ),
                                        ),
                                      if (canDelete)
                                        PopupMenuItem(
                                          value: 'delete',
                                          child: Text(
                                            l10n?.deleteComment ??
                                                'Delete comment',
                                            style: TextStyle(
                                              color: colorScheme.error,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(content, style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: l10n?.addComment ?? 'Add a comment...',
                    isDense: true,
                    filled: true,
                    fillColor: colorScheme.surface,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _submit(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                icon: widget.isSubmitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send, size: 18),
                onPressed: widget.isSubmitting ? null : _submit,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
