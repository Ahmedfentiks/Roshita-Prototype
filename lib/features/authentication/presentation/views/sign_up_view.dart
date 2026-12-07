import 'package:flutter/material.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/sign_up_view_body.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_layout.dart';

/// Registration for every role. The role is chosen here, and a pharmacist or
/// doctor is asked for licence details on the same screen.
class SignUpView extends StatelessWidget {
  const SignUpView({
    super.key,
    required this.onRegistered,
    required this.onGoogleSignUp,
    this.showGoogle = false,
    this.initialRole = UserRole.patient,
  });

  /// The account still has to verify its email before it can log in.
  final ValueChanged<Registration> onRegistered;

  final UserRole initialRole;

  /// Whether the Google button is offered: it is set up on this device.
  final bool showGoogle;

  /// Starts making the account with Google, for the role chosen on the form.
  final ValueChanged<UserRole> onGoogleSignUp;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        SignUpViewBody(
          onRegistered: onRegistered,
          onGoogleSignUp: onGoogleSignUp,
          showGoogle: showGoogle,
          initialRole: initialRole,
        ),
      ],
    );
  }
}
