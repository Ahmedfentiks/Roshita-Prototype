import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/title_with_chip.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/presentation/views/helpers/safety_labels.dart';
import 'package:roshita/features/drug_safety/presentation/views/widgets/safety_finding_tile.dart';

class SafetyCheckCard extends StatelessWidget {
  const SafetyCheckCard({super.key, required this.check});

  final SafetyCheck check;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final muted = Styles.smallParagraphRegular.copyWith(
      color: colors.textMuted,
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleWithChip(
            title: l10n.safetyCheckLabel(check.type),
            chipLabel: l10n.safetyStatusLabel(check.status),
            tone: safetyTone(check.status),
          ),
          for (final finding in check.findings) ...[
            const SizedBox(height: 12),
            SafetyFindingTile(finding: finding),
          ],
          for (final missing in check.missingInformation) ...[
            const SizedBox(height: 8),
            Text(
              '${l10n.missingInformation}: $missing',
              textDirection: textDirectionOf(missing),
              style: muted,
            ),
          ],
          for (final limitation in check.limitations) ...[
            const SizedBox(height: 8),
            Text(
              limitation,
              textDirection: textDirectionOf(limitation),
              style: muted,
            ),
          ],
        ],
      ),
    );
  }
}
