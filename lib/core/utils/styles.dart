import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Text styles of the app (Poppins, with IBM Plex Sans Arabic for Arabic).
/// Colors are applied at the call site.
///
/// Poppins has no Arabic letters, so Arabic text used to come from whatever
/// font the phone had. Every style now names IBM Plex Sans Arabic as its
/// fallback: Flutter takes only the glyphs Poppins lacks from it, so English
/// text, digits and punctuation stay in Poppins exactly as before.
///
/// The named styles mirror the Figma text styles. A null line height is
/// Figma's "Auto", which uses the font's own line height.
abstract class Styles {
  /// Tests turn this off so that no font is fetched over the network.
  static bool useGoogleFonts = true;

  // ---- Figma text styles ------------------------------------------------

  /// logo, 32/Auto
  static TextStyle get logo => _style(32, FontWeight.w700);

  /// main title-semi bold, 24/Auto
  static TextStyle get mainTitleSemiBold => _style(24, FontWeight.w600);

  /// title-semi bold, 20/Auto
  static TextStyle get titleSemiBold => _style(20, FontWeight.w600);

  /// title-medium, 20/Auto
  static TextStyle get titleMedium => _style(20, FontWeight.w500);

  /// subtitle-semibold, 18/Auto
  static TextStyle get subtitleSemiBold => _style(18, FontWeight.w600);

  /// subtitle-medium, 18/Auto
  static TextStyle get subtitleMedium => _style(18, FontWeight.w500);

  /// button, 16/Auto
  static TextStyle get button => _style(16, FontWeight.w500);

  /// paragraph-medium, 16/Auto
  static TextStyle get paragraphMedium => _style(16, FontWeight.w500);

  /// paragraph-regular, 16/Auto
  static TextStyle get paragraphRegular => _style(16, FontWeight.w400);

  /// small paragraph-semi bold, 14/20
  static TextStyle get smallParagraphSemiBold =>
      _style(14, FontWeight.w600, height: 20 / 14);

  /// small paragraph-regular, 14/Auto
  static TextStyle get smallParagraphRegular => _style(14, FontWeight.w400);

  // ---- Small print, not part of the Figma list --------------------------

  /// Screen subtitles, 18.
  static TextStyle get subtitleRegular => _style(18, FontWeight.w400);

  /// Chat timestamps, 12.
  static TextStyle get captionSemiBold => _style(12, FontWeight.w600);

  /// Captions, hints and secondary lines, 12.
  static TextStyle get caption => _style(12, FontWeight.w400);

  /// Links and small button labels, 12.
  static TextStyle get captionMedium => _style(12, FontWeight.w500);

  /// Navigation labels, timestamps and illustration text, 10.
  static TextStyle get micro => _style(10, FontWeight.w400);

  /// The selected navigation label, 10.
  static TextStyle get microSemiBold => _style(10, FontWeight.w600);

  /// Material's text roles, so that text without an explicit style, such as a
  /// dialog button or a snack bar, also comes from this class.
  static TextTheme get textTheme => TextTheme(
    displayLarge: logo,
    displayMedium: logo,
    displaySmall: logo,
    headlineLarge: mainTitleSemiBold,
    headlineMedium: mainTitleSemiBold,
    headlineSmall: mainTitleSemiBold,
    titleLarge: titleSemiBold,
    titleMedium: paragraphMedium,
    titleSmall: smallParagraphSemiBold,
    bodyLarge: paragraphRegular,
    bodyMedium: smallParagraphRegular,
    bodySmall: caption,
    labelLarge: button,
    labelMedium: captionMedium,
    labelSmall: micro,
  );

  static TextStyle _style(double size, FontWeight weight, {double? height}) {
    final base = TextStyle(
      fontSize: size,
      fontWeight: weight,
      height: height,
      // The design has none; without this Material's body spacing leaks in.
      // It would also break the joined letters of Arabic.
      letterSpacing: 0,
    );
    if (!useGoogleFonts) return base;
    return GoogleFonts.poppins(textStyle: base).copyWith(
      fontFamilyFallback: [
        GoogleFonts.ibmPlexSansArabic(fontWeight: weight).fontFamily!,
      ],
    );
  }
}
