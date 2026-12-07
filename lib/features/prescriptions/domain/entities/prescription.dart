import 'package:equatable/equatable.dart';

/// How the patient's screens group prescriptions.
enum PrescriptionStatus { active, previous }

/// How the prescription reached the system.
enum PrescriptionSource {
  doctorManualEntry,
  pharmacistPaper,
  pharmacistElectronic,
  unknown,
}

/// How much of a prescription, or of one line, has been handed out.
enum DispensingStatus {
  notDispensed,
  partiallyDispensed,
  fullyDispensed,

  /// No quantity was prescribed, so nothing can be counted against it.
  quantityNotSpecified,
}

class PrescriptionItem extends Equatable {
  const PrescriptionItem({
    required this.id,
    required this.prescribedDrugName,
    required this.dosageAmount,
    required this.doseUnit,
    required this.frequency,
    required this.route,
    this.drugBankId,
    this.drugBankName,
    this.isVerifiedDrug = false,
    this.egyptianProductId,
    this.activeIngredients = const [],
    this.durationDays,
    this.instructions,
    this.quantity,
    this.quantityUnit,
    this.dispensedQuantity = 0,
    this.remainingQuantity,
    this.dispensingStatus = DispensingStatus.notDispensed,
  });

  final String id;

  /// As written by whoever recorded it.
  final String prescribedDrugName;

  /// The DrugBank drug it was matched to, when one was chosen.
  final String? drugBankId;
  final String? drugBankName;

  /// Whether it was matched to DrugBank. Unmatched drugs cannot be checked.
  final bool isVerifiedDrug;

  /// The Egyptian catalog product it was made from. Such an item has no
  /// DrugBank ID of its own: its [activeIngredients] are what is checked.
  final String? egyptianProductId;

  /// The names of the ingredients of an Egyptian product, empty otherwise.
  final List<String> activeIngredients;

  final double dosageAmount;

  /// Such as "mg" or "tablet".
  final String doseUnit;

  /// As written, such as "Every 8 hours".
  final String frequency;

  /// Such as "Oral".
  final String route;
  final int? durationDays;
  final String? instructions;
  final double? quantity;
  final String? quantityUnit;
  final double dispensedQuantity;
  final double? remainingQuantity;
  final DispensingStatus dispensingStatus;

  /// The DrugBank name when there is one, else the prescribed name.
  String get name =>
      (drugBankName?.isNotEmpty ?? false) ? drugBankName! : prescribedDrugName;

  /// Such as "500 mg".
  String get strength => '${formatAmount(dosageAmount)} $doseUnit'.trim();

  /// Such as "Amoxicillin 500 mg".
  String get fullName => '$name $strength';

  /// Whether the safety checks know what it is: a DrugBank drug, or an
  /// Egyptian product whose ingredients are looked up.
  bool get isIdentified => isVerifiedDrug || egyptianProductId != null;

  bool get canDispense =>
      dispensingStatus != DispensingStatus.fullyDispensed &&
      (remainingQuantity == null || remainingQuantity! > 0);

  @override
  List<Object?> get props => [
    id,
    prescribedDrugName,
    drugBankId,
    drugBankName,
    isVerifiedDrug,
    egyptianProductId,
    activeIngredients,
    dosageAmount,
    doseUnit,
    frequency,
    route,
    durationDays,
    instructions,
    quantity,
    quantityUnit,
    dispensedQuantity,
    remainingQuantity,
    dispensingStatus,
  ];
}

/// Writes 500.0 as "500" and 0.25 as "0.25".
String formatAmount(double value) {
  if (value == value.roundToDouble()) return value.toStringAsFixed(0);
  return value
      .toStringAsFixed(4)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
}

class Prescription extends Equatable {
  const Prescription({
    required this.id,
    required this.doctorName,
    required this.issuedOn,
    required this.items,
    this.patientProfileId,
    this.patientName,
    this.doctorProfileId,
    this.doctorLicenceNumber,
    this.isExternalDoctor = false,
    this.isWalkIn = false,
    this.recordedByRole,
    this.source = PrescriptionSource.unknown,
    this.isCancelled = false,
    this.dispensingStatus = DispensingStatus.notDispensed,
    this.notes,
    this.accessCode,
    this.cancelledAt,
    this.cancellationReason,
    this.createdAt,
    this.imagePath,
  });


  final String id;
  final String? patientProfileId;

  /// Hidden from users who may not see it.
  final String? patientName;
  final bool isWalkIn;
  final String? doctorProfileId;

  /// The prescribing doctor, registered or written on paper.
  final String doctorName;
  final String? doctorLicenceNumber;
  final bool isExternalDoctor;

  /// "Doctor" or "Pharmacist".
  final String? recordedByRole;
  final DateTime issuedOn;
  final PrescriptionSource source;
  final bool isCancelled;
  final DispensingStatus dispensingStatus;
  final String? notes;

  /// What the patient gives a pharmacist to open the prescription. Only the
  /// patient and whoever recorded it receive it.
  final String? accessCode;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final DateTime? createdAt;
  final List<PrescriptionItem> items;

  /// A picture of the paper. The API stores none, so it is always null.
  final String? imagePath;

  /// Current until it is cancelled, fully handed out, or every medication's
  /// course has ended.
  PrescriptionStatus statusOn(DateTime today) {
    if (isCancelled || dispensingStatus == DispensingStatus.fullyDispensed) {
      return PrescriptionStatus.previous;
    }
    final day = DateTime(today.year, today.month, today.day);
    final allEnded =
        items.isNotEmpty &&
        items.every(
          (item) =>
              item.durationDays != null &&
              issuedOn.add(Duration(days: item.durationDays!)).isBefore(day),
        );
    return allEnded ? PrescriptionStatus.previous : PrescriptionStatus.active;
  }

  PrescriptionStatus get status => statusOn(DateTime.now());

  List<String> get medicationIds => [for (final item in items) item.id];

  PrescriptionItem? item(String itemId) {
    for (final item in items) {
      if (item.id == itemId) return item;
    }
    return null;
  }

  bool get canDispense => !isCancelled && items.any((item) => item.canDispense);

  @override
  List<Object?> get props => [
    id,
    patientProfileId,
    patientName,
    isWalkIn,
    doctorProfileId,
    doctorName,
    doctorLicenceNumber,
    isExternalDoctor,
    recordedByRole,
    issuedOn,
    source,
    isCancelled,
    dispensingStatus,
    notes,
    accessCode,
    cancelledAt,
    cancellationReason,
    createdAt,
    items,
    imagePath,
  ];
}

/// One time a pharmacist handed out medications.
class DispensingRecord extends Equatable {
  const DispensingRecord({
    required this.id,
    required this.pharmacistName,
    required this.dispensedAt,
    required this.lines,
    this.notes,
  });

  final String id;
  final String pharmacistName;
  final DateTime dispensedAt;
  final String? notes;
  final List<({String itemId, String drugName, double quantity})> lines;

  @override
  List<Object?> get props => [id, pharmacistName, dispensedAt, notes, lines];
}
