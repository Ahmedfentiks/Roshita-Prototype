import 'package:roshita/features/authentication/domain/repos/google_token_source/google_token_source.dart';

/// A Google account picker that answers as the test says.
class FakeGoogleTokenSource implements GoogleTokenSource {
  @override
  var isAvailable = true;

  /// The ID token the next pick gives. Null acts as closing the picker.
  String? token = 'google-id-token';

  /// The ID tokens given, so that a test can see each was asked for afresh.
  var picks = 0;
  var signedOut = 0;

  @override
  Future<String?> idToken() async {
    picks++;
    return token;
  }

  @override
  Future<void> signOut() async => signedOut++;
}
