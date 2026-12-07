import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/password_field.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/manager/login/login_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/check_email_view.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_checkbox.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_footer_link.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/google_auth_section.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/link_text.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_title.dart';

/// The content of [LoginView].
class LoginViewBody extends StatefulWidget {
  const LoginViewBody({
    super.key,
    required this.onAuthenticated,
    this.showGoogle = false,
  });

  /// The account itself decides where a successful log in leads.
  final VoidCallback onAuthenticated;

  /// Whether "Continue with Google" is offered: it is set up on this device.
  final bool showGoogle;

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() => context.read<LoginCubit>().login(
    email: _email.text,
    password: _password.text,
    rememberMe: _rememberMe,
  );

  void _clearError(String _) => context.read<LoginCubit>().reset();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<LoginCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) widget.onAuthenticated();
      },
      builder: (context, state) {
        // Without an account there is nothing to log in to, so the button
        // makes way for the message until the form changes.
        final hideButton = state.authError == AuthError.accountNotFound;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            AuthTitle(title: l10n.welcomeBack),
            const SizedBox(height: 32),
            AppTextField(
              label: l10n.emailAddress,
              hint: l10n.emailHint,
              controller: _email,
              prefixIcon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              onChanged: _clearError,
            ),
            const SizedBox(height: 16),
            PasswordField(
              label: l10n.password,
              hint: l10n.passwordHint,
              controller: _password,
              onChanged: _clearError,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                AuthCheckbox(
                  value: _rememberMe,
                  semanticLabel: l10n.rememberMe,
                  onChanged: (value) => setState(() => _rememberMe = value),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    l10n.rememberMe,
                    style: Styles.paragraphRegular.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ),
                LinkText(
                  label: l10n.forgotPasswordLink,
                  style: Styles.paragraphMedium,
                  onTap: () => context.push(AppRouter.forgotPasswordPath),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Closing the Google picker is a choice, not an error.
            if (state is SubmissionFailure &&
                state.authError != AuthError.googleCancelled) ...[
              ErrorBanner(message: l10n.failureMessage(state.failure)),
              const SizedBox(height: 14),
            ],
            if (state.authError == AuthError.googleRegistrationRequired) ...[
              SecondaryButton(
                label: l10n.googleSignUp,
                leadingIcon: Icons.person_add_alt_1_outlined,
                onPressed: () => context.push(AppRouter.googleSignUpPath),
              ),
              const SizedBox(height: 14),
            ],
            if (state.authError == AuthError.registrationIncomplete) ...[
              SecondaryButton(
                label: l10n.completeRegistration,
                leadingIcon: Icons.assignment_ind_outlined,
                onPressed: () =>
                    context.push(AppRouter.googleSignUpPath, extra: true),
              ),
              const SizedBox(height: 14),
            ],
            if (state.authError == AuthError.emailNotVerified) ...[
              SecondaryButton(
                label: l10n.resendVerificationEmail,
                leadingIcon: Icons.mark_email_unread_outlined,
                onPressed: () => context.push(
                  AppRouter.checkEmailPath,
                  extra: (
                    email: _email.text.trim(),
                    purpose: EmailLinkPurpose.verification,
                    emailSent: true,
                    needsApproval: false,
                    justSent: false,
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            if (!hideButton) ...[
              PrimaryButton(
                label: l10n.logIn,
                showArrow: true,
                isLoading: state is SubmissionLoading,
                onPressed: _submit,
              ),
              const SizedBox(height: 14),
            ],
            if (widget.showGoogle && !hideButton) ...[
              GoogleAuthSection(
                onPressed: state is SubmissionLoading
                    ? null
                    : () => context.read<LoginCubit>().loginWithGoogle(
                        rememberMe: _rememberMe,
                      ),
              ),
              const SizedBox(height: 20),
            ],
            AuthFooterLink(
              question: l10n.noAccountQuestion,
              linkLabel: l10n.signUp,
              onTap: () => context.push(AppRouter.signUpPath),
            ),
          ],
        );
      },
    );
  }
}
