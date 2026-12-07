import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_safety_report.dart';

/// The content of [PharmacistSafetyView].
class PharmacistSafetyViewBody extends StatelessWidget {
  const PharmacistSafetyViewBody({super.key, required this.prescriptionId});

  final String prescriptionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final back = PharmacistRoutes.prescriptionPath(prescriptionId);
    return BlocBuilder<LoadCubit<SafetyAnalysis>, LoadState<SafetyAnalysis>>(
      builder: (context, state) {
        final header = FlowHeader(
          title: l10n.clinicalReviewTitle,
          step: FlowStep.report,
          onBack: () => context.popOrGo(back),
        );
        if (state is! LoadSuccess<SafetyAnalysis>) {
          return FooterScrollView(
            onRefresh: context.read<LoadCubit<SafetyAnalysis>>().load,
            children: [
              header,
              PharmacistLoadView<SafetyAnalysis>(
                shape: LoadingShape.detail,
                builder: (_, _) => const SizedBox.shrink(),
              ),
            ],
          );
        }
        return FooterScrollView(
          onRefresh: context.read<LoadCubit<SafetyAnalysis>>().load,
          footer: [
            SecondaryButton(
              label: l10n.searchSaferAlternatives,
              onPressed: () => context.push(
                PharmacistRoutes.alternativeSearchPath(prescriptionId),
              ),
            ),
          ],
          children: [
            header,
            PharmacistSafetyReport(
              analysis: state.data,
              prescriptionId: prescriptionId,
            ),
          ],
        );
      },
    );
  }
}
