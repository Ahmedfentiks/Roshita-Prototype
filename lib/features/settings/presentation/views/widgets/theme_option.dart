import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/presentation/views/widgets/option_tile.dart';

class ThemeOption extends StatelessWidget {
  const ThemeOption({
    super.key,
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  final AppThemeChoice theme;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isLight = theme == AppThemeChoice.light;
    final onDarkScreen = Theme.of(context).brightness == Brightness.dark;
    // The moon's navy would disappear on a dark screen.
    final color = isLight
        ? AppColors.lightAccent
        : onDarkScreen
        ? context.colors.accent
        : AppColors.deepNavy;

    return OptionTile(
      selected: selected,
      onTap: onTap,
      height: 112,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isLight ? Icons.wb_sunny : Icons.nightlight_round,
            color: color,
            size: 32,
          ),
          const SizedBox(height: 4),
          Text(
            isLight ? context.l10n.light : context.l10n.dark,
            style: Styles.paragraphRegular.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
