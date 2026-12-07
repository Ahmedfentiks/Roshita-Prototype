import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';

/// Profile picture, with a neutral placeholder for anyone without a photo.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.size, this.imagePath});

  final double size;

  /// An asset path.
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.userBubble,
      foregroundImage: imagePath == null ? null : AssetImage(imagePath!),
      child: imagePath == null
          ? Icon(Icons.person, size: size * 0.66, color: AppColors.white)
          : null,
    );
  }
}
