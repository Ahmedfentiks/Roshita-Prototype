import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/presentation/views/widgets/search_page_layout.dart';

/// The content of [PatientSearchView].
class PatientSearchViewBody extends StatelessWidget {
  const PatientSearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchPageLayout(
      hint: switch (context.read<SearchCubit>().scopes) {
        [SearchScope.prescriptions] => context.l10n.searchPrescriptionsHint,
        [SearchScope.medications, SearchScope.drugs] =>
          context.l10n.searchMedicationsHint,
        _ => context.l10n.searchPatientHint,
      },
      showPatientName: false,
      onBack: () => context.popOrGo(AppRouter.homePath),
      onSelected: (result) {
        final path = switch (result) {
          PrescriptionResult(:final prescription) => AppRouter.prescriptionPath(
            prescription.id,
          ),
          MedicationResult(:final medication) => AppRouter.medicationPath(
            medication.id,
          ),
          DrugResult(:final drug) =>
            drug.drugBankId.isEmpty ? null : AppRouter.drugPath(drug.drugBankId),
          ApprovedPatientResult() => null,
        };
        if (path != null) context.push(path);
      },
    );
  }
}
