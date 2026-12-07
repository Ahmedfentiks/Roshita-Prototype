import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/content_width.dart';
import 'package:roshita/core/widgets/page_dots.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/onboarding/presentation/manager/onboarding/onboarding_cubit.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/onboarding_intro_page.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/organized_illustration.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/prescription_illustration.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/onboarding_top_bar.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late final PageController _controller = PageController(
    initialPage: context.read<OnboardingCubit>().state.page,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) => _controller.animateToPage(
    page,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  Future<void> _finish() async {
    await context.read<OnboardingCubit>().finish();
    if (mounted) widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<OnboardingCubit>();

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return PopScope(
          canPop: state.page == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _goTo(state.page - 1);
          },
          child: Column(
            children: [
              OnboardingTopBar(
                onBack: state.page == 0 ? null : () => _goTo(state.page - 1),
                onSkip: _finish,
              ),
              Expanded(
                flex: 8,
                child: PageView(
                  controller: _controller,
                  onPageChanged: cubit.showPage,
                  children: [
                    OnboardingIntroPage(
                      illustration: const OrganizedIllustration(),
                      title: l10n.onboardingOrganizedTitle,
                      body: l10n.onboardingOrganizedBody,
                    ),
                    OnboardingIntroPage(
                      illustration: const PrescriptionIllustration(),
                      title: l10n.onboardingPrescriptionsTitle,
                      body: l10n.onboardingPrescriptionsBody,
                    ),
                  ],
                ),
              ),
              PageDots(count: OnboardingState.pageCount, index: state.page),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ContentWidth(
                  child: PrimaryButton(
                    label: l10n.next,
                    showArrow: true,
                    onPressed: state.isLastPage
                        ? _finish
                        : () => _goTo(state.page + 1),
                  ),
                ),
              ),
              // The design leaves room under the button on tall screens.
              SizedBox(
                height: math.max(12, MediaQuery.sizeOf(context).height * 0.1),
              ),
            ],
          ),
        );
      },
    );
  }
}
