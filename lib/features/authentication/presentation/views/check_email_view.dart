import 'package:flutter/material.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/check_email_view_body.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_layout.dart';

/// What the emailed link is for.
enum EmailLinkPurpose { verification, passwordReset }

/// Asks the user to open the link the server emailed them. Verification and
/// password resets both finish on a web page the link opens, not in the app.
class CheckEmailView extends StatelessWidget {
  const CheckEmailView({
    super.key,
    required this.email,
    required this.purpose,
    required this.onLogIn,
    this.emailSent = true,
    this.needsApproval = false,
  });

  final String email;

  final EmailLinkPurpose purpose;

  final VoidCallback onLogIn;

  /// False when the account was created but its email could not be sent.
  final bool emailSent;

  /// Whether an administrator still has to approve the account.
  final bool needsApproval;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        CheckEmailViewBody(
          email: email,
          purpose: purpose,
          onLogIn: onLogIn,
          emailSent: emailSent,
          needsApproval: needsApproval,
        ),
      ],
    );
  }
}
