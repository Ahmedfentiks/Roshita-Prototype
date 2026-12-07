import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_day.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';

/// The signed in patient's reminders, kept on the device.
abstract class RemindersRepo {
  Future<Either<Failure, List<Reminder>>> getReminders();

  /// Adds a reminder without an ID, or replaces the one with the same ID.
  Future<Either<Failure, Reminder>> save(Reminder reminder);

  Future<Either<Failure, Unit>> delete(String id);

  /// The doses of [day] marked as taken, by reminder ID, in minutes after
  /// midnight.
  Future<Either<Failure, Map<String, Set<int>>>> getTakenDoses(DateTime day);

  /// [at] is when the patient said so, now unless given.
  Future<Either<Failure, Unit>> markTaken(
    String reminderId,
    DateTime doseAt, {
    DateTime? at,
  });

  /// The latest dose marked as taken, whichever day it was. Null if none.
  Future<Either<Failure, TakenDose?>> getLastTaken();

  /// Marks a dose as left out on purpose.
  Future<Either<Failure, Unit>> markSkipped(String reminderId, DateTime doseAt);

  /// The reminders, with the doses answered on [day] and the pause.
  Future<Either<Failure, ReminderDay>> getDay(DateTime day);

  Future<Either<Failure, ReminderPause>> getPause();

  /// A pause without a day ends it.
  Future<Either<Failure, Unit>> setPause(ReminderPause pause);

  /// Remembers that the alarm named [key] started the app, and says whether it
  /// was the first time. Only the latest is kept.
  Future<Either<Failure, bool>> claimLaunch(String key);
}
