import 'package:flutter/material.dart';

/// Raw brand palette taken from the design.
///
/// Widgets should read colors through `context.colors` (see `AppPalette`) so
/// that they follow the selected theme.
abstract class AppColors {
  // ---- Light -------------------------------------------------------------
  static const white = Color(0xFFFFFFFF);
  static const lightGray = Color(0xFFCCCCCC);
  static const background = Color(0xFFF0F2FF);
  static const main = Color(0xFF164398);
  static const black = Color(0xFF000000);
  static const lightBlue = Color(0xFFE5E9FD);
  static const darkGray = Color(0xFF3F3F3F);
  static const indicator = Color(0xFFE4E4E4);
  static const loginBackground = Color(0xFFF7F8FF);
  static const disabled = Color(0xFFB7BBC0);
  static const defaultIcon = Color(0xFF6F809F);
  static const splashShape = Color(0xFFC9DCF9);
  static const main2 = Color(0xFFDEEAFF);
  static const errorField = Color(0xFFFCAEA8);
  static const errorMessage = Color(0xFFD11102);

  // ---- Dark, named after the light color each one replaces ---------------
  static const whiteDark = Color(0xFF101B2D);
  static const lightGrayDark = Color(0xFF39475B);
  static const backgroundDark = Color(0xFF1A2940);
  static const mainDark = Color(0xFF75A5F5);
  static const blackDark = Color(0xFFF5F7FC);
  static const lightBlueDark = Color(0xFF243653);
  static const darkGrayDark = Color(0xFFD1D8E3);
  static const indicatorDark = Color(0xFF35445A);
  static const loginBackgroundDark = Color(0xFF17263C);
  static const disabledDark = Color(0xFF7F8DA3);
  static const defaultIconDark = Color(0xFFA4B3CA);
  static const splashShapeDark = Color(0xFF293F60);
  static const main2Dark = Color(0xFF395380);
  static const errorFieldDark = Color(0xFF702731);
  static const errorMessageDark = Color(0xFFFF958F);
  static const popupDark = Color(0xFF182844);

  // ---- Supporting shades sampled from the design -------------------------
  /// The deeper navy of the sign in and password screens.
  static const authNavy = Color(0xFF002467);
  static const userBubbleDark = Color(0xFF7C91B9);
  static const codeActiveDark = Color(0xFF041433);
  static const medicineCircleDarkTop = Color(0xFF0C2F76);
  static const medicineCircleDarkBottom = Color(0xFF2B63D3);
  static const aboutCircleDarkTop = Color(0xFF397AFE);
  static const aboutCircleDarkBottom = Color(0xFF113887);
  // Behind the capsule on the medication details screen.
  static const heroTop = Color(0xFFA0C3FF);
  static const heroBottom = Color(0xFF94AEDC);
  static const heroDarkTop = Color(0xFF003085);
  static const heroDarkBottom = Color(0xFF002A74);
  static const danger = Color(0xFFDB4437);
  static const success = Color(0xFF0E7A45);
  static const userBubble = Color(0xFF9DBBF3);
  static const chatMenu = Color(0xFF93AEE3);
  static const lightAccent = Color(0xFF6C9CF8);
  static const deepNavy = Color(0xFF0A2463);
}
