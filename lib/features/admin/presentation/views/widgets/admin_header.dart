import 'package:flutter/material.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';

/// The title of a page about one record, with the way back.
class AdminHeader extends StatelessWidget {
  const AdminHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ScreenHeader(
        title: title,
        titleStyle: Styles.subtitleSemiBold.copyWith(
          color: context.colors.textPrimary,
        ),
        onBack: () => context.popOrGo(AdminRoutes.homePath),
      ),
    );
  }
}
