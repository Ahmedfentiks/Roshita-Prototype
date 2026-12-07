import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _first = '11111111-1111-1111-1111-111111111111';
const _second = '22222222-2222-2222-2222-222222222222';

Map<String, Object?> _page(List<Map<String, Object?>> results) => {
  'pageNumber': 1,
  'pageSize': 100,
  'totalCount': results.length,
  'results': results,
};

Map<String, Object?> _message(int id, String role, String text, String at) => {
  'id': id,
  'role': role,
  'content': text,
  'createdAt': at,
};

void main() {
  late List<Map<String, Object?>> conversations;

  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
    await SampleBackend.signIn(SampleBackend.patientEmail);
    conversations = [
      {
        'id': _first,
        'title': 'Ibuprofen dose',
        'messageCount': 2,
        'createdAt': '2026-12-01T10:00:00',
        'updatedAt': '2026-12-01T10:05:00',
      },
      {
        'id': _second,
        'title': 'Allergy question',
        'messageCount': 2,
        'createdAt': '2026-12-02T10:00:00',
        'updatedAt': '2026-12-02T10:05:00',
      },
    ];
    fakeApi
      ..on(
        'GET',
        '/api/chat/conversations',
        (_) => FakeResponse.ok(_page(conversations)),
      )
      ..on(
        'GET',
        '/api/chat/conversations/:id/messages',
        (request) => FakeResponse.ok(
          _page([
            _message(
              1,
              'User',
              'Question in ${request.params['id']}',
              '2026-12-01T10:00:00',
            ),
            _message(
              2,
              'Assistant',
              'Answer in ${request.params['id']}',
              '2026-12-01T10:00:05',
            ),
          ]),
        ),
      )
      ..on(
        'POST',
        '/api/chat/conversations',
        (_) => const FakeResponse.created({'id': 'new-one'}),
      )
      ..on(
        'POST',
        '/api/chat/conversations/:id/messages',
        (request) => FakeResponse.ok({
          'conversationId': request.params['id'],
          'assistantMessage': {'content': 'Sure.'},
          'disclaimer': 'General information only.',
        }),
      );
  });

  Future<void> openHistory(WidgetTester tester) =>
      tapShown(tester, find.byTooltip('Chat history'));

  testWidgets('lists the conversations, newest first, and opens one', (
    tester,
  ) async {
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);

    expect(find.text('Allergy question'), findsOneWidget);
    expect(find.text('Ibuprofen dose'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Allergy question')).dy,
      lessThan(tester.getTopLeft(find.text('Ibuprofen dose')).dy),
    );

    await tapText(tester, 'Ibuprofen dose');
    expect(find.text('Question in $_first'), findsOneWidget);
    expect(find.text('Answer in $_first'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('continues an opened conversation without starting another', (
    tester,
  ) async {
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);
    await tapText(tester, 'Allergy question');

    await tester.enterText(find.byType(TextField), 'And for children?');
    await tapShown(tester, find.byTooltip('Send'));

    // The disclaimer was accepted when the conversation began.
    expect(find.byType(FilledButton), findsNothing);
    expect(find.text('Sure.'), findsOneWidget);
    expect(find.text('Question in $_second'), findsOneWidget);
    expect(
      fakeApi.requests.where(
        (r) => r.method == 'POST' && r.path == '/api/chat/conversations',
      ),
      isEmpty,
    );
    expect(
      fakeApi.requests.any(
        (r) =>
            r.method == 'POST' &&
            r.path == '/api/chat/conversations/$_second/messages',
      ),
      isTrue,
    );
  });

  testWidgets('a new conversation starts with the question, with no welcome '
      'message above it', (tester) async {
    await openApp(tester, AppRouter.chatPath);
    await tester.enterText(find.byType(TextField), 'What is aspirin?');
    await tapShown(tester, find.byTooltip('Send'));
    // The first message asks for the disclaimer.
    await tapText(tester, 'I Understand');

    expect(find.text('What is aspirin?'), findsOneWidget);
    expect(find.text('Sure.'), findsOneWidget);
    expect(find.textContaining('How can I help you today?'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a new conversation starts on the server with a title', (
    tester,
  ) async {
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);
    await tapText(tester, 'Allergy question');

    await openHistory(tester);
    await tapText(tester, 'New conversation');
    expect(find.text('Question in $_second'), findsNothing);

    await tester.enterText(find.byType(TextField), 'What is aspirin?');
    await tapShown(tester, find.byTooltip('Send'));
    final create = fakeApi.requests.singleWhere(
      (r) => r.method == 'POST' && r.path == '/api/chat/conversations',
    );
    expect(create.json['title'], 'What is aspirin?');
    expect(create.json['acknowledgeDisclaimer'], true);
    expect(
      fakeApi.requests.any(
        (r) => r.path == '/api/chat/conversations/new-one/messages',
      ),
      isTrue,
    );
  });

  testWidgets('a pinned conversation moves to the top of the list', (
    tester,
  ) async {
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);
    await tapText(tester, 'Ibuprofen dose');

    await tapShown(tester, find.byTooltip('More options'));
    await tapText(tester, 'Pin');
    expect(find.text('Conversation pinned.'), findsOneWidget);
    // Kept on the device, so it is still pinned after leaving the chat.
    expect(getIt<AssistantRepo>().getPinned(), {_first});

    await openHistory(tester);
    expect(
      tester.getTopLeft(find.text('Ibuprofen dose')).dy,
      lessThan(tester.getTopLeft(find.text('Allergy question')).dy),
    );

    // Unpinned from the list itself.
    await tapShown(tester, find.byTooltip('Unpin'));
    expect(getIt<AssistantRepo>().getPinned(), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('deletes a conversation from the list after asking', (
    tester,
  ) async {
    fakeApi.on('DELETE', '/api/chat/conversations/:id', (request) {
      conversations.removeWhere((c) => c['id'] == request.params['id']);
      return const FakeResponse.noContent();
    });
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);

    await tapShown(tester, find.byTooltip('Delete').first);
    await tapShown(tester, find.widgetWithText(PrimaryButton, 'Delete'));
    expect(find.text('Allergy question'), findsNothing);
    expect(find.text('Ibuprofen dose'), findsOneWidget);
  });

  testWidgets('says so when there are no conversations', (tester) async {
    conversations.clear();
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);
    expect(find.text('No conversations yet'), findsOneWidget);
  });

  testWidgets('says so when the list cannot be read', (tester) async {
    fakeApi.on(
      'GET',
      '/api/chat/conversations',
      (_) => FakeResponse.error(500, 'Server error'),
    );
    await openApp(tester, AppRouter.chatPath);
    await openHistory(tester);
    expect(find.text('Retry'), findsOneWidget);
  });
}
