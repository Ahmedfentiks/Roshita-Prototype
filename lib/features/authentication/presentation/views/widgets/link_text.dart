import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

class LinkText extends StatelessWidget {
  const LinkText({
    super.key,
    required this.label,
    required this.onTap,
    this.style,
  });

  final String label;
  final VoidCallback onTap;

  /// Defaults to [Styles.smallParagraphSemiBold].
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Text(
          label,
          style: (style ?? Styles.smallParagraphSemiBold).copyWith(
            color: context.colors.accent,
          ),
        ),
      ),
    );
  }
}
