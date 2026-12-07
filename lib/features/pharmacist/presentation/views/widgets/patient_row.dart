import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';

/// A patient who has approved this pharmacist, in a list.
class PatientRow extends StatelessWidget {
  const PatientRow({super.key, required this.patient, required this.onTap});

  final ApprovedPatient patient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final last = patient.lastPrescriptionAt;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RecordCard(
        leading: InitialsAvatar(name: patient.fullName),
        title: patient.fullName,
        lines: [
          last == null
              ? l10n.approvedOn(
                  context.formatDate(patient.approvedAt.toLocal()),
                )
              : l10n.lastPrescriptionOn(context.formatDate(last.toLocal())),
          l10n.prescriptionsByYou(patient.prescriptionCount),
        ],
        onTap: onTap,
      ),
    );
  }
}
