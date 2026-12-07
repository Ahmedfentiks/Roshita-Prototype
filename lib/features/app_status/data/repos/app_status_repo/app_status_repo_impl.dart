import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/features/app_status/data/datasource/remote/app_status_remote.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';
import 'package:roshita/features/app_status/domain/repos/app_status_repo/app_status_repo.dart';

class AppStatusRepoImpl implements AppStatusRepo {
  const AppStatusRepoImpl({
    required this.appStatusRemote,
    required this.apiClient,
  });

  final AppStatusRemote appStatusRemote;
  final ApiClient apiClient;

  @override
  Future<Either<Failure, AppStatus>> getStatus() =>
      guard(appStatusRemote.fetch);

  @override
  Stream<AppStatus> get closures => apiClient.serviceClosed.map(
    (error) => error.kind == ApiErrorKind.updateRequired
        ? const AppStatus(updateRequired: true)
        : AppStatus(
            isUnderMaintenance: true,
            maintenanceMessage: error.message,
          ),
  );
}
