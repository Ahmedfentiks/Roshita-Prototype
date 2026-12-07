import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/presentation/views/helpers/safety_labels.dart';

class SafetyFindingTile extends StatelessWidget {
  const SafetyFindingTile({super.key, required this.finding});

  final SafetyFinding finding;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final drugs = finding.affectedDrugs.map((drug) => drug.name).join(' + ');
    final details = [
      l10n.findingLabel(finding.type),
      if (finding.patientFactor case final factor? when factor.isNotEmpty)
        factor,
      if (finding.severity case final severity? when severity.isNotEmpty)
        severity,
      if (finding.patientReportedSeverity case final reported?
          when reported.isNotEmpty)
        l10n.patientReportedSeverity(reported),
      if (finding.source case final source? when source.isNotEmpty) source,
    ].join('  •  ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.statusColors(StatusTone.critical).background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (drugs.isNotEmpty)
            Text(
              drugs,
              textDirection: TextDirection.ltr,
              style: Styles.smallParagraphSemiBold.copyWith(
                color: colors.textPrimary,
              ),
            ),
          Text(
            details,
            style: Styles.caption.copyWith(color: colors.textSecondary),
          ),
          if (finding.explanation.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              finding.explanation,
              textDirection: textDirectionOf(finding.explanation),
              style: Styles.smallParagraphRegular.copyWith(
                color: colors.textPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
