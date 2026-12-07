import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart';

/// Saves or deletes one reminder.
class ReminderFormCubit extends SubmissionCubit {
  ReminderFormCubit({
    required this.saveReminderUseCase,
    required this.deleteReminderUseCase,
  });

  final SaveReminderUseCase saveReminderUseCase;
  final DeleteReminderUseCase deleteReminderUseCase;

  /// What the device allowed for the last saved reminder.
  ReminderPermission? permission;

  /// Whether the last success was a deletion.
  var deleted = false;

  Future<void> save(Reminder reminder) {
    deleted = false;
    return run(
      () => saveReminderUseCase(reminder),
      onSuccess: (value) => permission = value,
    );
  }

  Future<void> delete(String id) {
    deleted = true;
    permission = null;
    return run(() => deleteReminderUseCase(id));
  }
}
