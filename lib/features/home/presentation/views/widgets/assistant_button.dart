import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';

/// Roshi peeking in from the edge of the screen, with an arc behind it.
class AssistantButton extends StatelessWidget {
  const AssistantButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Tooltip(
      message: context.l10n.openAssistant,
      child: InkResponse(
        onTap: () => context.push(AppRouter.chatPath),
        child: SizedBox.square(
          dimension: 84,
          child: CustomPaint(
            painter: _ArcPainter(color: context.colors.accent, flip: isRtl),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Image.asset(AssetsData.roshiRobot),
            ),
          ),
        ),
      ),
    );
  }
}

/// Places the button flush against the screen edge at the end of a line.
class ScreenEdgeFabLocation extends FloatingActionButtonLocation {
  const ScreenEdgeFabLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) {
    final x = geometry.textDirection == TextDirection.rtl
        ? 0.0
        : geometry.scaffoldSize.width - geometry.floatingActionButtonSize.width;
    final y =
        geometry.contentBottom - geometry.floatingActionButtonSize.height - 24;
    return Offset(x, y);
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter({required this.color, required this.flip});

  final Color color;
  final bool flip;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawArc(
      (Offset.zero & size).deflate(1),
      flip ? math.pi * 0.6 : -math.pi * 0.4,
      math.pi * 0.8,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.flip != flip;
}
