import 'package:flutter/material.dart';
import 'package:roshita/core/functions/text_direction_of.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';

/// One row of the conversation list.
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.selected,
    required this.pinned,
    required this.onPin,
    required this.onTap,
    required this.onDelete,
  });

  final ChatConversation conversation;

  /// The conversation shown in the chat.
  final bool selected;
  final bool pinned;
  final VoidCallback onPin;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final title = conversation.title.isEmpty
        ? l10n.untitledConversation
        : conversation.title;

    return ListTile(
      selected: selected,
      selectedTileColor: colors.tint,
      contentPadding: const EdgeInsetsDirectional.only(start: 20, end: 8),
      leading: Icon(
        Icons.chat_bubble_outline,
        color: selected ? colors.accent : colors.textMuted,
      ),
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textDirection: textDirectionOf(title),
        style: Styles.paragraphMedium.copyWith(color: colors.textPrimary),
      ),
      subtitle: Text(
        '${context.formatMoment(conversation.updatedAt.toLocal())} · '
        '${l10n.conversationMessageCount(conversation.messageCount)}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Styles.caption.copyWith(color: colors.textMuted),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: pinned ? l10n.unpin : l10n.pin,
            onPressed: onPin,
            icon: Icon(
              pinned ? Icons.push_pin : Icons.push_pin_outlined,
              color: pinned ? colors.accent : colors.textMuted,
            ),
          ),
          IconButton(
            tooltip: l10n.delete,
            onPressed: onDelete,
            icon: Icon(Icons.delete_outline, color: colors.errorText),
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
