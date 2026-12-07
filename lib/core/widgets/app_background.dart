import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// Decorative shapes painted behind a screen.
enum BackgroundDecoration {
  none,

  /// A shape in the top right corner.
  topShape,

  /// Shapes in the top right and bottom left corners.
  corners,

  /// The layered header of the home dashboard.
  home,
}

/// Draws the shapes of the design, traced on its 390 x 844 frames.
class AppBackgroundPainter extends CustomPainter {
  const AppBackgroundPainter({
    required this.decoration,
    required this.palette,
    this.mirrored = false,
  });

  static const _designWidth = 390.0;

  final BackgroundDecoration decoration;
  final AppPalette palette;

  /// Flips the shapes for right to left layouts, away from the back button.
  final bool mirrored;

  /// Size of one design unit. It follows the width on phones and stops growing
  /// on tablets and in landscape, so the shapes never swallow the screen.
  static double unitFor(Size size) =>
      math.min(math.min(size.width, 480), size.height * 0.6) / _designWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (decoration == BackgroundDecoration.none) return;
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final unit = unitFor(size);
    final shape = Paint()..color = palette.shape;

    if (decoration == BackgroundDecoration.home) {
      _paintHome(canvas, size, unit);
      return;
    }
    _inCorner(canvas, unit, Offset(size.width - _designWidth * unit, 0), () {
      canvas.drawPath(
        Path()
          ..moveTo(224, 0)
          ..cubicTo(226, 34, 262, 50, 284, 75)
          ..cubicTo(306, 100, 312, 115, 327, 135)
          ..cubicTo(340, 156, 362, 162, 390, 155)
          ..lineTo(390, 0)
          ..close(),
        shape,
      );
    });
    if (decoration == BackgroundDecoration.corners) {
      _inCorner(canvas, unit, Offset(0, size.height), () {
        canvas.drawPath(
          Path()
            ..moveTo(0, -78)
            ..cubicTo(25, -85, 60, -82, 72, -66)
            ..cubicTo(84, -51, 84, -29, 83, 0)
            ..lineTo(0, 0)
            ..close(),
          shape,
        );
      });
    }
  }

  void _paintHome(Canvas canvas, Size size, double unit) {
    final soft = Paint()..color = palette.tint;
    _inCorner(canvas, unit, Offset.zero, () {
      canvas.drawPath(
        Path()
          ..moveTo(210, 0)
          ..cubicTo(205, 46, 160, 54, 120, 74)
          ..cubicTo(86, 93, 60, 128, 0, 119)
          ..lineTo(0, 0)
          ..close(),
        soft,
      );
    });
    _inCorner(canvas, unit, Offset(size.width - _designWidth * unit, 0), () {
      canvas
        ..drawCircle(const Offset(352, 142), 56, soft)
        ..drawPath(
          Path()
            ..moveTo(222, 0)
            ..cubicTo(214, 14, 198, 32, 203, 52)
            ..cubicTo(208, 86, 224, 98, 252, 110)
            ..cubicTo(290, 126, 308, 130, 330, 148)
            ..cubicTo(346, 164, 370, 168, 390, 162)
            ..lineTo(390, 0)
            ..close(),
          Paint()..color = palette.shape,
        );
    });
  }

  /// Runs [draw] in design units measured from [origin].
  void _inCorner(Canvas canvas, double unit, Offset origin, VoidCallback draw) {
    canvas
      ..save()
      ..translate(origin.dx, origin.dy)
      ..scale(unit);
    draw();
    canvas.restore();
  }

  @override
  bool shouldRepaint(AppBackgroundPainter oldDelegate) =>
      oldDelegate.decoration != decoration ||
      oldDelegate.palette != palette ||
      oldDelegate.mirrored != mirrored;
}
