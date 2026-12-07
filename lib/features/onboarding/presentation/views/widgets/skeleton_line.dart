import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// Placeholder text line used inside the drawn illustrations.
class SkeletonLine extends StatelessWidget {
  const SkeletonLine({
    super.key,
    required this.width,
    this.height = 6,
    this.color,
  });

  final double width;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? context.colors.tintSoft,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );
  }
}
