import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_search_list.dart';

/// The content of [DrugAlternativesView]: searching for the drug. Choosing one
/// opens its alternatives on a page of their own.
class DrugAlternativesViewBody extends StatelessWidget {
  const DrugAlternativesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScrollableContent(
      children: [
        ScreenHeader(
          title: l10n.drugAlternativesTitle,
          onBack: () => context.popOrGo(PharmacistRoutes.homePath),
        ),
        const SizedBox(height: 16),
        SearchField(
          hint: l10n.enterDrugName,
          variant: AppTextFieldVariant.pill,
          onChanged: context.read<DrugSearchCubit>().search,
        ),
        const SizedBox(height: 12),
        DrugSearchList(
          prompt: l10n.drugAlternativesPrompt,
          onSelected: (drug) {
            FocusScope.of(context).unfocus();
            context.push(
              PharmacistRoutes.drugAlternativesOfPath(
                drug.egyptianProductId ?? drug.drugBankId,
              ),
              extra: drug,
            );
          },
        ),
      ],
    );
  }
}
