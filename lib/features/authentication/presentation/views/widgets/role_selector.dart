import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/segmented_control.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Chooses what kind of account to register.
class RoleSelector extends StatelessWidget {
  const RoleSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final UserRole selected;
  final ValueChanged<UserRole> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.selectYourRole,
          style: Styles.paragraphMedium.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedControl<UserRole>(
          segments: {
            UserRole.patient: l10n.rolePatient,
            UserRole.pharmacist: l10n.rolePharmacist,
          },
          selected: selected,
          onSelected: onSelected,
        ),
      ],
    );
  }
}
