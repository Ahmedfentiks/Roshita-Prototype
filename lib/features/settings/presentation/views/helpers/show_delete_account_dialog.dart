import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';

/// Asks for the password (or a Google confirmation, where it is set up) and
/// deletes the account on the server. The dialog stays open to show why when
/// it fails, such as a wrong password.
Future<void> showDeleteAccountDialog(
  BuildContext context, {
  bool showGoogle = false,
}) async {
  final session = context.read<SessionCubit>();
  final router = GoRouter.of(context);
  final deleted = await showAppDialog<bool>(
    context,
    dialog: _DeleteAccountDialog(session: session, showGoogle: showGoogle),
  );
  if (deleted ?? false) router.go(AppRouter.loginPath);
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.session, required this.showGoogle});

  final SessionCubit session;
  final bool showGoogle;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _password = TextEditingController();
  var _busy = false;
  Failure? _failure;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _delete({required bool useGoogle}) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failure = null;
    });
    final failure = await widget.session.deleteAccount(
      currentPassword: useGoogle ? null : _password.text,
      useGoogle: useGoogle,
    );
    if (!mounted) return;
    if (failure == null) {
      Navigator.of(context).pop(true);
      return;
    }
    final cancelled =
        failure is AuthFailure && failure.error == AuthError.googleCancelled;
    setState(() {
      _busy = false;
      _failure = cancelled ? null : failure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppDialog(
      icon: CircleAvatar(
        radius: 32,
        backgroundColor: AppColors.main2,
        child: SvgPicture.asset(
          AssetsData.deleteAccountIcon,
          width: 40,
          height: 40,
          excludeFromSemantics: true,
        ),
      ),
      title: l10n.deleteAccount,
      message: l10n.deleteAccountMessage,
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              label: l10n.currentPassword,
              hint: l10n.currentPasswordHint,
              controller: _password,
              obscureText: true,
              onChanged: (_) {
                if (_failure != null) setState(() => _failure = null);
              },
            ),
            if (_failure != null) ...[
              const SizedBox(height: 10),
              ErrorBanner(message: l10n.failureMessage(_failure!)),
            ],
            if (widget.showGoogle) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: _busy ? null : () => _delete(useGoogle: true),
                child: Text(
                  l10n.orUseGoogleToConfirm,
                  textAlign: TextAlign.center,
                  style: Styles.smallParagraphRegular.copyWith(
                    color: context.colors.accent,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        PrimaryButton(
          label: l10n.cancel,
          minHeight: 40,
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
        ),
        PrimaryButton(
          label: l10n.delete,
          minHeight: 40,
          isDestructive: true,
          isLoading: _busy,
          onPressed: () => _delete(useGoogle: false),
        ),
      ],
    );
  }
}
