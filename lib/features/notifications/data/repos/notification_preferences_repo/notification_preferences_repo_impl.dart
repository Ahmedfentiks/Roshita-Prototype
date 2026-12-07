import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/notifications/data/datasource/local/notification_preferences_local.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';

class NotificationPreferencesRepoImpl implements NotificationPreferencesRepo {
  const NotificationPreferencesRepoImpl({
    required this.notificationPreferencesLocal,
  });

  final NotificationPreferencesLocal notificationPreferencesLocal;

  @override
  NotificationPreferences read() => notificationPreferencesLocal.read();

  @override
  Future<Either<Failure, Unit>> save(NotificationPreferences preferences) =>
      guard(() async {
        await notificationPreferencesLocal.save(preferences);
        return unit;
      });
}
