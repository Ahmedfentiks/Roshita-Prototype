import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/medical_profile_cards.dart';

/// The content of [MedicalProfileView].
class MedicalProfileViewBody extends StatelessWidget {
  const MedicalProfileViewBody({super.key});

  Future<void> _edit(BuildContext context, ProfileStep step) async {
    final cubit = context.read<LoadCubit<MedicalProfile>>();
    await context.push(AppRouter.profileSetupPath, extra: step);
    if (!cubit.isClosed) await cubit.load();
  }

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<MedicalProfile>>().load,
      children: [
        ScreenHeader(
          title: context.l10n.medicalProfile,
          onBack: () => context.popOrGo(AppRouter.homePath),
        ),
        const SizedBox(height: 24),
        LoadStateView<MedicalProfile>(
          shape: LoadingShape.detail,
          builder: (_, profile) => MedicalProfileCards(
            profile: profile,
            onEdit: (step) => _edit(context, step),
          ),
        ),
      ],
    );
  }
}
