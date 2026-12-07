import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

/// Whether a prescription or medication is "Active" or "Previous".
class ActivityPill extends StatelessWidget {
  const ActivityPill({super.key, required this.active, this.minWidth = 80});

  final bool active;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = active
        ? Styles.smallParagraphSemiBold
        : Styles.smallParagraphRegular;
    return Container(
      constraints: BoxConstraints(minWidth: minWidth, minHeight: 32),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: colors.tint,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          active ? context.l10n.statusActive : context.l10n.statusPrevious,
          style: style.copyWith(
            color: active ? colors.accent : colors.textMuted,
          ),
        ),
      ),
    );
  }
}
