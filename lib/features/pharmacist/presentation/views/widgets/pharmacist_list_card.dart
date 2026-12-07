import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/status_chip.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';

/// A row of a pharmacist list: an icon, a title, a few lines and a chip.
class PharmacistListCard extends StatelessWidget {
  const PharmacistListCard({
    super.key,
    required this.icon,
    required this.title,
    this.lines = const [],
    this.chip,
    this.chipIcon,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final List<String> lines;
  final PharmacistChip? chip;
  final IconData? chipIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RecordCard(
        leading: IconBadge(icon: AppIconData(icon), size: 44, iconSize: 22),
        title: title,
        lines: lines,
        chip: chip == null
            ? null
            : StatusChip(label: chip!.label, tone: chip!.tone, icon: chipIcon),
        onTap: onTap,
      ),
    );
  }
}
