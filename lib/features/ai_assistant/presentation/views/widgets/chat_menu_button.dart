import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_menu_button.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/helpers/confirm_delete_conversation.dart';

enum _ChatAction { share, pin, find, delete }

class ChatMenuButton extends StatelessWidget {
  const ChatMenuButton({super.key, required this.state});

  final ChatState state;

  Future<void> _onSelected(BuildContext context, _ChatAction action) async {
    final cubit = context.read<ChatCubit>();
    final l10n = context.l10n;
    switch (action) {
      case _ChatAction.share:
        // There is no share sheet dependency yet, so copy the transcript.
        final transcript = state.messages.map((m) => m.text).join('\n\n');
        await Clipboard.setData(ClipboardData(text: transcript));
        if (context.mounted) context.showMessage(l10n.chatCopied);
      case _ChatAction.pin:
        // A conversation the server has not started yet cannot be pinned.
        if (state.conversationId == null) return;
        context.showMessage(
          state.isPinned ? l10n.chatUnpinned : l10n.chatPinned,
        );
        await cubit.togglePin();
      case _ChatAction.find:
        cubit.search('');
      case _ChatAction.delete:
        if (await confirmDeleteConversation(context)) {
          await cubit.deleteConversation();
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    AppMenuAction<_ChatAction> item(
      _ChatAction action,
      IconData icon,
      String label, [
      Color? color,
    ]) => (value: action, icon: icon, label: label, color: color);

    return AppMenuButton<_ChatAction>(
      tooltip: l10n.more,
      onSelected: (action) => _onSelected(context, action),
      actions: [
        item(_ChatAction.share, Icons.share_outlined, l10n.share),
        item(
          _ChatAction.pin,
          state.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
          state.isPinned ? l10n.unpin : l10n.pin,
        ),
        item(_ChatAction.find, Icons.search, l10n.findInChat),
        item(
          _ChatAction.delete,
          Icons.delete_outline,
          l10n.delete,
          context.colors.errorText,
        ),
      ],
      style: IconButton.styleFrom(
        backgroundColor: context.colors.tint,
        fixedSize: const Size.square(44),
      ),
      icon: Icon(Icons.more_vert, color: context.colors.accent),
    );
  }
}
