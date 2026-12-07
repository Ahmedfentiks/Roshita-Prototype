import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';

/// A prescription in the pharmacist's lists: who, when, where it stands and
/// the way to its details.
class PharmacistPrescriptionCard extends StatelessWidget {
  const PharmacistPrescriptionCard({
    super.key,
    required this.title,
    required this.lines,
    required this.onTap,
    this.chip,
  });

  final String title;
  final List<String> lines;
  final PharmacistChip? chip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RecordCard(
        leading: const IconBadge(
          icon: AppIconData(Icons.receipt_long_outlined),
          size: 44,
          iconSize: 22,
        ),
        title: title,
        lines: lines,
        chip: chip == null
            ? null
            : StatusChip(label: chip!.label, tone: chip!.tone),
        chipBelow: true,
        borderColor: colors.border,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 76),
              child: Text(
                context.l10n.viewDetails2,
                textAlign: TextAlign.end,
                style: Styles.captionMedium.copyWith(color: colors.accent),
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: colors.accent),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
