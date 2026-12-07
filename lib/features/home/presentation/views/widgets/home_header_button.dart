import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_icon.dart';

class HomeHeaderButton extends StatelessWidget {
  const HomeHeaderButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.showDot = false,
  });

  final String tooltip;
  final AppIconData icon;
  final VoidCallback onPressed;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Badge(
      isLabelVisible: showDot,
      smallSize: 6,
      backgroundColor: colors.errorText,
      alignment: const AlignmentDirectional(0.7, -0.9),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: AppIcon(data: icon, size: 22, color: colors.accent),
        style: IconButton.styleFrom(
          backgroundColor: colors.surface,
          fixedSize: const Size.square(40),
          minimumSize: const Size.square(40),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
