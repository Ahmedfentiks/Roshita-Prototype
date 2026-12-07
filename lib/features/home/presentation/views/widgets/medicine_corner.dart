import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/widgets/app_icon.dart';

/// The pills in a gradient circle that decorate the medication card and the
/// about screen.
class MedicineCorner extends StatelessWidget {
  const MedicineCorner({super.key, this.size = 100, this.gradient});

  final double size;

  /// Defaults to the medication card colors of the theme.
  final List<Color>? gradient;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: gradient ?? [colors.medicineStart, colors.medicineEnd],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AppIcon(
            data: const AppIconData.svg(AssetsData.medicineIcon),
            size: size * 0.4,
            // The drawn navy would disappear on the dark gradient.
            color: isDark ? colors.textSecondary : null,
          ),
          Positioned(
            top: size * 0.17,
            right: size * 0.2,
            child: CustomPaint(
              size: Size.square(size * 0.16),
              painter: _SparkPainter(colors.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _SparkPainter extends CustomPainter {
  const _SparkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    canvas
      ..drawLine(Offset(w * 0.05, w * 0.45), Offset(w * 0.15, 0), paint)
      ..drawLine(Offset(w * 0.4, w * 0.65), Offset(w * 0.8, w * 0.25), paint)
      ..drawLine(Offset(w * 0.55, w * 0.95), Offset(w, w * 0.85), paint);
  }

  @override
  bool shouldRepaint(_SparkPainter oldDelegate) => oldDelegate.color != color;
}
