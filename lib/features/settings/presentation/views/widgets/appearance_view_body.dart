import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/section_heading.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/presentation/manager/appearance/appearance_cubit.dart';
import 'package:roshita/features/settings/presentation/views/widgets/language_option.dart';
import 'package:roshita/features/settings/presentation/views/widgets/theme_option.dart';

/// The content of [AppearanceView].
class AppearanceViewBody extends StatelessWidget {
  const AppearanceViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    /// Lays the options out side by side with equal widths.
    Widget options(List<Widget> children) => Row(
      children: [
        for (final (index, child) in children.indexed) ...[
          if (index > 0) const SizedBox(width: 38),
          Expanded(child: child),
        ],
      ],
    );

    return BlocBuilder<AppearanceCubit, AppPreferences>(
      builder: (context, preferences) {
        final cubit = context.read<AppearanceCubit>();

        return ScrollableContent(
          children: [
            ScreenHeader(
              title: l10n.appearance,
              onBack: () => context.popOrGo(AppRouter.homePath),
            ),
            SectionHeading(
              l10n.theme,
              top: 32,
              bottom: 16,
              primary: true,
              style: Styles.titleSemiBold,
            ),
            options([
              for (final theme in AppThemeChoice.values)
                ThemeOption(
                  theme: theme,
                  selected: preferences.theme == theme,
                  onTap: () => cubit.selectTheme(theme),
                ),
            ]),
            SectionHeading(
              l10n.language,
              top: 32,
              bottom: 16,
              primary: true,
              style: Styles.titleSemiBold,
            ),
            options([
              for (final language in AppLanguage.values)
                LanguageOption(
                  language: language,
                  selected: preferences.language == language,
                  onTap: () => cubit.selectLanguage(language),
                ),
            ]),
          ],
        );
      },
    );
  }
}
