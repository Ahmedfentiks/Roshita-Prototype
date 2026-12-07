import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';
import 'package:roshita/core/widgets/content_width.dart';
import 'package:roshita/core/widgets/search_field.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/helpers/show_conversation_history.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/chat_empty_state.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/chat_input_bar.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/chat_menu_button.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/chat_message_list.dart';

/// The content of [ChatView].
class ChatViewBody extends StatelessWidget {
  const ChatViewBody({super.key});

  /// The first message waits for the user to accept the disclaimer.
  Future<void> _send(BuildContext context, ChatState state, String text) async {
    final cubit = context.read<ChatCubit>();
    if (!state.disclaimerAccepted) {
      final l10n = context.l10n;
      final accepted = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.assistantDisclaimerTitle),
          content: Text(l10n.assistantDisclaimerBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.iUnderstand),
            ),
          ],
        ),
      );
      if (!(accepted ?? false) || !context.mounted) return;
      cubit.acceptDisclaimer();
    }
    if (!context.mounted) return;
    await cubit.send(text);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatCubit>();
    return BlocConsumer<ChatCubit, ChatState>(
      listenWhen: (previous, current) => current.hasError,
      listener: (context, state) {
        final l10n = context.l10n;
        final retryText = state.retryText;
        context.showMessage(
          switch (state.error) {
            ChatError.tooLong => l10n.errorMessageTooLong,
            _ => switch (state.failure) {
              final failure? => l10n.describe(failure),
              null => l10n.somethingWentWrong,
            },
          },
          // Nothing was stored, so the same question can be sent again.
          onRetry: state.error == ChatError.failed && retryText != null
              ? () => _send(context, state, retryText)
              : null,
        );
      },
      builder: (context, state) {
        final isEmpty = state.messages.isEmpty;
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: ContentWidth.maxWidth),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      CircleBackButton(
                        onPressed: () => context.popOrGo(AppRouter.homePath),
                      ),
                      const SizedBox(width: 8),
                      CircleIconButton(
                        icon: Icons.history,
                        tooltip: context.l10n.chatHistory,
                        color: context.colors.accent,
                        onPressed: () => showConversationHistory(context),
                      ),
                      const Spacer(),
                      if (!isEmpty) ...[
                        CircleIconButton(
                          icon: Icons.add_comment_outlined,
                          tooltip: context.l10n.newConversation,
                          color: context.colors.accent,
                          onPressed: cubit.startNewConversation,
                        ),
                        const SizedBox(width: 8),
                        ChatMenuButton(state: state),
                      ],
                    ],
                  ),
                ),
                if (state.searchQuery != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: SearchField(
                            hint: context.l10n.findInChat,
                            onChanged: cubit.search,
                          ),
                        ),
                        IconButton(
                          tooltip: context.l10n.close,
                          onPressed: cubit.closeSearch,
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: state.isOpening
                      ? const LoadingPlaceholder(shape: LoadingShape.chat)
                      : isEmpty
                      ? const ChatEmptyState()
                      : ChatMessageList(state: state),
                ),
                ChatInputBar(
                  hint: isEmpty
                      ? context.l10n.askRoshi
                      : context.l10n.replyToRoshi,
                  enabled: !state.isReplying,
                  onSend: (text) => _send(context, state, text),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
