import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/outline_pill_button.dart';
import 'package:roshita/core/widgets/user_avatar.dart';

class PhotoEditor extends StatelessWidget {
  const PhotoEditor({super.key, this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Stack(
            children: [
              UserAvatar(size: 128, imagePath: imagePath),
              PositionedDirectional(
                end: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: context.colors.primary,
                  child: Icon(
                    Icons.photo_camera_outlined,
                    size: 20,
                    color: context.colors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: OutlinePillButton(
            label: context.l10n.changePhoto,
            minHeight: 40,
            textStyle: Styles.smallParagraphSemiBold,
            onPressed: context.showComingSoon,
          ),
        ),
      ],
    );
  }
}
