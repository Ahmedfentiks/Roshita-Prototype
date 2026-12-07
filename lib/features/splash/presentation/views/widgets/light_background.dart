import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

class LightBackground extends StatelessWidget {
  const LightBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final decorationScale = math.min(
      MediaQuery.sizeOf(context).width / 386,
      1.15,
    );

    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.surface, colors.authBackground],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            left: -110 * decorationScale,
            top: -120 * decorationScale,
            width: 252 * decorationScale,
            height: 252 * decorationScale,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: colors.shape,
                  width: 55 * decorationScale,
                ),
              ),
            ),
          ),
          Positioned(
            left: -106 * decorationScale,
            bottom: -118 * decorationScale,
            width: 248 * decorationScale,
            height: 248 * decorationScale,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.shape,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
