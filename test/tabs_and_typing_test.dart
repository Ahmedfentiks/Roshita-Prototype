import 'package:roshita/features/pharmacist/presentation/views/widgets/quick_actions_row.dart';
import 'package:roshita/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart';
import 'package:roshita/core/widgets/app_navigation_bar.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/swipe_between_tabs.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/ai_assistant/presentation/views/widgets/typing_indicator.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/l10n/app_localizations.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/screen_actions.dart';
import 'helpers/test_app.dart';

const _typingWords = 'Roshi is typing...';

/// How far each of the three dots has risen.
List<double> _dots(WidgetTester tester) => [
  for (final transform in tester.widgetList<Transform>(
    find.descendant(
      of: find.byType(TypingIndicator),
      matching: find.byType(Transform),
    ),
  ))
    transform.transform.getTranslation().y,
];

void main() {
  setUp(() async {
    await setUpDependencies();
    SampleBackend.install(fakeApi);
    await getIt<OnboardingRepo>().complete();
  });

  for (final (role, email, home, tabs) in const [
    (
      'pharmacist',
      SampleBackend.pharmacistEmail,
      PharmacistRoutes.homePath,
      ['Patients', 'Prescriptions', 'Profile'],
    ),
  ]) {
    testWidgets('the $role tabs have no back arrow', (tester) async {
      await tester.runAsync(() => SampleBackend.signIn(email));
      await openApp(tester, home);
      for (final tab in tabs) {
        await tapText(tester, tab);
        expect(find.byType(CircleBackButton), findsNothing, reason: tab);

        // The system back button still leads to the home tab.
        await tester.binding.handlePopRoute();
        await settle(tester);
        expect(find.byTooltip('Notifications'), findsOneWidget, reason: tab);
      }
      expect(tester.takeException(), isNull);
    });
  }



  testWidgets('scrolling the shortcuts sideways does not change the tab', (
    tester,
  ) async {
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.pharmacistEmail),
    );
    await openApp(tester, PharmacistRoutes.homePath);
    PharmacistTab tab() => tester
        .element(find.byType(AppScaffold).first)
        .read<PharmacistTabCubit>()
        .state;

    await tester.fling(
      find.byType(QuickActionsRow),
      const Offset(-300, 0),
      1000,
    );
    await settle(tester);
    expect(tab(), PharmacistTab.home);
  });

  testWidgets('Roshi types with moving dots until the reply', (tester) async {
    final reply = Completer<FakeResponse>();
    fakeApi
      ..on(
        'POST',
        '/api/chat/conversations',
        (_) => const FakeResponse.created({'id': 'c1'}),
      )
      ..on('POST', '/api/chat/conversations/:id/messages', (_) => reply.future);
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.chatPath);
    final semantics = tester.ensureSemantics();

    await tester.enterText(find.byType(TextField), 'What is ibuprofen?');
    await tapShown(tester, find.byTooltip('Send'));
    await tapShown(tester, find.byType(FilledButton));

    expect(find.byType(TypingIndicator), findsOneWidget);
    // Said to a screen reader, not written out.
    expect(find.text(_typingWords), findsNothing);
    expect(find.bySemanticsLabel(_typingWords), findsOneWidget);

    expect(_dots(tester), hasLength(3));
    final before = _dots(tester);
    await tester.pump(const Duration(milliseconds: 150));
    expect(_dots(tester), isNot(before));

    reply.complete(
      const FakeResponse.ok({
        'assistantMessage': {'content': 'A pain reliever.'},
        'disclaimer': 'General information only.',
      }),
    );
    await settle(tester);
    expect(find.byType(TypingIndicator), findsNothing);
    expect(find.text('A pain reliever.'), findsOneWidget);

    // The chat's menu, which shares its button with the inbox.
    fakeApi.on(
      'DELETE',
      '/api/chat/conversations/:id',
      (_) => const FakeResponse.noContent(),
    );
    await tapShown(tester, find.byTooltip('More options'));
    for (final choice in ['Share', 'Pin', 'Find in Chat', 'Delete']) {
      expect(
        find.textContaining(RegExp(choice, caseSensitive: false)),
        findsWidgets,
      );
    }
    await tester.tap(find.text('Delete'));
    await settle(tester);
    // Asked first, since the server deletes it for good.
    expect(find.text('Delete this conversation?'), findsOneWidget);
    await tapShown(tester, find.widgetWithText(PrimaryButton, 'Delete'));
    expect(find.text('A pain reliever.'), findsNothing);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('a question that failed can be sent again with Retry', (
    tester,
  ) async {
    var answers = 0;
    fakeApi
      ..on(
        'POST',
        '/api/chat/conversations',
        (_) => const FakeResponse.created({'id': 'c1'}),
      )
      ..on('POST', '/api/chat/conversations/:id/messages', (_) {
        answers++;
        return answers == 1
            ? FakeResponse.error(503, 'The chatbot is not configured yet.')
            : const FakeResponse.ok({
                'assistantMessage': {'content': 'A pain reliever.'},
                'disclaimer': 'General information only.',
              });
      });
    await tester.runAsync(
      () => SampleBackend.signIn(SampleBackend.patientEmail),
    );
    await openApp(tester, AppRouter.chatPath);

    await tester.enterText(find.byType(TextField), 'What is ibuprofen?');
    await tapShown(tester, find.byTooltip('Send'));
    await tapShown(tester, find.byType(FilledButton));
    expect(find.text('A pain reliever.'), findsNothing);
    expect(find.text('Retry'), findsOneWidget);

    await tapText(tester, 'Retry');
    expect(answers, 2);
    expect(find.text('A pain reliever.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the dots rest when less motion is asked for', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Scaffold(body: TypingIndicator()),
        ),
      ),
    );
    // Would time out if the dots kept moving.
    await tester.pumpAndSettle();
    expect(find.byType(TypingIndicator), findsOneWidget);
  });
}
