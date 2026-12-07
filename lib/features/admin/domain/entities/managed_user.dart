import 'package:equatable/equatable.dart';

/// Whether an account can be used. A suspension ends by itself; a
/// deactivation only when an administrator activates the account.
enum AccountStatus { active, suspended, deactivated }

/// The roles an administrator can give, by the server's names.
const accountRoles = ['Patient', 'Pharmacist', 'Admin', 'Researcher'];

/// One account in the administrator's list.
class ManagedUser extends Equatable {
  const ManagedUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.emailConfirmed,
    required this.roles,
    required this.status,
    this.suspendedUntil,
  });

  final String id;
  final String fullName;
  final String email;
  final bool emailConfirmed;

  /// By the server's names, such as `Doctor`.
  final List<String> roles;
  final AccountStatus status;
  final DateTime? suspendedUntil;

  /// The one role an account has, as the server names it.
  String get role => roles.isEmpty ? '' : roles.first;

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    emailConfirmed,
    roles,
    status,
    suspendedUntil,
  ];
}

/// A doctor's or pharmacist's licence, as the server summarises it.
class ProfessionalSummary extends Equatable {
  const ProfessionalSummary({
    required this.licenceNumber,
    required this.verificationStatus,
  });

  final String licenceNumber;

  /// The server's word, such as `Approved`.
  final String verificationStatus;

  @override
  List<Object?> get props => [licenceNumber, verificationStatus];
}

/// An account with what the administrator may see of it. Never a password,
/// token or medical record.
class ManagedUserDetails extends ManagedUser {
  const ManagedUserDetails({
    required super.id,
    required super.fullName,
    required super.email,
    required super.emailConfirmed,
    required super.roles,
    required super.status,
    super.suspendedUntil,
    required this.firstName,
    required this.lastName,
    required this.hasPassword,
    required this.hasGoogleLogin,
    required this.hasPatientProfile,
    this.professional,
  });

  final String firstName;
  final String lastName;
  final bool hasPassword;
  final bool hasGoogleLogin;
  final bool hasPatientProfile;
  final ProfessionalSummary? professional;

  @override
  List<Object?> get props => [
    ...super.props,
    firstName,
    lastName,
    hasPassword,
    hasGoogleLogin,
    hasPatientProfile,
    professional,
  ];
}

/// What the list of accounts is narrowed to.
class UserFilter extends Equatable {
  const UserFilter({this.search = '', this.role, this.status});

  final String search;
  final String? role;
  final AccountStatus? status;

  UserFilter copyWith({
    String? search,
    String? Function()? role,
    AccountStatus? Function()? status,
  }) => UserFilter(
    search: search ?? this.search,
    role: role == null ? this.role : role(),
    status: status == null ? this.status : status(),
  );

  @override
  List<Object?> get props => [search, role, status];
}
