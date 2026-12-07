import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/usecases/notification_source.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';

/// What patients have answered the pharmacist. The server lists
/// no requests a pharmacist sent, so only an approved one can be known.
class PharmacistEvents implements NotificationSource {
  const PharmacistEvents({required this.pharmacistRepo});

  final PharmacistRepo pharmacistRepo;

  @override
  Future<EventsRead> read() => gatherEvents([_approvals()]);

  EventsPart _approvals() async =>
      (await pharmacistRepo.getApprovedPatients()).map(
        (patients) => [
          for (final patient in patients)
            AppNotification(
              // Approved again after being removed, it is news again.
              id:
                  'access:${patient.patientId}:'
                  '${patient.approvedAt.millisecondsSinceEpoch}',
              type: NotificationType.accessGranted,
              actorName: patient.fullName,
              targetId: patient.patientId,
              createdAt: patient.approvedAt,
            ),
        ],
      );
}
