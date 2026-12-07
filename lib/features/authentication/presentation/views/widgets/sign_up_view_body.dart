import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/password_field.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/professional_sign_up/professional_sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_footer_link.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_title.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/google_auth_section.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/licence_fields.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/role_selector.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/terms_agreement_row.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// The content of [SignUpView].
class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({
    super.key,
    required this.onRegistered,
    required this.onGoogleSignUp,
    this.showGoogle = false,
    this.initialRole = UserRole.patient,
  });

  /// The account still has to verify its email before it can log in.
  final ValueChanged<Registration> onRegistered;
  final UserRole initialRole;
  final bool showGoogle;
  final ValueChanged<UserRole> onGoogleSignUp;

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  // The roles share these, so switching keeps what was typed.
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _licence = TextEditingController();
  bool _acceptedTerms = false;
  late UserRole _role = widget.initialRole;

  bool get _isProfessional => _role != UserRole.patient;

  @override
  void dispose() {
    for (final controller in [_name, _email, _password, _licence]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_isProfessional) {
      context.read<SignUpCubit>().register(
        fullName: _name.text,
        email: _email.text,
        password: _password.text,
        acceptedTerms: _acceptedTerms,
      );
      return;
    }
    context.read<ProfessionalSignUpCubit>().register(
      role: _role,
      fullName: _name.text,
      email: _email.text,
      password: _password.text,
      application: LicenceApplication(
        licenceId: _licence.text,
        licenceCardName: '',
      ),
      acceptedTerms: _acceptedTerms,
    );
  }

  void _clearError([String? _]) {
    context.read<SignUpCubit>().reset();
    context.read<ProfessionalSignUpCubit>().reset();
  }

  void _selectRole(UserRole role) {
    if (role == _role) return;
    setState(() => _role = role);
    _clearError();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SignUpCubit, SubmissionState>(
          listener: (context, state) {
            final registration = context.read<SignUpCubit>().registration;
            if (state is SubmissionSuccess && registration != null) {
              widget.onRegistered(registration);
            }
          },
        ),
        BlocListener<ProfessionalSignUpCubit, SubmissionState>(
          listener: (context, state) {
            final registration = context
                .read<ProfessionalSignUpCubit>()
                .registration;
            if (state is SubmissionSuccess && registration != null) {
              widget.onRegistered(registration);
            }
          },
        ),
      ],
      child: Builder(builder: _buildForm),
    );
  }

  Widget _buildForm(BuildContext context) {
    final l10n = context.l10n;
    final patient = context.watch<SignUpCubit>().state;
    final professional = context.watch<ProfessionalSignUpCubit>().state;
    final state = _isProfessional ? professional : patient;
    final isSubmitting =
        patient is SubmissionLoading || professional is SubmissionLoading;
    final hideButton = state.authError == AuthError.emailAlreadyRegistered;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        AuthTitle(title: l10n.joinRoshita),
        const SizedBox(height: 20),
        RoleSelector(
          selected: _role,
          // The role is fixed while an account is being created.
          onSelected: isSubmitting ? (_) {} : _selectRole,
        ),
        const SizedBox(height: 20),
        AppTextField(
          label: l10n.fullName,
          hint: l10n.fullNameHint,
          controller: _name,
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          onChanged: _clearError,
        ),
        const SizedBox(height: 20),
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
        const SizedBox(height: 20),
        PasswordField(
          label: l10n.createPassword,
          hint: l10n.passwordHint,
          controller: _password,
          onChanged: _clearError,
        ),
        if (_isProfessional) ...[
          const SizedBox(height: 20),
          LicenceFields(
            licenceId: _licence,
            onChanged: _clearError,
          ),
        ],
        const SizedBox(height: 16),
        TermsAgreementRow(
          value: _acceptedTerms,
          onChanged: (value) {
            setState(() => _acceptedTerms = value);
            _clearError();
          },
        ),
        const SizedBox(height: 14),
        if (state is SubmissionFailure) ...[
          ErrorBanner(message: l10n.failureMessage(state.failure)),
          const SizedBox(height: 10),
        ],
        if (!hideButton) ...[
          PrimaryButton(
            label: l10n.createAccount,
            showArrow: true,
            isLoading: state is SubmissionLoading,
            onPressed: _submit,
          ),
          const SizedBox(height: 14),
          if (widget.showGoogle) ...[
            GoogleAuthSection(
              onPressed: isSubmitting
                  ? null
                  : () => widget.onGoogleSignUp(_role),
            ),
            const SizedBox(height: 20),
          ],
        ],
        AuthFooterLink(
          question: l10n.haveAccountQuestion,
          linkLabel: l10n.logInLink,
          onTap: () => context.popOrGo(AppRouter.loginPath),
        ),
      ],
    );
  }
}
