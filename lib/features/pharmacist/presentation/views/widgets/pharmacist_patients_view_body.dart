import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/search_button.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_list_page.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_row.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';

/// The content of [PharmacistPatientsView].
class PharmacistPatientsViewBody extends StatelessWidget {
  const PharmacistPatientsViewBody({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PharmacistListPage<List<ApprovedPatient>>(
      title: l10n.navPatients,
      subtitle: l10n.approvedPatientsSubtitle,
      onBack: onBack,
      trailing: SearchButton(
        onPressed: () => context.push(
          PharmacistRoutes.searchPath,
          extra: SearchScope.patients,
        ),
      ),
      above: [
        SecondaryButton(
          label: l10n.lookupPatient,
          leadingIcon: Icons.person_search_outlined,
          onPressed: () => context.push(PharmacistRoutes.lookupPath),
        ),
        const SizedBox(height: 12),
      ],
      builder: (context, patients) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (patients.isEmpty) InfoNote(text: l10n.noApprovedPatients),
          for (final patient in patients)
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
