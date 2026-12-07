import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/repos/announcements_repo/announcements_repo.dart';
import 'package:roshita/features/admin/presentation/views/announcement_detail_view.dart';
import 'package:roshita/features/admin/presentation/views/announcements_view.dart';
import 'package:roshita/features/admin/presentation/views/new_announcement_view.dart';
import 'package:roshita/features/admin/presentation/views/user_detail_view.dart';
import 'package:roshita/features/admin/presentation/views/erasure_view.dart';
import 'package:roshita/features/admin/presentation/views/audit_log_view.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/entities/audit_entry.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/admin/presentation/views/erasure_detail_view.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_requests_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_erasure_request_use_case.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicants_use_case.dart';
import 'package:roshita/features/admin/domain/usecases/get_applicant_use_case.dart';
import 'package:roshita/features/admin/presentation/manager/admin_tab/admin_tab_cubit.dart';
import 'package:roshita/features/admin/presentation/views/admin_home_view.dart';
import 'package:roshita/features/admin/presentation/views/applicant_review_view.dart';

/// The administrator's paths and screens.
abstract class AdminRoutes {
  static const prefix = '/admin/';

  static const homePath = '${prefix}home';

  static String applicantPath(String id) => '${prefix}applicants/$id';
  static const erasuresPath = '${prefix}erasures';
  static const auditPath = '${prefix}audit';
  static const announcementsPath = '${prefix}announcements';
  static const announcePath = '${prefix}announce';

  static String announcementPath(String id) => '$announcementsPath/$id';

  static String erasurePath(String id) => '$erasuresPath/$id';
  static String userPath(String id) => '${prefix}users/$id';

  /// A page about one record, read afresh each time it opens.
  static GoRoute _recordRoute<T>(
    String path,
    Future<Either<Failure, T>> Function(String id) load,
    Widget Function() builder,
  ) => GoRoute(
    path: path,
    builder: (_, state) {
      final id = state.pathParameters['id']!;
      return MultiBlocProvider(
        // Another record must not keep this one's details on screen.
        key: ValueKey('${state.pageKey.value} ${state.uri}'),
        providers: [
          BlocProvider(
            create: (_) => LoadCubit<T>(loader: () => load(id))..load(),
          ),
          BlocProvider(create: (_) => ActionCubit()),
        ],
        child: builder(),
      );
    },
  );

  /// A page of the server's list, as the paged cubit reads it.
  static ({List<T> items, bool hasMore}) _asPage<T>(ResultPage<T> page) =>
      (items: page.items, hasMore: page.hasMore);

  static List<RouteBase> get routes => [
    GoRoute(
      path: homePath,
      builder: (_, _) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AdminTabCubit()),
          BlocProvider(
            create: (_) => LoadCubit<List<LicenceApplicant>>(
              loader: getIt<GetApplicantsUseCase>().call,
            )..load(),
          ),
          BlocProvider(
            create: (_) => LoadCubit<AdminDashboard>(
              loader: getIt<AdminPanelRepo>().getDashboard,
            )..load(),
          ),
          BlocProvider(
            create: (_) => PagedCubit<ManagedUser, UserFilter>(
              filter: const UserFilter(),
              loader: (filter, page) async =>
                  (await getIt<AdminPanelRepo>().getUsers(
                    filter,
                    page,
                  )).map(_asPage),
            )..load(),
          ),
        ],
        child: const AdminHomeView(),
      ),
    ),
    GoRoute(
      path: erasuresPath,
      builder: (_, _) => BlocProvider(
        create: (_) => LoadCubit<List<ErasureRequest>>(
          loader: getIt<GetErasureRequestsUseCase>().call,
        )..load(),
        child: const ErasureView(),
      ),
    ),
    GoRoute(
      path: auditPath,
      builder: (_, _) => BlocProvider(
        create: (_) => PagedCubit<AuditEntry, String?>(
          filter: null,
          loader: (action, page) async =>
              (await getIt<AdminPanelRepo>().getAuditLog(
                action,
                page,
              )).map(_asPage),
        )..load(),
        child: const AuditLogView(),
      ),
    ),
    GoRoute(
      path: announcementsPath,
      builder: (_, _) => BlocProvider(
        create: (_) =>
            PagedCubit<Announcement, Object?>(
              filter: null,
              loader: (_, page) async => (await getIt<AnnouncementsRepo>()
                  .getHistory(page)).map(_asPage),
            )..load(),
        child: const AnnouncementsView(),
      ),
    ),
    GoRoute(
      path: announcePath,
      builder: (_, _) => BlocProvider(
        create: (_) => ActionCubit(),
        child: NewAnnouncementView(send: getIt(), users: getIt()),
      ),
    ),
    _recordRoute<AnnouncementDelivery>(
      announcementPath(':id'),
      (id) => getIt<AnnouncementsRepo>().getDelivery(id),
      () => const AnnouncementDetailView(),
    ),
    _recordRoute<ManagedUserDetails>(
      userPath(':id'),
      (id) => getIt<AdminPanelRepo>().getUser(id),
      () => UserDetailView(manage: getIt()),
    ),
    _recordRoute<LicenceApplicant>(
      applicantPath(':id'),
      (id) => getIt<GetApplicantUseCase>()(id),
      () => ApplicantReviewView(review: getIt()),
    ),
    _recordRoute<ErasureRequest>(
      erasurePath(':id'),
      (id) => getIt<GetErasureRequestUseCase>()(id),
      () => ErasureDetailView(erase: getIt()),
    ),
  ];
}
