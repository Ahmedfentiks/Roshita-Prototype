import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// One choice in an [AppMenuButton]. [color] replaces the menu's own, such as
/// for something that deletes.
typedef AppMenuAction<T> = ({
  T value,
  IconData icon,
  String label,
  Color? color,
});

/// A button that opens the app's small menu of actions.
class AppMenuButton<T> extends StatelessWidget {
  const AppMenuButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.actions,
    required this.onSelected,
    this.style,
  });

  final String tooltip;
  final Widget icon;
  final List<AppMenuAction<T>> actions;
  final ValueChanged<T> onSelected;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      tooltip: tooltip,
      color: context.colors.menu,
      position: PopupMenuPosition.over,
      constraints: const BoxConstraints(minWidth: 136),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final action in actions)
          PopupMenuItem<T>(
            value: action.value,
            height: 36,
            child: Row(
              children: [
                Icon(
                  action.icon,
                  size: 18,
                  color: action.color ?? context.colors.onMenu,
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    action.label,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: action.color ?? context.colors.onMenu,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
      style: style,
      icon: icon,
    );
  }
}
