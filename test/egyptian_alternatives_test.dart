import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/alternative_medications/domain/repos/alternatives_repo.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _panadol = {
  'egyptianDrugProductId': 7,
  'name': 'PANADOL 500 MG 24 TABS.',
  'nameAr': 'بنادول',
  'activeIngredients': ['PARACETAMOL'],
  'route': 'ORAL.SOLID',
};

const _abimol = {
  'egyptianDrugProductId': 9,
  'name': 'ABIMOL 500 MG 20 TABS.',
  'nameAr': 'أبيمول',
  'activeIngredients': ['PARACETAMOL'],
};

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
    fakeApi
      ..on(
        'GET',
        '/api/drugs/search',
        (_) => FakeResponse.ok({
          'catalogStatus': 'Matched',
          'products': [
            {
              ..._panadol,
              'allIngredientsResolved': true,
              'ingredients': [
                {
                  'name': 'PARACETAMOL',
                  'status': 'Matched',
                  'drugBankId': 'DB00316',
                },
              ],
            },
          ],
          'results': [],
        }),
      )
      ..on(
        'GET',
        '/api/drugs/products/7/alternatives',
        (_) => const FakeResponse.ok({
          'product': _panadol,
          'egyptianAlternatives': [_abimol],
          'totalEgyptianAlternatives': 1,
          'missingInformation': [],
          'disclaimer': 'Not approved alternatives.',
        }),
      )
      ..on(
        'GET',
        '/api/drugs/DB00316/alternatives',
        (_) => const FakeResponse.ok({
          'drugBankId': 'DB00316',
          'drugName': 'Acetaminophen',
          'sameActiveIngredientProducts': [
            {'productName': 'Tylenol'},
          ],
          'egyptianAlternatives': [_panadol],
          'differentActiveIngredientCandidates': [
            {
              'drugBankId': 'DB01050',
              'name': 'Ibuprofen',
              'hasKnownInteractionWithOriginal': true,
              'egyptianProducts': [
                {
                  'egyptianDrugProductId': 11,
                  'name': 'BRUFEN 400 MG 30 TABS.',
                  'nameAr': 'بروفين',
                  'activeIngredients': ['IBUPROFEN'],
                },
              ],
            },
          ],
          'disclaimer': 'd',
        }),
      );
  });

  test(
    'alternatives of a product: Egyptian ones, and other substances',
    () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final found = (await getIt<AlternativesRepo>().getProductCandidates(
        '7',
        drugBankId: 'DB00316',
      )).getOrElse(() => throw 'none');
      expect(found.isForProduct, isTrue);
      expect(found.egyptian.single.name, 'ABIMOL 500 MG 20 TABS.');
      // Never filled with foreign products.
      expect(found.sameIngredient, isEmpty);
      expect(
        found.otherIngredient.single.egyptianProducts.single.nameAr,
        'بروفين',
      );
    },
  );

  test(
    'a product with no identified ingredient asks only for itself',
    () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final found = await getIt<AlternativesRepo>().getProductCandidates('7');
      expect(found.isRight(), isTrue);
      expect(fakeApi.sent('GET', '/api/drugs/DB00316/alternatives'), isEmpty);
    },
  );

  testWidgets('search and alternatives show the English name in bold, then '
      'the Arabic name', (tester) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, PharmacistRoutes.drugAlternativesPath);
    await tester.enterText(find.byType(TextField), 'panadol');
    await settle(tester);

    void showsInOrder(String english, String arabic) {
      final title = tester.widget<Text>(find.text(english));
      expect(title.style?.fontWeight, FontWeight.bold, reason: english);
      expect(
        tester.getTopLeft(find.text(arabic)).dy,
        greaterThan(tester.getTopLeft(find.text(english)).dy),
        reason: arabic,
      );
    }

    showsInOrder('PANADOL 500 MG 24 TABS.', 'بنادول');
    await tapText(tester, 'PANADOL 500 MG 24 TABS.');
    expect(locationOf(tester), PharmacistRoutes.drugAlternativesOfPath('7'));
    await reveal(tester, find.text('ABIMOL 500 MG 20 TABS.'));
    showsInOrder('ABIMOL 500 MG 20 TABS.', 'أبيمول');
    await reveal(tester, find.text('BRUFEN 400 MG 30 TABS.'));
    showsInOrder('BRUFEN 400 MG 30 TABS.', 'بروفين');
    // The substance and its warning stay with an Egyptian title.
    expect(find.text('Ibuprofen'), findsOneWidget);
    expect(find.text('Tylenol'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
