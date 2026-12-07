import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Small rounded button with an accent outline, e.g. "Edit".
class OutlinePillButton extends StatelessWidget {
  const OutlinePillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.minHeight = 32,
    this.textStyle,
  });

  final String label;
  final VoidCallback onPressed;
  final double minHeight;

  /// Defaults to [Styles.paragraphRegular].
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(72, minHeight),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        tapTargetSize: MaterialTapTargetSize.padded,
        foregroundColor: context.colors.accent,
        side: BorderSide(color: context.colors.accent),
        shape: const StadiumBorder(),
      ),
      child: Text(label, style: textStyle ?? Styles.paragraphRegular),
    );
  }
}
