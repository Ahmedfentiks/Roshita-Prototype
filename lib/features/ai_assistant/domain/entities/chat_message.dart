import 'package:equatable/equatable.dart';

enum ChatSender { patient, assistant }

class ChatMessage extends Equatable {
  const ChatMessage({
    required this.text,
    required this.sender,
    required this.sentAt,
  });

  final String text;
  final ChatSender sender;
  final DateTime sentAt;

  @override
  List<Object?> get props => [text, sender, sentAt];
}
