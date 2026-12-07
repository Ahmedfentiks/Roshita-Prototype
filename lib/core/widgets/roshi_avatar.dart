import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/assets_data.dart';

/// The Roshi assistant robot on a soft blue circle.
class RoshiAvatar extends StatelessWidget {
  const RoshiAvatar({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.main2, AppColors.userBubble],
        ),
      ),
      child: Image.asset(AssetsData.roshiRobot, excludeFromSemantics: true),
    );
  }
}
