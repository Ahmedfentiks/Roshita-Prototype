import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/clinical_prescription_content.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/cancel_prescription_dialog.dart';

/// The content of [ClinicalPrescriptionView].
class ClinicalPrescriptionViewBody extends StatelessWidget {
  const ClinicalPrescriptionViewBody({
    super.key,
    required this.onBack,
    required this.onSafety,
    this.onDispense,
  });

  final VoidCallback onBack;
  final VoidCallback onSafety;

  /// Offered to pharmacists only.
  final VoidCallback? onDispense;

  Future<void> _reload(BuildContext context) async {
    await context.read<LoadCubit<Prescription>>().load();
    if (context.mounted) {
      await context.read<LoadCubit<List<DispensingRecord>>>().load();
    }
  }

  Future<void> _cancel(BuildContext context, Prescription prescription) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const CancelPrescriptionDialog(),
    );
    if (reason == null || !context.mounted) return;
    await context.read<PrescriptionActionCubit>().cancel(
      prescription.id,
      reason,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<PrescriptionActionCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          context.showMessage(l10n.prescriptionWasCancelled);
          _reload(context);
        }
        if (state is SubmissionFailure) {
          context.showMessage(l10n.prescriptionFailureMessage(state.failure));
        }
      },
      child: RefreshIndicator(
        onRefresh: () => _reload(context),
        child: ScrollableContent(
          alwaysScrollable: true,
          children: [
            ScreenHeader(title: l10n.prescriptionDetails, onBack: onBack),
            const SizedBox(height: 20),
            LoadStateView<Prescription>(
              shape: LoadingShape.detail,
              builder: (context, prescription) => ClinicalPrescriptionContent(
                prescription: prescription,
                onSafety: onSafety,
                onDispense: onDispense,
                onCancel: () => _cancel(context, prescription),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
