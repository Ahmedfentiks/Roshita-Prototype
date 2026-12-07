import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

/// A step on a prescription that is refused before the server is asked.
Either<Failure, T> refusedPrescription<T>(PrescriptionError error) =>
    left(PrescriptionFailure(error));
