import 'dart:math' as math;
import 'dart:typed_data';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';

class AvatarCropDialog extends StatefulWidget {
  const AvatarCropDialog({
    super.key,
    required this.imageBytes,
  });

  final Uint8List imageBytes;

  static Future<Uint8List?> show(
    BuildContext context, {
    required Uint8List imageBytes,
  }) {
    return showDialog<Uint8List>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AvatarCropDialog(imageBytes: imageBytes),
    );
  }

  @override
  State<AvatarCropDialog> createState() => _AvatarCropDialogState();
}

class _AvatarCropDialogState extends State<AvatarCropDialog> {
  final CropController _controller = CropController();
  bool _isReady = false;
  bool _isCropping = false;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final viewportSize = math.min(screenWidth - 64, 320.0);

    return AlertDialog(
      title: Text(l10n.cropAvatarTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: viewportSize,
              height: viewportSize,
              child: Crop(
                image: widget.imageBytes,
                controller: _controller,
                withCircleUi: true,
                interactive: true,
                fixCropRect: true,
                baseColor: Colors.black,
                maskColor: Colors.black.withValues(alpha: 0.55),
                progressIndicator: const Center(
                  child: CircularProgressIndicator(),
                ),
                onStatusChanged: (status) {
                  if (!mounted) return;
                  setState(() {
                    _isReady = status == CropStatus.ready ||
                        status == CropStatus.cropping;
                    if (status != CropStatus.cropping) {
                      _isCropping = false;
                    }
                  });
                },
                onCropped: (result) {
                  if (!mounted) return;
                  switch (result) {
                    case CropSuccess(:final croppedImage):
                      Navigator.of(context).pop(croppedImage);
                    case CropFailure(:final cause):
                      setState(() {
                        _isCropping = false;
                        _errorMessage = cause.toString();
                      });
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage ?? l10n.cropAvatarHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: _errorMessage != null
                      ? colorScheme.error
                      : colorScheme.onSurfaceVariant,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isCropping ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: (!_isReady || _isCropping)
              ? null
              : () {
                  setState(() {
                    _isCropping = true;
                    _errorMessage = null;
                  });
                  _controller.crop();
                },
          child: _isCropping
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.cropAndUpload),
        ),
      ],
    );
  }
}
