import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/home/presentation/views/widgets/card_action.dart';
import 'package:roshita/features/home/presentation/views/widgets/medicine_corner.dart';
import 'package:roshita/features/home/presentation/views/widgets/dose_progress.dart';
import 'package:roshita/features/home/presentation/views/widgets/next_dose_row.dart';

class TodaysMedicationsCard extends StatelessWidget {
  const TodaysMedicationsCard({
    super.key,
    required this.summary,
    required this.onSeeAll,
    required this.onMarkTaken,
  });

  final DashboardSummary summary;
  final VoidCallback onSeeAll;

  /// Marks the next dose as taken.
  final VoidCallback onMarkTaken;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          const PositionedDirectional(
            end: -20,
            bottom: -12,
            child: MedicineCorner(),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 12, 12),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.event_note, size: 20, color: colors.accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        context.l10n.todaysMedications,
                        style: Styles.paragraphMedium.copyWith(
                          color: colors.accent,
                        ),
                      ),
                    ),
                    CardAction(label: context.l10n.seeAll, onTap: onSeeAll),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    DoseProgress(summary: summary),
                    const SizedBox(width: 8),
                    Container(width: 1.5, height: 64, color: colors.accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: NextDoseRow(
                        summary: summary,
                        onMarkTaken: onMarkTaken,
                      ),
                    ),
                    // Room for the decoration in the corner.
                    const SizedBox(width: 64),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
