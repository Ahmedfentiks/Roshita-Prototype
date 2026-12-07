import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// The round Google button of the design. Its colours are Google's own, so
/// they stay the same in the dark theme.
class GoogleIconButton extends StatelessWidget {
  const GoogleIconButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
  });

  static const size = 52.0;

  /// Also what a screen reader says.
  final String tooltip;

  /// Null while something else is being sent.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: tooltip,
        excludeSemantics: true,
        child: Material(
          color: colors.surface,
          shape: const CircleBorder(),
          elevation: 3,
          shadowColor: colors.shadow,
          child: InkResponse(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: Opacity(
              opacity: onPressed == null ? 0.5 : 1,
              child: SizedBox.square(
                dimension: size,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SvgPicture.asset(AssetsData.googleIcon),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
