import 'package:equatable/equatable.dart';

/// One saved conversation with the assistant, as the server lists it.
class ChatConversation extends Equatable {
  const ChatConversation({
    required this.id,
    required this.title,
    required this.messageCount,
    required this.updatedAt,
  });

  final String id;

  /// Empty when the conversation has none.
  final String title;
  final int messageCount;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [id, title, messageCount, updatedAt];
}
