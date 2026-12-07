import 'dart:math' as math;

import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/authentication/domain/entities/licence_checks.dart';
import 'package:roshita/features/authentication/domain/entities/professional_profile.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';

/// The administrator endpoints of the Roshita API: licence reviews and the
/// erasure requests for walk-in patients.
class AdminRemote {
  const AdminRemote({required this.apiClient});

  final ApiClient apiClient;

  /// The app's ID of an applicant says what kind of account it is.
  static String applicantId(UserRole role, Object? serverId) =>
      'pharmacist-$serverId';

  /// Null for anything but the app's own IDs, so that nothing else reaches a
  /// request address.
  static ({UserRole role, String path, String id})? _split(String applicantId) {
    final match = RegExp(r'^pharmacist-(\d+)$').firstMatch(applicantId);
    if (match == null) return null;
    return (
      role: UserRole.pharmacist,
      path: '/api/admin/pharmacists',
      id: match.group(1)!,
    );
  }

  static ({UserRole role, String path, String id}) _target(
    String applicantId,
  ) =>
      _split(applicantId) ??
      (throw const ApiException(ApiErrorKind.notFound, statusCode: 404));

  Future<LicenceApplicant> fetchApplicant(String applicantId) async {
    final target = _target(applicantId);
    final json = Json.map(await apiClient.get('${target.path}/${target.id}'));
    return _applicant(
      // The number that was asked for names the account.
      {...json, 'id': target.id},
      target.role,
      status: _status(json),
    );
  }

  /// Null for a status the app does not know: nothing may be decided, or
  /// shown as verified, on a guess.
  static LicenceStatus? _status(Map<String, dynamic> json) {
    final value = '${json['verificationStatus']}'.toLowerCase();
    if (value == 'approved' || value == 'verified') {
      return LicenceStatus.approved;
    }
    if (value == 'rejected') return LicenceStatus.rejected;
    if (value.startsWith('pending')) return LicenceStatus.underReview;
    return null;
  }

  /// How many numbers are asked for at once.
  static const _batch = 5;

  /// This many empty numbers in a row end the search.
  static const _maxMisses = 10;
  static const _maxNumber = 300;

  /// The server lists only waiting applications. For the rest, each account is
  /// asked for by its number, from 1 upwards. An account after a longer run of
  /// unused numbers, or beyond [_maxNumber], is found only while it waits. A
  /// list endpoint on the server would replace all of this.
  Future<List<LicenceApplicant>> fetchAll() async {
    final pending = await fetchPending();
    int lastWaiting(UserRole role) => pending
        .where((applicant) => applicant.role == role)
        .map((applicant) => int.tryParse(_target(applicant.id).id) ?? 0)
        .fold(0, math.max);

    final found = await Future.wait([
      for (final role in [UserRole.pharmacist])
        _search(role, lastWaiting(role)),
    ]);
    final all = {
      for (final applicants in found)
        for (final applicant in applicants) applicant.id: applicant,
    };
    for (final applicant in pending) {
      all.putIfAbsent(applicant.id, () => applicant);
    }
    return all.values.toList();
  }

  Future<List<LicenceApplicant>> _search(UserRole role, int lastWaiting) async {
    final found = <LicenceApplicant>[];
    var misses = 0;
    for (var first = 1; first <= _maxNumber; first += _batch) {
      final answers = await Future.wait([
        for (var number = first; number < first + _batch; number++)
          _find(applicantId(role, number)),
      ]);
      for (final (index, applicant) in answers.indexed) {
        if (applicant != null) {
          found.add(applicant);
          misses = 0;
        } else if (first + index > lastWaiting) {
          misses++;
        }
      }
      if (misses >= _maxMisses) break;
    }
    return found;
  }

  /// Null where the number holds nobody. Any other failure fails the list,
  /// which must not pass for complete.
  Future<LicenceApplicant?> _find(String id) async {
    try {
      return await fetchApplicant(id);
    } on ApiException catch (error) {
      if (error.kind == ApiErrorKind.notFound) return null;
      rethrow;
    }
  }

  Future<List<ErasureRequest>> fetchErasureRequests() async => [
    for (final json in Json.list(
      await apiClient.get('/api/admin/walk-ins/erasure-requests'),
    ))
      ErasureRequest(
        prescriptionId: Json.id(json['prescriptionId']),
        eraseAfter: Json.utc(json['eraseAfter']),
        requestedAt: Json.utcOrNull(json['erasureRequestedAt']),
        reason: _erasureReason(json['erasureReason']),
        erasedAt: Json.utcOrNull(json['erasedAt']),
        history: [
          for (final event in Json.list(json['auditTrail']))
            ErasureEvent(
              action: event['action'] as String? ?? '',
              occurredAt: Json.utc(event['occurredAt']),
              userName: event['userName'] as String?,
              notes: event['notes'] as String?,
            ),
        ],
      ),
  ];

  static const _erasureReasons = {
    ErasureReason.patientRequest: 'PatientRequest',
    ErasureReason.guardianRequest: 'GuardianRequest',
    ErasureReason.consentWithdrawn: 'ConsentWithdrawn',
  };

  static ErasureReason? _erasureReason(Object? value) {
    for (final MapEntry(:key, value: name) in _erasureReasons.entries) {
      if (name == value) return key;
    }
    return null;
  }

  Future<void> erase(String prescriptionId, ErasureReason reason) =>
      apiClient.post(
        '/api/admin/walk-ins/${Uri.encodeComponent(prescriptionId)}/erase',
        body: {'reason': _erasureReasons[reason]},
      );

  Future<List<LicenceApplicant>> fetchPending() async {
    final pharmacists = Json.list(
      await apiClient.get('/api/admin/pharmacists/pending'),
    );
    return [
      for (final json in pharmacists) _applicant(json, UserRole.pharmacist),
    ];
  }

  Future<void> approve(String applicantId) {
    final target = _target(applicantId);
    return apiClient.put('${target.path}/${target.id}/approve');
  }

  Future<void> reject(String applicantId, String reason) {
    final target = _target(applicantId);
    return apiClient.put(
      '${target.path}/${target.id}/reject',
      body: {'reason': reason},
    );
  }

  static LicenceApplicant _applicant(
    Map<String, dynamic> json,
    UserRole role, {
    LicenceStatus? status = LicenceStatus.underReview,
  }) {
    return LicenceApplicant(
      id: applicantId(role, json['id']),
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: role,
      bio: (json['bio'] as String? ?? '').trim(),
      isStatusKnown: status != null,
      profile: ProfessionalProfile(
        application: LicenceApplication(
          licenceId: json['licenseNumber'] as String? ?? '',
          licenceCardName: '',
        ),
        // With an unknown status this only keeps the account undecidable.
        status: status ?? LicenceStatus.needsNewPhoto,
        submittedAt:
            Json.utcOrNull(json['createdAt'])?.toLocal() ?? DateTime.now(),
        reviewNote: json['rejectionReason'] as String? ?? '',
        reviewedAt: switch (status) {
          LicenceStatus.approved => Json.utcOrNull(json['verifiedAt']),
          LicenceStatus.rejected => Json.utcOrNull(json['updatedAt']),
          _ => null,
        }?.toLocal(),
      ),
      // No card is uploaded and no registry is asked.
      checks: const LicenceChecks(),
    );
  }
}
