import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/illustration_tag.dart';

class IllustrationMedicine extends StatelessWidget {
  const IllustrationMedicine({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.tintSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconBadge(
                icon: const AppIconData(Icons.medication),
                size: 32,
                color: colors.onPrimary,
                backgroundColor: colors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: '${l10n.illustrationDrugName} ',
                        style: Styles.subtitleSemiBold.copyWith(
                          color: colors.textPrimary,
                        ),
                        children: [
                          TextSpan(
                            text: l10n.illustrationDrugStrength,
                            style: Styles.smallParagraphRegular.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      l10n.illustrationDosage,
                      style: Styles.smallParagraphRegular.copyWith(
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // The artwork has a fixed size, so wide text shrinks to fit it.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                IllustrationTag(
                  icon: Icons.restaurant,
                  color: AppColors.success,
                  label: l10n.illustrationTakeWithFood,
                ),
                IllustrationTag(
                  icon: Icons.water_drop_outlined,
                  color: AppColors.danger,
                  label: l10n.illustrationFullGlass,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
