import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';

/// Returns to log in when the server ends the session, such as when the token
/// expires. Logging out leads there already.
class SessionGuard extends StatelessWidget {
  const SessionGuard({super.key, required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionCubit, SessionState>(
      listenWhen: (previous, current) =>
          previous.user != null && current.user == null,
      listener: (context, _) => router.go(AppRouter.loginPath),
      child: child,
    );
  }
}
