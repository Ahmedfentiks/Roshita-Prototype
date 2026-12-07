import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/home/presentation/views/widgets/card_action.dart';

class NextDoseRow extends StatelessWidget {
  const NextDoseRow({
    super.key,
    required this.summary,
    required this.onMarkTaken,
  });

  final DashboardSummary summary;
  final VoidCallback onMarkTaken;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final time = summary.nextDoseAt;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.nextMedication,
          style: Styles.smallParagraphSemiBold.copyWith(
            color: colors.textMuted,
          ),
        ),
        Text(
          summary.nextMedication ?? context.l10n.noUpcomingDose,
          style: Styles.smallParagraphRegular.copyWith(
            color: colors.textPrimary,
          ),
        ),
        if (time != null)
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: colors.accent),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.formatTime(time),
                  style: Styles.smallParagraphSemiBold.copyWith(
                    color: colors.accent,
                  ),
                ),
              ),
            ],
          ),
        if (time != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CardAction(
              label: context.l10n.markTaken,
              onTap: onMarkTaken,
            ),
          ),
      ],
    );
  }
}
