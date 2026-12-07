import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/views/widgets/profile_link_sections.dart';

/// The content of [AdminProfileView].
class AdminProfileViewBody extends StatelessWidget {
  const AdminProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final user = context.watch<SessionCubit>().state.user;

    return ScrollableContent(
      children: [
        // A tab is a top level page, so it has no back button.
        ScreenHeader(title: l10n.moreTitle),
        const SizedBox(height: 16),
        Center(child: InitialsAvatar(name: user?.fullName ?? '', size: 96)),
        const SizedBox(height: 12),
        Text(
          user?.fullName ?? '',
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
        ),
        Text(
          l10n.administrator,
          textAlign: TextAlign.center,
          style: Styles.smallParagraphRegular.copyWith(
            color: colors.textSecondary,
          ),
        ),
        const SizedBox(height: 16),
        RecordCard(
          leading: const IconBadge(
            icon: AppIconData(Icons.campaign_outlined),
            size: 44,
            iconSize: 22,
          ),
          title: l10n.announcementsTitle,
          lines: [l10n.announcementsSubtitle],
          onTap: () => context.push(AdminRoutes.announcementsPath),
        ),
        const SizedBox(height: 12),
        RecordCard(
          leading: const IconBadge(
            icon: AppIconData(Icons.delete_sweep_outlined),
            size: 44,
            iconSize: 22,
          ),
          title: l10n.erasureTitle,
          lines: [l10n.erasureSubtitle],
          onTap: () => context.push(AdminRoutes.erasuresPath),
        ),
        const SizedBox(height: 12),
        RecordCard(
          leading: const IconBadge(
            icon: AppIconData(Icons.history),
            size: 44,
            iconSize: 22,
          ),
          title: l10n.auditLogTitle,
          lines: [l10n.auditLogSubtitle],
          onTap: () => context.push(AdminRoutes.auditPath),
        ),
        const SizedBox(height: 16),
        ProfileLinkSections(showNotifications: false),
      ],
    );
  }
}
