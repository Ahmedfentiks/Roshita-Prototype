import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// In the dark theme the administrator's pages sit on the darker navy with
/// lighter cards, the other way round from the rest of the app.
class AdminTheme extends StatelessWidget {
  const AdminTheme({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (theme.brightness == Brightness.light) return child;
    final palette = context.colors;
    return Theme(
      data: theme.copyWith(
        extensions: [
          palette.copyWith(
            background: palette.surface,
            surface: palette.background,
          ),
        ],
      ),
      child: child,
    );
  }
}
