import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

class PatientMedicationsSection extends StatelessWidget {
  const PatientMedicationsSection({super.key, required this.prescriptions});

  final List<Prescription> prescriptions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final current = [
      for (final prescription in prescriptions)
        if (prescription.status == PrescriptionStatus.active)
          for (final item in prescription.items)
            (item: item, since: prescription.issuedOn),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoNote(text: l10n.medicationsFromPrescriptions),
        const SizedBox(height: 10),
        if (current.isEmpty) InfoNote(text: l10n.noCurrentPrescribed),
        for (final (:item, :since) in current)
          PharmacistListCard(
            icon: Icons.medication_outlined,
            title: item.fullName,
            lines: [item.frequency, l10n.recordedOn(context.formatDate(since))],
            chip: (label: l10n.statusActive, tone: StatusTone.minor),
          ),
      ],
    );
  }
}
