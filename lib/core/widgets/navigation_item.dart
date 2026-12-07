import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';

class NavigationItem extends StatelessWidget {
  const NavigationItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.compact,
    required this.onTap,
  });

  final AppIconData icon;
  final String label;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? context.colors.accent : context.colors.textMuted;
    final style = switch ((compact, selected)) {
      (true, true) => Styles.captionSemiBold,
      (true, false) => Styles.caption,
      (false, true) => Styles.paragraphMedium,
      (false, false) => Styles.smallParagraphRegular,
    };
    return Semantics(
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(data: icon, size: 26, color: color),
              // Long labels shrink on narrow screens instead of being cut.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, style: style.copyWith(color: color)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
