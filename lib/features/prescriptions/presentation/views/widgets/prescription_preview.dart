import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/photo_files.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/show_photo_viewer.dart';

/// The scanned prescription, in the proportions of the design. The user's own
/// photo is cropped to fit, so tapping it shows the whole picture.
class PrescriptionPreview extends StatelessWidget {
  const PrescriptionPreview({super.key, this.imagePath, this.bottomCover = 0});

  static const aspectRatio = 326 / 192;

  final String? imagePath;

  /// How much of the lower edge something else lies over.
  final double bottomCover;

  @override
  Widget build(BuildContext context) {
    final path = imagePath;
    final isPhoto = path != null && isUserPhoto(path);
    final placeholder = ColoredBox(
      color: context.colors.tintSoft,
      child: Icon(
        Icons.description_outlined,
        size: 48,
        color: context.colors.textMuted,
      ),
    );

    final preview = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: path == null
            ? placeholder
            : Image(
                image: isPhoto
                    // This small box does not need every pixel of a photo.
                    ? ResizeImage(localPhotoProvider(path), width: 1080)
                    : AssetImage(path),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
    if (!isPhoto) return preview;

    return Semantics(
      button: true,
      label: context.l10n.viewPhoto,
      child: GestureDetector(
        onTap: () => showPhotoViewer(context, localPhotoProvider(path)),
        child: Stack(
          children: [
            preview,
            PositionedDirectional(
              end: 8,
              bottom: bottomCover + 8,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: context.colors.surface,
                child: Icon(
                  Icons.zoom_out_map,
                  size: 20,
                  color: context.colors.accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
