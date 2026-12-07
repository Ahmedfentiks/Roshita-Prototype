import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/domain/usecases/patient_search_use_case.dart';
import 'package:roshita/features/search/presentation/views/patient_search_view.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/medications/presentation/views/drug_info_view.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_use_case.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/features/patient_profile/domain/entities/pharmacist_access.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';
import 'package:roshita/features/patient_profile/presentation/views/pharmacist_access_view.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/ai_assistant/domain/entities/chat_conversation.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';
import 'package:roshita/features/ai_assistant/presentation/manager/chat/chat_cubit.dart';
import 'package:roshita/features/ai_assistant/presentation/views/chat_view.dart';
import 'package:roshita/features/authentication/domain/entities/app_user.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/resend_verification_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/request_password_reset_use_case.dart';
import 'package:roshita/features/authentication/presentation/manager/login/login_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/professional_sign_up/professional_sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/forgot_password/forgot_password_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/resend_timer/resend_timer_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/check_email_view.dart';
import 'package:roshita/features/authentication/presentation/views/forgot_password_view.dart';
import 'package:roshita/features/authentication/presentation/views/login_view.dart';
import 'package:roshita/features/authentication/presentation/views/sign_up_view.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';
import 'package:roshita/features/drug_safety/presentation/views/safety_analysis_view.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/features/home/domain/usecases/get_dashboard_use_case.dart';
import 'package:roshita/features/home/presentation/manager/navigation_bar/navigation_bar_cubit.dart';
import 'package:roshita/features/home/presentation/views/home_view.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_pause.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_schedule_use_case.dart';
import 'package:roshita/features/medication_reminders/presentation/views/reminder_schedule_view.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/presentation/manager/reminder_form/reminder_form_cubit.dart';
import 'package:roshita/features/medication_reminders/presentation/views/alarm_view.dart';
import 'package:roshita/features/medication_reminders/presentation/views/reminder_form_view.dart';
import 'package:roshita/features/medication_reminders/presentation/views/reminders_view.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/domain/repos/medications_repo/medications_repo.dart';
import 'package:roshita/features/medications/presentation/views/medication_details_view.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:roshita/features/notifications/presentation/manager/inbox/inbox_cubit.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/keep_notifications_fresh.dart';
import 'package:roshita/features/notifications/presentation/manager/notification_preferences/notification_preferences_cubit.dart';
import 'package:roshita/features/notifications/presentation/views/notification_settings_view.dart';
import 'package:roshita/features/notifications/presentation/views/notifications_view.dart';
import 'package:roshita/features/onboarding/domain/entities/user_role.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/onboarding/presentation/manager/onboarding/onboarding_cubit.dart';
import 'package:roshita/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart';
import 'package:roshita/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/medical_profile_view.dart';
import 'package:roshita/features/patient_profile/presentation/views/patient_id_view.dart';
import 'package:roshita/features/patient_profile/presentation/views/profile_setup_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_details.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/usecases/get_prescription_details_use_case.dart';
import 'package:roshita/features/prescriptions/presentation/views/prescription_details_view.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';
import 'package:roshita/features/settings/domain/repos/support_repo/support_repo.dart';
import 'package:roshita/features/settings/presentation/manager/account_settings/account_settings_cubit.dart';
import 'package:roshita/features/settings/presentation/manager/appearance/appearance_cubit.dart';
import 'package:roshita/features/settings/presentation/manager/contact/contact_cubit.dart';
import 'package:roshita/features/settings/presentation/manager/report_issue/report_issue_cubit.dart';
import 'package:roshita/features/settings/presentation/views/about_view.dart';
import 'package:roshita/features/settings/presentation/views/account_settings_view.dart';
import 'package:roshita/features/settings/presentation/views/sessions_view.dart';
import 'package:roshita/features/authentication/domain/entities/account_session.dart';
import 'package:roshita/features/authentication/domain/repos/google_token_source/google_token_source.dart';
import 'package:roshita/features/authentication/presentation/manager/google_sign_up/google_sign_up_cubit.dart';
import 'package:roshita/features/authentication/presentation/manager/link_google/link_google_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/google_sign_up_view.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
import 'package:roshita/features/settings/presentation/views/appearance_view.dart';
import 'package:roshita/features/settings/presentation/views/contact_us_view.dart';
import 'package:roshita/features/settings/presentation/views/faqs_view.dart';
import 'package:roshita/features/settings/presentation/views/help_support_view.dart';
import 'package:roshita/features/settings/presentation/views/report_issue_view.dart';
import 'package:roshita/features/splash/presentation/views/splash_view.dart';

/// Arguments of the screen that asks the user to open an emailed link.
typedef CheckEmailArgs = ({
  String email,
  EmailLinkPurpose purpose,
  bool emailSent,
  bool needsApproval,

  /// Whether an email has just been sent, so another must wait.
  bool justSent,
});

abstract class AppRouter {
  static const splashPath = '/';
  static const onboardingPath = '/onboarding';
  static const loginPath = '/login';
  static const signUpPath = '/sign-up';
  static const forgotPasswordPath = '/forgot-password';
  static const checkEmailPath = '/check-email';
  static const googleSignUpPath = '/google-sign-up';
  static const profileSetupPath = '/profile-setup';
  static const homePath = '/home';
  static const chatPath = '/chat';
  static const patientIdPath = '/patient-id';
  static const searchPath = '/search';

  /// Not under the pharmacist's own paths: this is a patient's screen.
  static const myPharmacistsPath = '/my-pharmacists';
  static const medicalProfilePath = '/medical-profile';
  static const notificationSettingsPath = '/notification-settings';
  static const accountSettingsPath = '/account-settings';
  static const sessionsPath = '/account-settings/sessions';
  static const appearancePath = '/appearance';
  static const helpSupportPath = '/help-support';
  static const faqsPath = '/help-support/faqs';
  static const contactUsPath = '/help-support/contact-us';
  static const reportIssuePath = '/help-support/report-issue';
  static const aboutPath = '/about';
  static const notificationsPath = '/notifications';
  static const remindersPath = '/reminders';
  static const newReminderPath = '/reminders/new';
  static const alarmPath = '/alarm';

  static String reminderPath(String id) => '/reminders/$id';
  static String reminderSchedulePath(String id) => '/reminders/$id/schedule';
  static String medicationPath(String id) => '/medications/$id';
  static const _drugPrefix = '/drugs/';

  /// What the drug database says about a drug, for any role.
  static String drugPath(String drugBankId) =>
      '$_drugPrefix${Uri.encodeComponent(drugBankId)}';
  static String prescriptionPath(String id) => '/prescriptions/$id';
  static String prescriptionSafetyPath(String id) =>
      '/prescriptions/$id/safety';

  static const _publicPaths = {
    splashPath,
    onboardingPath,
    loginPath,
    signUpPath,
    forgotPasswordPath,
    checkEmailPath,
    googleSignUpPath,
  };

  /// What a home's bell reads.
  static LoadCubit<NotificationFeed> inboxCubit() =>
      LoadCubit<NotificationFeed>(loader: getIt<GetNotificationsUseCase>().call)
        ..load();

  /// Where the app goes once the splash animation has finished.
  static String startLocation() {
    if (getIt<AuthRepo>().currentUser != null) return signedInLocation();
    // Onboarding is for the first use of the app only.
    return getIt<OnboardingRepo>().isCompleted ? loginPath : onboardingPath;
  }

  /// Patients finish their medical profile before reaching the home screen.
  /// Pharmacists have their own home; the server lets them log in only once
  /// an administrator approved them.
  static String signedInLocation() {
    final user = getIt<AuthRepo>().currentUser!;
    if (user.isAdmin) return AdminRoutes.homePath;
    if (user.isProfessional) return PharmacistRoutes.homePath;
    return user.hasProfile ? homePath : profileSetupPath;
  }

  /// The inbox and the settings pages, which are open to every role.
  static const _sharedPaths = {
    notificationsPath,
    notificationSettingsPath,
    accountSettingsPath,
    sessionsPath,
    appearancePath,
    helpSupportPath,
    faqsPath,
    contactUsPath,
    reportIssuePath,
    aboutPath,
  };

  /// Keeps each role on its own screens. This guards navigation only: the
  /// server enforces the same rules.
  static String? _redirectFor(AppUser user, String path) {
    if (_sharedPaths.contains(path) || path.startsWith(_drugPrefix)) {
      return null;
    }
    final area = path.startsWith(PharmacistRoutes.prefix)
        ? UserRole.pharmacist
        : path.startsWith(AdminRoutes.prefix)
        ? UserRole.admin
        : null;

    if (user.isAdmin) {
      return area == UserRole.admin ? null : AdminRoutes.homePath;
    }
    if (!user.isProfessional) {
      return area != null ? signedInLocation() : null;
    }
    if (!user.hasClinicalAccess) return loginPath;
    return area == user.role ? null : signedInLocation();
  }

  static GoRouter createRouter({String initialLocation = splashPath}) {
    return GoRouter(
      initialLocation: initialLocation,
      redirect: (context, state) {
        final path = state.uri.path;
        if (_publicPaths.contains(path)) return null;
        final user = getIt<AuthRepo>().currentUser;
        return user == null ? loginPath : _redirectFor(user, path);
      },
      routes: [
        ..._entryRoutes,
        ..._authRoutes,
        ..._patientRoutes,
        ..._settings,
        ...PharmacistRoutes.routes,
        ...AdminRoutes.routes,
      ],
    );
  }

  static void _onAuthenticated(BuildContext context) {
    context.read<SessionCubit>().refresh();
    context.go(signedInLocation());
  }

  static List<RouteBase> get _entryRoutes => [
    GoRoute(
      path: splashPath,
      builder: (context, _) =>
          SplashView(onCompleted: () => context.go(startLocation())),
    ),
    GoRoute(
      path: onboardingPath,
      builder: (context, _) => BlocProvider(
        create: (_) => OnboardingCubit(onboardingRepo: getIt()),
        child: OnboardingView(onFinished: () => context.go(loginPath)),
      ),
    ),
  ];

  static List<RouteBase> get _authRoutes => [
    GoRoute(
      path: loginPath,
      builder: (context, _) => BlocProvider(
        create: (_) =>
            LoginCubit(loginUseCase: getIt(), googleAccountUseCase: getIt()),
        child: LoginView(
          onAuthenticated: () => _onAuthenticated(context),
          showGoogle: getIt<GoogleTokenSource>().isAvailable,
        ),
      ),
    ),
    GoRoute(
      path: googleSignUpPath,
      builder: (context, state) => BlocProvider(
        create: (_) => GoogleSignUpCubit(googleAccountUseCase: getIt()),
        child: GoogleSignUpView(
          // `true` in `extra` opens at the licence details.
          startAtLicence: state.extra == true,
          // A role in `extra` was chosen on the sign up screen, so the Google
          // account picker opens at once.
          startRole: switch (state.extra) {
            final UserRole role when role.canSignUp => role,
            _ => null,
          },
          onAuthenticated: () => _onAuthenticated(context),
          onCheckEmail: (registration) => context.go(
            checkEmailPath,
            extra: (
              email: registration.email,
              purpose: EmailLinkPurpose.verification,
              emailSent: registration.verificationEmailSent,
              needsApproval: false,
              justSent: registration.verificationEmailSent,
            ),
          ),
          onAwaitingApproval: () {
            context
              ..showMessage(context.l10n.googleAwaitingApproval)
              ..go(loginPath);
          },
        ),
      ),
    ),
    GoRoute(
      path: signUpPath,
      builder: (context, state) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SignUpCubit(registerUseCase: getIt())),
          BlocProvider(
            create: (_) =>
                ProfessionalSignUpCubit(registerProfessionalUseCase: getIt()),
          ),
        ],
        child: SignUpView(
          showGoogle: getIt<GoogleTokenSource>().isAvailable,
          // The Google account is made for the kind of account chosen here.
          onGoogleSignUp: (role) => context.push(googleSignUpPath, extra: role),
          // A role in `extra` opens the form with it already chosen.
          initialRole: switch (state.extra) {
            final UserRole role when role.canSignUp => role,
            _ => UserRole.patient,
          },
          onRegistered: (registration) => context.go(
            checkEmailPath,
            extra: (
              email: registration.email,
              purpose: EmailLinkPurpose.verification,
              emailSent: registration.verificationEmailSent,
              needsApproval: registration.needsApproval,
              justSent: registration.verificationEmailSent,
            ),
          ),
        ),
      ),
    ),
    GoRoute(
      path: forgotPasswordPath,
      builder: (_, _) => BlocProvider(
        create: (_) =>
            ForgotPasswordCubit(requestPasswordResetUseCase: getIt()),
        child: const ForgotPasswordView(),
      ),
    ),
    GoRoute(
      path: checkEmailPath,
      redirect: (_, state) => state.extra is CheckEmailArgs ? null : loginPath,
      builder: (context, state) {
        final args = state.extra! as CheckEmailArgs;
        final isReset = args.purpose == EmailLinkPurpose.passwordReset;
        return BlocProvider(
          lazy: false,
          create: (_) => ResendTimerCubit(
            send: isReset
                ? getIt<RequestPasswordResetUseCase>().call
                : getIt<ResendVerificationUseCase>().call,
            startCoolingDown: args.justSent,
          ),
          child: CheckEmailView(
            email: args.email,
            purpose: args.purpose,
            emailSent: args.emailSent,
            needsApproval: args.needsApproval,
            onLogIn: () => context.go(loginPath),
          ),
        );
      },
    ),
  ];

  static List<RouteBase> get _patientRoutes => [
    GoRoute(
      path: searchPath,
      builder: (_, state) => BlocProvider(
        create: (_) => SearchCubit(
          roleSearchUseCase: getIt<PatientSearchUseCase>(),
          initialScope: state.extra is SearchScope
              ? state.extra! as SearchScope
              : null,
          // Each tab searches what it shows: prescriptions alone, or the
          // medications and the drug database.
          only: switch (state.extra) {
            SearchScope.prescriptions => const [SearchScope.prescriptions],
            SearchScope.medications || SearchScope.drugs => const [
              SearchScope.medications,
              SearchScope.drugs,
            ],
            _ => null,
          },
        )..start(),
        child: const PatientSearchView(),
      ),
    ),
    GoRoute(
      path: profileSetupPath,
      builder: (context, state) {
        // A step in `extra` edits that section of a finished profile.
        final editStep = state.extra is ProfileStep
            ? state.extra! as ProfileStep
            : null;
        return BlocProvider(
          create: (_) => ProfileSetupCubit(
            patientProfileRepo: getIt(),
            saveProfileUseCase: getIt(),
            editStep: editStep,
          )..load(),
          child: ProfileSetupView(
            onFinished: () {
              context.read<SessionCubit>().refresh();
              editStep == null
                  ? context.go(homePath)
                  : context.canPop()
                  ? context.pop()
                  : context.go(homePath);
            },
          ),
        );
      },
    ),
    GoRoute(
      path: homePath,
      builder: (_, state) => RepositoryProvider<AnswerAlarmUseCase>.value(
        value: getIt(),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              // A tab in `extra` opens the shell on that tab.
              create: (_) => NavigationBarCubit(
                state.extra is HomeTab ? state.extra! as HomeTab : HomeTab.home,
              ),
            ),
            BlocProvider(
              create: (_) => LoadCubit<DashboardSummary>(
                loader: () => getIt<GetDashboardUseCase>()(),
              )..load(),
            ),
            BlocProvider(
              lazy: false,
              create: (_) => LoadCubit<List<Prescription>>(
                loader: getIt<PrescriptionsRepo>().getPrescriptions,
              )..load(),
            ),
            BlocProvider(
              lazy: false,
              create: (_) => LoadCubit<List<Medication>>(
                loader: getIt<MedicationsRepo>().getMedications,
              )..load(),
            ),
            BlocProvider(create: (_) => inboxCubit()),
          ],
          child: KeepNotificationsFresh(
            homePath: homePath,
            pushes: getIt<PushRegistrar>().received,
            child: const HomeView(),
          ),
        ),
      ),
    ),
    GoRoute(
      path: medicationPath(':medicationId'),
      builder: (_, state) {
        final id = state.pathParameters['medicationId']!;
        return BlocProvider(
          // Another address must not keep the previous record on screen.
          key: ValueKey(state.uri),
          create: (_) => LoadCubit<Medication>(
            loader: () => getIt<MedicationsRepo>().getMedication(id),
          )..load(),
          child: const MedicationDetailsView(),
        );
      },
    ),
    GoRoute(
      path: prescriptionPath(':prescriptionId'),
      builder: (_, state) {
        final id = state.pathParameters['prescriptionId']!;
        return BlocProvider(
          key: ValueKey(state.uri),
          create: (_) => LoadCubit<PrescriptionDetails>(
            loader: () => getIt<GetPrescriptionDetailsUseCase>()(id),
          )..load(),
          child: const PrescriptionDetailsView(),
        );
      },
    ),
    GoRoute(
      path: prescriptionSafetyPath(':prescriptionId'),
      builder: (context, state) {
        final id = state.pathParameters['prescriptionId']!;
        return BlocProvider(
          key: ValueKey(state.uri),
          create: (_) => LoadCubit<SafetyAnalysis>(
            loader: () => getIt<SafetyAnalysisRepo>().analyze(id),
          )..load(),
          child: Builder(
            builder: (context) => SafetyAnalysisView(
              onBack: () => context.popOrGo(prescriptionPath(id)),
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: chatPath,
      builder: (context, _) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ChatCubit(assistantRepo: getIt())),
          BlocProvider(
            create: (_) => LoadCubit<List<ChatConversation>>(
              loader: getIt<AssistantRepo>().getConversations,
            ),
          ),
        ],
        child: const ChatView(),
      ),
    ),
    GoRoute(
      path: patientIdPath,
      builder: (_, _) => BlocProvider(
        create: (_) => LoadCubit<String>(
          loader: getIt<PharmacistAccessRepo>().getPharmacyCode,
        )..load(),
        child: PatientIdView(
          patientId: getIt<AuthRepo>().currentUser?.patientId ?? '',
        ),
      ),
    ),
    GoRoute(
      path: myPharmacistsPath,
      builder: (_, _) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => LoadCubit<PharmacistAccessList>(
              loader: getIt<PharmacistAccessRepo>().getAccess,
            )..load(),
          ),
          BlocProvider(create: (_) => ActionCubit()),
        ],
        child: PharmacistAccessView(access: getIt()),
      ),
    ),
    GoRoute(
      path: medicalProfilePath,
      builder: (_, _) => BlocProvider(
        create: (_) => LoadCubit<MedicalProfile>(
          loader: getIt<PatientProfileRepo>().getProfile,
        )..load(),
        child: const MedicalProfileView(),
      ),
    ),
    GoRoute(
      path: remindersPath,
      builder: (_, _) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => LoadCubit<List<Reminder>>(
              loader: getIt<RemindersRepo>().getReminders,
            )..load(),
          ),
          BlocProvider(
            create: (_) => LoadCubit<ReminderPause>(
              loader: getIt<RemindersRepo>().getPause,
            )..load(),
          ),
        ],
        child: RemindersView(
          save: getIt(),
          setPause: getIt(),
          preferences: getIt(),
        ),
      ),
    ),
    GoRoute(
      path: alarmPath,
      redirect: (_, state) => state.extra is AlarmEvent ? null : remindersPath,
      builder: (context, state) => AlarmView(
        event: state.extra! as AlarmEvent,
        answer: getIt(),
        nextDoses: getIt(),
        onClose: () => context.popOrGo(homePath),
      ),
    ),
    GoRoute(
      path: newReminderPath,
      builder: (_, state) => BlocProvider(
        create: (_) => ReminderFormCubit(
          saveReminderUseCase: getIt(),
          deleteReminderUseCase: getIt(),
        ),
        // A draft in `extra` starts the form from a medication.
        child: ReminderFormView(
          initial: state.extra is Reminder
              ? state.extra! as Reminder
              : const Reminder(id: '', medication: '', enabled: true),
        ),
      ),
    ),
    GoRoute(
      path: reminderSchedulePath(':reminderId'),
      builder: (_, state) {
        final id = state.pathParameters['reminderId']!;
        return BlocProvider(
          key: ValueKey(state.uri),
          create: (_) => LoadCubit<ReminderSchedule>(
            loader: () => getIt<GetReminderScheduleUseCase>()(id),
          )..load(),
          child: const ReminderScheduleView(),
        );
      },
    ),
    GoRoute(
      path: reminderPath(':reminderId'),
      builder: (_, state) {
        final id = state.pathParameters['reminderId']!;
        return MultiBlocProvider(
          key: ValueKey(state.uri),
          providers: [
            BlocProvider(
              create: (_) => LoadCubit<Reminder>(
                loader: () => getIt<GetReminderUseCase>()(id),
              )..load(),
            ),
            BlocProvider(
              create: (_) => ReminderFormCubit(
                saveReminderUseCase: getIt(),
                deleteReminderUseCase: getIt(),
              ),
            ),
          ],
          child: LoadStateView<Reminder>(
            builder: (_, reminder) => ReminderFormView(initial: reminder),
          ),
        );
      },
    ),
  ];

  static List<RouteBase> get _settings => [
    GoRoute(
      path: '$_drugPrefix:drugBankId',
      builder: (context, state) {
        final id = state.pathParameters['drugBankId']!;
        return BlocProvider(
          key: ValueKey(state.uri),
          create: (_) => LoadCubit<DrugDetails>(
            loader: () => getIt<DrugCatalogRepo>().getDetails(id),
          )..load(),
          child: Builder(
            builder: (context) =>
                DrugInfoView(onBack: () => context.popOrGo(signedInLocation())),
          ),
        );
      },
    ),
    GoRoute(
      path: notificationsPath,
      builder: (_, _) => BlocProvider(
        create: (_) => InboxCubit(
          getNotificationsUseCase: getIt(),
          updateNotificationsUseCase: getIt(),
        )..load(),
        // The load state view looks the feed up by its general type.
        child: Builder(
          builder: (context) => BlocProvider<LoadCubit<NotificationFeed>>.value(
            value: context.read<InboxCubit>(),
            child: const NotificationsView(),
          ),
        ),
      ),
    ),
    GoRoute(
      path: notificationSettingsPath,
      builder: (_, _) => BlocProvider(
        create: (_) => NotificationPreferencesCubit(
          notificationPreferencesRepo: getIt(),
          syncRemindersUseCase: getIt(),
        ),
        child: const NotificationSettingsView(),
      ),
    ),
    GoRoute(
      path: accountSettingsPath,
      builder: (_, _) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AccountSettingsCubit(updateAccountUseCase: getIt()),
          ),
          BlocProvider(
            create: (_) => LinkGoogleCubit(googleAccountUseCase: getIt()),
          ),
        ],
        child: AccountSettingsView(
          showGoogle: getIt<GoogleTokenSource>().isAvailable,
        ),
      ),
    ),
    GoRoute(
      path: sessionsPath,
      builder: (_, _) => BlocProvider(
        create: (_) => LoadCubit<List<AccountSession>>(
          loader: getIt<AuthRepo>().getSessions,
        )..load(),
        child: SessionsView(authRepo: getIt()),
      ),
    ),
    GoRoute(path: appearancePath, builder: (_, _) => const AppearanceView()),
    GoRoute(path: helpSupportPath, builder: (_, _) => const HelpSupportView()),
    GoRoute(
      path: faqsPath,
      builder: (_, _) => BlocProvider(
        create: (context) {
          final language = context.read<AppearanceCubit>().state.language;
          return LoadCubit<List<FaqCategory>>(
            loader: () => getIt<SupportRepo>().getFaqs(language),
          )..load();
        },
        child: const FaqsView(),
      ),
    ),
    GoRoute(
      path: contactUsPath,
      builder: (_, _) => BlocProvider(
        create: (_) => ContactCubit(sendContactMessageUseCase: getIt()),
        child: const ContactUsView(),
      ),
    ),
    GoRoute(
      path: reportIssuePath,
      builder: (_, _) => BlocProvider(
        create: (_) => ReportIssueCubit(reportIssueUseCase: getIt()),
        child: const ReportIssueView(),
      ),
    ),
    GoRoute(path: aboutPath, builder: (_, _) => const AboutView()),
  ];
}
