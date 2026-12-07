import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/manager/account_settings/account_settings_cubit.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_delete_account_dialog.dart';
import 'package:roshita/features/settings/presentation/views/widgets/delete_account_tile.dart';
import 'package:roshita/features/settings/presentation/views/widgets/editable_field.dart';
import 'package:roshita/features/settings/presentation/views/widgets/link_google_tile.dart';
import 'package:roshita/features/settings/presentation/views/widgets/photo_editor.dart';
import 'package:roshita/features/settings/presentation/views/widgets/settings_link_tile.dart';

/// The content of [AccountSettingsView].
class AccountSettingsViewBody extends StatefulWidget {
  const AccountSettingsViewBody({super.key, this.showGoogle = false});

  /// Whether linking a Google account is offered: it is set up on this device.
  final bool showGoogle;

  @override
  State<AccountSettingsViewBody> createState() =>
      _AccountSettingsViewBodyState();
}

class _AccountSettingsViewBodyState extends State<AccountSettingsViewBody> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  final _password = TextEditingController();
  final _currentPassword = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = context.read<SessionCubit>().state.user;
    _name = TextEditingController(text: user?.fullName);
    _email = TextEditingController(text: user?.email);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _currentPassword.dispose();
    super.dispose();
  }

  void _save() => context.read<AccountSettingsCubit>().save(
    fullName: _name.text,
    email: _email.text,
    newPassword: _password.text,
    currentPassword: _currentPassword.text,
  );

  void _clearResult(String _) => context.read<AccountSettingsCubit>().reset();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<AccountSettingsCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          final update = context.read<AccountSettingsCubit>().update;
          _password.clear();
          _currentPassword.clear();
          context.read<SessionCubit>().refresh();
          if (update?.passwordChanged ?? false) {
            // The server ended every session.
            context
              ..showMessage(l10n.passwordChangedLogInAgain)
              ..go(AppRouter.loginPath);
            return;
          }
          if (update?.emailChangePending ?? false) {
            context.showMessage(l10n.emailChangeLinkSent(_email.text.trim()));
            return;
          }
          context.showMessage(l10n.changesSaved);
        }
      },
      builder: (context, state) => ScrollableContent(
        children: [
          ScreenHeader(
            title: l10n.accountSettings,
            onBack: () => context.popOrGo(AppRouter.homePath),
          ),
          const SizedBox(height: 16),
          PhotoEditor(
            imagePath: context.read<SessionCubit>().state.user?.avatarPath,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.personalInformation,
            style: Styles.subtitleMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          EditableField(
            label: l10n.fullName,
            controller: _name,
            onChanged: _clearResult,
          ),
          const SizedBox(height: 12),
          EditableField(
            label: l10n.emailAddress,
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            onChanged: _clearResult,
          ),
          const SizedBox(height: 12),
          // The current password is never kept, only replaced.
          EditableField(
            label: l10n.newPassword,
            hint: '••••••••••••',
            controller: _password,
            obscureText: true,
            onChanged: _clearResult,
          ),
          const SizedBox(height: 12),
          EditableField(
            label: l10n.currentPassword,
            hint: l10n.currentPasswordHint,
            controller: _currentPassword,
            obscureText: true,
            onChanged: _clearResult,
          ),
          const SizedBox(height: 16),
          SettingsLinkTile(
            icon: Icons.devices_outlined,
            label: l10n.activeSessions,
            onTap: () => context.push(AppRouter.sessionsPath),
          ),
          const SizedBox(height: 12),
          if (widget.showGoogle) ...[
            const LinkGoogleTile(),
            const SizedBox(height: 12),
          ],
          DeleteAccountTile(
            onTap: () =>
                showDeleteAccountDialog(context, showGoogle: widget.showGoogle),
          ),
          const SizedBox(height: 14),
          if (state is SubmissionFailure) ...[
            ErrorBanner(message: l10n.failureMessage(state.failure)),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.saveChanges,
            isLoading: state is SubmissionLoading,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
