import 'package:flutter/material.dart';

class SplashIcon extends StatelessWidget {
  const SplashIcon({
    super.key,
    required this.viewport,
    required this.height,
    required this.logoScale,
    required this.controller,
    required this.entrance,
    required this.placement,
  });

  static const logoImage = AssetImage(
    'assets/splash/images/roshita_logo_clean.png',
  );
  static const magnifierImage = AssetImage(
    'assets/splash/images/magnifying_glass.png',
  );

  // The frame uses the original app icon's dimensions and corner radius.
  static const _iconSize = Size(1706, 1709);
  static const _iconCornerRadius = 346.0;
  static const _paperOrigin = Offset(150, 74);
  static const _paperScale = 1.72;

  // Asset positions are measured in the paper's coordinate space.
  static const _paperSize = Size(829, 892);
  static const _glassSize = Size(691, 768);
  static const _lensCenter = Offset(269.5, 269.8);
  static const _lensOnPaper = Offset(399, 460);
  static const _landedScale = 0.94;

  final Size viewport;
  final double height;
  final Animation<double> logoScale;
  final AnimationController controller;
  final Animation<double> entrance;
  final Animation<double> placement;

  @override
  Widget build(BuildContext context) {
    final scale = height / _iconSize.height;
    final iconWidth = _iconSize.width * scale;
    final paperScale = _paperScale * scale;
    final paper = (_paperOrigin * scale) & (_paperSize * paperScale);
    final glass =
        (paper.topLeft +
            (_lensOnPaper - _lensCenter * _landedScale) * paperScale) &
        (_glassSize * (paperScale * _landedScale));

    // Position the entire lens and handle beyond the upper-right corner.
    final offscreen = Offset(
      (viewport.width + iconWidth) / 2 - glass.left + 32,
      -viewport.height / 2 - glass.bottom - 32,
    );
    final lensAlignment = Alignment(
      2 * _lensCenter.dx / _glassSize.width - 1,
      2 * _lensCenter.dy / _glassSize.height - 1,
    );

    return SizedBox(
      width: iconWidth,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ScaleTransition(
              scale: logoScale,
              child: DecoratedBox(
                key: const ValueKey('splash-icon-frame'),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    _iconCornerRadius * scale,
                  ),
                  gradient: const RadialGradient(
                    center: Alignment(0.12, 0.1),
                    radius: 0.72,
                    colors: [
                      Color(0xFF175388),
                      Color(0xFF144777),
                      Color(0xFF153E65),
                    ],
                    stops: [0, 0.72, 1],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x29133E69),
                      blurRadius: height * 0.085,
                      offset: Offset(0, height * 0.036),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned.fromRect(
                      rect: paper,
                      child: const Image(
                        key: ValueKey('splash-logo'),
                        image: logoImage,
                        filterQuality: FilterQuality.medium,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fromRect(
            rect: glass,
            child: AnimatedBuilder(
              animation: controller,
              child: const Image(
                key: ValueKey('splash-magnifier'),
                image: magnifierImage,
                filterQuality: FilterQuality.medium,
                excludeFromSemantics: true,
              ),
              builder: (context, child) {
                final approach = entrance.value;
                final settle = Curves.easeOutCubic.transform(placement.value);
                final rebound = Curves.easeOutBack.transform(placement.value);
                final landingOffset = Offset(13 * paperScale, -15 * paperScale);
                final offset =
                    Offset.lerp(offscreen, landingOffset, approach)! -
                    landingOffset * rebound;

                return Transform.translate(
                  offset: offset,
                  child: Transform.rotate(
                    alignment: lensAlignment,
                    angle: -0.16 + 0.185 * approach - 0.025 * settle,
                    child: Transform.scale(
                      alignment: lensAlignment,
                      scale: 0.92 + 0.108 * approach - 0.028 * settle,
                      child: child,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
