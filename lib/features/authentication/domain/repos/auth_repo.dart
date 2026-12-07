import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

abstract class AuthRepo {
  /// The signed in user, if any.
  AppUser? get currentUser;

  /// Fires whenever the signed in user changes, including when the server
  /// ends the session.
  Stream<AppUser?> get userChanges;

  /// Signs the remembered user back in when the app starts, if their token is
  /// still valid.
  Future<void> restoreSession();

  /// Reads the account again from the server.
  Future<Either<Failure, AppUser>> refreshUser();

  Future<Either<Failure, AppUser>> login({
    required String email,
    required String password,
    required bool rememberMe,
  });

  /// Signs in with the person's Google account, which must be linked to an
  /// account. Fails with `googleCancelled` when they close the picker.
  Future<Either<Failure, AppUser>> loginWithGoogle({required bool rememberMe});

  /// Makes an account from a Google account. A patient whose address Google
  /// vouches for is signed in, and the result says so.
  Future<Either<Failure, GoogleRegistration>> registerWithGoogle({
    required UserRole role,
    required bool rememberMe,
  });

  /// The second step for a pharmacist or doctor registered with Google: the
  /// professional details an administrator checks.
  Future<Either<Failure, GoogleRegistration>> completeGoogleRegistration({
    required UserRole role,
    required LicenceApplication application,
  });

  /// Links a Google account to the signed in account, so that either signs in.
  Future<Either<Failure, GoogleLinkResult>> linkGoogle();

  /// Creates a patient account. It is used after its email is verified.
  Future<Either<Failure, Registration>> register({
    required String fullName,
    required String email,
    required String password,
  });

  /// Creates a pharmacist or doctor account, which also waits for an
  /// administrator.
  Future<Either<Failure, Registration>> registerProfessional({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
  });

  /// Sends a new verification link. The server answers the same whether or
  /// not the account exists.
  Future<Either<Failure, Unit>> resendVerificationEmail(String email);

  /// Sends a link for setting a new password, to verified accounts only.
  Future<Either<Failure, Unit>> requestPasswordReset(String email);

  /// Remembers the profile a patient has just created.
  void setPatientProfileId(String profileId);

  Future<Either<Failure, AppUser>> updateName(String fullName);

  /// Ends every session, this one included.
  Future<Either<Failure, Unit>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Sends a confirmation link to [newEmail]. Nothing changes until it is
  /// opened.
  Future<Either<Failure, Unit>> changeEmail({
    required String newEmail,
    required String currentPassword,
  });

  /// Ends this session, here and on the server.
  Future<Either<Failure, Unit>> logout();

  /// Ends every session of the account, on every device, this one included.
  Future<Either<Failure, Unit>> logoutAll();

  /// The places the account is signed in, the latest first.
  Future<Either<Failure, List<AccountSession>>> getSessions();

  /// Deletes the account on the server, then signs out here. The password
  /// proves it is them, or else a fresh Google sign in does ([useGoogle], for
  /// an account made with Google, which has no password). [onDeleted] runs
  /// once the server has deleted it, while the account is still the current
  /// one, to remove what the device keeps for it.
  Future<Either<Failure, Unit>> deleteAccount({
    String? currentPassword,
    bool useGoogle = false,
    Future<void> Function()? onDeleted,
  });

  /// Ends one session, such as that of a lost phone. Ending the current one is
  /// [logout].
  Future<Either<Failure, Unit>> endSession(String sessionId);
}
