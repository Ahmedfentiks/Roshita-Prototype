import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/conversation_history_sheet.dart';

/// Opens the list of saved conversations, read again each time.
Future<void> showConversationHistory(BuildContext context) {
  final chat = context.read<ChatCubit>();
  final history = context.read<LoadCubit<List<ChatConversation>>>()..load();
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.colors.surface,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: chat),
        BlocProvider.value(value: history),
      ],
      child: const ConversationHistorySheet(),
    ),
  );
}
