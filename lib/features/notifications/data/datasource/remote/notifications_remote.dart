import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';

/// The notification endpoints of API reference section 14.
class NotificationsRemote {
  const NotificationsRemote({required this.apiClient});

  static const _base = '/api/notifications';

  final ApiClient apiClient;

  /// The newest [count] of the inbox, newest first.
  Future<List<AppNotification>> fetchInbox({int count = 50}) async {
    final page = Json.map(
      await apiClient.get(_base, query: {'pageNumber': 1, 'pageSize': count}),
    );
    return [
      for (final json in Json.list(page['results'])) ?_notification(json),
    ];
  }

  Future<void> markRead(String serverId) =>
      apiClient.put('$_base/${Uri.encodeComponent(serverId)}/read');

  /// Tells the server this device takes pushes on [token]. [previousToken] is
  /// the one it replaces, when Firebase changed it.
  Future<void> registerDevice({
    required String token,
    required String platform,
    String? previousToken,
  }) => apiClient.post(
    '$_base/devices',
    body: {
      'fcmToken': token,
      'platform': platform,
      if (previousToken != null && previousToken != token)
        'previousFcmToken': previousToken,
    },
  );

  Future<void> unregisterDevice(String token) =>
      apiClient.post('$_base/devices/unregister', body: {'fcmToken': token});

  /// The app's own notification for one the server made, or null for a kind
  /// this app does not know.
  static AppNotification? _notification(Map<String, dynamic> json) {
    final type = typeFor(json['type'] as String?);
    if (type == null) return null;
    final entity = json['relatedEntityType'] as String?;
    return AppNotification(
      id: '${AppNotification.serverIdPrefix}${Json.id(json['id'])}',
      type: type,
      createdAt: Json.utc(json['createdAt']),
      // Only a prescription is opened by its ID. The ID of a request is not
      // one the screens can open.
      targetId: entity == 'Prescription'
          ? json['relatedEntityId'] as String? ?? ''
          : '',
      isNew: !(json['isRead'] as bool? ?? false),
      title: type == NotificationType.announcement
          ? json['title'] as String? ?? ''
          : '',
      body: type == NotificationType.announcement
          ? json['body'] as String? ?? ''
          : '',
    );
  }

  /// What the server's `type` means for this app, by the list in
  /// guides/Notifications-and-Push.md.
  static NotificationType? typeFor(String? type) => switch (type) {
    'PrescriptionCreated' => NotificationType.prescriptionAdded,
    'PrescriptionCancelled' => NotificationType.prescriptionCancelled,
    'PrescriptionDispensed' => NotificationType.dispensed,
    'PharmacistAccessRequested' => NotificationType.pharmacistRequest,
    'PharmacistAccessAccepted' => NotificationType.accessGranted,
    'PharmacistAccessRejected' => NotificationType.accessRejected,
    'PharmacistAccessRevoked' => NotificationType.accessRevoked,
    'SystemAnnouncement' => NotificationType.announcement,
    _ => null,
  };
}
