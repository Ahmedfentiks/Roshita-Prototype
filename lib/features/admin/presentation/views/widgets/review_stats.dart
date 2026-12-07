import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';

typedef ReviewStat = ({int count, String label, StatusTone tone});

/// The figures above the queue, side by side and equally tall.
class ReviewStats extends StatelessWidget {
  const ReviewStats({super.key, required this.stats});

  final List<ReviewStat> stats;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, stat) in stats.indexed) ...[
            if (index > 0) const SizedBox(width: 12),
            Expanded(
              child: AppCard(
                padding: const EdgeInsets.all(12),
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${stat.count}',
                        style: Styles.titleSemiBold.copyWith(
                          color: context.statusColors(stat.tone).foreground,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stat.label,
                        style: Styles.caption.copyWith(
                          color: context.colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
