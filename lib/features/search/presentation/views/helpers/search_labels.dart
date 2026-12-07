import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension SearchLabels on AppLocalizations {
  String searchScopeLabel(SearchScope scope) => switch (scope) {
    SearchScope.patients => navPatients,
    SearchScope.prescriptions => navPrescriptions,
    SearchScope.medications => scopeMyMedication,
    SearchScope.drugs => scopeDrugs,
  };
}
