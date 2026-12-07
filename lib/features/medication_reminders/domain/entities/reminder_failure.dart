import 'package:roshita/core/errors/failures.dart';

enum ReminderError {
  emptyMedication,
  tooManyTimes,
  invalidPeriod,
  periodTooLong,
  periodEnded,
  invalidPause,
}

class ReminderFailure extends Failure {
  ReminderFailure(this.error) : super(error.name);

  final ReminderError error;
}
