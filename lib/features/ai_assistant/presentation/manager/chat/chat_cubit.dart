import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_message.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:roshita/core/errors/failures.dart';
part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit({required this.assistantRepo})
    : super(ChatState(pinnedIds: assistantRepo.getPinned()));

  /// The server refuses longer messages.
  static const maxMessageLength = 2000;

  final AssistantRepo assistantRepo;

  /// Bumped when another conversation is shown so that late replies are
  /// dropped.
  int _conversation = 0;

  /// The user agreed that messages go to an external AI service and that
  /// answers are general information only.
  void acceptDisclaimer() => emit(state.copyWith(disclaimerAccepted: true));

  /// A new conversation opens with the question itself: the welcome of the
  /// empty chat is not kept as a message.
  Future<void> send(String text) async {
    final question = text.trim();
    if (question.isEmpty || state.isReplying || !state.disclaimerAccepted) {
      return;
    }
    if (question.length > maxMessageLength) {
      emit(state.copyWith(error: ChatError.tooLong, retryText: question));
      return;
    }

    final conversation = _conversation;
    final conversationId = state.conversationId;
    emit(
      state.copyWith(
        messages: [
          ...state.messages,
          _message(question, ChatSender.patient),
        ],
        isReplying: true,
        searchQuery: () => null,
      ),
    );

    final result = await assistantRepo.ask(
      question,
      conversationId: conversationId,
    );
    if (isClosed || conversation != _conversation) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          // Nothing was stored, so the question can be asked again.
          messages: [...state.messages]..removeLast(),
          isReplying: false,
          error: ChatError.failed,
          failure: failure,
          retryText: question,
        ),
      ),
      (reply) => emit(
        state.copyWith(
          messages: [
            ...state.messages,
            _message(reply.text, ChatSender.assistant),
          ],
          isReplying: false,
          conversationId: reply.conversationId,
        ),
      ),
    );
  }

  /// Pins the shown conversation, or [id] when it is another one, or unpins it.
  /// Only a conversation the server already has can be pinned.
  Future<void> togglePin([String? id]) async {
    final target = id ?? state.conversationId;
    if (target == null) return;
    await assistantRepo.setPinned(
      target,
      pinned: !state.pinnedIds.contains(target),
    );
    if (!isClosed) {
      emit(state.copyWith(pinnedIds: assistantRepo.getPinned()));
    }
  }

  void search(String query) => emit(state.copyWith(searchQuery: () => query));

  void closeSearch() => emit(state.copyWith(searchQuery: () => null));

  /// Shows an empty chat. The server starts the conversation with the first
  /// question, so nothing is created until then.
  void startNewConversation() {
    _conversation++;
    emit(
      ChatState(
        disclaimerAccepted: state.disclaimerAccepted,
        pinnedIds: state.pinnedIds,
      ),
    );
  }

  /// Shows a saved conversation, ready to continue. The disclaimer was
  /// accepted when it was started.
  Future<void> openConversation(String id) async {
    if (id == state.conversationId || state.isReplying) return;
    final previous = state;
    final conversation = ++_conversation;
    emit(
      ChatState(
        conversationId: id,
        disclaimerAccepted: true,
        isOpening: true,
        pinnedIds: state.pinnedIds,
      ),
    );

    final result = await assistantRepo.getMessages(id);
    if (isClosed || conversation != _conversation) return;

    result.fold(
      // Back to what was shown, so nothing is lost.
      (failure) =>
          emit(previous.copyWith(error: ChatError.failed, failure: failure)),
      (messages) => emit(
        ChatState(
          conversationId: id,
          disclaimerAccepted: true,
          messages: messages,
          pinnedIds: state.pinnedIds,
        ),
      ),
    );
  }

  /// Deletes the shown conversation, or [id] when it is another one. Gives
  /// back whether the server deleted it.
  Future<bool> deleteConversation([String? id]) async {
    final target = id ?? state.conversationId;
    if (target == null) {
      startNewConversation();
      return true;
    }
    final result = await assistantRepo.deleteConversation(target);
    if (result.isRight()) {
      // A deleted conversation is no longer pinned.
      await assistantRepo.setPinned(target, pinned: false);
    }
    if (isClosed) return result.isRight();
    result.fold(
      (failure) =>
          emit(state.copyWith(error: ChatError.failed, failure: failure)),
      (_) {
        if (target == state.conversationId) startNewConversation();
        emit(state.copyWith(pinnedIds: assistantRepo.getPinned()));
      },
    );
    return result.isRight();
  }

  ChatMessage _message(String text, ChatSender sender) =>
      ChatMessage(text: text, sender: sender, sentAt: DateTime.now());
}
