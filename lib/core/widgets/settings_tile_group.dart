import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/settings_tile_data.dart';
import 'package:roshita/core/widgets/settings_tile.dart';

/// A card of navigation rows separated by dividers.
class SettingsTileGroup extends StatelessWidget {
  const SettingsTileGroup({super.key, required this.tiles, this.label});

  final String? label;
  final List<SettingsTileData> tiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 8),
            child: Text(
              label!,
              style: Styles.paragraphMedium.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, tile) in tiles.indexed) ...[
                if (index > 0)
                  Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: context.colors.tintSoft,
                  ),
                SettingsTile(data: tile),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
