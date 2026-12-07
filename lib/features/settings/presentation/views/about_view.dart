import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_background.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/settings/presentation/views/widgets/about_view_body.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      decoration: BackgroundDecoration.corners,
      body: const AboutViewBody(),
    );
  }
}
