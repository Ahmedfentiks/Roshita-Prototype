import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/segmented_control.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/presentation/manager/google_sign_up/google_sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_title.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/licence_fields.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/role_selector.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// The content of [GoogleSignUpView]: first the kind of account, then for a
/// pharmacist or doctor the licence details.
class GoogleSignUpViewBody extends StatefulWidget {
  const GoogleSignUpViewBody({
    super.key,
    required this.onAuthenticated,
    required this.onCheckEmail,
    required this.onAwaitingApproval,
    required this.startAtLicence,
    this.startRole,
  });

  final VoidCallback onAuthenticated;
  final ValueChanged<GoogleRegistration> onCheckEmail;
  final VoidCallback onAwaitingApproval;
  final bool startAtLicence;
  final UserRole? startRole;

  @override
  State<GoogleSignUpViewBody> createState() => _GoogleSignUpViewBodyState();
}

class _GoogleSignUpViewBodyState extends State<GoogleSignUpViewBody> {
  final _licenceId = TextEditingController();
  late UserRole _role =
      widget.startRole ??
      (widget.startAtLicence ? UserRole.pharmacist : UserRole.patient);
  late bool _atLicence = widget.startAtLicence;

  @override
  void initState() {
    super.initState();
    final role = widget.startRole;
    if (role != null) {
      // The kind of account was chosen on the sign up screen.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.read<GoogleSignUpCubit>().register(role);
      });
    }
  }

  @override
  void dispose() {
    _licenceId.dispose();
    super.dispose();
  }

  void _clearError([String? _]) => context.read<GoogleSignUpCubit>().reset();

  void _onRegistration(GoogleRegistration registration) {
    switch (registration.status) {
      case GoogleRegistrationStatus.registered:
        widget.onAuthenticated();
      case GoogleRegistrationStatus.emailVerificationRequired:
        widget.onCheckEmail(registration);
      case GoogleRegistrationStatus.registrationIncomplete:
        // Google proved who they are: the licence is what is left.
        context.read<GoogleSignUpCubit>().reset();
        setState(() {
          _atLicence = true;
          if (_role == UserRole.patient) _role = UserRole.pharmacist;
        });
      case GoogleRegistrationStatus.pendingApproval:
        widget.onAwaitingApproval();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<GoogleSignUpCubit>();
    return BlocConsumer<GoogleSignUpCubit, SubmissionState>(
      listener: (context, state) {
        final registration = cubit.registration;
        if (state is SubmissionSuccess && registration != null) {
          _onRegistration(registration);
        }
      },
      builder: (context, state) {
        final cancelled = state.authError == AuthError.googleCancelled;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            AuthTitle(
              title: _atLicence ? l10n.professionalDetails : l10n.googleSignUp,
            ),
            const SizedBox(height: 24),
            if (_atLicence) ...[
              Text(
                l10n.googleLicenceNote,
                style: Styles.paragraphRegular.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              LicenceFields(
                licenceId: _licenceId,
                onChanged: _clearError,
              ),
            ] else
              RoleSelector(
                selected: _role,
                onSelected: (role) => setState(() {
                  _role = role;
                  _clearError();
                }),
              ),
            const SizedBox(height: 24),
            if (state is SubmissionFailure && !cancelled) ...[
              ErrorBanner(message: l10n.failureMessage(state.failure)),
              const SizedBox(height: 14),
            ],
            PrimaryButton(
              label: _atLicence
                  ? l10n.completeRegistration
                  : l10n.continueWithGoogle,
              isLoading: state is SubmissionLoading,
              onPressed: () => _atLicence
                  ? cubit.complete(
                      role: _role,
                      licenceId: _licenceId.text,
                    )
                  : cubit.register(_role),
            ),
          ],
        );
      },
    );
  }
}
