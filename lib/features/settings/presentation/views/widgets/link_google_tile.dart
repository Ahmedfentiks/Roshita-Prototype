import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/presentation/manager/link_google/link_google_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/settings/presentation/views/widgets/settings_link_tile.dart';

/// Links a Google account to this account, so that either can sign in.
class LinkGoogleTile extends StatelessWidget {
  const LinkGoogleTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<LinkGoogleCubit, SubmissionState>(
      listener: (context, state) {
        final cubit = context.read<LinkGoogleCubit>();
        if (state is SubmissionSuccess) {
          context.showMessage(
            cubit.result == GoogleLinkResult.alreadyLinked
                ? l10n.googleAlreadyLinked
                : l10n.googleLinked,
          );
        } else if (state is SubmissionFailure &&
            state.authError != AuthError.googleCancelled) {
          context.showMessage(l10n.failureMessage(state.failure));
        }
      },
      child: SettingsLinkTile(
        icon: Icons.link,
        label: l10n.linkGoogleAccount,
        onTap: () => context.read<LinkGoogleCubit>().link(),
      ),
    );
  }
}
