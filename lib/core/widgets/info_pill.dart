import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Small tinted label such as "Patient account" or "Step 1 of 4".
class InfoPill extends StatelessWidget {
  const InfoPill({
    super.key,
    required this.label,
    this.icon,
    this.horizontalPadding = 16,
  });

  final String label;
  final IconData? icon;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.accent;
    return Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 5),
      decoration: BoxDecoration(
        color: context.colors.tint,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: accent),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              style: Styles.smallParagraphRegular.copyWith(color: accent),
            ),
          ),
        ],
      ),
    );
  }
}
