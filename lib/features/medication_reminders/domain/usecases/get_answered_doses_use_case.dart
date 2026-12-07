import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';

/// The doses of a day that the patient answered, taken or skipped, by reminder
/// ID and time of day in minutes. A dose that could not be read counts as not
/// answered.
class GetAnsweredDosesUseCase {
  const GetAnsweredDosesUseCase({required this.remindersRepo});

  final RemindersRepo remindersRepo;

  Future<Map<String, Set<int>>> call(DateTime day) async {
    final record = await remindersRepo.getDay(day);
    return record.fold(
      (_) => const {},
      (record) => {
        for (final id in {...record.taken.keys, ...record.skipped.keys})
          id: {...?record.taken[id], ...?record.skipped[id]},
      },
    );
  }
}
