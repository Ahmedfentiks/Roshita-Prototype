import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/pharmacist/domain/repos/pharmacist_repo.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/domain/helpers/prescription_search_texts.dart';
import 'package:roshita/features/search/domain/usecases/role_search_use_case.dart';

/// A pharmacist searches the patients who approved them, which the server
/// does, then their own prescriptions, and the drug database.
class PharmacistSearchUseCase extends RoleSearchUseCase {
  PharmacistSearchUseCase({
    required this.pharmacistRepo,
    required this.prescriptionsRepo,
    required super.drugCatalogRepo,
  });

  /// Longer searches are cut: no name or account ID is this long.
  static const _maxPatientQuery = 100;

  final PharmacistRepo pharmacistRepo;
  final PrescriptionsRepo prescriptionsRepo;

  @override
  List<SearchScope> get scopes => const [
    SearchScope.patients,
    SearchScope.prescriptions,
    SearchScope.drugs,
  ];

  @override
  Future<Either<Failure, List<SearchResult>>> call(
    SearchScope scope,
    String query,
  ) async {
    switch (scope) {
      case SearchScope.patients:
        final text = query.trim();
        final found = await pharmacistRepo.getApprovedPatients(
          search: text.length > _maxPatientQuery
              ? text.substring(0, _maxPatientQuery)
              : text,
        );
        return found.map(
          (list) => [
            for (final patient in list) ApprovedPatientResult(patient),
          ],
        );
      case SearchScope.prescriptions:
        return filtered(
          scope,
          query,
          read: prescriptionsRepo.getCreatedByMe,
          texts: prescriptionSearchTexts,
          result: PrescriptionResult.new,
        );
      case SearchScope.drugs:
        return drugs(query);
      case SearchScope.medications:
        return right(const []);
    }
  }
}
