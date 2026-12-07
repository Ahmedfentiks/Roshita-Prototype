import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/usecases/notification_source.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';

/// What pharmacists have done that concerns the patient.
class PatientEvents implements NotificationSource {
  const PatientEvents({
    required this.pharmacistAccessRepo,
    required this.prescriptionsRepo,
  });

  /// Dispensing is listed one prescription at a time, so only the latest
  /// ones are asked about.
  static const maxDispensingReads = 5;

  final PharmacistAccessRepo pharmacistAccessRepo;
  final PrescriptionsRepo prescriptionsRepo;

  @override
  Future<EventsRead> read() async {
    final others = [_pharmacistRequests()];
    final prescriptions = await prescriptionsRepo.getPrescriptions();
    return gatherEvents([
      ...others,
      Future.value(prescriptions.map(_aboutPrescriptions)),
      for (final prescription in _handedOut(prescriptions))
        _dispensings(prescription),
    ]);
  }

  EventsPart _pharmacistRequests() async =>
      (await pharmacistAccessRepo.getAccess()).map(
        (access) => [
          for (final request in access.requests)
            AppNotification(
              id: 'pharmacist-request:${request.requestId}',
              type: NotificationType.pharmacistRequest,
              actorName: request.pharmacistName,
              createdAt: request.requestedAt,
            ),
        ],
      );

  static List<AppNotification> _aboutPrescriptions(
    List<Prescription> prescriptions,
  ) => [
    for (final prescription in prescriptions) ...[
      AppNotification(
        id: 'prescription:${prescription.id}',
        type: prescription.recordedByRole?.toLowerCase() == 'pharmacist'
            ? NotificationType.recordedPrescription
            : NotificationType.prescriptionAdded,
        actorName: prescription.doctorName,
        drugNames: [for (final item in prescription.items) item.name],
        targetId: prescription.id,
        createdAt: prescription.createdAt ?? prescription.issuedOn,
      ),
      if (prescription.isCancelled && prescription.cancelledAt != null)
        AppNotification(
          id: 'cancelled:${prescription.id}',
          type: NotificationType.prescriptionCancelled,
          drugNames: [for (final item in prescription.items) item.name],
          targetId: prescription.id,
          createdAt: prescription.cancelledAt!,
        ),
    ],
  ];

  /// A failed list is already counted, so it asks about nothing.
  static Iterable<Prescription> _handedOut(
    Either<Failure, List<Prescription>> prescriptions,
  ) => prescriptions
      .getOrElse(() => const [])
      .where(
        (prescription) =>
            prescription.dispensingStatus ==
                DispensingStatus.partiallyDispensed ||
            prescription.dispensingStatus == DispensingStatus.fullyDispensed,
      )
      .take(maxDispensingReads);

  EventsPart _dispensings(Prescription prescription) async =>
      (await prescriptionsRepo.getDispensings(prescription.id)).map(
        (records) => [
          for (final record in records)
            AppNotification(
              id: 'dispensing:${record.id}',
              type: NotificationType.dispensed,
              actorName: record.pharmacistName,
              drugNames: [for (final line in record.lines) line.drugName],
              targetId: prescription.id,
              createdAt: record.dispensedAt,
            ),
        ],
      );
}
