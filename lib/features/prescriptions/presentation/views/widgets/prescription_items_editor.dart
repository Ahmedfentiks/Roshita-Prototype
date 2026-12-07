import 'package:flutter/material.dart';
import 'package:roshita/core/functions/edit_prescription_item.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';

/// The medications of a new prescription, each opening its own form.
class PrescriptionItemsEditor extends StatelessWidget {
  const PrescriptionItemsEditor({
    super.key,
    required this.items,
    required this.onChanged,
  });

  final List<PrescriptionItemDraft> items;
  final ValueChanged<List<PrescriptionItemDraft>> onChanged;

  Future<void> _edit(BuildContext context, int? index) async {
    final edited = await editPrescriptionItem(
      context,
      initial: index == null ? null : items[index],
    );
    if (edited == null) return;
    final updated = [...items];
    index == null ? updated.add(edited) : updated[index] = edited;
    onChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, item) in items.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AppCard(
              onTap: () => _edit(context, index),
              child: Row(
                children: [
                  Icon(
                    item.isVerified
                        ? Icons.verified_outlined
                        : Icons.help_outline,
                    color: item.isVerified ? colors.accent : colors.textMuted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.drugName} '
                          '${formatAmount(item.dosageAmount ?? 0)} '
                          '${item.doseUnit}',
                          style: Styles.paragraphMedium.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                        Text(
                          [item.frequency, item.route]
                              .where((text) => text.trim().isNotEmpty)
                              .join('  •  '),
                          style: Styles.smallParagraphRegular.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                        if (item.ingredients.isNotEmpty)
                          Text(
                            l10n.activeIngredients(item.ingredients.join(', ')),
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        if (!item.isVerified)
                          Text(
                            l10n.unverifiedDrug,
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.removeItem(item.drugName),
                    onPressed: () => onChanged([...items]..removeAt(index)),
                    icon: Icon(Icons.close, color: colors.textMuted),
                  ),
                ],
              ),
            ),
          ),
        if (items.length < PrescriptionRules.maxItems)
          SecondaryButton(
            label: l10n.addMedication,
            leadingIcon: Icons.add,
            tinted: true,
            onPressed: () => _edit(context, null),
          ),
      ],
    );
  }
}
