import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/settings/data/datasource/local/settings_local.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

class SettingsRepoImpl implements SettingsRepo {
  const SettingsRepoImpl({required this.settingsLocal});

  final SettingsLocal settingsLocal;

  @override
  AppPreferences readPreferences() => settingsLocal.read();

  @override
  Future<Either<Failure, Unit>> savePreferences(AppPreferences preferences) =>
      guard(() async {
        await settingsLocal.save(preferences);
        return unit;
      });
}
