import 'package:flutter/material.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/medical_info_card.dart';

class MedicalProfileCards extends StatelessWidget {
  const MedicalProfileCards({
    super.key,
    required this.profile,
    required this.onEdit,
  });

  final MedicalProfile profile;
  final ValueChanged<ProfileStep> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String joined(Iterable<String> values) =>
        values.isEmpty ? l10n.none : values.join(', ');
    final gender = switch (profile.gender) {
      Gender.male => l10n.male,
      Gender.female => l10n.female,
      null => l10n.notSet,
    };

    return Column(
      children: [
        MedicalInfoCard(
          iconAsset: AssetsData.ageGenderIcon,
          title: l10n.ageAndGender,
          lines: [
            l10n.age,
            profile.age == null ? l10n.notSet : '${profile.age}',
            l10n.gender,
            gender,
          ],
          onEdit: () => onEdit(ProfileStep.aboutYou),
        ),
        const SizedBox(height: 32),
        MedicalInfoCard(
          iconAsset: AssetsData.medicalConditionsIcon,
          title: l10n.medicalConditions,
          lines: [
            joined(profile.conditions.map((condition) => condition.name)),
          ],
          onEdit: () => onEdit(ProfileStep.conditions),
        ),
        const SizedBox(height: 32),
        MedicalInfoCard(
          iconAsset: AssetsData.allergiesIcon,
          title: l10n.allergies,
          lines: [joined(profile.allergies.map((allergy) => allergy.name))],
          onEdit: () => onEdit(ProfileStep.allergies),
        ),
      ],
    );
  }
}
