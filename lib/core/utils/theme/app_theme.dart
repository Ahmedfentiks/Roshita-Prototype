import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/split_page_transition.dart';

abstract class AppTheme {
  static ThemeData get light => _build(Brightness.light, AppPalette.light);

  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.light.primary,
          brightness: brightness,
        ).copyWith(
          primary: palette.accent,
          onPrimary: palette.onPrimary,
          surface: palette.surface,
          onSurface: palette.textPrimary,
          error: palette.errorText,
        );

    final text = Styles.textTheme.apply(
      bodyColor: palette.textPrimary,
      displayColor: palette.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      textTheme: text,
      primaryTextTheme: text,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: palette.background,
      fontFamily: Styles.smallParagraphRegular.fontFamily,
      extensions: [palette],
      // Every screen opens by splitting the old one in two.
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: const SplitPageTransitionsBuilder(),
        },
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.popup,
        titleTextStyle: Styles.subtitleSemiBold.copyWith(
          color: palette.textPrimary,
        ),
        contentTextStyle: Styles.smallParagraphRegular.copyWith(
          color: palette.textPrimary,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(color: palette.popup),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        contentTextStyle: Styles.smallParagraphRegular.copyWith(
          color: scheme.onInverseSurface,
        ),
      ),
    );
  }
}
