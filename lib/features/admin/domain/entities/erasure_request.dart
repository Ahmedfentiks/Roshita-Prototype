import 'package:equatable/equatable.dart';

/// Why a walk-in patient's personal details are to be erased.
enum ErasureReason { patientRequest, guardianRequest, consentWithdrawn }

/// One step in the history of a walk-in record.
class ErasureEvent extends Equatable {
  const ErasureEvent({
    required this.action,
    required this.occurredAt,
    this.userName,
    this.notes,
  });

  /// As the server names it.
  final String action;
  final DateTime occurredAt;
  final String? userName;
  final String? notes;

  @override
  List<Object?> get props => [action, occurredAt, userName, notes];
}

/// A request to erase the personal details kept with the prescription of a
/// patient without an account. The server never sends those details here.
class ErasureRequest extends Equatable {
  const ErasureRequest({
    required this.prescriptionId,
    required this.eraseAfter,
    this.requestedAt,
    this.reason,
    this.erasedAt,
    this.history = const [],
  });

  final String prescriptionId;

  /// When the server erases them by itself.
  final DateTime eraseAfter;
  final DateTime? requestedAt;

  /// Null when not given, or not one this app knows.
  final ErasureReason? reason;
  final DateTime? erasedAt;
  final List<ErasureEvent> history;

  bool get isErased => erasedAt != null;

  @override
  List<Object?> get props => [
    prescriptionId,
    eraseAfter,
    requestedAt,
    reason,
    erasedAt,
    history,
  ];
}
