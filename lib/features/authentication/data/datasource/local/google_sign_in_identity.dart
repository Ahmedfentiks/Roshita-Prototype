import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:roshita/core/utils/network/google_config.dart';
import 'package:roshita/features/authentication/data/datasource/remote/auth_remote.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/repos/google_token_source/google_token_source.dart';

/// The Google account picker of Android. The ID token is for the Web client,
/// which the server checks it against.
class GoogleSignInIdentity implements GoogleTokenSource {
  GoogleSignInIdentity({this.webClientId = GoogleConfig.webClientId});

  final String webClientId;
  Future<void>? _ready;

  /// Only Android is set up, and only once the Web client ID is given.
  @override
  bool get isAvailable =>
      webClientId.isNotEmpty &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;

  Future<void> _initialize() =>
      _ready ??= GoogleSignIn.instance.initialize(serverClientId: webClientId);

  @override
  Future<String?> idToken() async {
    await _initialize();
    try {
      final account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled &&
          !_isFailure(error.description)) {
        // Closing the picker is a choice, not an error.
        return null;
      }
      throw AuthException(switch (error.code) {
        // The Web client ID, or the Android client with this app's package and
        // signing key, is not set up in the Google Cloud project.
        GoogleSignInExceptionCode.canceled ||
        GoogleSignInExceptionCode.clientConfigurationError ||
        GoogleSignInExceptionCode.providerConfigurationError =>
          AuthError.googleNotConfigured,
        _ => AuthError.googleUnavailable,
      });
    }
  }

  /// Android reports some failures as "canceled", with the reason in the
  /// description. Choosing an account fails with "[16] Account reauth failed"
  /// when Google does not know this app (package and signing key) in the
  /// Cloud console. A person closing the picker has no such text.
  static bool _isFailure(String? description) {
    final text = description?.toLowerCase() ?? '';
    return text.contains('reauth') || text.contains('failed');
  }

  @override
  Future<void> signOut() async {
    if (!isAvailable) return;
    await _initialize();
    await GoogleSignIn.instance.signOut();
  }
}
