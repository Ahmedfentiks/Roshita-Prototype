import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';

/// A prescription in a pharmacist's or doctor's list.
class PrescriptionTile extends StatelessWidget {
  const PrescriptionTile({
    super.key,
    required this.prescription,
    required this.onTap,
  });

  final Prescription prescription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final patient = prescription.patientName;
    final medications = prescription.items.map((item) => item.name).join(', ');
    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconBadge(
            icon: AppIconData.svg(AssetsData.navPrescriptionsIcon),
            size: 44,
            iconSize: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patient == null || patient.isEmpty
                      ? l10n.patientHidden
                      : patient,
                  style: Styles.paragraphMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                Text(
                  '${context.formatDate(prescription.issuedOn)}  •  '
                  '${l10n.itemsCount(prescription.items.length)}',
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                if (medications.isNotEmpty)
                  Text(
                    medications,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                const SizedBox(height: 6),
                StatusChip(
                  label: prescription.isCancelled
                      ? l10n.prescriptionCancelled
                      : l10n.dispensingLabel(prescription.dispensingStatus),
                  tone: prescription.isCancelled
                      ? StatusTone.critical
                      : prescription.dispensingStatus ==
                            DispensingStatus.fullyDispensed
                      ? StatusTone.safe
                      : StatusTone.minor,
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
