import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/patient_profile/data/datasource/remote/patient_profile_remote.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart';

class PatientProfileRepoImpl implements PatientProfileRepo {
  const PatientProfileRepoImpl({required this.patientProfileRemote});

  final PatientProfileRemote patientProfileRemote;

  @override
  Future<Either<Failure, MedicalProfile>> getProfile() => guard(() async {
    final saved = await patientProfileRemote.fetchProfile();
    return saved?.profile ?? const MedicalProfile();
  });

  @override
  Future<Either<Failure, String>> saveProfile(MedicalProfile profile) =>
      guard(() async {
        final saved = await patientProfileRemote.fetchProfile();
        final id = await patientProfileRemote.saveBasics(
          profile,
          create: saved == null,
        );
        final before = saved?.profile ?? const MedicalProfile();

        // Only the differences are sent, so nothing is added twice.
        for (final old in before.conditions) {
          final kept = profile.conditions.any((item) => item.sameAs(old));
          if (!kept && old.id != null) {
            await patientProfileRemote.removeCondition(old.id!);
          }
        }
        for (final item in profile.conditions) {
          if (!before.conditions.any((old) => old.sameAs(item))) {
            await patientProfileRemote.addCondition(item);
          }
        }
        for (final old in before.allergies) {
          final kept = profile.allergies.any((item) => item.sameAs(old));
          if (!kept && old.id != null) {
            await patientProfileRemote.removeAllergy(old.id!);
          }
        }
        for (final item in profile.allergies) {
          if (!before.allergies.any((old) => old.sameAs(item))) {
            await patientProfileRemote.addAllergy(item);
          }
        }
        return id;
      });

  @override
  Future<Either<Failure, List<CatalogEntry>>> searchConditions(String query) {
    final text = query.trim();
    if (text.isEmpty) return Future.value(right(const []));
    return guard(() => patientProfileRemote.searchConditions(text));
  }

  @override
  Future<Either<Failure, List<CatalogEntry>>> searchAllergens(String query) {
    final text = query.trim();
    if (text.isEmpty) return Future.value(right(const []));
    return guard(() => patientProfileRemote.searchAllergens(text));
  }
}
