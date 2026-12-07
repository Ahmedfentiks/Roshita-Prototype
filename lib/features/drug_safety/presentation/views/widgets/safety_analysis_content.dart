import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/presentation/views/widgets/safety_check_card.dart';

class SafetyAnalysisContent extends StatelessWidget {
  const SafetyAnalysisContent({super.key, required this.analysis});

  final SafetyAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (tone, message) = analysis.hasDetectedRisks
        ? (StatusTone.critical, l10n.safetyRisksFound)
        : analysis.allChecksCompleted
        ? (StatusTone.safe, l10n.safetyNoKnownRisks)
        : (StatusTone.missing, l10n.safetyIncomplete);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatusBanner(tone: tone, message: message),
        const SizedBox(height: 8),
        Text(
          l10n.analyzedAt(context.formatMoment(analysis.analyzedAt.toLocal())),
          style: Styles.smallParagraphRegular.copyWith(
            color: context.colors.textMuted,
          ),
        ),
        const SizedBox(height: 20),
        for (final check in analysis.checks) ...[
          SafetyCheckCard(check: check),
          const SizedBox(height: 12),
        ],
        if (analysis.disclaimer.isNotEmpty) ...[
          const SizedBox(height: 8),
          InfoNote(text: analysis.disclaimer),
        ],
      ],
    );
  }
}
