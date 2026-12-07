import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/activity_tabs.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_card.dart';

/// The status tabs and the prescriptions of the selected one.
class PrescriptionList extends StatelessWidget {
  const PrescriptionList({super.key, required this.prescriptions});

  final List<Prescription> prescriptions;

  @override
  Widget build(BuildContext context) {
    return ActivityTabs<Prescription>(
      items: prescriptions,
      isActive: (p) => p.status == PrescriptionStatus.active,
      emptyText: context.l10n.noPrescriptions,
      itemBuilder: (context, prescription) => PrescriptionCard(
        key: ValueKey(prescription.id),
        prescription: prescription,
        onTap: () => context.push(AppRouter.prescriptionPath(prescription.id)),
      ),
    );
  }
}
