import 'package:equatable/equatable.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';

/// The signed in user's inbox, newest first.
class NotificationFeed extends Equatable {
  const NotificationFeed({this.items = const [], this.isComplete = true});

  final List<AppNotification> items;

  /// False when part of what happened could not be read, so the list may be
  /// missing some of it.
  final bool isComplete;

  bool get hasUnread => items.any((item) => item.isNew);

  NotificationFeed markedRead(Set<String> ids) => _listing([
    for (final item in items)
      ids.contains(item.id) ? item.markedNew(false) : item,
  ]);

  NotificationFeed without(String id) => _listing([
    for (final item in items)
      if (item.id != id) item,
  ]);

  /// With [notification] back in its place.
  NotificationFeed including(AppNotification notification) => _listing(
    [...without(notification.id).items, notification]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
  );

  NotificationFeed _listing(List<AppNotification> items) =>
      NotificationFeed(items: items, isComplete: isComplete);

  @override
  List<Object?> get props => [items, isComplete];
}
