import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';
import 'package:roshita/features/settings/presentation/views/widgets/session_tile.dart';

/// The content of [SessionsView].
class SessionsViewBody extends StatelessWidget {
  const SessionsViewBody({super.key, required this.authRepo});

  final AuthRepo authRepo;

  Future<void> _end(BuildContext context, AccountSession session) async {
    final l10n = context.l10n;
    final sessions = context.read<LoadCubit<List<AccountSession>>>();
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.phonelink_erase,
      title: l10n.endSessionTitle,
      message: l10n.endSessionMessage,
      confirmLabel: l10n.endSession,
    );
    if (!confirmed || !context.mounted) return;
    final ended = await sessions.perform(() => authRepo.endSession(session.id));
    if (!context.mounted) return;
    context.showMessage(ended ? l10n.sessionEnded : l10n.somethingWentWrong);
  }

  Future<void> _endAll(BuildContext context) async {
    final l10n = context.l10n;
    final session = context.read<SessionCubit>();
    final router = GoRouter.of(context);
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.logout,
      title: l10n.logOutEverywhere,
      message: l10n.logOutEverywhereMessage,
      confirmLabel: l10n.logOutEverywhere,
    );
    if (!confirmed || !context.mounted) return;
    final result = await authRepo.logoutAll();
    if (!context.mounted) return;
    if (result.isLeft()) return context.showMessage(l10n.somethingWentWrong);
    session.refresh();
    router.go(AppRouter.loginPath);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<List<AccountSession>>>().load,
      children: [
        ScreenHeader(
          title: l10n.activeSessions,
          onBack: () => context.popOrGo(AppRouter.accountSettingsPath),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.activeSessionsNote,
          style: Styles.smallParagraphRegular.copyWith(
            color: context.colors.textMuted,
          ),
        ),
        const SizedBox(height: 16),
        LoadStateView<List<AccountSession>>(
          builder: (context, sessions) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final session in sessions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SessionTile(
                    session: session,
                    onEnd: () => _end(context, session),
                  ),
                ),
              const SizedBox(height: 12),
              SecondaryButton(
                label: l10n.logOutEverywhere,
                leadingIcon: Icons.logout,
                onPressed: () => _endAll(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
