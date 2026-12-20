import 'package:material_ui/material_ui.dart';

/// Displays a user's avatar image with initials fallback and optional
/// ActivityPub remote indicator badge.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.displayName,
    this.imageUrl,
    this.headers,
    this.radius = 20,
    this.isExternal = false,
  });

  final String displayName;
  final String? imageUrl;
  final Map<String, String>? headers;
  final double radius;
  final bool isExternal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final trimmedName = displayName.trim();
    final initial = trimmedName.isNotEmpty
        ? trimmedName.characters.first.toUpperCase()
        : '?';
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;

    final avatar = CircleAvatar(
      radius: radius,
      backgroundColor: colorScheme.primaryContainer,
      backgroundImage: hasImage
          ? NetworkImage(
              imageUrl!,
              headers:
                  (headers != null && headers!.isNotEmpty) ? headers : null,
            )
          : null,
      child: hasImage
          ? null
          : Text(
              initial,
              style: TextStyle(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.8,
              ),
            ),
    );

    if (!isExternal) return avatar;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.public,
              size: radius * 0.55,
              color: colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
