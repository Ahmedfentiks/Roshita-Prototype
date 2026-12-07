import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/ai_assistant/data/datasource/local/assistant_local.dart';
import 'package:roshita/features/ai_assistant/data/datasource/remote/assistant_remote.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_message.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';

class AssistantRepoImpl implements AssistantRepo {
  const AssistantRepoImpl({
    required this.assistantRemote,
    required this.assistantLocal,
    required this.authRepo,
  });

  final AssistantRemote assistantRemote;
  final AssistantLocal assistantLocal;
  final AuthRepo authRepo;

  String get _account => authRepo.currentUser?.id ?? '';

  @override
  Set<String> getPinned() => assistantLocal.pinned(_account);

  @override
  Future<void> setPinned(String conversationId, {required bool pinned}) =>
      assistantLocal.setPinned(_account, conversationId, pinned: pinned);

  @override
  Future<Either<Failure, AssistantReply>> ask(
    String question, {
    String? conversationId,
  }) => guard(
    () => assistantRemote.ask(question, conversationId: conversationId),
  );

  @override
  Future<Either<Failure, List<ChatConversation>>> getConversations() =>
      guard(assistantRemote.fetchConversations);

  @override
  Future<Either<Failure, List<ChatMessage>>> getMessages(
    String conversationId,
  ) => guard(() => assistantRemote.fetchMessages(conversationId));

  @override
  Future<Either<Failure, Unit>> deleteConversation(String conversationId) =>
      guard(() async {
        await assistantRemote.deleteConversation(conversationId);
        return unit;
      });
}
