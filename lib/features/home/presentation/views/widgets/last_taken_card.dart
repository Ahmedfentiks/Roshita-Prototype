import 'package:flutter/material.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/home/presentation/views/widgets/summary_card.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';

class LastTakenCard extends StatelessWidget {
  const LastTakenCard({super.key, required this.lastTaken});

  final TakenDose? lastTaken;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final taken = lastTaken;
    return SummaryCard(
      icon: AssetsData.lastTakenIcon,
      title: l10n.lastTaken,
      subtitle: taken == null
          ? l10n.noDoseTakenYet
          : l10n.lastTakenLine(
              taken.medication,
              context.formatMoment(taken.takenAt),
            ),
    );
  }
}
