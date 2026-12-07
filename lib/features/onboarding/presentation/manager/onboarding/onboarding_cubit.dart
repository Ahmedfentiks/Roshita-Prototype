import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({required this.onboardingRepo})
    : super(const OnboardingState());

  final OnboardingRepo onboardingRepo;

  void showPage(int page) => emit(OnboardingState(page: page));

  /// Remembers that onboarding was seen, so it is not shown again.
  Future<void> finish() => onboardingRepo.complete();
}
