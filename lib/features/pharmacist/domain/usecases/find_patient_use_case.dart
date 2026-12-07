import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacist_failure.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';

/// Finds a patient by the ID they give, or by their QR code. Neither grants
/// access to anything.
class FindPatientUseCase {
  const FindPatientUseCase({
    required this.pharmacistRepo,
    required this.patientSessionMemory,
  });

  /// Longer than any account ID or QR payload.
  static const maxLength = 128;
  static final _spaces = RegExp(r'\s');

  /// A patient's number for doctors. An account ID is never only a few digits.
  static final _doctorNumber = RegExp(r'^#?\d{1,10}$');

  final PharmacistRepo pharmacistRepo;
  final PatientSessionMemory patientSessionMemory;

  Future<Either<Failure, FoundPatient>> byId(String raw) =>
      _find(raw, pharmacistRepo.findById);

  Future<Either<Failure, FoundPatient>> byQr(String raw) =>
      _find(raw, pharmacistRepo.findByQr);

  Future<Either<Failure, FoundPatient>> _find(
    String raw,
    Future<Either<Failure, FoundPatient>> Function(String) find,
  ) async {
    final value = raw.trim();
    if (value.isEmpty) {
      return left(PharmacistFailure(PharmacistError.emptyPatientId));
    }
    if (_doctorNumber.hasMatch(value)) {
      return left(const PharmacistFailure(PharmacistError.doctorNumber));
    }
    // It goes into a request address, so nothing but an ID gets that far.
    if (value.length > maxLength ||
        value.contains(_spaces) ||
        value.contains('/')) {
      return left(PharmacistFailure(PharmacistError.invalidPatientId));
    }
    final found = await find(value);
    found.forEach(patientSessionMemory.remember);
    return found;
  }
}
