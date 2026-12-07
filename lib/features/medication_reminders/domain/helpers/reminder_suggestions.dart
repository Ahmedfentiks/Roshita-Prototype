/// How often a medicine is taken, as the patient would say it. Each one
/// stands for a usual set of times, as a starting point to change.
enum DoseFrequency {
  onceDaily,
  every12Hours,
  threeTimesDaily,
  every8Hours,
  fourTimesDaily,
  every6Hours,
  bedtime;

  /// Minutes after midnight. "Every N hours" keeps an even gap round the
  /// clock; "N times a day" stays in the waking hours.
  List<int> get baseTimes => switch (this) {
    onceDaily => const [8 * 60],
    every12Hours => const [8 * 60, 20 * 60],
    threeTimesDaily => const [8 * 60, 14 * 60, 20 * 60],
    every8Hours => const [6 * 60, 14 * 60, 22 * 60],
    fourTimesDaily => const [8 * 60, 12 * 60, 16 * 60, 20 * 60],
    every6Hours => const [0, 6 * 60, 12 * 60, 18 * 60],
    bedtime => const [22 * 60],
  };
}

/// When a dose is taken in relation to eating.
enum MealTiming {
  anyTime(0),
  beforeFood(-30),
  withFood(0),
  afterFood(30),
  emptyStomach(-60);

  const MealTiming(this.offsetMinutes);

  /// How far the times move from the usual meal times.
  final int offsetMinutes;
}

/// The times that [frequency] suggests, moved for [meal]. A bedtime dose is
/// not tied to a meal. In minutes after midnight, in order, without repeats.
List<int> suggestedTimes(
  DoseFrequency frequency, [
  MealTiming meal = MealTiming.anyTime,
]) {
  final offset = frequency == DoseFrequency.bedtime ? 0 : meal.offsetMinutes;
  const day = 24 * 60;
  return {for (final time in frequency.baseTimes) (time + offset + day) % day}
      .toList()
    ..sort();
}

/// What a dose is counted in.
enum DoseUnit {
  tablet,
  capsule,
  milliliter,
  drop,
  puff,
  sachet,
  injection,
  applyThin,
}

/// One suggested dose: [amount] of [unit] (an amount means nothing for
/// [DoseUnit.injection] and [DoseUnit.applyThin]).
class DoseSuggestion {
  const DoseSuggestion(this.unit, [this.amount = 1]);

  final DoseUnit unit;
  final double amount;

  @override
  bool operator ==(Object other) =>
      other is DoseSuggestion && other.unit == unit && other.amount == amount;

  @override
  int get hashCode => Object.hash(unit, amount);
}

final _forms = <(RegExp, List<DoseSuggestion>)>[
  (
    RegExp(r'inject|\bamp|vial|syringe|حقن|امبول|أمبول'),
    const [DoseSuggestion(DoseUnit.injection)],
  ),
  (
    RegExp(r'inhal|spray|puff|بخاخ|استنشاق'),
    const [DoseSuggestion(DoseUnit.puff), DoseSuggestion(DoseUnit.puff, 2)],
  ),
  (
    RegExp(r'cream|ointment|gel\b|lotion|كريم|مرهم|جل'),
    const [DoseSuggestion(DoseUnit.applyThin)],
  ),
  (
    RegExp(r'drops?\b|قطر'),
    const [
      DoseSuggestion(DoseUnit.drop),
      DoseSuggestion(DoseUnit.drop, 2),
      DoseSuggestion(DoseUnit.drop, 3),
    ],
  ),
  (
    RegExp(r'syrup|suspension|solution|elixir|\bml\b|شراب|معلق|محلول'),
    const [
      DoseSuggestion(DoseUnit.milliliter, 2.5),
      DoseSuggestion(DoseUnit.milliliter, 5),
      DoseSuggestion(DoseUnit.milliliter, 10),
    ],
  ),
  (
    RegExp(r'sachet|powder|ظرف|اكياس|أكياس|بودر'),
    const [DoseSuggestion(DoseUnit.sachet)],
  ),
  (
    RegExp(r'capsule|\bcaps?\b|كبسول'),
    const [
      DoseSuggestion(DoseUnit.capsule),
      DoseSuggestion(DoseUnit.capsule, 2),
    ],
  ),
  (
    RegExp(r'tablet|\btabs?\b|قرص|اقراص|أقراص'),
    const [
      DoseSuggestion(DoseUnit.tablet, 0.5),
      DoseSuggestion(DoseUnit.tablet),
      DoseSuggestion(DoseUnit.tablet, 2),
    ],
  ),
];

/// Doses that suit the form of [medication] (its name, which usually says
/// "tablet", "syrup" and so on). Common ones when the name does not say.
List<DoseSuggestion> doseSuggestions(String medication) {
  final text = medication.toLowerCase();
  for (final (pattern, doses) in _forms) {
    if (pattern.hasMatch(text)) return doses;
  }
  return const [
    DoseSuggestion(DoseUnit.tablet),
    DoseSuggestion(DoseUnit.capsule),
    DoseSuggestion(DoseUnit.milliliter, 5),
    DoseSuggestion(DoseUnit.tablet, 2),
  ];
}
