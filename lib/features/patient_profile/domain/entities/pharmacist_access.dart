import 'package:equatable/equatable.dart';

/// A pharmacist asking to read the patient's medical profile.
class PharmacistRequest extends Equatable {
  const PharmacistRequest({
    required this.requestId,
    required this.pharmacistName,
    required this.requestedAt,
  });

  final String requestId;
  final String pharmacistName;
  final DateTime requestedAt;

  @override
  List<Object?> get props => [requestId, pharmacistName, requestedAt];
}

/// A pharmacist who may read the patient's medical profile.
class AuthorizedPharmacist extends Equatable {
  const AuthorizedPharmacist({
    required this.pharmacistId,
    required this.pharmacistName,
    required this.approvedAt,
  });

  final String pharmacistId;
  final String pharmacistName;
  final DateTime approvedAt;

  @override
  List<Object?> get props => [pharmacistId, pharmacistName, approvedAt];
}

/// Who is asking, and who has access.
class PharmacistAccessList extends Equatable {
  const PharmacistAccessList({
    this.requests = const [],
    this.authorized = const [],
  });

  final List<PharmacistRequest> requests;
  final List<AuthorizedPharmacist> authorized;

  @override
  List<Object?> get props => [requests, authorized];
}
