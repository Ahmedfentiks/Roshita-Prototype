import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_access_content.dart';

/// The content of [PatientAccessView].
class PatientAccessViewBody extends StatelessWidget {
  const PatientAccessViewBody({super.key, required this.requestedAt});

  /// When a request was sent from here, if one was.
  final DateTime? Function(String patientId) requestedAt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<RequestAccessCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          context.read<LoadCubit<FoundPatient>>().load();
        }
      },
      child: BlocBuilder<LoadCubit<FoundPatient>, LoadState<FoundPatient>>(
        builder: (context, state) {
          void back() => context.popOrGo(PharmacistRoutes.homePath);
          if (state is! LoadSuccess<FoundPatient>) {
            return FooterScrollView(
              onRefresh: context.read<LoadCubit<FoundPatient>>().load,
              children: [
                LargeHeader(title: l10n.patientAccess, onBack: back),
                PharmacistLoadView<FoundPatient>(
                  builder: (_, _) => const SizedBox.shrink(),
                ),
              ],
            );
          }
          return PatientAccessContent(
            patient: state.data,
            requestedAt: requestedAt(state.data.patientId),
            onBack: back,
          );
        },
      ),
    );
  }
}
