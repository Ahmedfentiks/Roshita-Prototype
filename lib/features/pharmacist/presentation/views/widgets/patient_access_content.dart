import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/large_header.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/core/widgets/step_indicator.dart';
import 'package:roshita/core/widgets/timeline_list.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_identity.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/access_hero.dart';

class PatientAccessContent extends StatelessWidget {
  const PatientAccessContent({
    super.key,
    required this.patient,
    required this.requestedAt,
    required this.onBack,
  });

  final FoundPatient patient;
  final DateTime? requestedAt;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final requests = context.watch<RequestAccessCubit>().state;
    final isSending = requests is SubmissionLoading;
    void send() => context.read<RequestAccessCubit>().request(patient);
    final access = patient.access;
    final chip = l10n.accessChip(access);
    final isDenied =
        access == PatientAccess.rejected || access == PatientAccess.revoked;

    return FooterScrollView(
      onRefresh: context.read<LoadCubit<FoundPatient>>().load,
      footer: [
        if (requests case SubmissionFailure(:final failure))
          ErrorBanner(message: l10n.pharmacistMessage(failure)),
        if (access == PatientAccess.authorized)
          PrimaryButton(
            label: l10n.openMedicalProfile,
            leadingIcon: Icons.folder_shared_outlined,
            onPressed: () => context.pushReplacement(
              PharmacistRoutes.patientPath(patient.patientId),
            ),
          ),
        if (access == PatientAccess.none)
          PrimaryButton(
            label: l10n.requestAccess,
            leadingIcon: Icons.send_outlined,
            isLoading: isSending,
            onPressed: send,
          ),
        if (access == PatientAccess.pending)
          SecondaryButton(
            label: l10n.checkAgain,
            leadingIcon: Icons.refresh,
            onPressed: () => context.read<LoadCubit<FoundPatient>>().load(),
          ),
        // Prescribing is separate from access to the profile.
        if (!isDenied)
          SecondaryButton(
            label: l10n.newPrescriptionTitle,
            leadingIcon: Icons.add,
            onPressed: () =>
                context.push(PharmacistRoutes.recordPath, extra: patient),
          ),
      ],
      children: [
        LargeHeader(
          title: isDenied ? l10n.patientAccess : l10n.accessRequestTitle,
          subtitle: isDenied ? null : l10n.accessRequestSubtitle,
          onBack: onBack,
        ),
        const SizedBox(height: 16),
        if (isDenied) ...[
          PatientIdentity(
            name: patient.fullName,
            lines: [leftToRight(patient.patientId)],
            copyValue: patient.patientId,
          ),
          AccessHero(
            title: l10n.accessDeniedTitle,
            message: access == PatientAccess.revoked
                ? l10n.accessRevokedBody
                : l10n.accessDeclinedBody,
            actionLabel: l10n.requestAccess,
            isLoading: isSending,
            onAction: send,
          ),
        ] else ...[
          StepIndicator(
            current: switch (access) {
              PatientAccess.pending => 1,
              PatientAccess.authorized => 2,
              _ => 0,
            },
            labels: [
              l10n.stepYouRequest,
              l10n.stepPatientConsent,
              l10n.stepAccessGranted,
            ],
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PatientIdentity(
                  name: patient.fullName,
                  lines: [leftToRight(patient.patientId)],
                  copyValue: patient.patientId,
                ),
                const SizedBox(height: 12),
                if (access == PatientAccess.pending)
                  StatusBanner(
                    tone: StatusTone.moderate,
                    icon: Icons.schedule,
                    title: l10n.pendingConsentTitle,
                    message: requestedAt == null
                        ? l10n.pendingConsentNoTime
                        : l10n.pendingConsentBody(
                            context.formatTime(requestedAt!.toLocal()),
                          ),
                  )
                else
                  StatusChip(label: chip.label, tone: chip.tone),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TimelineList(
            entries: [
              TimelineEntry(
                title: l10n.stepPatientConsent,
                subtitle: l10n.patientConsentExplained,
                status: access == PatientAccess.authorized
                    ? TimelineStatus.done
                    : access == PatientAccess.pending
                    ? TimelineStatus.current
                    : TimelineStatus.upcoming,
              ),
              TimelineEntry(
                title: l10n.accessDurationTitle,
                subtitle: l10n.accessDurationBody,
                status: access == PatientAccess.authorized
                    ? TimelineStatus.done
                    : TimelineStatus.upcoming,
              ),
            ],
          ),
        ],
      ],
    );
  }
}
