import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_search_progress.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/illustrated_message.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_summary_tile.dart';

/// The idle, loading, empty, error and results states of a drug search.
class DrugSearchList extends StatelessWidget {
  const DrugSearchList({
    super.key,
    required this.prompt,
    required this.onSelected,
    this.onAlternatives,
  });

  final String prompt;

  /// Tapping a drug.
  final ValueChanged<DrugSummary> onSelected;

  /// When set, each drug also has a button that finds its alternatives.
  final ValueChanged<DrugSummary>? onAlternatives;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<DrugSearchCubit, DrugSearchState>(
      builder: (context, state) {
        if (state.query.length < DrugCatalogRepo.minQueryLength) {
          return IllustratedMessage(
            icon: Icons.medication_outlined,
            message: prompt,
          );
        }
        if (state.isSearching) return const DrugSearchProgress();
        if (state.failure case final failure?) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ErrorBanner(message: l10n.describe(failure)),
              TextButton(
                onPressed: () =>
                    context.read<DrugSearchCubit>().search(state.query),
                child: Text(l10n.retry),
              ),
            ],
          );
        }
        if (state.results.isEmpty) {
          return IllustratedMessage(
            icon: Icons.search,
            notFound: true,
            title: l10n.drugNotFound,
            message: l10n.drugNotFoundBody,
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final drug in state.results)
              DrugSummaryTile(
                drug: drug,
                onTap: () => onSelected(drug),
                trailing: switch (onAlternatives) {
                  final find? => IconButton(
                    tooltip: l10n.findAlternatives,
                    onPressed: () => find(drug),
                    icon: Icon(Icons.swap_horiz, color: context.colors.accent),
                  ),
                  null => null,
                },
              ),
          ],
        );
      },
    );
  }
}
