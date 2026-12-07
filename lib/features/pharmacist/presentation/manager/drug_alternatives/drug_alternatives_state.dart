part of 'drug_alternatives_cubit.dart';

sealed class DrugAlternativesState extends Equatable {
  const DrugAlternativesState();

  @override
  List<Object?> get props => [];
}

/// No drug is chosen yet: the search is showing.
final class DrugAlternativesIdle extends DrugAlternativesState {
  const DrugAlternativesIdle();
}

final class DrugAlternativesLoading extends DrugAlternativesState {
  const DrugAlternativesLoading(this.drug);

  final DrugSummary drug;

  @override
  List<Object?> get props => [drug];
}

final class DrugAlternativesLoaded extends DrugAlternativesState {
  const DrugAlternativesLoaded(this.drug, this.candidates);

  final DrugSummary drug;
  final AlternativeCandidates candidates;

  @override
  List<Object?> get props => [drug, candidates];
}

final class DrugAlternativesFailed extends DrugAlternativesState {
  const DrugAlternativesFailed(this.drug, this.failure);

  final DrugSummary drug;
  final Failure failure;

  @override
  List<Object?> get props => [drug, failure];
}
