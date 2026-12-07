import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/settings_tile_data.dart';
import 'package:roshita/core/widgets/settings_tile_group.dart';

/// The content of [HelpSupportView].
class HelpSupportViewBody extends StatelessWidget {
  const HelpSupportViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    SettingsTileData tile(
      IconData icon,
      String title,
      String subtitle,
      String path,
    ) => SettingsTileData(
      icon: AppIconData(icon),
      title: title,
      subtitle: subtitle,
      onTap: () => context.push(path),
    );

    return ScrollableContent(
      children: [
        ScreenHeader(
          title: l10n.helpAndSupport,
          onBack: () => context.popOrGo(AppRouter.homePath),
        ),
        const SizedBox(height: 24),
        SettingsTileGroup(
          tiles: [
            tile(
              Icons.help_outline,
              l10n.faqs,
              l10n.faqsSubtitle,
              AppRouter.faqsPath,
            ),
            tile(
              Icons.mail_outline,
              l10n.contactUs,
              l10n.contactUsSubtitle,
              AppRouter.contactUsPath,
            ),
            tile(
              Icons.warning_amber_rounded,
              l10n.reportAnIssue,
              l10n.reportAnIssueSubtitle,
              AppRouter.reportIssuePath,
            ),
          ],
        ),
      ],
    );
  }
}
