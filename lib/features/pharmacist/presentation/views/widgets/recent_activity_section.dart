import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/entities/recent_activity.dart';
import 'package:roshita/features/pharmacist/domain/helpers/recent_activities.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart';

/// The latest access requests, those sent while the app has been open.
class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({super.key, required this.requests});

  final List<SentAccessRequest> requests;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final activities = recentActivities(requests);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (activities.isEmpty) InfoNote(text: l10n.noRecentActivity),
        for (final activity in activities)
          switch (activity) {
            AccessRequestActivity(:final request) => PharmacistListCard(
              icon: Icons.lock_person_outlined,
              title: l10n.accessRequestActivity,
              lines: [
                request.patient.fullName,
                context.formatMoment(activity.at.toLocal()),
              ],
              chip: l10n.accessChip(request.patient.access),
              onTap: () => context.push(
                PharmacistRoutes.accessPath(request.patient.patientId),
              ),
            ),
          },
      ],
    );
  }
}
