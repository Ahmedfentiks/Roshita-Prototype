/// Settings for signing in with Google. Android only.
abstract class GoogleConfig {
  /// The Web OAuth client ID of the Google Cloud project, the same one the
  /// server is set up with (`GoogleAuthentication__WebClientId`). It is not a
  /// secret. Fill it in here, or give it when building:
  /// `--dart-define=GOOGLE_WEB_CLIENT_ID=<id>.apps.googleusercontent.com`.
  ///
  /// It must be the **Web** client, not the Android one: otherwise Google
  /// issues a token for the wrong client and the server refuses it. Without
  /// it the Google buttons stay hidden.
  static const webClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '241398064550-v0vntn5gmn7h36impl5kbhttbhtk2hd8.apps.googleusercontent.com',
  );
}
