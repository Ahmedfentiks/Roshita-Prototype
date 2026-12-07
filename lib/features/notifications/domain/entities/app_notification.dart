import 'package:equatable/equatable.dart';

/// The groups the inbox can be narrowed to.
enum NotificationCategory {
  access,
  prescriptions,

  /// Shown among all notifications only.
  general,
}

/// What happened.
enum NotificationType {
  /// A pharmacist asks to read the patient's medical profile.
  pharmacistRequest(NotificationCategory.access),

  /// A patient let the pharmacist read their medical profile.
  accessGranted(NotificationCategory.access),

  /// A pharmacist added one of the patient's prescriptions.
  recordedPrescription(NotificationCategory.prescriptions),

  /// A pharmacist handed out medications.
  dispensed(NotificationCategory.prescriptions),

  /// A prescription was cancelled.
  prescriptionCancelled(NotificationCategory.prescriptions),

  /// A prescription was added to the patient's account. The server does not
  /// say whether a doctor or a pharmacist did.
  prescriptionAdded(NotificationCategory.prescriptions),

  /// A patient declined a pharmacist's request to read their profile.
  accessRejected(NotificationCategory.access),

  /// A patient took back a pharmacist's access to their profile.
  accessRevoked(NotificationCategory.access),

  /// An administrator's announcement, in their own words.
  announcement(NotificationCategory.general);

  const NotificationType(this.category);

  final NotificationCategory category;
}

class AppNotification extends Equatable {
  /// What the ID of a notification the server made starts with, so that it
  /// cannot be taken for one the app put together.
  static const serverIdPrefix = 'server:';

  const AppNotification({
    required this.id,
    required this.type,
    required this.createdAt,
    this.actorName = '',
    this.drugNames = const [],
    this.targetId = '',
    this.isNew = false,
    this.title = '',
    this.body = '',
  });

  /// Made from the server's own ID of what happened, so that it stays the
  /// same each time the inbox is read.
  final String id;
  final NotificationType type;
  final DateTime createdAt;

  /// Who caused it. Empty when the server does not tell this user.
  final String actorName;

  /// The medications it is about. For an alternative to review, the proposed
  /// one comes first and the one it would replace second.
  final List<String> drugNames;

  /// The ID of what tapping it opens, when it opens one thing.
  final String targetId;

  /// Not read yet.
  final bool isNew;

  /// The words of an announcement. Other kinds are worded by the app.
  final String title;
  final String body;

  AppNotification markedNew(bool isNew) => AppNotification(
    id: id,
    type: type,
    createdAt: createdAt,
    actorName: actorName,
    drugNames: drugNames,
    targetId: targetId,
    isNew: isNew,
    title: title,
    body: body,
  );

  @override
  List<Object?> get props => [
    id,
    type,
    createdAt,
    actorName,
    drugNames,
    targetId,
    isNew,
    title,
    body,
  ];
}
