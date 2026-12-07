import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';

/// One device the account is signed in on, with a way to end it.
class SessionTile extends StatelessWidget {
  const SessionTile({super.key, required this.session, required this.onEnd});

  final AccountSession session;

  /// Ends the session. Not offered for the device in hand: that is logging out.
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Row(
        children: [
          Icon(Icons.smartphone, color: colors.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.deviceName.isEmpty
                      ? l10n.unknownDevice
                      : session.deviceName,
                  style: Styles.paragraphMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                Text(
                  l10n.lastActive(
                    context.formatMoment(session.lastActiveAt.toLocal()),
                  ),
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.textMuted,
                  ),
                ),
                if (session.isCurrent) ...[
                  const SizedBox(height: 6),
                  StatusChip(label: l10n.thisDevice, tone: StatusTone.safe),
                ],
              ],
            ),
          ),
          if (!session.isCurrent)
            TextButton(onPressed: onEnd, child: Text(l10n.endSession)),
        ],
      ),
    );
  }
}
