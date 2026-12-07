import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';

/// The administrator's dashboard, accounts and audit log.
abstract class AdminPanelRepo {
  Future<Either<Failure, AdminDashboard>> getDashboard();

  Future<Either<Failure, ResultPage<ManagedUser>>> getUsers(
    UserFilter filter,
    int page,
  );

  Future<Either<Failure, ManagedUserDetails>> getUser(String id);

  Future<Either<Failure, Unit>> rename(
    String id, {
    required String firstName,
    required String lastName,
  });

  Future<Either<Failure, Unit>> activate(String id);

  Future<Either<Failure, Unit>> deactivate(String id, {String? reason});

  Future<Either<Failure, Unit>> suspend(
    String id, {
    required DateTime until,
    String? reason,
  });

  Future<Either<Failure, Unit>> changeRole(
    String id, {
    required String role,
    String? reason,
  });

  Future<Either<Failure, Unit>> deleteUser(String id, {String? reason});

  /// The newest first, optionally of one [action] only.
  Future<Either<Failure, ResultPage<AuditEntry>>> getAuditLog(
    String? action,
    int page,
  );
}
