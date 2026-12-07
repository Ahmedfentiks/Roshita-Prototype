import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/detail_rows.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/drug_safety/presentation/views/helpers/safety_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_alert_view.dart';

/// The content of [PharmacistAlertView].
class PharmacistAlertViewBody extends StatelessWidget {
  const PharmacistAlertViewBody({
    super.key,
    required this.prescriptionId,
    required this.alert,
  });

  final String prescriptionId;
  final AlertSelection alert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final (:check, :finding) = alert;
    final severity = finding.severity ?? finding.patientReportedSeverity;
    Widget value(String text) => DetailRows.value(context, text);

    return FooterScrollView(
      children: [
        FlowHeader(
          title: l10n.safetyAlertDetail,
          onBack: () =>
              context.popOrGo(PharmacistRoutes.safetyPath(prescriptionId)),
        ),
        StatusBanner(
          tone: StatusTone.critical,
          title: l10n.findingLabel(finding.type),
          message: finding.explanation,
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.whyThisAlert,
                style: Styles.smallParagraphSemiBold.copyWith(
                  color: colors.accent,
                ),
              ),
              DetailRows(
                rows: {
                  l10n.checkTypeLabel: value(l10n.safetyCheckLabel(check.type)),
                  if (finding.affectedDrugs.isNotEmpty)
                    l10n.affectedMedications: value(
                      finding.affectedDrugs
                          .map((drug) => drug.name)
                          .join(' + '),
                    ),
                  if (finding.patientFactor != null)
                    l10n.patientFactorLabel: value(finding.patientFactor!),
                  // The data often carries no severity, and says so.
                  l10n.severityLabel: value(severity ?? l10n.notProvided),
                  if (finding.source != null)
                    l10n.findingSourceLabel: value(finding.source!),
                },
              ),
            ],
          ),
        ),
        if (check.limitations.isNotEmpty) ...[
          const SizedBox(height: 12),
          StatusBanner(
            tone: StatusTone.minor,
            message: check.limitations.join('\n'),
          ),
        ],
      ],
    );
  }
}
