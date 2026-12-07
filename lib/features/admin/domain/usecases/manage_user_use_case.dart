import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';

/// What an administrator may do to an account. The server enforces its own
/// rules, such as protecting the last administrator; these are the checks
/// that save a trip.
class ManageUserUseCase {
  const ManageUserUseCase({required this.adminPanelRepo});

  static const longestSuspension = Duration(days: 365);
  static const deleteWord = 'DELETE';

  final AdminPanelRepo adminPanelRepo;

  Future<Either<Failure, Unit>> rename(String id, String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.first.isEmpty) return _refused(AdminError.nameRequired);
    return adminPanelRepo.rename(
      id,
      firstName: parts.first,
      lastName: parts.skip(1).join(' '),
    );
  }

  Future<Either<Failure, Unit>> activate(String id) =>
      adminPanelRepo.activate(id);

  Future<Either<Failure, Unit>> deactivate(String id, String reason) =>
      adminPanelRepo.deactivate(id, reason: _reason(reason));

  Future<Either<Failure, Unit>> suspend(
    String id, {
    required DateTime until,
    required String reason,
    DateTime? now,
  }) {
    final moment = now ?? DateTime.now();
    if (!until.isAfter(moment) ||
        until.isAfter(moment.add(longestSuspension))) {
      return _refused(AdminError.invalidSuspensionEnd);
    }
    return adminPanelRepo.suspend(id, until: until, reason: _reason(reason));
  }

  Future<Either<Failure, Unit>> changeRole(
    String id,
    String role,
    String reason,
  ) => adminPanelRepo.changeRole(id, role: role, reason: _reason(reason));

  Future<Either<Failure, Unit>> delete(
    String id, {
    required String confirmation,
    required String reason,
  }) {
    if (confirmation.trim() != deleteWord) {
      return _refused(AdminError.deletionNotConfirmed);
    }
    return adminPanelRepo.deleteUser(id, reason: _reason(reason));
  }

  /// A reason is optional: empty is not sent.
  static String? _reason(String text) {
    final reason = text.trim();
    return reason.isEmpty ? null : reason;
  }

  Future<Either<Failure, Unit>> _refused(AdminError error) async =>
      left(AdminFailure(error));
}
