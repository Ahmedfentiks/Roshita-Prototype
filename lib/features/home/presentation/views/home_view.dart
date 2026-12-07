import 'package:roshita/core/widgets/tab_switcher.dart';
import 'package:roshita/core/widgets/swipe_between_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/widgets/refresh_when_back.dart';
import 'package:roshita/features/home/domain/entities/dashboard_summary.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/home/presentation/manager/navigation_bar/navigation_bar_cubit.dart';
import 'package:roshita/features/home/presentation/views/widgets/assistant_button.dart';
import 'package:roshita/features/home/presentation/views/widgets/home_navigation_bar.dart';
import 'package:roshita/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:roshita/features/medications/presentation/views/medications_view.dart';
import 'package:roshita/features/patient_profile/presentation/views/profile_view.dart';
import 'package:roshita/features/prescriptions/presentation/views/prescriptions_view.dart';

/// The signed in shell: four tabs above a shared navigation bar.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBarCubit, HomeTab>(
      builder: (context, tab) {
        final cubit = context.read<NavigationBarCubit>();

        // A dose answered from an alarm, a reminder changed, or time away from
        // the app all change today's figures.
        return RefreshWhenBack(
          path: AppRouter.homePath,
          onRefresh: () => context.read<LoadCubit<DashboardSummary>>().load(),
          child: PopScope(
            canPop: tab == HomeTab.home,
            onPopInvokedWithResult: (didPop, _) {
              // The system back button still leads to the home tab.
              if (!didPop) cubit.navigate(HomeTab.home);
            },
            child: SwipeBetweenTabs<HomeTab>(
              tabs: HomeTab.values,
              current: tab,
              onSelected: cubit.navigate,
              child: AppScaffold(
                decoration: switch (tab) {
                  HomeTab.home => BackgroundDecoration.home,
                  HomeTab.profile => BackgroundDecoration.topShape,
                  _ => BackgroundDecoration.none,
                },
                bottomNavigationBar: HomeNavigationBar(
                  current: tab,
                  onSelected: cubit.navigate,
                ),
                floatingActionButton: tab == HomeTab.home
                    ? const AssistantButton()
                    : null,
                floatingActionButtonLocation: const ScreenEdgeFabLocation(),
                body: TabSwitcher<HomeTab>(
                  tabs: HomeTab.values,
                  current: tab,
                  child: switch (tab) {
                    HomeTab.home => const HomeViewBody(),
                    HomeTab.prescriptions => const PrescriptionsView(),
                    HomeTab.medications => const MedicationsView(),
                    HomeTab.profile => const ProfileView(),
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
