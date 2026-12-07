import 'package:flutter/material.dart';

/// Shows the page of the current tab. Changing tab slides the whole page out
/// to one side and the new one in from the other, together and a full width,
/// as WhatsApp does. A later tab comes in from the end side. There is no slide
/// when the device asks for less motion.
class TabSwitcher<T> extends StatefulWidget {
  const TabSwitcher({
    super.key,
    required this.tabs,
    required this.current,
    required this.child,
  });

  static const duration = Duration(milliseconds: 300);

  /// The tabs in the order of the navigation bar.
  final List<T> tabs;
  final T current;

  /// The page of [current].
  final Widget child;

  @override
  State<TabSwitcher<T>> createState() => _TabSwitcherState<T>();
}

class _TabSwitcherState<T> extends State<TabSwitcher<T>> {
  /// Whether the last change went to a later tab.
  var _forward = true;

  @override
  void didUpdateWidget(TabSwitcher<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.current != widget.current) {
      _forward =
          widget.tabs.indexOf(widget.current) >
          widget.tabs.indexOf(oldWidget.current);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final still = MediaQuery.disableAnimationsOf(context);
    final key = ValueKey<T>(widget.current);
    // A later tab comes in from the end side.
    final sign = (_forward ? 1.0 : -1.0) * (rtl ? -1.0 : 1.0);

    // The pages leave the screen's edge, so nothing may draw outside it.
    return ClipRect(
      child: AnimatedSwitcher(
        duration: still ? Duration.zero : TabSwitcher.duration,
        switchInCurve: Curves.easeInOutCubic,
        // The page leaving keeps pace with the one coming in.
        switchOutCurve: Curves.easeInOutCubic.flipped,
        layoutBuilder: (current, previous) =>
            Stack(fit: StackFit.expand, children: [...previous, ?current]),
        transitionBuilder: (child, animation) {
          final entering = child.key == key;
          return SlideTransition(
            position: Tween<Offset>(
              begin: Offset(entering ? sign : -sign, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        child: KeyedSubtree(key: key, child: widget.child),
      ),
    );
  }
}
