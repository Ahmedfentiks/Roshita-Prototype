import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/usecases/manage_user_use_case.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/helpers/user_dialogs.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/admin/presentation/views/widgets/person_header_card.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';

/// The content of [UserDetailView], once the account is there.
class UserDetailViewBody extends StatelessWidget {
  const UserDetailViewBody({
    super.key,
    required this.user,
    required this.manage,
  });

  final ManagedUserDetails user;
  final ManageUserUseCase manage;

  /// Runs one step, then reads the account again so that the page shows what
  /// the server now holds. [message] is said once it worked.
  void _run(
    BuildContext context,
    Future<Either<Failure, Unit>> Function() step,
    String message, {
    bool leaves = false,
  }) {
    final actions = context.read<ActionCubit>();
    final load = context.read<LoadCubit<ManagedUserDetails>>();
    final messenger = context;
    actions.submit(() async {
      final result = await step();
      if (result.isRight()) {
        if (messenger.mounted) messenger.showMessage(message);
        if (leaves) {
          if (messenger.mounted) messenger.popOrGo(AdminRoutes.homePath);
        } else {
          await load.load();
        }
      }
      return result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final actions = context.watch<ActionCubit>().state;
    final isBusy = actions is SubmissionLoading;
    final isActive = user.status == AccountStatus.active;

    return FooterScrollView(
      onRefresh: context.read<LoadCubit<ManagedUserDetails>>().load,
      footer: [
        if (actions case SubmissionFailure(:final failure))
          ErrorBanner(message: l10n.adminMessage(failure)),
      ],
      children: [
        AdminHeader(title: l10n.accountDetailsTitle),
        PersonHeaderCard(
          name: user.fullName,
          role: user.roles.map(l10n.accountRoleName).join(', '),
          lines: ['\u2066${user.email}\u2069'],
        ),
        const SizedBox(height: 8),
        if (!isActive)
          StatusBanner(
            tone: user.status == AccountStatus.suspended
                ? StatusTone.moderate
                : StatusTone.critical,
            title: l10n.accountStatusName(user.status),
            message: switch (user.suspendedUntil) {
              final until? when user.status == AccountStatus.suspended =>
                l10n.suspendedUntilDate(context.formatDate(until.toLocal())),
              _ => '',
            },
          ),
        if (!isActive) const SizedBox(height: 8),
        _Facts(user: user),
        const SizedBox(height: 16),
        SecondaryButton(
          label: l10n.actionEditName,
          leadingIcon: Icons.edit_outlined,
          onPressed: isBusy ? null : () => _editName(context),
        ),
        const SizedBox(height: 10),
        if (isActive) ...[
          SecondaryButton(
            label: l10n.actionSuspend,
            leadingIcon: Icons.pause_circle_outline,
            onPressed: isBusy ? null : () => _suspend(context),
          ),
          const SizedBox(height: 10),
        ],
        if (user.status != AccountStatus.deactivated) ...[
          SecondaryButton(
            label: l10n.actionDeactivate,
            leadingIcon: Icons.block,
            onPressed: isBusy ? null : () => _deactivate(context),
          ),
          const SizedBox(height: 10),
        ],
        if (!isActive) ...[
          SecondaryButton(
            label: l10n.actionActivate,
            leadingIcon: Icons.check_circle_outline,
            onPressed: isBusy ? null : () => _activate(context),
          ),
          const SizedBox(height: 10),
        ],
        SecondaryButton(
          label: l10n.actionChangeRole,
          leadingIcon: Icons.swap_horiz,
          onPressed: isBusy ? null : () => _changeRole(context),
        ),
        const SizedBox(height: 10),
        _DeleteButton(
          label: l10n.actionDeleteAccount,
          onPressed: isBusy ? null : () => _delete(context),
        ),
      ],
    );
  }

  Future<void> _editName(BuildContext context) async {
    final name = await showNameDialog(context, user.fullName);
    if (name == null || !context.mounted) return;
    _run(
      context,
      () => manage.rename(user.id, name),
      context.l10n.userNameSaved,
    );
  }

  Future<void> _suspend(BuildContext context) async {
    final choice = await showSuspendDialog(context);
    if (choice == null || !context.mounted) return;
    _run(
      context,
      () => manage.suspend(user.id, until: choice.until, reason: choice.reason),
      context.l10n.userSuspendedDone,
    );
  }

  Future<void> _deactivate(BuildContext context) async {
    final reason = await showDeactivateDialog(context);
    if (reason == null || !context.mounted) return;
    _run(
      context,
      () => manage.deactivate(user.id, reason),
      context.l10n.userDeactivatedDone,
    );
  }

  Future<void> _activate(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.check_circle_outline,
      title: l10n.activateTitle,
      message: l10n.activateBody,
      confirmLabel: l10n.confirmActivate,
    );
    if (!confirmed || !context.mounted) return;
    _run(context, () => manage.activate(user.id), l10n.userActivatedDone);
  }

  Future<void> _changeRole(BuildContext context) async {
    final choice = await showRoleDialog(context, user.role);
    if (choice == null || !context.mounted) return;
    _run(
      context,
      () => manage.changeRole(user.id, choice.role, choice.reason),
      context.l10n.userRoleChangedDone,
    );
  }

  Future<void> _delete(BuildContext context) async {
    final choice = await showDeleteDialog(context);
    if (choice == null || !context.mounted) return;
    _run(
      context,
      () => manage.delete(
        user.id,
        confirmation: choice.confirmation,
        reason: choice.reason,
      ),
      context.l10n.userDeletedDone,
      leaves: true,
    );
  }
}

/// What the account can sign in with, and whether it is in good order.
class _Facts extends StatelessWidget {
  const _Facts({required this.user});

  final ManagedUserDetails user;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final professional = user.professional;
    final lines = [
      if (user.emailConfirmed)
        l10n.emailConfirmedLine
      else
        l10n.emailNotConfirmed,
      if (user.hasPassword) l10n.signsInWithPassword,
      if (user.hasGoogleLogin) l10n.signsInWithGoogle,
      if (user.hasPatientProfile) l10n.hasPatientProfileLine,
      if (professional != null)
        l10n.professionalLicenceLine(
          professional.licenceNumber,
          professional.verificationStatus,
        ),
    ];
    return StatusBanner(tone: StatusTone.minor, message: lines.join('\n'));
  }
}

class _DeleteButton extends StatelessWidget {
  const _DeleteButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final danger = context.colors.danger;
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.delete_outline),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        foregroundColor: danger,
        side: BorderSide(color: danger),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
