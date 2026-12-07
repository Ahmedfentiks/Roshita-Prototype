import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';

/// Patients looked up and asked while the app has been open. They are kept in
/// memory only, so that no patient's name is written to the pharmacist's
/// device, and each pharmacist sees only their own.
class PatientSessionMemory {
  PatientSessionMemory({required this.authRepo});

  static const maxRecent = 3;

  final AuthRepo authRepo;
  final Map<String, List<FoundPatient>> _recent = {};
  final Map<String, List<SentAccessRequest>> _requests = {};

  String get _owner => authRepo.currentUser?.email ?? '';

  List<FoundPatient> get recent => List.unmodifiable(_recent[_owner] ?? []);

  List<SentAccessRequest> get requests =>
      List.unmodifiable(_requests[_owner] ?? []);

  void remember(FoundPatient patient) {
    final list = _recent.putIfAbsent(_owner, () => [])
      ..removeWhere((known) => known.patientId == patient.patientId)
      ..insert(0, patient);
    if (list.length > maxRecent) list.removeLast();
    updateRequest(patient);
  }

  /// A request already followed takes the newest status of its patient.
  /// Gives back whether the status changed.
  bool updateRequest(FoundPatient patient) {
    var changed = false;
    final requests = _requests[_owner] ?? [];
    for (var i = 0; i < requests.length; i++) {
      if (requests[i].patient.patientId == patient.patientId) {
        changed = changed || requests[i].patient.access != patient.access;
        requests[i] = SentAccessRequest(
          patient: patient,
          requestedAt: requests[i].requestedAt,
        );
      }
    }
    return changed;
  }

  void addRequest(SentAccessRequest request) {
    _requests.putIfAbsent(_owner, () => [])
      ..removeWhere(
        (known) => known.patient.patientId == request.patient.patientId,
      )
      ..insert(0, request);
  }

  SentAccessRequest? requestFor(String patientId) {
    for (final request in requests) {
      if (request.patient.patientId == patientId) return request;
    }
    return null;
  }
}
