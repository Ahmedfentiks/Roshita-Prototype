import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';

class DoseProgress extends StatelessWidget {
  const DoseProgress({super.key, required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox.square(
      dimension: 64,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: summary.progress,
            strokeWidth: 4,
            strokeCap: StrokeCap.round,
            color: colors.accent,
            backgroundColor: colors.tintSoft,
          ),
          // Scaled down rather than clipped when the text is large.
          Padding(
            padding: const EdgeInsets.all(10),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${summary.takenDoses}/${summary.totalDoses}',
                    style: Styles.smallParagraphSemiBold.copyWith(
                      color: colors.accent,
                    ),
                  ),
                  Text(
                    context.l10n.taken,
                    style: Styles.micro.copyWith(color: colors.textMuted),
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
