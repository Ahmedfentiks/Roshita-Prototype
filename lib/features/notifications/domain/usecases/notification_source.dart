import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';

/// What one request reported.
typedef EventsPart = Future<Either<Failure, List<AppNotification>>>;

/// What all of them reported together.
typedef EventsRead = ({List<AppNotification> items, Failure? failure});

/// The news of one kind of account, read from what the API lets it see.
abstract class NotificationSource {
  Future<EventsRead> read();
}

/// Waits for every part. One that fails leaves out only its own news, and
/// the failure is kept so that the gap is not hidden.
Future<EventsRead> gatherEvents(List<EventsPart> parts) async {
  final items = <AppNotification>[];
  Failure? failure;
  for (final result in await Future.wait(parts)) {
    result.fold((error) => failure ??= error, items.addAll);
  }
  return (items: items, failure: failure);
}
