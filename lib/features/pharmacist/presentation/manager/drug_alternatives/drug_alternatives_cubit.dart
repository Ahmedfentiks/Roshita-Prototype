import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/alternative_medications/domain/repos/alternatives_repo.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:equatable/equatable.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';
part 'drug_alternatives_state.dart';

/// Reads what the server lists as possible replacements of a chosen drug.
class DrugAlternativesCubit extends Cubit<DrugAlternativesState> {
  DrugAlternativesCubit({required this.alternativesRepo})
    : super(const DrugAlternativesIdle());

  final AlternativesRepo alternativesRepo;

  /// Only the newest choice may fill the page.
  var _request = 0;

  Future<void> choose(DrugSummary drug) async {
    final request = ++_request;
    emit(DrugAlternativesLoading(drug));
    final result = switch (drug.egyptianProductId) {
      final productId? => await alternativesRepo.getProductCandidates(
        productId,
        drugBankId: drug.drugBankId,
      ),
      null => await alternativesRepo.getCandidates(drug.drugBankId),
    };
    if (isClosed || request != _request) return;
    emit(
      result.fold(
        (failure) => DrugAlternativesFailed(drug, failure),
        (candidates) => DrugAlternativesLoaded(drug, candidates),
      ),
    );
  }
}
