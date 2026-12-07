import 'package:roshita/core/utils/short_id.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/settings_tile_group.dart';
import 'package:roshita/core/widgets/user_avatar.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/views/widgets/profile_link_sections.dart';

/// The content of [ProfileView].
class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.watch<SessionCubit>().state.user;

    return ScrollableContent(
      onRefresh: context.read<SessionCubit>().refreshFromServer,
      children: [
        ScreenHeader(title: l10n.profileTitle),
        const SizedBox(height: 16),
        Center(child: UserAvatar(size: 128, imagePath: user?.avatarPath)),
        const SizedBox(height: 16),
        Text(
          user?.fullName ?? '',
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        if (user != null)
          Center(
            child: TextButton(
              onPressed: () => context.push(AppRouter.patientIdPath),
              child: Text(
                '#${shortId(user.patientId)}',
                textDirection: TextDirection.ltr,
                style: Styles.paragraphRegular.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ),
        SettingsTileGroup(
          label: l10n.sectionAccount,
          tiles: [
            settingsLink(
              context,
              Icons.person_outline,
              l10n.accountSettings,
              AppRouter.accountSettingsPath,
            ),
            settingsLink(
              context,
              Icons.favorite_border,
              l10n.medicalProfile,
              AppRouter.medicalProfilePath,
            ),
            settingsLink(
              context,
              Icons.local_pharmacy_outlined,
              l10n.pharmacistAccess,
              AppRouter.myPharmacistsPath,
            ),
          ],
        ),
        ProfileLinkSections(),
      ],
    );
  }
}
