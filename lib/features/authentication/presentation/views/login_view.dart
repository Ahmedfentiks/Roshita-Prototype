import 'package:flutter/material.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/login_view_body.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_layout.dart';

class LoginView extends StatelessWidget {
  const LoginView({
    super.key,
    required this.onAuthenticated,
    this.showGoogle = false,
  });

  /// The account itself decides where a successful log in leads.
  final VoidCallback onAuthenticated;

  /// Whether "Continue with Google" is offered.
  final bool showGoogle;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      // Log in is where signed out visitors start.
      showBack: context.canPop(),
      children: [
        LoginViewBody(onAuthenticated: onAuthenticated, showGoogle: showGoogle),
      ],
    );
  }
}
