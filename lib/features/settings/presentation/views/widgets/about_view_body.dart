import 'package:flutter/material.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/home/presentation/views/widgets/medicine_corner.dart';

/// The content of [AboutView].
class AboutViewBody extends StatelessWidget {
  const AboutViewBody({super.key});

  /// Keep in step with `version` in pubspec.yaml.
  static const appVersion = '1.0.0';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    Widget centered(String text, TextStyle style, Color color) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: style.copyWith(color: color),
      ),
    );

    return ScrollableContent(
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: CircleBackButton(
            onPressed: () => context.popOrGo(AppRouter.homePath),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 26),
          // The name overlaps the circle, as in the design.
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              MedicineCorner(
                size: 96,
                gradient: [colors.aboutStart, colors.aboutEnd],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 76),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.appName,
                      style: Styles.mainTitleSemiBold.copyWith(
                        color: colors.accent,
                      ),
                    ),
                    Text(
                      l10n.aboutTagline,
                      style: Styles.smallParagraphRegular.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 56),
        centered(
          l10n.versionLabel(appVersion),
          Styles.subtitleSemiBold,
          colors.textPrimary,
        ),
        const SizedBox(height: 32),
        centered(l10n.aboutBody, Styles.paragraphRegular, colors.textPrimary),
        const SizedBox(height: 48),
        centered(
          l10n.madeForHealthcare,
          Styles.paragraphRegular,
          colors.accent,
        ),
      ],
    );
  }
}
