import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Centers [child] and stops it from stretching on tablets and in landscape.
class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});

  static const maxWidth = 480.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      heightFactor: 1,
      child: _MaxWidthBox(
        child: SizedBox(width: double.infinity, child: child),
      ),
    );
  }
}

/// A width limit that also measures its child at that width. A [ConstrainedBox]
/// measures at the full width, where text takes fewer lines, so a footer sized
/// from that height overflows.
class _MaxWidthBox extends SingleChildRenderObjectWidget {
  const _MaxWidthBox({required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderMaxWidthBox();
}

class _RenderMaxWidthBox extends RenderConstrainedBox {
  _RenderMaxWidthBox()
    : super(
        additionalConstraints: const BoxConstraints(
          maxWidth: ContentWidth.maxWidth,
        ),
      );

  @override
  double computeMinIntrinsicHeight(double width) =>
      super.computeMinIntrinsicHeight(math.min(width, ContentWidth.maxWidth));

  @override
  double computeMaxIntrinsicHeight(double width) =>
      super.computeMaxIntrinsicHeight(math.min(width, ContentWidth.maxWidth));
}
