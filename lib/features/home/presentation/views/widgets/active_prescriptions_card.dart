import 'package:flutter/material.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/home/presentation/views/widgets/card_action.dart';
import 'package:roshita/features/home/presentation/views/widgets/summary_card.dart';

class ActivePrescriptionsCard extends StatelessWidget {
  const ActivePrescriptionsCard({
    super.key,
    required this.summary,
    required this.onView,
  });

  final DashboardSummary summary;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    return SummaryCard(
      icon: AssetsData.rxPillIcon,
      title: context.l10n.activePrescriptions,
      subtitle: context.l10n.activePrescriptionsSummary(
        summary.activePrescriptions,
        summary.activeMedications,
      ),
      trailing: CardAction(label: context.l10n.view, onTap: onView),
    );
  }
}
