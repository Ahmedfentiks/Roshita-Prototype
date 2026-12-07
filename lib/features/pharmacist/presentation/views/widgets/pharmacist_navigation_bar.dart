import 'package:flutter/material.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/app_navigation_item.dart';
import 'package:roshita/core/widgets/app_navigation_bar.dart';
import 'package:roshita/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart';

class PharmacistNavigationBar extends StatelessWidget {
  const PharmacistNavigationBar({
    super.key,
    required this.current,
    required this.onSelected,
  });

  final PharmacistTab current;
  final ValueChanged<PharmacistTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    AppNavigationItem<PharmacistTab> item(
      PharmacistTab tab,
      AppIconData icon,
      String label,
    ) => AppNavigationItem(value: tab, icon: icon, label: label);

    return AppNavigationBar<PharmacistTab>(
      current: current,
      onSelected: onSelected,
      items: [
        item(
          PharmacistTab.home,
          const AppIconData.svg(AssetsData.navHomeIcon),
          l10n.navHome,
        ),
        item(
          PharmacistTab.patients,
          const AppIconData(Icons.groups_outlined),
          l10n.navPatients,
        ),
        item(
          PharmacistTab.prescriptions,
          const AppIconData.svg(AssetsData.navPrescriptionsIcon),
          l10n.navPrescriptions,
        ),
        item(
          PharmacistTab.profile,
          const AppIconData.svg(AssetsData.navProfileIcon),
          l10n.navProfile,
        ),
      ],
    );
  }
}
