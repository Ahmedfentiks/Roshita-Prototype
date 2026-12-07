import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/outline_pill_button.dart';

class MedicalInfoCard extends StatelessWidget {
  const MedicalInfoCard({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.lines,
    required this.onEdit,
  });

  final String iconAsset;
  final String title;

  /// A single value, or pairs of a label followed by its value.
  final List<String> lines;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.textMuted;
    final isPairs = lines.length > 1;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon: AppIconData.svg(iconAsset), size: 64, iconSize: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Styles.subtitleSemiBold.copyWith(
                    color: context.colors.accent,
                  ),
                ),
                const SizedBox(height: 4),
                for (final (index, line) in lines.indexed)
                  Text(
                    line,
                    style:
                        (isPairs && index.isOdd
                                ? Styles.subtitleSemiBold
                                : Styles.paragraphRegular)
                            .copyWith(color: muted),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: OutlinePillButton(
                    label: context.l10n.edit,
                    onPressed: onEdit,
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
