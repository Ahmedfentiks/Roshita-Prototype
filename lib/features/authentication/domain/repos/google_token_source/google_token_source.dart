/// The person's Google account on this device. It gives a short-lived ID token
/// that only the server reads, to know who signed in. The token is used at
/// once and never kept.
abstract class GoogleTokenSource {
  /// Whether signing in with Google is set up and possible here.
  bool get isAvailable;

  /// Shows the Google account picker and gives a fresh ID token, or null when
  /// the person closed it.
  Future<String?> idToken();

  /// Forgets the account, so that the next sign in shows the picker again.
  Future<void> signOut();
}
