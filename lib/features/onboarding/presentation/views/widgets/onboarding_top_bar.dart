import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';

class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({super.key, required this.onSkip, this.onBack});

  final VoidCallback? onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 0),
      child: SizedBox(
        height: CircleIconButton.size,
        child: Row(
          children: [
            if (onBack != null) CircleBackButton(onPressed: onBack!),
            const Spacer(),
            TextButton(
              onPressed: onSkip,
              child: Text(
                context.l10n.skip,
                style: Styles.paragraphRegular.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
