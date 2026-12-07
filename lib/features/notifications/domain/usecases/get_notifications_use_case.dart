import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/domain/repos/notifications_repo/notifications_repo.dart';
import 'package:roshita/features/authentication/domain/helpers/account_key.dart';
import 'package:roshita/features/notifications/domain/usecases/notification_source.dart';

/// The signed in user's inbox. The API has no notifications of its own, so it
/// is put together from what the server lists for that kind of account.
class GetNotificationsUseCase {
  const GetNotificationsUseCase({
    required this.authRepo,
    required this.notificationsRepo,
    required this.patientEvents,
    required this.pharmacistEvents,
  });

  static const maxItems = 50;

  final AuthRepo authRepo;
  final NotificationsRepo notificationsRepo;
  final NotificationSource patientEvents;
  final NotificationSource pharmacistEvents;

  /// Reading the inbox marks nothing as read: see
  /// [UpdateNotificationsUseCase].
  Future<Either<Failure, NotificationFeed>> call() async {
    final user = authRepo.currentUser;
    // An administrator has no inbox.
    if (user == null || user.isAdmin) return right(const NotificationFeed());
    final source = user.isPharmacist
        ? pharmacistEvents
        : patientEvents;
    final (:items, :failure) = await source.read();
    // With a part missing, an empty list would claim that nothing happened.
    if (failure != null && items.isEmpty) return left(failure);

    // Asked after the server answered, to include what was done meanwhile.
    final account = user.deviceKey;
    final read = notificationsRepo.readIds(account);
    final removed = notificationsRepo.removedIds(account);
    final newestFirst =
        items.where((item) => !removed.contains(item.id)).toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return right(
      NotificationFeed(
        items: [
          for (final item in newestFirst.take(maxItems))
            item.markedNew(!read.contains(item.id)),
        ],
        isComplete: failure == null,
      ),
    );
  }
}
