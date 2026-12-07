import 'package:equatable/equatable.dart';

/// A push notification the phone received from the server.
class PushMessage extends Equatable {
  const PushMessage({this.notificationId, this.title = '', this.body = ''});

  /// The server's ID of the notification in the inbox, when it sent one.
  final String? notificationId;

  /// The server's own words, in English.
  final String title;
  final String body;

  @override
  List<Object?> get props => [notificationId, title, body];
}
