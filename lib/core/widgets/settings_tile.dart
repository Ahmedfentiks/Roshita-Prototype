import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/settings_tile_data.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({super.key, required this.data});

  final SettingsTileData data;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hasSubtitle = data.subtitle != null;
    return InkWell(
      onTap: data.onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: hasSubtitle ? 14 : 8,
        ),
        child: Row(
          children: [
            IconBadge(icon: data.icon, size: hasSubtitle ? 40 : 32),
            SizedBox(width: hasSubtitle ? 8 : 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: hasSubtitle
                        ? Styles.titleSemiBold.copyWith(
                            color: colors.textPrimary,
                          )
                        : Styles.paragraphMedium.copyWith(color: colors.accent),
                  ),
                  if (hasSubtitle)
                    Text(
                      data.subtitle!,
                      style: Styles.paragraphRegular.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 24, color: colors.textMuted),
          ],
        ),
      ),
    );
  }
}
