import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/user_avatar.dart';

/// The colored band that greets the pharmacist. The sheet of the page slides
/// over its lower edge, so it has no rounded corners of its own.
class PharmacistHomeHeader extends StatelessWidget {
  const PharmacistHomeHeader({
    super.key,
    required this.name,
    required this.onNotifications,
    required this.onProfile,
    this.hasUnread = false,
    this.avatarPath,
  });

  final String name;
  final String? avatarPath;
  final bool hasUnread;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
      color: colors.primary,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.helloName(name),
                  style: Styles.titleSemiBold.copyWith(color: colors.onPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.howCanWeHelp,
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
              ],
            ),
          ),
          Badge(
            isLabelVisible: hasUnread,
            smallSize: 8,
            backgroundColor: colors.errorText,
            alignment: const AlignmentDirectional(0.4, -0.6),
            child: IconButton(
              tooltip: l10n.notifications,
              onPressed: onNotifications,
              icon: Icon(Icons.notifications_none, color: colors.onPrimary),
            ),
          ),
          const SizedBox(width: 4),
          Semantics(
            button: true,
            label: l10n.navProfile,
            child: InkWell(
              onTap: onProfile,
              customBorder: const CircleBorder(),
              child: UserAvatar(size: 48, imagePath: avatarPath),
            ),
          ),
        ],
      ),
    );
  }
}
