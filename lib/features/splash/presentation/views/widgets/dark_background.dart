import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_background.dart';

/// The dark design: a flat background with two solid circles. The sizes were
/// measured on its 390 wide frame.
class DarkBackground extends StatelessWidget {
  const DarkBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final unit = AppBackgroundPainter.unitFor(MediaQuery.sizeOf(context));
    final colors = context.colors;
    Widget circle(double diameter) => DecoratedBox(
      decoration: BoxDecoration(shape: BoxShape.circle, color: colors.shape),
      child: SizedBox.square(dimension: diameter * unit),
    );

    return ColoredBox(
      color: colors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(left: -136 * unit, top: -126 * unit, child: circle(250)),
          Positioned(
            left: -165 * unit,
            bottom: -153.5 * unit,
            child: circle(350),
          ),
          child,
        ],
      ),
    );
  }
}
