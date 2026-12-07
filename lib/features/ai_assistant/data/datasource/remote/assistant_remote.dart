import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_message.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';

/// The chat endpoints of the Roshita API. The server keeps every conversation
/// and its messages; it has no way to rename one.
class AssistantRemote {
  AssistantRemote({required this.apiClient});

  /// Longest title sent when a conversation starts with its first question.
  static const maxTitleLength = 60;

  /// Pages read before giving up, so a broken total cannot loop forever.
  static const _maxPages = 50;

  final ApiClient apiClient;

  /// Without a [conversationId] the conversation starts with [question].
  Future<AssistantReply> ask(String question, {String? conversationId}) async {
    final id = conversationId ?? await _startConversation(question);
    final json = Json.map(
      await apiClient.post(
        '/api/chat/conversations/${Uri.encodeComponent(id)}/messages',
        body: {'message': question},
        receiveTimeout: ApiConfig.chatReceiveTimeout,
      ),
    );
    final answer = Json.map(json['assistantMessage']);
    return (conversationId: id, text: answer['content'] as String? ?? '');
  }

  Future<List<ChatConversation>> fetchConversations() async {
    final all = <ChatConversation>[];
    for (final json in await _pages('/api/chat/conversations')) {
      all.add(
        ChatConversation(
          id: Json.id(json['id']),
          title: (json['title'] as String?)?.trim() ?? '',
          messageCount: (json['messageCount'] as num?)?.toInt() ?? 0,
          updatedAt: Json.utc(json['updatedAt'] ?? json['createdAt']),
        ),
      );
    }
    return all..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  Future<List<ChatMessage>> fetchMessages(String conversationId) async {
    final rows = await _pages(
      '/api/chat/conversations/${Uri.encodeComponent(conversationId)}/messages',
    );
    // The order is not documented, so it is not relied on.
    rows.sort((a, b) {
      final byTime = Json.utc(a['createdAt'])
          .compareTo(Json.utc(b['createdAt']));
      return byTime != 0 ? byTime : '${a['id']}'.compareTo('${b['id']}');
    });
    return [
      for (final json in rows)
        ChatMessage(
          text: json['content'] as String? ?? '',
          sender: '${json['role']}'.toLowerCase().contains('assistant')
              ? ChatSender.assistant
              : ChatSender.patient,
          sentAt: Json.utc(json['createdAt']).toLocal(),
        ),
    ];
  }

  Future<void> deleteConversation(String conversationId) => apiClient.delete(
    '/api/chat/conversations/${Uri.encodeComponent(conversationId)}',
  );

  /// Every row of a paged list, following the server's total.
  Future<List<Map<String, dynamic>>> _pages(String path) async {
    final all = <Map<String, dynamic>>[];
    for (var page = 1; page <= _maxPages; page++) {
      final json = Json.map(
        await apiClient.get(
          path,
          query: {'pageNumber': page, 'pageSize': ApiConfig.maxPageSize},
        ),
      );
      final results = Json.list(json['results']);
      all.addAll(results);
      final total = (json['totalCount'] as num?)?.toInt();
      if (results.isEmpty ||
          results.length < ApiConfig.maxPageSize ||
          (total != null && all.length >= total)) {
        break;
      }
    }
    return all;
  }

  /// Only reached after the user accepted the disclaimer in the app.
  Future<String> _startConversation(String firstQuestion) async {
    final json = Json.map(
      await apiClient.post(
        '/api/chat/conversations',
        body: {'title': _titleOf(firstQuestion), 'acknowledgeDisclaimer': true},
      ),
    );
    return '${json['id']}';
  }

  String _titleOf(String question) {
    final line = question.replaceAll(RegExp(r'\s+'), ' ').trim();
    return line.length <= maxTitleLength
        ? line
        : '${line.substring(0, maxTitleLength).trimRight()}…';
  }
}
