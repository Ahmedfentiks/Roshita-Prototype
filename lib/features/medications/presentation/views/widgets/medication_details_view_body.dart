import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/presentation/views/widgets/medication_content.dart';

/// The content of [MedicationDetailsView].
class MedicationDetailsViewBody extends StatelessWidget {
  const MedicationDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<Medication>>().load,
      children: [
        Builder(
          builder: (context) => ScreenHeader(
            title: context.l10n.medicationDetails,
            onBack: () => context.popOrGo(AppRouter.homePath),
          ),
        ),
        const SizedBox(height: 16),
        LoadStateView<Medication>(
          shape: LoadingShape.detail,
          builder: (context, medication) =>
              MedicationContent(medication: medication),
        ),
      ],
    );
  }
}
