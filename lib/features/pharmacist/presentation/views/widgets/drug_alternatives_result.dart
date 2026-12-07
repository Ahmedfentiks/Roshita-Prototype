import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_search_progress.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/illustrated_message.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/alternative_medications/presentation/views/widgets/alternative_candidates_list.dart';
import 'package:roshita/features/pharmacist/presentation/manager/drug_alternatives/drug_alternatives_cubit.dart';

/// The alternatives of the chosen drug, while they load, if they cannot be read
/// and once they are here.
class DrugAlternativesResult extends StatelessWidget {
  const DrugAlternativesResult({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DrugAlternativesCubit>();
    return BlocBuilder<DrugAlternativesCubit, DrugAlternativesState>(
      builder: (context, state) => switch (state) {
        DrugAlternativesIdle() ||
        DrugAlternativesLoading() => const DrugSearchProgress(),
        DrugAlternativesFailed(:final drug, :final failure) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ErrorBanner(message: l10n.describe(failure)),
            TextButton(
              onPressed: () => cubit.choose(drug),
              child: Text(l10n.retry),
            ),
          ],
        ),
        DrugAlternativesLoaded(:final drug, :final candidates) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.alternativesFor(drug.name),
              style: Styles.paragraphMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            if (candidates.sameIngredient.isEmpty &&
                candidates.egyptian.isEmpty &&
                candidates.otherIngredient.isEmpty) ...[
              IllustratedMessage(
                icon: Icons.medication_outlined,
                notFound: true,
                title: l10n.alternativeNotFound,
                message: l10n.alternativeNotFoundBody,
              ),
              if (candidates.disclaimer.isNotEmpty)
                InfoNote(text: candidates.disclaimer),
            ] else
              AlternativeCandidatesList(
                candidates: candidates,
                chosenId: null,
                onChosen: (id, _, {details = ''}) {
                  if (id.isNotEmpty) context.push(AppRouter.drugPath(id));
                },
              ),
          ],
        ),
      },
    );
  }
}
