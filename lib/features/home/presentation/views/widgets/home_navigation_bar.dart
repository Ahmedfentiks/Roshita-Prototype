import 'package:flutter/material.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/app_navigation_item.dart';
import 'package:roshita/core/widgets/app_navigation_bar.dart';
import 'package:roshita/features/home/presentation/manager/navigation_bar/navigation_bar_cubit.dart';

class HomeNavigationBar extends StatelessWidget {
  const HomeNavigationBar({
    super.key,
    required this.current,
    required this.onSelected,
  });

  final HomeTab current;
  final ValueChanged<HomeTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    AppNavigationItem<HomeTab> item(HomeTab tab, String icon, String label) =>
        AppNavigationItem(
          value: tab,
          icon: AppIconData.svg(icon),
          label: label,
        );

    return AppNavigationBar<HomeTab>(
      current: current,
      onSelected: onSelected,
      items: [
        item(HomeTab.home, AssetsData.navHomeIcon, l10n.navHome),
        item(
          HomeTab.prescriptions,
          AssetsData.navPrescriptionsIcon,
          l10n.navPrescriptions,
        ),
        item(
          HomeTab.medications,
          AssetsData.navMedicationsIcon,
          l10n.navMedications,
        ),
        item(HomeTab.profile, AssetsData.navProfileIcon, l10n.navProfile),
      ],
    );
  }
}
