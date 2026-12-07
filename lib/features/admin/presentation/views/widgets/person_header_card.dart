import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/features/admin/presentation/views/widgets/name_and_role.dart';

/// Who a page is about, with lines under the name.
class PersonHeaderCard extends StatelessWidget {
  const PersonHeaderCard({
    super.key,
    required this.name,
    required this.role,
    this.lines = const [],
  });

  final String name;
  final String role;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          InitialsAvatar(name: name, size: 48),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NameAndRole(name: name, role: role),
                const SizedBox(height: 4),
                for (final line in lines)
                  Text(
                    line,
                    style: Styles.caption.copyWith(
                      color: context.colors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
