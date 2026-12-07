import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:roshita/features/app_status/presentation/manager/app_status/app_status_cubit.dart';
import 'package:roshita/features/app_status/presentation/views/widgets/app_status_gate.dart';
import 'package:roshita/features/notifications/domain/repos/notice_shower/notice_shower.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/announce_notifications.dart';
import 'package:roshita/firebase_options.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/utils/storage/encrypted_box.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/core/utils/theme/app_theme.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_answered_doses_use_case.dart';
import 'package:roshita/features/notifications/domain/entities/push_message.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/resolve_launch_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';
import 'package:roshita/features/settings/presentation/manager/appearance/appearance_cubit.dart';
import 'package:roshita/l10n/app_localizations.dart';
import 'package:roshita/core/widgets/system_bars.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/session_guard.dart';

/// Handles FCM messages received while the app is in the background.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register FCM background handler.
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize local storage.
  await Hive.initFlutter();

  final box = await openEncryptedBox(HiveKeyValueStore.boxName);

  final scheduler = LocalNotificationsReminderScheduler(
    readAnswered: (day) => getIt<GetAnsweredDosesUseCase>()(day),
    readTexts: () {
      final language = getIt<SettingsRepo>().readPreferences().language;

      final l10n = lookupAppLocalizations(Locale(language.name));

      return (
        title: l10n.reminderNotificationTitle,
        body: l10n.reminderNotificationText,
        alarmChannel: l10n.alarmChannelName,
        notificationChannel: l10n.reminderChannelName,
        taken: l10n.markTaken,
        snooze: l10n.snoozeAlarm,
      );
    },
  );

  setupServiceLocator(
    HiveKeyValueStore(box: box),
    tokens: SecureTokenStore(),
    scheduler: scheduler,
  );

  // Restore the existing authentication session.
  await getIt<AuthRepo>().restoreSession();

  runApp(
    RoshitaApp(
      // Only an alarm that is recent, unanswered and not shown yet: the phone
      // can start the app with an old one again.
      launchAlarm: await getIt<ResolveLaunchAlarmUseCase>()(
        await scheduler.launchEvent(),
      ),
    ),
  );
}

class RoshitaApp extends StatefulWidget {
  const RoshitaApp({
    super.key,
    this.initialLocation = AppRouter.splashPath,
    this.launchAlarm,
  });

  final String initialLocation;

  /// The reminder alarm that started the app, if one did.
  final AlarmEvent? launchAlarm;

  @override
  State<RoshitaApp> createState() => _RoshitaAppState();
}

class _RoshitaAppState extends State<RoshitaApp> {
  late final GoRouter _router = AppRouter.createRouter(
    initialLocation: widget.initialLocation,
  );

  late final StreamSubscription<AlarmEvent> _alarms;

  /// A tapped push, or a tapped notice of the app's own, opens the inbox.
  late final StreamSubscription<PushMessage> _pushTaps;
  late final StreamSubscription<void> _noticeTaps;

  /// While the app is on screen, a reminder shows inside it and no
  /// notification appears over it.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();

    _alarms = getIt<ReminderScheduler>().events.listen(_openAlarm);

    final push = getIt<PushRegistrar>();
    _pushTaps = push.opened.listen((_) => _openInbox());
    _noticeTaps = getIt<NoticeShower>().taps.listen((_) => _openInbox());
    // A push that started the app: after the splash screen has chosen where
    // to start.
    unawaited(
      push.initialMessage().then((message) {
        if (message == null) return;
        Future<void>.delayed(const Duration(seconds: 3), _openInbox);
      }),
    );

    _lifecycle = AppLifecycleListener(
      onStateChange: (state) => getIt<ReminderScheduler>().setInForeground(
        // Inactive is still on screen: a call, or the notification shade.
        state == AppLifecycleState.resumed ||
            state == AppLifecycleState.inactive,
      ),
    );

    if (widget.launchAlarm case final alarm?) {
      // After the splash screen has chosen where to start.
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => Future<void>.delayed(
          const Duration(seconds: 3),
          () => _openAlarm(alarm),
        ),
      );
    }
  }

  /// Reminders belong to patients with a finished profile.
  void _openAlarm(AlarmEvent alarm) {
    final user = getIt<AuthRepo>().currentUser;

    if (!mounted || user == null || user.isProfessional || user.isAdmin) {
      return;
    }

    if (!user.hasProfile) return;

    _router.push(AppRouter.alarmPath, extra: alarm);
  }

  void _openInbox() {
    final user = getIt<AuthRepo>().currentUser;
    if (!mounted || user == null || user.isAdmin) return;
    _router.push(AppRouter.notificationsPath);
  }

  @override
  void dispose() {
    _pushTaps.cancel();
    _noticeTaps.cancel();
    _alarms.cancel();
    _lifecycle.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SessionCubit(
            authRepo: getIt(),
            deleteAccountUseCase: getIt(),
            syncRemindersUseCase: getIt(),
            pushRegistrar: getIt(),
          )..refreshFromServer(),
        ),
        BlocProvider(create: (_) => AppearanceCubit(settingsRepo: getIt())),
        BlocProvider(
          create: (_) => AppStatusCubit(appStatusRepo: getIt())..check(),
          // Listening for refusals starts with the app, not with the gate.
          lazy: false,
        ),
      ],
      child: BlocBuilder<AppearanceCubit, AppPreferences>(
        builder: (context, preferences) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => context.l10n.appName,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: preferences.theme == AppThemeChoice.dark
              ? ThemeMode.dark
              : ThemeMode.light,
          locale: Locale(preferences.language.name),
          routerConfig: _router,
          builder: (context, child) => SessionGuard(
            router: _router,
            child: AnnounceNotifications(
              child: SystemBars(child: AppStatusGate(child: child!)),
            ),
          ),
        ),
      ),
    );
  }
}
