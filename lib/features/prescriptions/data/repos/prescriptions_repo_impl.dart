import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/prescriptions/data/datasource/remote/prescriptions_remote.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';

class PrescriptionsRepoImpl implements PrescriptionsRepo {
  const PrescriptionsRepoImpl({required this.prescriptionsRemote});

  final PrescriptionsRemote prescriptionsRemote;

  @override
  Future<Either<Failure, List<Prescription>>> getPrescriptions() =>
      guard(prescriptionsRemote.fetchMine);

  @override
  Future<Either<Failure, Prescription>> getPrescription(String id) =>
      guard(() => prescriptionsRemote.fetch(id));

  @override
  Future<Either<Failure, List<Prescription>>> getCreatedByMe() =>
      guard(prescriptionsRemote.fetchCreatedByMe);

  @override
  Future<Either<Failure, List<Prescription>>> getPatientPrescriptions(
    String patientProfileId,
  ) => guard(() => prescriptionsRemote.fetchForPatient(patientProfileId));

  @override
  Future<Either<Failure, Prescription>> record(
    PharmacistPrescriptionDraft draft,
  ) => guard(() => prescriptionsRemote.record(draft));

  @override
  Future<Either<Failure, Prescription>> open(String accessCode) =>
      guard(() => prescriptionsRemote.open(accessCode));

  @override
  Future<Either<Failure, Prescription>> cancel(String id, String reason) =>
      guard(() => prescriptionsRemote.cancel(id, reason));

  @override
  Future<Either<Failure, DispensingRecord>> dispense(
    String id,
    List<DispenseLine> lines, {
    String notes = '',
  }) => guard(() => prescriptionsRemote.dispense(id, lines, notes: notes));

  @override
  Future<Either<Failure, List<DispensingRecord>>> getDispensings(String id) =>
      guard(() => prescriptionsRemote.fetchDispensings(id));
}
