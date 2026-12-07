import 'package:roshita/features/notifications/data/datasource/local/notification_marks_local.dart';
import 'package:roshita/features/notifications/domain/repos/notifications_repo/notifications_repo.dart';

class NotificationsRepoImpl implements NotificationsRepo {
  const NotificationsRepoImpl({required this.notificationMarksLocal});

  final NotificationMarksLocal notificationMarksLocal;

  @override
  Set<String> readIds(String accountId) =>
      notificationMarksLocal.ids(NotificationMark.read, accountId);

  @override
  Set<String> removedIds(String accountId) =>
      notificationMarksLocal.ids(NotificationMark.removed, accountId);

  @override
  Future<void> markRead(String accountId, Iterable<String> ids) =>
      notificationMarksLocal.add(NotificationMark.read, accountId, ids);

  @override
  Future<void> remove(String accountId, String id) =>
      notificationMarksLocal.add(NotificationMark.removed, accountId, [id]);

  @override
  Future<void> restore(String accountId, String id) =>
      notificationMarksLocal.delete(NotificationMark.removed, accountId, id);
}
