import 'package:flutter/material.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_layout.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/google_sign_up_view_body.dart';

/// Makes an account from a Google account, and for a pharmacist or doctor takes
/// the licence details that an administrator checks.
class GoogleSignUpView extends StatelessWidget {
  const GoogleSignUpView({
    super.key,
    required this.onAuthenticated,
    required this.onCheckEmail,
    required this.onAwaitingApproval,
    this.startAtLicence = false,
    this.startRole,
  });

  /// A patient whose address Google vouches for is signed in at once.
  final VoidCallback onAuthenticated;

  /// The address still has to be confirmed with the link the server sent.
  final ValueChanged<GoogleRegistration> onCheckEmail;

  /// The professional details are in, and an administrator checks them.
  final VoidCallback onAwaitingApproval;

  /// Opens at the licence details, for a registration that has no role yet.
  final bool startAtLicence;

  /// The kind of account chosen before coming here: the Google account picker
  /// opens at once, without asking again.
  final UserRole? startRole;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        GoogleSignUpViewBody(
          onAuthenticated: onAuthenticated,
          onCheckEmail: onCheckEmail,
          onAwaitingApproval: onAwaitingApproval,
          startAtLicence: startAtLicence,
          startRole: startRole,
        ),
      ],
    );
  }
}
