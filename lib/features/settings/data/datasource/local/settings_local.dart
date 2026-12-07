import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';

class SettingsLocal {
  const SettingsLocal({required this.keyValueStore});

  static const _themeKey = 'settings.theme';
  static const _languageKey = 'settings.language';

  final KeyValueStore keyValueStore;

  AppPreferences read() {
    const defaults = AppPreferences();
    return AppPreferences(
      theme:
          AppThemeChoice.values.asNameMap()[keyValueStore.read(_themeKey)] ??
          defaults.theme,
      language:
          AppLanguage.values.asNameMap()[keyValueStore.read(_languageKey)] ??
          defaults.language,
    );
  }

  Future<void> save(AppPreferences preferences) async {
    await keyValueStore.write(_themeKey, preferences.theme.name);
    await keyValueStore.write(_languageKey, preferences.language.name);
  }
}
