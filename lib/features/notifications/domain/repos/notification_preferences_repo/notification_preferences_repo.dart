import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';

abstract class NotificationPreferencesRepo {
  NotificationPreferences read();

  Future<Either<Failure, Unit>> save(NotificationPreferences preferences);
}
