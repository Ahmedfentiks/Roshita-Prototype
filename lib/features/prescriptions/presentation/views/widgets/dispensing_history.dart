import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

class DispensingHistory extends StatelessWidget {
  const DispensingHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return LoadStateView<List<DispensingRecord>>(
      builder: (context, records) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.dispensingHistory,
            style: Styles.subtitleMedium.copyWith(color: colors.accent),
          ),
          const SizedBox(height: 8),
          if (records.isEmpty)
            Text(
              l10n.nothingDispensedYet,
              style: Styles.smallParagraphRegular.copyWith(
                color: colors.textMuted,
              ),
            ),
          for (final record in records)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${record.pharmacistName}  •  '
                      '${context.formatMoment(record.dispensedAt.toLocal())}',
                      style: Styles.smallParagraphSemiBold.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    for (final line in record.lines)
                      Text(
                        '${line.drugName}  ×${formatAmount(line.quantity)}',
                        style: Styles.smallParagraphRegular.copyWith(
                          color: colors.textMuted,
                        ),
                      ),
                    if (record.notes case final notes? when notes.isNotEmpty)
                      Text(
                        notes,
                        style: Styles.caption.copyWith(color: colors.textMuted),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
