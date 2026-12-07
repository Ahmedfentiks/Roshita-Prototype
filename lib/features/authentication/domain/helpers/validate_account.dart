import 'package:roshita/core/utils/validators.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';

/// The rules every new account follows. The server asks for a name of two
/// characters or more.
AuthError? validateAccount(
  String fullName,
  String email,
  String password,
  bool acceptedTerms,
) {
  if (fullName.trim().length < 2) return AuthError.emptyName;
  if (!Validators.isValidEmail(email)) return AuthError.invalidEmail;
  if (!Validators.isStrongPassword(password)) return AuthError.weakPassword;
  if (!acceptedTerms) return AuthError.termsNotAccepted;
  return null;
}
