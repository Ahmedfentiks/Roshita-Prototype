import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';
import 'package:roshita/features/app_status/domain/repos/app_status_repo/app_status_repo.dart';
part 'app_status_state.dart';

class AppStatusCubit extends Cubit<AppStatusState> {
  AppStatusCubit({required this.appStatusRepo})
    : super(const AppStatusState()) {
    _closures = appStatusRepo.closures.listen(_closed);
  }

  final AppStatusRepo appStatusRepo;
  late final StreamSubscription<AppStatus> _closures;

  /// Asks the server. When it cannot be reached, what is known stays: being
  /// offline neither closes the app nor opens it again.
  Future<void> check() async {
    emit(state.copyWith(isChecking: true));
    final result = await appStatusRepo.getStatus();
    if (isClosed) return;
    emit(
      result.fold(
        (_) => state.copyWith(isChecking: false),
        (status) => AppStatusState(status: status),
      ),
    );
  }

  /// Lets an administrator reach the log in during maintenance. A refused
  /// request closes the app again.
  void allowSignIn() => emit(state.copyWith(isSigningIn: true));

  Future<void> _closed(AppStatus status) async {
    if (isClosed) return;
    // Already said: asking again for every refused request would not help.
    final known = state.status;
    if (!state.isSigningIn &&
        known.isUnderMaintenance == status.isUnderMaintenance &&
        known.updateRequired == status.updateRequired) {
      return;
    }
    emit(AppStatusState(status: status));
    // The refusal does not say where the newer app is.
    await check();
  }

  @override
  Future<void> close() {
    _closures.cancel();
    return super.close();
  }
}
