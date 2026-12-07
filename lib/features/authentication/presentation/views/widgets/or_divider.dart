import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// A line with a short label in the middle, such as "Or Continue With".
class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final line = Expanded(child: Divider(height: 1, color: colors.tintSoft));
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
        line,
      ],
    );
  }
}
