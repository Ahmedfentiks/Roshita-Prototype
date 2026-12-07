import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';

/// A row of the settings that opens another screen.
class SettingsLinkTile extends StatelessWidget {
  const SettingsLinkTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          IconBadge(icon: AppIconData(icon), size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: Styles.paragraphMedium.copyWith(color: colors.textPrimary),
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: colors.textMuted),
        ],
      ),
    );
  }
}
