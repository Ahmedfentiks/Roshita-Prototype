import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/detail_rows.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/profile_chip_group.dart';

class PatientOverviewSection extends StatelessWidget {
  const PatientOverviewSection({super.key, required this.profile});

  final SharedMedicalProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final born = profile.dateOfBirth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileChipGroup(
          title: l10n.medicalConditions,
          entries: profile.conditions,
        ),
        const SizedBox(height: 16),
        ProfileChipGroup(
          title: l10n.allergies,
          tone: StatusTone.critical,
          entries: [
            for (final allergy in profile.allergies)
              [allergy.name, ?allergy.severity, ?allergy.reaction].join(' · '),
          ],
        ),
        const SizedBox(height: 16),
        AppCard(
          child: DetailRows(
            rows: {
              if (born != null)
                l10n.dateOfBirth: DetailRows.value(
                  context,
                  context.formatDate(born),
                ),
              if (profile.biologicalSex?.isNotEmpty ?? false)
                l10n.biologicalSex: DetailRows.value(
                  context,
                  profile.biologicalSex!,
                ),
              // Not knowing is shown as not knowing.
              l10n.pregnancyStatus: DetailRows.value(
                context,
                switch (profile.isPregnant) {
                  true => l10n.pregnant,
                  false => l10n.notPregnant,
                  null => l10n.notStated,
                },
              ),
            },
          ),
        ),
      ],
    );
  }
}
