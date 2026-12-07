/// Where the Roshita API lives and how long the app waits for it.
abstract class ApiConfig {
  /// Can be replaced at build time with
  /// `--dart-define=API_BASE_URL=https://...`.
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue:
        'https://roshitaapi-c7d5fufhfvcwgsgt.spaincentral-01.azurewebsites.net',
  );

  /// Sent as `X-App-Version` so that the server can ask an old app to update.
  /// Keep it the same as `version` in pubspec.yaml (a test checks).
  static const appVersion = '1.0.0+1';

  static const connectTimeout = Duration(seconds: 15);

  /// How long any request may wait for the server's answer.
  static const receiveTimeout = Duration(seconds: 60);

  /// The drug database is large, and the server can take longer to search it.
  static const drugReceiveTimeout = receiveTimeout;

  /// The server itself waits up to 60 seconds for the AI provider.
  static const chatReceiveTimeout = receiveTimeout;

  /// The largest page the API returns.
  static const maxPageSize = 100;
}
