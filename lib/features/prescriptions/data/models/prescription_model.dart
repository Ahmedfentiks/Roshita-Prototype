import 'package:roshita/core/utils/network/json_utils.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';

/// Reads and writes the API's prescription JSON.
abstract class PrescriptionModel {
  static Prescription fromJson(Map<String, dynamic> json) {
    final walkIn = json['walkIn'];
    return Prescription(
      id: Json.id(json['id']),
      patientProfileId: json['patientId'] == null
          ? null
          : Json.id(json['patientId']),
      patientName: json['patientName'] as String?,
      isWalkIn: walkIn is Map,
      doctorProfileId: json['doctorProfileId'] == null
          ? null
          : Json.id(json['doctorProfileId']),
      doctorName: json['doctorName'] as String? ?? '',
      doctorLicenceNumber: json['doctorLicenseNumber'] as String?,
      isExternalDoctor: json['isExternalDoctor'] as bool? ?? false,
      recordedByRole: json['recordedByRole'] as String?,
      issuedOn: Json.date(json['prescriptionDate']),
      source: _source(json['source']),
      isCancelled: '${json['status']}'.toLowerCase() == 'cancelled',
      dispensingStatus: dispensingStatus(json['dispensingStatus']),
      notes: json['notes'] as String?,
      accessCode: json['accessCode'] as String?,
      cancelledAt: Json.utcOrNull(json['cancelledAt']),
      cancellationReason: json['cancellationReason'] as String?,
      createdAt: Json.utcOrNull(json['createdAt']),
      items: [for (final item in Json.list(json['items'])) _item(item)],
    );
  }

  static PrescriptionItem _item(Map<String, dynamic> json) => PrescriptionItem(
    id: Json.id(json['id']),
    prescribedDrugName: json['prescribedDrugName'] as String? ?? '',
    drugBankId: json['drugBankId'] as String?,
    drugBankName: json['drugBankName'] as String?,
    isVerifiedDrug: json['isVerifiedDrug'] as bool? ?? false,
    egyptianProductId: json['egyptianDrugProductId'] == null
        ? null
        : Json.id(json['egyptianDrugProductId']),
    activeIngredients: Json.strings(json['activeIngredients']),
    dosageAmount: Json.toDouble(json['dosageAmount']) ?? 0,
    doseUnit: json['doseUnit'] as String? ?? '',
    frequency: json['frequency'] as String? ?? '',
    route: json['route'] as String? ?? '',
    durationDays: json['durationDays'] as int?,
    instructions: json['instructions'] as String?,
    quantity: Json.toDouble(json['quantity']),
    quantityUnit: json['quantityUnit'] as String?,
    dispensedQuantity: Json.toDouble(json['dispensedQuantity']) ?? 0,
    remainingQuantity: Json.toDouble(json['remainingQuantity']),
    dispensingStatus: dispensingStatus(json['dispensingStatus']),
  );

  static PrescriptionSource _source(Object? value) =>
      switch ('$value'.toLowerCase()) {
        'doctormanualentry' => PrescriptionSource.doctorManualEntry,
        'pharmacistpaper' => PrescriptionSource.pharmacistPaper,
        'pharmacistelectronic' => PrescriptionSource.pharmacistElectronic,
        _ => PrescriptionSource.unknown,
      };

  static DispensingStatus dispensingStatus(Object? value) =>
      switch ('$value'.toLowerCase()) {
        'partiallydispensed' => DispensingStatus.partiallyDispensed,
        'fullydispensed' => DispensingStatus.fullyDispensed,
        'quantitynotspecified' => DispensingStatus.quantityNotSpecified,
        _ => DispensingStatus.notDispensed,
      };

  static DispensingRecord dispensingFromJson(Map<String, dynamic> json) =>
      DispensingRecord(
        id: Json.id(json['id']),
        pharmacistName: json['pharmacistName'] as String? ?? '',
        dispensedAt: Json.utc(json['dispensedAt']),
        notes: json['notes'] as String?,
        lines: [
          for (final line in Json.list(json['items']))
            (
              itemId: Json.id(line['prescriptionItemId']),
              drugName: line['prescribedDrugName'] as String? ?? '',
              quantity: Json.toDouble(line['quantity']) ?? 0,
            ),
        ],
      );

  static Map<String, Object?> itemToJson(PrescriptionItemDraft item) => {
    // A product is sent by its ID alone: the server holds its ingredients, and
    // an item with both IDs is refused.
    if (item.egyptianProductId != null)
      'egyptianDrugProductId': int.tryParse(item.egyptianProductId!),
    'drugBankId': item.egyptianProductId == null && item.isVerified
        ? item.drugBankId
        : null,
    'prescribedDrugName': item.drugName.trim().isEmpty
        ? null
        : item.drugName.trim(),
    'dosageAmount': item.dosageAmount,
    'doseUnit': item.doseUnit.trim(),
    'frequency': item.frequency.trim(),
    'route': item.route.trim(),
    'durationDays': item.durationDays,
    'instructions': _orNull(item.instructions),
    'quantity': item.quantity,
    'quantityUnit': _orNull(item.quantityUnit),
  };

  static Map<String, Object?> pharmacistDraftToJson(
    PharmacistPrescriptionDraft draft,
  ) => {
    if (draft.patientId case final id?)
      'patientId': id
    else ...{
      'patientEmail': draft.patientEmail.trim(),
      'patientDateOfBirth': Json.formatDate(draft.patientDateOfBirth!),
    },
    'prescriptionDate': Json.formatDate(draft.prescriptionDate),
    'source': switch (draft.source) {
      RecordedSource.paper => 'PharmacistPaper',
      RecordedSource.electronic => 'PharmacistElectronic',
    },
    'doctorProfileId': null,
    'externalDoctorName': draft.doctorName.trim(),
    'externalDoctorLicenseNumber': _orNull(draft.doctorLicenceNumber),
    'notes': _orNull(draft.notes),
    'items': [for (final item in draft.items) itemToJson(item)],
  };

  static String? _orNull(String value) =>
      value.trim().isEmpty ? null : value.trim();
}
