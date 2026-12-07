import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/patient_profile/domain/entities/pharmacist_access.dart';

/// The patient's say over which pharmacists read their medical profile.
abstract class PharmacistAccessRepo {
  /// What a pharmacist scans or types to find this patient. It is not the
  /// number a doctor uses, and by itself it grants nothing.
  Future<Either<Failure, String>> getPharmacyCode();

  Future<Either<Failure, PharmacistAccessList>> getAccess();

  /// A decision is final. An accepted pharmacist can be removed later.
  Future<Either<Failure, Unit>> respond(
    String requestId, {
    required bool accept,
  });

  /// Ends a pharmacist's access at once.
  Future<Either<Failure, Unit>> revoke(String pharmacistId);
}
