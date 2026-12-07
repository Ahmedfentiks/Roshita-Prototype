import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/detail_rows.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/result_hero.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The content of [DispensedView].
class DispensedViewBody extends StatelessWidget {
  const DispensedViewBody({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FooterScrollView(
      footer: [
        PrimaryButton(
          label: l10n.viewPrescription,
          onPressed: () => context.popOrGo(
            PharmacistRoutes.prescriptionPath(prescriptionId),
          ),
        ),
        SecondaryButton(
          label: l10n.backToDashboard,
          leadingIcon: Icons.home_outlined,
          onPressed: () => context.go(PharmacistRoutes.homePath),
        ),
      ],
      children: [
        FlowHeader(title: l10n.dispensingRecorded),
        ResultHero(
          icon: Icons.check,
          succeeded: true,
          title: l10n.dispensingRecorded,
          message: l10n.dispensingRecordedBody(
            leftToRight('RX-$prescriptionId'),
          ),
        ),
        const SizedBox(height: 16),
        PharmacistLoadView<Prescription>(
          shape: LoadingShape.detail,
          builder: (context, prescription) {
            final chip = l10n.prescriptionChip(prescription);
            return AppCard(
              child: DetailRows(
                rows: {
                  l10n.statusLabel: StatusChip(
                    label: chip.label,
                    tone: chip.tone,
                  ),
                  if (prescription.patientName != null)
                    l10n.rolePatient: DetailRows.value(
                      context,
                      prescription.patientName!,
                    ),
                  l10n.medicationsInPrescription: DetailRows.value(
                    context,
                    '${prescription.items.length}',
                  ),
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
