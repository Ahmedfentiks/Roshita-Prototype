import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/settings_tile_data.dart';
import 'package:roshita/core/widgets/settings_tile_group.dart';
import 'package:roshita/features/settings/presentation/views/widgets/log_out_button.dart';

/// A settings row that opens [path].
SettingsTileData settingsLink(
  BuildContext context,
  IconData icon,
  String title,
  String path,
) => SettingsTileData(
  icon: AppIconData(icon),
  title: title,
  onTap: () => context.push(path),
);

/// The Preferences and Support groups and the log out button that every
/// role's profile page ends with.
class ProfileLinkSections extends StatelessWidget {
  const ProfileLinkSections({super.key, this.showNotifications = true});

  /// Off for the administrator, who has no notification settings.
  final bool showNotifications;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsTileGroup(
          label: l10n.sectionPreferences,
          tiles: [
            if (showNotifications)
              settingsLink(
                context,
                Icons.notifications_none,
                l10n.notifications,
                AppRouter.notificationSettingsPath,
              ),
            settingsLink(
              context,
              Icons.contrast,
              l10n.appearance,
              AppRouter.appearancePath,
            ),
          ],
        ),
        SettingsTileGroup(
          label: l10n.sectionSupport,
          tiles: [
            settingsLink(
              context,
              Icons.help_outline,
              l10n.helpAndSupport,
              AppRouter.helpSupportPath,
            ),
            settingsLink(
              context,
              Icons.article_outlined,
              l10n.aboutRoshita,
              AppRouter.aboutPath,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const LogOutButton(),
      ],
    );
  }
}
