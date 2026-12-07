import 'package:equatable/equatable.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';

/// A product with the same active ingredient as the prescribed drug.
class SameIngredientProduct extends Equatable {
  const SameIngredientProduct({
    required this.productName,
    this.labeller,
    this.strength,
    this.dosageForm,
    this.route,
    this.strengthMatches = false,
    this.dosageFormMatches = false,
    this.routeMatches = false,
    this.mayContainOtherIngredients = false,
  });

  final String productName;
  final String? labeller;
  final String? strength;
  final String? dosageForm;
  final String? route;
  final bool strengthMatches;
  final bool dosageFormMatches;
  final bool routeMatches;
  final bool mayContainOtherIngredients;

  @override
  List<Object?> get props => [
    productName,
    labeller,
    strength,
    dosageForm,
    route,
    strengthMatches,
    dosageFormMatches,
    routeMatches,
    mayContainOtherIngredients,
  ];
}

/// A drug from the same categories, with a different active ingredient.
class OtherIngredientCandidate extends Equatable {
  const OtherIngredientCandidate({
    required this.drugBankId,
    required this.name,
    this.sharedCategories = const [],
    this.interactsWithOriginal = false,
    this.interactionDescription,
    this.egyptianProducts = const [],
  });

  final String drugBankId;
  final String name;

  /// Egyptian medicines of this substance, to title the row with.
  final List<EgyptianMedicine> egyptianProducts;
  final List<String> sharedCategories;
  final bool interactsWithOriginal;
  final String? interactionDescription;

  @override
  List<Object?> get props => [
    drugBankId,
    name,
    sharedCategories,
    interactsWithOriginal,
    interactionDescription,
    egyptianProducts,
  ];
}

/// Search candidates for replacing a drug. None of them is a confirmed
/// equivalent.
class AlternativeCandidates extends Equatable {
  const AlternativeCandidates({
    required this.drugBankId,
    required this.drugName,
    required this.disclaimer,
    this.sameIngredient = const [],
    this.otherIngredient = const [],
    this.missingInformation = const [],
    this.egyptian = const [],
    this.isForProduct = false,
  });

  final String drugBankId;
  final String drugName;

  /// Egyptian medicines with the same active ingredient.
  final List<EgyptianMedicine> egyptian;

  /// Asked for one Egyptian product, whose same-ingredient list is never
  /// filled from foreign products.
  final bool isForProduct;
  final List<SameIngredientProduct> sameIngredient;
  final List<OtherIngredientCandidate> otherIngredient;
  final List<String> missingInformation;
  final String disclaimer;

  @override
  List<Object?> get props => [
    drugBankId,
    drugName,
    sameIngredient,
    otherIngredient,
    missingInformation,
    disclaimer,
    egyptian,
    isForProduct,
  ];
}
