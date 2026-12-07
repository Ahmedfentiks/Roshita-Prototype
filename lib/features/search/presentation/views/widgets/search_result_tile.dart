import 'package:roshita/core/utils/short_id.dart';
import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/initials_avatar.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/features/medications/presentation/views/widgets/drug_summary_tile.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';

/// A match of any kind, as a row.
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.result,
    required this.onTap,
    this.showPatientName = true,
  });

  /// False where every record is the reader themselves.
  final bool showPatientName;

  final SearchResult result;
  final VoidCallback onTap;

  /// Keeps a code or an ID left to right inside right to left text.
  static String _ltr(String value) => '\u2066$value\u2069';

  Widget _card(Widget leading, String title, List<String> lines) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: RecordCard(
      leading: leading,
      title: title,
      lines: lines,
      onTap: onTap,
    ),
  );

  static Widget _badge(IconData icon) =>
      IconBadge(icon: AppIconData(icon), size: 44, iconSize: 22);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (result) {
      DrugResult(:final drug) => DrugSummaryTile(drug: drug, onTap: onTap),
      ApprovedPatientResult(:final patient) => _card(
        InitialsAvatar(name: patient.fullName),
        patient.fullName,
        [
          l10n.approvedOn(context.formatDate(patient.approvedAt.toLocal())),
          l10n.prescriptionsByYou(patient.prescriptionCount),
        ],
      ),
      PrescriptionResult(:final prescription) => _card(
        _badge(Icons.receipt_long_outlined),
        _ltr('RX-${prescription.id}'),
        [
          [
            if (showPatientName) ?prescription.patientName,
            if (prescription.doctorName.isNotEmpty) prescription.doctorName,
          ].join(' · '),
          prescription.items.map((item) => item.name).join(', '),
          context.formatDate(prescription.issuedOn),
        ].where((line) => line.isNotEmpty).toList(),
      ),
      MedicationResult(:final medication) => _card(
        _badge(Icons.medication_outlined),
        medication.fullName,
        [
          medication.frequency,
          medication.isActive ? l10n.statusActive : l10n.statusPrevious,
        ].where((line) => line.isNotEmpty).toList(),
      ),
    };
  }
}
