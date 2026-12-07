import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';

class PhotoViewer extends StatelessWidget {
  const PhotoViewer({super.key, required this.photo});

  final ImageProvider photo;

  @override
  Widget build(BuildContext context) {
    // Black behind the photo in both themes.
    return Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 6,
                child: Image(
                  image: photo,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 8,
              end: 8,
              child: IconButton.filled(
                tooltip: context.l10n.close,
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
