import 'package:dio/dio.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';

/// The drug endpoints of the Roshita API.
class DrugsRemote {
  const DrugsRemote({required this.apiClient});

  static const pageSize = 20;

  final ApiClient apiClient;

  /// The DrugBank drugs of a search.
  Future<List<DrugSummary>> search(String query, {CancelToken? cancel}) async =>
      (await searchCatalog(query, cancel: cancel)).drugs;

  /// A search of the Egyptian catalog first, and DrugBank where the catalog
  /// has nothing. A server without the catalog answers with DrugBank only.
  Future<DrugSearchResult> searchCatalog(
    String query, {
    CancelToken? cancel,
  }) async {
    final json = Json.map(
      await apiClient.get(
        '/api/drugs/search',
        query: {'q': query, 'pageNumber': 1, 'pageSize': pageSize},
        receiveTimeout: ApiConfig.drugReceiveTimeout,
        cancelToken: cancel,
      ),
    );
    final products = [
      for (final product in Json.list(json['products'] ?? const []))
        _product(product),
    ];
    final drugs = [
      for (final drug in Json.list(json['results'] ?? const []))
        DrugSummary(
          drugBankId: drug['drugBankId'] as String,
          name: drug['name'] as String? ?? '',
          drugType: drug['drugType'] as String?,
          description: drug['description'] as String?,
          synonyms: Json.strings(drug['synonyms']),
          matchedProducts: Json.strings(drug['matchedProducts']),
        ),
    ];
    return DrugSearchResult(
      status: switch (json['catalogStatus']) {
        'Matched' => CatalogStatus.matched,
        'NoMatch' => CatalogStatus.noMatch,
        'Unavailable' => CatalogStatus.unavailable,
        _ => null,
      },
      products: products,
      drugs: drugs.isEmpty ? _drugsOf(json['products']) : drugs,
    );
  }

  static EgyptianProduct _product(Map<String, dynamic> json) => EgyptianProduct(
    id: Json.id(json['egyptianDrugProductId']),
    name: json['name'] as String? ?? '',
    nameAr: json['nameAr'] as String? ?? '',
    allIngredientsResolved: json['allIngredientsResolved'] as bool? ?? false,
    ingredients: [
      for (final ingredient in Json.list(json['ingredients'] ?? const []))
        ProductIngredient(
          name: ingredient['name'] as String? ?? '',
          status: switch (ingredient['status']) {
            'Matched' => IngredientStatus.matched,
            'Ambiguous' => IngredientStatus.ambiguous,
            'LookupFailed' => IngredientStatus.lookupFailed,
            _ => IngredientStatus.unresolved,
          },
        ),
    ],
  );

  /// Each product as a drug of the list, titled by its own name. Screens about
  /// one DrugBank drug, such as the drug guide, open its first identified
  /// ingredient.
  static List<DrugSummary> _drugsOf(Object? raw) => [
    for (final product in Json.list(raw ?? const []))
      _asDrug(product, Json.list(product['ingredients'] ?? const [])),
  ];

  static DrugSummary _asDrug(
    Map<String, dynamic> product,
    List<Map<String, dynamic>> ingredients,
  ) {
    final named = Json.strings(product['activeIngredients']);
    return DrugSummary(
      egyptianProductId: Json.id(product['egyptianDrugProductId']),
      name: product['name'] as String? ?? '',
      nameAr: product['nameAr'] as String? ?? '',
      activeIngredients: named.isNotEmpty
          ? named
          : [
              for (final ingredient in ingredients)
                ingredient['name'] as String? ?? '',
            ],
      drugBankId:
          ingredients
              .map((ingredient) => ingredient['drugBankId'] as String? ?? '')
              .where((id) => id.isNotEmpty)
              .firstOrNull ??
          '',
    );
  }

  Future<DrugDetails> fetchDetails(String drugBankId) async {
    final json = Json.map(
      await apiClient.get(
        '/api/drugs/${Uri.encodeComponent(drugBankId)}',
        receiveTimeout: ApiConfig.drugReceiveTimeout,
      ),
    );
    return DrugDetails(
      drugBankId: json['drugBankId'] as String? ?? drugBankId,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      indication: json['indication'] as String?,
      mechanismOfAction: json['mechanismOfAction'] as String?,
      toxicity: json['toxicity'] as String?,
      categories: Json.strings(json['categories']),
      synonyms: Json.strings(json['synonyms']),
      products: [
        for (final product in Json.list(json['products'] ?? const []))
          DrugProduct(
            name: product['productName'] as String?,
            strength: product['strength'] as String?,
            dosageForm: product['dosageForm'] as String?,
            route: product['route'] as String?,
          ),
      ],
    );
  }
}
