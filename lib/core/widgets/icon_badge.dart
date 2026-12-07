import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_icon.dart';

/// An icon centered on a tinted circle.
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    this.size = 36,
    this.iconSize,
    this.color,
    this.backgroundColor,
  });

  final AppIconData icon;
  final double size;
  final double? iconSize;
  final Color? color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.tint,
        shape: BoxShape.circle,
      ),
      child: AppIcon(
        data: icon,
        size: iconSize ?? size * 0.58,
        color: color ?? context.colors.accent,
      ),
    );
  }
}
