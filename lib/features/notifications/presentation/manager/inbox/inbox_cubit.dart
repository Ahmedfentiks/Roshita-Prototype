import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:roshita/features/notifications/domain/usecases/update_notifications_use_case.dart';

/// The inbox page: the feed, and what the user does with its notifications. A
/// change shows at once, without asking the server for everything again.
class InboxCubit extends LoadCubit<NotificationFeed> {
  InboxCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required this.updateNotificationsUseCase,
  }) : super(loader: getNotificationsUseCase.call);

  final UpdateNotificationsUseCase updateNotificationsUseCase;

  Future<void> markRead(Iterable<String> ids) {
    final read = ids.toSet();
    _show((feed) => feed.markedRead(read));
    return updateNotificationsUseCase.markRead(read);
  }

  Future<void> remove(AppNotification notification) {
    _show((feed) => feed.without(notification.id));
    return updateNotificationsUseCase.remove(notification.id);
  }

  /// Takes back [remove].
  Future<void> restore(AppNotification notification) {
    _show((feed) => feed.including(notification));
    return updateNotificationsUseCase.restore(notification.id);
  }

  /// Does nothing when no feed is on screen, or the page has been left.
  void _show(NotificationFeed Function(NotificationFeed feed) change) {
    final current = state;
    if (!isClosed && current is LoadSuccess<NotificationFeed>) {
      emit(LoadSuccess(change(current.data)));
    }
  }
}
