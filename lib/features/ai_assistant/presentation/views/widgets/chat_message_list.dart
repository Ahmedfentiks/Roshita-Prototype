import 'package:flutter/material.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/typing_indicator.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/message_bubble.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/assistant_header.dart';

/// The conversation, kept scrolled to the latest message.
class ChatMessageList extends StatelessWidget {
  const ChatMessageList({super.key, required this.state});

  final ChatState state;

  @override
  Widget build(BuildContext context) {
    final messages = state.visibleMessages;
    final entries = <Widget>[
      const AssistantHeader(),
      for (final message in messages) MessageBubble(message: message),
      if (state.isReplying) const TypingIndicator(),
    ];

    // Reversed so that new messages stay in view without scroll bookkeeping.
    return Align(
      alignment: Alignment.topCenter,
      child: ListView.builder(
        reverse: true,
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: entries.length,
        itemBuilder: (_, index) => entries[entries.length - 1 - index],
      ),
    );
  }
}
