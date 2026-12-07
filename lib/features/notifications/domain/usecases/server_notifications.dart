import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/notifications/domain/usecases/notification_source.dart';

/// The notifications the server keeps, which it makes itself when something
/// happens to the user.
class ServerNotifications implements NotificationSource {
  const ServerNotifications({required this.inboxRepo});

  final InboxRepo inboxRepo;

  @override
  Future<EventsRead> read() async {
    final result = await inboxRepo.getNotifications();
    return result.fold<EventsRead>(
      (failure) => (items: [], failure: failure),
      (items) => (items: items, failure: null),
    );
  }
}

/// Reads [primary], and [fallback] only when [primary] cannot be read, such as
/// from a server that keeps no notifications of its own.
class FirstReadableSource implements NotificationSource {
  const FirstReadableSource({required this.primary, required this.fallback});

  final NotificationSource primary;
  final NotificationSource fallback;

  @override
  Future<EventsRead> read() async {
    final first = await primary.read();
    return first.failure == null ? first : fallback.read();
  }
}
