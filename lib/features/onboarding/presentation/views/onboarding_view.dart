import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/onboarding_view_body.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key, required this.onFinished});

  /// Called once the pages have been finished or skipped.
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: OnboardingViewBody(onFinished: onFinished));
  }
}
