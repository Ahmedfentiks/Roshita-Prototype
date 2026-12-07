import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.showArrow = false,
    this.leadingIcon,
    this.isLoading = false,
    this.isDestructive = false,
    this.minHeight = height,
  });

  static const height = 48.0;

  final String label;

  /// A null callback renders the disabled style.
  final VoidCallback? onPressed;
  final bool showArrow;
  final IconData? leadingIcon;
  final bool isLoading;

  /// Uses the danger colors, for actions that delete or sign out.
  final bool isDestructive;

  /// The button grows beyond this when large text needs it.
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final background = isDestructive ? colors.danger : colors.primary;
    final foreground = isDestructive ? colors.onDanger : colors.onPrimary;

    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        minimumSize: Size.fromHeight(minHeight),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: isLoading ? background : colors.disabled,
        disabledForegroundColor: isLoading ? foreground : colors.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: isLoading
          ? SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: foreground,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leadingIcon != null) ...[
                  Icon(leadingIcon, size: 24),
                  const SizedBox(width: 12),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.button,
                  ),
                ),
                if (showArrow) ...[
                  const SizedBox(width: 16),
                  const Icon(Icons.arrow_forward, size: 22),
                ],
              ],
            ),
    );
  }
}
