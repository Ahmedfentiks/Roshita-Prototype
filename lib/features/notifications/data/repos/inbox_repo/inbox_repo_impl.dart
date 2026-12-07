import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/notifications/data/datasource/remote/notifications_remote.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';

class InboxRepoImpl implements InboxRepo {
  const InboxRepoImpl({
    required this.notificationsRemote,
    required this.keyValueStore,
    required this.owner,
  });

  final NotificationsRemote notificationsRemote;

  /// Keeps the number of the newest notification announced, for each account.
  final KeyValueStore keyValueStore;
  final String Function() owner;

  String get _key => 'notifications.announced.${owner()}';

  static int _number(String id) =>
      int.tryParse(id.replaceFirst(AppNotification.serverIdPrefix, '')) ?? 0;

  @override
  Future<Either<Failure, List<AppNotification>>> getNotifications() =>
      guard(notificationsRemote.fetchInbox);

  @override
  Future<Either<Failure, Unit>> markRead(String id) => guard(() async {
    await notificationsRemote.markRead(
      id.replaceFirst(AppNotification.serverIdPrefix, ''),
    );
    return unit;
  });

  @override
  Future<Either<Failure, List<AppNotification>>> takeUnannounced() =>
      guard(() async {
        final key = _key;
        final inbox = await notificationsRemote.fetchInbox();
        final last = keyValueStore.read(key) as int?;
        final newest = inbox.fold(
          last ?? 0,
          (most, item) => _number(item.id) > most ? _number(item.id) : most,
        );
        if (newest != last) await keyValueStore.write(key, newest);
        if (last == null) return const <AppNotification>[];
        return [
          for (final item in inbox)
            if (item.isNew && _number(item.id) > last) item,
        ]..sort((a, b) => _number(a.id).compareTo(_number(b.id)));
      });

  @override
  Future<void> markAnnounced(String serverId) async {
    final number = _number(serverId);
    final last = keyValueStore.read(_key) as int?;
    if (last != null && number > last) {
      await keyValueStore.write(_key, number);
    }
  }
}
