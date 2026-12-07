import 'dart:async';

import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';

/// A dose that comes due while the patient is in the app.
typedef ForegroundDose = ({DateTime at, AlarmEvent event, int notificationId});

/// Rings reminders inside the app, so that no notification shows over it. A few
/// seconds before a dose it holds back that dose's notification, and when it
/// is due it hands the dose to the app.
class ForegroundAlarms {
  ForegroundAlarms({
    required this.readDoses,
    required this.hold,
    required this.ring,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  /// How long before a dose its notification is held back. Short, so that a
  /// patient who leaves the app meanwhile is still reminded.
  static const holdBefore = Duration(seconds: 10);

  /// The app shows a dose this long after its time, so that the clock has
  /// certainly passed it when what was held back is scheduled again.
  static const ringAfter = Duration(seconds: 1);

  /// The doses after a moment, soonest first.
  final List<ForegroundDose> Function(DateTime after) readDoses;

  /// Keeps the notifications of [doses] from showing.
  final Future<void> Function(List<ForegroundDose> doses) hold;

  /// Shows [doses] in the app. Those due at the same time come together.
  final Future<void> Function(List<ForegroundDose> doses) ring;

  final DateTime Function() _now;
  Timer? _timer;

  /// Changes whenever the clock starts or stops, so that a step already under
  /// way does not carry on after it.
  var _run = 0;

  void start() {
    _run++;
    _arm(_now(), _run);
  }

  void stop() {
    _run++;
    _timer?.cancel();
    _timer = null;
  }

  void _arm(DateTime after, int run) {
    _timer?.cancel();
    final doses = readDoses(after);
    if (doses.isEmpty) return;
    final due = [
      for (final dose in doses)
        if (dose.at == doses.first.at) dose,
    ];
    final wait = doses.first.at.difference(_now()) - holdBefore;
    _timer = Timer(
      wait.isNegative ? Duration.zero : wait,
      () => _hold(due, run),
    );
  }

  Future<void> _hold(List<ForegroundDose> due, int run) async {
    await hold(due);
    if (run != _run) return;
    final wait = due.first.at.difference(_now()) + ringAfter;
    _timer = Timer(wait.isNegative ? Duration.zero : wait, () async {
      if (run != _run) return;
      await ring(due);
      if (run == _run) _arm(due.first.at, run);
    });
  }
}
