import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// Round, tinted icon button used for back and overflow actions.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
  });

  static const size = 48.0;

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 24),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(size),
        backgroundColor: context.colors.tint,
        foregroundColor: color ?? context.colors.textPrimary,
      ),
    );
  }
}
