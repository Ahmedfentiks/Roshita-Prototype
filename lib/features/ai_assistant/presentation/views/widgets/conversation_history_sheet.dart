import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/content_width.dart';
import 'package:roshita/core/widgets/illustrated_message.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/helpers/confirm_delete_conversation.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/conversation_tile.dart';

/// The saved conversations, to open one or start a new one.
class ConversationHistorySheet extends StatelessWidget {
  const ConversationHistorySheet({super.key});

  Future<void> _delete(BuildContext context, ChatConversation item) async {
    final chat = context.read<ChatCubit>();
    final history = context.read<LoadCubit<List<ChatConversation>>>();
    if (!await confirmDeleteConversation(context)) return;
    await chat.deleteConversation(item.id);
    await history.load();
  }

  /// Pinned conversations first, each group keeping the server's order.
  static List<ChatConversation> _order(
    List<ChatConversation> conversations,
    Set<String> pinned,
  ) => [
    ...conversations.where((item) => pinned.contains(item.id)),
    ...conversations.where((item) => !pinned.contains(item.id)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final activeId = context.select(
      (ChatCubit cubit) => cubit.state.conversationId,
    );
    final pinned = context.select((ChatCubit cubit) => cubit.state.pinnedIds);

    return ContentWidth(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                l10n.chatHistory,
                style: Styles.subtitleSemiBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ),
            ListTile(
              contentPadding: const EdgeInsetsDirectional.only(
                start: 20,
                end: 20,
              ),
              leading: CircleAvatar(
                backgroundColor: colors.tint,
                child: Icon(Icons.add, color: colors.accent),
              ),
              title: Text(
                l10n.newConversation,
                style: Styles.paragraphMedium.copyWith(color: colors.accent),
              ),
              onTap: () {
                context.read<ChatCubit>().startNewConversation();
                Navigator.of(context).pop();
              },
            ),
            const Divider(height: 1),
            Flexible(
              child: LoadStateView<List<ChatConversation>>(
                builder: (context, loaded) => _order(loaded, pinned).isEmpty
                    ? SingleChildScrollView(
                        child: IllustratedMessage(
                          icon: Icons.chat_bubble_outline,
                          title: l10n.noConversationsTitle,
                          message: l10n.noConversationsBody,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: context
                            .read<LoadCubit<List<ChatConversation>>>()
                            .load,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 16),
                          itemCount: loaded.length,
                          itemBuilder: (context, index) {
                            final item = _order(loaded, pinned)[index];
                            return ConversationTile(
                              conversation: item,
                              selected: item.id == activeId,
                              pinned: pinned.contains(item.id),
                              onPin: () =>
                                  context.read<ChatCubit>().togglePin(item.id),
                              onTap: () {
                                context.read<ChatCubit>().openConversation(
                                  item.id,
                                );
                                Navigator.of(context).pop();
                              },
                              onDelete: () => _delete(context, item),
                            );
                          },
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
