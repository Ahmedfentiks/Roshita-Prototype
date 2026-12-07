import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// Who wrote the prescription, and when.
class PrescriptionSummaryCard extends StatelessWidget {
  const PrescriptionSummaryCard({super.key, required this.prescription});

  final Prescription prescription;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final cancelled = prescription.isCancelled;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        children: [
          MergeSemantics(
            child: Row(
              children: [
                const IconBadge(
                  icon: AppIconData(Icons.medical_information_outlined),
                  size: 40,
                  iconSize: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prescription.doctorName,
                        style: Styles.paragraphMedium.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      if (cancelled)
                        Text(
                          context.l10n.prescriptionCancelled,
                          style: Styles.smallParagraphRegular.copyWith(
                            color: colors.errorText,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const SizedBox(
                width: 40,
                child: Center(
                  child: IconBadge(
                    icon: AppIconData(Icons.calendar_month_outlined),
                    size: 32,
                    iconSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.formatDate(prescription.issuedOn),
                  style: Styles.paragraphMedium.copyWith(color: colors.accent),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
