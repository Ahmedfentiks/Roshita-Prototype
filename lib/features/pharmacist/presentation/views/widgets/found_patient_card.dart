import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/copy_icon_button.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';

/// The patient a search found, with the next step their access allows.
class FoundPatientCard extends StatelessWidget {
  const FoundPatientCard({
    super.key,
    required this.patient,
    required this.isSending,
    required this.onOpen,
    required this.onSendRequest,
    required this.onViewProfile,
  });

  final FoundPatient patient;
  final bool isSending;

  /// Shows where this pharmacist stands with the patient.
  final VoidCallback onOpen;
  final VoidCallback onSendRequest;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final access = patient.access;
    final chip = l10n.accessChip(access);
    final style = OutlinedButton.styleFrom(
      foregroundColor: colors.accent,
      shape: const StadiumBorder(),
      side: BorderSide(color: colors.accent),
    );
    final Widget? action = switch (access) {
      PatientAccess.authorized => TextButton.icon(
        onPressed: onViewProfile,
        iconAlignment: IconAlignment.end,
        icon: const Icon(Icons.chevron_right),
        label: Text(l10n.viewProfile, style: Styles.captionMedium),
      ),
      PatientAccess.pending => OutlinedButton(
        onPressed: null,
        style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
        child: Text(l10n.sentRequest, style: Styles.captionMedium),
      ),
      PatientAccess.unknown => null,
      _ => OutlinedButton(
        onPressed: isSending ? null : onSendRequest,
        style: style,
        child: isSending
            ? const SizedBox.square(
                dimension: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(l10n.sendRequest, style: Styles.captionMedium),
      ),
    };

    return AppCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InitialsAvatar(name: patient.fullName),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient.fullName,
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            leftToRight(patient.patientId),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Styles.caption.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                        CopyIconButton(value: patient.patientId),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Wraps under the status on narrow screens.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              StatusChip(label: chip.label, tone: chip.tone),
              ?action,
            ],
          ),
        ],
      ),
    );
  }
}
