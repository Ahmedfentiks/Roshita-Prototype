import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// A heading that starts a group of rows on a page. Accent coloured by
/// default; [primary] uses the main text colour with [style].
class SectionHeading extends StatelessWidget {
  const SectionHeading(
    this.text, {
    super.key,
    this.top = 20,
    this.bottom = 8,
    this.primary = false,
    this.style,
  });

  final String text;
  final double top;
  final double bottom;

  /// Main text colour instead of the accent.
  final bool primary;

  /// Defaults to `subtitleMedium`.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: bottom),
      child: Text(
        text,
        style: (style ?? Styles.subtitleMedium).copyWith(
          color: primary ? colors.textPrimary : colors.accent,
        ),
      ),
    );
  }
}
