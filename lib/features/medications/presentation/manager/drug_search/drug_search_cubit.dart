import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart';
part 'drug_search_state.dart';

/// Searches DrugBank as the user types, once they pause.
class DrugSearchCubit extends Cubit<DrugSearchState> {
  DrugSearchCubit({
    required this.drugCatalogRepo,
    this.debounce = const Duration(milliseconds: 600),
  }) : super(const DrugSearchState());

  final DrugCatalogRepo drugCatalogRepo;
  final Duration debounce;
  Timer? _timer;
  var _request = 0;

  void search(String query) {
    _timer?.cancel();
    // An answer still on its way belongs to older text.
    _request++;
    final text = query.trim();
    if (text.length < DrugCatalogRepo.minQueryLength) {
      emit(DrugSearchState(query: text));
      return;
    }
    emit(
      DrugSearchState(
        query: text,
        results: state.results,
        products: state.products,
        status: state.status,
        isSearching: true,
      ),
    );
    _timer = Timer(debounce, () => _run(text));
  }

  Future<void> _run(String text) async {
    final request = _request;
    final result = await drugCatalogRepo.searchCatalog(text);
    if (isClosed || request != _request) return;
    emit(
      result.fold(
        (failure) => DrugSearchState(query: text, failure: failure),
        (found) => DrugSearchState(
          query: text,
          results: found.drugs,
          products: found.products,
          status: found.status,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
