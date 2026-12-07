import 'package:flutter/material.dart';

/// Lets a horizontal swipe move to the next or previous tab of a home, like
/// the navigation bar does. Wrap the whole screen, bar included, so that the
/// swipe works from anywhere on it. It follows the reading direction: in
/// Arabic, swiping right goes to the next tab.
///
/// It only watches the touches, so lists, buttons and the like keep working.
/// A swipe is ignored when it scrolls something sideways, such as a row of
/// shortcuts, or when it is mostly vertical.
class SwipeBetweenTabs<T> extends StatefulWidget {
  const SwipeBetweenTabs({
    super.key,
    required this.tabs,
    required this.current,
    required this.onSelected,
    required this.child,
  });

  /// The shortest swipe, in logical pixels.
  static const minDistance = 64.0;

  /// A swipe slower than this (logical pixels a second) is a drag, not a swipe.
  static const minVelocity = 250.0;

  /// The tabs in the order of the navigation bar.
  final List<T> tabs;
  final T current;
  final ValueChanged<T> onSelected;
  final Widget child;

  @override
  State<SwipeBetweenTabs<T>> createState() => _SwipeBetweenTabsState<T>();
}

class _SwipeBetweenTabsState<T> extends State<SwipeBetweenTabs<T>> {
  int? _pointer;
  late Offset _start;
  late Duration _startedAt;

  /// Set when something inside the page scrolled sideways during the touch.
  var _scrolledSideways = false;

  void _onDown(PointerDownEvent event) {
    // The first finger only: a pinch or two finger scroll is not a swipe.
    if (_pointer != null) {
      _pointer = -1;
      return;
    }
    _pointer = event.pointer;
    _start = event.position;
    _startedAt = event.timeStamp;
    _scrolledSideways = false;
  }

  void _onUp(PointerUpEvent event) {
    final tracked = _pointer == event.pointer;
    _pointer = null;
    if (!tracked || _scrolledSideways) return;

    final delta = event.position - _start;
    final seconds = (event.timeStamp - _startedAt).inMicroseconds / 1e6;
    if (delta.dx.abs() < SwipeBetweenTabs.minDistance ||
        delta.dx.abs() < delta.dy.abs() * 2 ||
        seconds <= 0 ||
        delta.dx.abs() / seconds < SwipeBetweenTabs.minVelocity) {
      return;
    }
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // Swiping against the reading direction reveals the next tab.
    final forward = rtl ? delta.dx > 0 : delta.dx < 0;
    final index = widget.tabs.indexOf(widget.current) + (forward ? 1 : -1);
    if (index >= 0 && index < widget.tabs.length) {
      widget.onSelected(widget.tabs[index]);
    }
  }

  void _onCancel(PointerCancelEvent event) {
    if (_pointer == event.pointer) _pointer = null;
  }

  @override
  Widget build(BuildContext context) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: _onDown,
    onPointerUp: _onUp,
    onPointerCancel: _onCancel,
    child: NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.axis == Axis.horizontal) {
          _scrolledSideways = true;
        }
        return false;
      },
      child: widget.child,
    ),
  );
}
