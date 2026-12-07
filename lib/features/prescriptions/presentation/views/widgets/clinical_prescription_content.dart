import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/detail_rows.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/clinical_item_card.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/dispensing_history.dart';

class ClinicalPrescriptionContent extends StatelessWidget {
  const ClinicalPrescriptionContent({
    super.key,
    required this.prescription,
    required this.onSafety,
    required this.onCancel,
    this.onDispense,
  });

  final Prescription prescription;
  final VoidCallback onSafety;
  final VoidCallback? onDispense;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    Widget value(String text) => DetailRows.value(context, text);
    final patient = prescription.patientName;
    final code = prescription.accessCode;
    // Only whoever recorded it receives the code, and only they may cancel.
    final isRecorder = code != null;
    final canCancel =
        isRecorder &&
        !prescription.isCancelled &&
        prescription.dispensingStatus == DispensingStatus.notDispensed;
    final dispense = onDispense;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (prescription.isCancelled)
              StatusChip(
                label: l10n.prescriptionCancelled,
                tone: StatusTone.critical,
              )
            else
              StatusChip(
                label: l10n.dispensingLabel(prescription.dispensingStatus),
                tone:
                    prescription.dispensingStatus ==
                        DispensingStatus.fullyDispensed
                    ? StatusTone.safe
                    : StatusTone.minor,
              ),
            if (prescription.isWalkIn)
              StatusChip(label: l10n.walkInPatient, tone: StatusTone.moderate),
          ],
        ),
        const SizedBox(height: 12),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: DetailRows(
            rows: {
              l10n.patientLabel: value(
                patient == null || patient.isEmpty
                    ? l10n.patientHidden
                    : patient,
              ),
              l10n.prescribingDoctor: value(
                [
                  prescription.doctorName,
                  if (prescription.doctorLicenceNumber case final licence?
                      when licence.isNotEmpty)
                    licence,
                ].join('  •  '),
              ),
              l10n.prescriptionDate: value(
                context.formatDate(prescription.issuedOn),
              ),
              l10n.sourceLabelTitle: value(
                l10n.sourceLabel(prescription.source),
              ),
              if (prescription.notes case final notes? when notes.isNotEmpty)
                l10n.notesLabel: value(notes),
              if (prescription.cancellationReason case final reason?
                  when reason.isNotEmpty)
                l10n.cancellationReason: value(reason),
            },
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.medicationsInPrescription,
          style: Styles.subtitleMedium.copyWith(color: colors.accent),
        ),
        const SizedBox(height: 12),
        for (final item in prescription.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ClinicalItemCard(
              item: item,
            ),
          ),
        const SizedBox(height: 16),
        SecondaryButton(
          label: l10n.checkSafety,
          leadingIcon: Icons.health_and_safety_outlined,
          onPressed: onSafety,
        ),
        if (dispense != null && prescription.canDispense) ...[
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.dispense,
            leadingIcon: Icons.local_pharmacy_outlined,
            onPressed: dispense,
          ),
        ],
        const SizedBox(height: 24),
        const DispensingHistory(),
        if (canCancel) ...[
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: onCancel,
            icon: Icon(Icons.block, color: colors.errorText),
            label: Text(
              l10n.cancelPrescription,
              style: Styles.paragraphMedium.copyWith(color: colors.errorText),
            ),
          ),
        ],
      ],
    );
  }
}
