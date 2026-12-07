import 'package:flutter/material.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/profile_setup_view_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';

class ProfileSetupView extends StatelessWidget {
  const ProfileSetupView({super.key, required this.onFinished});

  /// Called once the profile has been saved.
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileSetupCubit, ProfileSetupState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == ProfileSetupStatus.saved) onFinished();
        if (state.status == ProfileSetupStatus.failure) {
          context.showMessage(context.l10n.describe(state.failure!));
        }
      },
      builder: (context, state) {
        final cubit = context.read<ProfileSetupCubit>();
        final isFirst = state.step == ProfileStep.values.first;

        return PopScope(
          canPop: state.isEditing || isFirst,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.previous();
          },
          child: AppScaffold(
            backgroundColor: context.colors.authBackground,
            body: ProfileSetupViewBody(state: state),
          ),
        );
      },
    );
  }
}
