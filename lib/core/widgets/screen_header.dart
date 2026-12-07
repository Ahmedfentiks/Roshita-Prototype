import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';

/// A centered title with an optional back button and subtitle.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.onBack,
    this.subtitle,
    this.titleStyle,
    this.trailing,
  });

  final String title;
  final String? subtitle;

  /// Null on a top level page, which has nowhere to go back to.
  final VoidCallback? onBack;

  /// Defaults to the accent colored main title.
  final TextStyle? titleStyle;

  /// An action opposite the back button.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: double.infinity,
            minHeight: CircleIconButton.size,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (onBack != null)
                PositionedDirectional(
                  start: 0,
                  child: CircleBackButton(onPressed: onBack!),
                ),
              if (trailing != null)
                PositionedDirectional(end: 0, child: trailing!),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 56),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style:
                      titleStyle ??
                      Styles.mainTitleSemiBold.copyWith(
                        color: context.colors.accent,
                      ),
                ),
              ),
            ],
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: Styles.subtitleRegular.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
      ],
    );
  }
}
