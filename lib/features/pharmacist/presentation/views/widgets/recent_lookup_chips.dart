import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';

/// Patients looked up while the app has been open.
class RecentLookupChips extends StatelessWidget {
  const RecentLookupChips({
    super.key,
    required this.patients,
    required this.onSelected,
  });

  final List<FoundPatient> patients;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Text(
          context.l10n.recentPatients,
          style: Styles.smallParagraphSemiBold.copyWith(
            color: colors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final patient in patients)
              ActionChip(
                label: Text(patient.fullName),
                labelStyle: Styles.caption.copyWith(color: colors.textPrimary),
                backgroundColor: colors.surface,
                shape: const StadiumBorder(),
                side: BorderSide(color: colors.border),
                onPressed: () => onSelected(patient.patientId),
              ),
          ],
        ),
      ],
    );
  }
}
