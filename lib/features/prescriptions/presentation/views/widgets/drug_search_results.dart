import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_search_progress.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';

/// What a search found to prescribe: Egyptian products when the catalog has
/// them, and DrugBank drugs otherwise.
class DrugSearchResults extends StatelessWidget {
  const DrugSearchResults({
    super.key,
    required this.onChosen,
    required this.onProductChosen,
    required this.query,
  });

  final ValueChanged<DrugSummary> onChosen;
  final ValueChanged<EgyptianProduct> onProductChosen;
  final String query;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return BlocBuilder<DrugSearchCubit, DrugSearchState>(
      builder: (context, state) {
        final hasAny = state.results.isNotEmpty || state.products.isNotEmpty;
        if (state.isSearching && !hasAny) {
          return const DrugSearchProgress(padding: EdgeInsets.all(12));
        }
        if (state.failure != null) {
          return ErrorBanner(
            message: l10n.prescriptionFailureMessage(state.failure!),
          );
        }
        if (state.query.length >= DrugCatalogRepo.minQueryLength &&
            !hasAny &&
            !state.isSearching) {
          return InfoNote(text: l10n.noDrugBankMatch(query));
        }
        if (!hasAny) return const SizedBox.shrink();

        Widget divided(List<Widget> tiles) => AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, tile) in tiles.indexed) ...[
                if (index > 0) Divider(height: 1, color: colors.tintSoft),
                tile,
              ],
            ],
          ),
        );

        final list = state.products.isNotEmpty
            ? divided([
                for (final product in state.products)
                  ListTile(
                    title: Text(
                      product.name,
                      textDirection: TextDirection.ltr,
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      [
                        if (product.nameAr.isNotEmpty) product.nameAr,
                        l10n.activeIngredients(
                          product.ingredients
                              .map((ingredient) => ingredient.name)
                              .join(', '),
                        ),
                      ].join('\n'),
                      style: Styles.smallParagraphRegular.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                    isThreeLine: product.nameAr.isNotEmpty,
                    trailing: product.allIngredientsResolved
                        ? null
                        : Tooltip(
                            message: l10n.ingredientsNotAllChecked,
                            child: Icon(
                              Icons.warning_amber_rounded,
                              color: colors.errorText,
                            ),
                          ),
                    onTap: () => onProductChosen(product),
                  ),
              ])
            : divided([
                for (final drug in state.results)
                  ListTile(
                    title: Text(
                      drug.name,
                      textDirection: TextDirection.ltr,
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: drug.matchedProducts.isEmpty
                        ? null
                        : Text(
                            drug.matchedProducts.take(3).join(', '),
                            textDirection: TextDirection.ltr,
                            style: Styles.smallParagraphRegular.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                    trailing: Text(
                      drug.drugBankId,
                      style: Styles.caption.copyWith(color: colors.textMuted),
                    ),
                    onTap: () => onChosen(drug),
                  ),
              ]);
        // Older matches stay while the newer search is on its way.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.status == CatalogStatus.unavailable) ...[
              InfoNote(text: l10n.localMedicinesUnavailable),
              const SizedBox(height: 8),
            ],
            if (state.isSearching)
              const DrugSearchProgress(padding: EdgeInsets.all(12)),
            list,
          ],
        );
      },
    );
  }
}
