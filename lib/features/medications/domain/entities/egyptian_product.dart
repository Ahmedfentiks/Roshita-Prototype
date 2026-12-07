import 'package:equatable/equatable.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';

/// How far an active ingredient of an Egyptian product could be matched to a
/// DrugBank drug, which is what its safety checks need.
enum IngredientStatus {
  /// Exactly one DrugBank drug.
  matched,

  /// Several drugs match, and none was chosen.
  ambiguous,

  /// No DrugBank drug matches.
  unresolved,

  /// The lookup itself failed.
  lookupFailed,
}

class ProductIngredient extends Equatable {
  const ProductIngredient({required this.name, required this.status});

  final String name;
  final IngredientStatus status;

  /// Whether the safety checks can use it.
  bool get isChecked => status == IngredientStatus.matched;

  @override
  List<Object?> get props => [name, status];
}

/// A medicine of the Egyptian catalog, as the pharmacy sells it. It is
/// prescribed by [id] alone: the server holds its ingredients.
class EgyptianProduct extends Equatable {
  const EgyptianProduct({
    required this.id,
    required this.name,
    this.nameAr = '',
    this.ingredients = const [],
    this.allIngredientsResolved = false,
  });

  final String id;
  final String name;
  final String nameAr;
  final List<ProductIngredient> ingredients;

  /// Whether every ingredient can be checked. A product with unmatched ones
  /// can still be prescribed, but the checks that need them are incomplete.
  final bool allIngredientsResolved;

  @override
  List<Object?> get props => [
    id,
    name,
    nameAr,
    ingredients,
    allIngredientsResolved,
  ];
}

/// An Egyptian medicine as the alternatives list names it.
class EgyptianMedicine extends Equatable {
  const EgyptianMedicine({
    required this.id,
    required this.name,
    this.nameAr = '',
    this.activeIngredients = const [],
  });

  final String id;
  final String name;
  final String nameAr;
  final List<String> activeIngredients;

  @override
  List<Object?> get props => [id, name, nameAr, activeIngredients];
}

/// What the catalog could say about a search.
enum CatalogStatus {
  /// Egyptian products were found.
  matched,

  /// None was, so DrugBank drugs were searched instead.
  noMatch,

  /// The catalog could not be read, so DrugBank drugs were searched instead.
  unavailable,
}

/// The answer to a drug search: Egyptian products when the catalog has any,
/// and DrugBank drugs otherwise.
class DrugSearchResult extends Equatable {
  const DrugSearchResult({
    this.status,
    this.products = const [],
    this.drugs = const [],
  });

  /// Null from a server that has no Egyptian catalog.
  final CatalogStatus? status;
  final List<EgyptianProduct> products;

  /// What a list of medicines shows: the products as drugs when the catalog
  /// found any, and DrugBank drugs otherwise.
  final List<DrugSummary> drugs;

  @override
  List<Object?> get props => [status, products, drugs];
}
