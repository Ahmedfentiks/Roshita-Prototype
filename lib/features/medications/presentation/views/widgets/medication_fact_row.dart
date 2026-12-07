import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';

/// An icon beside a titled line of information.
class MedicationFactRow extends StatelessWidget {
  const MedicationFactRow({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon: AppIconData(icon), size: 40, iconSize: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Styles.paragraphMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                // The design wraps the text well before the card's edge.
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 48),
                  child: Text(
                    body,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
