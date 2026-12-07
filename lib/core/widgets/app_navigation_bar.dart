import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/content_width.dart';
import 'package:roshita/core/widgets/app_navigation_item.dart';
import 'package:roshita/core/widgets/navigation_item.dart';

/// The bottom navigation bar shared by every role.
class AppNavigationBar<T> extends StatelessWidget {
  const AppNavigationBar({
    super.key,
    required this.items,
    required this.current,
    required this.onSelected,
  });

  final List<AppNavigationItem<T>> items;
  final T current;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    // With more than four items the larger labels no longer fit.
    final compact = items.length > 4;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 8)],
      ),
      child: SafeArea(
        top: false,
        // Gesture navigation reports a very small inset; without a floor the
        // labels touch the system's home indicator.
        minimum: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
          child: ContentWidth(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final item in items)
                  Flexible(
                    child: NavigationItem(
                      icon: item.icon,
                      label: item.label,
                      selected: item.value == current,
                      compact: compact,
                      onTap: () => onSelected(item.value),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
