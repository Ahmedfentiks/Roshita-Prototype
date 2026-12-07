import 'package:equatable/equatable.dart';

enum AppThemeChoice { light, dark }

/// The languages of the app. Each name is its ISO language code.
enum AppLanguage { en, ar }

class AppPreferences extends Equatable {
  const AppPreferences({
    this.theme = AppThemeChoice.light,
    this.language = AppLanguage.en,
  });

  final AppThemeChoice theme;
  final AppLanguage language;

  AppPreferences copyWith({AppThemeChoice? theme, AppLanguage? language}) =>
      AppPreferences(
        theme: theme ?? this.theme,
        language: language ?? this.language,
      );

  @override
  List<Object?> get props => [theme, language];
}
