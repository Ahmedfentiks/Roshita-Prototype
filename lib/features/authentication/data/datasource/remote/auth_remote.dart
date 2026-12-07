import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/features/authentication/data/models/app_user_model.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// Thrown by data sources; the repository turns it into an [AuthFailure].
class AuthException implements Exception {
  const AuthException(this.error, {this.serverMessage});

  final AuthError error;
  final String? serverMessage;
}

/// What a log in gives. [refresh] is null when the server does not issue
/// refresh tokens, and then an expired token means logging in again.
typedef LoginResult = ({
  AuthToken token,
  RefreshGrant? refresh,
  AppUserModel user,
});

/// What registering with Google answered: how far it got, and the log in it
/// gave when a patient was signed in at once.
typedef GoogleRegistrationReply = ({
  GoogleRegistrationStatus status,
  String email,
  bool verificationEmailSent,
  String message,
  LoginResult? login,
});

abstract class AuthRemote {
  Future<LoginResult> login({required String email, required String password});

  /// Signs in with a Google ID token, for an account Google is linked to.
  Future<LoginResult> googleLogin(String idToken);

  /// Makes an account from a Google ID token. A patient whose address Google
  /// vouches for is signed in; anyone else is not, yet.
  Future<GoogleRegistrationReply> googleRegister({
    required String idToken,
    required UserRole role,
  });

  /// Gives a pharmacist or doctor registered with Google their professional
  /// details, which an administrator then checks.
  Future<GoogleRegistrationReply> completeGoogleRegistration({
    required String idToken,
    required UserRole role,
    required LicenceApplication application,
  });

  /// Links a Google account to the signed in account.
  Future<GoogleLinkResult> linkGoogle(String idToken);

  /// Ends the session of [refreshToken] on the server, and stops pushes to
  /// [pushToken]. The server answers the same whatever the tokens are.
  Future<void> logout({required String refreshToken, String? pushToken});

  /// Ends every session of the account, this one included.
  Future<void> logoutAll();

  Future<List<AccountSession>> fetchSessions();

  Future<void> endSession(String sessionId);

  /// Deletes the signed in account for good. Either [currentPassword], or for
  /// an account without a password, a fresh [googleIdToken], proves it is them.
  Future<void> deleteAccount({String? currentPassword, String? googleIdToken});

  Future<Registration> registerPatient({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Registration> registerProfessional({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
  });

  Future<void> resendVerificationEmail(String email);

  Future<void> requestPasswordReset(String email);

  /// The signed in patient's profile ID, or empty before they make one.
  Future<String> fetchPatientProfileId();

  /// The signed in user's name and email as the server has them now.
  Future<({String fullName, String email})> fetchAccount();

  Future<({String fullName, String email})> updateName({
    required String firstName,
    required String lastName,
  });

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> changeEmail({
    required String newEmail,
    required String currentPassword,
  });
}
