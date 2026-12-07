import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_prescription_card.dart';
import 'package:roshita/core/widgets/search_button.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_list_page.dart';

/// The content of [PharmacistPrescriptionsView].
class PharmacistPrescriptionsViewBody extends StatefulWidget {
  const PharmacistPrescriptionsViewBody({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<PharmacistPrescriptionsViewBody> createState() =>
      _PharmacistPrescriptionsViewBodyState();
}

class _PharmacistPrescriptionsViewBodyState
    extends State<PharmacistPrescriptionsViewBody> {
  var _filter = _PrescriptionFilter.all;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PharmacistListPage<List<Prescription>>(
      title: l10n.prescriptionsTitle,
      subtitle: l10n.pharmacistPrescriptionsSubtitle,
      onBack: widget.onBack,
      trailing: SearchButton(
        onPressed: () => context.push(
          PharmacistRoutes.searchPath,
          extra: SearchScope.prescriptions,
        ),
      ),
      above: [
        // A prescription someone else recorded is opened with its code.
        SecondaryButton(
          label: l10n.openPrescription,
          leadingIcon: Icons.password,
          onPressed: () => context.push(PharmacistRoutes.openPath),
        ),
        const SizedBox(height: 12),
      ],
      builder: (context, prescriptions) {
        int count(_PrescriptionFilter filter) =>
            prescriptions.where(filter.includes).length;
        final visible = prescriptions.where(_filter.includes).toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilterPills<_PrescriptionFilter>(
              filters: {
                _PrescriptionFilter.all:
                    '${l10n.filterAllRoles} '
                    '(${count(_PrescriptionFilter.all)})',
                _PrescriptionFilter.toDispense:
                    '${l10n.chipToDispense} '
                    '(${count(_PrescriptionFilter.toDispense)})',
              },
              selected: _filter,
              onSelected: (filter) => setState(() => _filter = filter),
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty) InfoNote(text: l10n.noRecordedPrescriptions),
            for (final prescription in visible)
              PharmacistPrescriptionCard(
                title:
                    prescription.patientName ??
                    leftToRight('RX-${prescription.id}'),
                lines: [
                  leftToRight('RX-${prescription.id}'),
                  l10n.recordedOn(context.formatDate(prescription.issuedOn)),
                ],
                chip: l10n.prescriptionChip(prescription),
                onTap: () => context.push(
                  PharmacistRoutes.prescriptionPath(prescription.id),
                ),
              ),
          ],
        );
      },
    );
  }
}

enum _PrescriptionFilter {
  all,
  toDispense;

  bool includes(Prescription prescription) => switch (this) {
    _PrescriptionFilter.all => true,
    _PrescriptionFilter.toDispense => prescription.canDispense,
  };
}
