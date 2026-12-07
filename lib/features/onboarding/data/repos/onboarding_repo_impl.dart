import 'package:roshita/features/onboarding/data/datasource/local/onboarding_local.dart';
import 'package:roshita/features/onboarding/domain/repos/onboarding_repo.dart';

class OnboardingRepoImpl implements OnboardingRepo {
  const OnboardingRepoImpl({required this.onboardingLocal});

  final OnboardingLocal onboardingLocal;

  @override
  bool get isCompleted => onboardingLocal.readCompleted();

  @override
  Future<void> complete() => onboardingLocal.saveCompleted();
}
