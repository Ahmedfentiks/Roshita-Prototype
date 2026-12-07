import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/medications/domain/repos/medications_repo/medications_repo.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/search/domain/entities/search_result.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/features/search/domain/helpers/prescription_search_texts.dart';
import 'package:roshita/features/search/domain/usecases/role_search_use_case.dart';

/// A patient searches their own prescriptions and medications, and the drug
/// database.
class PatientSearchUseCase extends RoleSearchUseCase {
  PatientSearchUseCase({
    required this.prescriptionsRepo,
    required this.medicationsRepo,
    required super.drugCatalogRepo,
  });

  final PrescriptionsRepo prescriptionsRepo;
  final MedicationsRepo medicationsRepo;

  @override
  List<SearchScope> get scopes => const [
    SearchScope.prescriptions,
    SearchScope.medications,
    SearchScope.drugs,
  ];

  @override
  Future<Either<Failure, List<SearchResult>>> call(
    SearchScope scope,
    String query,
  ) => switch (scope) {
    SearchScope.prescriptions => filtered(
      scope,
      query,
      read: prescriptionsRepo.getPrescriptions,
      texts: prescriptionSearchTexts,
      result: PrescriptionResult.new,
    ),
    SearchScope.medications => filtered(
      scope,
      query,
      read: medicationsRepo.getMedications,
      texts: (medication) => [
        medication.fullName,
        medication.frequency,
        medication.doctorName,
      ],
      result: MedicationResult.new,
    ),
    SearchScope.drugs => drugs(query),
    SearchScope.patients => Future.value(right(const [])),
  };
}
