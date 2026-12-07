import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/features/authentication/data/datasource/remote/auth_remote.dart';
import 'package:roshita/features/authentication/data/models/app_user_model.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/authentication/domain/entities/google_registration.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/authentication/domain/entities/registration.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// The authentication and account endpoints of the Roshita API.
class ApiAuthRemote implements AuthRemote {
  const ApiAuthRemote({required this.apiClient});

  final ApiClient apiClient;

  /// The server's exact words when the email has not been verified.
  static const emailNotVerifiedMessage =
      'Your email address has not been verified. Please check your inbox for '
      'the verification link or request a new one.';

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final json = Json.map(
        await apiClient.post(
          '/api/Auth/login',
          auth: false,
          body: {
            'email': email,
            'password': password,
            'deviceName': deviceName(),
          },
        ),
      );
      return authResult(json);
    } on ApiException catch (error) {
      throw _loginError(error);
    }
  }

  /// What this device is called in the list of sessions.
  static String deviceName() => 'Roshita (${defaultTargetPlatform.name})';

  /// Reads the answer of a log in, or of a refresh.
  static LoginResult authResult(Map<String, dynamic> json) {
    final roles = (json['roles'] as List?) ?? const [];
    if (roles.any((role) => '$role'.toLowerCase() == 'doctor')) {
      throw const AuthException(AuthError.unsupportedAccount);
    }
    return (
    token: AuthToken(json['token'] as String, Json.utc(json['expiresAt'])),
    // An older server gives no refresh token.
    refresh: json['refreshToken'] is String
        ? RefreshGrant(
            token: json['refreshToken'] as String,
            expiresAt: Json.utc(json['refreshTokenExpiresAt']),
            sessionId: Json.id(json['sessionId']),
          )
        : null,
    user: AppUserModel.fromApi(json),
  );
  }

  @override
  Future<void> logout({required String refreshToken, String? pushToken}) =>
      apiClient.post(
        '/api/Auth/logout',
        auth: false,
        body: {'refreshToken': refreshToken, 'fcmToken': ?pushToken},
      );

  @override
  Future<void> logoutAll() => apiClient.post('/api/Auth/logout-all');

  @override
  Future<List<AccountSession>> fetchSessions() async => [
    for (final json in Json.list(await apiClient.get('/api/Auth/sessions')))
      AccountSession(
        id: Json.id(json['sessionId']),
        deviceName: json['deviceName'] as String? ?? '',
        signedInAt: Json.utc(json['signedInAt']),
        lastActiveAt: Json.utc(json['lastRefreshedAt'] ?? json['signedInAt']),
        isCurrent: json['isCurrent'] as bool? ?? false,
      ),
  ];

  @override
  Future<void> endSession(String sessionId) =>
      apiClient.delete('/api/Auth/sessions/${Uri.encodeComponent(sessionId)}');

  @override
  Future<void> deleteAccount({
    String? currentPassword,
    String? googleIdToken,
  }) async {
    try {
      await apiClient.delete(
        '/api/Auth/delete-account',
        body: {
          'confirmation': 'DELETE',
          'currentPassword': ?currentPassword,
          'googleIdToken': ?googleIdToken,
        },
      );
    } on ApiException catch (error) {
      throw _byCode(error) ?? error;
    }
  }

  @override
  Future<LoginResult> googleLogin(String idToken) async {
    try {
      return authResult(
        Json.map(
          await apiClient.post(
            '/api/Auth/google/login',
            auth: false,
            body: {'idToken': idToken, 'deviceName': deviceName()},
          ),
        ),
      );
    } on ApiException catch (error) {
      throw _byCode(error) ?? error;
    }
  }

  @override
  Future<GoogleRegistrationReply> googleRegister({
    required String idToken,
    required UserRole role,
  }) async {
    try {
      return _registrationReply(
        Json.map(
          await apiClient.post(
            '/api/Auth/google/register',
            auth: false,
            body: {
              'idToken': idToken,
              'accountType': _accountType(role),
              'deviceName': deviceName(),
            },
          ),
        ),
      );
    } on ApiException catch (error) {
      throw _byCode(error) ?? error;
    }
  }

  @override
  Future<GoogleRegistrationReply> completeGoogleRegistration({
    required String idToken,
    required UserRole role,
    required LicenceApplication application,
  }) async {
    try {
      return _registrationReply(
        Json.map(
          await apiClient.post(
            '/api/Auth/google/complete-registration/${_accountType(role).toLowerCase()}',
            auth: false,
            body: {
              'idToken': idToken,
              'licenseNumber': application.licenceId,
            },
          ),
        ),
      );
    } on ApiException catch (error) {
      throw _byCode(error) ?? error;
    }
  }

  @override
  Future<GoogleLinkResult> linkGoogle(String idToken) async {
    try {
      final json = Json.map(
        await apiClient.post(
          '/api/Auth/google/link',
          body: {'idToken': idToken},
        ),
      );
      return json['status'] == 'AlreadyLinked'
          ? GoogleLinkResult.alreadyLinked
          : GoogleLinkResult.linked;
    } on ApiException catch (error) {
      throw _byCode(error) ?? error;
    }
  }

  static String _accountType(UserRole role) => switch (role) {
    UserRole.patient => 'Patient',
    UserRole.pharmacist => 'Pharmacist',
    UserRole.admin => throw const AuthException(AuthError.roleNotAllowed),
  };

  static GoogleRegistrationReply _registrationReply(
    Map<String, dynamic> json,
  ) => (
    status: switch (json['status']) {
      'Registered' => GoogleRegistrationStatus.registered,
      'EmailVerificationRequired' =>
        GoogleRegistrationStatus.emailVerificationRequired,
      'PendingApproval' => GoogleRegistrationStatus.pendingApproval,
      _ => GoogleRegistrationStatus.registrationIncomplete,
    },
    email: json['email'] as String? ?? '',
    verificationEmailSent: json['verificationEmailSent'] as bool? ?? false,
    message: json['message'] as String? ?? '',
    login: json['auth'] is Map ? authResult(Json.map(json['auth'])) : null,
  );

  /// What the server's `code` means. Its words can change; the code does not.
  static AuthException? _byCode(ApiException error) {
    final reason = switch (error.code) {
      'EMAIL_NOT_VERIFIED' => AuthError.emailNotVerified,
      'PENDING_APPROVAL' => AuthError.awaitingApproval,
      'REGISTRATION_REJECTED' => AuthError.registrationRejected,
      'REGISTRATION_INCOMPLETE' => AuthError.registrationIncomplete,
      'ACCOUNT_LOCKED' => AuthError.accountLocked,
      'REGISTRATION_REQUIRED' => AuthError.googleRegistrationRequired,
      'ACCOUNT_LINKING_REQUIRED' => AuthError.accountLinkingRequired,
      'GOOGLE_EMAIL_NOT_VERIFIED' => AuthError.googleEmailNotVerified,
      'INVALID_GOOGLE_TOKEN' => AuthError.googleTokenInvalid,
      'GOOGLE_SIGN_IN_NOT_CONFIGURED' => AuthError.googleNotConfigured,
      'GOOGLE_UNAVAILABLE' => AuthError.googleUnavailable,
      'GOOGLE_ACCOUNT_ALREADY_REGISTERED' => AuthError.googleAlreadyRegistered,
      'GOOGLE_LINKED_TO_ANOTHER_ACCOUNT' => AuthError.googleLinkedElsewhere,
      'ACCOUNT_ALREADY_HAS_GOOGLE' => AuthError.accountHasOtherGoogle,
      'LICENSE_ALREADY_REGISTERED' => AuthError.licenceAlreadyRegistered,
      'REGISTRATION_ALREADY_COMPLETED' =>
        AuthError.registrationAlreadyCompleted,
      'FULL_NAME_REQUIRED' => AuthError.emptyName,
      'REAUTHENTICATION_FAILED' => AuthError.reauthenticationFailed,
      'ACCOUNT_CANNOT_BE_DELETED' => AuthError.accountCannotBeDeleted,
      'ACCOUNT_DELETION_CONFLICT' => AuthError.deletionConflict,
      _ => null,
    };
    if (reason == null) return null;
    final message = error.message;
    return AuthException(
      reason,
      serverMessage: message.isEmpty ? null : message,
    );
  }

  static Object _loginError(ApiException error) {
    if (_byCode(error) case final known?) return known;
    if (error.kind == ApiErrorKind.unauthorized) {
      return const AuthException(AuthError.incorrectPassword);
    }
    if (error.kind != ApiErrorKind.forbidden) return error;
    final message = error.message;
    final lower = message.toLowerCase();
    final reason =
        message == emailNotVerifiedMessage ||
            lower.contains('not been verified')
        ? AuthError.emailNotVerified
        : lower.contains('rejected')
        ? AuthError.registrationRejected
        : lower.contains('awaiting')
        ? AuthError.awaitingApproval
        : null;
    return reason == null
        ? error
        : AuthException(
            reason,
            serverMessage: message.isEmpty ? null : message,
          );
  }

  @override
  Future<Registration> registerPatient({
    required String fullName,
    required String email,
    required String password,
  }) => _register('/api/Auth/register/patient', {
    'fullName': fullName,
    'email': email,
    'password': password,
    'confirmPassword': password,
  });

  @override
  Future<Registration> registerProfessional({
    required UserRole role,
    required String fullName,
    required String email,
    required String password,
    required LicenceApplication application,
  }) {
    final account = {
      'fullName': fullName,
      'email': email,
      'password': password,
      'confirmPassword': password,
      'licenseNumber': application.licenceId,
    };
    return switch (role) {
      UserRole.pharmacist => _register(
        '/api/Auth/register/pharmacist',
        account,
        needsApproval: true,
      ),
      UserRole.patient ||
      UserRole.admin => throw const AuthException(AuthError.roleNotAllowed),
    };
  }

  Future<Registration> _register(
    String path,
    Map<String, Object?> body, {
    bool needsApproval = false,
  }) async {
    try {
      final json = Json.map(
        await apiClient.post(path, auth: false, body: body),
      );
      return Registration(
        email: json['email'] as String? ?? '${body['email']}',
        verificationEmailSent: json['verificationEmailSent'] as bool? ?? false,
        needsApproval: needsApproval,
      );
    } on ApiException catch (error) {
      final message = error.message.toLowerCase();
      if (error.kind == ApiErrorKind.badRequest) {
        if (message.contains('email already exists')) {
          throw const AuthException(AuthError.emailAlreadyRegistered);
        }
        if (message.contains('license number is already registered')) {
          throw const AuthException(AuthError.licenceAlreadyRegistered);
        }
      }
      rethrow;
    }
  }

  @override
  Future<void> resendVerificationEmail(String email) => apiClient.post(
    '/api/Auth/resend-confirmation',
    auth: false,
    body: {'email': email},
  );

  @override
  Future<void> requestPasswordReset(String email) => apiClient.post(
    '/api/account/forgot-password',
    auth: false,
    body: {'email': email},
  );

  @override
  Future<String> fetchPatientProfileId() async {
    try {
      final json = Json.map(
        await apiClient.get('/api/PatientProfile/GetMyProfile'),
      );
      return Json.id(json['patientId']);
    } on ApiException catch (error) {
      if (error.kind == ApiErrorKind.notFound) return '';
      rethrow;
    }
  }

  @override
  Future<({String fullName, String email})> fetchAccount() async =>
      _account(Json.map(await apiClient.get('/api/account/me')));

  @override
  Future<({String fullName, String email})> updateName({
    required String firstName,
    required String lastName,
  }) async => _account(
    Json.map(
      await apiClient.put(
        '/api/account/me',
        body: {'firstName': firstName, 'lastName': lastName},
      ),
    ),
  );

  static ({String fullName, String email}) _account(
    Map<String, dynamic> json,
  ) => (
    fullName: json['fullName'] as String? ?? '',
    email: json['email'] as String? ?? '',
  );

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await apiClient.post(
        '/api/account/change-password',
        body: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
          'confirmNewPassword': newPassword,
        },
      );
    } on ApiException catch (error) {
      throw _currentPasswordError(error);
    }
  }

  @override
  Future<void> changeEmail({
    required String newEmail,
    required String currentPassword,
  }) async {
    try {
      await apiClient.post(
        '/api/account/change-email',
        body: {'newEmail': newEmail, 'currentPassword': currentPassword},
      );
    } on ApiException catch (error) {
      if (error.kind == ApiErrorKind.conflict) {
        throw const AuthException(AuthError.emailAlreadyRegistered);
      }
      throw _currentPasswordError(error);
    }
  }

  static Object _currentPasswordError(ApiException error) =>
      error.kind == ApiErrorKind.badRequest &&
          error.message.toLowerCase().contains('current password is incorrect')
      ? const AuthException(AuthError.incorrectPassword)
      : error;
}
