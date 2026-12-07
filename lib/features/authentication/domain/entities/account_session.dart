import 'package:equatable/equatable.dart';

/// One place the account is signed in: a log in on a device.
class AccountSession extends Equatable {
  const AccountSession({
    required this.id,
    required this.signedInAt,
    required this.lastActiveAt,
    required this.isCurrent,
    this.deviceName = '',
  });

  final String id;

  /// What the device called itself at log in. Empty when it did not say.
  final String deviceName;
  final DateTime signedInAt;

  /// When it last renewed its token.
  final DateTime lastActiveAt;

  /// Whether this is the session of the device asking.
  final bool isCurrent;

  @override
  List<Object?> get props => [
    id,
    deviceName,
    signedInAt,
    lastActiveAt,
    isCurrent,
  ];
}
