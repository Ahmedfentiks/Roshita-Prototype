import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';

/// Semantic colors that change between the light and dark themes.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.authBackground,
    required this.surface,
    required this.primary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.tint,
    required this.tintSoft,
    required this.shape,
    required this.border,
    required this.indicator,
    required this.shadow,
    required this.onPrimary,
    required this.disabled,
    required this.popup,
    required this.errorField,
    required this.errorText,
    required this.menu,
    required this.onMenu,
    required this.userBubble,
    required this.assistantBubble,
    required this.authPrimary,
    required this.danger,
    required this.onDanger,
    required this.codeActive,
    required this.medicineStart,
    required this.medicineEnd,
    required this.aboutStart,
    required this.aboutEnd,
    required this.heroStart,
    required this.heroEnd,
  });

  static const light = AppPalette(
    background: AppColors.background,
    authBackground: AppColors.loginBackground,
    surface: AppColors.white,
    primary: AppColors.main,
    accent: AppColors.main,
    textPrimary: AppColors.black,
    textSecondary: AppColors.darkGray,
    textMuted: AppColors.defaultIcon,
    tint: AppColors.main2,
    tintSoft: AppColors.lightBlue,
    shape: AppColors.splashShape,
    border: AppColors.lightGray,
    indicator: AppColors.indicator,
    shadow: Color(0x26000000),
    onPrimary: AppColors.white,
    disabled: AppColors.disabled,
    popup: AppColors.white,
    errorField: AppColors.errorField,
    errorText: AppColors.errorMessage,
    menu: AppColors.chatMenu,
    onMenu: AppColors.white,
    userBubble: AppColors.userBubble,
    assistantBubble: AppColors.main2,
    authPrimary: AppColors.authNavy,
    danger: AppColors.danger,
    onDanger: AppColors.white,
    codeActive: AppColors.splashShape,
    medicineStart: AppColors.splashShape,
    medicineEnd: AppColors.main2,
    aboutStart: AppColors.main2,
    aboutEnd: AppColors.lightBlue,
    heroStart: AppColors.heroTop,
    heroEnd: AppColors.heroBottom,
  );

  static const dark = AppPalette(
    background: AppColors.backgroundDark,
    authBackground: AppColors.loginBackgroundDark,
    surface: AppColors.whiteDark,
    primary: AppColors.mainDark,
    accent: AppColors.mainDark,
    textPrimary: AppColors.blackDark,
    textSecondary: AppColors.darkGrayDark,
    textMuted: AppColors.defaultIconDark,
    tint: AppColors.main2Dark,
    tintSoft: AppColors.lightBlueDark,
    shape: AppColors.splashShapeDark,
    border: AppColors.lightGrayDark,
    indicator: AppColors.indicatorDark,
    shadow: Color(0x40000000),
    onPrimary: AppColors.whiteDark,
    disabled: AppColors.disabledDark,
    popup: AppColors.popupDark,
    errorField: AppColors.errorFieldDark,
    errorText: AppColors.errorMessageDark,
    menu: AppColors.chatMenu,
    onMenu: AppColors.whiteDark,
    userBubble: AppColors.userBubbleDark,
    assistantBubble: AppColors.main2Dark,
    authPrimary: AppColors.mainDark,
    danger: AppColors.errorMessageDark,
    onDanger: AppColors.whiteDark,
    codeActive: AppColors.codeActiveDark,
    medicineStart: AppColors.medicineCircleDarkTop,
    medicineEnd: AppColors.medicineCircleDarkBottom,
    aboutStart: AppColors.aboutCircleDarkTop,
    aboutEnd: AppColors.aboutCircleDarkBottom,
    heroStart: AppColors.heroDarkTop,
    heroEnd: AppColors.heroDarkBottom,
  );

  final Color background;
  final Color authBackground;
  final Color surface;
  final Color primary;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color tint;
  final Color tintSoft;
  final Color shape;
  final Color border;
  final Color indicator;
  final Color shadow;
  final Color onPrimary;
  final Color disabled;
  final Color popup;
  final Color errorField;
  final Color errorText;
  final Color menu;
  final Color onMenu;
  final Color userBubble;
  final Color assistantBubble;
  final Color authPrimary;
  final Color danger;
  final Color onDanger;
  final Color codeActive;
  final Color medicineStart;
  final Color medicineEnd;
  final Color aboutStart;
  final Color aboutEnd;
  final Color heroStart;
  final Color heroEnd;

  @override
  AppPalette copyWith({
    Color? background,
    Color? authBackground,
    Color? surface,
    Color? primary,
    Color? accent,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? tint,
    Color? tintSoft,
    Color? shape,
    Color? border,
    Color? indicator,
    Color? shadow,
    Color? onPrimary,
    Color? disabled,
    Color? popup,
    Color? errorField,
    Color? errorText,
    Color? menu,
    Color? onMenu,
    Color? userBubble,
    Color? assistantBubble,
    Color? authPrimary,
    Color? danger,
    Color? onDanger,
    Color? codeActive,
    Color? medicineStart,
    Color? medicineEnd,
    Color? aboutStart,
    Color? aboutEnd,
    Color? heroStart,
    Color? heroEnd,
  }) {
    return AppPalette(
      background: background ?? this.background,
      authBackground: authBackground ?? this.authBackground,
      surface: surface ?? this.surface,
      primary: primary ?? this.primary,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      tint: tint ?? this.tint,
      tintSoft: tintSoft ?? this.tintSoft,
      shape: shape ?? this.shape,
      border: border ?? this.border,
      indicator: indicator ?? this.indicator,
      shadow: shadow ?? this.shadow,
      onPrimary: onPrimary ?? this.onPrimary,
      disabled: disabled ?? this.disabled,
      popup: popup ?? this.popup,
      errorField: errorField ?? this.errorField,
      errorText: errorText ?? this.errorText,
      menu: menu ?? this.menu,
      onMenu: onMenu ?? this.onMenu,
      userBubble: userBubble ?? this.userBubble,
      assistantBubble: assistantBubble ?? this.assistantBubble,
      authPrimary: authPrimary ?? this.authPrimary,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      codeActive: codeActive ?? this.codeActive,
      medicineStart: medicineStart ?? this.medicineStart,
      medicineEnd: medicineEnd ?? this.medicineEnd,
      aboutStart: aboutStart ?? this.aboutStart,
      aboutEnd: aboutEnd ?? this.aboutEnd,
      heroStart: heroStart ?? this.heroStart,
      heroEnd: heroEnd ?? this.heroEnd,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: mix(background, other.background),
      authBackground: mix(authBackground, other.authBackground),
      surface: mix(surface, other.surface),
      primary: mix(primary, other.primary),
      accent: mix(accent, other.accent),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textMuted: mix(textMuted, other.textMuted),
      tint: mix(tint, other.tint),
      tintSoft: mix(tintSoft, other.tintSoft),
      shape: mix(shape, other.shape),
      border: mix(border, other.border),
      indicator: mix(indicator, other.indicator),
      shadow: mix(shadow, other.shadow),
      onPrimary: mix(onPrimary, other.onPrimary),
      disabled: mix(disabled, other.disabled),
      popup: mix(popup, other.popup),
      errorField: mix(errorField, other.errorField),
      errorText: mix(errorText, other.errorText),
      menu: mix(menu, other.menu),
      onMenu: mix(onMenu, other.onMenu),
      userBubble: mix(userBubble, other.userBubble),
      assistantBubble: mix(assistantBubble, other.assistantBubble),
      authPrimary: mix(authPrimary, other.authPrimary),
      danger: mix(danger, other.danger),
      onDanger: mix(onDanger, other.onDanger),
      codeActive: mix(codeActive, other.codeActive),
      medicineStart: mix(medicineStart, other.medicineStart),
      medicineEnd: mix(medicineEnd, other.medicineEnd),
      aboutStart: mix(aboutStart, other.aboutStart),
      aboutEnd: mix(aboutEnd, other.aboutEnd),
      heroStart: mix(heroStart, other.heroStart),
      heroEnd: mix(heroEnd, other.heroEnd),
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get colors =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
