import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/widgets/roshi_avatar.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fromPatient = message.sender == ChatSender.patient;
    final bubbleColor = fromPatient
        ? colors.userBubble
        : colors.assistantBubble;

    final bubble = Column(
      crossAxisAlignment: fromPatient
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            message.text,
            textDirection: textDirectionOf(message.text),
            style: Styles.paragraphRegular.copyWith(color: colors.textPrimary),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.formatTime(message.sentAt),
          style: Styles.captionSemiBold.copyWith(color: colors.accent),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: fromPatient
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (fromPatient)
            const SizedBox(width: 64)
          else ...[
            const RoshiAvatar(size: 48),
            const SizedBox(width: 8),
          ],
          Flexible(child: bubble),
          if (!fromPatient) const SizedBox(width: 30),
        ],
      ),
    );
  }
}
