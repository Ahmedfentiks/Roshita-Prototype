import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/settings_tile_group.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/core/widgets/user_avatar.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/views/widgets/profile_link_sections.dart';

/// The content of [ProfessionalProfileView].
class ProfessionalProfileViewBody extends StatelessWidget {
  const ProfessionalProfileViewBody({super.key, this.onBack});

  /// Null where the tab has no back button.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final user = context.watch<SessionCubit>().state.user;
    final licence = user?.professional?.application;

    return ScrollableContent(
      // The licence status is decided on the server.
      onRefresh: context.read<SessionCubit>().refreshFromServer,
      children: [
        ScreenHeader(title: l10n.profileTitle, onBack: onBack),
        const SizedBox(height: 16),
        Center(child: UserAvatar(size: 112, imagePath: user?.avatarPath)),
        const SizedBox(height: 12),
        Text(
          user?.fullName ?? '',
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
        ),
        if (licence != null) ...[
          const SizedBox(height: 16),
          // Only approved professionals can log in. The server does not
          // return the licence number.
          StatusBanner(
            tone: StatusTone.safe,
            title: l10n.licenceVerified,
            message: licence.licenceId.isEmpty
                ? l10n.licenceApprovedByAdmin
                : '\u2066${licence.licenceId}\u2069',
          ),
        ],
        SettingsTileGroup(
          label: l10n.sectionAccount,
          tiles: [
            settingsLink(
              context,
              Icons.person_outline,
              l10n.accountSettings,
              AppRouter.accountSettingsPath,
            ),
          ],
        ),
        ProfileLinkSections(),
      ],
    );
  }
}
