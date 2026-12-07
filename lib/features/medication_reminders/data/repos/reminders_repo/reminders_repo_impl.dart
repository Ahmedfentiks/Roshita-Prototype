import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/reminders_local.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_day.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

class RemindersRepoImpl implements RemindersRepo {
  const RemindersRepoImpl({required this.remindersLocal});

  final RemindersLocal remindersLocal;

  @override
  Future<Either<Failure, List<Reminder>>> getReminders() =>
      _guard(() async => remindersLocal.read());

  @override
  Future<Either<Failure, Reminder>> save(Reminder reminder) =>
      _guard(() => remindersLocal.save(reminder));

  @override
  Future<Either<Failure, Unit>> delete(String id) => _guard(() async {
    await remindersLocal.delete(id);
    return unit;
  });

  @override
  Future<Either<Failure, Map<String, Set<int>>>> getTakenDoses(DateTime day) =>
      _guard(() async => remindersLocal.readTaken(day));

  @override
  Future<Either<Failure, Unit>> markTaken(
    String reminderId,
    DateTime doseAt, {
    DateTime? at,
  }) => _guard(() async {
    await remindersLocal.markTaken(reminderId, doseAt, at: at);
    return unit;
  });

  @override
  Future<Either<Failure, TakenDose?>> getLastTaken() =>
      _guard(() async => remindersLocal.readLastTaken());

  @override
  Future<Either<Failure, Unit>> markSkipped(
    String reminderId,
    DateTime doseAt,
  ) => _guard(() async {
    await remindersLocal.markSkipped(reminderId, doseAt);
    return unit;
  });

  @override
  Future<Either<Failure, ReminderDay>> getDay(DateTime day) => _guard(() async {
    return ReminderDay(
      day: day,
      reminders: remindersLocal.read(),
      taken: remindersLocal.readTaken(day),
      skipped: remindersLocal.readSkipped(day),
      pause: remindersLocal.readPause(),
    );
  });

  @override
  Future<Either<Failure, ReminderPause>> getPause() =>
      _guard(() async => remindersLocal.readPause());

  @override
  Future<Either<Failure, bool>> claimLaunch(String key) =>
      _guard(() => remindersLocal.claimLaunch(key));

  @override
  Future<Either<Failure, Unit>> setPause(ReminderPause pause) =>
      _guard(() async {
        await remindersLocal.writePause(pause);
        return unit;
      });

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) =>
      guard(action, onError: (error) => CacheFailure(error.toString()));
}
