import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/presentation/views/widgets/search_page_layout.dart';

/// The content of [PharmacistSearchView].
class PharmacistSearchViewBody extends StatelessWidget {
  const PharmacistSearchViewBody({super.key});

  Future<void> _open(BuildContext context, SearchResult result) async {
    final cubit = context.read<SearchCubit>();
    final path = switch (result) {
      ApprovedPatientResult(:final patient) => PharmacistRoutes.patientPath(
        patient.patientId,
      ),
      PrescriptionResult(:final prescription) =>
        PharmacistRoutes.prescriptionPath(prescription.id),
      DrugResult(:final drug) =>
        drug.drugBankId.isEmpty ? null : AppRouter.drugPath(drug.drugBankId), MedicationResult() => null,
    };
    if (path == null) return;
    await context.push(path);
    // A prescription may have been dispensed there.
    if (result is! DrugResult && !cubit.isClosed) await cubit.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SearchPageLayout(
      hint: l10n.searchPharmacistHint,
      onBack: () => context.popOrGo(PharmacistRoutes.homePath),
      onSelected: (result) => _open(context, result),
      above: (scope) => [
        if (scope == SearchScope.patients) ...[
          InfoNote(text: l10n.searchPatientsNote),
          const SizedBox(height: 8),
          // Anyone else is found by the ID they give.
          SecondaryButton(
            label: l10n.findByIdInstead,
            leadingIcon: Icons.person_search_outlined,
            onPressed: () => context.push(PharmacistRoutes.lookupPath),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
