import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';

abstract class SettingsRepo {
  AppPreferences readPreferences();

  Future<Either<Failure, Unit>> savePreferences(AppPreferences preferences);
}
