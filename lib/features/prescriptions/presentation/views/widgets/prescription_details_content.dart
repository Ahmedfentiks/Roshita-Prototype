import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/code_card.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_details.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_medication_tile.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_preview.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_summary_card.dart';

class PrescriptionDetailsContent extends StatelessWidget {
  const PrescriptionDetailsContent({super.key, required this.details});

  /// How far the summary card reaches up over the picture.
  static const _overlap = 38.0;

  /// The picture is inset from the card below it on both sides.
  static const _inset = 8.0;

  final PrescriptionDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final prescription = details.prescription;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final pictureHeight =
                (constraints.maxWidth - _inset * 2) /
                PrescriptionPreview.aspectRatio;
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _inset),
                  child: PrescriptionPreview(
                    imagePath: prescription.imagePath,
                    // Keeps the zoom button clear of the card.
                    bottomCover: _overlap,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: pictureHeight - _overlap),
                  child: PrescriptionSummaryCard(prescription: prescription),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        Text(
          l10n.medicationsInPrescription,
          style: Styles.subtitleMedium.copyWith(color: colors.accent),
        ),
        Text(
          l10n.itemsCount(details.medications.length),
          style: Styles.paragraphRegular.copyWith(color: colors.textMuted),
        ),
        const SizedBox(height: 16),
        for (final medication in details.medications)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: PrescriptionMedicationTile(
              medication: medication,
              onTap: () =>
                  context.push(AppRouter.medicationPath(medication.id)),
            ),
          ),
        const SizedBox(height: 20),
        SecondaryButton(
          label: l10n.checkSafety,
          leadingIcon: Icons.health_and_safety_outlined,
          onPressed: () =>
              context.push(AppRouter.prescriptionSafetyPath(prescription.id)),
        ),
        if (prescription.accessCode case final code?
            when !prescription.isCancelled) ...[
          const SizedBox(height: 24),
          CodeCard(
            title: l10n.accessCode,
            code: code,
            note: l10n.accessCodeNote,
            copiedMessage: l10n.codeCopied,
          ),
        ],
      ],
    );
  }
}
