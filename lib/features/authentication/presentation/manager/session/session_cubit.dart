import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/delete_account_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
part 'session_state.dart';

/// App-wide view of who is signed in. It follows the repository, so a session
/// the server ended shows up here too.
class SessionCubit extends Cubit<SessionState> {
  SessionCubit({
    required this.authRepo,
    required this.deleteAccountUseCase,
    required this.syncRemindersUseCase,
    required this.pushRegistrar,
  }) : super(SessionState(authRepo.currentUser)) {
    _changes = authRepo.userChanges.listen(_onUserChanged);
    unawaited(_syncFor(authRepo.currentUser));
  }

  final AuthRepo authRepo;
  final DeleteAccountUseCase deleteAccountUseCase;
  final SyncRemindersUseCase syncRemindersUseCase;
  final PushRegistrar pushRegistrar;
  late final StreamSubscription<AppUser?> _changes;

  void _onUserChanged(AppUser? user) {
    final signedInChanged =
        (user == null) != (state.user == null) || user?.id != state.user?.id;
    if (isClosed) return;
    emit(SessionState(user));
    if (signedInChanged) unawaited(_syncFor(user));
  }

  /// Reminders belong to patients, and only while they are signed in. Every
  /// account takes pushes on this device while it is signed in.
  Future<void> _syncFor(AppUser? user) async {
    if (user != null && !user.isAdmin) unawaited(pushRegistrar.register());
    await syncRemindersUseCase(
      signedIn: user != null && !user.isProfessional && !user.isAdmin,
    );
  }

  /// Re-reads the user after the repository changed it.
  void refresh() => emit(SessionState(authRepo.currentUser));

  /// Reads the account from the server again, quietly.
  Future<void> refreshFromServer() async {
    if (authRepo.currentUser == null) return;
    await authRepo.refreshUser();
  }

  Future<void> logout() async {
    // While the token still works: pushes to this device stop first.
    await pushRegistrar.unregister();
    await authRepo.logout();
    refresh();
  }

  /// Deletes the account for good. Null when it worked, else why not.
  Future<Failure?> deleteAccount({
    String? currentPassword,
    bool useGoogle = false,
  }) async {
    final result = await deleteAccountUseCase(
      currentPassword: currentPassword,
      useGoogle: useGoogle,
    );
    refresh();
    return result.fold((failure) => failure, (_) => null);
  }

  @override
  Future<void> close() async {
    await _changes.cancel();
    return super.close();
  }
}
