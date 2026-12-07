import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';

/// A list row: leading artwork, a title with detail lines and an optional chip.
class RecordCard extends StatelessWidget {
  const RecordCard({
    super.key,
    required this.leading,
    required this.title,
    this.lines = const [],
    this.chip,
    this.onTap,
    this.trailing,
    this.borderColor,
    this.chipBelow = false,
    this.titleColor,
    this.boldTitle = false,
  });

  /// Below this width the chip moves under the text. It is the room a card has
  /// on the 390 wide frames of the design.
  static const _wideLayout = 310.0;

  /// Keeps a long chip under the text at every width.
  final bool chipBelow;

  /// A title that stands out from its lines, such as a medicine's name.
  final bool boldTitle;

  /// Defaults to the primary text color.
  final Color? titleColor;

  final Widget leading;
  final String title;
  final List<String> lines;
  final Widget? chip;
  final VoidCallback? onTap;

  /// Replaces the chevron of a tappable card.
  final Widget? trailing;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      borderColor: borderColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = !chipBelow && constraints.maxWidth >= _wideLayout;
          return Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Styles.paragraphMedium.copyWith(
                        color: titleColor ?? colors.textPrimary,
                        fontWeight: boldTitle ? FontWeight.bold : null,
                      ),
                    ),
                    for (final line in lines)
                      Text(
                        line,
                        style: Styles.caption.copyWith(color: colors.textMuted),
                      ),
                    if (chip != null && !wide) ...[
                      const SizedBox(height: 8),
                      chip!,
                    ],
                  ],
                ),
              ),
              if (chip != null && wide) ...[
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 128),
                  child: chip,
                ),
              ],
              if (trailing != null)
                trailing!
              else if (onTap != null)
                Icon(Icons.chevron_right, color: colors.textMuted),
            ],
          );
        },
      ),
    );
  }
}
