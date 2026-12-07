import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/patient_profile/data/datasource/remote/pharmacist_access_remote.dart';
import 'package:roshita/features/patient_profile/domain/entities/pharmacist_access.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';

class PharmacistAccessRepoImpl implements PharmacistAccessRepo {
  const PharmacistAccessRepoImpl({required this.pharmacistAccessRemote});

  final PharmacistAccessRemote pharmacistAccessRemote;

  @override
  Future<Either<Failure, String>> getPharmacyCode() =>
      guard(pharmacistAccessRemote.fetchPharmacyCode);

  @override
  Future<Either<Failure, PharmacistAccessList>> getAccess() =>
      guard(pharmacistAccessRemote.fetchAccess);

  @override
  Future<Either<Failure, Unit>> respond(
    String requestId, {
    required bool accept,
  }) => guard(() async {
    await pharmacistAccessRemote.respond(requestId, accept: accept);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> revoke(String pharmacistId) => guard(() async {
    await pharmacistAccessRemote.revoke(pharmacistId);
    return unit;
  });
}
