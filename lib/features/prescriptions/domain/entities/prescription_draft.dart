import 'package:equatable/equatable.dart';

/// A medication being written on a new prescription.
class PrescriptionItemDraft extends Equatable {
  const PrescriptionItemDraft({
    required this.drugName,
    required this.dosageAmount,
    required this.doseUnit,
    required this.frequency,
    required this.route,
    this.drugBankId,
    this.egyptianProductId,
    this.ingredients = const [],
    this.durationDays,
    this.instructions = '',
    this.quantity,
    this.quantityUnit = '',
  });

  /// The DrugBank drug chosen from the search. Without one, or a product, the
  /// drug cannot be checked for interactions.
  final String? drugBankId;

  /// The Egyptian catalog product chosen from the search. It is sent alone,
  /// without a DrugBank ID.
  final String? egyptianProductId;

  /// The ingredient names of that product, to show with it.
  final List<String> ingredients;
  final String drugName;
  final double? dosageAmount;
  final String doseUnit;
  final String frequency;
  final String route;
  final int? durationDays;
  final String instructions;
  final double? quantity;
  final String quantityUnit;

  bool get isVerified =>
      (drugBankId != null && drugBankId!.isNotEmpty) ||
      (egyptianProductId != null && egyptianProductId!.isNotEmpty);

  @override
  List<Object?> get props => [
    drugBankId,
    egyptianProductId,
    ingredients,
    drugName,
    dosageAmount,
    doseUnit,
    frequency,
    route,
    durationDays,
    instructions,
    quantity,
    quantityUnit,
  ];
}

/// Where a pharmacist's prescription came from.
enum RecordedSource { paper, electronic }

/// What a pharmacist records. The patient is found by email and date of birth,
/// and the prescribing doctor is named as written.
class PharmacistPrescriptionDraft extends Equatable {
  const PharmacistPrescriptionDraft({
    required this.patientEmail,
    required this.patientDateOfBirth,
    required this.prescriptionDate,
    required this.source,
    required this.doctorName,
    required this.items,
    this.patientId,
    this.doctorLicenceNumber = '',
    this.notes = '',
  });

  /// The account ID read from the patient's QR code or typed in. Without it
  /// the patient is identified by email and date of birth.
  final String? patientId;
  final String patientEmail;
  final DateTime? patientDateOfBirth;
  final DateTime prescriptionDate;
  final RecordedSource source;
  final String doctorName;
  final String doctorLicenceNumber;
  final String notes;
  final List<PrescriptionItemDraft> items;

  @override
  List<Object?> get props => [
    patientId,
    patientEmail,
    patientDateOfBirth,
    prescriptionDate,
    source,
    doctorName,
    doctorLicenceNumber,
    notes,
    items,
  ];
}

/// How much of one line a pharmacist hands out.
class DispenseLine extends Equatable {
  const DispenseLine({
    required this.itemId,
    required this.quantity,
    this.alternativeSuggestionId,
  });

  final String itemId;
  final double quantity;

  /// An approved alternative given instead of the prescribed drug.
  final String? alternativeSuggestionId;

  @override
  List<Object?> get props => [itemId, quantity, alternativeSuggestionId];
}
