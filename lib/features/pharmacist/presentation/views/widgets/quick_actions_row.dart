import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/quick_action_card.dart';

/// The shortcuts, in a row that scrolls sideways.
class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({super.key, required this.waitingRequests});

  final int waitingRequests;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    QuickActionCard action(
      IconData icon,
      String label,
      String path, {
      int count = 0,
    }) => QuickActionCard(
      icon: icon,
      label: label,
      count: count,
      onTap: () => context.push(path),
    );

    final cards = [
      action(
        Icons.person_search_outlined,
        l10n.findPatient,
        PharmacistRoutes.lookupPath,
      ),
      action(
        Icons.medication_liquid_outlined,
        l10n.drugAlternativesTitle,
        PharmacistRoutes.drugAlternativesPath,
      ),
      action(
        Icons.menu_book_outlined,
        l10n.drugGuideTitle,
        PharmacistRoutes.drugGuidePath,
      ),
      action(
        Icons.note_add_outlined,
        l10n.newPrescriptionTitle,
        PharmacistRoutes.recordPath,
      ),
      action(Icons.password, l10n.openPrescription, PharmacistRoutes.openPath),
      action(
        Icons.lock_person_outlined,
        l10n.accessRequests,
        PharmacistRoutes.accessRequestsPath,
        count: waitingRequests,
      ),
      action(Icons.search, l10n.search, PharmacistRoutes.searchPath),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, card) in cards.indexed) ...[
              if (index > 0) const SizedBox(width: 10),
              card,
            ],
          ],
        ),
      ),
    );
  }
}
