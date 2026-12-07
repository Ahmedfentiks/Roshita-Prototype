import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/features/pharmacist/data/datasource/remote/pharmacist_remote.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacist_failure.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

class PharmacistRepoImpl implements PharmacistRepo {
  const PharmacistRepoImpl({required this.pharmacistRemote});

  final PharmacistRemote pharmacistRemote;

  /// The server explains its own "not found". A 404 or 405 with nothing to say
  /// means the route is not deployed.
  Future<Either<Failure, T>> _call<T>(Future<T> Function() action) => guard(
    action,
    onError: (error) =>
        error is ApiException &&
            (error.statusCode == 404 || error.statusCode == 405) &&
            error.messages.isEmpty
        ? PharmacistFailure(PharmacistError.notOnServer)
        : null,
  );

  @override
  Future<Either<Failure, DailyDashboard>> getDashboard() =>
      _call(pharmacistRemote.fetchDashboard);

  @override
  Future<Either<Failure, FoundPatient>> findById(String patientId) =>
      _call(() => pharmacistRemote.findById(patientId));

  @override
  Future<Either<Failure, FoundPatient>> findByQr(String payload) =>
      _call(() => pharmacistRemote.findByQr(payload));

  @override
  Future<Either<Failure, DateTime>> requestAccess(String patientId) =>
      _call(() => pharmacistRemote.requestAccess(patientId));

  @override
  Future<Either<Failure, List<ApprovedPatient>>> getApprovedPatients({
    String search = '',
  }) => _call(() => pharmacistRemote.fetchApprovedPatients(search: search));

  @override
  Future<Either<Failure, SharedMedicalProfile>> getProfile(String patientId) =>
      _call(() => pharmacistRemote.fetchProfile(patientId));

  @override
  Future<Either<Failure, List<Prescription>>> getPatientPrescriptions(
    String patientId,
  ) => _call(() => pharmacistRemote.fetchPatientPrescriptions(patientId));
}
