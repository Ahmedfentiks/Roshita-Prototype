import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';

class DrugInfoContent extends StatelessWidget {
  const DrugInfoContent({super.key, required this.drug});

  /// Enough to compare forms without an endless page.
  static const _shownForms = 12;

  final DrugDetails drug;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    Widget section(String title, String? text) {
      if (text == null || text.trim().isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: Styles.paragraphMedium.copyWith(color: colors.accent),
              ),
              const SizedBox(height: 6),
              // The database writes in English.
              Text(
                text,
                textDirection: TextDirection.ltr,
                style: Styles.smallParagraphRegular.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final forms = {
      for (final product in drug.products)
        [?product.strength, ?product.dosageForm, ?product.route].join('  •  '),
    }.where((form) => form.isNotEmpty).take(_shownForms).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          drug.name,
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 12),
        InfoNote(text: l10n.noDoseAdvice),
        section(
          l10n.listedForms,
          forms.isEmpty ? l10n.noListedForms : forms.join('\n'),
        ),
        section(l10n.indication, drug.indication),
        section(l10n.drugDescription, drug.description),
        section(l10n.drugCategories, drug.categories.join(', ')),
      ],
    );
  }
}
