import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/presentation/views/widgets/option_tile.dart';

/// "EN" or "AR" above the name of the language in that language.
class LanguageOption extends StatelessWidget {
  const LanguageOption({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final name = switch (language) {
      AppLanguage.en => context.l10n.languageEnglish,
      AppLanguage.ar => context.l10n.languageArabic,
    };
    final color = context.colors.textPrimary;

    return OptionTile(
      selected: selected,
      onTap: onTap,
      height: 96,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            language.name.toUpperCase(),
            style: Styles.paragraphMedium.copyWith(color: color),
          ),
          Text(
            name,
            style: Styles.smallParagraphRegular.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
