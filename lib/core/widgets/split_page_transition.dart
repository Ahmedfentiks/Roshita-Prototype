import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A page transition that splits the screen into a left and a right half.
///
/// Going forward, the page being left breaks down the middle and its two halves
/// move out to the edges, while the halves of the new page come in from the
/// middle in their place. Going back plays the same thing in reverse. Each half
/// of the screen is a belt: what moves out at one end is replaced by the new
/// page at the other, so nothing is ever drawn twice or left blank.
///
/// The page is drawn once into a snapshot, and the snapshot is cut in two while
/// the animation runs, so a complicated page costs no more than a simple one.
/// The page cannot be used during the half second it moves. There is no effect
/// when the device asks for less motion.
class SplitPageTransitionsBuilder extends PageTransitionsBuilder {
  const SplitPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return SplitTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

/// Moves [child] in with [animation] as a page coming in, and out with
/// [secondaryAnimation] as the page another one covers.
class SplitTransition extends StatelessWidget {
  const SplitTransition({
    super.key,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  /// 0 before the page is shown and 1 once it is.
  final Animation<double> animation;

  /// 0 while the page is on top and 1 once another page covers it.
  final Animation<double> secondaryAnimation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return _SplitHalves(
      animation: secondaryAnimation,
      isLeaving: true,
      child: _SplitHalves(animation: animation, isLeaving: false, child: child),
    );
  }
}

class _SplitHalves extends StatefulWidget {
  const _SplitHalves({
    required this.animation,
    required this.isLeaving,
    required this.child,
  });

  final Animation<double> animation;
  final bool isLeaving;
  final Widget child;

  @override
  State<_SplitHalves> createState() => _SplitHalvesState();
}

class _SplitHalvesState extends State<_SplitHalves> {
  final _controller = SnapshotController();
  late _SplitPainter _painter;

  @override
  void initState() {
    super.initState();
    _painter = _newPainter();
    widget.animation.addStatusListener(_onStatus);
    _onStatus(widget.animation.status);
  }

  _SplitPainter _newPainter() =>
      _SplitPainter(animation: widget.animation, isLeaving: widget.isLeaving);

  @override
  void didUpdateWidget(_SplitHalves oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation != widget.animation) {
      oldWidget.animation.removeStatusListener(_onStatus);
      widget.animation.addStatusListener(_onStatus);
      _painter.dispose();
      _painter = _newPainter();
      _onStatus(widget.animation.status);
    }
  }

  /// Only a page on the move is a picture. At rest it is the page itself.
  void _onStatus(AnimationStatus status) {
    _controller.allowSnapshotting =
        status == AnimationStatus.forward || status == AnimationStatus.reverse;
  }

  @override
  void dispose() {
    widget.animation.removeStatusListener(_onStatus);
    _painter.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SnapshotWidget(
    controller: _controller,
    mode: SnapshotMode.permissive,
    painter: _painter,
    child: widget.child,
  );
}

/// Draws the snapshot as two halves, each clipped to its half of the screen.
class _SplitPainter extends SnapshotPainter {
  _SplitPainter({required this.animation, required this.isLeaving}) {
    animation.addListener(notifyListeners);
  }

  final Animation<double> animation;

  /// Whether this is the page that is being left, which moves out, and not the
  /// page that is coming in, which moves in.
  final bool isLeaving;

  @override
  void paint(
    PaintingContext context,
    Offset offset,
    Size size,
    PaintingContextCallback painter,
  ) => painter(context, offset);

  @override
  void paintSnapshot(
    PaintingContext context,
    Offset offset,
    Size size,
    ui.Image image,
    Size sourceSize,
    double pixelRatio,
  ) {
    final t = Curves.easeInOutCubic.transform(animation.value);
    final half = size.width / 2;
    final sourceHalf = sourceSize.width / 2;
    final paint = Paint()..filterQuality = FilterQuality.medium;

    void draw({required bool left, required double from}) {
      final slot = Rect.fromLTWH(
        offset.dx + (left ? 0 : half),
        offset.dy,
        half,
        size.height,
      );
      final source = Rect.fromLTWH(
        left ? 0 : sourceHalf,
        0,
        sourceHalf,
        sourceSize.height,
      );
      final target = Rect.fromLTWH(
        offset.dx + from,
        offset.dy,
        half,
        size.height,
      );
      // A half that is out of its side of the screen is not drawn.
      if (!target.overlaps(slot)) return;
      context.canvas
        ..save()
        ..clipRect(slot)
        ..drawImageRect(image, source, target, paint)
        ..restore();
    }

    if (isLeaving) {
      draw(left: true, from: -t * half);
      draw(left: false, from: half + t * half);
    } else {
      draw(left: true, from: (1 - t) * half);
      draw(left: false, from: t * half);
    }
  }

  @override
  bool shouldRepaint(covariant _SplitPainter oldPainter) =>
      oldPainter.animation != animation || oldPainter.isLeaving != isLeaving;

  @override
  void dispose() {
    animation.removeListener(notifyListeners);
    super.dispose();
  }
}
