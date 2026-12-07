import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/presentation/views/helpers/dose_labels.dart';

/// One medication of a prescription, opening its details.
class PrescriptionMedicationTile extends StatelessWidget {
  const PrescriptionMedicationTile({
    super.key,
    required this.medication,
    required this.onTap,
  });

  final Medication medication;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          const IconBadge(
            icon: AppIconData.svg(AssetsData.capsuleIcon),
            size: 40,
            iconSize: 24,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medication.fullName,
                  style: Styles.paragraphMedium.copyWith(color: colors.accent),
                ),
                Text(
                  context.l10n.doseSummary(
                    medication.frequency,
                    medication.route,
                  ),
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: colors.textMuted),
        ],
      ),
    );
  }
}
