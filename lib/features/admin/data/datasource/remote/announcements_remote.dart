import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';

/// The announcement endpoints of guides/Admin-Settings-and-Notifications.md.
class AnnouncementsRemote {
  const AnnouncementsRemote({required this.apiClient});

  static const pageSize = 20;
  static const _base = '/api/admin/notifications';

  final ApiClient apiClient;

  Future<ResultPage<Announcement>> fetchHistory(int page) async {
    final json = Json.map(
      await apiClient.get(
        '$_base/history',
        query: {'pageNumber': page, 'pageSize': pageSize},
      ),
    );
    final items = [for (final item in Json.list(json['items'])) _read(item)];
    final pages = json['totalPages'] as num?;
    return ResultPage(
      items: items,
      hasMore: pages == null ? items.length >= pageSize : page < pages,
    );
  }

  Future<AnnouncementDelivery> fetchDelivery(String id) async {
    final json = Json.map(
      await apiClient.get('$_base/history/${Uri.encodeComponent(id)}'),
    );
    int count(String key) => (json[key] as num?)?.toInt() ?? 0;
    return AnnouncementDelivery(
      announcement: _read(json),
      read: count('read'),
      sent: count('sent'),
      pending: count('pending'),
      noDevices: count('noDevices'),
      failed: count('failed'),
    );
  }

  Future<Announcement> send({
    required String audience,
    required String title,
    required String body,
    required String key,
    List<String> userIds = const [],
  }) async => _read(
    Json.map(
      await apiClient.post(
        '$_base/broadcast',
        body: {
          'audience': audience,
          'title': title,
          'body': body,
          'idempotencyKey': key,
          // The server refuses a list with any other audience.
          if (audience == selectedAudience) 'userIds': userIds,
        },
      ),
    ),
  );

  static Announcement _read(Map<String, dynamic> json) => Announcement(
    id: Json.id(json['id']),
    audience: json['audience'] as String? ?? '',
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
    sentByName: json['sentByName'] as String? ?? '',
    createdAt: Json.utc(json['createdAtUtc']),
    recipientCount: (json['recipientCount'] as num?)?.toInt() ?? 0,
    skippedCount: (json['skippedCount'] as num?)?.toInt() ?? 0,
    alreadySent: json['alreadySent'] as bool? ?? false,
  );
}
