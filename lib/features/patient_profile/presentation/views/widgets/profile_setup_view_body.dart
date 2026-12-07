import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/about_you_step.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/conditions_step.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/allergies_step.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/profile_step_header.dart';

/// The content of [ProfileSetupView]: the step shown, or why there is none.
class ProfileSetupViewBody extends StatelessWidget {
  const ProfileSetupViewBody({super.key, required this.state});

  final ProfileSetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ProfileSetupCubit>();
    return state.status == ProfileSetupStatus.loading
        ? const LoadingPlaceholder()
        : state.status == ProfileSetupStatus.loadFailed
        ? Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.describe(state.failure!)),
                TextButton(onPressed: cubit.load, child: Text(l10n.retry)),
              ],
            ),
          )
        : ScrollableContent(
            key: ValueKey(state.step),
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: CircleBackButton(
                  onPressed: () {
                    if (!cubit.previous()) {
                      context.popOrGo(AppRouter.homePath);
                    }
                  },
                ),
              ),
              const SizedBox(height: 32),
              _header(context, state),
              _content(context, state),
              const SizedBox(height: 24),
              PrimaryButton(
                label: _buttonLabel(context, state),
                isLoading: state.status == ProfileSetupStatus.saving,
                onPressed: state.canContinue ? cubit.next : null,
              ),
              if (state.isEditing) const SizedBox(height: 8),
              if (state.isEditing)
                TextButton(
                  onPressed: () => context.popOrGo(AppRouter.homePath),
                  child: Text(l10n.cancel),
                ),
            ],
          );
  }

  String _buttonLabel(BuildContext context, ProfileSetupState state) {
    if (state.isEditing) return context.l10n.save;
    return state.step == ProfileStep.values.last
        ? context.l10n.finish
        : context.l10n.next;
  }

  Widget _header(BuildContext context, ProfileSetupState state) {
    final step = state.step;
    final l10n = context.l10n;
    final accent = context.colors.accent;
    Widget art(String asset, [Color? color]) =>
        AppIcon(data: AppIconData.svg(asset), size: 60, color: color);
    final (Widget icon, String title, String body) = switch (step) {
      ProfileStep.aboutYou => (
        art(AssetsData.userSettingsIcon, accent),
        l10n.aboutYouTitle,
        l10n.aboutYouBody,
      ),
      ProfileStep.conditions => (
        art(AssetsData.navMedicationsIcon, accent),
        l10n.medicalConditionsTitle,
        l10n.medicalConditionsBody,
      ),
      ProfileStep.allergies => (
        art(AssetsData.capsulePlusIcon, accent),
        l10n.allergiesTitle,
        l10n.allergiesBody,
      ),
    };

    return ProfileStepHeader(
      icon: icon,
      stepLabel: state.isEditing
          ? null
          : l10n.stepOf(step.index + 1, ProfileStep.values.length),
      title: title,
      body: body,
    );
  }

  Widget _content(BuildContext context, ProfileSetupState state) {
    final profile = state.profile;
    return switch (state.step) {
      ProfileStep.aboutYou => AboutYouStep(profile: profile),
      ProfileStep.conditions => ConditionsStep(profile: profile),
      ProfileStep.allergies => AllergiesStep(profile: profile),
    };
  }
}
