import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/onboarding/presentation/views/helpers/illustration_card_decoration.dart';

class IllustrationScheduleCard extends StatelessWidget {
  const IllustrationScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 96,
      height: 76,
      padding: const EdgeInsets.all(12),
      decoration: illustrationCardDecoration(context),
      child: Wrap(
        spacing: 18,
        runSpacing: 10,
        children: List.generate(
          9,
          (i) => CircleAvatar(
            radius: 3.5,
            backgroundColor: switch (i) {
              4 => colors.primary,
              7 => AppColors.success,
              _ => colors.indicator,
            },
          ),
        ),
      ),
    );
  }
}
