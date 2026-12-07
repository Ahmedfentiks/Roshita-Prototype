part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  const OnboardingState({this.page = 0});

  static const pageCount = 2;

  final int page;

  bool get isLastPage => page == pageCount - 1;

  @override
  List<Object?> get props => [page];
}
