import 'package:material_ui/material_ui.dart';

class LightboxImageItem {
  const LightboxImageItem({
    required this.url,
    this.headers,
    this.title,
    this.id,
  });

  final String url;
  final Map<String, String>? headers;
  final String? title;
  final int? id;
}

class ImageLightboxScreen extends StatefulWidget {
  const ImageLightboxScreen({
    super.key,
    required this.images,
    this.initialIndex = 0,
    this.onDelete,
  });

  final List<LightboxImageItem> images;
  final int initialIndex;
  final Future<bool> Function(LightboxImageItem item)? onDelete;

  static Future<void> open(
    BuildContext context, {
    required List<LightboxImageItem> images,
    int initialIndex = 0,
    Future<bool> Function(LightboxImageItem item)? onDelete,
  }) {
    if (images.isEmpty) return Future.value();
    return Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => ImageLightboxScreen(
          images: images,
          initialIndex: initialIndex.clamp(0, images.length - 1),
          onDelete: onDelete,
        ),
      ),
    );
  }

  @override
  State<ImageLightboxScreen> createState() => _ImageLightboxScreenState();
}

class _ImageLightboxScreenState extends State<ImageLightboxScreen> {
  late final PageController _pageController;
  late List<LightboxImageItem> _images;
  late int _currentIndex;
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _images = List.of(widget.images);
    _currentIndex = widget.initialIndex.clamp(0, _images.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _handleDelete() async {
    if (widget.onDelete == null || _isDeleting || _images.isEmpty) return;
    final item = _images[_currentIndex];
    setState(() => _isDeleting = true);
    final deleted = await widget.onDelete!(item);
    if (!mounted) return;
    setState(() => _isDeleting = false);

    if (deleted) {
      _images.removeAt(_currentIndex);
      if (_images.isEmpty) {
        Navigator.of(context).pop();
        return;
      }
      setState(() {
        if (_currentIndex >= _images.length) {
          _currentIndex = _images.length - 1;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _images[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        foregroundColor: Colors.white,
        title: Text(
          _images.length > 1
              ? '${_currentIndex + 1} / ${_images.length}'
              : (current.title ?? ''),
        ),
        actions: [
          if (widget.onDelete != null)
            IconButton(
              icon: _isDeleting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.delete_outline_rounded),
              onPressed: _isDeleting ? null : _handleDelete,
            ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: _images.length,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        itemBuilder: (context, index) {
          final item = _images[index];
          return InteractiveViewer(
            minScale: 0.8,
            maxScale: 4.0,
            child: Center(
              child: Image.network(
                item.url,
                headers: (item.headers != null && item.headers!.isNotEmpty)
                    ? item.headers
                    : null,
                fit: BoxFit.contain,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                },
                errorBuilder: (context, _, __) => const Icon(
                  Icons.broken_image_outlined,
                  color: Colors.white54,
                  size: 48,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
