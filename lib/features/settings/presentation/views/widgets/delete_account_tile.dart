import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';

class DeleteAccountTile extends StatelessWidget {
  const DeleteAccountTile({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          IconBadge(
            icon: const AppIconData(Icons.delete_outline),
            size: 30,
            color: context.colors.errorText,
            backgroundColor: context.colors.errorField,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.deleteAccount,
              style: Styles.paragraphMedium.copyWith(
                color: context.colors.errorText,
              ),
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: context.colors.textMuted),
        ],
      ),
    );
  }
}
