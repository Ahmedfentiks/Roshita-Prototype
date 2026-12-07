import 'package:dartz/dartz.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/features/notifications/domain/repos/push_registrar/push_registrar.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/keep_notifications_fresh.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/presentation/manager/search/search_cubit.dart';
import 'package:roshita/features/search/domain/usecases/pharmacist_search_use_case.dart';
import 'package:roshita/features/search/presentation/views/pharmacist_search_view.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/manager/drug_alternatives/drug_alternatives_cubit.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/pharmacist/presentation/views/drug_alternative_results_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/drug_alternatives_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/drug_guide_view.dart';
import 'package:roshita/features/medications/domain/usecases/compare_drugs_use_case.dart';
import 'package:roshita/core/utils/role_routes/clinical_routes.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/pharmacist/domain/helpers/patient_session_memory.dart';
import 'package:roshita/features/pharmacist/domain/usecases/find_patient_use_case.dart';
import 'package:roshita/features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart';
import 'package:roshita/features/pharmacist/domain/usecases/refresh_access_requests_use_case.dart';
import 'package:roshita/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/access_requests_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/alternative_search_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/alternative_compare_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/dispensed_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/lookup_patient_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/open_prescription_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/patient_access_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/patient_profile_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_home_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_safety_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_alert_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/scan_access_code_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/presentation/manager/prescription_form/prescription_form_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/manager/open_prescription/open_prescription_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/prescription_form_view.dart';

/// The pharmacist's paths and screens.
abstract class PharmacistRoutes {
  /// Every pharmacist screen lives under this.
  static const prefix = '/pharmacist/';

  static const homePath = '${prefix}home';
  static const lookupPath = '${prefix}lookup';
  static const scanPatientPath = '${prefix}scan-patient';
  static const accessRequestsPath = '${prefix}access-requests';
  static const openPath = '${prefix}open';
  static const scanCodePath = '${prefix}scan-code';
  static const recordPath = '${prefix}record';
  static const drugAlternativesPath = '${prefix}drug-alternatives';

  /// The alternatives of one drug, opened from the search for it.
  static String drugAlternativesOfPath(String drugBankId) =>
      '$drugAlternativesPath/$drugBankId';
  static const drugGuidePath = '${prefix}drug-guide';
  static const searchPath = '${prefix}search';

  static const _clinical = ClinicalRoutes(
    prefix,
    homePath: homePath,
    dispenses: true,
    // The pharmacist has their own safety report, below.
    showsSafety: false,
    dispensedPath: dispensedPath,
  );

  static String patientPath(String id) =>
      '${prefix}patients/${Uri.encodeComponent(id)}';
  static String accessPath(String id) => '${patientPath(id)}/access';

  static String prescriptionPath(String id) => _clinical.prescriptionPath(id);
  static String safetyPath(String id) => _clinical.safetyPath(id);
  static String dispensePath(String id) => _clinical.dispensePath(id);
  static String dispensedPath(String id) =>
      '${prefix}prescriptions/$id/dispensed';
  static String alertPath(String id) => '${safetyPath(id)}/alert';
  static String alternativeSearchPath(String id) =>
      '${prescriptionPath(id)}/alternative-search';
  static String comparePath(String id, String first, String second) => Uri(
    path: '${prescriptionPath(id)}/compare',
    queryParameters: {'first': first, 'second': second},
  ).toString();


  static String _id(GoRouterState state, [String name = 'prescriptionId']) =>
      state.pathParameters[name]!;

  static LoadCubit<T> _load<T>(Future<Either<Failure, T>> Function() read) =>
      LoadCubit<T>(loader: read)..load();

  static LoadCubit<Prescription> _prescription(String id) =>
      _load(() => getIt<PrescriptionsRepo>().getPrescription(id));

  static List<RouteBase> get routes => [
    ..._homeRoutes,
    ..._patientRoutes,
    ..._prescribingRoutes,
    ..._safetyRoutes,
    ..._drugRoutes,
    ..._clinical.routes,
  ];

  static List<RouteBase> get _homeRoutes => [
    GoRoute(
      path: homePath,
      builder: (_, state) {
        final request = state.extra is PharmacistTabRequest
            ? state.extra! as PharmacistTabRequest
            : null;
        final repo = getIt<PharmacistRepo>();
        // Each list is read when its tab is first shown.
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  PharmacistTabCubit(request?.tab ?? PharmacistTab.home),
            ),
            BlocProvider(
              create: (_) => _load<List<Prescription>>(
                getIt<PrescriptionsRepo>().getCreatedByMe,
              ),
            ),
            BlocProvider(create: (_) => _load(repo.getDashboard)),
            BlocProvider(create: (_) => _load(repo.getApprovedPatients)),
            BlocProvider(create: (_) => AppRouter.inboxCubit()),
          ],
          child: KeepNotificationsFresh(
            homePath: homePath,
            pushes: getIt<PushRegistrar>().received,
            child: PharmacistHomeView(
              request: request,
              requests: () => getIt<PatientSessionMemory>().requests,
              refreshRequests: getIt<RefreshAccessRequestsUseCase>().call,
              pushes: getIt<PushRegistrar>().received,
            ),
          ),
        );
      },
    ),
  ];

  static List<RouteBase> get _patientRoutes => [
    GoRoute(
      path: lookupPath,
      builder: (_, _) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => FindPatientCubit(findPatientUseCase: getIt()),
          ),
          BlocProvider(
            create: (_) =>
                RequestAccessCubit(requestPatientAccessUseCase: getIt()),
          ),
        ],
        child: LookupPatientView(
          recent: () => getIt<PatientSessionMemory>().recent,
        ),
      ),
    ),
    GoRoute(
      path: scanPatientPath,
      builder: (_, _) => ScanAccessCodeView.patient(camera: getIt()),
    ),
    GoRoute(
      path: accessRequestsPath,
      builder: (_, _) => AccessRequestsView(
        requests: () => getIt<PatientSessionMemory>().requests,
        refreshRequests: getIt<RefreshAccessRequestsUseCase>().call,
        pushes: getIt<PushRegistrar>().received,
      ),
    ),
    GoRoute(
      path: '${prefix}patients/:patientId/access',
      builder: (_, state) {
        final id = _id(state, 'patientId');
        return MultiBlocProvider(
          key: ClinicalRoutes.screenKey(state),
          providers: [
            BlocProvider(
              create: (_) => _load(() => getIt<FindPatientUseCase>().byId(id)),
            ),
            BlocProvider(
              create: (_) =>
                  RequestAccessCubit(requestPatientAccessUseCase: getIt()),
            ),
          ],
          child: PatientAccessView(
            requestedAt: (id) =>
                getIt<PatientSessionMemory>().requestFor(id)?.requestedAt,
          ),
        );
      },
    ),
    GoRoute(
      path: '${prefix}patients/:patientId',
      builder: (_, state) {
        final id = _id(state, 'patientId');
        return MultiBlocProvider(
          key: ClinicalRoutes.screenKey(state),
          providers: [
            BlocProvider(
              create: (_) =>
                  _load(() => getIt<PharmacistRepo>().getProfile(id)),
            ),
            BlocProvider(
              create: (_) => _load(
                () => getIt<PharmacistRepo>().getPatientPrescriptions(id),
              ),
            ),
          ],
          child: PatientProfileView(patientId: id),
        );
      },
    ),
  ];

  static List<RouteBase> get _prescribingRoutes => [
    GoRoute(
      path: openPath,
      builder: (_, _) => BlocProvider(
        create: (_) => OpenPrescriptionCubit(openPrescriptionUseCase: getIt()),
        child: const OpenPrescriptionView(),
      ),
    ),
    GoRoute(
      path: scanCodePath,
      builder: (_, _) => ScanAccessCodeView(camera: getIt()),
    ),
    GoRoute(
      path: recordPath,
      builder: (context, state) {
        final found = state.extra is FoundPatient
            ? state.extra! as FoundPatient
            : null;
        return BlocProvider(
          create: (_) => PrescriptionFormCubit(
            recordPrescriptionUseCase: getIt(),
          ),
          child: Builder(
            builder: (context) => PrescriptionFormView(
              linkedPatient: found == null
                  ? null
                  : (id: found.patientId, name: found.fullName),
              onBack: () => context.popOrGo(homePath),
              // The server can only check a prescription it has recorded.
              onCreated: (prescription) {
                final router = GoRouter.of(context);
                router.pushReplacement(prescriptionPath(prescription.id));
                router.push(safetyPath(prescription.id));
              },
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: dispensedPath(':prescriptionId'),
      builder: (_, state) {
        final id = _id(state);
        return BlocProvider(
          key: ClinicalRoutes.screenKey(state),
          create: (_) => _prescription(id),
          child: DispensedView(prescriptionId: id),
        );
      },
    ),
  ];

  static List<RouteBase> get _safetyRoutes => [
    GoRoute(
      path: safetyPath(':prescriptionId'),
      builder: (_, state) {
        final id = _id(state);
        return BlocProvider(
          key: ClinicalRoutes.screenKey(state),
          create: (_) => _load<SafetyAnalysis>(
            () => getIt<SafetyAnalysisRepo>().analyze(id),
          ),
          child: PharmacistSafetyView(prescriptionId: id),
        );
      },
    ),
    GoRoute(
      path: alertPath(':prescriptionId'),
      // An alert is only shown from the report that holds it.
      redirect: (_, state) =>
          state.extra is AlertSelection ? null : safetyPath(_id(state)),
      builder: (_, state) => PharmacistAlertView(
        prescriptionId: _id(state),
        alert: state.extra! as AlertSelection,
      ),
    ),
    GoRoute(
      path: alternativeSearchPath(':prescriptionId'),
      builder: (_, state) => AlternativeSearchView(
        key: ClinicalRoutes.screenKey(state),
        prescriptionId: _id(state),
        minQueryLength: DrugCatalogRepo.minQueryLength,
        search: (query) async =>
            (await getIt<DrugCatalogRepo>().search(query))
                .fold((_) => null, (drugs) => drugs),
      ),
    ),
    GoRoute(
      path: '${prescriptionPath(':prescriptionId')}/compare',
      builder: (_, state) => BlocProvider(
        key: ClinicalRoutes.screenKey(state),
        create: (_) => _load(
          () => getIt<CompareDrugsUseCase>()(
            state.uri.queryParameters['first'] ?? '',
            state.uri.queryParameters['second'] ?? '',
          ),
        ),
        child: AlternativeCompareView(prescriptionId: _id(state)),
      ),
    ),
  ];

  static List<RouteBase> get _drugRoutes => [
    GoRoute(
      path: searchPath,
      builder: (_, state) => BlocProvider(
        create: (_) => SearchCubit(
          roleSearchUseCase: getIt<PharmacistSearchUseCase>(),
          initialScope: state.extra is SearchScope
              ? state.extra! as SearchScope
              : null,
        )..start(),
        child: const PharmacistSearchView(),
      ),
    ),
    GoRoute(
      path: drugAlternativesPath,
      builder: (_, _) => BlocProvider(
        create: (_) => DrugSearchCubit(drugCatalogRepo: getIt()),
        child: const DrugAlternativesView(),
      ),
    ),
    GoRoute(
      path: drugAlternativesOfPath(':id'),
      // The page needs the drug that was chosen, which the search hands over.
      redirect: (_, state) =>
          state.extra is DrugSummary ? null : drugAlternativesPath,
      builder: (_, state) => BlocProvider(
        create: (_) =>
            DrugAlternativesCubit(alternativesRepo: getIt())
              ..choose(state.extra! as DrugSummary),
        child: const DrugAlternativeResultsView(),
      ),
    ),
    GoRoute(
      path: drugGuidePath,
      builder: (_, _) => BlocProvider(
        create: (_) => DrugSearchCubit(drugCatalogRepo: getIt()),
        child: const DrugGuideView(),
      ),
    ),
  ];

}
