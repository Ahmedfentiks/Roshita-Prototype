import 'package:flutter/material.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/forgot_password_view_body.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_layout.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthLayout(children: [ForgotPasswordViewBody()]);
  }
}
