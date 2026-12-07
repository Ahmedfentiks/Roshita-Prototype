import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// Gives its subtree the darker navy that some screens of the design use as
/// their main color.
class NavyTheme extends StatelessWidget {
  const NavyTheme({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final navy = palette.copyWith(
      primary: palette.authPrimary,
      accent: palette.authPrimary,
    );
    return Theme(
      data: Theme.of(context).copyWith(extensions: [navy]),
      child: child,
    );
  }
}
