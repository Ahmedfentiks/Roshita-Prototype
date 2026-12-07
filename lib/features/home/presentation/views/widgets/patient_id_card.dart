import 'package:roshita/core/utils/short_id.dart';
import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/user_avatar.dart';
import 'package:roshita/features/home/presentation/views/widgets/card_action.dart';

class PatientIdCard extends StatelessWidget {
  const PatientIdCard({
    super.key,
    required this.patientId,
    required this.avatarPath,
    required this.onShowId,
  });

  final String patientId;
  final String? avatarPath;
  final VoidCallback onShowId;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onShowId,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 7, 12, 7),
      child: Row(
        children: [
          UserAvatar(size: 56, imagePath: avatarPath),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.patientId,
                  style: Styles.smallParagraphRegular.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                Text(
                  '#${shortId(patientId)}',
                  textDirection: TextDirection.ltr,
                  style: Styles.smallParagraphSemiBold.copyWith(
                    color: context.colors.accent,
                  ),
                ),
              ],
            ),
          ),
          CardAction(label: context.l10n.viewYourId, onTap: onShowId),
        ],
      ),
    );
  }
}
