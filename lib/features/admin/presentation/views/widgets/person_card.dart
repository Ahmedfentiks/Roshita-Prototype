import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/features/admin/presentation/views/widgets/name_and_role.dart';

/// A person in one of the administrator's lists.
class PersonCard extends StatelessWidget {
  const PersonCard({
    super.key,
    required this.name,
    required this.role,
    required this.detail,
    required this.onTap,
    this.flag,
  });

  final String name;
  final String role;
  final String detail;

  /// What stands out about them, if anything does.
  final Flag? flag;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          InitialsAvatar(name: name),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NameAndRole(name: name, role: role),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: Styles.caption.copyWith(color: colors.textMuted),
                ),
                if (flag case final flag?) ...[
                  const SizedBox(height: 8),
                  StatusChip(label: flag.label, tone: flag.tone),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: colors.textMuted),
        ],
      ),
    );
  }
}
