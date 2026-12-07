import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/content_width.dart';

class OnboardingIntroPage extends StatelessWidget {
  const OnboardingIntroPage({
    super.key,
    required this.illustration,
    required this.title,
    required this.body,
  });

  final Widget illustration;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // The artwork gives up room first when the screen is short.
        final artHeight = math.min(
          284.0,
          math.max(120.0, constraints.maxHeight * 0.52),
        );
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ContentWidth(
            child: Column(
              children: [
                const SizedBox(height: 16),
                SizedBox(
                  height: artHeight,
                  child: ExcludeSemantics(
                    child: MediaQuery.withNoTextScaling(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: illustration,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Styles.mainTitleSemiBold.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    body,
                    textAlign: TextAlign.center,
                    style: Styles.paragraphRegular.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
