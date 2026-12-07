import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/catalog_picker.dart';

/// Allergies from the server's catalogue, or as the patient reports them.
class AllergiesStep extends StatelessWidget {
  const AllergiesStep({super.key, required this.profile});

  final MedicalProfile profile;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileSetupCubit>();
    final allergies = profile.allergies;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: CatalogPicker(
        hint: context.l10n.searchOrAddAllergy,
        selected: [for (final allergy in allergies) allergy.name],
        search: cubit.searchAllergens,
        onSelected: (entry) => cubit.addAllergy(
          ProfileAllergy(catalogId: entry.id, name: entry.name),
        ),
        onTyped: (name) => cubit.addAllergy(ProfileAllergy(name: name)),
        onRemoved: (index) => cubit.removeAllergy(allergies[index]),
      ),
    );
  }
}
