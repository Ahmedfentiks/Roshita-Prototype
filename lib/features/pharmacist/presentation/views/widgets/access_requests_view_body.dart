import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/access_requests_watcher.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart';

/// The content of [AccessRequestsView].
class AccessRequestsViewBody extends StatefulWidget {
  const AccessRequestsViewBody({
    super.key,
    required this.requests,
    required this.refreshRequests,
    this.pushes,
  });

  final List<SentAccessRequest> Function() requests;
  final Future<bool> Function() refreshRequests;
  final Stream<void>? pushes;

  @override
  State<AccessRequestsViewBody> createState() => _AccessRequestsViewBodyState();
}

class _AccessRequestsViewBodyState extends State<AccessRequestsViewBody> {
  Future<void> _refresh() async {
    final changed = await widget.refreshRequests();
    if (changed && mounted) setState(() {});
  }

  Future<void> _open(String patientId) async {
    await context.push(PharmacistRoutes.accessPath(patientId));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final requests = widget.requests();
    return AccessRequestsWatcher(
      refresh: _refresh,
      pushes: widget.pushes,
      child: ScrollableContent(
        onRefresh: _refresh,
        children: [
          const SizedBox(height: 8),
          LargeHeader(
            title: l10n.accessRequests,
            subtitle: l10n.accessRequestsHint,
            onBack: () => context.popOrGo(PharmacistRoutes.homePath),
          ),
          const SizedBox(height: 16),
          InfoNote(text: l10n.accessRequestsScope),
          const SizedBox(height: 12),
          if (requests.isEmpty) InfoNote(text: l10n.noAccessRequests),
          for (final request in requests)
            PharmacistListCard(
              icon: Icons.person_outline,
              title: request.patient.fullName,
              lines: [
                l10n.sentOn(context.formatDate(request.requestedAt.toLocal())),
                context.formatTime(request.requestedAt.toLocal()),
              ],
              chip: l10n.accessChip(request.patient.access),
              onTap: () => _open(request.patient.patientId),
            ),
        ],
      ),
    );
  }
}
