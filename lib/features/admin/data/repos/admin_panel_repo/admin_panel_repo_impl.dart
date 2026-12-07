import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/admin/data/datasource/remote/admin_panel_remote.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';

class AdminPanelRepoImpl implements AdminPanelRepo {
  const AdminPanelRepoImpl({required this.adminPanelRemote});

  final AdminPanelRemote adminPanelRemote;

  @override
  Future<Either<Failure, AdminDashboard>> getDashboard() =>
      guard(adminPanelRemote.fetchDashboard);

  @override
  Future<Either<Failure, ResultPage<ManagedUser>>> getUsers(
    UserFilter filter,
    int page,
  ) => guard(() => adminPanelRemote.fetchUsers(filter, page));

  @override
  Future<Either<Failure, ManagedUserDetails>> getUser(String id) =>
      guard(() => adminPanelRemote.fetchUser(id));

  @override
  Future<Either<Failure, Unit>> rename(
    String id, {
    required String firstName,
    required String lastName,
  }) => _done(
    () => adminPanelRemote.rename(id, firstName: firstName, lastName: lastName),
  );

  @override
  Future<Either<Failure, Unit>> activate(String id) =>
      _done(() => adminPanelRemote.activate(id));

  @override
  Future<Either<Failure, Unit>> deactivate(String id, {String? reason}) =>
      _done(() => adminPanelRemote.deactivate(id, reason: reason));

  @override
  Future<Either<Failure, Unit>> suspend(
    String id, {
    required DateTime until,
    String? reason,
  }) => _done(() => adminPanelRemote.suspend(id, until: until, reason: reason));

  @override
  Future<Either<Failure, Unit>> changeRole(
    String id, {
    required String role,
    String? reason,
  }) =>
      _done(() => adminPanelRemote.changeRole(id, role: role, reason: reason));

  @override
  Future<Either<Failure, Unit>> deleteUser(String id, {String? reason}) =>
      _done(() => adminPanelRemote.deleteUser(id, reason: reason));

  @override
  Future<Either<Failure, ResultPage<AuditEntry>>> getAuditLog(
    String? action,
    int page,
  ) => guard(() => adminPanelRemote.fetchAuditLog(action, page));

  Future<Either<Failure, Unit>> _done(Future<void> Function() step) =>
      guard(() async {
        await step();
        return unit;
      });
}
