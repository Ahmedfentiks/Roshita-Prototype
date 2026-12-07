import 'package:get_it/get_it.dart';
import 'package:roshita/features/admin/data/datasource/remote/announcements_remote.dart';
import 'package:roshita/features/admin/data/repos/announcements_repo/announcements_repo_impl.dart';
import 'package:roshita/features/admin/domain/repos/announcements_repo/announcements_repo.dart';
import 'package:roshita/features/admin/domain/usecases/send_announcement_use_case.dart';
import 'package:roshita/features/search/domain/usecases/patient_search_use_case.dart';
import 'package:roshita/features/search/domain/usecases/pharmacist_search_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_next_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_reminder_schedule_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_answered_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/resolve_launch_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/set_reminder_pause_use_case.dart';
import 'package:roshita/features/medications/domain/usecases/compare_drugs_use_case.dart';
import 'package:roshita/features/pharmacist/domain/usecases/refresh_access_requests_use_case.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_requests_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_request_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/erase_walk_in_use_case.dart';
import 'package:roshita/features/admin/domain/repos/erasure_repo/erasure_repo.dart';
import 'package:roshita/features/admin/data/repos/erasure_repo/erasure_repo_impl.dart';
import 'package:roshita/features/admin/data/datasource/remote/admin_remote.dart';
import 'package:roshita/features/admin/data/repos/licence_review_repo/licence_review_repo_impl.dart';
import 'package:roshita/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicants_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicant_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/review_applicant_use_case.dart';
import 'package:roshita/features/ai_assistant/data/datasource/local/assistant_local.dart';
import 'package:roshita/features/ai_assistant/data/datasource/remote/assistant_remote.dart';
import 'package:roshita/features/ai_assistant/data/repos/assistant_repo_impl.dart';
import 'package:roshita/features/ai_assistant/domain/repos/assistant_repo.dart';
import 'package:roshita/features/alternative_medications/data/datasource/remote/alternatives_remote.dart';
import 'package:roshita/features/alternative_medications/data/repos/alternatives_repo_impl.dart';
import 'package:roshita/features/alternative_medications/domain/repos/alternatives_repo.dart';
import 'package:roshita/features/app_status/data/datasource/remote/app_status_remote.dart';
import 'package:roshita/features/app_status/data/repos/app_status_repo/app_status_repo_impl.dart';
import 'package:roshita/features/app_status/domain/repos/app_status_repo/app_status_repo.dart';
import 'package:roshita/features/authentication/data/datasource/remote/api_auth_remote.dart';
import 'package:roshita/features/authentication/data/datasource/local/auth_local.dart';
import 'package:roshita/features/authentication/data/datasource/remote/auth_remote.dart';
import 'package:roshita/features/authentication/data/repos/auth_repo_impl.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';
import 'package:roshita/features/authentication/domain/usecases/delete_account_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/resend_verification_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/request_password_reset_use_case.dart';
import 'package:roshita/features/admin/data/datasource/remote/admin_panel_remote.dart';
import 'package:roshita/features/admin/data/repos/admin_panel_repo/admin_panel_repo_impl.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/domain/usecases/manage_user_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/google_account_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/login_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/register_professional_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/register_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/update_account_use_case.dart';
import 'package:roshita/features/drug_safety/data/datasource/remote/safety_analysis_remote.dart';
import 'package:roshita/features/drug_safety/data/repos/safety_analysis_repo_impl.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';
import 'package:roshita/features/home/domain/usecases/get_dashboard_use_case.dart';
import 'package:roshita/features/medication_reminders/data/datasource/local/reminders_local.dart';
import 'package:roshita/features/medication_reminders/data/repos/reminders_repo/reminders_repo_impl.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/medications/data/datasource/remote/drugs_remote.dart';
import 'package:roshita/features/medications/data/repos/drug_catalog_repo/drug_catalog_repo_impl.dart';
import 'package:roshita/features/medications/data/repos/medications_repo/medications_repo_impl.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/medications/domain/repos/medications_repo/medications_repo.dart';
import 'package:roshita/features/notifications/domain/repos/notice_shower/notice_shower.dart';
import 'package:roshita/features/notifications/data/datasource/local/notification_marks_local.dart';
import 'package:roshita/features/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:roshita/features/notifications/domain/usecases/patient_events.dart';
import 'package:roshita/features/notifications/domain/usecases/pharmacist_events.dart';
import 'package:roshita/features/notifications/domain/usecases/update_notifications_use_case.dart';
import 'package:roshita/features/notifications/data/datasource/local/notification_preferences_local.dart';
import 'package:roshita/features/notifications/data/repos/notification_preferences_repo/notification_preferences_repo_impl.dart';
import 'package:roshita/features/notifications/data/repos/notifications_repo/notifications_repo_impl.dart';
import 'package:roshita/features/authentication/data/datasource/local/google_sign_in_identity.dart';
import 'package:roshita/features/authentication/domain/repos/google_token_source/google_token_source.dart';
import 'package:roshita/features/notifications/data/datasource/remote/notifications_remote.dart';
import 'package:roshita/features/notifications/data/repos/push_registrar/firebase_push_registrar.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
import 'package:roshita/features/notifications/data/repos/inbox_repo/inbox_repo_impl.dart';
import 'package:roshita/features/notifications/domain/repos/inbox_repo/inbox_repo.dart';
import 'package:roshita/features/notifications/domain/usecases/server_notifications.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';
import 'package:roshita/features/notifications/domain/repos/notifications_repo/notifications_repo.dart';
import 'package:roshita/features/onboarding/data/datasource/local/onboarding_local.dart';
import 'package:roshita/features/onboarding/data/repos/onboarding_repo_impl.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
import 'package:roshita/features/patient_profile/data/datasource/remote/patient_profile_remote.dart';
import 'package:roshita/features/patient_profile/data/repos/patient_profile_repo/patient_profile_repo_impl.dart';
import 'package:roshita/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart';
import 'package:roshita/features/patient_profile/domain/usecases/save_profile_use_case.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';
import 'package:roshita/features/patient_profile/data/datasource/remote/pharmacist_access_remote.dart';
import 'package:roshita/features/patient_profile/data/repos/pharmacist_access_repo/pharmacist_access_repo_impl.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';
import 'package:roshita/features/pharmacist/data/datasource/remote/pharmacist_remote.dart';
import 'package:roshita/features/pharmacist/data/repos/pharmacist_repo_impl.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';
import 'package:roshita/features/pharmacist/domain/usecases/find_patient_use_case.dart';
import 'package:roshita/features/pharmacist/domain/usecases/request_patient_access_use_case.dart';
import 'package:roshita/features/prescriptions/data/datasource/remote/prescriptions_remote.dart';
import 'package:roshita/features/prescriptions/data/repos/prescriptions_repo_impl.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/usecases/get_prescription_details_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/record_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/open_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/cancel_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/dispense_use_case.dart';
import 'package:roshita/features/settings/data/datasource/local/faq_local.dart';
import 'package:roshita/features/settings/data/datasource/local/settings_local.dart';
import 'package:roshita/features/settings/data/repos/settings_repo/settings_repo_impl.dart';
import 'package:roshita/features/settings/data/repos/support_repo/support_repo_impl.dart';
import 'package:roshita/features/settings/domain/repos/settings_repo/settings_repo.dart';
import 'package:roshita/features/settings/domain/repos/support_repo/support_repo.dart';
import 'package:roshita/features/settings/domain/usecases/send_contact_message_use_case.dart';
import 'package:roshita/features/settings/domain/usecases/report_issue_use_case.dart';

final getIt = GetIt.instance;

/// Registers the app dependencies against their domain interfaces.
///
/// Everything a server can do goes to the Roshita API through [api]. What the
/// API has no endpoint for stays on the device (reminders, the medications a
/// patient lists, preferences) or shows local samples: the notification inbox,
/// the support forms and the
/// prescription scanner.
///
/// Tests pass their own [api] (with a fake HTTP adapter), [tokens],
/// [scheduler], [photos] and [qrCamera].
void setupServiceLocator(
  KeyValueStore store, {
  required TokenStore tokens,
  required ReminderScheduler scheduler,
  PushRegistrar? push,
  NoticeShower? notices,
  GoogleTokenSource? google,
  ApiClient? api,
  Duration latency = const Duration(milliseconds: 400),
  QrCamera? qrCamera,
}) {
  final client = api ?? ApiClient(tokenStore: tokens);
  getIt
    ..registerSingleton<KeyValueStore>(store)
    ..registerSingleton<TokenStore>(tokens)
    ..registerSingleton<ApiClient>(client)
    ..registerSingleton<AppStatusRepo>(
      AppStatusRepoImpl(
        appStatusRemote: AppStatusRemote(apiClient: client),
        apiClient: client,
      ),
    )
    ..registerSingleton<ReminderScheduler>(scheduler)
    // The phone's scheduler can also put a notification up at once.
    ..registerSingleton<NoticeShower>(
      notices ??
          (scheduler is NoticeShower
              ? scheduler as NoticeShower
              : const SilentNotices()),
    )
    ..registerSingleton<GoogleTokenSource>(google ?? GoogleSignInIdentity())
    // Firebase is not touched until the first sign in asks for it.
    ..registerSingleton<PushRegistrar>(
      push ??
          FirebasePushRegistrar(
            notificationsRemote: NotificationsRemote(apiClient: client),
          ),
    )
    ..registerSingleton<QrCamera>(qrCamera ?? const DeviceQrCamera());
  _registerAccount(store, tokens, client);
  _registerPatient(store, client);
  _registerClinical(client);
  _registerSearch();
  _registerAdmin(client);
  _registerSettings(store, latency);
}

String _userId() => getIt<AuthRepo>().currentUser?.id ?? '';

void _registerAccount(KeyValueStore store, TokenStore tokens, ApiClient api) {
  final remote = ApiAuthRemote(apiClient: api);
  getIt
    ..registerSingleton<AuthRemote>(remote)
    ..registerSingleton<AuthRepo>(
      AuthRepoImpl(
        remote: remote,
        local: AuthLocal(keyValueStore: store),
        tokens: tokens,
        sessionExpired: api.sessionExpired,
        readPushToken: () => getIt<PushRegistrar>().currentToken(),
        google: getIt<GoogleTokenSource>(),
      ),
    )
    ..registerSingleton<OnboardingRepo>(
      OnboardingRepoImpl(
        onboardingLocal: OnboardingLocal(keyValueStore: store),
      ),
    )
    ..registerFactory(() => LoginUseCase(authRepo: getIt()))
    ..registerFactory(() => GoogleAccountUseCase(authRepo: getIt()))
    ..registerFactory(() => RegisterUseCase(authRepo: getIt()))
    ..registerFactory(() => RegisterProfessionalUseCase(authRepo: getIt()))
    ..registerFactory(() => ResendVerificationUseCase(authRepo: getIt()))
    ..registerFactory(() => RequestPasswordResetUseCase(authRepo: getIt()))
    ..registerFactory(() => UpdateAccountUseCase(authRepo: getIt()))
    ..registerFactory(
      () => DeleteAccountUseCase(authRepo: getIt(), remindersRepo: getIt()),
    );
}

void _registerPatient(KeyValueStore store, ApiClient api) {
  getIt
    ..registerSingleton<PatientProfileRepo>(
      PatientProfileRepoImpl(
        patientProfileRemote: PatientProfileRemote(apiClient: api),
      ),
    )
    ..registerFactory(
      () => SaveProfileUseCase(patientProfileRepo: getIt(), authRepo: getIt()),
    )
    ..registerSingleton<PrescriptionsRepo>(
      PrescriptionsRepoImpl(
        prescriptionsRemote: PrescriptionsRemote(apiClient: api),
      ),
    )
    ..registerSingleton<MedicationsRepo>(
      MedicationsRepoImpl(prescriptionsRepo: getIt()),
    )
    ..registerSingleton<DrugCatalogRepo>(
      DrugCatalogRepoImpl(drugsRemote: DrugsRemote(apiClient: api)),
    )
    ..registerFactory(
      () => GetPrescriptionDetailsUseCase(prescriptionsRepo: getIt()),
    )
    ..registerSingleton<AssistantRepo>(
      AssistantRepoImpl(
        assistantRemote: AssistantRemote(apiClient: api),
        assistantLocal: AssistantLocal(keyValueStore: store),
        authRepo: getIt(),
      ),
    )
    ..registerSingleton<RemindersRepo>(
      RemindersRepoImpl(
        remindersLocal: RemindersLocal(
          keyValueStore: store,
          readOwner: _userId,
        ),
      ),
    )
    ..registerSingleton<NotificationPreferencesRepo>(
      NotificationPreferencesRepoImpl(
        notificationPreferencesLocal: NotificationPreferencesLocal(
          keyValueStore: store,
        ),
      ),
    )
    ..registerFactory(
      () => SyncRemindersUseCase(
        remindersRepo: getIt(),
        reminderScheduler: getIt(),
        notificationPreferencesRepo: getIt(),
      ),
    )
    ..registerFactory(
      () => SaveReminderUseCase(
        remindersRepo: getIt(),
        reminderScheduler: getIt(),
        syncRemindersUseCase: getIt(),
      ),
    )
    ..registerFactory(
      () => DeleteReminderUseCase(
        remindersRepo: getIt(),
        syncRemindersUseCase: getIt(),
      ),
    )
    ..registerFactory(
      () => AnswerAlarmUseCase(
        remindersRepo: getIt(),
        reminderScheduler: getIt(),
      ),
    )
    ..registerFactory(() => GetDosesUseCase(remindersRepo: getIt()))
    ..registerFactory(() => GetReminderUseCase(remindersRepo: getIt()))
    ..registerFactory(() => GetNextDosesUseCase(remindersRepo: getIt()))
    ..registerFactory(() => GetReminderScheduleUseCase(remindersRepo: getIt()))
    ..registerFactory(() => GetAnsweredDosesUseCase(remindersRepo: getIt()))
    ..registerFactory(() => ResolveLaunchAlarmUseCase(remindersRepo: getIt()))
    ..registerFactory(
      () => SetReminderPauseUseCase(
        remindersRepo: getIt(),
        syncRemindersUseCase: getIt(),
      ),
    )
    ..registerFactory(() => CompareDrugsUseCase(drugCatalogRepo: getIt()))
    // The API has no inbox: it is put together from what the server lists,
    // and only what has been read or removed is kept here.
    ..registerSingleton<NotificationsRepo>(
      NotificationsRepoImpl(
        notificationMarksLocal: NotificationMarksLocal(keyValueStore: store),
      ),
    )
    // The server keeps an inbox of its own. Where it does not (an older
    // server), the inbox is put together as before.
    ..registerSingleton(NotificationsRemote(apiClient: api))
    ..registerSingleton<InboxRepo>(
      InboxRepoImpl(
        notificationsRemote: getIt(),
        keyValueStore: getIt(),
        owner: _userId,
      ),
    )
    ..registerFactory(
      () => UpdateNotificationsUseCase(
        authRepo: getIt(),
        notificationsRepo: getIt(),
        inboxRepo: getIt(),
      ),
    )
    ..registerFactory(
      () => GetNotificationsUseCase(
        authRepo: getIt(),
        notificationsRepo: getIt(),
        patientEvents: FirstReadableSource(
          primary: ServerNotifications(inboxRepo: getIt()),
          fallback: PatientEvents(
            pharmacistAccessRepo: getIt(),
            prescriptionsRepo: getIt(),
          ),
        ),
        pharmacistEvents: FirstReadableSource(
          primary: ServerNotifications(inboxRepo: getIt()),
          fallback: PharmacistEvents(pharmacistRepo: getIt()),
        ),
      ),
    )
    ..registerFactory(
      () => GetDashboardUseCase(
        getDosesUseCase: getIt(),
        prescriptionsRepo: getIt(),
        remindersRepo: getIt(),
      ),
    );
}

void _registerClinical(ApiClient api) {
  getIt
    ..registerSingleton<SafetyAnalysisRepo>(
      SafetyAnalysisRepoImpl(
        safetyAnalysisRemote: SafetyAnalysisRemote(apiClient: api),
      ),
    )
    ..registerSingleton<PharmacistAccessRepo>(
      PharmacistAccessRepoImpl(
        pharmacistAccessRemote: PharmacistAccessRemote(apiClient: api),
      ),
    )
    ..registerSingleton<PharmacistRepo>(
      PharmacistRepoImpl(pharmacistRemote: PharmacistRemote(apiClient: api)),
    )
    ..registerSingleton<AlternativesRepo>(
      AlternativesRepoImpl(
        alternativesRemote: AlternativesRemote(apiClient: api),
      ),
    )
    ..registerFactory(
      () => RecordPrescriptionUseCase(prescriptionsRepo: getIt()),
    )
    ..registerFactory(() => OpenPrescriptionUseCase(prescriptionsRepo: getIt()))
    ..registerLazySingleton(() => PatientSessionMemory(authRepo: getIt()))
    ..registerFactory(
      () => FindPatientUseCase(
        pharmacistRepo: getIt(),
        patientSessionMemory: getIt(),
      ),
    )
    ..registerFactory(
      () => RefreshAccessRequestsUseCase(
        pharmacistRepo: getIt(),
        patientSessionMemory: getIt(),
      ),
    )
    ..registerFactory(
      () => RequestPatientAccessUseCase(
        pharmacistRepo: getIt(),
        patientSessionMemory: getIt(),
      ),
    )
    ..registerFactory(
      () => CancelPrescriptionUseCase(prescriptionsRepo: getIt()),
    )
    ..registerFactory(() => DispenseUseCase(prescriptionsRepo: getIt()));
}

/// A new search per screen: each keeps the lists it has read.
void _registerSearch() {
  getIt
    ..registerFactory(
      () => PatientSearchUseCase(
        prescriptionsRepo: getIt(),
        medicationsRepo: getIt(),
        drugCatalogRepo: getIt(),
      ),
    )
    ..registerFactory(
      () => PharmacistSearchUseCase(
        pharmacistRepo: getIt(),
        prescriptionsRepo: getIt(),
        drugCatalogRepo: getIt(),
      ),
    );
}

void _registerAdmin(ApiClient api) {
  getIt
    ..registerSingleton<LicenceReviewRepo>(
      LicenceReviewRepoImpl(adminRemote: AdminRemote(apiClient: api)),
    )
    ..registerSingleton<AdminPanelRepo>(
      AdminPanelRepoImpl(adminPanelRemote: AdminPanelRemote(apiClient: api)),
    )
    ..registerFactory(() => ManageUserUseCase(adminPanelRepo: getIt()))
    ..registerSingleton<AnnouncementsRepo>(
      AnnouncementsRepoImpl(
        announcementsRemote: AnnouncementsRemote(apiClient: api),
      ),
    )
    ..registerFactory(
      () => SendAnnouncementUseCase(announcementsRepo: getIt()),
    )
    ..registerSingleton<ErasureRepo>(
      ErasureRepoImpl(adminRemote: AdminRemote(apiClient: api)),
    )
    ..registerFactory(
      () => GetApplicantsUseCase(authRepo: getIt(), licenceReviewRepo: getIt()),
    )
    ..registerFactory(
      () => GetApplicantUseCase(authRepo: getIt(), licenceReviewRepo: getIt()),
    )
    ..registerFactory(
      () => ReviewApplicantUseCase(
        getApplicantUseCase: getIt(),
        licenceReviewRepo: getIt(),
      ),
    )
    ..registerFactory(
      () => GetErasureRequestsUseCase(authRepo: getIt(), erasureRepo: getIt()),
    )
    ..registerFactory(
      () => GetErasureRequestUseCase(getErasureRequestsUseCase: getIt()),
    )
    ..registerFactory(
      () => EraseWalkInUseCase(
        getErasureRequestUseCase: getIt(),
        erasureRepo: getIt(),
      ),
    );
}

void _registerSettings(KeyValueStore store, Duration latency) {
  getIt
    ..registerSingleton<SettingsRepo>(
      SettingsRepoImpl(settingsLocal: SettingsLocal(keyValueStore: store)),
    )
    // The support forms have no endpoint: they send nothing.
    ..registerSingleton<SupportRepo>(
      SupportRepoImpl(faqLocal: const FaqLocal(), latency: latency),
    )
    ..registerFactory(() => SendContactMessageUseCase(supportRepo: getIt()))
    ..registerFactory(() => ReportIssueUseCase(supportRepo: getIt()));
}
