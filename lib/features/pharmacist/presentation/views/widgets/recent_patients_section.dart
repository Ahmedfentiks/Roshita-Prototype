import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_row.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';

/// The approved patients with the latest activity.
class RecentPatientsSection extends StatelessWidget {
  const RecentPatientsSection({super.key});

  static const _shown = 3;

  @override
  Widget build(BuildContext context) {
    return PharmacistLoadView<List<ApprovedPatient>>(
      builder: (context, patients) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (patients.isEmpty) InfoNote(text: context.l10n.noApprovedPatients),
          // The server lists the most recent activity first.
          for (final patient in patients.take(_shown))
            PatientRow(
              patient: patient,
              onTap: () =>
                  context.push(PharmacistRoutes.patientPath(patient.patientId)),
            ),
        ],
      ),
    );
  }
}
