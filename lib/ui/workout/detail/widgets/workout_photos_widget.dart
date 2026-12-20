import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/workout_attachment/workout_attachment.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/ui/image_lightbox_screen.dart';

class WorkoutPhotosWidget extends StatelessWidget {
  const WorkoutPhotosWidget({
    super.key,
    required this.photos,
    required this.canEdit,
    required this.isUploading,
    required this.deletingIds,
    required this.resolveUrl,
    required this.headersForUrl,
    required this.onUploadPhotos,
    required this.onDeletePhoto,
  });

  static const int maxPhotos = 10;
  static const int maxImageBytes = 10 * 1024 * 1024;
  static const Set<String> allowedExtensions = {'png', 'jpg', 'jpeg', 'gif'};

  final List<WorkoutAttachment> photos;
  final bool canEdit;
  final bool isUploading;
  final Set<int> deletingIds;
  final String? Function(String? path) resolveUrl;
  final Map<String, String>? Function(String? url) headersForUrl;
  final Future<void> Function(List<PlatformFile> files) onUploadPhotos;
  final Future<bool> Function(int attachmentId) onDeletePhoto;

  Future<void> _pickPhotos(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final errorColor = Theme.of(context).colorScheme.error;

    final remaining = maxPhotos - photos.length;
    if (remaining <= 0) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.photoLimitExceeded),
          backgroundColor: errorColor,
        ),
      );
      return;
    }

    final files = await FilePicker.pickFiles(
      type: FileType.image,
    );
    if (files.isEmpty) return;

    if (files.length > remaining) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.photoLimitExceeded),
          backgroundColor: errorColor,
        ),
      );
      return;
    }

    for (final file in files) {
      final ext = file.name.split('.').last.toLowerCase();
      final bytes = await file.readAsBytes();
      if (!allowedExtensions.contains(ext) || bytes.length > maxImageBytes) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.photoTooLarge),
            backgroundColor: errorColor,
          ),
        );
        return;
      }
    }

    await onUploadPhotos(files);
  }

  Future<bool> _confirmAndDelete(
    BuildContext context,
    int attachmentId,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePhoto),
        content: Text(l10n.deletePhotoConfirm),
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
            child: Text(l10n.deletePhoto),
          ),
        ],
      ),
    );
    if (confirmed != true) return false;
    return onDeletePhoto(attachmentId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final lightboxItems = <LightboxImageItem>[];
    for (final photo in photos) {
      final url = resolveUrl(photo.url);
      if (url != null) {
        lightboxItems.add(
          LightboxImageItem(
            id: photo.id,
            url: url,
            headers: headersForUrl(url),
            title: photo.filename,
          ),
        );
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                '${l10n.photos} (${photos.length}/$maxPhotos)',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const Spacer(),
              if (canEdit && photos.length < maxPhotos)
                FilledButton.tonalIcon(
                  onPressed: isUploading ? null : () => _pickPhotos(context),
                  icon: isUploading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add_a_photo_outlined, size: 18),
                  label: Text(l10n.addPhotos),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (photos.isEmpty)
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.photo_library_outlined,
                      size: 40,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.photos,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 4 / 3,
              ),
              itemCount: photos.length,
              itemBuilder: (context, index) {
                final photo = photos[index];
                final url = resolveUrl(photo.url);
                final isDeleting =
                    photo.id != null && deletingIds.contains(photo.id);

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: url == null
                            ? null
                            : () => ImageLightboxScreen.open(
                                  context,
                                  images: lightboxItems,
                                  initialIndex: index,
                                  onDelete: canEdit
                                      ? (item) async {
                                          if (item.id == null) return false;
                                          return _confirmAndDelete(
                                            context,
                                            item.id!,
                                          );
                                        }
                                      : null,
                                ),
                        child: url == null
                            ? Container(
                                color: colorScheme.surfaceContainerHighest)
                            : Image.network(
                                url,
                                headers: headersForUrl(url),
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: colorScheme.surfaceContainerHighest,
                                  child:
                                      const Icon(Icons.broken_image_outlined),
                                ),
                              ),
                      ),
                    ),
                    if (canEdit && photo.id != null)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Material(
                          color: Colors.black54,
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: isDeleting
                                ? null
                                : () => _confirmAndDelete(context, photo.id!),
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: isDeleting
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.delete_outline_rounded,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}
