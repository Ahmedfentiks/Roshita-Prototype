import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_details.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_details_content.dart';

/// The content of [PrescriptionDetailsView].
class PrescriptionDetailsViewBody extends StatelessWidget {
  const PrescriptionDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<PrescriptionDetails>>().load,
      children: [
        Builder(
          builder: (context) => ScreenHeader(
            title: context.l10n.prescriptionDetails,
            onBack: () => context.popOrGo(AppRouter.homePath),
          ),
        ),
        const SizedBox(height: 32),
        LoadStateView<PrescriptionDetails>(
          shape: LoadingShape.detail,
          builder: (context, details) =>
              PrescriptionDetailsContent(details: details),
        ),
      ],
    );
  }
}
