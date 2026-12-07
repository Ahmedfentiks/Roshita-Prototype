import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';

/// The signed in patient's medical profile on the server.
abstract class PatientProfileRepo {
  /// The saved profile, or an empty one before it is created.
  Future<Either<Failure, MedicalProfile>> getProfile();

  /// Creates or updates the profile, and brings its conditions and allergies
  /// in line with [profile]. Gives back the profile ID.
  Future<Either<Failure, String>> saveProfile(MedicalProfile profile);

  Future<Either<Failure, List<CatalogEntry>>> searchConditions(String query);

  Future<Either<Failure, List<CatalogEntry>>> searchAllergens(String query);
}
