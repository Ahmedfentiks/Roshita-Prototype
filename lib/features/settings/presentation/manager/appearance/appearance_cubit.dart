import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';

class AppearanceCubit extends Cubit<AppPreferences> {
  AppearanceCubit({required this.settingsRepo})
    : super(settingsRepo.readPreferences());

  final SettingsRepo settingsRepo;

  Future<void> selectTheme(AppThemeChoice theme) =>
      _apply(state.copyWith(theme: theme));

  Future<void> selectLanguage(AppLanguage language) =>
      _apply(state.copyWith(language: language));

  Future<void> _apply(AppPreferences preferences) async {
    emit(preferences);
    await settingsRepo.savePreferences(preferences);
  }
}
