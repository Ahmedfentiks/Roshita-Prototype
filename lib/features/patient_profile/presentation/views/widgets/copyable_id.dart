import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// An ID in its own box, with a button that copies it.
class CopyableId extends StatelessWidget {
  const CopyableId({
    super.key,
    required this.child,
    required this.copyLabel,
    required this.onCopy,
  });

  /// The ID as it is written.
  final Widget child;
  final String copyLabel;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: colors.tint.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.accent.withValues(alpha: 0.4)),
          ),
          child: child,
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onCopy,
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            backgroundColor: colors.tint,
            foregroundColor: colors.accent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.copy_rounded, size: 20),
          label: Text(
            copyLabel,
            textAlign: TextAlign.center,
            style: Styles.button,
          ),
        ),
      ],
    );
  }
}
