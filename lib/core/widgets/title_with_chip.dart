import 'package:flutter/material.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/widgets/status_chip.dart';

/// A card's title with its [StatusChip] at the end.
class TitleWithChip extends StatelessWidget {
  const TitleWithChip({
    super.key,
    required this.title,
    required this.chipLabel,
    required this.tone,
    this.titleDirection,
  });

  final String title;
  final String chipLabel;
  final StatusTone tone;

  /// Set for user content, which may be in either script.
  final TextDirection? titleDirection;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            textDirection: titleDirection,
            style: Styles.paragraphMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
        ),
        StatusChip(label: chipLabel, tone: tone),
      ],
    );
  }
}
