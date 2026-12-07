import 'package:equatable/equatable.dart';

/// A medicine a search found: an Egyptian product, or else a DrugBank drug.
class DrugSummary extends Equatable {
  const DrugSummary({
    required this.drugBankId,
    required this.name,
    this.drugType,
    this.description,
    this.synonyms = const [],
    this.matchedProducts = const [],
    this.egyptianProductId,
    this.nameAr = '',
    this.activeIngredients = const [],
  });

  final String drugBankId;
  final String name;
  final String? drugType;
  final String? description;
  final List<String> synonyms;

  /// Brand names that matched the search, such as "Amoxil".
  final List<String> matchedProducts;

  /// Set for an Egyptian product, whose [name] is then its commercial name.
  /// [drugBankId] is that of its first identified ingredient, or empty.
  final String? egyptianProductId;
  final String nameAr;
  final List<String> activeIngredients;

  bool get isEgyptian => egyptianProductId != null;

  @override
  List<Object?> get props => [
    drugBankId,
    name,
    drugType,
    description,
    synonyms,
    matchedProducts,
    egyptianProductId,
    nameAr,
    activeIngredients,
  ];
}

/// A product DrugBank lists for a drug.
class DrugProduct extends Equatable {
  const DrugProduct({this.name, this.strength, this.dosageForm, this.route});

  final String? name;
  final String? strength;
  final String? dosageForm;
  final String? route;

  @override
  List<Object?> get props => [name, strength, dosageForm, route];
}

/// What DrugBank says about a drug.
class DrugDetails extends Equatable {
  const DrugDetails({
    required this.drugBankId,
    required this.name,
    this.description,
    this.indication,
    this.mechanismOfAction,
    this.toxicity,
    this.categories = const [],
    this.synonyms = const [],
    this.products = const [],
  });

  final String drugBankId;
  final String name;
  final String? description;
  final String? indication;
  final String? mechanismOfAction;
  final String? toxicity;
  final List<String> categories;
  final List<String> synonyms;

  /// The first products the server returns.
  final List<DrugProduct> products;

  @override
  List<Object?> get props => [
    drugBankId,
    name,
    description,
    indication,
    mechanismOfAction,
    toxicity,
    categories,
    synonyms,
    products,
  ];
}
