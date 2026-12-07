import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';

class AlternativesRemote {
  const AlternativesRemote({required this.apiClient});

  static const maxResults = 20;

  final ApiClient apiClient;

  Future<AlternativeCandidates> fetchCandidates(
    String drugBankId, {
    String? strength,
    String? dosageForm,
    String? route,
  }) async {
    final json = Json.map(
      await apiClient.get(
        '/api/drugs/${Uri.encodeComponent(drugBankId)}/alternatives',
        query: {
          'strength': strength,
          'dosageForm': dosageForm,
          'route': route,
          'maxResults': maxResults,
        },
        receiveTimeout: ApiConfig.drugReceiveTimeout,
      ),
    );
    return AlternativeCandidates(
      drugBankId: json['drugBankId'] as String? ?? drugBankId,
      drugName: json['drugName'] as String? ?? '',
      disclaimer: json['disclaimer'] as String? ?? '',
      missingInformation: Json.strings(json['missingInformation']),
      egyptian: _egyptian(json['egyptianAlternatives']),
      sameIngredient: [
        for (final product in Json.list(json['sameActiveIngredientProducts']))
          SameIngredientProduct(
            productName: product['productName'] as String? ?? '',
            labeller: product['labeller'] as String?,
            strength: product['strength'] as String?,
            dosageForm: product['dosageForm'] as String?,
            route: product['route'] as String?,
            strengthMatches: product['strengthMatches'] as bool? ?? false,
            dosageFormMatches: product['dosageFormMatches'] as bool? ?? false,
            routeMatches: product['routeMatches'] as bool? ?? false,
            mayContainOtherIngredients:
                product['mayContainOtherIngredients'] as bool? ?? false,
          ),
      ],
      otherIngredient: [
        for (final drug in Json.list(
          json['differentActiveIngredientCandidates'],
        ))
          OtherIngredientCandidate(
            drugBankId: drug['drugBankId'] as String? ?? '',
            name: drug['name'] as String? ?? '',
            sharedCategories: Json.strings(drug['sharedCategories']),
            interactsWithOriginal:
                drug['hasKnownInteractionWithOriginal'] as bool? ?? false,
            interactionDescription: drug['interactionDescription'] as String?,
            egyptianProducts: _egyptian(drug['egyptianProducts']),
          ),
      ],
    );
  }

  /// What could replace one Egyptian product: the products with the same
  /// ingredients, and, for a product of one identified ingredient, the other
  /// substances too.
  Future<AlternativeCandidates> fetchProductCandidates(
    String productId, {
    String drugBankId = '',
  }) async {
    final json = Json.map(
      await apiClient.get(
        '/api/drugs/products/${Uri.encodeComponent(productId)}/alternatives',
        query: {'pageNumber': 1, 'pageSize': maxResults},
        receiveTimeout: ApiConfig.drugReceiveTimeout,
      ),
    );
    final product = json['product'] is Map ? Json.map(json['product']) : const {};
    final ingredients = Json.strings(product['activeIngredients']);

    AlternativeCandidates? others;
    if (drugBankId.isNotEmpty && ingredients.length == 1) {
      try {
        others = await fetchCandidates(drugBankId);
      } on ApiException {
        // The products with the same ingredient are still worth showing.
      }
    }
    return AlternativeCandidates(
      drugBankId: drugBankId,
      drugName: product['name'] as String? ?? '',
      disclaimer: json['disclaimer'] as String? ?? '',
      missingInformation: Json.strings(json['missingInformation']),
      egyptian: _egyptian(json['egyptianAlternatives']),
      otherIngredient: others?.otherIngredient ?? const [],
      isForProduct: true,
    );
  }

  static List<EgyptianMedicine> _egyptian(Object? value) => [
    for (final product in Json.list(value ?? const []))
      EgyptianMedicine(
        id: Json.id(product['egyptianDrugProductId']),
        name: product['name'] as String? ?? '',
        nameAr: product['nameAr'] as String? ?? '',
        activeIngredients: Json.strings(product['activeIngredients']),
      ),
  ];
}
