import 'package:dartz/dartz.dart';
import 'package:roshita/features/patient_profile/domain/entities/profile_failure.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart';

/// Saves the medical profile and remembers its ID on the session, which a
/// doctor needs to link with the patient.
class SaveProfileUseCase {
  const SaveProfileUseCase({
    required this.patientProfileRepo,
    required this.authRepo,
  });

  final PatientProfileRepo patientProfileRepo;
  final AuthRepo authRepo;

  Future<Either<Failure, String>> call(MedicalProfile profile) async {
    if (!profile.hasRequiredBasics) {
      return left(ProfileFailure(ProfileError.incompleteBasics));
    }
    final today = DateTime.now();
    final born = profile.dateOfBirth!;
    final age = profile.ageOn(today)!;
    if (!born.isBefore(DateTime(today.year, today.month, today.day)) ||
        age > MedicalProfile.maxAge) {
      return left(ProfileFailure(ProfileError.invalidDateOfBirth));
    }
    final saved = await patientProfileRepo.saveProfile(profile);
    saved.fold((_) {}, authRepo.setPatientProfileId);
    return saved;
  }
}
