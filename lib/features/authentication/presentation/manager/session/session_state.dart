part of 'session_cubit.dart';

class SessionState extends Equatable {
  const SessionState(this.user);

  final AppUser? user;

  @override
  List<Object?> get props => [user];
}
