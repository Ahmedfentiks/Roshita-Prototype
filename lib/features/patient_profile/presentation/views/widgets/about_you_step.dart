import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/choice_pill.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/core/widgets/date_field.dart';

class AboutYouStep extends StatelessWidget {
  const AboutYouStep({super.key, required this.profile});

  final MedicalProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ProfileSetupCubit>();
    final today = DateUtils.dateOnly(DateTime.now());
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      child: Text(
        text,
        style: Styles.paragraphRegular.copyWith(
          color: context.colors.textPrimary,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        DateField(
          label: l10n.dateOfBirth,
          value: profile.dateOfBirth,
          firstDate: DateTime(today.year - MedicalProfile.maxAge),
          lastDate: today.subtract(const Duration(days: 1)),
          onChanged: cubit.setDateOfBirth,
        ),
        if (profile.age case final age?)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.ageYears(age),
              style: Styles.smallParagraphRegular.copyWith(
                color: context.colors.textMuted,
              ),
            ),
          ),
        label(l10n.gender),
        Wrap(
          spacing: 8,
          children: [
            for (final gender in Gender.values)
              ChoicePill(
                label: gender == Gender.male ? l10n.male : l10n.female,
                selected: profile.gender == gender,
                onTap: () => cubit.selectGender(gender),
              ),
          ],
        ),
        if (profile.gender == Gender.female) ...[
          label(l10n.arePregnant),
          Wrap(
            spacing: 8,
            children: [
              for (final answer in const [true, false])
                ChoicePill(
                  label: answer ? l10n.yes : l10n.no,
                  selected: profile.isPregnant == answer,
                  onTap: () => cubit.setPregnant(answer),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
