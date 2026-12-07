import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_pill.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/manager/forgot_password/forgot_password_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/check_email_view.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/centered_heading.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/recovery_illustration.dart';

/// The content of [ForgotPasswordView].
class ForgotPasswordViewBody extends StatefulWidget {
  const ForgotPasswordViewBody({super.key});

  @override
  State<ForgotPasswordViewBody> createState() => _ForgotPasswordViewBodyState();
}

class _ForgotPasswordViewBodyState extends State<ForgotPasswordViewBody> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() => context.read<ForgotPasswordCubit>().sendLink(_email.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<ForgotPasswordCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          context.push(
            AppRouter.checkEmailPath,
            extra: (
              email: _email.text.trim(),
              purpose: EmailLinkPurpose.passwordReset,
              emailSent: true,
              needsApproval: false,
              justSent: true,
            ),
          );
        }
      },
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 28),
          const Center(child: RecoveryIllustration()),
          const SizedBox(height: 8),
          Center(
            child: InfoPill(
              label: l10n.accountRecovery,
              icon: Icons.verified_user,
            ),
          ),
          const SizedBox(height: 16),
          CenteredHeading(
            title: l10n.forgotPasswordTitle,
            body: l10n.forgotPasswordBody,
          ),
          const SizedBox(height: 32),
          AppTextField(
            label: l10n.registeredEmailAddress,
            hint: l10n.emailHint,
            controller: _email,
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            onChanged: (_) => context.read<ForgotPasswordCubit>().reset(),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 22),
          if (state is SubmissionFailure) ...[
            ErrorBanner(message: l10n.failureMessage(state.failure)),
            const SizedBox(height: 12),
          ],
          PrimaryButton(
            label: l10n.sendResetLink,
            showArrow: true,
            isLoading: state is SubmissionLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
