import 'package:roshita/core/errors/failures.dart';

enum PharmacistError {
  emptyPatientId,
  invalidPatientId,

  /// The short number a patient gives doctors. Pharmacy endpoints do not
  /// know it.
  doctorNumber,

  /// A report without a medication to replace.
  noMedication,

  /// The server does not have this endpoint yet.
  notOnServer,
}

class PharmacistFailure extends Failure {
  const PharmacistFailure(this.error) : super('PharmacistFailure');

  final PharmacistError error;

  @override
  List<Object?> get props => [error];
}
