import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/presentation/views/helpers/safety_labels.dart';

class PharmacistSafetyReport extends StatelessWidget {
  const PharmacistSafetyReport({
    super.key,
    required this.analysis,
    required this.prescriptionId,
  });

  final SafetyAnalysis analysis;
  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final findings = [
      for (final check in analysis.checks)
        for (final finding in check.findings) (check: check, finding: finding),
    ];
    final incomplete = [
      for (final check in analysis.checks)
        if (check.status == SafetyCheckStatus.couldNotComplete ||
            (!check.isComplete &&
                check.status != SafetyCheckStatus.notApplicable))
          check,
    ];
    final clear = [
      for (final check in analysis.checks)
        if (check.status == SafetyCheckStatus.noKnownRiskFound &&
            check.isComplete)
          check,
    ];
    final muted = Styles.caption.copyWith(color: colors.textMuted);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.safetyReportTitle,
                style: Styles.paragraphMedium.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              Text(
                analysis.allChecksCompleted
                    ? l10n.allChecksRan
                    : l10n.someChecksDidNotRun,
                style: muted,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  StatusChip(
                    label: l10n.risksCount(findings.length),
                    tone: findings.isEmpty
                        ? StatusTone.missing
                        : StatusTone.critical,
                  ),
                  StatusChip(
                    label: l10n.notCompletedCount(incomplete.length),
                    tone: incomplete.isEmpty
                        ? StatusTone.missing
                        : StatusTone.moderate,
                  ),
                ],
              ),
            ],
          ),
        ),
        for (final (:check, :finding) in findings) ...[
          const SizedBox(height: 10),
          StatusBanner(
            tone: StatusTone.critical,
            title: [
              l10n.findingLabel(finding.type),
              if (finding.affectedDrugs.isNotEmpty)
                finding.affectedDrugs.map((drug) => drug.name).join(' + '),
            ].join(' · '),
            message: finding.explanation,
            onTap: () => context.push(
              PharmacistRoutes.alertPath(prescriptionId),
              extra: (check: check, finding: finding),
            ),
          ),
        ],
        if (findings.isEmpty) ...[
          const SizedBox(height: 10),
          StatusBanner(
            tone: StatusTone.missing,
            icon: Icons.help_outline,
            message: l10n.noFindingsIsNotSafety,
          ),
        ],
        for (final check in incomplete) ...[
          const SizedBox(height: 10),
          StatusBanner(
            tone: StatusTone.moderate,
            icon: Icons.help_outline,
            title:
                '${l10n.safetyCheckLabel(check.type)} · '
                '${l10n.safetyStatusLabel(SafetyCheckStatus.couldNotComplete)}',
            message: check.missingInformation.isEmpty
                ? l10n.checkNotRunBody
                : check.missingInformation.join('\n'),
          ),
        ],
        for (final check in clear) ...[
          const SizedBox(height: 10),
          StatusBanner(
            tone: StatusTone.minor,
            title: l10n.safetyCheckLabel(check.type),
            message: [
              l10n.safetyStatusLabel(check.status),
              ...check.limitations,
            ].join('\n'),
          ),
        ],
        // The record is only used once the patient approves this pharmacist.
        if (analysis.checks.any(
          (check) => check.status == SafetyCheckStatus.couldNotComplete,
        )) ...[
          const SizedBox(height: 10),
          TextButton.icon(
            onPressed: () => context.push(PharmacistRoutes.lookupPath),
            icon: const Icon(Icons.person_search_outlined),
            label: Text(
              l10n.requestProfileForChecks,
              textAlign: TextAlign.center,
              style: Styles.smallParagraphSemiBold,
            ),
          ),
        ],
        const SizedBox(height: 10),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.doctorFinalDecision,
                style: Styles.smallParagraphSemiBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              Text(l10n.doctorFinalDecisionBody, style: muted),
            ],
          ),
        ),
        if (analysis.disclaimer.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(analysis.disclaimer, style: muted),
        ],
      ],
    );
  }
}
