import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_prescription_card.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

class PatientHistorySection extends StatelessWidget {
  const PatientHistorySection({super.key, required this.prescriptions});

  final List<Prescription> prescriptions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    PharmacistChip chip(Prescription prescription) {
      if (prescription.isCancelled) {
        return (label: l10n.chipCancelled, tone: StatusTone.missing);
      }
      return prescription.status == PrescriptionStatus.active
          ? (label: l10n.statusActive, tone: StatusTone.minor)
          : (label: l10n.statusPrevious, tone: StatusTone.missing);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (prescriptions.isEmpty) InfoNote(text: l10n.noPrescriptionHistory),
        for (final prescription in prescriptions)
          PharmacistPrescriptionCard(
            title: prescription.doctorName.isEmpty
                ? leftToRight('RX-${prescription.id}')
                : prescription.doctorName,
            lines: [
              leftToRight('RX-${prescription.id}'),
              prescription.items.map((item) => item.name).join(', '),
              l10n.recordedOn(context.formatDate(prescription.issuedOn)),
            ],
            chip: chip(prescription),
            onTap: () => context.push(
              PharmacistRoutes.prescriptionPath(prescription.id),
            ),
          ),
        const SizedBox(height: 4),
        Center(
          child: StatusChip(
            label: l10n.readOnlyHistory,
            tone: StatusTone.missing,
          ),
        ),
      ],
    );
  }
}
