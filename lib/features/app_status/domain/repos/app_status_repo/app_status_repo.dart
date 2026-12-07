import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';

abstract class AppStatusRepo {
  /// What the server says about serving this version of the app.
  Future<Either<Failure, AppStatus>> getStatus();

  /// Fires when a request is refused for maintenance or an old version. The
  /// status carries what the refusal itself said.
  Stream<AppStatus> get closures;
}
