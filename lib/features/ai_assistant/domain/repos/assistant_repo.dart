import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_message.dart';

/// The assistant's answer and the conversation it belongs to.
typedef AssistantReply = ({String conversationId, String text});

abstract class AssistantRepo {
  /// Sends [question] to the external AI service. The user must have accepted
  /// the disclaimer. Without a [conversationId] a new conversation is started
  /// with the question as its title. On failure nothing is stored, so it can
  /// be sent again.
  Future<Either<Failure, AssistantReply>> ask(
    String question, {
    String? conversationId,
  });

  /// The user's conversations, the most recently active first.
  Future<Either<Failure, List<ChatConversation>>> getConversations();

  /// Every message of a conversation, oldest first.
  Future<Either<Failure, List<ChatMessage>>> getMessages(String conversationId);

  /// The conversations the signed in user pinned. Kept on this device: the
  /// server has no pin.
  Set<String> getPinned();

  Future<void> setPinned(String conversationId, {required bool pinned});

  /// Deletes a conversation and its messages on the server.
  Future<Either<Failure, Unit>> deleteConversation(String conversationId);
}
