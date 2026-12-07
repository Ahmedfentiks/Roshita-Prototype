import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/activity_pill.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/presentation/views/widgets/taken_between.dart';

/// A current medication links to its details. A finished one shows when it was
/// taken.
class MedicationCard extends StatelessWidget {
  const MedicationCard({
    super.key,
    required this.medication,
    required this.onViewDetails,
  });

  final Medication medication;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      // Outlined and flat, unlike the other cards.
      color: colors.background,
      borderColor: colors.textMuted,
      elevated: false,
      padding: EdgeInsets.zero,
      onTap: medication.isActive ? onViewDetails : null,
      child: Padding(
        padding: EdgeInsets.fromLTRB(15, 16, 15, medication.isActive ? 20 : 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconBadge(
                  icon: AppIconData.svg(AssetsData.navMedicationsIcon),
                  size: 40,
                  iconSize: 26,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medication.name,
                        style: Styles.paragraphMedium.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      Text(
                        medication.strength,
                        style: Styles.smallParagraphRegular.copyWith(
                          color: colors.accent,
                        ),
                      ),
                      if (!medication.isActive) ...[
                        const SizedBox(height: 4),
                        TakenBetween(medication: medication),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ActivityPill(active: medication.isActive),
              ],
            ),
            if (medication.isActive) ...[
              const SizedBox(height: 20),
              Divider(height: 1, color: colors.tint),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.viewMedicationDetails,
                      style: Styles.smallParagraphSemiBold.copyWith(
                        color: colors.accent,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: colors.textSecondary),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
