import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roshita/core/utils/styles.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Arabic comes from IBM Plex Sans Arabic and English stays Poppins', () {
    GoogleFonts.config.allowRuntimeFetching = false;
    Styles.useGoogleFonts = true;
    addTearDown(() => Styles.useGoogleFonts = false);

    for (final style in [Styles.paragraphRegular, Styles.titleSemiBold]) {
      // Poppins is still the first choice, so every Latin letter is unchanged.
      expect(style.fontFamily, startsWith('Poppins'));
      expect(style.fontFamilyFallback, hasLength(1));
      expect(style.fontFamilyFallback!.single, startsWith('IBMPlexSansArabic'));
    }
    // The weight of the fallback follows the style.
    expect(Styles.titleSemiBold.fontFamilyFallback!.single, contains('600'));
  });
}
