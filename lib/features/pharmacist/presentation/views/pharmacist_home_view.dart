import 'package:roshita/core/widgets/tab_switcher.dart';
import 'package:roshita/core/widgets/swipe_between_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/refresh_on_return.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_patients_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_prescriptions_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/access_requests_watcher.dart';
import 'package:roshita/features/pharmacist/presentation/views/pharmacist_dashboard_view.dart';
import 'package:roshita/features/settings/presentation/views/professional_profile_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_navigation_bar.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The pharmacist's shell: four tabs above a shared navigation bar.
class PharmacistHomeView extends StatefulWidget {
  const PharmacistHomeView({
    super.key,
    required this.requests,
    required this.refreshRequests,
    this.pushes,
    this.request,
  });

  /// Read again on each return, so that the home stays current.
  final List<SentAccessRequest> Function() requests;

  /// Asks the server where the waiting requests stand. Gives back whether any
  /// of them changed.
  final Future<bool> Function() refreshRequests;

  /// Fires when the server pushes a notification, which may be the patient's
  /// answer.
  final Stream<void>? pushes;

  /// A tab another screen asked for.
  final PharmacistTabRequest? request;

  @override
  State<PharmacistHomeView> createState() => _PharmacistHomeViewState();
}

class _PharmacistHomeViewState extends State<PharmacistHomeView> {
  @override
  void didUpdateWidget(PharmacistHomeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final request = widget.request;
    if (request != null && !identical(request, oldWidget.request)) {
      context.read<PharmacistTabCubit>().navigate(request.tab);
    }
  }

  Future<void> _refreshRequests() async {
    final changed = await widget.refreshRequests();
    if (changed && mounted) setState(() {});
  }

  /// Pages above the shell change what its tabs show. Only what the open tab
  /// shows is read again.
  void _refresh() {
    switch (context.read<PharmacistTabCubit>().state) {
      case PharmacistTab.home:
        context.read<LoadCubit<List<Prescription>>>().load();
        context.read<LoadCubit<DailyDashboard>>().load();
        context.read<LoadCubit<List<ApprovedPatient>>>().load();
        // Requests may have been sent from a page above.
        _refreshRequests();
        setState(() {});
      case PharmacistTab.patients:
        context.read<LoadCubit<List<ApprovedPatient>>>().load();
      case PharmacistTab.prescriptions:
        context.read<LoadCubit<List<Prescription>>>().load();
      case PharmacistTab.profile:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshOnReturn(
      path: PharmacistRoutes.homePath,
      onReturn: _refresh,
      child: BlocBuilder<PharmacistTabCubit, PharmacistTab>(
        builder: (context, tab) {
          final cubit = context.read<PharmacistTabCubit>();
          void goHome() => cubit.navigate(PharmacistTab.home);

          return PopScope(
            canPop: tab == PharmacistTab.home,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) goHome();
            },
            child: SwipeBetweenTabs<PharmacistTab>(
              tabs: PharmacistTab.values,
              current: tab,
              onSelected: cubit.navigate,
              child: AppScaffold(
                decoration: tab == PharmacistTab.profile
                    ? BackgroundDecoration.topShape
                    : BackgroundDecoration.none,
                bottomNavigationBar: PharmacistNavigationBar(
                  current: tab,
                  onSelected: cubit.navigate,
                ),
                body: TabSwitcher<PharmacistTab>(
                  tabs: PharmacistTab.values,
                  current: tab,
                  child: switch (tab) {
                    PharmacistTab.home => AccessRequestsWatcher(
                      refresh: _refreshRequests,
                      pushes: widget.pushes,
                      child: PharmacistDashboardView(
                        requests: widget.requests(),
                        onRefreshRequests: _refreshRequests,
                      ),
                    ),
                    // The tabs are top level pages: the bar below moves between
                    // them, and the system back button still returns home.
                    PharmacistTab.patients => const PharmacistPatientsView(),
                    PharmacistTab.prescriptions =>
                      const PharmacistPrescriptionsView(),
                    PharmacistTab.profile => const ProfessionalProfileView(),
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
