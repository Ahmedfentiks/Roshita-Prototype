import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An icon from either an [IconData] or one of the design's SVG assets.
@immutable
class AppIconData {
  const AppIconData(IconData this.icon) : asset = null;

  const AppIconData.svg(String this.asset) : icon = null;

  final IconData? icon;
  final String? asset;
}

class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.data,
    required this.size,
    this.color,
  });

  final AppIconData data;
  final double size;

  /// Null keeps the colors drawn in an SVG.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final asset = data.asset;
    if (asset == null) return Icon(data.icon, size: size, color: color);
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      excludeFromSemantics: true,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}
