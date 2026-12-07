import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/notifications/domain/repos/notifications_repo/notifications_repo.dart';
import 'package:roshita/features/authentication/domain/helpers/account_key.dart';

/// What the signed in user does with their notifications. Removing changes only
/// what this device remembers. Reading is also told to the server, for the
/// notifications it keeps.
class UpdateNotificationsUseCase {
  const UpdateNotificationsUseCase({
    required this.authRepo,
    required this.notificationsRepo,
    required this.inboxRepo,
  });

  final AuthRepo authRepo;
  final NotificationsRepo notificationsRepo;
  final InboxRepo inboxRepo;

  Future<void> markRead(Iterable<String> ids) async {
    await _forAccount((account) => notificationsRepo.markRead(account, ids));
    // The device has them as read whatever the server answers.
    for (final id in ids) {
      if (id.startsWith(AppNotification.serverIdPrefix)) {
        await inboxRepo.markRead(id);
      }
    }
  }

  Future<void> remove(String id) =>
      _forAccount((account) => notificationsRepo.remove(account, id));

  /// Takes back [remove].
  Future<void> restore(String id) =>
      _forAccount((account) => notificationsRepo.restore(account, id));

  Future<void> _forAccount(Future<void> Function(String account) change) async {
    final user = authRepo.currentUser;
    if (user != null) await change(user.deviceKey);
  }
}
