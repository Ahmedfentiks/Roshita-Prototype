import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_suggestions.dart';

void main() {
  group('suggested times', () {
    test('every 12 hours is morning and evening', () {
      expect(suggestedTimes(DoseFrequency.every12Hours), [8 * 60, 20 * 60]);
    });

    test('every 8 hours keeps an even gap round the clock', () {
      final times = suggestedTimes(DoseFrequency.every8Hours);
      expect(times, [6 * 60, 14 * 60, 22 * 60]);
    });

    test('every 6 hours includes midnight, in order', () {
      expect(suggestedTimes(DoseFrequency.every6Hours), [
        0,
        6 * 60,
        12 * 60,
        18 * 60,
      ]);
    });

    test('before food is 30 minutes earlier, after food 30 later', () {
      expect(suggestedTimes(DoseFrequency.onceDaily, MealTiming.beforeFood), [
        7 * 60 + 30,
      ]);
      expect(suggestedTimes(DoseFrequency.onceDaily, MealTiming.afterFood), [
        8 * 60 + 30,
      ]);
      expect(
        suggestedTimes(DoseFrequency.threeTimesDaily, MealTiming.emptyStomach),
        [7 * 60, 13 * 60, 19 * 60],
      );
    });

    test('moving past midnight wraps and stays sorted', () {
      expect(suggestedTimes(DoseFrequency.every6Hours, MealTiming.beforeFood), [
        5 * 60 + 30,
        11 * 60 + 30,
        17 * 60 + 30,
        23 * 60 + 30,
      ]);
    });

    test('bedtime is not tied to a meal', () {
      for (final meal in MealTiming.values) {
        expect(suggestedTimes(DoseFrequency.bedtime, meal), [22 * 60]);
      }
    });

    test('every frequency fits the limit of times a day', () {
      for (final frequency in DoseFrequency.values) {
        expect(suggestedTimes(frequency), isNotEmpty);
        expect(suggestedTimes(frequency).length, lessThanOrEqualTo(12));
      }
    });
  });

  group('suggested doses', () {
    test('follow the form named in the medicine', () {
      expect(
        doseSuggestions('Augmentin 625 mg tablet').first.unit,
        DoseUnit.tablet,
      );
      expect(
        doseSuggestions('Amoxicillin capsule').first.unit,
        DoseUnit.capsule,
      );
      expect(doseSuggestions('Panadol syrup').first.unit, DoseUnit.milliliter);
      expect(doseSuggestions('Otrivin nasal drops').first.unit, DoseUnit.drop);
      expect(doseSuggestions('Ventolin inhaler').first.unit, DoseUnit.puff);
      expect(
        doseSuggestions('Insulin injection').single.unit,
        DoseUnit.injection,
      );
      expect(doseSuggestions('Fucidin cream').single.unit, DoseUnit.applyThin);
      expect(doseSuggestions('شراب كحة').first.unit, DoseUnit.milliliter);
      expect(doseSuggestions('أقراص باراسيتامول').first.unit, DoseUnit.tablet);
    });

    test('offer common doses when the name says nothing', () {
      final doses = doseSuggestions('Metformin 500 mg');
      expect(doses, isNotEmpty);
      expect(doses, contains(const DoseSuggestion(DoseUnit.tablet)));
    });
  });
}
