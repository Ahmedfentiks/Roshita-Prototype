import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/activity_pill.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_preview.dart';

class PrescriptionCard extends StatelessWidget {
  const PrescriptionCard({
    super.key,
    required this.prescription,
    required this.onTap,
  });

  final Prescription prescription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IconBadge(
                icon: AppIconData.svg(AssetsData.navPrescriptionsIcon),
                size: 48,
                iconSize: 28,
              ),
              const SizedBox(width: 8),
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
                    Text(
                      context.formatDate(prescription.issuedOn),
                      style: Styles.smallParagraphRegular.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.textMuted),
            ],
          ),
          const SizedBox(height: 16),
          Stack(
            children: [
              PrescriptionPreview(imagePath: prescription.imagePath),
              PositionedDirectional(
                end: 8,
                bottom: 8,
                child: ActivityPill(
                  active: prescription.status == PrescriptionStatus.active,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
