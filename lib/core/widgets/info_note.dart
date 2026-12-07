import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// A tinted information box.
class InfoNote extends StatelessWidget {
  const InfoNote({
    super.key,
    required this.text,
    this.style,
    this.verticalPadding = 12,
  });

  final String text;

  /// Defaults to [Styles.smallParagraphRegular].
  final TextStyle? style;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.accent;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32, vertical: verticalPadding),
      decoration: BoxDecoration(
        color: context.colors.tint,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.error, size: 24, color: accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: (style ?? Styles.smallParagraphRegular).copyWith(
                color: accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
