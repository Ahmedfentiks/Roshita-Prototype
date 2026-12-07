part of 'app_status_cubit.dart';

class AppStatusState extends Equatable {
  const AppStatusState({
    this.status = const AppStatus(),
    this.isChecking = false,
    this.isSigningIn = false,
  });

  final AppStatus status;
  final bool isChecking;

  /// The maintenance notice was put aside to log in.
  final bool isSigningIn;

  AppStatusState copyWith({bool? isChecking, bool? isSigningIn}) =>
      AppStatusState(
        status: status,
        isChecking: isChecking ?? this.isChecking,
        isSigningIn: isSigningIn ?? this.isSigningIn,
      );

  @override
  List<Object?> get props => [status, isChecking, isSigningIn];
}
