import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/catalog_picker.dart';

/// Conditions from the server's catalogue, which the safety checks look for.
/// One typed in is kept too, and reviewed later.
class ConditionsStep extends StatelessWidget {
  const ConditionsStep({super.key, required this.profile});

  final MedicalProfile profile;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileSetupCubit>();
    final conditions = profile.conditions;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: CatalogPicker(
        hint: context.l10n.searchConditions,
        selected: [for (final condition in conditions) condition.name],
        search: cubit.searchConditions,
        onSelected: (entry) => cubit.addCondition(
          ProfileCondition(catalogId: entry.id, name: entry.name),
        ),
        onTyped: (name) => cubit.addCondition(ProfileCondition(name: name)),
        onRemoved: (index) => cubit.removeCondition(conditions[index]),
      ),
    );
  }
}
