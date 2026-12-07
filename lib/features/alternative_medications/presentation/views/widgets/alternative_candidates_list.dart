import 'package:flutter/material.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';

class AlternativeCandidatesList extends StatelessWidget {
  const AlternativeCandidatesList({
    super.key,
    required this.candidates,
    required this.chosenId,
    required this.onChosen,
  });

  final AlternativeCandidates candidates;
  final String? chosenId;
  final void Function(String id, String name, {String details}) onChosen;

  /// A substance, titled by an Egyptian medicine of it when there is one. The
  /// substance and any interaction are always said with it.
  Widget _otherTile(
    OtherIngredientCandidate drug, {
    required EgyptianMedicine? product,
    required Widget badge,
    required Widget arrow,
    required Widget Function(String text) name,
    required Widget Function(String nameAr, List<Widget> more) under,
    required String warning,
    required TextStyle muted,
    required TextStyle danger,
  }) {
    final title = product?.name ?? drug.name;
    return ListTile(
      selected: chosenId == drug.drugBankId,
      leading: badge,
      trailing: arrow,
      title: name(title),
      subtitle: under(product?.nameAr ?? '', [
        if (product != null)
          Text(drug.name, textDirection: TextDirection.ltr, style: muted),
        if (drug.interactsWithOriginal)
          Text(warning, style: danger)
        else if (product == null)
          Text(
            drug.sharedCategories.take(2).join(', '),
            textDirection: TextDirection.ltr,
            style: muted,
          ),
      ]),
      onTap: () => onChosen(drug.drugBankId, title),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final muted = Styles.caption.copyWith(color: colors.textMuted);

    Widget section(String title, List<Widget> rows) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: Styles.paragraphMedium.copyWith(color: colors.accent),
        ),
        const SizedBox(height: 8),
        if (rows.isEmpty)
          Text(l10n.noCandidatesFound, style: muted)
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (index, row) in rows.indexed) ...[
                  if (index > 0) Divider(height: 1, color: colors.tintSoft),
                  row,
                ],
              ],
            ),
          ),
        const SizedBox(height: 16),
      ],
    );

    // Each row opens, so each says so with an arrow at its end.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final arrow = Icon(
      rtl ? Icons.chevron_left : Icons.chevron_right,
      color: colors.textMuted,
    );
    Widget badge(IconData icon) =>
        IconBadge(icon: AppIconData(icon), size: 40, iconSize: 20);
    // A medicine's name is the title, in bold, in English as it is sold.
    Widget name(String text) => Text(
      text,
      textDirection: TextDirection.ltr,
      style: Styles.paragraphMedium.copyWith(
        color: colors.textPrimary,
        fontWeight: FontWeight.bold,
      ),
    );
    // The Arabic name comes second, then whatever else there is to say.
    Widget under(String nameAr, List<Widget> more) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (nameAr.isNotEmpty)
          Text(
            nameAr,
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.textPrimary,
            ),
          ),
        ...more,
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (candidates.disclaimer.isNotEmpty) ...[
          InfoNote(text: candidates.disclaimer),
          const SizedBox(height: 16),
        ],
        section(l10n.sameIngredientTitle, [
          for (final product in candidates.egyptian)
            ListTile(
              leading: badge(Icons.medication_outlined),
              trailing: arrow,
              title: name(product.name),
              subtitle: under(product.nameAr, [
                Text(
                  product.activeIngredients.join(' + '),
                  textDirection: TextDirection.ltr,
                  style: muted,
                ),
              ]),
              onTap: () => onChosen(candidates.drugBankId, product.name),
            ),
          // Foreign products stand in only when there is no Egyptian one.
          for (final product
              in candidates.egyptian.isEmpty
                  ? candidates.sameIngredient.take(10)
                  : const <SameIngredientProduct>[])
            ListTile(
              selected: false,
              leading: badge(Icons.medication_outlined),
              title: name(product.productName),
              subtitle: Text(
                [
                  ?product.strength,
                  ?product.dosageForm,
                  ?product.route,
                  ?product.labeller,
                ].join('  •  '),
                textDirection: TextDirection.ltr,
                style: muted,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (product.strengthMatches &&
                      product.dosageFormMatches &&
                      product.routeMatches) ...[
                    Icon(Icons.check_circle_outline, color: colors.accent),
                    const SizedBox(width: 4),
                  ],
                  arrow,
                ],
              ),
              // Same ingredient: the DrugBank drug stays the original one.
              onTap: () => onChosen(
                candidates.drugBankId,
                product.productName,
                details: [?product.strength, ?product.dosageForm].join(' '),
              ),
            ),
        ]),
        section(l10n.otherIngredientTitle, [
          for (final drug in candidates.otherIngredient.take(10))
            _otherTile(
              drug,
              product: drug.egyptianProducts.firstOrNull,
              badge: badge(Icons.science_outlined),
              arrow: arrow,
              name: name,
              under: under,
              warning: l10n.interactsWithOriginal,
              muted: muted,
              danger: muted.copyWith(color: colors.errorText),
            ),
        ]),
      ],
    );
  }
}
