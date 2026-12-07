import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';

/// A medicine in a list: its name in bold, then for an Egyptian product its
/// Arabic name and ingredients, and for a DrugBank drug its type and brands.
class DrugSummaryTile extends StatelessWidget {
  const DrugSummaryTile({
    super.key,
    required this.drug,
    required this.onTap,
    this.trailing,
  });

  final DrugSummary drug;
  final VoidCallback onTap;

  /// Replaces the chevron, for a second action on the drug.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RecordCard(
        leading: const IconBadge(
          icon: AppIconData(Icons.medication_outlined),
          size: 44,
          iconSize: 22,
        ),
        title: drug.name,
        boldTitle: true,
        lines: drug.isEgyptian
            ? [
                if (drug.nameAr.isNotEmpty) drug.nameAr,
                if (drug.activeIngredients.isNotEmpty)
                  drug.activeIngredients.join(' + '),
              ]
            : [
                ?drug.drugType,
                if (drug.matchedProducts.isNotEmpty)
                  drug.matchedProducts.take(3).join(', '),
              ],
        onTap: onTap,
        trailing: trailing,
      ),
    );
  }
}
