import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_doses_use_case.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';

/// Builds the home screen's summary from the reminders on the device and the
/// prescriptions on the server. "Taken" counts only doses the patient marked.
class GetDashboardUseCase {
  const GetDashboardUseCase({
    required this.getDosesUseCase,
    required this.prescriptionsRepo,
    required this.remindersRepo,
  });

  final GetDosesUseCase getDosesUseCase;
  final PrescriptionsRepo prescriptionsRepo;
  final RemindersRepo remindersRepo;

  Future<Either<Failure, DashboardSummary>> call({DateTime? now}) async {
    final today = now ?? DateTime.now();
    final doses = await getDosesUseCase(today);
    final prescriptions = await prescriptionsRepo.getPrescriptions();
    final last = await remindersRepo.getLastTaken();

    return doses.flatMap(
      (doses) => prescriptions.map((prescriptions) {
        final taken = doses.where((dose) => dose.taken).toList();
        final current = prescriptions
            .where((p) => p.statusOn(today) == PrescriptionStatus.active)
            .toList();
        return DashboardSummary(
          takenDoses: taken.length,
          totalDoses: doses.length,
          // A dose skipped on purpose is not asked for again.
          nextDose: doses.where((dose) => dose.isPending).firstOrNull,
          // Not read means not known, which is no reason to hide the rest.
          lastTaken: last.getOrElse(() => null),
          activePrescriptions: current.length,
          activeMedications: current.fold(
            0,
            (count, prescription) => count + prescription.items.length,
          ),
        );
      }),
    );
  }
}
