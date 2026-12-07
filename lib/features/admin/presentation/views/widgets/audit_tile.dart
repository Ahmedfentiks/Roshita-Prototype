import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';

/// One thing an administrator did.
class AuditTile extends StatelessWidget {
  const AuditTile({super.key, required this.entry});

  final AuditEntry entry;

  static IconData _icon(String action) => switch (action) {
    'UserActivated' => Icons.check_circle_outline,
    'UserDeactivated' => Icons.block,
    'UserSuspended' => Icons.pause_circle_outline,
    'UserRoleChanged' => Icons.swap_horiz,
    'UserUpdated' => Icons.edit_outlined,
    'UserDeleted' => Icons.delete_outline,
    'NotificationBroadcastSent' => Icons.campaign_outlined,
    'PharmacistApproved' => Icons.verified_outlined,
    'PharmacistRejected' => Icons.gpp_bad_outlined,
    _ => Icons.history,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final previous = entry.previousValue ?? '';
    final next = entry.newValue ?? '';
    return RecordCard(
      leading: IconBadge(
        icon: AppIconData(_icon(entry.action)),
        size: 44,
        iconSize: 22,
      ),
      title: l10n.auditActionName(entry.action),
      lines: [
        l10n.auditBy(entry.adminName),
        context.formatMoment(entry.occurredAt.toLocal()),
        // An announcement names who it went to; a change, from what to what.
        if (entry.action == 'NotificationBroadcastSent' && next.isNotEmpty)
          l10n.sentToAudience(l10n.audienceName(next))
        else if (previous.isNotEmpty)
          '\u2066${l10n.auditChange(previous, next)}\u2069'
        else if (next.isNotEmpty)
          '\u2066$next\u2069',
        if (entry.reason case final reason? when reason.isNotEmpty) reason,
      ],
    );
  }
}
