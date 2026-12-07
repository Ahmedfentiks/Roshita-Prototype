part of 'chat_cubit.dart';

enum ChatError { failed, tooLong }

class ChatState extends Equatable {
  const ChatState({
    this.messages = const [],
    this.conversationId,
    this.isOpening = false,
    this.isReplying = false,
    this.pinnedIds = const {},
    this.searchQuery,
    this.disclaimerAccepted = false,
    this.error,
    this.failure,
    this.retryText,
  });

  final List<ChatMessage> messages;

  /// The saved conversation shown, or null for a new one that has not been
  /// started on the server.
  final String? conversationId;

  /// True while the messages of a saved conversation are being read.
  final bool isOpening;
  final bool isReplying;

  /// The conversations the user pinned, which the history lists first.
  final Set<String> pinnedIds;

  /// Null while "find in chat" is closed.
  final String? searchQuery;
  final bool disclaimerAccepted;

  /// Set for one state after a message could not be sent.
  final ChatError? error;
  final Failure? failure;

  /// The question that failed, to put back in the input.
  final String? retryText;

  bool get hasError => error != null;

  /// Whether the conversation shown is pinned.
  bool get isPinned =>
      conversationId != null && pinnedIds.contains(conversationId);

  List<ChatMessage> get visibleMessages {
    final query = searchQuery?.trim().toLowerCase() ?? '';
    if (query.isEmpty) return messages;
    return messages
        .where((message) => message.text.toLowerCase().contains(query))
        .toList();
  }

  ChatState copyWith({
    List<ChatMessage>? messages,
    String? conversationId,
    bool? isOpening,
    bool? isReplying,
    Set<String>? pinnedIds,
    String? Function()? searchQuery,
    bool? disclaimerAccepted,
    ChatError? error,
    Failure? failure,
    String? retryText,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      conversationId: conversationId ?? this.conversationId,
      isOpening: isOpening ?? this.isOpening,
      isReplying: isReplying ?? this.isReplying,
      pinnedIds: pinnedIds ?? this.pinnedIds,
      searchQuery: searchQuery == null ? this.searchQuery : searchQuery(),
      disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
      error: error,
      failure: failure,
      retryText: retryText,
    );
  }

  @override
  List<Object?> get props => [
    messages,
    conversationId,
    isOpening,
    isReplying,
    pinnedIds,
    searchQuery,
    disclaimerAccepted,
    error,
    failure,
    retryText,
  ];
}
