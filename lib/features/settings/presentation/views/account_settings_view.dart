import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/settings/presentation/views/widgets/account_settings_view_body.dart';

class AccountSettingsView extends StatelessWidget {
  const AccountSettingsView({super.key, this.showGoogle = false});

  /// Whether linking a Google account is offered.
  final bool showGoogle;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.topShape,
      body: AccountSettingsViewBody(showGoogle: showGoogle),
    );
  }
}
