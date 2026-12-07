import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/illustrated_message.dart';
import 'package:roshita/features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/found_patient_card.dart';

/// What the search shows: a prompt, progress, the patient or why there is
/// none.
class FindPatientResult extends StatelessWidget {
  const FindPatientResult({super.key, required this.onOpen});

  /// Opens the access page of a patient.
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<FindPatientCubit>().state;
    final found = context.read<FindPatientCubit>().found;
    final sending = context.watch<RequestAccessCubit>().state;

    return switch (state) {
      SubmissionLoading() => const LoadingPlaceholder(itemCount: 1),
      SubmissionSuccess() when found != null => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FoundPatientCard(
            patient: found,
            isSending: sending is SubmissionLoading,
            onOpen: () => onOpen(found.patientId),
            onSendRequest: () =>
                context.read<RequestAccessCubit>().request(found),
            onViewProfile: () =>
                context.push(PharmacistRoutes.patientPath(found.patientId)),
          ),
          if (sending case SubmissionFailure(:final failure)) ...[
            const SizedBox(height: 12),
            ErrorBanner(message: l10n.pharmacistMessage(failure)),
          ],
        ],
      ),
      // The server answered that nobody has this ID.
      SubmissionFailure(failure: ServerFailure(statusCode: 404)) =>
        IllustratedMessage(
          icon: Icons.person_search_outlined,
          notFound: true,
          title: l10n.patientNotFound,
          message: l10n.patientNotFoundBody,
        ),
      SubmissionFailure(:final failure) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: ErrorBanner(message: l10n.pharmacistMessage(failure)),
      ),
      _ => IllustratedMessage(
        icon: Icons.assignment_ind_outlined,
        message: l10n.findPatientPrompt,
      ),
    };
  }
}
