import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/settings/presentation/views/widgets/sessions_view_body.dart';

/// The devices the account is signed in on.
class SessionsView extends StatelessWidget {
  const SessionsView({super.key, required this.authRepo});

  final AuthRepo authRepo;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: SessionsViewBody(authRepo: authRepo));
  }
}
