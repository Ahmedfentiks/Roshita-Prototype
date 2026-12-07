import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';

/// The notifications the server keeps for the signed in user.
abstract class InboxRepo {
  /// The latest, newest first, with what the server knows to be read.
  Future<Either<Failure, List<AppNotification>>> getNotifications();

  /// Tells the server a notification was read. [id] is the app's ID for it.
  Future<Either<Failure, Unit>> markRead(String id);

  /// The unread notifications that have arrived since the last time this was
  /// asked, oldest first, which are then counted as announced. Nothing the
  /// first time for an account: there is no telling what it has already seen.
  Future<Either<Failure, List<AppNotification>>> takeUnannounced();

  /// Counts the server's notification [serverId] as announced, for one that
  /// came as a push.
  Future<void> markAnnounced(String serverId);
}
