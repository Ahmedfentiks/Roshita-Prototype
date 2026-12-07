import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';

/// A tinted box that explains a result, a warning or a note.
class StatusBanner extends StatelessWidget {
  const StatusBanner({
    super.key,
    required this.tone,
    required this.message,
    this.title,
    this.icon,
    this.onTap,
  });

  final StatusTone tone;
  final String? title;
  final String message;
  final IconData? icon;

  /// Adds a chevron and makes the whole box tappable.
  final VoidCallback? onTap;

  static IconData defaultIcon(StatusTone tone) => switch (tone) {
    StatusTone.critical => Icons.warning_rounded,
    StatusTone.moderate => Icons.error_outline,
    StatusTone.minor => Icons.info_outline,
    StatusTone.safe => Icons.verified_user_outlined,
    StatusTone.missing => Icons.help_outline,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors(tone);
    return Material(
      color: colors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.solid.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon ?? defaultIcon(tone), size: 22, color: colors.solid),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) ...[
                      Text(
                        title!,
                        style: Styles.smallParagraphSemiBold.copyWith(
                          color: colors.foreground,
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    Text(
                      message,
                      style: Styles.smallParagraphRegular.copyWith(
                        color: title == null
                            ? colors.foreground
                            : context.colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (onTap != null) ...[
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: colors.foreground),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
