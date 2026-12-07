import 'package:roshita/core/widgets/tab_switcher.dart';
import 'package:roshita/core/widgets/swipe_between_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/paged/paged_cubit.dart';
import 'package:roshita/features/admin/domain/entities/admin_dashboard.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/presentation/views/dashboard_view.dart';
import 'package:roshita/features/admin/presentation/views/users_view.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/app_navigation_item.dart';
import 'package:roshita/core/widgets/app_navigation_bar.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/refresh_on_return.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/presentation/manager/admin_tab/admin_tab_cubit.dart';
import 'package:roshita/features/admin/presentation/views/admin_profile_view.dart';
import 'package:roshita/features/admin/presentation/views/verification_queue_view.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';

/// The administrator's shell.
class AdminHomeView extends StatelessWidget {
  const AdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshOnReturn(
      path: AdminRoutes.homePath,
      onReturn: () => _refresh(context, context.read<AdminTabCubit>().state),
      child: AdminTheme(
        child: BlocBuilder<AdminTabCubit, AdminTab>(builder: _buildShell),
      ),
    );
  }

  /// Pages above the shell, and its own tabs, change what the lists show.
  void _refresh(BuildContext context, AdminTab tab) {
    switch (tab) {
      case AdminTab.dashboard:
        context.read<LoadCubit<AdminDashboard>>().load();
      case AdminTab.users:
        context.read<PagedCubit<ManagedUser, UserFilter>>().load();
      case AdminTab.verify:
        context.read<LoadCubit<List<LicenceApplicant>>>().load();
      case AdminTab.more:
        break;
    }
  }

  Widget _buildShell(BuildContext context, AdminTab tab) {
    final l10n = context.l10n;
    final cubit = context.read<AdminTabCubit>();
    AppNavigationItem<AdminTab> item(
      AdminTab tab,
      AppIconData icon,
      String label,
    ) => AppNavigationItem(value: tab, icon: icon, label: label);

    void select(AdminTab next) {
      cubit.navigate(next);
      // The server may have new work since the tab was last shown.
      _refresh(context, next);
    }

    return PopScope(
      canPop: tab == AdminTab.dashboard,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) cubit.navigate(AdminTab.dashboard);
      },
      child: SwipeBetweenTabs<AdminTab>(
        tabs: AdminTab.values,
        current: tab,
        onSelected: select,
        child: AppScaffold(
          bottomNavigationBar: AppNavigationBar<AdminTab>(
            current: tab,
            onSelected: select,
            items: [
              item(
                AdminTab.dashboard,
                const AppIconData(Icons.dashboard_outlined),
                l10n.navDashboard,
              ),
              item(
                AdminTab.users,
                const AppIconData(Icons.people_outline),
                l10n.navUsers,
              ),
              item(
                AdminTab.verify,
                const AppIconData(Icons.verified_user_outlined),
                l10n.navVerify,
              ),
              item(
                AdminTab.more,
                const AppIconData(Icons.more_horiz),
                l10n.navMore,
              ),
            ],
          ),
          body: TabSwitcher<AdminTab>(
            tabs: AdminTab.values,
            current: tab,
            child: switch (tab) {
              AdminTab.dashboard => DashboardView(
                onShowVerification: () => select(AdminTab.verify),
              ),
              AdminTab.users => const UsersView(),
              AdminTab.verify => const VerificationQueueView(),
              AdminTab.more => const AdminProfileView(),
            },
          ),
        ),
      ),
    );
  }
}
