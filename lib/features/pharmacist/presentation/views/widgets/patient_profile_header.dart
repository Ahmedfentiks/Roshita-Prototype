import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/copy_icon_button.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';

/// The patient's picture, name, age and sex, and since when they share.
class PatientProfileHeader extends StatelessWidget {
  const PatientProfileHeader({super.key, required this.profile});

  final SharedMedicalProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final muted = Styles.caption.copyWith(color: colors.textMuted);
    final summary = [
      if (profile.age != null) l10n.ageYears(profile.age!),
      if (profile.biologicalSex?.isNotEmpty ?? false) profile.biologicalSex!,
    ].join(' • ');
    return Column(
      children: [
        InitialsAvatar(name: profile.fullName, size: 96),
        const SizedBox(height: 12),
        Text(
          profile.fullName,
          textAlign: TextAlign.center,
          style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
        ),
        if (summary.isNotEmpty) Text(summary, style: muted),
        // The ID a pharmacist finds the patient by, to copy.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                leftToRight(profile.patientId),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: muted,
              ),
            ),
            CopyIconButton(value: profile.patientId),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.accessApprovedSince(
            context.formatDate(profile.approvedAt.toLocal()),
          ),
          textAlign: TextAlign.center,
          style: muted,
        ),
      ],
    );
  }
}
