import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';

class ClinicalItemCard extends StatelessWidget {
  const ClinicalItemCard({super.key, required this.item});

  final PrescriptionItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final quantity = l10n.itemQuantity(item);
    final instructions = item.instructions;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.name,
                  textDirection: textDirectionOf(item.name),
                  style: Styles.paragraphMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              Tooltip(
                message: item.isIdentified
                    ? l10n.verifiedDrug
                    : l10n.unverifiedDrug,
                child: Icon(
                  item.isIdentified
                      ? Icons.verified_outlined
                      : Icons.help_outline,
                  size: 20,
                  color: item.isIdentified ? colors.accent : colors.textMuted,
                ),
              ),
            ],
          ),
          if (item.activeIngredients.isNotEmpty)
            Text(
              l10n.activeIngredients(item.activeIngredients.join(', ')),
              style: Styles.caption.copyWith(color: colors.textMuted),
            ),
          if (item.prescribedDrugName != item.name)
            Text(
              l10n.writtenAs(item.prescribedDrugName),
              style: Styles.caption.copyWith(color: colors.textMuted),
            ),
          const SizedBox(height: 4),
          Text(
            l10n.itemSummary(item),
            style: Styles.smallParagraphRegular.copyWith(
              color: colors.textMuted,
            ),
          ),
          if (instructions != null && instructions.isNotEmpty)
            Text(
              instructions,
              textDirection: textDirectionOf(instructions),
              style: Styles.smallParagraphRegular.copyWith(
                color: colors.textSecondary,
              ),
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  quantity ?? l10n.dispensingLabel(item.dispensingStatus),
                  style: Styles.smallParagraphSemiBold.copyWith(
                    color: colors.accent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
