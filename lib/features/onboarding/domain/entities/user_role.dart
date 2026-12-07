enum UserRole {
  patient,
  pharmacist,

  /// Reviews licences. Never offered at sign up: only the service creates one.
  admin;

  /// Whether someone may register this kind of account themselves.
  bool get canSignUp => this != UserRole.admin;
}
